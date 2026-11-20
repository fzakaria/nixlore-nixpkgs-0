From: "adamwett" <adamwett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workerd: init at 1.20261022.1
Date: Fri, 20 Nov 2026 21:20:10 +0000
Message-ID: <578422.rc4647868392@nixpkgs.nixlore.dev>
In-Reply-To: <578422.patch.e876577a12dd@nixpkgs.nixlore.dev>
References: <578422@nixpkgs.nixlore.dev> <578422.patch.e876577a12dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578422#discussion_r4647868392
X-GitHub-Login: adamwett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workerd/package.nix b/pkgs/by-name/wo/workerd/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 bin/workerd $out/bin/workerd
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  preVersionCheck = ''

suggestion (non-blocking): document why

```suggestion
  preVersionCheck = ''
      # --version prints compatibility date, convert from the npm version to match
```
