From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Sun, 02 Nov 2025 03:36:11 +0000
Message-ID: <457703.patch.1c84e866a8ca@nixpkgs.nixlore.dev>
In-Reply-To: <457703@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703/commits/1c84e866a8ca85bf11404e09af1d993f3898cf7f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In v9.8, coreutils began linking against CoreFoundation. Doing so always
adds the `__CF_USER_TEXT_ENCODING` to the environment of the running
program. This means that `env -i env` is not empty, since the second
invocation adds that environment var. Coreutils v9.9 included a change
to more narrowly link CoreFoundation, but with singleBinary it is, of
course, always linked-in. As such, disable and assert against enabling
`singleBinary` on Darwin since it results in incorrect behavior. FWIW,
neither Homebrew nor MacPorts enables single-binary.

See https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79714
---
 pkgs/by-name/co/coreutils/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
index ff1ff75822ee..07eee435f6f5 100644
--- a/pkgs/by-name/co/coreutils/package.nix
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -22,7 +22,7 @@
   withOpenssl ? !minimal,
   openssl,
   withPrefix ? false,
-  singleBinary ? "symlinks", # you can also pass "shebangs" or false
+  singleBinary ? (if stdenv.hostPlatform.isDarwin then false else "symlinks"), # you can also pass "shebangs" or false
   pkgsStatic,
 }:
 
@@ -32,6 +32,7 @@
 
 assert aclSupport -> acl != null;
 assert selinuxSupport -> libselinux != null && libsepol != null;
+assert stdenv.hostPlatform.isDarwin -> singleBinary == false; # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79714
 
 let
   inherit (lib)
