From: "Maiko Sinkyaet Tan" <maiko.tan.coding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rime-flypy: init at ea9455f2
Date: Sat, 21 Mar 2026 03:01:28 +0000
Message-ID: <501829.patch.82b7bed1feaf@nixpkgs.nixlore.dev>
In-Reply-To: <501829@nixpkgs.nixlore.dev>
References: <501829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501829/commits/82b7bed1feafa3b0553ef605695ee08ebb9995de
X-GitHub-Login: MaikoTan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-flypy/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ri/rime-flypy/package.nix

diff --git a/pkgs/by-name/ri/rime-flypy/package.nix b/pkgs/by-name/ri/rime-flypy/package.nix
new file mode 100644
index 000000000000..0ab81fbf0fda
--- /dev/null
+++ b/pkgs/by-name/ri/rime-flypy/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  librime,
+  rime-prelude,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "rime-flypy";
+  version = "0-unstable-2025-12-27";
+  src = fetchFromGitHub {
+    owner = "cubercsl";
+    repo = "rime-flypy";
+    rev = "ea9455f25995a2878485c85b111c34a2a897adac";
+    sha256 = "sha256-Lw54pNXUzsVv9OFp7c5Bf+pCCA0DWTslSTrN/raX9CM=";
+  };
+
+  nativeBuildInputs = [ librime ];
+  prePatch = "cp -r ${rime-prelude}/* .";
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Flypy phonetic=graphic input method for rime";
+    homepage = "https://github.com/cubercsl/rime-flypy";
+
+    # Packages are assumed unfree unless explicitly indicated otherwise
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ maikotan ];
+    platforms = lib.platforms.all;
+  };
+}
