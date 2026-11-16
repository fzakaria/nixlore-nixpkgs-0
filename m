From: "JEFF7712" <rupanpandyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hass-bridge: init at 0.5.0
Date: Mon, 16 Nov 2026 20:08:48 +0000
Message-ID: <589154.patch.ac5d07ffec0e@nixpkgs.nixlore.dev>
In-Reply-To: <589154@nixpkgs.nixlore.dev>
References: <589154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589154/commits/ac5d07ffec0e44bde3364538f57557cfe737f9f8
X-GitHub-Login: JEFF7712
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ha/hass-bridge/package.nix | 65 ++++++++++++++++++
 pkgs/by-name/ha/hass-bridge/test.py     | 89 +++++++++++++++++++++++++
 2 files changed, 154 insertions(+)
 create mode 100644 pkgs/by-name/ha/hass-bridge/package.nix
 create mode 100644 pkgs/by-name/ha/hass-bridge/test.py

diff --git a/pkgs/by-name/ha/hass-bridge/package.nix b/pkgs/by-name/ha/hass-bridge/package.nix
new file mode 100644
index 000000000000..fdeebdb034c7
--- /dev/null
+++ b/pkgs/by-name/ha/hass-bridge/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  networkmanager,
+  python3,
+  runCommand,
+}:
+
+let
+  python = python3.withPackages (ps: [ ps.websockets ]);
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hass-bridge";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "konradk";
+    repo = "hass";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sQWBX4avXEfOc900AYPZyHH9xNvBA5iB8+J6zqajPE8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  nativeCheckInputs = [ python ];
+
+  postPatch = ''
+    rm -r vendor
+  '';
+
+  dontBuild = true;
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    PYTHONNOUSERSITE=1 PYTHONDONTWRITEBYTECODE=1 python3 tests/test_bridge.py
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/hass-bridge "$out/libexec/hass-bridge"
+    makeWrapper ${python}/bin/python3 "$out/bin/hass-bridge" \
+      --add-flags "$out/libexec/hass-bridge" \
+      --prefix PATH : ${lib.makeBinPath [ networkmanager ]}
+    install -Dm644 README.md "$out/share/doc/hass-bridge/README.md"
+    runHook postInstall
+  '';
+
+  passthru.tests.protocol = runCommand "hass-bridge-protocol" { nativeBuildInputs = [ python3 ]; } ''
+    python3 ${./test.py} ${finalAttrs.finalPackage}/bin/hass-bridge
+    touch "$out"
+  '';
+
+  meta = {
+    description = "Home Assistant WebSocket bridge for the hass Quickshell plugin";
+    homepage = "https://github.com/konradk/hass";
+    changelog = "https://github.com/konradk/hass/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.JEFF7712 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hass-bridge";
+  };
+})
diff --git a/pkgs/by-name/ha/hass-bridge/test.py b/pkgs/by-name/ha/hass-bridge/test.py
new file mode 100644
index 000000000000..71eb19e29e89
--- /dev/null
+++ b/pkgs/by-name/ha/hass-bridge/test.py
@@ -0,0 +1,89 @@
+import json
+import queue
+import subprocess
+import sys
+import threading
+
+
+def main():
+    with subprocess.Popen(
+        [sys.argv[1], "--demo"],
+        stdin=subprocess.PIPE,
+        stdout=subprocess.PIPE,
+        text=True,
+    ) as process:
+        events = queue.Queue()
+
+        def read():
+            for line in process.stdout:
+                events.put(json.loads(line))
+
+        reader = threading.Thread(target=read, daemon=True)
+        reader.start()
+        pending = []
+
+        def send(command):
+            process.stdin.write(json.dumps({"protocolVersion": 1, **command}) + "\n")
+            process.stdin.flush()
+
+        def wait_for(predicate):
+            for index, event in enumerate(pending):
+                if predicate(event):
+                    return pending.pop(index)
+            for _ in range(100):
+                event = events.get(timeout=5)
+                assert event["protocolVersion"] == 1, event
+                if predicate(event):
+                    return event
+                pending.append(event)
+            raise AssertionError("expected protocol event was not emitted")
+
+        try:
+            send({"op": "config", "generation": 1})
+            wait_for(
+                lambda event: event["ev"] == "phase" and event["phase"] == "connected"
+            )
+            states = wait_for(lambda event: event["ev"] == "states")
+            lights = [
+                entity
+                for entity in states["entities"]
+                if entity["entity_id"].startswith("light.")
+            ]
+            assert lights, states
+            target_state = "off" if lights[0]["state"] == "on" else "on"
+            send(
+                {
+                    "op": "call_service",
+                    "generation": 1,
+                    "domain": "light",
+                    "service": f"turn_{target_state}",
+                    "entity_id": lights[0]["entity_id"],
+                    "tag": "packaged-light",
+                }
+            )
+            result = wait_for(
+                lambda event: (
+                    event["ev"] == "result" and event.get("tag") == "packaged-light"
+                )
+            )
+            assert result["ok"], result
+            changed = wait_for(
+                lambda event: (
+                    event["ev"] == "state_changed"
+                    and event["entity"]["entity_id"] == lights[0]["entity_id"]
+                )
+            )
+            assert changed["entity"]["state"] == target_state, changed
+        finally:
+            process.stdin.close()
+            try:
+                process.wait(timeout=5)
+            except subprocess.TimeoutExpired:
+                process.kill()
+                process.wait()
+            reader.join(timeout=1)
+        assert process.returncode == 0, process.returncode
+
+
+if __name__ == "__main__":
+    main()
