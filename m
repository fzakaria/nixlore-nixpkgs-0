From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updateAutotoolsGnuConfigScriptsHook: fix error: attribute 'shell'
Date: Thu, 12 Mar 2026 11:56:37 +0000
Message-ID: <497701.rc2924116947@nixpkgs.nixlore.dev>
In-Reply-To: <497701.patch.ddd2d5cf955f@nixpkgs.nixlore.dev>
References: <497701@nixpkgs.nixlore.dev> <497701.patch.ddd2d5cf955f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497701#discussion_r2924116947
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -288,7 +288,7 @@ with pkgs;
>      name = "update-autotools-gnu-config-scripts-hook";
>      substitutions = {
>        gnu_config = gnu-config.override {
> -        runtimeShell = targetPackages.stdenv.shell;
> +        runtimeShell = targetPackages.stdenv.shell or targetPackages.stdenv.cc.shell;

```suggestion
        runtimeShell = if stdenv.buildPlatform == stdenv.hostPlatform then stdenv.shell else runtimeShell;
```

does this form work for you? it's easier for me to reason about & i think it should be a bit less fragile
