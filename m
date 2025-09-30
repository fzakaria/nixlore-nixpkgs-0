From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] man-db: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:24 +0000
Message-ID: <447520.patch.2b5402ee3d25@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/2b5402ee3d25bc5af19ad9261317f1a53207babb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-db/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 0b173b013f7b..48eea3fbfdef 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -91,7 +91,12 @@ stdenv.mkDerivation rec {
     configureFlagsArray+=("--with-sections=1 n l 8 3 0 2 5 4 9 6 7")
   '';
 
-  postInstall = ''
+  ${if stdenv.hostPlatform.isCygwin then "postInstall" else null} = ''
+    mv "$out"/lib/bin/* "$out"/bin/
+    rmdir "$out"/lib/bin
+  '';
+
+  ${if stdenv.hostPlatform.isCygwin then "postFixup" else "postInstall"} = ''
     # apropos/whatis uses program name to decide whether to act like apropos or whatis
     # (multi-call binary). `apropos` is actually just a symlink to whatis. So we need to
     # make sure that we don't wrap symlinks (since that changes argv[0] to the -wrapped name)
