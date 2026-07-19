From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sun, 19 Jul 2026 00:07:08 +0000
Message-ID: <543239.rc3609458530@nixpkgs.nixlore.dev>
In-Reply-To: <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609458530
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    "--skip=util::test::exemption_audit::exemption_keys_have_unique_stems"
> +  ];
> +
> +  postBuild =
> +    if (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) then
> +      ''
> +        mkdir -p resources/dumps
> +        cp "$(dirname $(command -v latexml_oxide))"/../share/latexml-oxide/resources/dumps/*.txt resources/dumps

Won't this fail if `latexml_oxide` isn't on `$PATH` in the build env?
