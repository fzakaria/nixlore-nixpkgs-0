From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Fri, 01 May 2026 00:23:13 +0000
Message-ID: <442017.rc3171526104@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3171396650@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3171396650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3171526104
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -46,61 +179,62 @@ cmakeConfigurePhase() {
> [...]
> 
> +    # Redefine cmakeFlags for backward compatibility purposes.
> +    # Some packages may still expect cmakeConfigurePhase
> +    # to add the full list of flags into cmakeFlags.
> +    if [[ -z "${separateCMakeEntries-}" ]]; then
> +        if [[ "$(declare -p cmakeFlags)" =~ "^declare -a" ]]; then
> +            cmakeFlags=()
> +        else

Argh! I'll correct it.
