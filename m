From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 24 Nov 2026 12:14:32 +0000
Message-ID: <571580.rc4679823975@nixpkgs.nixlore.dev>
In-Reply-To: <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4679823975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -15,6 +15,13 @@
>  
>  - `perlPackages.buildPerlPackage` and `perlPackages.buildPerlModule` now enable `strictDeps` and `__structuredAttrs` by default.
>  
> +- `git` on Darwin now reads {file}`/etc/gitconfig` and {file}`/etc/gitattributes`, the same as on Linux and as Apple's {command}`/usr/bin/git` does. Before, it read only the {file}`gitconfig` in its own store path and ignored {file}`/etc`. The macOS keychain stays the default credential helper; to turn it off, reset the helper list in {file}`/etc/gitconfig` or {file}`~/.gitconfig`:

```suggestion
- `git` on Darwin now reads again {file}`/etc/gitconfig` and {file}`/etc/gitattributes`, the same as on Linux and as Apple's {command}`/usr/bin/git` does.
  The macOS keychain stays the default credential helper. To undo that setting, set credential.helper to empty in your {file}`gitconfig`:
```
there are also at least the repos gitconfig and .config/git/config where this can be written and I do not think we need to list them all.
