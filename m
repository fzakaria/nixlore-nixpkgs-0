From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipass: Fix Qt 6.12 build failure
Date: Wed, 21 Oct 2026 11:24:31 +0000
Message-ID: <576531.rc4336196512@nixpkgs.nixlore.dev>
In-Reply-To: <576531.rc4334035379@nixpkgs.nixlore.dev>
References: <576531@nixpkgs.nixlore.dev> <576531.rc4334035379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576531#discussion_r4336196512
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
> @@ -55,6 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>    };
>  
> +  # Fixes removal of 'QTEST_DISABLE_KEYPAD_NAVIGATION' in Qt 6.12.
> +  # Fixed upstream in https://codeberg.org/ChiPass/ChiPass/pulls/247
> +  # Remove on next version bump.
> +  patches = [
> +    ./0001-fix_qt6_keypad_removal.patch

Oh I didn't notice that, then I'm fine with it!
