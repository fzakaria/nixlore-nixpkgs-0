From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 16:46:27 +0000
Message-ID: <461881.rc3329024804@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329024804
X-GitHub-Login: khaneliman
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

On macOS, PolyMC's CMake does an unconditional `file(DOWNLOAD …)` of Sparkle at configure time (`launcher/CMakeLists.txt:1016`), which the sandbox blocks. Vendor it and feed it via `file://`.

⚠️ url+hash duplicate upstream's pinned `MACOSX_SPARKLE_*`; keep in sync on PolyMC bumps.

```suggestion
assert lib.assertMsg (
  gamemodeSupport -> stdenv.hostPlatform.isLinux
) "gamemodeSupport is only available on Linux.";

let
  # Vendored so the sandboxed build doesn't fetch it; hash must track
  # MACOSX_SPARKLE_SHA256 in upstream CMakeLists.
  sparkle = fetchurl {
    url = "https://github.com/sparkle-project/Sparkle/releases/download/2.1.0/Sparkle-2.1.0.tar.xz";
    hash = "sha256-v2rByqn40yHVeEhZyI2odPKEEvN/sye8IbexTF1h75Q=";
  };
in
stdenv.mkDerivation (finalAttrs: {
```
