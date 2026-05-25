From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 08:01:08 +0000
Message-ID: <512046.rc3296841775@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.4b07f5f523c6@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.4b07f5f523c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3296841775
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/funkwhale/default.nix b/nixos/tests/web-apps/funkwhale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("funkwhale-server.service")
> +    machine.wait_for_unit("funkwhale-beat.service")
> +    machine.wait_for_unit("funkwhale-worker.service")
> +    machine.wait_for_unit("funkwhale.target")

All of these services belong to the funkwhale target, so it's sufficient to just wait for that:

```shellSession
[root@machine:~]# systemctl list-dependencies funkwhale.target
funkwhale.target
● ├─funkwhale-beat.service
● ├─funkwhale-server.service
○ ├─funkwhale-setup.service
● └─funkwhale-worker.service
```


```suggestion
    machine.wait_for_unit("funkwhale.target")
```
