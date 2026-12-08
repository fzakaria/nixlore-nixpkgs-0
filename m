From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swiftPackages.swift: allow the toolchain name to be customized
Date: Tue, 08 Dec 2026 15:48:35 +0000
Message-ID: <599390.patch.3def15d744e6@nixpkgs.nixlore.dev>
In-Reply-To: <599390@nixpkgs.nixlore.dev>
References: <599390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599390/commits/3def15d744e6eef2b46e5553d5a936e42735de4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51478ed727efaf35ac01aac92c6ab9542054e208)
---
 pkgs/development/compilers/swift/by-name/sw/swift/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index d2cfc494e6e3..227ecd4c007e 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -27,6 +27,7 @@
   swift_release,
   enableRepl ? true, # Whether to build and include LLDB for the Swift REPL.
   # Toolchain options.
+  toolchain-name ? "swift" + lib.removePrefix "swiftc" (lib.getName swiftc),
   enableClangTools ? false,
   enableDocC ? false,
   enableLlvmTools ? false,
@@ -117,7 +118,7 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "swift" + lib.removePrefix "swiftc" (lib.getName swiftc);
+  pname = toolchain-name;
   version = swift_release;
 
   outputs = [
