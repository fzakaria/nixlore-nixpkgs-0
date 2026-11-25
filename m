From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/3proxy: use systemd LoadCredential with DynamicUser for usersFile
Date: Wed, 25 Nov 2026 16:18:29 +0000
Message-ID: <591669.rc4697590258@nixpkgs.nixlore.dev>
In-Reply-To: <591669.patch.5891ed38acbe@nixpkgs.nixlore.dev>
References: <591669@nixpkgs.nixlore.dev> <591669.patch.5891ed38acbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591669#discussion_r4697590258
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
> @@ -172,6 +173,13 @@
>      peer2.wait_for_unit("3proxy.service")
>      peer2.wait_for_open_port(9999)
>  
> +    # 3proxy.passwd is owned by root and is not directly accessible to the service account.
> +    peer3.succeed("test -f /etc/3proxy.passwd")
> +    peer3.succeed("test \"$(stat -c '%U:%G:%a' /etc/3proxy.passwd)\" = 'root:root:400'")
> +
> +    peer3.systemctl("start 3proxy.service")

This is redundant
```suggestion
```
