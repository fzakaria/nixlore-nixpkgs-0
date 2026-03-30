From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 30 Mar 2026 19:00:17 +0000
Message-ID: <501463.rc3011637019@nixpkgs.nixlore.dev>
In-Reply-To: <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev> <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#discussion_r3011637019
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -131,6 +170,17 @@ in
> [...]
> +    webuiPasswordFile = mkOption {
> +      type = nullOr path;
> +      default = null;
> +      description = ''
> +        Path to a file containing the plaintext WebUI password.
> +        The password will be hashed using PBKDF2-HMAC-SHA512 and
> +        injected into the config at service startup.
> +        This is useful with secret management tools like sops-nix.

may be biased but this feels common knowledge, or well, I don't believe we need to justify the option here, just explain it.
up to the PR author though, if you disagree.
