From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Tue, 10 Mar 2026 05:52:57 +0000
Message-ID: <490318.rc2909506213@nixpkgs.nixlore.dev>
In-Reply-To: <490318.rc2909450853@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev> <490318.rc2909450853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#discussion_r2909506213
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -67,6 +74,22 @@ qtModule {
> [...]
> +      --add-needed "libva.so.2" \
> +      --add-needed "libva-drm.so.2" \
> +      --add-needed "libva-x11.so.2" \
> +      --add-needed "libssl.so"
> +  '';
> +
>    cmakeFlags = [
>      "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"

But without that mechanism, what was previously happening to libva is back, and now also happening to libpipewire - Qt has omitted a real `NEEDED` in favor of [qpipewire_symbolloader.cpp](https://github.com/qt/qtmultimedia/blob/a20c22e4e457656d589bd9fe8a770740a1b4af7d/src/multimedia/pipewire/qpipewire_symbolloader.cpp#L18) using dlopen (via QLibrary), so it doesn't end up with a real ld.so dependency that would capture the absolute path, and nix then doesn't get the a complete closure of runtime dependencies.

Now, in some sense this is all working as Qt intended - strictly speaking, this is an optional dependency and most QtMutimedia functionality can work even if libpipewire isn't found. But they're expecting that if you install libpipewire, qtmultimedia can find it. And that kind of impure "use it if it happens to be there" almost never works on nix, where nothing is in the LD_LIBRARY_PATH just because it's in the store.
