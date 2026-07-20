From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Mon, 20 Jul 2026 16:12:39 +0000
Message-ID: <543239.rc3615744986@nixpkgs.nixlore.dev>
In-Reply-To: <543239.rc3609458530@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.rc3609458530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3615744986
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

```suggestion
        cp ${buildPackages latexml-oxide}/share/latexml-oxide/resources/dumps/*.txt resources/dumps
```
How about this instead?  This way, we don't need `pkgs.latexml-oxide` as a `nativeBuildInput` and we don't have to really on other programs to find it.
