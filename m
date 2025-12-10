From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Wed, 10 Dec 2025 16:09:21 +0000
Message-ID: <451424.rc2607291089@nixpkgs.nixlore.dev>
In-Reply-To: <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2607291089
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -0,0 +1,49 @@
> [...]
> +  generatePackagesJson =
> +    pkgs:
> +    lib.strings.toJSON {
> +      version = "2";
> +      packages = lib.listToAttrs (generateInfo [ ] (lib.recurseIntoAttrs pkgs));
> +    };
> +in
> +generatePackagesJson

With the earlier comments in mind:


```suggestion
in
lib.strings.toJSON {
  version = "2";
  packages = lib.listToAttrs (generateInfo [ ] (lib.recurseIntoAttrs pkgs));
}
```
