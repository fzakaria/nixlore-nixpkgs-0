From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: fix eval errors due to builtins.toFile
Date: Wed, 25 Mar 2026 22:32:56 +0000
Message-ID: <503515.rc2991451208@nixpkgs.nixlore.dev>
In-Reply-To: <503515.rc2991402847@nixpkgs.nixlore.dev>
References: <503515@nixpkgs.nixlore.dev> <503515.rc2991402847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503515#discussion_r2991451208
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/closure.nix b/pkgs/by-name/ni/nix-required-mounts/closure.nix
> @@ -30,7 +31,7 @@ runCommand "allowed-patterns.json"
>      ) (builtins.attrNames allowedPatterns);
>      env = {
>        storeDir = "${builtins.storeDir}/";
> -      shallowConfigPath = builtins.toFile "shallow-config.json" (builtins.toJSON allowedPatterns);
> +      shallowConfigPath = writeText "shallow-config.json" (builtins.toJSON allowedPatterns);

Or maybe `writers.writeJSON`then?

Edit: it's defined as `writeJSON = (pkgs.formats.json { }).generate;` in `build-support/writers/data.nix` and it seems the most readable way, but I'm seeing the pattern less than `(formats.json { }).generate` and I'm not sure if it's on the way in or out of nixpkgs?
