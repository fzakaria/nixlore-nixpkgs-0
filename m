From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 23 Mar 2026 15:36:05 +0000
Message-ID: <501463.rc2975840733@nixpkgs.nixlore.dev>
In-Reply-To: <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev> <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#discussion_r2975840733
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
> @@ -189,5 +201,27 @@
> [...]
> +
> +      passwordFile.start()
> +
> +      with subtest("webuiPasswordFile injects password at startup"):
> +          # Simulate a secret management tool writing the password file
> +          passwordFile.succeed("mkdir -p /run/secrets")
> +          passwordFile.succeed("echo -n adminadmin > /run/secrets/qbittorrent-password")
> +          passwordFile.systemctl("restart qbittorrent.service")

Iiuc this test will add the password to an existing config file. As the service starts and stops, writing the config file. 

To be complete it'd be good to also test when there if no existing config file. So the password file should exist before `qbittorrent.service` is started. Maybe possible to with tmpfiles?
