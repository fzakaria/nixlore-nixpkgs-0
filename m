From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages_3_4.nokogiri: use llvmPackages_19.stdenv
Date: Fri, 10 Oct 2025 00:41:32 +0000
Message-ID: <450512.patch.9d4e5e1dc0ac@nixpkgs.nixlore.dev>
In-Reply-To: <450512@nixpkgs.nixlore.dev>
References: <450512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450512/commits/9d4e5e1dc0ac64c9927ea8a256c4502a1e5541f0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some issues with the latest switch to llvm 21 when building
the gem. Stick to previous default (19) for now.

Fixes #449970
---
 pkgs/development/ruby-modules/gem-config/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index cda51cac1213..8cb97b6f56ea 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -123,6 +123,7 @@
   libsysprof-capture,
   imlib2,
   autoSignDarwinBinariesHook,
+  llvmPackages_19,
 }@args:
 
 let
@@ -818,6 +819,7 @@ in
         ];
       }
       // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+        stdenv = llvmPackages_19.stdenv;
         buildInputs = [ libxml2 ];
 
         # libxml 2.12 upgrade requires these fixes
