From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arttime: init at 2.5.0
Date: Sun, 24 Aug 2025 14:14:02 +0000
Message-ID: <436041.rc2296679356@nixpkgs.nixlore.dev>
In-Reply-To: <436041.patch.51985e28197e@nixpkgs.nixlore.dev>
References: <436041@nixpkgs.nixlore.dev> <436041.patch.51985e28197e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436041#discussion_r2296679356
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arttime/package.nix b/pkgs/by-name/ar/arttime/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    substituteInPlace install.sh \
> +      --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"

```suggestion
      --replace-fail "/bin/mkdir" "${lib.getExe' coreutils "mkdir"}"
```
