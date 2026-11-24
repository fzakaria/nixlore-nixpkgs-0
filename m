From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/3proxy: use systemd LoadCredential with DynamicUser for usersFile
Date: Tue, 24 Nov 2026 16:16:31 +0000
Message-ID: <591669.rc4683007394@nixpkgs.nixlore.dev>
In-Reply-To: <591669.rc4669212664@nixpkgs.nixlore.dev>
References: <591669@nixpkgs.nixlore.dev> <591669.rc4669212664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591669#discussion_r4683007394
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
> @@ -158,6 +156,16 @@
> [...]
> +    peer3.succeed("""
> +        install -o root -g root -m 0400 /dev/null /etc/3proxy.passwd
> +        printf '%s\\n' 'admin:CR:$1$.GUV4Wvk$WnEVQtaqutD9.beO5ar1W/' > /etc/3proxy.passwd
> +    """)
> +    peer3.succeed("test -f /etc/3proxy.passwd")
> +    peer3.succeed("test \"$(stat -c '%U:%G:%a' /etc/3proxy.passwd)\" = 'root:root:400'")
> +    peer3.systemctl("restart 3proxy.service")
> +    peer3.wait_for_unit("3proxy.service")

Many thanks for the review and for catching this startup race condition. I've addressed it by preventing the service from starting automatically and starting it explicitly only after the password file has been created.
