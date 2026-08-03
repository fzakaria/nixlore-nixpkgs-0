From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 03 Aug 2026 14:03:52 +0000
Message-ID: <544060.rc3704610668@nixpkgs.nixlore.dev>
In-Reply-To: <544060.rc3655504284@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.rc3655504284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3704610668
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimega/package.nix b/pkgs/by-name/mi/minimega/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    libpcap
> +    libpcap.lib
> +    libnl.out

That is not entirely true. The `libnl` derivation has 4 outputs: `bin`, `dev`, `man`, and `out`. Building the package with `nix build .#linbl` yields the `bin` output that does not contain the library or header files. You are right the there is a bin directory in most derivation `out` outputs, but in this case, bin is split into its own output.
