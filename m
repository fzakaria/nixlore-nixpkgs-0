From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libhsts: fix build with gettext 0.25.0, adopt; wget2: fix build with gettext 0.25.0
Date: Tue, 29 Jul 2025 18:38:33 +0000
Message-ID: <429170.rc2240657816@nixpkgs.nixlore.dev>
In-Reply-To: <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev> <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170#discussion_r2240657816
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

With my `chromium.meta.maintainers` head on, please don't.

This chained `passthru` (`chromium.passthru.browser.passthru`) is not meant to be consumed by other packages. It is an implementation detail and will break at moments notice. Be it the fact this is currently a zstd archive with a particular layout, the structure or sheer existence of `chromiumDeps` or whatnot.

I will not let this block critical security updates of `chromium`, nor will I test every single rebuild of `wget2` caused by it.
And downloading gigabytes worth of an archive just to get a single json blob is certainly a vibe.

Please just stick with the existing approach. That will technically also provide you with a more up-to-date version of that blob, due to tracking canary versions. At least due to how it is currently implemented.

Or reconsider if we need this library at all. You were the one who added it a few years ago for wget2, years pass without a single change, only for you to drop maintainer ship in 2023, for even more years to pass without a single change.
There is virtually no value in a library that enforced HSTS based on a list from early 2021 for years and I genuinely doubt this will change a lot in the future.

But the latter is not for me to decide.
Just don't use `chromium.passthru.browser.passthru`.

Thanks
