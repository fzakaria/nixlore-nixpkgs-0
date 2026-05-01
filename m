From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 18:08:54 +0000
Message-ID: <504779.rc3174499118@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.1780a5156c4f@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.1780a5156c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3174499118
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp-frontend/package.nix b/pkgs/by-name/he/headlamp-frontend/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preInstall
> +    cp -r build $out
> +    runHook postInstall
> +  '';
> +
> +  meta = headlamp-server.meta // {
> +    mainProgram = "headlamp-frontend"; # just in case, though there isn't one
> +  };

To avoid issues with `meta.location`, it is usually advisable to explicitly inherit all meta attributes.

I think we can omit `platforms` here, as the frontend can technically be built on basically every platfrom `buildNpmPackage` supports.

```suggestion
  meta = {
    inherit (headlamp-server.meta) description homepage changelog license maintainers;
  };
```
