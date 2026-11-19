From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plann: init at 1.3.0
Date: Thu, 19 Nov 2026 08:54:50 +0000
Message-ID: <589805.rc4626383140@nixpkgs.nixlore.dev>
In-Reply-To: <589805.patch.0a7101d10d87@nixpkgs.nixlore.dev>
References: <589805@nixpkgs.nixlore.dev> <589805.patch.0a7101d10d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589805#discussion_r4626383140
X-GitHub-Login: phanirithvij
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

I feel like this can belong in `plann` package directory instead. for e.g. `rg 'nixosTests.*extend'` or `rg runNixOSTest -tnix --files-with-matches` all exist outside `nixos/tests` in `pkgs`.

It is also more important to have `package.passthru.tests` over `nixosTests.package`.
