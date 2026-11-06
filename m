From: "oxidase" <oxidase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Fri, 06 Nov 2026 06:04:45 +0000
Message-ID: <576696.rc4489542065@nixpkgs.nixlore.dev>
In-Reply-To: <576696.rc4488849242@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev> <576696.rc4488849242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#discussion_r4489542065
X-GitHub-Login: oxidase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
> @@ -89,7 +89,7 @@ let
>  
>    src = fetchzip {
>      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
> -    hash = "sha256-sL6fIV2K/00nx1+SrQTWnsPqfg6amHx4053UZNwgg0o=";
> +    hash = "sha256-U6HMAhrFFbZnq4vyEUtQGE+/xJLNNf9FhLQGF6ZMdBM=";

it was `echo "sha256-$(openssl dgst -sha256 -binary bazel-9.3.2-dist.zip | openssl base64 -A)"` or

```
nix hash file --type sha256 --sri bazel-9.3.2-dist.zip
sha256-U6HMAhrFFbZnq4vyEUtQGE+/xJLNNf9FhLQGF6ZMdBM=
```

but has to be `nix hash convert --hash-algo sha256 --to sri 010ghv9sjwlpl0bmkp5yxfxik3476cnh7v1f561rn7zszcyg5yid`

with argument from 
```
nix-prefetch-url --unpack https://github.com/bazelbuild/bazel/releases/download/9.3.2/bazel-9.3.2-dist.zip
path is '/nix/store/199ys0zblv4lm38s9h0bqnz2gmfk6ydy-bazel-9.3.2-dist.zip'
010ghv9sjwlpl0bmkp5yxfxik3476cnh7v1f561rn7zszcyg5yid
```
