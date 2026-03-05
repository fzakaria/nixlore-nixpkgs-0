From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 09:03:02 +0000
Message-ID: <496253.rc2888637698@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2888637698
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -22,133 +19,87 @@
> [...]
> +
> +  lockedGrammarsCount = lib.length (lib.attrNames lockedGrammars);
> +
> +  runtimeDir = runCommand "helix-runtime" { } (
> +    ''
> +      mkdir -p $out
>        ln -s ${grammarsFarm} $out/grammars
> +      cp -r --no-preserve=mode ${helix-unwrapped.src}/runtime/queries $out

FYI technically copying all the queries if useless if we are enabling only a subset of grammars by setting `grammars`. However I would avoid complicating things further and I would leave it like this.
