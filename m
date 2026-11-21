From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/duplicity: make the archive dir private
Date: Sat, 21 Nov 2026 13:47:01 +0000
Message-ID: <591319.patch.47ed830082bc@nixpkgs.nixlore.dev>
In-Reply-To: <591319@nixpkgs.nixlore.dev>
References: <591319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591319/commits/47ed830082bc8f75a009a595f9cac77c056b12db
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/backup/duplicity.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
index b4d9c94748d5..9fce2e66d8a4 100644
--- a/nixos/modules/services/backup/duplicity.nix
+++ b/nixos/modules/services/backup/duplicity.nix
@@ -225,6 +225,10 @@ in
           ProtectSystem = "strict";
           ProtectHome = "read-only";
           StateDirectory = baseNameOf stateDirectory;
+          # The archive dir holds unencrypted manifests and signatures, which
+          # list every backed-up path with its owner, mode and size.
+          StateDirectoryMode = "0700";
+          UMask = "0077";
         }
         // lib.optionalAttrs (localTarget != null) {
           ReadWritePaths = localTarget;
