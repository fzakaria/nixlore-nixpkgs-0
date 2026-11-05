From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Thu, 05 Nov 2026 20:32:26 +0000
Message-ID: <537215.rc4485712096@nixpkgs.nixlore.dev>
In-Reply-To: <537215.rc4485138605@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev> <537215.rc4485138605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#discussion_r4485712096
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
> @@ -0,0 +1,270 @@
> [...]
> +
> +    extraInstallCommands = ''
> +      mkdir -p "$out/share"
> +      cp -r ${unwrapped}/share/* "$out/share/"
> +      chmod -R u+w "$out/share"
> +      substituteInPlace "$out/share/applications/"*.desktop \
> +        --replace-fail "${unwrapped}/bin/claude-desktop" "$out/bin/claude-desktop"
> +      ln -sf com.anthropic.Claude.desktop "$out/share/applications/claude-desktop.desktop"

Agreed, the deb's `com.anthropic.Claude.desktop` already covers everything, so the symlink only duplicates it. Built without it: one entry.

@minegameYTB I can't push to your branch, here's the suggestion:

```suggestion
```
