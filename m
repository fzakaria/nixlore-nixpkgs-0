From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not skip packages with excluded transitive imports
Date: Sun, 25 Oct 2026 14:15:46 +0000
Message-ID: <578530.rc4371136826@nixpkgs.nixlore.dev>
In-Reply-To: <578530.r5643622808@nixpkgs.nixlore.dev>
References: <578530@nixpkgs.nixlore.dev> <578530.r5643622808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578530#discussion_r4371136826
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vuls/package.nix b/pkgs/by-name/vu/vuls/package.nix
> @@ -18,13 +18,22 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-1fngQuwYGKGJXValuOfpN6MGBYmc99ljrU4Zhd/xUD8=";
>  
> +  # `github.com/aquasecurity/trivy` 0.74 uses the Go 1.26 API of `encoding/json/v2`.

This doesn't really explain both the go 1.26 change and the GOEXPERIMENT change. In general, if this explanation is good, no further duplicate explanations are needed in the commit message.
