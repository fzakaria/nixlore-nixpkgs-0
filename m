From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 18:38:37 +0000
Message-ID: <446307.rc2386264961@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384116925@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384116925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2386264961
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -843,119 +798,144 @@ in
> [...]
> +            )
> +          // builtins.listToAttrs (
>              map
> -              (dirName: {
> +              (scenarioFile: {
>                  inherit cfg;
> -                name = lib.strings.normalizePath dirName;
> +                name = lib.strings.normalizePath "${localScenariosDir}/${builtins.unsafeDiscardStringContext (builtins.baseNameOf scenarioFile)}";

I tried to reproduce the behaviour in `nix repl`:
```nix
nix-repl> pkgs = import <nixpkgs> {};
Added pkgs.

nix-repl> lib = pkgs.lib;
Added lib.

nix-repl> format = pkgs.formats.yaml {};
Added format.

nix-repl> localScenariosMap = map (format.generate "test-file.yaml") ["opt1" "opt2"];
Added localScenariosMap.

nix-repl> map (builtins.baseNameOf) localScenariosMap
[

"msmvqxairi5g76fvrmv0880ymm5gnycb-test-file.yaml"
  "8bg2a76d6p6rcn2cymcjc2lcszg5jv1k-test-file.yaml"
]

nix-repl>
```
and if I'm understanding it correctly, the final entry for `name` would be:
- `${localScenariosDir}/msmvqxairi5g76fvrmv0880ymm5gnycb-test-file.yaml` and
- `${localScenariosDir}/8bg2a76d6p6rcn2cymcjc2lcszg5jv1k-test-file.yaml`
in this case.

Here's the input I did which you can simply copy+paste into `nix repl`:
```nix
pkgs = import <nixpkgs> {};
lib = pkgs.lib;
format = pkgs.formats.yaml {};
localScenariosMap = map (format.generate "test-file.yaml") ["opt1" "opt2"];
map (builtins.baseNameOf) localScenariosMap
```
So I don't think that there will be a conflict but feel free to correct me https://tornaxo7.de/emojis/thonk.png
