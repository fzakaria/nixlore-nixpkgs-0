From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add MDIO tools and netlink out-of-tree kernel module
Date: Thu, 30 Oct 2025 12:00:56 +0000
Message-ID: <456896.rc2477846093@nixpkgs.nixlore.dev>
In-Reply-To: <456896.patch.9bdf1311eeae@nixpkgs.nixlore.dev>
References: <456896@nixpkgs.nixlore.dev> <456896.patch.9bdf1311eeae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456896#discussion_r2477846093
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdio-netlink/default.nix b/pkgs/os-specific/linux/mdio-netlink/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  mdio-tools,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "mdio-netlink";
> +  version = mdio-tools.version;
> +
> +  src = mdio-tools.src;

[non-blocking] Could be

```suggestion
  inherit (mdio-tools) version src;
```
