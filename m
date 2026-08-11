From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 11 Aug 2026 00:00:07 +0000
Message-ID: <551178.rc3754327817@nixpkgs.nixlore.dev>
In-Reply-To: <551178.rc3754316838@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.rc3754316838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3754327817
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

Oops. This PR isn't adding the filtered source, it's pulling it up into a wider scope so it can be re-used. Switching to `gitignoreSource` is therefore out-of-scope for this PR.
