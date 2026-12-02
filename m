From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] removeBinaryBlobsHook: init
Date: Wed, 02 Dec 2026 15:36:01 +0000
Message-ID: <596565.rc4772066410@nixpkgs.nixlore.dev>
In-Reply-To: <596565.rc4772009091@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev> <596565.rc4772009091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565#discussion_r4772066410
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh b/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh
> @@ -0,0 +1,18 @@
> +# shellcheck shell=bash
> +
> +removeBinaryBlobsHook() {
> +    echo Executing removeBinaryBlobsHook
> +    find . -type f | while IFS= read -r checkfile; do
> +        magic=$(@file@ -i -b "$checkfile")

i am aware, but figured making the dependency explicit can't hurt. The comment there only calls out libtool and such, not my new hook.
