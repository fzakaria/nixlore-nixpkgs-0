From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cygwin-dll-link: cleanup
Date: Sun, 08 Feb 2026 18:42:35 +0000
Message-ID: <488398.rc2779653662@nixpkgs.nixlore.dev>
In-Reply-To: <488398.patch.208e7dd03b5c@nixpkgs.nixlore.dev>
References: <488398@nixpkgs.nixlore.dev> <488398.patch.208e7dd03b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488398#discussion_r2779653662
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
> @@ -24,16 +27,16 @@ _linkDeps() {
> [...]
> +  _dllDeps "$target" | while read -r dll; do
>      echo '  dll:' "$dll"
>      if [[ -e "$dir/$dll" ]]; then continue; fi
>      # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
> -    local dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"
> -    if [[ -z "$dllPath" ]]; then
> +    local dllPath
> +    if ! dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"; then

woah I never considered looking at the exit status of a process in an assignment like that. Kinda tricky, but I'm OK with it.
