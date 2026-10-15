From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: fix e2e tests in unsandboxed darwin builds
Date: Thu, 15 Oct 2026 17:24:55 +0000
Message-ID: <574509.rc4286157069@nixpkgs.nixlore.dev>
In-Reply-To: <574509.patch.1304fdf1d8bf@nixpkgs.nixlore.dev>
References: <574509@nixpkgs.nixlore.dev> <574509.patch.1304fdf1d8bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574509#discussion_r4286157069
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -76,6 +76,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    preCheck = ''
>      export HOME=$(mktemp -d)

By the way this could be replaced with `writableTmpDirAsHomeHook`.
