From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/throne: allow resolve1.flush-caches action
Date: Fri, 20 Nov 2026 09:35:00 +0000
Message-ID: <590781.patch.a38bd5bc24bc@nixpkgs.nixlore.dev>
In-Reply-To: <590781@nixpkgs.nixlore.dev>
References: <590781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590781/commits/a38bd5bc24bc9b00d76f05abd46c70bbf166d0dd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/throne.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/throne.nix b/nixos/modules/programs/throne.nix
index a64178c77757..633d09f13cdc 100644
--- a/nixos/modules/programs/throne.nix
+++ b/nixos/modules/programs/throne.nix
@@ -72,10 +72,11 @@ in
           ''
             polkit.addRule(function(action, subject) {
               const allowedActionIds = [
+                "org.freedesktop.resolve1.flush-caches",
                 "org.freedesktop.resolve1.revert",
-                "org.freedesktop.resolve1.set-domains",
                 "org.freedesktop.resolve1.set-default-route",
-                "org.freedesktop.resolve1.set-dns-servers"
+                "org.freedesktop.resolve1.set-dns-servers",
+                "org.freedesktop.resolve1.set-domains"
               ];
 
               if (allowedActionIds.indexOf(action.id) !== -1) {
