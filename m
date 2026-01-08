From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verifast: add Darwin support
Date: Thu, 08 Jan 2026 14:46:25 +0000
Message-ID: <429378.rc2672646290@nixpkgs.nixlore.dev>
In-Reply-To: <429378.patch.37e81aa5b5d8@nixpkgs.nixlore.dev>
References: <429378@nixpkgs.nixlore.dev> <429378.patch.37e81aa5b5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429378#discussion_r2672646290
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
> @@ -42,25 +44,62 @@ let
> [...]
> +    };
> +    aarch64-darwin = fetchurl {
> +      url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-macos-aarch.tar.gz";
> +      sha256 = "0pqx7n76cjz5rmxbfizvcqd472zijb474q70vij5951qa179qj7x";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-macos.tar.gz";
> +      sha256 = "036m5ij9flck17k3lh51y2zw1927vp3415dsv7n1f4gcfdr0ymhi";

```suggestion
      hash = "sha256-HkABnWrdkb9yFByG9AB/L+Hu9n9FPLf7jx9at9MdUJ8=";
    };
    aarch64-darwin = fetchurl {
      url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-macos-aarch.tar.gz";
      hash = "0pqx7n76cjz5rmxbfizvcqd472zijb474q70vij5951qa179qj7x";
    };
    x86_64-darwin = fetchurl {
      url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-macos.tar.gz";
      hash = "036m5ij9flck17k3lh51y2zw1927vp3415dsv7n1f4gcfdr0ymhi";
```
