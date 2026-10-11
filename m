From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: speculatively try unpacking any file
Date: Sun, 11 Oct 2026 23:25:08 +0000
Message-ID: <566897.rc4243684932@nixpkgs.nixlore.dev>
In-Reply-To: <566897.patch.c9eec49812c9@nixpkgs.nixlore.dev>
References: <566897@nixpkgs.nixlore.dev> <566897.patch.c9eec49812c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566897#discussion_r4243684932
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/setup-hook.sh b/pkgs/by-name/_7/_7zz/setup-hook.sh
> @@ -1,5 +1,17 @@
> [...]
> +# 7zip supports unpacking many formats.
> +# No need to implement our own inaccurate extension-based detection.
> +_tryUnpack7zip() {
> +  if [[ ! -f "$curSrc" ]] || [[ "$curSrc" == *.tar.* ]]; then
> +    # Compressed tarballs should use tar instead, and 7zip doesn't
> +    # recursively unpack. So it would just leave a .tar file in
> +    # the build directory
> +    return 1;

nit: no need for `;`
