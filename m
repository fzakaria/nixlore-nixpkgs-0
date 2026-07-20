From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: /etc/os-release should not be required
Date: Mon, 20 Jul 2026 00:03:39 +0000
Message-ID: <543312.c5017862353@nixpkgs.nixlore.dev>
In-Reply-To: <543312@nixpkgs.nixlore.dev>
References: <543312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543312#issuecomment-5017862353
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This doesn't appear to change the logic from AND to OR
> 
> It does. The code until now does
> 
> ```rust
>     let os_release = parse_os_release().context("Failed to parse os-release")?;
> 
>     // This is a NixOS installation if it has /etc/NIXOS or a proper /etc/os-release.
>     if !Path::new("/etc/NIXOS").is_file()
>         && !os_release
>             .get("ID")
>             .map(|id| distro_id_re.is_match(id))
>             .unwrap_or_default()
>     {
>         eprintln!("This is not a NixOS installation!");
>         die();
>     }
> 
>     // continue here
> ```
> 
> The code `parse_os_release()....?` early-returned when `/etc/os-release` doesn't exist.
> 
> It implemented AND, not OR, because `// continue here` could only be reached when both `/etc/NIXOS` and `/etc/os-release` exist.
> 
> My PR changes that because with it, `parse_os_release()....?` no longer early-returns when `/etc/os-release` doesn't exist; as the added comment describes, it returns `Ok(emptyMap)` instead.
> 
> Thus, when `/etc/NIXOS` exists and `/etc/os-release` doesn't, the code becomes:
> 
> ```rust
>     let os_release = emptyMap;
> 
>     // This is a NixOS installation if it has /etc/NIXOS or a proper /etc/os-release.
>     if false && whatever {
>         die();
>     }
> 
>     // continue here
> ```
> 
> thus `// continue here` is executed, implementing OR semantics (one of them existing is sufficient).

Gotcha, thanks! It appears this isn't about the boolean logic, just whether or not the error handling is tolerant of /etc/os-release being missing or not.
