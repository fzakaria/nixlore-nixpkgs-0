From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] removeBinaryBlobsHook: init
Date: Wed, 02 Dec 2026 15:32:00 +0000
Message-ID: <596565.rc4772009091@nixpkgs.nixlore.dev>
In-Reply-To: <596565.patch.a18d058b1715@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev> <596565.patch.a18d058b1715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565#discussion_r4772009091
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202153200.9Pa6ZLm90WfP_owrvtJNqBpdyPLXHovgFPIl8cMeQqU@z>

> diff --git a/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh b/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh
> @@ -0,0 +1,18 @@
> +# shellcheck shell=bash
> +
> +removeBinaryBlobsHook() {
> +    echo Executing removeBinaryBlobsHook
> +    find . -type f | while IFS= read -r checkfile; do
> +        magic=$(@file@ -i -b "$checkfile")

Note: file is included in stdenv, so you do not need to inject it here.
https://github.com/NixOS/nixpkgs/blob/bf4bc0e021b16ee403c31bdf4df076f34f8e54c4/pkgs/stdenv/generic/common-path.nix#L23
