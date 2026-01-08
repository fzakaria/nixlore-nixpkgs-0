From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-desktop: disable automatic updates
Date: Thu, 08 Jan 2026 21:19:22 +0000
Message-ID: <478204.patch.e993311f51d1@nixpkgs.nixlore.dev>
In-Reply-To: <478204@nixpkgs.nixlore.dev>
References: <478204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478204/commits/e993311f51d1f08561a8d842c05ff06972b6bb38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 08a535c76be294a53a9e5c64fca9e4d3b7753b27)
---
 pkgs/by-name/si/signal-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 328be86e7943..ee471825da62 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -61,7 +61,6 @@ let
     repo = "Signal-Desktop";
     tag = "v${version}";
     hash = "sha256-r1RB6vtG2mdRJifaKNrmQvxJxXOqkpHoWivvPPpesow=";
-    forceFetchGit = true;
     postCheckout = ''
       git -C "$out" show -s --format=%ct > "$out"/GIT_COMMIT_TIME
     '';
@@ -131,6 +130,10 @@ stdenv.mkDerivation (finalAttrs: {
     # it at runtime.
     substituteInPlace app/updateDefaultSession.main.ts \
       --replace-fail "\''${process.versions.electron}" "`jq -r '.devDependencies.electron' < package.json`"
+
+    # https://github.com/signalapp/Signal-Desktop/issues/7667
+    substituteInPlace ts/util/version.std.ts \
+      --replace-fail 'isAdhoc(version)' 'true'
   '';
 
   pnpmDeps = fetchPnpmDeps {
