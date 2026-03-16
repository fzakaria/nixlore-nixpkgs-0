From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 16 Mar 2026 15:42:47 +0000
Message-ID: <492341.rc2941223493@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.c6be07d7b5a8@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.c6be07d7b5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2941223493
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliairplay/package.nix b/pkgs/by-name/cl/cliairplay/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pkg-config,
> +  stdenv,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "cliairplay";
> +  version = "0-unstable-2025-12-30";

Similar to [`librespot-ma`] there is versioning, just no git tags.

See https://github.com/music-assistant/cliairplay/blob/4660d886585d6bf8f32e889feec2a0e8975c51dc/configure.ac#L5 and:
```shellSession
$ git remote get-url origin 
https://github.com/music-assistant/server

$ git describe --tags
2.8.0.dev2026031314-13-g7d122bc0

$ podman run -it --rm -v $(pwd):/mnt --entrypoint /mnt/music_assistant/providers/airplay/bin/cliap2-linux-x86_64 ghcr.io/music-assistant/server --version
cliap2 1.1

$ git checkout 2.7.11
HEAD is now at c160605e Pin VBAN dependency (#3339)

$ git describe --tags
2.7.11

$ podman run -it --rm -v $(pwd):/mnt --entrypoint /mnt/music_assistant/providers/airplay/bin/cliap2-linux-x86_64 ghcr.io/music-assistant/server --version
cliap2 0.2
```
There just isn't that much granularity and it feels arbitrary. E.g. https://github.com/music-assistant/cliairplay/commit/8ef0572147007173d202c50f960aaa65dc8ad39f bumped from `0.2` to `1.1`. At least in `librespot-ma` it's more or less dictated by the actual upstream.

Up to you, but I would prefer if you made this `0.2-unstable-2025-12-30` for <https://github.com/music-assistant/cliairplay/tree/4660d886585d6bf8f32e889feec2a0e8975c51dc>.

[`librespot-ma`]: https://github.com/NixOS/nixpkgs/blob/a83174ab77153b9a4e31e8547334a95c28374197/pkgs/by-name/li/librespot-ma/package.nix#L11
