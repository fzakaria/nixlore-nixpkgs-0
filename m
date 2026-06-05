From: "phibkro" <71797726+phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bacula: fix x86_64-darwin build
Date: Fri, 05 Jun 2026 09:00:31 +0000
Message-ID: <528300.patch.f50a52093fac@nixpkgs.nixlore.dev>
In-Reply-To: <528300@nixpkgs.nixlore.dev>
References: <528300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528300/commits/f50a52093fac81624403a85614fdd9cfc03e0cdd
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postPatch widens libtool's macOS-version match from "10.*" to "*"
so the generated `configure` recognises Big Sur and later. It was
gated on (isDarwin && isAarch64), which left x86_64-darwin failing at
the link step with "ld: symbol(s) not found for architecture x86_64"
because the case clause never matches modern macOS versions there
either.

The substitution targets the host-OS match in the configure script —
arch-agnostic. Gate on isDarwin alone. Verified via Hydra failure
at https://hydra.nixos.org/build/330206792 and a local x86_64-darwin
build (macOS 15.6.1 Sequoia, Intel) that now lands clean. Linux
derivation hash unchanged (postPatch is a no-op on isLinux either
way), so no rebuild fan-out elsewhere.

Also switched --replace to --replace-fail so a future configure
script change that drops the "10.*)" pattern surfaces loudly instead
of silently no-op'ing.

Assisted-by: Claude Opus 4.7 <noreply@anthropic.com>
---
 pkgs/by-name/ba/bacula/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bacula/package.nix b/pkgs/by-name/ba/bacula/package.nix
index 3fa8bc29d497..b757a5ee6144 100644
--- a/pkgs/by-name/ba/bacula/package.nix
+++ b/pkgs/by-name/ba/bacula/package.nix
@@ -28,9 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # libtool.m4 only matches macOS 10.*
-  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace configure \
-      --replace "10.*)" "*)"
+      --replace-fail "10.*)" "*)"
   '';
 
   buildInputs = [
