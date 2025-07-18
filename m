From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove outdated conditional logic
Date: Fri, 18 Jul 2025 23:39:06 +0000
Message-ID: <426524.rc2217040468@nixpkgs.nixlore.dev>
In-Reply-To: <426524.patch.909ba2700c69@nixpkgs.nixlore.dev>
References: <426524@nixpkgs.nixlore.dev> <426524.patch.909ba2700c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426524#discussion_r2217040468
X-GitHub-Login: TomaSajt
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

Will upstream ever handle deal with whatever issue we're fixing here?
(I don't really know a lot about this, I have not read the discussion)
