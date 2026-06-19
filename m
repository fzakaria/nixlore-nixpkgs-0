From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcad: init at version 0.5.0
Date: Fri, 19 Jun 2026 01:06:37 +0000
Message-ID: <533059.rc3439729090@nixpkgs.nixlore.dev>
In-Reply-To: <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
References: <533059@nixpkgs.nixlore.dev> <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533059#discussion_r3439729090
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "microcad";
> +  version = "0.5.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromCodeberg {
> +    owner = "microcad";
> +    repo = "microcad";
> +    rev = "v${finalAttrs.version}"; # Can be a commit hash or a tag

When referring to tag it is best practice to use the `tag` attr, or else sometimes the git forges will give you the wrong thing. 
```suggestion
    tag = "v${finalAttrs.version}"; # Can be a commit hash or a tag
```
