From: "ConcurAc" <ConcurAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Sun, 11 Oct 2026 08:02:20 +0000
Message-ID: <516038.rc4240794111@nixpkgs.nixlore.dev>
In-Reply-To: <516038.rc4195365091@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.rc4195365091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4240794111
X-GitHub-Login: ConcurAc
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

Going off the `docker-compose.yml` in retrom main branch the postgres version isn't pinned, which means it should be version 18. I'm not sure which versions are used in the embedded db or client though. 

> I am not sure how nix services handle psql version migrations, which can be a headache... 

You are right the psql version should be pinned to avoid any of these issues.

It seems upstream sqlite support is planned doesn't seem to be the current focus of development https://github.com/users/JMBeresford/projects/7?pane=issue&itemId=191596951&issue=JMBeresford%7Cretrom%7C534. When it arrives I imagine the source patching will become unnecessary for the client.
