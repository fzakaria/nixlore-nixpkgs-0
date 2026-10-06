From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: 3.0.0 -> 3.1.0
Date: Tue, 06 Oct 2026 21:11:36 +0000
Message-ID: <571055.patch.6a7d80c87f47@nixpkgs.nixlore.dev>
In-Reply-To: <571055@nixpkgs.nixlore.dev>
References: <571055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571055/commits/6a7d80c87f47d01709003f0805101b2b6c0c2582
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index d27be525effa..f466652c34d1 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "jellyfin-mpv-shim";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   # contains shaderpacks
   src = fetchPypi {
     pname = "jellyfin_mpv_shim";
     inherit version;
-    hash = "sha256-K4dmJ7/aNsxEWKLXY8RNvszmA8FstzD/Kh7M0wkU/Rs=";
+    hash = "sha256-ad6ZokTy8vxAVrgopK+DK9WQqOlEKssigA++68vuid4=";
   };
 
   nativeBuildInputs = [
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace jellyfin_mpv_shim/conf.py \
       --replace-fail "check_updates: bool = True" "check_updates: bool = False" \
-      --replace-fail "notify_updates: bool = True" "notify_updates: bool = False"
+      --replace-fail 'notify_updates: str = "default"' 'notify_updates: str = "disabled"'
     # python-mpv renamed to mpv with 1.0.4
     substituteInPlace pyproject.toml \
       --replace-fail "python-mpv" "mpv" \
