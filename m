From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.tasansga_lldap: init at 0.4.3
Date: Mon, 12 Oct 2026 14:30:01 +0000
Message-ID: <573215.patch.e3df06a1d873@nixpkgs.nixlore.dev>
In-Reply-To: <573215@nixpkgs.nixlore.dev>
References: <573215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573215/commits/e3df06a1d873b4bd93bff9dabe7dbc0b9a29a551
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_0198LmaCqyKjpqxkjsu6RMk6
---
 .../networking/cluster/terraform-providers/default.nix   | 5 +++++
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index bc0b676a0d57..501c4039178a 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -123,6 +123,11 @@ let
     charpand_openprovider = automated-providers.charpand_openprovider.override {
       mkProviderGoModule = buildGoLatestModule;
     };
+    # The `main` package of the provider is not at the root of the repository.
+    # The repository also has a CLI, which is not built here.
+    tasansga_lldap = automated-providers.tasansga_lldap.overrideAttrs (_: {
+      subPackages = [ "cmd/terraform-provider-lldap" ];
+    });
   };
 
   # Put all the providers we not longer support in this list.
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 81b879585fa1..2d05b6cceda0 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -1336,6 +1336,15 @@
     "spdx": "MIT",
     "vendorHash": "sha256-rD4W2PkRrIQfACm8UWdF0yfZ+Qc5hTjH1lA6U7GJxpE="
   },
+  "tasansga_lldap": {
+    "hash": "sha256-P87NPce4yd9uQG76oNJcs07y74WvC9ZZR0IbaTOZU58=",
+    "homepage": "https://registry.terraform.io/providers/tasansga/lldap",
+    "owner": "tasansga",
+    "repo": "terraform-provider-lldap",
+    "rev": "v0.4.4",
+    "spdx": "MPL-2.0",
+    "vendorHash": "sha256-5kRtjoxe0p3kt4/nNqR///jMm4x6PdoRUOdciqhp58s="
+  },
   "telmate_proxmox": {
     "hash": "sha256-uZxq/vrvhqvi897G/rxFK89dV+zsvcks9oZf1V28NwA=",
     "homepage": "https://registry.terraform.io/providers/Telmate/proxmox",
