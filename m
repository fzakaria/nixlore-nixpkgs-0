From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.charpand_openprovider: init at 1.1.2
Date: Mon, 12 Oct 2026 14:30:19 +0000
Message-ID: <573218.patch.05f3825251e4@nixpkgs.nixlore.dev>
In-Reply-To: <573218@nixpkgs.nixlore.dev>
References: <573218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573218/commits/05f3825251e419acda512c58b2e49582ffa93643
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_0198LmaCqyKjpqxkjsu6RMk6
---
 .../networking/cluster/terraform-providers/default.nix   | 6 ++++++
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index c55a27edcda8..bc0b676a0d57 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
+  buildGoLatestModule,
   fetchFromGitHub,
   fetchFromGitLab,
   callPackage,
@@ -117,6 +118,11 @@ let
             CGO_ENABLED = "1";
           };
         });
+    # From version 1.0.2, `go.mod` requires Go 1.27 (version 1.1.2 requires Go 1.27.1).
+    # Remove this override when `buildGoModule` uses Go 1.27.1 or newer.
+    charpand_openprovider = automated-providers.charpand_openprovider.override {
+      mkProviderGoModule = buildGoLatestModule;
+    };
   };
 
   # Put all the providers we not longer support in this list.
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index d5387bba6fad..ff3149f8aba6 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -163,6 +163,15 @@
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-SO3CX7pZ+q7ytz/55cxTPlW7ByY1zKhxkQxMiqAvm8o="
   },
+  "charpand_openprovider": {
+    "hash": "sha256-hrlQgjGEEn/Uuh0qe1YMzWT5lTSkSSgN0ROpPIASgaA=",
+    "homepage": "https://registry.terraform.io/providers/charpand/openprovider",
+    "owner": "charpand",
+    "repo": "terraform-provider-openprovider",
+    "rev": "v1.1.2",
+    "spdx": "MIT",
+    "vendorHash": "sha256-9Rpo8CW5djm60Fsum3maWMptoNc9VS1u6VDQ6E+oLDU="
+  },
   "checkly_checkly": {
     "hash": "sha256-rbIOAbrZ3eISHsHEqicYz8zj5oSPT5Cu3gEgJOxgMWw=",
     "homepage": "https://registry.terraform.io/providers/checkly/checkly",
