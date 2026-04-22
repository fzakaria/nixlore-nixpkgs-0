From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Wed, 22 Apr 2026 20:45:48 +0000
Message-ID: <508608.rc3126814111@nixpkgs.nixlore.dev>
In-Reply-To: <508608.r4089929694@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.r4089929694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3126814111
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-subids/src/subid.rs b/pkgs/by-name/ni/nixos-subids/src/subid.rs
> @@ -0,0 +1,348 @@
> [...]
> +                .with_context(|| format!("Failed to create {}", tmp.display()))?;
> +            f.write_all(buffer.as_bytes())?;
> +            f.sync_all()?;
> +        }
> +
> +        // If the target is a symlink, remove it so rename() produces a
> +        // regular file at the final path.
> +        if let Ok(md) = fs::symlink_metadata(path) {

nit: I believe fs::rename below should unconditionally remove the target here, even if i symlink (exception would just be a directory) .
