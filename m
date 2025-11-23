From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDotnetModule: requite useRuntime for `--runtime` flag in configurePhase
Date: Sun, 23 Nov 2025 00:13:00 +0000
Message-ID: <464114.rc2553525100@nixpkgs.nixlore.dev>
In-Reply-To: <464114.patch.7e7a02ab4dbc@nixpkgs.nixlore.dev>
References: <464114@nixpkgs.nixlore.dev> <464114.patch.7e7a02ab4dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464114#discussion_r2553525100
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
> @@ -26,14 +26,17 @@ dotnetConfigurePhase() {
>      fi
>    fi
>  
> +  if [[ -n $useRuntime ]]; then
> +    flags+=("--runtime" "$runtimeId")

This would need to be in the loop below to work properly, and it can't add to $flags for each runtime.  Copying the logic for build/publish would avoid those problems.
