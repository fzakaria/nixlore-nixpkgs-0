From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace misuses of lib.optional{,s} with lib.optionalString
Date: Sat, 08 Aug 2026 00:03:22 +0000
Message-ID: <550348.rc3739447781@nixpkgs.nixlore.dev>
In-Reply-To: <550348.patch.7f546b4208bd@nixpkgs.nixlore.dev>
References: <550348@nixpkgs.nixlore.dev> <550348.patch.7f546b4208bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550348#discussion_r3739447781
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
> @@ -76,29 +76,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -          lib.makeBinPath [
> -            (placeholder "out")
> -            pciutils
> -            busybox
> -          ]
> -        }; exec ${python3}/bin/python3 $SCRIPT_PATH "$@"'
> -    '')
> -  ];

Previously it evaled either to a mixed nested array
`[ "non-optional part" []]`
or to a string array
`[ "non-optional part" "optional part" ]`
