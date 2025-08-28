From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbeautify: 2.27.0 -> 3.1.1
Date: Thu, 28 Aug 2025 11:14:54 +0000
Message-ID: <437876.rc2307086443@nixpkgs.nixlore.dev>
In-Reply-To: <437876.rc2307010507@nixpkgs.nixlore.dev>
References: <437876@nixpkgs.nixlore.dev> <437876.rc2307010507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437876#discussion_r2307086443
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -2,42 +2,101 @@
> [...]
> +    broken = stdenv.hostPlatform.isLinux && (lib.versionOlder swift.version "6.0");
>      description = "Little beautifier tool for xcodebuild";
>      homepage = "https://github.com/cpisciotta/xcbeautify";
>      license = lib.licenses.mit;
> -    platforms = lib.platforms.darwin;
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-linux"

yes please have a look at https://github.com/cpisciotta/xcbeautify
This software has no business running on linux, so if you truly want to fix the issues, you need to make sure it builds only on darwin.
