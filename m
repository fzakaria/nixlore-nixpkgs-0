From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plann: init at 1.3.0
Date: Thu, 19 Nov 2026 09:15:40 +0000
Message-ID: <589805.rc4626595475@nixpkgs.nixlore.dev>
In-Reply-To: <589805.rc4626383140@nixpkgs.nixlore.dev>
References: <589805@nixpkgs.nixlore.dev> <589805.rc4626383140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589805#discussion_r4626595475
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plann.nix b/nixos/tests/plann.nix
> @@ -0,0 +1,43 @@
> [...]
> +    default:
> +      caldav_url: http://xandikos.local/xandikos/
> +      caldav_user: xandikos
> +      caldav_pass: snakeOilPassword
> +  '';
> +in
> +
> +pkgs.nixosTests.xandikos.extend {

Also, Hydra doesn't run tests in `passthru.tests`, only ones [from `nixosTests`](https://github.com/NixOS/nixpkgs/blob/60ae43c36278b938024b2c51c6da0beaea6ea84e/nixos/release.nix#L39-L57). That's why we usually define them in `all-tests.nix` and re-use them in `passthru.tests` so other tools can see and use them (e.g. ofborg).
