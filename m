From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcraft: init at 0.7.0
Date: Sat, 10 Oct 2026 16:13:14 +0000
Message-ID: <572121.rc4238291077@nixpkgs.nixlore.dev>
In-Reply-To: <572121.patch.b33ffc74d406@nixpkgs.nixlore.dev>
References: <572121@nixpkgs.nixlore.dev> <572121.patch.b33ffc74d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572121#discussion_r4238291077
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridcraft/package.nix b/pkgs/by-name/gr/gridcraft/package.nix
> @@ -0,0 +1,127 @@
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
