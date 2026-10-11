From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Sun, 11 Oct 2026 23:30:05 +0000
Message-ID: <566897.rc4243699851@nixpkgs.nixlore.dev>
In-Reply-To: <566897.patch.c9eec49812c9@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev> <566897.patch.c9eec49812c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#discussion_r4243699851
X-GitHub-Login: booxter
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

What about .tgz, .txz etc? ([See what stdenv handles.](https://github.com/NixOS/nixpkgs/blob/3554b585247dd6c35dd977073d852cee72d1cc28/pkgs/stdenv/generic/setup.sh#L1265-L1286))

Though maybe instead of trying to capture all possible file name suffixes, we should ask `tar` to recognize its files with `tar tf` and if it accepts the file then return 1 and let stdenv extract it?
