From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Tue, 28 Jul 2026 16:36:02 +0000
Message-ID: <510342.rc3667447236@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3653579338@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3653579338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3667447236
X-GitHub-Login: r-vdp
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

done
