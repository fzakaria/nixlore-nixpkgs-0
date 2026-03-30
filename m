From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.evalModules: make finalModules available like extendModules
Date: Mon, 30 Mar 2026 11:31:22 +0000
Message-ID: <504968.patch.258046078842@nixpkgs.nixlore.dev>
In-Reply-To: <504968@nixpkgs.nixlore.dev>
References: <504968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504968/commits/258046078842ff4dd9b3ea6c66601317cac4bebd
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already offer extendModules.

But we have no way to offer the final result in a way that is importable
somewhere else.

While this is not usually all that useful for a system config, this
would be very useful in making systems of separately evaluated
submodules that export other modules to integrate themselves with nixos

e.g. it would allow me to remove mkInstallModule entirely from this
project https://github.com/BirdeeHub/nix-wrapper-modules/discussions/370
---
 lib/modules.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index ff286ad7c4b2..56dfa892462b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -247,6 +247,7 @@ let
         config = {
           _module.args = {
             inherit extendModules;
+            finalModules = regularModules;
             moduleType = type;
           };
           _module.specialArgs = specialArgs;
