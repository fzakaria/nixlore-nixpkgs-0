From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: ensure config file exists initially
Date: Sun, 29 Mar 2026 10:13:49 +0000
Message-ID: <504535.rc3005985782@nixpkgs.nixlore.dev>
In-Reply-To: <504535.patch.8717b642a9ce@nixpkgs.nixlore.dev>
References: <504535@nixpkgs.nixlore.dev> <504535.patch.8717b642a9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504535#discussion_r3005985782
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
> @@ -62,14 +57,78 @@
> [...]
> +    with_writeable_config.wait_for_unit("sabnzbd.service")
> +    with_writeable_config.wait_until_succeeds(
> +        "curl --fail -L http://localhost:8080/"
> +    )
> +
> +    with_writeable_config.succeed("do_test")
> +
> +

Same here.
