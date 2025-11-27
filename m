From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDotnetModule: requite useRuntime for `--runtime` flag in configurePhase
Date: Thu, 27 Nov 2025 16:02:01 +0000
Message-ID: <464114.rc2569394700@nixpkgs.nixlore.dev>
In-Reply-To: <464114.patch.7e7a02ab4dbc@nixpkgs.nixlore.dev>
References: <464114@nixpkgs.nixlore.dev> <464114.patch.7e7a02ab4dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464114#discussion_r2569394700
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
> @@ -26,17 +26,19 @@ dotnetConfigurePhase() {
> [...]
> -    flags+=("--runtime" "$runtimeId")
> -  fi
> -
>    dotnetRestore() {
>      local -r projectFile="${1-}"
>      for runtimeId in "${runtimeIds[@]}"; do
> +      local runtimeIdFlags=()
> +      if [[ -n $useRuntime ]]; then

I think `useRuntime` still needs to be set like in the other hooks?
