From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deckcraft: init at 0.6.1
Date: Sat, 10 Oct 2026 16:49:17 +0000
Message-ID: <572122.rc4238402378@nixpkgs.nixlore.dev>
In-Reply-To: <572122.patch.282dbb65177f@nixpkgs.nixlore.dev>
References: <572122@nixpkgs.nixlore.dev> <572122.patch.282dbb65177f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572122#discussion_r4238402378
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deckcraft/package.nix b/pkgs/by-name/de/deckcraft/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    libxkbcommon
> +    libx11
> +    libxcb
> +    libxcursor
> +    libxi
> +    libxrandr
> +    wayland
> +    vulkan-loader

```suggestion
  wayland,
  dbus,
  
  nix-update-script,
}:

let
  # Loaded with dlopen by winit and wgpu.
  runtimeDeps = [
    libxkbcommon
    libx11
    libxcb
    libxcursor
    libxi
    libxrandr
    wayland
    vulkan-loader
    dbus
```
