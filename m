From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 07:22:40 +0000
Message-ID: <545814.rc3740246081@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740246081
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freenet-core.nix b/nixos/tests/freenet-core.nix
> @@ -0,0 +1,25 @@
> [...]
> +  testScript = ''
> +    machine.wait_for_unit("freenet-core.service")
> +    machine.wait_for_open_port(7509)
> +    machine.succeed("curl --fail http://127.0.0.1:7509/")
> +    machine.succeed("test $(systemctl show freenet-core.service -P DynamicUser) = yes")
> +    machine.succeed("test -d /var/lib/freenet-core")
> +    machine.succeed("test -d /var/log/freenet-core")
> +  '';

I wonder if we can build (but not run) the tests in the derivation, and then call them explicitly here?
