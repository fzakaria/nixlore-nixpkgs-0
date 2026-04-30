From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Thu, 30 Apr 2026 23:40:56 +0000
Message-ID: <442017.rc3171396650@nixpkgs.nixlore.dev>
In-Reply-To: <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3171396650
X-GitHub-Login: LunNova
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

Is this right? [bash manual says:](https://www.gnu.org/software/bash/manual/bash.html#:~:text=If%20you%20want%20to%20match%20%E2%80%98initial%20string%E2%80%99)

> If you want to match ‘initial string’ at the start of a line, the following will work:
> 
> ```bash
> [[ $line =~ ^"initial string" ]]
> ```
> 
> but this will not:
> 
> ```bash
> [[ $line =~ "^initial string" ]]
> ```
