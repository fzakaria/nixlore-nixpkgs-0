From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libhsts: fix build with gettext 0.25.0, adopt; wget2: fix build with gettext 0.25.0
Date: Tue, 29 Jul 2025 19:10:26 +0000
Message-ID: <429170.rc2240722569@nixpkgs.nixlore.dev>
In-Reply-To: <429170.rc2240657816@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev> <429170.rc2240657816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170#discussion_r2240722569
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhsts/package.nix b/pkgs/by-name/li/libhsts/package.nix
> @@ -2,37 +2,48 @@
> [...]
> -
> +  hsts_list =
> +    runCommand "transport_security_state_static.json"
> +      {
> +        nativeBuildInputs = [ zstd ];
> +      }
> +      ''
> +        tar -xvf ${chromium.passthru.browser.chromiumDeps.src} ./net/http/transport_security_state_static.json

I feel like that just hides the underlying issue and defers it to `chromium.meta.maintainers`.

I could add you a dedicated and stable entry point for this, but I personally don't see how that would be worthwhile for this library.

Are you opposed to removing `libhsts` entirely? Do you see value in it?
