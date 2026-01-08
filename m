From: "dolphinau" <alexandre.tullot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zammad: add gpg option
Date: Thu, 08 Jan 2026 10:43:20 +0000
Message-ID: <478033.patch.5168b4fe7617@nixpkgs.nixlore.dev>
In-Reply-To: <478033@nixpkgs.nixlore.dev>
References: <478033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478033/commits/5168b4fe7617607e23c15b5ec14dcf34b8f671f2
X-GitHub-Login: dolphinau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnupg package is needed by zammad-web.service to make the gpg integration work
---
 nixos/modules/services/development/zammad.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 6b91626c07da..0292d0c376a2 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -183,6 +183,12 @@ in
         };
       };
 
+      gpg = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether the zammad web service needs to use the gpg integration.";
+      };
+
       secretKeyBaseFile = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
@@ -330,6 +336,7 @@ in
         # loading all the gems takes time
         TimeoutStartSec = 1200;
       };
+      path = lib.optionals cfg.gpg [ pkgs.gnupg ];
       after = [
         "network.target"
         "systemd-tmpfiles-setup.service"
