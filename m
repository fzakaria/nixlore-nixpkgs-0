From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 12:26:17 +0000
Message-ID: <446307.rc2384116925@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384116925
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

I don't know if this is possible, but if there are two scenarios (or other types of elements, for the ones below) where they both have the same name but are in different namespace, this will not work.

For example, let's say that I want to use the scenarios `crowdsecurity/ssh-bf` and `foobar/ssh-bf`, both of them will map to `${localScenariosDir}/ssh-bf`.

Again, maybe it cannot happen, but since the hub items are namespaces, I think there is the possibility of that happening
