From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/3proxy: use systemd LoadCredential with DynamicUser for usersFile
Date: Mon, 23 Nov 2026 17:10:59 +0000
Message-ID: <591669.rc4669212664@nixpkgs.nixlore.dev>
In-Reply-To: <591669.patch.5891ed38acbe@nixpkgs.nixlore.dev>
References: <591669@nixpkgs.nixlore.dev> <591669.patch.5891ed38acbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591669#discussion_r4669212664
X-GitHub-Login: misuzu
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

```
[22.16s] !!! Traceback (most recent call last):
[22.16s] !!!   File "<string>", line 17, in <module>
[22.16s] !!!     peer3.wait_for_unit("3proxy.service")
[22.16s] !!!
[22.16s] !!! RequestedAssertionFailed: unit "3proxy.service" reached state "failed"
[22.16s] cleanup
[22.16s] kill QemuMachine (pid 48)
```
