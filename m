From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] love2d: add Darwin platform support
Date: Sun, 14 Sep 2025 02:32:38 +0000
Message-ID: <442769.rc2347083100@nixpkgs.nixlore.dev>
In-Reply-To: <442769.rc2347030776@nixpkgs.nixlore.dev>
References: <442769@nixpkgs.nixlore.dev> <442769.rc2347030776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442769#discussion_r2347083100
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -38,14 +39,14 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      SDL2
> -    xorg.libX11 # SDl2 optional depend, for SDL_syswm.h
> -    libGLU
> -    libGL
>      openal
> -    luajit
> +    (if stdenv.isDarwin then lua5_1 else luajit)

Yes. LuaJIT is the default upstream, but it’s not stable on macOS/aarch64: the JIT engine hits code-memory limits and has other long-standing issues on Apple Silicon. Using plain Lua 5.1 avoids those crashes/slowdowns while keeping full API compatibility with LÖVE (which still targets the 5.1 language). This matches upstream’s documented build option (“can be built against standard Lua instead of LuaJIT”) and also follows prior art in nixpkgs (e.g. Neovim prefers lua5_1 on Darwin).

Should I put a short comment in the code?
