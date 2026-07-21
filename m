From: "66HEX" <66HEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Tue, 21 Jul 2026 16:58:50 +0000
Message-ID: <541119.rc3624091034@nixpkgs.nixlore.dev>
In-Reply-To: <541119.rc3612536716@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev> <541119.rc3612536716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#discussion_r3624091034
X-GitHub-Login: 66HEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frame-media-converter/package.nix b/pkgs/by-name/fr/frame-media-converter/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    homepage = "https://github.com/66HEX/frame";
> +    changelog = "https://github.com/66HEX/frame/blob/${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "frame";
> +    maintainers = [ lib.maintainers._66HEX ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"

Frame supports macOS upstream, but the Darwin build follows a substantially different packaging path.

Upstream uses cargo-bundle to create the .app, builds and embeds the updater helper and bundles ffmpeg and ffprobe

GPUI also requires either Metal shader compilation or the runtime_shaders feature, as used by other GPUI-based packages in nixpkgs

The current derivation implements only the Linux build and installation path, so enabling Darwin in meta.platforms would not produce a complete or correctly bundled macOS application. I would prefer to add Darwin support separately with the required conditional dependencies, runtime shaders, and .app installation phase
