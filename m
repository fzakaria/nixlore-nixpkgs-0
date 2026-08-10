From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Mon, 10 Aug 2026 23:57:12 +0000
Message-ID: <551178.rc3754316838@nixpkgs.nixlore.dev>
In-Reply-To: <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3754316838
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -24,18 +24,19 @@ let
>      allowAliases = false;
>    };
>  
> +  fs = pkgs.lib.fileset;
> +  nixpkgsFilesSrc = pkgs.lib.fileset.toSource {
> +    root = ../.;
> +    fileset = fs.difference ../. (fs.maybeMissing ../.git);
> +  };

I think we could use `pkgs.nix-gitignore.gitignoreSource [ ] ../.` here?

https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-nix-gitignore

---

I think this also warrants its own commit; using a filtered source feels tangential to the other changes in the PR.
