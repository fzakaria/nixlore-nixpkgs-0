From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Mon, 23 Feb 2026 12:10:03 +0000
Message-ID: <490062.rc2840529035@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.94cf274c92a5@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.94cf274c92a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2840529035
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
> @@ -1,26 +1,35 @@
> [...]
>    rustPlatform,
>    fetchFromGitLab,
> +
>    versionCheckHook,
>    installShellFiles,
>    nix-update-script,
> +
> +  reaction, # self

Unused, and you generally shouldn't do this else it could result in an infinite recursion. Instead, you should use `finalAttrs.finalPackage`.


```suggestion
```
