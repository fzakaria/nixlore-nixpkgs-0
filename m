From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 12:10:04 +0000
Message-ID: <446307.rc2384104772@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384104772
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

Not sure what the `builtins.unsafeDiscardStringContext` is supposed to do here: isn't `"${localScenariosDir}/${builtins.baseNameOf scenarioFile}"` sufficent?

Same for the other usages below
