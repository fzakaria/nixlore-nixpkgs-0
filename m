From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lyx: split qtWrapperArgs properly
Date: Mon, 02 Nov 2026 20:36:53 +0000
Message-ID: <582402.patch.40a4343be9b5@nixpkgs.nixlore.dev>
In-Reply-To: <582402@nixpkgs.nixlore.dev>
References: <582402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582402/commits/40a4343be9b50dab91398afbe1cc2344fb4c0b8d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lyx/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/lyx/package.nix b/pkgs/by-name/ly/lyx/package.nix
index cee7ff29b9b2..fc6a4784e8e1 100644
--- a/pkgs/by-name/ly/lyx/package.nix
+++ b/pkgs/by-name/ly/lyx/package.nix
@@ -50,7 +50,12 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   # python is run during runtime to do various tasks
-  qtWrapperArgs = [ " --prefix PATH : ${python3}/bin" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${python3}/bin"
+  ];
 
   meta = {
     changelog = "https://www.lyx.org/announce/${lib.replaceString "." "_" version}.txt";
