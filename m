From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: remove geary from default apps selection
Date: Mon, 05 Jan 2026 02:56:55 +0000
Message-ID: <476779.rc2660163533@nixpkgs.nixlore.dev>
In-Reply-To: <476779.patch.33880cb92b40@nixpkgs.nixlore.dev>
References: <476779@nixpkgs.nixlore.dev> <476779.patch.33880cb92b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476779#discussion_r2660163533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -67,6 +67,8 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
>  
>  - The Bash implementation of the `nixos-rebuild` program is removed. All switchable systems now use the Python rewrite. Any prior usage of `system.rebuild.enableNg` must now be removed. If you have any outstanding issues with the new implementation, please open an issue on GitHub.
>  
> +- `services.desktopManager.gnome` no longer contains `programs.geary` in its default install as it is not part of the GNOME [core applications](https://apps.gnome.org/) list. Geary's position in the favorite apps section has been replaced by GNOME Text Editor. No changes were made to `programs.geary` otherwise.

Would be nice to include the specific option to make it easier for people to migrate:

```suggestion
- `services.desktopManager.gnome` no longer installs Geary e-mail client by default, as it is not part of the GNOME [core applications](https://apps.gnome.org/) list. Geary's position in the favorite apps section has been replaced by GNOME Text Editor. To keep it installed, add `programs.geary.enable = true;` to your config.
```
