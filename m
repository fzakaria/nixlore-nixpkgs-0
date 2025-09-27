From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 19:27:02 +0000
Message-ID: <446307.rc2384290002@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384104772@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384104772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384290002
X-GitHub-Login: nicomem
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

Reading the documentation on [string context](https://nix.dev/manual/nix/2.31/language/string-context), this does not seem to be a function we should need to call except on low-level code, and could remove information from the string's origin/dependencies.

So I think it would be better to remove them except we find a reason to keep them
