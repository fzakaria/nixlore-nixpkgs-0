From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamr: init at 1.1
Date: Fri, 14 Aug 2026 20:36:54 +0000
Message-ID: <552580.rc3787011485@nixpkgs.nixlore.dev>
In-Reply-To: <552580.r4941012077@nixpkgs.nixlore.dev>
References: <552580@nixpkgs.nixlore.dev> <552580.r4941012077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552580#discussion_r3787011485
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamr/package.nix b/pkgs/by-name/ha/hamr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-i3ISo1GOokemBssT5Z3JxhB8fg3uvG3E9bGgwqqGmT4=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  runtimeInputs = [ nodejs ];
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
This is always a good precaution.
