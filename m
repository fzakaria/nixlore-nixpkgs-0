From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Mon, 31 Aug 2026 22:37:49 +0000
Message-ID: <527821.rc3899035881@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435429252@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435429252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3899035881
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iocaine.nix b/nixos/tests/iocaine.nix
> @@ -0,0 +1,89 @@
> [...]
> +    iocaine_default.succeed("curl -s --show-error --fail http://127.0.0.1:42069/a/path/very/deep/into/the/forest/ -A 'Perplexity'")
> +    iocaine_default.fail("curl -s --show-error --fail http://127.0.0.1:42042/metrics")
> +
> +    iocaine_kdl.wait_for_unit("iocaine.service")
> +    iocaine_kdl.fail("curl -s --show-error --fail http://127.0.0.1:42069/random-path/yes/")
> +    iocaine_kdl.fail("curl -s --show-error --fail http://127.0.0.1:42069/ -A 'Googlebot'")
> +    iocaine_kdl.succeed("curl -s --show-error --fail http://127.0.0.1:42069/a/path/very/deep/into/the/forest/ -A 'Perplexity'")
> +    iocaine_kdl.fail("curl -s --show-error --fail http://127.0.0.1:42042/metrics")

fully removed the kdl parsing test
