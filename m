From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Thu, 05 Nov 2026 13:21:59 +0000
Message-ID: <556271.rc4480946175@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc4420896459@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc4420896459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r4480946175
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -122,3 +121,22 @@ pnpmConfigHook() {
> [...]
> +            -delete
> +    done
> +}
> +
> +if [ -z "${dontPnpmConfigure-}" ] && [ -z "${dontPnpmStripInstallState-}" ]; then
> +  postFixupHooks+=(pnpmStripInstallState)
> +  # pnpm might be called during installCheckPhase. Cleanup here afterwards as well
> +  postInstallCheckHooks+=(pnpmStripInstallState)

Dropped.
