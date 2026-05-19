From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Tue, 19 May 2026 18:28:12 +0000
Message-ID: <514526.rc3268649386@nixpkgs.nixlore.dev>
In-Reply-To: <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3268649386
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      logs="$(mktemp /tmp/nix-hytale-launcher-XXXXX.log || true)"
> +
> +      if ! (
> +        tmp="$(mktemp /tmp/XXXXX.flatpak)" &&
> +          curl -o "$tmp" https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak &&
> +          flatpak install --user --noninteractive --bundle "$tmp"
> +      ) 2>&1 | tee "$logs"; then
> +        notify-send "Hytale Launcher" "[Nix] Installing Hytale Launcher for failed! Logs in $logs"

```suggestion
        notify-send "Hytale Launcher" "[Nix] Installing Hytale Launcher failed! Logs in $logs"
```

Oops... I missed this on my first read through
