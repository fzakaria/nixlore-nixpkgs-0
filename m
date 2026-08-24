From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gerbera: 3.0.0 -> 3.2.1
Date: Mon, 24 Aug 2026 16:59:21 +0000
Message-ID: <555878.rc3845661662@nixpkgs.nixlore.dev>
In-Reply-To: <555878.rc3845567858@nixpkgs.nixlore.dev>
References: <555878@nixpkgs.nixlore.dev> <555878.rc3845567858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555878#discussion_r3845661662
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzippp/package.nix b/pkgs/by-name/li/libzippp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ libzip zlib bzip2 xz zstd ];
> +
> +  meta = with lib; {
> +    description = "A C++ wrapper for libzip";
> +    homepage = "https://github.com";
> +    license = licenses.mit;

correct license is BSD-3-Clause

checked with https://tools.spdx.org/app/check_license/ and, because it' not a a 100% match, compared with https://www.textcompare.org/

in this case the spdx tool falsely claims BSD-3-Clause-HP but comparing the text with libzippp's license lacks the "PATENT INFRINGEMENT" part
comparing with nomal BSD-3-Clause only yields differences in the way the authors are named which is a common variation for these old licenses
normally spdx matching should account for that, but it doesn't always work that well in my experience
