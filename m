From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: unbreak M159
Date: Wed, 09 Dec 2026 00:22:48 +0000
Message-ID: <599647.patch.f713d0e0a50f@nixpkgs.nixlore.dev>
In-Reply-To: <599647@nixpkgs.nixlore.dev>
References: <599647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599647/commits/f713d0e0a50f5db91e83a701480e49a25f063fbf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: build failure is specific to 26.05
---
 pkgs/applications/networking/browsers/chromium/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 6befa2307aa7..490134b5cfd9 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -1285,6 +1285,10 @@ let
         # [...]
         libyuv_use_sme = false;
       }
+      // lib.optionalAttrs (chromiumVersionAtLeast "159") {
+        # clang diagnosed error: error: unsupported argument 'alloc-token' to option '-fsanitize='
+        use_alloc_token = false;
+      }
       // lib.optionalAttrs ungoogled (lib.importTOML ./ungoogled-flags.toml)
       // (extraAttrs.gnFlags or { })
     );
