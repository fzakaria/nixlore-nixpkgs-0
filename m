From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Sat, 16 May 2026 02:08:01 +0000
Message-ID: <519085.rc3251827164@nixpkgs.nixlore.dev>
In-Reply-To: <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3251827164
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -733,15 +731,13 @@ rec {
>    */
>    normalizePath =
>      s:
> -    warnIf (isPath s)
> -      ''
> +    if isPath s then
> +      throw ''

This will need to wait until branch‐off, but seems fine.
