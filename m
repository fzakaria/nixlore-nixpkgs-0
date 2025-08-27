From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] HACK: testing segfault in dotnetCorePackages.dotnet_10.vmr
Date: Wed, 27 Aug 2025 18:55:22 +0000
Message-ID: <437620.patch.30e19ecf0ab9@nixpkgs.nixlore.dev>
In-Reply-To: <437620@nixpkgs.nixlore.dev>
References: <437620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437620/commits/30e19ecf0ab94660a85f25dbd33be4625649c150
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/stage1.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/stage1.nix b/pkgs/development/compilers/dotnet/stage1.nix
index 056159ff4c4e..947813e2f2c7 100644
--- a/pkgs/development/compilers/dotnet/stage1.nix
+++ b/pkgs/development/compilers/dotnet/stage1.nix
@@ -30,6 +30,11 @@ let
         passthru = old.passthru or { } // {
           inherit (stage0.vmr) fetch-drv fetch-deps;
         };
+      } // lib.optionalAttrs (lib.versionAtLeast old.version "10") {
+        buildPhase = ":";
+        installPhase = ''
+          mkdir "$out" "$man" "$debug"
+        '';
       });
 
 in
