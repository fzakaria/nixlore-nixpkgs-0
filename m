From: "ad-si" <ad-si@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Fri, 17 Jul 2026 07:47:19 +0000
Message-ID: <542702.rc3601333585@nixpkgs.nixlore.dev>
In-Reply-To: <542702.rc3598914823@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.rc3598914823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3601333585
X-GitHub-Login: ad-si
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "woxi";
> +  version = "0.2.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-PiG3CNa5fNXBxrM0mhFgR+4GBfpa5bSatBOSpSLFU6k=";

Good catch, thanks. The root cause is that the crate ships both `README.md` and `readme.md`, so `fetchzip` (the `fetchCrate` default) unpacks a different tree — and produces a different hash — on case-insensitive filesystems like APFS. I was building on macOS, hence `PiG3…` vs your `EPbh…`.

Rather than pick one side of that split (which would break the other), I switched the source to `unpack = false`, so `fetchCrate` fetches the raw `.crate` tarball via `fetchurl`. That hash is platform-independent, and the build unpacks the tarball itself as usual. Updated hash: `sha256-4nwZ8eURBwhi5ptb0Za8ITDjF96ez+lLoQ2SwSKe/o8=`. Verified building on aarch64-darwin.
