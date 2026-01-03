From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile_1_8, guile_2_0: set std=gnu17 to fix build with gcc15
Date: Sat, 03 Jan 2026 22:20:27 +0000
Message-ID: <476723.patch.885e8eb4d9db@nixpkgs.nixlore.dev>
In-Reply-To: <476723@nixpkgs.nixlore.dev>
References: <476723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476723/commits/885e8eb4d9db264e8d0881b307311c964566d2d0
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/1.8.nix | 4 ++++
 pkgs/development/interpreters/guile/2.0.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/interpreters/guile/1.8.nix b/pkgs/development/interpreters/guile/1.8.nix
index 55ef0d6a781d..3bc734fd12fc 100644
--- a/pkgs/development/interpreters/guile/1.8.nix
+++ b/pkgs/development/interpreters/guile/1.8.nix
@@ -65,6 +65,10 @@ stdenv.mkDerivation rec {
     ./CVE-2016-8605.patch
   ];
 
+  env = {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   preBuild = ''
     sed -e '/lt_dlinit/a  lt_dladdsearchdir("'$out/lib'");' -i libguile/dynl.c
   '';
diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
index a5632c370cd9..ef473214c324 100644
--- a/pkgs/development/interpreters/guile/2.0.nix
+++ b/pkgs/development/interpreters/guile/2.0.nix
@@ -116,6 +116,10 @@ builder rec {
     "--without-threads"
   ];
 
+  env = {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   postInstall = ''
     wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
   ''
