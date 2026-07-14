From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Tue, 14 Jul 2026 14:25:15 +0000
Message-ID: <539002.rc3579836170@nixpkgs.nixlore.dev>
In-Reply-To: <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev> <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#discussion_r3579836170
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -42,25 +42,71 @@
> [...]
> +    ./allow-nix-cert-store-in-sandbox.patch
> +  ];
> +
>    postPatch = ''
> +    # Point the RequestServer sandbox's Landlock allowlist at the Nix cacert
> +    # directory (see allow-nix-cert-store-in-sandbox.patch).
> +    substituteInPlace Services/RequestServer/SandboxLinux.cpp \
> +      --replace-fail "@nixCaCertDir@" "${cacert}/etc/ssl/certs"

This is brittle. If the system cacert version is different from the one ladybird was built against, it will break. Let's instead apply the pending upstream patch https://github.com/LadybirdBrowser/ladybird/pull/10256 or wrap the program and add the `--certificate` flag as mentioned in https://github.com/LadybirdBrowser/ladybird/issues/10241
