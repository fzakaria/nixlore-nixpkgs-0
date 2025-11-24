From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 21:57:26 +0000
Message-ID: <459416.rc2557836279@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.4944bbd7ae60@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.4944bbd7ae60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2557836279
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

It's not a nameref, it's a variable that contains a name of another variable. That's why I dropped the comment in my revision: on 1 hand there's no need for it, on the other it's yet another lie
