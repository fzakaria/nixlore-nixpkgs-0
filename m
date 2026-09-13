From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sun, 13 Sep 2026 16:12:47 +0000
Message-ID: <562933.rc4000112964@nixpkgs.nixlore.dev>
In-Reply-To: <562933.patch.3650b5b0e867@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev> <562933.patch.3650b5b0e867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#discussion_r4000112964
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
> @@ -18,14 +18,14 @@ dartFixupHook() {
>          wrapProgramArgs+=(--suffix LD_LIBRARY_PATH : \"$APPLICATION_LD_LIBRARY_PATH\")
>      fi
>  
> -    if [[ ! -z "$extraWrapProgramArgs" ]]; then
> -        wrapProgramArgs+=("$extraWrapProgramArgs")
> +    if [ "${#extraWrapProgramArgs[@]}" -ne 0 ]; then

I guess we could do this unconditionally?
