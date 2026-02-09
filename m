From: "wyatt" <wyatt@wwalker.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elastic-agent: init at 9.2.4
Date: Mon, 09 Feb 2026 14:56:16 +0000
Message-ID: <488750.patch.576a800171a5@nixpkgs.nixlore.dev>
In-Reply-To: <488750@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750/commits/576a800171a5a632cbe40f2cf386c53e107fe9a6
X-GitHub-Login: rwyattwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elastic-agent/package.nix | 55 +++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/el/elastic-agent/package.nix

diff --git a/pkgs/by-name/el/elastic-agent/package.nix b/pkgs/by-name/el/elastic-agent/package.nix
new file mode 100644
index 000000000000..bd157b72bb31
--- /dev/null
+++ b/pkgs/by-name/el/elastic-agent/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  autoPatchelfHook,
+  lib,
+  fetchzip,
+}:
+let
+  version = "9.2.4";
+in
+stdenv.mkDerivation {
+  pname = "elastic-agent";
+  inherit version;
+  src = fetchzip {
+    url =
+      {
+        x86_64-linux = "https://artifacts.elastic.co/downloads/beats/elastic-agent/elastic-agent-${version}-linux-x86_64.tar.gz";
+        aarch64-linux = "https://artifacts.elastic.co/downloads/beats/elastic-agent/elastic-agent-${version}-linux-arm64.tar.gz";
+      }
+      .${stdenv.hostPlatform.system}
+        or (throw "elastic-agent: unsupported system ${stdenv.hostPlatform.system}");
+    hash =
+      {
+        x86_64-linux = "sha256-NR+86/mss/Kol1AQX1orNHjI6GouHWg8UkQj4xO65qo=";
+        aarch64-linux = "sha256-cN3yEyD/aKp5kvNF2zr1gfSrQo0ZBWuZq3mJftzfgbo=";
+      }
+      .${stdenv.hostPlatform.system}
+        or (throw "elastic-agent: unsupported system ${stdenv.hostPlatform.system}");
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/elastic-agent $out/bin
+    cp -r $src/* $out/share/elastic-agent/
+    ln -s $out/share/elastic-agent/elastic-agent $out/bin/elastic-agent
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Elastic Agent";
+    homepage = "https://www.elastic.co/elastic-agent";
+    mainProgram = "elastic-agent";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    license = lib.licenses.elastic20;
+    maintainers = [ lib.maintainers.rwyattwalker ];
+  };
+}
