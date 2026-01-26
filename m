From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 26 Jan 2026 19:52:15 +0000
Message-ID: <479322.rc2729016156@nixpkgs.nixlore.dev>
In-Reply-To: <479322.rc2695189370@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.rc2695189370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2729016156
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -88,7 +88,7 @@ self: super: {
>          };
>        }
>      else
> -      throw "Musl libc only supports 64-bit Linux systems.";
> +      throw "Musl libc only supports 64-bit Linux systems, and i686-linux.";

Ah, it seems to work on cross. But through `pkgsMusl.pkgsi686Linux`, I didn't manage to build stdenv. I will try again now with the new staging, in case it makes a difference.
