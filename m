From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Fri, 10 Jul 2026 00:05:58 +0000
Message-ID: <519655.rc3555559511@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3555559511
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -57,32 +153,33 @@ in
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>  
> +      environment = toEnvironment publicSettings;
> +      script = ''
> +        ${toScript secretSettings}
> +        exec ${lib.getExe cfg.package} --config '${cfg.dataDir}' --no-update True

```suggestion
        exec ${lib.getExe cfg.package} --config ${lib.escapeShellArg cfg.dataDir} --no-update True
```

This was missing before, but since we're refactoring might as well fix it
