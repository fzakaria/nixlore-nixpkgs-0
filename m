From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/moonshine: use multi-user.target instead of default.target
Date: Wed, 09 Dec 2026 22:00:30 +0000
Message-ID: <600043.patch.e51623157074@nixpkgs.nixlore.dev>
In-Reply-To: <600043@nixpkgs.nixlore.dev>
References: <600043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600043/commits/e516231570746843fad2511ae63b07af92349540
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`default.target` is usually never the right choice.

See [systemd.special(7)](https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#default.target).
---
 nixos/modules/services/networking/moonshine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index c90630b9ebd1..0cd613631455 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -164,7 +164,7 @@ in
 
       services."moonshine@${cfg.user}" = {
         overrideStrategy = "asDropin";
-        wantedBy = [ "default.target" ];
+        wantedBy = [ "multi-user.target" ];
         path = cfg.extraPackages;
         environment = cfg.environment;
         serviceConfig.ExecStart = [
