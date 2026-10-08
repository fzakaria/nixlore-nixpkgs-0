From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Thu, 08 Oct 2026 14:55:34 +0000
Message-ID: <558714.rc4220534523@nixpkgs.nixlore.dev>
In-Reply-To: <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4220534523
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,553 @@
> [...]
> +        ((i += 4))
> +      else
> +        filteredQtWrapperArgs+=("''${qtWrapperArgs[i]}")
> +        ((i += 1))
> +      fi
> +    done
> +    qtWrapperArgs=(
> +      "''${filteredQtWrapperArgs[@]}"

suggestion (non-blocking): With the change above, `wrapQtAppsHook` only adds `qtbase`'s paths, so the existing `qtPluginPath` and `qtQmlPath` can just be appended. That's how the [Qt section of the manual](https://nixos.org/manual/nixpkgs/unstable/#qt-runtime-dependencies) describes adding runtime paths, and how [idescriptor](https://github.com/NixOS/nixpkgs/blob/dc34ca0413e91163e0007a09d77b4f2caf7465bd/pkgs/by-name/id/idescriptor/package.nix#L116-L121) adds its own:

```suggestion
    qtWrapperArgs+=(
```
