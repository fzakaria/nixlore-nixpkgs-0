From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: fix e2e tests in unsandboxed darwin builds
Date: Fri, 16 Oct 2026 09:41:38 +0000
Message-ID: <574509.rc4293137977@nixpkgs.nixlore.dev>
In-Reply-To: <574509.rc4286157069@nixpkgs.nixlore.dev>
References: <574509@nixpkgs.nixlore.dev> <574509.rc4286157069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574509#discussion_r4293137977
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -76,6 +76,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    preCheck = ''
>      export HOME=$(mktemp -d)

Done in 1304fdf1d: `writableTmpDirAsHomeHook` is in `nativeCheckInputs` and the `export HOME` is gone.
