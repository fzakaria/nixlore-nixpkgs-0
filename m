From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgConfigCheckHook: fix pkg-config propagation
Date: Mon, 09 Nov 2026 06:32:47 +0000
Message-ID: <585253.rc4510022929@nixpkgs.nixlore.dev>
In-Reply-To: <585253.rc4509989467@nixpkgs.nixlore.dev>
References: <585253@nixpkgs.nixlore.dev> <585253.rc4509989467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585253#discussion_r4510022929
X-GitHub-Login: RossSmyth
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

Ok I didn't realize usage of this hook was that low. Never mind.
