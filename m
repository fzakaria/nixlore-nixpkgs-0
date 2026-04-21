From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 16:01:58 +0000
Message-ID: <509610.rc3118771051@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118771051
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,92 @@
> [...]
> +  testScript = ''
> +    import json
> +    import bcrypt
> +
> +    # wait for uptime kuma to open the http port; by then, the db is initialized
> +    machine.start()
> +    machine.wait_for_unit("uptime-kuma.service")
> +    machine.wait_for_open_port(3001)

```suggestion
    machine.wait_for_open_port(${kumaPort})
```
