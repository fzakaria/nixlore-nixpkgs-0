From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sun, 02 Aug 2026 00:36:28 +0000
Message-ID: <510342.rc3697047852@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.485afcd84423@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.485afcd84423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3697047852
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -0,0 +1,346 @@
> [...]
> +        }
> +    }
> +    for line in lines {
> +        f.write_all(line.as_bytes())?;
> +        f.write_all(b"\n")?;
> +    }
> +    Ok(())
> +}

Wouldn't we usually do an atomic replace style write, rather than appending to the file directly? Is there a good reason we don't need to do that here? Of course, this file is about to be replaced by the real userborn run anyway, so its data doesn't matter in the *normal* case. But if there's a crash between when we do these writes and when userborn replaces this file, the new lines could end up corrupted for the next boot.
