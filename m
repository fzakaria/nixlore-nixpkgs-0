From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Fri, 06 Feb 2026 19:49:07 +0000
Message-ID: <476301.rc2775750907@nixpkgs.nixlore.dev>
In-Reply-To: <476301.patch.a61e4dbb180c@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev> <476301.patch.a61e4dbb180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2775750907
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
> @@ -27,7 +27,11 @@ _linkDeps() {
>    local dll
>    _dllDeps "$target" | while read dll; do
>      echo '  dll:' "$dll"
> -    if [[ -e "$dir/$dll" ]]; then continue; fi
> +    if [[ -L "$dir/$dll" || -e "$dir/$dll" ]]; then continue; fi
> +    if [[ $dll = cygwin1.dll ]]; then
> +      CYGWIN+=\ winsymlinks:nativestrict ln -sr /bin/cygwin1.dll "$dir"

```sugestion
    CYGWIN+=' winsymlinks:nativestrict' ln -sr /bin/cygwin1.dll "$dir"
```
I think is easier to read?
