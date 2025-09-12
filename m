From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runc: fix cross-compilation
Date: Fri, 12 Sep 2025 14:55:14 +0000
Message-ID: <442372.rc2344502570@nixpkgs.nixlore.dev>
In-Reply-To: <442372.patch.f63cfe57afdf@nixpkgs.nixlore.dev>
References: <442372@nixpkgs.nixlore.dev> <442372.patch.f63cfe57afdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442372#discussion_r2344502570
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
> @@ -47,21 +47,21 @@ buildGoModule rec {
> [...]
>    '';
>  
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 runc $out/bin/runc
>      installManPage man/*/*.[1-9]
> -    wrapProgram $out/bin/runc \
> +    wrapProgramBinary $out/bin/runc \

You can leave it as such:

```suggestion
    wrapProgram $out/bin/runc \
```
