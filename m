From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.19.1 -> 4.0.0
Date: Sun, 26 Apr 2026 18:55:10 +0000
Message-ID: <461007.rc3143975908@nixpkgs.nixlore.dev>
In-Reply-To: <461007.patch.f34ef5a650d4@nixpkgs.nixlore.dev>
References: <461007@nixpkgs.nixlore.dev> <461007.patch.f34ef5a650d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461007#discussion_r3143975908
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -46,17 +53,18 @@ buildGoModule (finalAttrs: {
>      ldflags="''${old_ldflags}"
>  
>      # skipping version tests because they require dot git directory
> -    substituteInPlace cmd/helm/version_test.go \
> +    substituteInPlace pkg/cmd/version_test.go \
>        --replace "TestVersion" "SkipVersion"

In addition to @saschagrunert's comments, please use `--replace-fail` for all of these to catch renamed tests in the future.
