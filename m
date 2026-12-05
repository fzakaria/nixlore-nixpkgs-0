From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails3: fix evaluation on darwin
Date: Sat, 05 Dec 2026 11:33:25 +0000
Message-ID: <597898.patch.d2fa3088436e@nixpkgs.nixlore.dev>
In-Reply-To: <597898@nixpkgs.nixlore.dev>
References: <597898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597898/commits/d2fa3088436e1242039a445e81388fe4b59e44a2
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

webkitgtk_6_0 is broken on darwin, so wails3 and everything that uses
it as a build input (netbird-ui) failed to evaluate there. On darwin,
wails uses WebKit from the Apple SDK, so make webkitgtk_6_0 and
wrapGAppsHook4 Linux-only.

Linux derivations are unchanged.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/wa/wails3/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wails3/package.nix b/pkgs/by-name/wa/wails3/package.nix
index 65725a0b69b9..64e98f508acc 100644
--- a/pkgs/by-name/wa/wails3/package.nix
+++ b/pkgs/by-name/wa/wails3/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   pkg-config,
@@ -31,15 +32,18 @@ buildGoModule (finalAttrs: {
   '';
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ webkitgtk_6_0 ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ webkitgtk_6_0 ];
 
   # Abuse propagation math a little bit, so when nativeBuildInputs = [ wails3 ],
   # we also get nativeBuildInputs = [ pkg-config wrapGAppsHook4 ], buildInputs = [ webkitgtk_6_0 ].
+  # On Darwin, wails uses WebKit from the Apple SDK, so the GTK parts are Linux-only.
   propagatedBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook4
   ];
-  depsTargetTargetPropagated = [ webkitgtk_6_0 ];
+  depsTargetTargetPropagated = lib.optionals stdenv.hostPlatform.isLinux [ webkitgtk_6_0 ];
 
   meta = {
     description = "Build desktop applications using Go & Web Technologies, v3 alpha";
