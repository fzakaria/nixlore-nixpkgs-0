From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordcraft: init at 0.5.0
Date: Sat, 10 Oct 2026 16:04:42 +0000
Message-ID: <572119.rc4238261133@nixpkgs.nixlore.dev>
In-Reply-To: <572119.patch.e9d486a21620@nixpkgs.nixlore.dev>
References: <572119@nixpkgs.nixlore.dev> <572119.patch.e9d486a21620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572119#discussion_r4238261133
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
> @@ -0,0 +1,130 @@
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
