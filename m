From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_movim:_0.32.1_=E2=86=92_0.33.1;_nixos/movim:_ad?= =?utf-8?q?d_public/images?=
Date: Sat, 02 May 2026 07:07:34 +0000
Message-ID: <513278.rc3176296697@nixpkgs.nixlore.dev>
In-Reply-To: <513278.rc3176294183@nixpkgs.nixlore.dev>
References: <513278@nixpkgs.nixlore.dev> <513278.rc3176294183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513278#discussion_r3176296697
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
> @@ -110,6 +110,10 @@ php.buildComposerProject2 (finalAttrs: {
>      substituteInPlace src/Movim/Image.php \
>        --replace-fail "Imagick::ALPHACHANNEL_REMOVE" "Imagick::ALPHACHANNEL_OFF" \
>        --replace-fail "Imagick::ALPHACHANNEL_ACTIVATE" "Imagick::ALPHACHANNEL_ON"
> +
> +    # Remove debug var_dump that was accidentally left in
> +    substituteInPlace src/Movim/i18n/Locale.php \
> +      --replace-fail "var_dump(LOCALES_PATH . \$language . '.po');" ""

Here you go: https://github.com/movim/movim/pull/1582
