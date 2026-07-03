From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 03 Jul 2026 00:09:37 +0000
Message-ID: <527821.rc3516719328@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435435372@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435435372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516719328
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iocaine.nix b/nixos/tests/iocaine.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    iocaine_kdl.wait_for_unit("iocaine.service")
> +    iocaine_kdl.fail("curl -s --show-error --fail http://127.0.0.1:42069/random-path/yes/")
> +    iocaine_kdl.fail("curl -s --show-error --fail http://127.0.0.1:42069/ -A 'Googlebot'")
> +    iocaine_kdl.succeed("curl -s --show-error --fail http://127.0.0.1:42069/a/path/very/deep/into/the/forest/ -A 'Perplexity'")
> +    iocaine_kdl.fail("curl -s --show-error --fail http://127.0.0.1:42042/metrics")
> +
> +    reverse_proxy_integration.wait_for_unit("iocaine.service")

I believe the purpose of this test upstream was just to make sure what I said in the comment below

I can add the same checking part from the other tests above this one
