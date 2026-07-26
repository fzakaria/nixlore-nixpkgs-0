From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sun, 26 Jul 2026 22:29:17 +0000
Message-ID: <510342.rc3653579338@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.485afcd84423@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.485afcd84423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3653579338
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -0,0 +1,346 @@
> [...]
> +    let passwd = args.directory.join("passwd");
> +    let group = args.directory.join("group");
> +    let shadow = args.directory.join("shadow");
> +
> +    // append_lines() does not create, and shadow must never be 0644.
> +    touch(&passwd, 0o644)?;
> +    touch(&group, 0o644)?;
> +    touch(&shadow, 0o640)?;

This should follow the Userborn (and sysusers) default of 0000 mode.
