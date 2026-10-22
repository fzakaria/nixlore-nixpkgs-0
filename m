From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Thu, 22 Oct 2026 02:22:51 +0000
Message-ID: <574002.rc4343947654@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.571a2391039d@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.571a2391039d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4343947654
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
> @@ -13,7 +13,15 @@ swiftpm_addCVars() {
> [...]
>          # Compiler plugins
>          if [[ "$d" =~ plugins(/testing)?$ && -n "$(ls "$d"/*@sharedLibrary@)" ]]; then
> -            appendToVar swiftpmFlags -Xswiftc -plugin-path -Xswiftc "$d"
> +            pluginServerPath="$1/libexec/swift/plugins"
> +            if [[ -e "$1/libexec/swift/plugins" && "$(ls "$pluginServerPath" | wc -l)" -eq "1" ]]; then
> +              # Only one plugin server in `libexec/swift/plugins` is supported for now.
> +              # Support for more can be added later when it’s needed.
> +              pluginServerExePath=$pluginServerPath/*

Apparently this is not working like we would expect: "scalar assignment expands variables but does not expand globs":

```
bash-3.2$ path=/Users/ihrachyshka
bash-3.2$ another_path=$path/*
bash-3.2$ echo "$another_path"
/Users/ihrachyshka/*
```
