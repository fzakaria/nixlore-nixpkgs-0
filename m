From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] masklint: 0.3.0 -> 0.4.1
Date: Sat, 06 Dec 2025 14:16:16 +0000
Message-ID: <466465.rc2594902933@nixpkgs.nixlore.dev>
In-Reply-To: <466465.patch.c1eb402afdf0@nixpkgs.nixlore.dev>
References: <466465@nixpkgs.nixlore.dev> <466465.patch.c1eb402afdf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466465#discussion_r2594902933
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/masklint/package.nix b/pkgs/by-name/ma/masklint/package.nix
> @@ -16,10 +19,16 @@ rustPlatform.buildRustPackage {
> [...]
>  
> -  cargoHash = "sha256-TDk7hEZ628iUnKI0LMBtsSAVNF6BGukHwB8kh70eo4U=";
> +  cargoHash = "sha256-WZwl7fdy1HNKQU1zCwifoOvmFRr/fnsvmIG2wf6ILPY=";
> +
> +  nativeCheckInputs = [
> +    shellcheck # shells
> +    ruff # python
> +    rubocop # ruby

https://github.com/brumhard/masklint/compare/v0.3.0...v0.4.1?w=1#diff-148e623ad4cdaab49b81901460099f4efe7900e8c57e4f7a0ff6778589be01f8

The program needs these two dependencies and `shellcheck` in runtime. Maybe wrap the program with these in PATH?
