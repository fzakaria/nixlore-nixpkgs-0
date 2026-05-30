From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 17:06:02 +0000
Message-ID: <461881.rc3329047329@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329024804@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329024804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329047329
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    It's set to true by default to avoid any piracy-related discussion.
> +*/
> +
> +assert lib.assertMsg (
> +  gamemodeSupport -> stdenv.hostPlatform.isLinux
> +) "gamemodeSupport is only available on Linux.";
> +
> +stdenv.mkDerivation (finalAttrs: {

>  hash must track MACOSX_SPARKLE_SHA256 in upstream CMakeLists.

Can we enforce that in the `unpackPhase`, `checkPhase`, `installCheckPhase`, or something?
