From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettier: don't put anything in package root, and wrap plugins properly
Date: Thu, 23 Oct 2025 21:27:04 +0000
Message-ID: <454726.rc2457447245@nixpkgs.nixlore.dev>
In-Reply-To: <454726.patch.2597cbe7afeb@nixpkgs.nixlore.dev>
References: <454726@nixpkgs.nixlore.dev> <454726.patch.2597cbe7afeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454726#discussion_r2457447245
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -103,7 +103,7 @@ let
>    nodeEntryPointOf =
>      plugin:
>      let
> -      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.packageName}";
> +      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.pname}";

Other references, and doc-comments, for `packageName` may need updated to `pname` too to avoid future issues being opened when `lib.warn` and/or `throw` branches get tripped
