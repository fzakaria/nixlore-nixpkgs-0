From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: switch from `replace` to `replace-fail`
Date: Sun, 08 Nov 2026 22:40:12 +0000
Message-ID: <585158.patch.0919e9abe2b2@nixpkgs.nixlore.dev>
In-Reply-To: <585158@nixpkgs.nixlore.dev>
References: <585158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585158/commits/0919e9abe2b2ae3d822737763a430c82f05c7f25
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 60eea4f51325..d866d09de4d5 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -262,7 +262,7 @@ pipe
       # insert into default search paths.
       + optionalString hostPlatform.isDarwin ''
         substituteInPlace gcc/config/darwin-c.cc \
-          --replace 'if (stdinc)' 'if (0)'
+          --replace-fail 'if (stdinc)' 'if (0)'
 
         substituteInPlace libgcc/config/t-slibgcc-darwin \
           --replace "-install_name @shlib_slibdir@/\$(SHLIB_INSTALL_NAME)" "-install_name ''${!outputLib}/lib/\$(SHLIB_INSTALL_NAME)"
