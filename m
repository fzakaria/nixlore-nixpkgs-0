From: "66HEX" <66HEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Tue, 21 Jul 2026 20:44:29 +0000
Message-ID: <541119.c5038865039@nixpkgs.nixlore.dev>
In-Reply-To: <541119@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#issuecomment-5038865039
X-GitHub-Login: 66HEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The startup failure was caused by GPUI's Wayland backend loading `libwayland-client.so` dynamically

GPUI enables the `wayland-backend` crate with both the `client_system` and `dlopen` features. Consequently, Wayland is not recorded as a regular ELF `DT_NEEDED` dependency. Merely adding `wayland` to `buildInputs` was therefore insufficient: during the Nix fixup phase, its apparently unused RPATH was removed and the package was excluded from the runtime closure. At startup, `Connection::connect_to_env()` consequently returned `NoWaylandLib`, which GPUI then unwrapped and turned into the reported panic

This is the same class of issue previously encountered by other Rust/GPUI applications on NixOS:

- Zed reported the same `NoWaylandLib` failure in [zed-industries/zed#26905](https://github.com/zed-industries/zed/issues/26905). The upstream investigation in [zed-industries/zed#26912](https://github.com/zed-industries/zed/pull/26912) identified Nix stripping RPATH entries for libraries opened through `dlopen`
- The current [Zed package in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ze/zed-editor/package.nix) explicitly adds an RPATH containing `libGL`, `vulkan-loader`, and `wayland`
- Veloren encountered the equivalent `NoWaylandLib` failure in [NixOS/nixpkgs#446238](https://github.com/NixOS/nixpkgs/issues/446238), fixed by adding Wayland to its runtime paths in [NixOS/nixpkgs#446250](https://github.com/NixOS/nixpkgs/pull/446250)
- Airshipper had the same runtime-loading problem in [NixOS/nixpkgs#458636](https://github.com/NixOS/nixpkgs/issues/458636), fixed in [NixOS/nixpkgs#458641](https://github.com/NixOS/nixpkgs/pull/458641) using `LD_LIBRARY_PATH`, since Airshipper also needs to provide the libraries to downloaded child binaries
- The upstream GPUI Component project addressed the same NixOS problem in [longbridge/gpui-component#2212](https://github.com/longbridge/gpui-component/pull/2212) by making its dynamically loaded Wayland and Vulkan libraries available through `LD_LIBRARY_PATH`

For Frame I followed the narrower approach already used by the nixpkgs Zed package: commit `37c9114287b9` explicitly adds `libGL`, `vulkan-loader`, and `wayland` to the executable's RPATH. This avoids exporting `LD_LIBRARY_PATH` to Frame's FFmpeg/FFprobe child processes

I included `vulkan-loader` rather than fixing only Wayland because GPUI/WGPU also selects the rendering backend dynamically. In an analogous Zed source build, fixing Wayland alone exposed the next failure as a missing `libvulkan.so.1`
