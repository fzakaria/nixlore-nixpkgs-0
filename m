From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] openscad-unstable: fix use of our lib3mf cmake export
Date: Sun, 21 Sep 2025 22:00:04 +0000
Message-ID: <445078.patch.c2172a75745b@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078/commits/c2172a75745b4a082bc4c600251f858671cfb41f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index b5d73abc4b0e..7f64438b8078 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -57,6 +57,13 @@ clangStdenv.mkDerivation rec {
 
   patches = [ ./test.diff ];
 
+  # fix use of our lib3mf cmake export instead of finder
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "Lib3MF" \
+      "lib3mf"
+  '';
+
   nativeBuildInputs = [
     (python3.withPackages (
       ps: with ps; [
