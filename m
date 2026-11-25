From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/3proxy: use systemd LoadCredential with DynamicUser for usersFile
Date: Wed, 25 Nov 2026 13:25:50 +0000
Message-ID: <591669.rc4695555979@nixpkgs.nixlore.dev>
In-Reply-To: <591669.rc4683703186@nixpkgs.nixlore.dev>
References: <591669@nixpkgs.nixlore.dev> <591669.rc4683703186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591669#discussion_r4695555979
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
> @@ -158,6 +157,16 @@
>      peer1.wait_for_unit("3proxy.service")
>      peer1.wait_for_open_port(9999)
>  
> +    # 3proxy.passwd is owned by root and is not directly accessible to the service account.
> +    peer3.succeed("""
> +        install -o root -g root -m 0400 /dev/null /etc/3proxy.passwd
> +        printf '%s\\n' 'admin:CR:$1$.GUV4Wvk$WnEVQtaqutD9.beO5ar1W/' > /etc/3proxy.passwd
> +    """)

Okay, if tempfiles is preferred, it is done in one line.  I believe your will prefer this.
