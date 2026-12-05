From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] supertuxkart-server: fix build on darwin
Date: Sat, 05 Dec 2026 11:30:17 +0000
Message-ID: <597828.rc4810730011@nixpkgs.nixlore.dev>
In-Reply-To: <597828.rc4810549002@nixpkgs.nixlore.dev>
References: <597828@nixpkgs.nixlore.dev> <597828.rc4810549002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597828#discussion_r4810730011
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
> @@ -89,7 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) libopenglrecorder
>      ++ lib.optional stdenv.hostPlatform.isLinux openal
>      ++ lib.optional stdenv.hostPlatform.isDarwin libsamplerate
> -  );
> +  )
> +  # DLOPEN_MOLTENVK is off in server-only builds on Apple, so the graphics

That's on supertuxkart: https://github.com/supertuxkart/stk-code/blob/b2a9f223326422aa2dd4eea28319b0c5115fde03/CMakeLists.txt#L35-L36 turns off DLOPEN_MOLTENVK for server-only builds, so the server falls back to the system Vulkan and MoltenVK headers: https://github.com/supertuxkart/stk-code/blob/b2a9f223326422aa2dd4eea28319b0c5115fde03/lib/graphics_engine/include/vulkan_wrapper.h#L4-L19

I could submit a patch upstream, but we only notice it because we build the server separately from the game. Upstream CI only builds server-only on Linux and the full game on macOS, so upstream never had to fix it.
