From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix build on s390x
Date: Tue, 24 Mar 2026 17:31:46 +0000
Message-ID: <502917.rc2983207890@nixpkgs.nixlore.dev>
In-Reply-To: <502917.rc2981401289@nixpkgs.nixlore.dev>
References: <502917@nixpkgs.nixlore.dev> <502917.rc2981401289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502917#discussion_r2983207890
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-uzKaCizQJ00FUZ1hxmfAYuBpkNcuEl7i36jeZPARnRY=";
>      };
>  
> +  # https://github.com/madler/zlib/pull/1171
> +  patches = lib.optional stdenv.hostPlatform.isS390x ./export-variable.patch;

The current approach avoids mass rebuild, patching it unconditionally will need to go through `staging`.
