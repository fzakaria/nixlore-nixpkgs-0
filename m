From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 11:28:01 +0000
Message-ID: <459416.rc2559639206@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557836279@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557836279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2559639206
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
> @@ -119,27 +125,88 @@ checkCudaFhsRefs() {
> [...]
> -    [[ ${!output:?} == "out" || ${!output:?} == "${!outputDev:?}" ]] && continue
> -    dirs="$(find "${!output:?}" -mindepth 1 -maxdepth 1)" || true
> -    if [[ -z $dirs || $dirs == "${!output:?}/nix-support" ]]; then
> -      failingOutputs+=("$output")
> +  local -a failingOutputNames=()
> +
> +  for outputName in $(getAllOutputNames); do
> +    # NOTE: Reminder that outputDev is a nameref to the dev output, so we compare it as-is against outputName rather

Roger. Smth like "NOTE: we compare names not paths"?
