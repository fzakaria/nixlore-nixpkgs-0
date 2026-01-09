From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: fix Japanese text selection with patched luajit
Date: Fri, 09 Jan 2026 18:16:37 +0000
Message-ID: <478448.rc2677158461@nixpkgs.nixlore.dev>
In-Reply-To: <478448.rc2677077666@nixpkgs.nixlore.dev>
References: <478448@nixpkgs.nixlore.dev> <478448.rc2677077666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478448#discussion_r2677158461
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koreader/package.nix b/pkgs/by-name/ko/koreader/package.nix
> @@ -70,9 +69,14 @@ stdenv.mkDerivation {
> [...]
>    ''
> +  # Fix shebang
> +  + ''
> +    substituteInPlace $out/lib/koreader/reader.lua \
> +      --replace-fail '#!/usr/lib/koreader/luajit' '#!'"$out"'/lib/koreader/luajit'
> +  ''
>    # Link required binaries
> +  # Use embedded LuaJIT

Hi,

Yes, I'll add that.

This is a problem specific to Koreader, which has its own LuaJIT.

Best Regards
