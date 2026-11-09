From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgConfigCheckHook: fix pkg-config propagation
Date: Mon, 09 Nov 2026 06:45:12 +0000
Message-ID: <585253.rc4510081030@nixpkgs.nixlore.dev>
In-Reply-To: <585253.rc4509989467@nixpkgs.nixlore.dev>
References: <585253@nixpkgs.nixlore.dev> <585253.rc4509989467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585253#discussion_r4510081030
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh b/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh
> @@ -15,10 +15,12 @@ pkgConfigCheckHook() {
>    # Module names do not contain spaces
>    # shellcheck disable=SC2206,2048
>    for moduleName in ${pkgConfigModules[*]-}; do
> -    if ! moduleVersion="$(@pkgconfig@ --modversion "$moduleName")"; then
> +    # unlike --modversion, --exists also resolves the module's Requires

Gonna help you fix some of it via this hook :)
