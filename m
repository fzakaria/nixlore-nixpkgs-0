From: "Maiko Tan" <maiko.tan.coding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rime-prelude: init at 541e03e0
Date: Sat, 21 Mar 2026 03:01:27 +0000
Message-ID: <501829.patch.a4eabcebc065@nixpkgs.nixlore.dev>
In-Reply-To: <501829@nixpkgs.nixlore.dev>
References: <501829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501829/commits/a4eabcebc065e96132008303d2a08e98ae562fbf
X-GitHub-Login: MaikoTan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-prelude/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ri/rime-prelude/package.nix

diff --git a/pkgs/by-name/ri/rime-prelude/package.nix b/pkgs/by-name/ri/rime-prelude/package.nix
new file mode 100644
index 000000000000..83ed2918bac8
--- /dev/null
+++ b/pkgs/by-name/ri/rime-prelude/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "rime-prelude";
+  version = "0-unstable-2026-03-21";
+
+  src = fetchFromGitHub {
+    owner = "rime";
+    repo = "rime-prelude";
+    rev = "541e03e0f36ff42318848046a3b61ac47483dca3";
+    hash = "sha256-8eJc1n935KjmjvDRFksZKErt694keDeDxFRvzs++luQ=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r * $out/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Essential files for building up your Rime configuration";
+    homepage = "https://github.com/rime/rime-prelude";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ maikotan ];
+    platforms = lib.platforms.all;
+  };
+}
