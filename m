From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Thu, 03 Sep 2026 08:15:58 +0000
Message-ID: <555141.rc3922479510@nixpkgs.nixlore.dev>
In-Reply-To: <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3922479510
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/opengist.nix b/nixos/tests/opengist.nix
> @@ -15,9 +17,9 @@
>    # Opengist already tests the internals during the checkPhase. Checking them here would be redundant. See https://github.com/thomiceli/opengist/blob/master/internal/web/test/api.go and https://github.com/thomiceli/opengist/blob/master/internal/web/test/server.go for more information.
>  
>    testScript = ''
> -    machine.wait_for_unit("opengist.service")
> -    print(machine.execute("systemctl status opengist"))
> -    print(machine.execute("journalctl -u opengist -n 100 --no-pager"))
> +    machine.wait_for_unit("opengist-default.service")

I don't think we need a `-default` suffix. Modular services allow you to use a different name by design and we can keep `opengist` as the default name instead of `opengist-default`.
