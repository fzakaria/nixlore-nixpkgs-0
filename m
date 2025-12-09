From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] commandbox: init at 6.2.1
Date: Tue, 09 Dec 2025 02:04:39 +0000
Message-ID: <468885.rc2600790501@nixpkgs.nixlore.dev>
In-Reply-To: <468885.rc2600736489@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev> <468885.rc2600736489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885#discussion_r2600790501
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "commandbox";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://downloads.ortussolutions.com/ortussolutions/commandbox/${version}/commandbox-bin-${version}.zip";
> +    sha256 = "sha256-2+KvhdKhP2u1YqLN28AA2n4cdPQp4wgaOrpgqS7JFp8=";
> +    stripRoot = false;
> +  };

Just looked into it, it looks like https://github.com/Ortus-Solutions/commandbox/blob/development/box-cli makes network calls outside, which would require me sort of reinventing a lot of Apache Ant. 

I'll dig a bit further and if I can't figure it out I'll rename it to bin.
