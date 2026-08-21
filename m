From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations.<name>.useGrpcErrorPages option
Date: Fri, 21 Aug 2026 16:42:03 +0000
Message-ID: <549553.rc3832020477@nixpkgs.nixlore.dev>
In-Reply-To: <549553.patch.85be869221bc@nixpkgs.nixlore.dev>
References: <549553@nixpkgs.nixlore.dev> <549553.patch.85be869221bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549553#discussion_r3832020477
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-grpc-error-pages.nix b/nixos/tests/nginx-grpc-error-pages.nix
> @@ -0,0 +1,40 @@
> [...]
> +    webserver.wait_for_open_port(80)
> +
> +    # regular HTTP requests should behave normally
> +    webserver.succeed("curl --fail http://localhost")
> +    assert webserver.succeed("curl -s -o /dev/null -w '%{http_code}' http://localhost/404").strip() == "404"
> +
> +    # a gRPC 401 becomes HTTP code 2xx, with grpc-message and grpc-status headers set.
> +    assert webserver.succeed("curl -s -o /dev/null --fail -w '%header{grpc-status}_%header{grpc-message}' http://localhost/grpc.reflection.v1.ServerReflection").strip() == "16_unauthenticated"

Using `t.assertEqual()` here would give you error messages that tell you the actual value as well.
