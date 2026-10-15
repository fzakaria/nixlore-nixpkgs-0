From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: add setup hook
Date: Thu, 15 Oct 2026 13:55:08 +0000
Message-ID: <574369.rc4283870099@nixpkgs.nixlore.dev>
In-Reply-To: <574369.rc4283809698@nixpkgs.nixlore.dev>
References: <574369@nixpkgs.nixlore.dev> <574369.rc4283809698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574369#discussion_r4283870099
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libarchive/setup-hook.sh b/pkgs/by-name/li/libarchive/setup-hook.sh
> @@ -0,0 +1,6 @@
> +unpackCmdHooks+=(_tryBsdunzip)
> +_tryBsdunzip() {
> +    if ! [[ "$curSrc" =~ \.zip$ ]]; then return 1; fi

Can also just speculatively unpack as long as it doesn't leave anything behind and fails with an error code.
