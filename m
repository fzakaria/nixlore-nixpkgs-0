From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono_repo: init at 6.6.3
Date: Fri, 06 Mar 2026 05:31:33 +0000
Message-ID: <491085.rc2893921682@nixpkgs.nixlore.dev>
In-Reply-To: <491085.rc2893206861@nixpkgs.nixlore.dev>
References: <491085@nixpkgs.nixlore.dev> <491085.rc2893206861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491085#discussion_r2893921682
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mono_repo/package.nix b/pkgs/by-name/mo/mono_repo/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  versionCheckHook,
> +  callPackage,
> +}:
> +buildDartApplication rec {
> +  pname = "mono_repo";
> +  version = "6.6.3";
> +
> +  # Fetch the whole monorepo

In Dart ecosystem packages are written in `snake_case` and to rename it would be a strong no in that ecosystem. Now, we are in Nix after all. Even tho nix does allow for hyphens, for a long time it wasn't like that  and all names were renames to snake case. Today it seems that we should follow the upstream naming with the only restriction being that it has to be lower case:

https://github.com/NixOS/nixpkgs/blob/943ba5b1a58e68eb9a2c284ba6e3b30ebfe45abe/pkgs/README.md?plain=1#L425
