From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Mon, 04 Aug 2025 11:45:36 +0000
Message-ID: <429389.rc2251236490@nixpkgs.nixlore.dev>
In-Reply-To: <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2251236490
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +  arch = stdenv.hostPlatform.parsed.cpu.name;
> +  triplet = lib.getAttr arch {
> +    "x86_64" = "x86_64-unknown-linux-gnu";
> +    "aarch64" = "aarch64-unknown-linux-gnu";
> +  };
> +
> +  clang = symlinkJoin {
> +    name = "clang";

if we're fixing pname, may as-well also add a more detailed name here?

```suggestion
    name = "angle-clang-llvm-join";
```
