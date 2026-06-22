From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpmConfigHook: allow opt-out
Date: Mon, 22 Jun 2026 15:44:12 +0000
Message-ID: <534242.rc3453588407@nixpkgs.nixlore.dev>
In-Reply-To: <534242.rc3453519323@nixpkgs.nixlore.dev>
References: <534242@nixpkgs.nixlore.dev> <534242.rc3453519323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534242#discussion_r3453588407
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -118,4 +118,6 @@ pnpmConfigHook() {
>      echo "Finished pnpmConfigHook"
>  }
>  
> -postConfigureHooks+=(pnpmConfigHook)
> +if [ -z "${dontPnpmConfigure-}" ]; then

Actually yes, that adds a hook. Let me remove this.
