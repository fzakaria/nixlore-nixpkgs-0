From: "mmclinton" <mmclinton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-mic: init at 0.8.0
Date: Sat, 18 Jul 2026 17:50:09 +0000
Message-ID: <540834.rc3608870282@nixpkgs.nixlore.dev>
In-Reply-To: <540834.rc3608780053@nixpkgs.nixlore.dev>
References: <540834@nixpkgs.nixlore.dev> <540834.rc3608780053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540834#discussion_r3608870282
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    install -Dm644 THIRD-PARTY.md $out/share/licenses/spectral-mic/THIRD-PARTY.md
> +
> +    wrapProgram $out/bin/spectral \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
> +      --set FONTCONFIG_FILE "${makeFontsConf { fontDirectories = [ jetbrains-mono ]; }}"
> +
> +    wrapProgram $out/bin/spectral-daemon \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \

Checked this against the built binaries. `fontconfig` and `pipewire` are linked directly, so they already resolve via RUNPATH, and `freetype` turned out to be unused entirely — the only libraries that actually need `LD_LIBRARY_PATH` are the six winit dlopens (`libxkbcommon`, `wayland`, and the four X11 libs). The daemon links nothing beyond `libpipewire` and execs no external tools, so its wrapper (including the `PATH` prefix) can go away completely. I'll trim the GUI wrapper to those six, drop the daemon wrapper, and shrink `buildInputs` to `fontconfig` + `pipewire`.
