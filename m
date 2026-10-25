From: "ymstnt" <ymstnt@ymstnt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hifile: add missing dependency
Date: Sun, 25 Oct 2026 19:34:52 +0000
Message-ID: <578956.patch.fc3bada2f204@nixpkgs.nixlore.dev>
In-Reply-To: <578956@nixpkgs.nixlore.dev>
References: <578956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578956/commits/fc3bada2f2045fa76320453b24a9b45f94c4a71e
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 544e32ef8242..9218a11291af 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -30,6 +30,8 @@ appimageTools.wrapType2 {
     echo "StartupWMClass=app.hifile.www.HiFile" >> $out/share/applications/HiFile.desktop
   '';
 
+  extraPkgs = pkgs: [ pkgs.libgpg-error ];
+
   passthru.updateScript = ./update.sh;
 
   meta = {
