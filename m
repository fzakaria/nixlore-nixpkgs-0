From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 14:51:45 +0000
Message-ID: <509610.rc3118314988@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118314988
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,83 @@
> [...]
> +    import json
> +
> +    machine.start()
> +    machine.wait_for_unit("uptime-kuma.service")
> +    machine.wait_for_open_port(3001)
> +
> +    # provision user 'admin' with password 'pa55word'
> +    machine.succeed("echo \"insert into user (username, password) values ('admin', '\\$2a\\$10\\$hw5bVN4WbMz1aBr98SJ34.jcihp9bor3lzjYtewtHuudayasapzrW');\" | sqlite3 /var/lib/uptime-kuma/kuma.db");

This probably needs proper escaping and `kumaUser` and `kumaPassword` need to be in scope.
```suggestion
    machine.succeed("echo \"insert into user (username, password) values ('${kumaUser}', '$(mkpasswd -m bcrypt "${kumaPassword}")');\" | sqlite3 /var/lib/uptime-kuma/kuma.db");
```
Maybe there is even a Nix function that can do bcrypt on a string, so you don't have to use the shell. Otherwise you could maybe do it in Python inside `testScript`. Unfortunately, I can't tell you exactly which packages are available.
