From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:11:00 +0000
Message-ID: <444470.rc2369219124@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369219124
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "USE_GSSAPI" withGssapi)
>      "-DBUILD_SHARED_LIBS=${if staticBuild then "OFF" else "ON"}"
>    ]
> -  ++ lib.optionals stdenv.hostPlatform.isWindows [
> +  ++ lib.optionals (stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isUnix) [
>      "-DDLLTOOL=${stdenv.cc.bintools.targetPrefix}dlltool"

I think that line should probably be passed unconditionally? Even on non-Windows, it should be harmless, right?
