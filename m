From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Tue, 13 Jan 2026 07:23:19 +0000
Message-ID: <461327.c3742465321@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3742465321
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added

```nix
      BindReadOnlyPaths = [
        "/var/run/systemd/private"
        "/var/run/dbus/system_bus_socket"
      ];
```

and `PrivateUsers = lib.mkForce false;` and that seems to have done the trick for me.
