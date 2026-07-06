From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Mon, 06 Jul 2026 19:01:12 +0000
Message-ID: <501943.rc3531396833@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3527757980@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3527757980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3531396833
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox-syncserver.nix b/nixos/tests/firefox-syncserver.nix
> @@ -1,32 +1,54 @@
> [...]
> -    machine.wait_until_succeeds("curl --fail http://127.0.0.1:5000")
> -
> -  '';
> +        testScript = ''
> +          machine.wait_for_unit("multi-user.target")
> +          machine.wait_until_succeeds("systemctl is-active firefox-syncserver.service", timeout=120)
> +          machine.wait_for_open_port(5000)
> +          machine.wait_until_succeeds("curl --fail http://127.0.0.1:5000")

Great suggestion! Implemented :)
