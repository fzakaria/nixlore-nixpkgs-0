From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauthy: init at 0.33.4
Date: Tue, 13 Jan 2026 23:29:29 +0000
Message-ID: <479769.rc2688442875@nixpkgs.nixlore.dev>
In-Reply-To: <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
References: <479769@nixpkgs.nixlore.dev> <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479769#discussion_r2688442875
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    cp -r ${frontend}/lib/node_modules/frontend/dist/static/ static
> +  '';
> +
> +  meta = {
> +    mainProgram = "rauthy";
> +    description = "Single Sign-On Identity & Access Management via OpenID Connect, OAuth 2.0 and PAM";
> +    homepage = "https://github.com/sebadob/rauthy";
> +    changelog = "https://github.com/sebadob/rauthy/releases/tag/v${version}";

They also have a changelog file, I think that is preferred over GitHub releases. Also we can reference the source's tag instead of version, this makes it slightly safer, e.g. for unstable releases it fails to eval instead of giving a 404 link. 

```suggestion
    changelog = "https://github.com/sebadob/rauthy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
