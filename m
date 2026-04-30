From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vnstat: add RFC-42 settings and NixOS test
Date: Thu, 30 Apr 2026 13:00:20 +0000
Message-ID: <514050.rc3168080680@nixpkgs.nixlore.dev>
In-Reply-To: <514050.patch.4b1a16ac0bd1@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev> <514050.patch.4b1a16ac0bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050#discussion_r3168080680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vnstat.nix b/nixos/tests/vnstat.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("vnstat.service")
> +    machine.succeed("id -u vnstatd")
> +    machine.succeed("systemctl show -p User --value vnstat.service | grep -Fx vnstatd")

```suggestion
```
I do not see the value of testing that
