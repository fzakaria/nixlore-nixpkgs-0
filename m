From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-safehouse: init at 0.10.1
Date: Sun, 15 Mar 2026 21:05:36 +0000
Message-ID: <500211.patch.aac345d252c9@nixpkgs.nixlore.dev>
In-Reply-To: <500211@nixpkgs.nixlore.dev>
References: <500211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500211/commits/aac345d252c9b9bf6aad461c4eadbba96971f29e
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-safehouse/package.nix | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-safehouse/package.nix

diff --git a/pkgs/by-name/ag/agent-safehouse/package.nix b/pkgs/by-name/ag/agent-safehouse/package.nix
new file mode 100644
index 000000000000..ca43776cf6ec
--- /dev/null
+++ b/pkgs/by-name/ag/agent-safehouse/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "safehouse";
+  version = "0.10.1";
+
+  src = fetchFromGitHub {
+    owner = "eugene1g";
+    repo = "agent-safehouse";
+    rev = "v" + version;
+    hash = "sha256-Nm04UnyQ2mVLkIIEspDd2vbdcJxZ17MH07fW6PvokJI=";
+  };
+
+  postPatch = "patchShebangs scripts bin";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  buildPhase = ''
+    runHook preBuild
+    scripts/generate-dist.sh
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 dist/safehouse.sh $out/bin/safehouse
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Sandbox your local AI agents so they can read/write only what they need";
+    homepage = "https://github.com/eugene1g/agent-safehouse";
+    mainProgram = "safehouse";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ myzel394 ];
+  };
+}
