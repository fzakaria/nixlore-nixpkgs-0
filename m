From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Sun, 11 Oct 2026 13:51:03 +0000
Message-ID: <516038.rc4241812845@nixpkgs.nixlore.dev>
In-Reply-To: <516038.rc4195365091@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.rc4195365091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4241812845
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom/package.nix b/pkgs/by-name/re/retrom/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  faketty,
> +  perl,
> +  protobuf_29,
> +  webkitgtk_4_1,
> +  openssl,
> +  glib-networking,
> +  gst_all_1,
> +  postgresql,

Thanks for pinning! The docker-compose one is the external DB for the server, though. For the client's standalone mode upstream asks for `=17.2.0` (`packages/db/src/embedded.rs`). It only runs on 18 here because `trust_installation_dir` skips the version check, but every upstream client build (AppImage/Flatpak/deb and the upstream flake's FHS wrapper) creates a PG 17 data dir in the same place, so people switching to this package would hit "database files are incompatible". I'd go with `postgresql_17` to stay compatible until #534 removes the embedded DB.
