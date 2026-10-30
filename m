From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Fri, 30 Oct 2026 06:04:32 +0000
Message-ID: <556271.rc4420896459@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r4420896459
X-GitHub-Login: RossSmyth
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

Anyone installing items during either check phase is making a mistake and we should not encourage it. There is a reason why these are ran after the fixup phase.
