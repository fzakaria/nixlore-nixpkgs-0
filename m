From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapcast: reenable pulse support
Date: Sun, 21 Sep 2025 12:37:18 +0000
Message-ID: <444950.patch.ff6d81248611@nixpkgs.nixlore.dev>
In-Reply-To: <444950@nixpkgs.nixlore.dev>
References: <444950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444950/commits/ff6d8124861129cd67f13f8d7e63cf8b18c97eec
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since badaix/snapcast@70858352a2e2bf23022524900fdca22212bbf2b5
snapclient is only built with pulse support when explicitly requested,
so let's do that.
---
 pkgs/applications/audio/snapcast/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
index 67733286cc53..b33c3ef9529a 100644
--- a/pkgs/applications/audio/snapcast/default.nix
+++ b/pkgs/applications/audio/snapcast/default.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
 
   TARGET = lib.optionalString stdenv.hostPlatform.isDarwin "MACOS";
 
+  cmakeFlags = [ (lib.cmakeBool "BUILD_WITH_PULSE" pulseaudioSupport) ];
+
   # Upstream systemd unit files are pretty awful, so we provide our own in a
   # NixOS module. It might make sense to get that upstreamed...
   postInstall = ''
