From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin-desktop: init at 0.1.3
Date: Sat, 04 Oct 2025 03:49:51 +0000
Message-ID: <448422.rc2403713607@nixpkgs.nixlore.dev>
In-Reply-To: <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
References: <448422@nixpkgs.nixlore.dev> <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448422#discussion_r2403713607
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    openssl
> +  ];
> +
> +  unpackPhase = ''
> +    dpkg-deb -x $src .
> +  '';
> +
> +  installPhase = ''

Add `preInstall` & `postInstall` Hooks:
```
installPhase = ''
  runHook preInstall

  ...

  runHook postInstall
''
```
