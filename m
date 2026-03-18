From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workmux: init at 0.1.138
Date: Wed, 18 Mar 2026 03:12:47 +0000
Message-ID: <500510.rc2950609906@nixpkgs.nixlore.dev>
In-Reply-To: <500510.patch.5d6b03392b79@nixpkgs.nixlore.dev>
References: <500510@nixpkgs.nixlore.dev> <500510.patch.5d6b03392b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500510#discussion_r2950609906
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    git
> +  ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    export HOME=$TMPDIR

```suggestion
```
we can probably use `writableTmpDirAsHomeHook` in `nativeBuildInputs` instead
