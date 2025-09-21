From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowemu: init at 1.1.0
Date: Sun, 21 Sep 2025 19:01:13 +0000
Message-ID: <440511.rc2366350765@nixpkgs.nixlore.dev>
In-Reply-To: <440511.rc2357067282@nixpkgs.nixlore.dev>
References: <440511@nixpkgs.nixlore.dev> <440511.rc2357067282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440511#discussion_r2366350765
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    install -Dm644 docs/images/snow_icon.png $out/share/icons/hicolor/512x512/apps/${pname}.png
> +
> +    wrapProgram $out/bin/snowemu \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          wayland
> +          libxkbcommon
> +          libGL

using patchelf $out/bin/snowemu gives me a bin that doesnt work. I'm not sure how to use patchelf in a way to make this work. 
```
result/bin/snowemu
[2025-09-21T18:58:13Z INFO  snow_frontend_egui] Snow v1.1.0 (x86_64-unknown-linux-gnu release)
[2025-09-21T18:58:13Z DEBUG eframe] Using the glow renderer
Error: WinitEventLoop(Os(OsError { line: 81, file: "/build/snowemu-1.1.0-vendor/winit-0.30.8/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) }))```
