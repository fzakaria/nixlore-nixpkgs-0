From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libhsts: fix build with gettext 0.25.0, adopt; wget2: fix build with gettext 0.25.0
Date: Tue, 29 Jul 2025 18:54:35 +0000
Message-ID: <429170.rc2240691307@nixpkgs.nixlore.dev>
In-Reply-To: <429170.rc2240657816@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev> <429170.rc2240657816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170#discussion_r2240691307
X-GitHub-Login: SuperSandro2000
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

I got specifically asked to reuse the source so that the hsts list is not outdated and gets updated automatically. I can also drop that part again.
