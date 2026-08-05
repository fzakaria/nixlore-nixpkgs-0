From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Wed, 05 Aug 2026 19:24:11 +0000
Message-ID: <540530.r4867980567@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#pullrequestreview-4867980567
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error:
```
error:
       … while calling the 'head' builtin
         at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/lib/attrsets.nix:1719:13:
         1718|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1719|             head values
             |             ^
         1720|           else

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/lib/modules.nix:1149:7:
         1148|     // {
         1149|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1150|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source/nixos/modules/system/boot/systemd/tmpfiles.nix':

       … while evaluating the option `systemd.tmpfiles.settings."10-noctalia-greeter"."/var/lib/noctalia-greeter/greeter.toml"."L+".argument':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `systemd.tmpfiles.settings."10-noctalia-greeter"."/var/lib/noctalia-greeter/greeter.toml"."L+".argument' is not of type `string'. Definition values:
       - In `/nix/store/26agy94g55wphp0jk1zl4ggvvn0wmma5-source/nixos/modules/services/display-managers/noctalia-greeter.nix': <derivation greeter.toml>
 ```
 `settings.displaymanager` entry for context:
 ```nix
       noctalia-greeter = {
        enable = true;
        settings = {
          keyboard = {
            layout = "vou,de";
            variant = ",neo_qwertz";
            options = "grp:ctrls_toggle";
            numlock = true;
          };
        };
```
