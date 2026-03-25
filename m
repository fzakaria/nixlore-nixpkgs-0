From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: fix eval errors due to builtins.toFile
Date: Wed, 25 Mar 2026 22:19:45 +0000
Message-ID: <503515.rc2991402847@nixpkgs.nixlore.dev>
In-Reply-To: <503515.patch.51c3e2176a18@nixpkgs.nixlore.dev>
References: <503515@nixpkgs.nixlore.dev> <503515.patch.51c3e2176a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503515#discussion_r2991402847
X-GitHub-Login: SomeoneSerge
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

Would be more canonical, then, to say `(formats.json { }).generate ...`
