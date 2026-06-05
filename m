From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpmConfigHook: fix pnpmWorkspaces with multiple entries under __structuredAttrs
Date: Fri, 05 Jun 2026 19:45:48 +0000
Message-ID: <526492.rc3364978441@nixpkgs.nixlore.dev>
In-Reply-To: <526492.patch.0aa20575fea5@nixpkgs.nixlore.dev>
References: <526492@nixpkgs.nixlore.dev> <526492.patch.0aa20575fea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526492#discussion_r3364978441
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -80,11 +80,17 @@ pnpmConfigHook() {
>      fi
>  
>      echo "Installing dependencies"
> -    if [[ -n "$pnpmWorkspaces" ]]; then

Note: this guard got removed (even from the non structured attrs path) but it was redundant. Now the for loop will run 0 iterations instead of being skipped.
