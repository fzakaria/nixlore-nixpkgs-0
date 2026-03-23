From: "takac" <takac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 23 Mar 2026 23:15:18 +0000
Message-ID: <501463.rc2978139119@nixpkgs.nixlore.dev>
In-Reply-To: <501463.rc2975933582@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev> <501463.rc2975933582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#discussion_r2978139119
X-GitHub-Login: takac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -54,6 +54,34 @@ let
> [...]
> +    with open(password_file) as f:
> +        password = f.read().rstrip('\n')
> +
> +    salt = os.urandom(16)
> +    dk = hashlib.pbkdf2_hmac('sha512', password.encode('utf-8'), salt, 100000, dklen=64)
> +    pbkdf2 = f"@ByteArray({base64.b64encode(salt).decode()}:{base64.b64encode(dk).decode()})"
> +
> +    config = configparser.RawConfigParser()

This should be all mitigated by the fact that nix writes the config file out as an ini file right before this python code steps in. If this was just custom qbit config then there would likely be a problem.
