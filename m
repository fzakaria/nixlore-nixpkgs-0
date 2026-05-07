From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromium,chromedriver: fix building M148 by using newer Rust
Date: Thu, 07 May 2026 13:05:20 +0000
Message-ID: <517678.patch.5d83b469e164@nixpkgs.nixlore.dev>
In-Reply-To: <517678@nixpkgs.nixlore.dev>
References: <517678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517678/commits/5d83b469e16422c97f9ff8b16c7c46e4c2cad70a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
[2259/12669] RUST obj/base/logging/librust_logger_5c984a66.rlib [...]
FAILED: [code=1] obj/base/logging/librust_logger_5c984a66.rlib [...]
error[E0658]: use of unstable library feature `file_with_nul`
~~~
---
 .../applications/networking/browsers/chromium/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 3993ae85e0a2..d8079ec98eb2 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -91,6 +91,14 @@ let
           nodejs = pkgsBuildHost.nodejs_24;
         };
       }
+      // lib.optionalAttrs (lib.versionAtLeast upstream-info.version "148") {
+        buildPackages = buildPackages // {
+          rustc = buildPackages.rustPackages_1_94.rustc;
+        };
+        pkgsBuildBuild = pkgsBuildBuild // {
+          rustc = pkgsBuildBuild.rustPackages_1_94.rustc;
+        };
+      }
     );
 
     browser = callPackage ./browser.nix {
