From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _7zz: 25.01 -> 26.00, enable asm, _7zip-zstd: init at 25.01-v1.5.7-R4
Date: Wed, 11 Feb 2026 15:20:38 +0000
Message-ID: <489204.rc2793887562@nixpkgs.nixlore.dev>
In-Reply-To: <489204.rc2793798661@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev> <489204.rc2793798661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204#discussion_r2793887562
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
> @@ -1,57 +1,84 @@
> [...]
> +      if stdenv.hostPlatform.isWindows then
> +        ''
> +          install -Dm0755 DJGPPr/hjwasm.exe "$out/bin/hjwasm.exe"
> +          install -Dm0755 DJGPPr/hjwasm.exe "$out/bin/uasm.exe"
> +        ''
> +      else
> +        ''
> +          install -Dt "$out/bin" -m0755 GccUnixR/uasm

The location and name of the build product differ entirely; it is not just a matter of suffixes.
