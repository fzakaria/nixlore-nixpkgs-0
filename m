From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiveopteryx: init at 3.2.0-unstable-2026-04-29
Date: Tue, 05 May 2026 15:14:48 +0000
Message-ID: <516562.rc3189563748@nixpkgs.nixlore.dev>
In-Reply-To: <516562.patch.95aff6bfd91a@nixpkgs.nixlore.dev>
References: <516562@nixpkgs.nixlore.dev> <516562.patch.95aff6bfd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516562#discussion_r3189563748
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archiveopteryx/package.nix b/pkgs/by-name/ar/archiveopteryx/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchgit {
> +    url = "https://github.com/aox/aox.git";
> +    rev = "1f9a987ab63808c72dd9e400ddcdc3c1601a157a"; # Release hasn't been tagged in ages, rev until that changes.
> +    hash = "sha256-LEILJARkRlEkV7g7JIemB00a7HIiYoKMcugRZOpmtGk=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "aox";
    repo = "aox";
    rev = "1f9a987ab63808c72dd9e400ddcdc3c1601a157a";
    hash = "";
  };
```

You must blank out the `hash` to get the new valid hash via error.
