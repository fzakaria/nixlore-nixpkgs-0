From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: use extendMkDerivation
Date: Mon, 26 Jan 2026 20:20:33 +0000
Message-ID: <483532.rc2729115251@nixpkgs.nixlore.dev>
In-Reply-To: <483532.patch.fe2315d7285c@nixpkgs.nixlore.dev>
References: <483532@nixpkgs.nixlore.dev> <483532.patch.fe2315d7285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483532#discussion_r2729115251
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -1,73 +1,63 @@
> [...]
> +          echo " WARNING: the existence of this path is not guaranteed.";
> +          echo " It is an internal implementation detail for pkgs.mkShell.";
> +          echo "------------------------------------------------------------";
> +          echo;
> +          # Record all build inputs as runtime dependencies
> +          export;
> +        } >> "$out"
> +      '';

(Non-blocking)

I'm curious about the reason behind the historical design choice to use `phases = [ "buildPhase" ]` instead of `buildCommand`.

(Such change should be made in a separate commit/PR if we transition to `buildCommand`.)
