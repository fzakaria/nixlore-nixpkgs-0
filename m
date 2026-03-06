From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-flakes: declare default for nix.registry.*.from in option
Date: Fri, 06 Mar 2026 22:43:02 +0000
Message-ID: <497386.patch.14837ab3dc27@nixpkgs.nixlore.dev>
In-Reply-To: <497386@nixpkgs.nixlore.dev>
References: <497386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497386/commits/14837ab3dc27abfc24a169dbf083cf2987d0befd
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- reducing the priority of the nixpkgs provided default
- making the default visible in generated documentations
---
 nixos/modules/config/nix-flakes.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
index 1a7b2724b486..0ab97e218943 100644
--- a/nixos/modules/config/nix-flakes.nix
+++ b/nixos/modules/config/nix-flakes.nix
@@ -46,6 +46,10 @@ in
               options = {
                 from = mkOption {
                   type = referenceAttrs;
+                  default = {
+                    type = "indirect";
+                    id = name;
+                  };
                   example = {
                     type = "indirect";
                     id = "nixpkgs";
@@ -88,10 +92,6 @@ in
                 };
               };
               config = {
-                from = mkDefault {
-                  type = "indirect";
-                  id = name;
-                };
                 to = mkIf (config.flake != null) (
                   mkDefault (
                     {
