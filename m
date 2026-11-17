From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-validate: fix hang with Go 1.27 encoding/json
Date: Tue, 17 Nov 2026 18:02:40 +0000
Message-ID: <589201.rc4603690348@nixpkgs.nixlore.dev>
In-Reply-To: <589201.rc4600483271@nixpkgs.nixlore.dev>
References: <589201@nixpkgs.nixlore.dev> <589201.rc4600483271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589201#discussion_r4603690348
X-GitHub-Login: philipmw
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

Thanks for the review. I shortened the comment.

Re: bumping kube-openapi -- I did not find a way to bump _just_ kube-openapi. It needs bumping the k8s.io/{api,apimachinery,apiextensions-apiserver,apiserver,client-go} family. That bigger bump is proposed in https://github.com/kubernetes-sigs/kubectl-validate/pull/185 but that is still open.

This patch is basically what upstream is already doing.
