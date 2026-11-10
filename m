From: "pgattic" <pgattic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Tue, 10 Nov 2026 00:57:26 +0000
Message-ID: <580999.rc4519839834@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#discussion_r4519839834
X-GitHub-Login: pgattic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110005726.cz8EAnFnKxngjCx9gx3gdhf267Uzsy10x3rTYq8Hm_g@z>

> diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      install -Dm755 target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/horizon-launcher $out/bin/horizon-launcher
> +
> +      mkdir -p $out/share/icons
> +      cp -r packaging/icons/hicolor $out/share/icons/
> +      install -Dm644 -t $out/share/applications packaging/linux/horizon-launcher.desktop

I'm thinking we should also copy over the `horizon.desktop` file. I know the file references a binary not included in the package, but it also sets `NoDisplay=true`, which seems to mean it is meant for helping the desktop shell identify the game client window and give it an icon, and not meant for launching an application anyway. Let me know if you disagree with that assessment.

```suggestion
      install -Dm644 -t $out/share/applications packaging/linux/horizon-launcher.desktop packaging/linux/horizon.desktop
```
