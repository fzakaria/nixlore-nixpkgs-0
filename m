From: "byteforge38" <byteforge38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config: add replaceStdenv, cudaCapabilities, cudaForwardCompat options
Date: Fri, 16 Jan 2026 03:00:25 +0000
Message-ID: <479234.rc2696681554@nixpkgs.nixlore.dev>
In-Reply-To: <479234.rc2688201253@nixpkgs.nixlore.dev>
References: <479234@nixpkgs.nixlore.dev> <479234.rc2688201253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479234#discussion_r2696681554
X-GitHub-Login: byteforge38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
> @@ -43,7 +43,7 @@ in
>  # Select the appropriate stages for the platform `system'.
>  if crossSystem != localSystem || crossOverlays != [ ] then
>    stagesCross
> -else if config ? replaceStdenv then
> +else if (config.replaceStdenv or null) != null then

You're right, let me simplify it
