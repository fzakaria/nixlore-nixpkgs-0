From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] darwin.sourceRelease: 14.4/15.4/15.6 -> 26.3
Date: Sun, 26 Apr 2026 00:58:09 +0000
Message-ID: <511211.rc3142802637@nixpkgs.nixlore.dev>
In-Reply-To: <511211.patch.25b86489c924@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev> <511211.patch.25b86489c924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211#discussion_r3142802637
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/xn/xnuHeaders/package.nix b/pkgs/os-specific/darwin/by-name/xn/xnuHeaders/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      fi
> +
> +      ln -s "$framework/Versions/Current/PrivateHeaders" "$framework/PrivateHeaders"
> +    done
> +
> +    # Set up the default `include` folder to include the private system headers plus availability headers.
> +    mkdir -p "$out/include/sys"
> +    ${lib.getExe AvailabilityVersions} ${lib.getVersion apple-sdk} "$out"

This wants to be `buildPackages.AvailabilityVersions`. (It would probably be best to just add it to `nativeBuildInputs`.)
