From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Mon, 17 Aug 2026 22:13:08 +0000
Message-ID: <428871.rc3799190452@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3790949759@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3790949759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3799190452
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -49,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
>    # https://github.com/madler/zlib/pull/1171
>    patches = [
>      ./export-variable.patch
> +  ]
> +  # https://github.com/madler/zlib/pull/1296
> +  ++ lib.optionals stdenv.hostPlatform.isMinGW [

That makes sense. I got my start doing cross-build for Windows over in Fedora and there the native package maintainers were not keen to bring along cross build patches to the point that the packages targeting mingw were entirely separate. I've pulled the guard on this.
