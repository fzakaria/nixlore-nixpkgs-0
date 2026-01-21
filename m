From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Wed, 21 Jan 2026 21:31:41 +0000
Message-ID: <446211.rc2714412102@nixpkgs.nixlore.dev>
In-Reply-To: <446211.patch.44a381cc22f0@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.patch.44a381cc22f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2714412102
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingplus/package.nix b/pkgs/by-name/tu/turingplus/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      -e "s#/local/include/tplus#$out/include#g" \
> +      -e "s#/usr/local/bin#$out/bin#g" \
> +      -e "s#/bin/rm#rm#g" \
> +      {} +
> +
> +    # Use proper C compiler for target
> +    substituteInPlace src/cmd/lib/* \
> +      --replace-fail 'cc ' '${stdenv.cc}/bin/cc '

Note: Without this, `tpc` at runtime will just use whichever `cc` is in the system environment. This causes issues when running on an M-series MacBook, for example, since it will try to use an aarch64 compiler to link with amd64 libraries
