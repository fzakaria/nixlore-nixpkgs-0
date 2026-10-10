From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadcraft: init at 0.6.2
Date: Sat, 10 Oct 2026 15:28:38 +0000
Message-ID: <572118.rc4238148376@nixpkgs.nixlore.dev>
In-Reply-To: <572118.patch.87993ef88c98@nixpkgs.nixlore.dev>
References: <572118@nixpkgs.nixlore.dev> <572118.patch.87993ef88c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572118#discussion_r4238148376
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadcraft/package.nix b/pkgs/by-name/ca/cadcraft/package.nix
> @@ -0,0 +1,122 @@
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
