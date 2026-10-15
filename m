From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: add setup hook
Date: Thu, 15 Oct 2026 13:56:02 +0000
Message-ID: <574369.rc4283881619@nixpkgs.nixlore.dev>
In-Reply-To: <574369.rc4283809698@nixpkgs.nixlore.dev>
References: <574369@nixpkgs.nixlore.dev> <574369.rc4283809698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574369#discussion_r4283881619
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libarchive/setup-hook.sh b/pkgs/by-name/li/libarchive/setup-hook.sh
> @@ -0,0 +1,6 @@
> +unpackCmdHooks+=(_tryBsdunzip)
> +_tryBsdunzip() {
> +    if ! [[ "$curSrc" =~ \.zip$ ]]; then return 1; fi

This detection (based on extension) is already used for setup hook for `unzip` and `ripunzip`, not sure if stdenv allows `file` usage.
