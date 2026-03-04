From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 16:02:02 +0000
Message-ID: <496253.rc2884644052@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.cef3d0e22f8d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.cef3d0e22f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2884644052
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
> @@ -5,44 +5,59 @@
> [...]
> +    postInstall = ''
> +      installShellCompletion contrib/completion/hx.{bash,fish,zsh}
> +      mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
> +      cp contrib/Helix.desktop $out/share/applications
> +      cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
> +
> +      mv $out/bin/hx $out/bin/hx-unwrapped
> +      makeWrapper $out/bin/hx-unwrapped $out/bin/hx --set HELIX_RUNTIME ${helix.runtime}

```suggestion
      makeWrapper $out/bin/hx --set HELIX_RUNTIME ${helix.runtime}
```
You can also wrap inplace, IIRC `bin/hx` will be renamed to something like `bin/.hx-unwrapped`
