From: "lukas-sgx" <lukas-sgx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nanoboyadvance:_1.8.2_=E2=86=92_1.8.3-unstable-?= =?utf-8?q?2026-05-17?=
Date: Sun, 05 Jul 2026 12:32:41 +0000
Message-ID: <537471.rc3524899649@nixpkgs.nixlore.dev>
In-Reply-To: <537471.patch.18b5645e42e0@nixpkgs.nixlore.dev>
References: <537471@nixpkgs.nixlore.dev> <537471.patch.18b5645e42e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537471#discussion_r3524899649
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -1,76 +1,77 @@
> [...]
> -  patches = [
> -    # <https://github.com/nba-emu/NanoBoyAdvance/pull/410>
> -    ./fix-toml11-4.0.patch
> +  # As the environment variable can be overridden, until the Wayland + EGL
> +  # issue is resolved "xcb" must be forced over "wayland". Upstream notes that
> +  # this affects other emulators + Steam too.
> +  qtWrapperArgs = lib.optional stdenv.hostPlatform.isLinux [
> +    "--set QT_QPA_PLATFORM xcb"

can you add this after to support gtk:
```nix
"--prefix" "XDG_DATA_DIRS" ":" "${gtk3}/share/gsettings-schemas/${gtk3.name}"
```
