From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove outdated conditional logic
Date: Sat, 19 Jul 2025 22:19:28 +0000
Message-ID: <426524.rc2217485234@nixpkgs.nixlore.dev>
In-Reply-To: <426524.rc2217040468@nixpkgs.nixlore.dev>
References: <426524@nixpkgs.nixlore.dev> <426524.rc2217040468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426524#discussion_r2217485234
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -513,7 +508,7 @@ let
>            revert = true;
>          })
>        ]
> -      ++ lib.optionals (chromiumVersionAtLeast "131" && stdenv.hostPlatform.isAarch64) [
> +      ++ lib.optionals stdenv.hostPlatform.isAarch64 [

This has since been fixed in both electron and chromium but was kept this way so far to spare us rebuilds. Its removal is already part of a bigger cleanup and refactor for which I have not opened a PR yet.
