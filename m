From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/bind: supplement missing description on `services.bind.domains.<name>.bindZoneOptions`
Date: Thu, 21 May 2026 06:51:38 +0000
Message-ID: <522500.patch.45ffbb8c5556@nixpkgs.nixlore.dev>
In-Reply-To: <522500@nixpkgs.nixlore.dev>
References: <522500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522500/commits/45ffbb8c5556c7c54f7e2ac0258ac81fced679e8
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 nixos/modules/services/networking/bind.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index e38e6630ea5c..1b5c799edffc 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -664,7 +664,12 @@ in
                   Mutable zone files, copying them to the `services.bind.directory` during preStart to allow for dynamic DNS
                   (DDNS) updates at runtime
                 '';
-                bindZoneOptions = lib.mkOption { type = lib.types.submodule bindZoneOptions; };
+                bindZoneOptions = lib.mkOption {
+                  type = lib.types.submodule bindZoneOptions;
+                  description = ''
+                    List of zones we claim authority over.
+                  '';
+                };
                 soa = {
                   mName = lib.mkOption {
                     type = lib.types.str;
