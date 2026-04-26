From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Sun, 26 Apr 2026 08:33:58 +0000
Message-ID: <491081.rc3143216948@nixpkgs.nixlore.dev>
In-Reply-To: <491081.rc3143179818@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.rc3143179818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3143216948
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/update.nix b/pkgs/by-name/ja/jaspr_cli/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +  yq-go,
> +  dart,
> +  nix,
> +}:
> +let
> +  name = "update-jaspr_cli";
> +  packageName = "jaspr_cli";
> +  packageDir = toString ./.;

You did not understand the point of the `let in` block. All the parts which might change like names and paths are extracted into the `let in` which makes it much clearer for anybody reading it.

Using writeShellScript would introduce a bunch of mess because it would push a bunch of complexity into bash only to remove 13 characters from the package.nix. It trades **long-term reliability and safety** for a tiny bit of syntactic sugar. That would lead to a much worse solution IMO. Therefore I don't won't do that.
