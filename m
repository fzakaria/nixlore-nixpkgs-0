From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Mon, 12 Oct 2026 14:50:28 +0000
Message-ID: <566897.rc4249344600@nixpkgs.nixlore.dev>
In-Reply-To: <566897.rc4243699851@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev> <566897.rc4243699851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#discussion_r4249344600
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/setup-hook.sh b/pkgs/by-name/_7/_7zz/setup-hook.sh
> @@ -1,5 +1,17 @@
> [...]
> -    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
> -    7zz x -sns- -snld "$curSrc"
> +unpackCmdHooks+=(_tryUnpack7zip)
> +
> +# 7zip supports unpacking many formats.
> +# No need to implement our own inaccurate extension-based detection.
> +_tryUnpack7zip() {
> +  if [[ ! -f "$curSrc" ]] || [[ "$curSrc" == *.tar.* ]]; then

Rather than tar I used file since it is also in stdenv
