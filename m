From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Fri, 19 Jun 2026 15:40:48 +0000
Message-ID: <465521.rc3443436572@nixpkgs.nixlore.dev>
In-Reply-To: <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev> <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#discussion_r3443436572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    wrapProgram $out/bin/gwq \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          gitMinimal
> +          tmux
> +        ]
> +      }
> +

```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
