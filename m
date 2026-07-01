From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: 0.193.0 -> 1.14.0
Date: Wed, 01 Jul 2026 06:35:02 +0000
Message-ID: <492669.rc3503750321@nixpkgs.nixlore.dev>
In-Reply-To: <492669.patch.36e2a6f264fc@nixpkgs.nixlore.dev>
References: <492669@nixpkgs.nixlore.dev> <492669.patch.36e2a6f264fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492669#discussion_r3503750321
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-cloud/sources.json b/pkgs/by-name/ya/yandex-cloud/sources.json
> @@ -1,25 +1,25 @@
> [...]
> +      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.14.0/darwin/arm64/yc",
> +      "hash": "sha256-5hvZlI5mVyTQCJZ+XbxEdm+08ZkTxf9d+NvqnOhl7oM="
>      },
>      "aarch64-linux": {
> -      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/0.193.0/linux/arm64/yc",
> -      "hash": "sha256-Vf9IIZOj5kb1c5TUM4vSpwNplCnHhDE1CYd5fyagZ9s="
> +      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.14.0/linux/arm64/yc",
> +      "hash": "sha256-ji3ba5I51NrlVINoCAzUGS3xKoLRRPM8rX8mgL+5p+E="

Hm, looks like the hashes are wrong, at least for `linux/arm64`.
```
$ nix hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --type sha256 https://storage.yandexcloud.net/yandexcloud-yc/release/1.14.0/linux/arm64/yc)"
path is '/nix/store/v2i3pw0ajsp0m5dyrn4w7fh37p2hqq1s-yc'
sha256-XxeSL2N7ZDF7Ri1ZWx5MZHpZW6kzs8hNrvwPL0IXE10=
```
