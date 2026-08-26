From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Wed, 26 Aug 2026 11:50:34 +0000
Message-ID: <556271.rc3862416747@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3862416747
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -122,3 +121,50 @@ pnpmConfigHook() {
> [...]
> +if [ -z "${dontPnpmConfigure-}" ] && [ -z "${dontPnpmStripInstallState-}" ]; then
> +  postFixupHooks+=(pnpmStripInstallState)
> +  # installCheckPhase runs after fixupPhase, and a pnpm invocation there
> +  # regenerates .pnpm-workspace-state-v1.json behind the strip. Sweep again
> +  # afterwards; find is idempotent, so a second pass costs a walk and nothing
> +  # else. A package whose custom installCheckPhase never reaches runHook
> +  # postInstallCheck keeps whatever pnpm wrote there.
> +  postInstallCheckHooks+=(pnpmStripInstallState)

```suggestion
  # pnpm might be called during installCheckPhase. Cleanup here afterwards as well
  postInstallCheckHooks+=(pnpmStripInstallState)
```
