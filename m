From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 22:08:14 +0000
Message-ID: <573013.rc4319370883@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319370883
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/affine-server.nix b/nixos/tests/affine-server.nix
> @@ -0,0 +1,128 @@
> [...]
> +      database.createLocally = true;
> +
> +      redis.createLocally = true;
> +
> +      settings = {
> +        server.host = domain;
> +        # will be set automatically
> +        crypto.privateKey = null;


```suggestion
        server.host = domain;
        server.https = true;
```
* from the module comments, `privateKey` now defaults to `null`, so it doesn't have to be set here
* `https` now defaults to nginx + ACME, so set https for this test
