From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 13:01:00 +0000
Message-ID: <498932.rc3173241016@nixpkgs.nixlore.dev>
In-Reply-To: <498932.rc3094576518@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.rc3094576518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3173241016
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -214,22 +214,24 @@ rec {
>            pkgs.brotli
>            pkgs.python3
>          ];
> -        passAsFile = [ "options" ];
>          options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);

Is there a way to properly test that derivations have been removed? My current implementation doesn't handle that explicitly and I assume that `nix-build --attr tests.nixosOptionsDoc` is not thorough enough?
