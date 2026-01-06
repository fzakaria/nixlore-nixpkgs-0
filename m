From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon-buggy: fix build with GCC 15
Date: Tue, 06 Jan 2026 13:59:55 +0000
Message-ID: <477444.patch.f834e66c7c04@nixpkgs.nixlore.dev>
In-Reply-To: <477444@nixpkgs.nixlore.dev>
References: <477444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477444/commits/f834e66c7c04deddddcd38191a1c3c18833264d2
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/moon-buggy/fix-signal-handler.patch    | 26 +++++++++++++++++++
 pkgs/by-name/mo/moon-buggy/package.nix        |  5 ++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/mo/moon-buggy/fix-signal-handler.patch

diff --git a/pkgs/by-name/mo/moon-buggy/fix-signal-handler.patch b/pkgs/by-name/mo/moon-buggy/fix-signal-handler.patch
new file mode 100644
index 000000000000..5aead04a7682
--- /dev/null
+++ b/pkgs/by-name/mo/moon-buggy/fix-signal-handler.patch
@@ -0,0 +1,26 @@
+diff --git a/configure b/configure
+index 536fc31..13622e7 100755
+--- a/configure
++++ b/configure
+@@ -4559,7 +4559,7 @@ else
+   echo "$as_me: failed program was:" >&5
+ sed 's/^/| /' conftest.$ac_ext >&5
+ 
+-ac_cv_type_signal=int
++ac_cv_type_signal=void
+ fi
+ rm -f conftest.err conftest.$ac_objext conftest.$ac_ext
+ fi
+diff --git a/signal.c b/signal.c
+index 8cbb774..2f16e30 100644
+--- a/signal.c
++++ b/signal.c
+@@ -47,7 +47,7 @@ unblock (void)
+ }
+ 
+ static void
+-install_signal (int signum, RETSIGTYPE (*handler) ())
++install_signal (int signum, RETSIGTYPE (*handler) (int))
+ /* Emulate the `signal' function via `sigaction'.  */
+ {
+   struct sigaction  action;
diff --git a/pkgs/by-name/mo/moon-buggy/package.nix b/pkgs/by-name/mo/moon-buggy/package.nix
index 96642b26bc12..47b75db9e2fe 100644
--- a/pkgs/by-name/mo/moon-buggy/package.nix
+++ b/pkgs/by-name/mo/moon-buggy/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
     sha256 = "0gyjwlpx0sd728dwwi7pwks4zfdy9rm1w1xbhwg6zip4r9nc2b9m";
   };
 
+  patches = [
+    # Newer GCC rejects assigning signal handlers to incompatible function pointers
+    ./fix-signal-handler.patch
+  ];
+
   meta = {
     description = "Simple character graphics game where you drive some kind of car across the moon's surface";
     mainProgram = "moon-buggy";
