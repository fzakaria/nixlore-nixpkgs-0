From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/nix-store-veritysetup: enable image.repart
Date: Thu, 19 Nov 2026 06:35:31 +0000
Message-ID: <590246.patch.e95f18b64a48@nixpkgs.nixlore.dev>
In-Reply-To: <590246@nixpkgs.nixlore.dev>
References: <590246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590246/commits/e95f18b64a48e748ab6ec9e408ce68d854ed00d5
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 28e11f6fec06, importing the module without enabling it does
nothing.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/tests/nix-store-veritysetup.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/nix-store-veritysetup.nix b/nixos/tests/nix-store-veritysetup.nix
index 084b68c58616..43cbbe0c8c29 100644
--- a/nixos/tests/nix-store-veritysetup.nix
+++ b/nixos/tests/nix-store-veritysetup.nix
@@ -14,6 +14,7 @@
       ];
 
       image.repart = {
+        enable = true;
         name = "nix-store";
         partitions = {
           "nix-store" = {
