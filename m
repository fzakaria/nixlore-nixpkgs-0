From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix openssl related tests
Date: Thu, 16 Apr 2026 14:16:48 +0000
Message-ID: <510554.rc3093861795@nixpkgs.nixlore.dev>
In-Reply-To: <510554.patch.f5248024d1a3@nixpkgs.nixlore.dev>
References: <510554@nixpkgs.nixlore.dev> <510554.patch.f5248024d1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510554#discussion_r3093861795
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -467,6 +468,7 @@ let
>                "test-http2-server-unknown-protocol"
>                "test-tls-ocsp-callback"
>              ]
> +            ++ skipTests


```suggestion
            # https://github.com/NixOS/nixpkgs/pull/507974#issuecomment-4249433124
            # OpenSSL reports different errors
            # https://github.com/nodejs/node/pull/62629
            # patch does not apply
            ++ lib.optional (!lib.versionAtLeast version "24") "test-tls-junk-server"
            ++ lib.optional (majorVersion == 22) "test-tls-alert-handling"
```
