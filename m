From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] system.services.(<name>.services)*: Make pkgs available
Date: Tue, 19 Aug 2025 18:16:07 +0000
Message-ID: <435060.patch.96111a65e269@nixpkgs.nixlore.dev>
In-Reply-To: <435060@nixpkgs.nixlore.dev>
References: <435060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435060/commits/96111a65e2698bfa89aa6ff5362eb92fcd90046c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should keep this, but let's make it work for now,
and then we can remove it later.
---
 nixos/modules/system/service/systemd/system.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index 92bf4d41abe8..49952b9c5227 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -51,9 +51,25 @@ in
           class = "service";
           modules = [
             ./service.nix
+
+            # TODO: Consider removing pkgs. Service modules can provide their own
+            #       dependencies.
+            {
+              # Extend portable services option
+              options.services = lib.mkOption {
+                type = types.attrsOf (
+                  types.submoduleWith {
+                    specialArgs.pkgs = pkgs;
+                    modules = [ ];
+                  }
+                );
+              };
+            }
           ];
           specialArgs = {
             # perhaps: features."systemd" = { };
+            # TODO: Consider removing pkgs. Service modules can provide their own
+            #       dependencies.
             inherit pkgs;
             systemdPackage = config.systemd.package;
           };
