From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.37.0
Date: Sat, 15 Nov 2025 02:13:47 +0000
Message-ID: <437003.rc2529458915@nixpkgs.nixlore.dev>
In-Reply-To: <437003.patch.bea5958c63ff@nixpkgs.nixlore.dev>
References: <437003@nixpkgs.nixlore.dev> <437003.patch.bea5958c63ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437003#discussion_r2529458915
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptcpdump/package.nix b/pkgs/by-name/pt/ptcpdump/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  vendorHash = null;
> +
> +  buildInputs = [ libpcap ];
> +
> +  tags = [ "dynamic" ];
> +
> +  ldflags = [
> +    "-X github.com/mozillazg/ptcpdump/internal.Version=v${finalAttr.version}"

Better to test version with `versionCheckHook` after you override it, to ensure the path doesn't change between updates
