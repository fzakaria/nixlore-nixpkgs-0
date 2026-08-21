From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations.<name>.useGrpcErrorPages option
Date: Fri, 21 Aug 2026 18:22:37 +0000
Message-ID: <549553.rc3832660318@nixpkgs.nixlore.dev>
In-Reply-To: <549553.rc3832001692@nixpkgs.nixlore.dev>
References: <549553@nixpkgs.nixlore.dev> <549553.rc3832001692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549553#discussion_r3832660318
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/grpc-locations.conf b/nixos/modules/services/web-servers/nginx/grpc-locations.conf
> @@ -0,0 +1,45 @@
> [...]
> +  default_type application/grpc;
> +  return 204;
> +}
> +location @grpc_unauthenticated {
> +  add_header grpc-status 16;
> +  add_header grpc-message unauthenticated;
> +  default_type application/grpc;
> +  return 200;

Looking at https://grpc.io/docs/guides/wire one more time, it seems 200 is used everywhere.

I updated everything to use 200.
