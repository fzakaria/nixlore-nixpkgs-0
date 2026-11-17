From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-validate: fix hang with Go 1.27 encoding/json
Date: Tue, 17 Nov 2026 13:51:15 +0000
Message-ID: <589201.rc4600483271@nixpkgs.nixlore.dev>
In-Reply-To: <589201.patch.6dae7a39aa51@nixpkgs.nixlore.dev>
References: <589201@nixpkgs.nixlore.dev> <589201.patch.6dae7a39aa51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589201#discussion_r4600483271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-validate/package.nix b/pkgs/by-name/ku/kubectl-validate/package.nix
> @@ -20,6 +20,22 @@ buildGoModule {
> [...]
> +  # redundant recursion.
> +  postPatch = ''
> +    substituteInPlace \
> +      vendor/k8s.io/kube-openapi/pkg/internal/third_party/go-json-experiment/json/errors.go \
> +      --replace-fail \
> +      'return e == target || target == Error || errors.Is(e.Err, target)' \
> +      'return e == target || target == Error'
> +  '';

Can't we bump kube-openapi instead?

Also the comment is way to long
