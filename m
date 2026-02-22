From: "Ron Yutkin" <ron@yutk.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add TwoUnderscorez
Date: Sun, 22 Feb 2026 20:01:10 +0000
Message-ID: <493113.patch.4ea99605f510@nixpkgs.nixlore.dev>
In-Reply-To: <493113@nixpkgs.nixlore.dev>
References: <493113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493113/commits/4ea99605f5109d1bfeba6b71a13f55b356dfe183
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 deb.nix                             | 13 -------------
 maintainers/maintainer-list.nix     |  9 +++++++++
 pkgs/by-name/jo/joycond/package.nix |  2 +-
 3 files changed, 10 insertions(+), 14 deletions(-)
 delete mode 100644 deb.nix

diff --git a/deb.nix b/deb.nix
deleted file mode 100644
index 73e753c902fb..000000000000
--- a/deb.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-let
-  pkgs = import ./default.nix {};
-  vm = pkgs.vmTools.diskImageFuns.ubuntu2204x86_64 {};
-  args = {
-    diskImage = vm;
-    diskImageFormat = "qcow2";
-    src = pkgs.ncurses.src;
-    name = "ncurses-deb";
-    buildInputs = [];
-    meta.description = "No descr";
-  };
-in
-  pkgs.releaseTools.debBuild args
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f645780eb509..89842f91e82a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27572,6 +27572,15 @@
     githubId = 131159000;
     name = "Nitin Passa";
   };
+  TwoUnderscorez = {
+    name = "Ron Yutkin";
+    github = "TwoUnderscorez";
+    githubId = 25303006;
+    email = "ron@yutk.in";
+    keys = [
+      { fingerprint = "3014 C3E7 2ED8 427C 6F75  CF51 839A D2F5 88D8 728D"; }
+    ];
+  };
   twz123 = {
     name = "Tom Wieczorek";
     email = "tom@bibbu.net";
diff --git a/pkgs/by-name/jo/joycond/package.nix b/pkgs/by-name/jo/joycond/package.nix
index 2cd948b4fb36..9d606a42eca3 100644
--- a/pkgs/by-name/jo/joycond/package.nix
+++ b/pkgs/by-name/jo/joycond/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     description = "Userspace daemon to combine joy-cons from the hid-nintendo kernel driver";
     mainProgram = "joycond";
     license = lib.licenses.gpl3Only;
-    maintainers = [];
+    maintainers = with lib.maintainers; [ TwoUnderscorez ];
     platforms = lib.platforms.linux;
   };
 }
