From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] nixos/tests/litellm: inherit maintainers from package
Date: Fri, 23 Oct 2026 07:24:03 +0000
Message-ID: <577695.patch.9f441ab6fe99@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/9f441ab6fe999c9818f17523d0f9035ab9234524
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/tests/litellm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/litellm.nix b/nixos/tests/litellm.nix
index 1cff18d28a7b..3012e3a8c796 100644
--- a/nixos/tests/litellm.nix
+++ b/nixos/tests/litellm.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ pkgs, ... }:
 let
   mainPort = "8080";
 in
@@ -23,6 +23,6 @@ in
   '';
 
   meta = {
-    maintainers = [ ];
+    inherit (pkgs.litellm.meta) maintainers;
   };
 }
