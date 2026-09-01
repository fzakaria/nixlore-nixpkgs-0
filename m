From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Tue, 01 Sep 2026 16:00:38 +0000
Message-ID: <555141.rc3905956571@nixpkgs.nixlore.dev>
In-Reply-To: <555141.rc3897326317@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.rc3897326317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3905956571
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/opengist-modular.nix b/nixos/tests/opengist-modular.nix
> @@ -0,0 +1,21 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("opengist.service")
> +    print(machine.execute("systemctl status opengist"))
> +    print(machine.execute("journalctl -u opengist -n 100 --no-pager"))
> +    machine.wait_until_succeeds("curl -s http://localhost:6157", timeout=60)

Opengist already does all of that during the checkPhase. It would just add duplicates and complexity. See https://github.com/thomiceli/opengist/blob/master/internal/web/test/server.go and https://github.com/thomiceli/opengist/blob/master/internal/web/test/api.go
