From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/prosody:_substitute_environment_variables?= =?utf-8?q?_to_allow_securely_loa=E2=80=A6?=
Date: Sun, 21 Sep 2025 16:53:55 +0000
Message-ID: <431286.c3316116973@nixpkgs.nixlore.dev>
In-Reply-To: <431286@nixpkgs.nixlore.dev>
References: <431286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431286#issuecomment-3316116973
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add a symbolic link to automatically load all certificates?
```diff
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index ce55056710e2..26222328f941 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -982,6 +982,7 @@ in
         ${pkgs.envsubst}/bin/envsubst -i ${
           config.environment.etc."prosody/prosody.cfg.lua".source
         } -o /run/prosody/prosody.cfg.lua
+        ln -s /etc/prosody/certs /run/prosody/certs
       '';
       serviceConfig = mkMerge [
         {
```
