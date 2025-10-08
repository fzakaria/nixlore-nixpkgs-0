From: "Sunny" <sunnybhowmick0310@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgba: fix build with cmake4
Date: Wed, 08 Oct 2025 10:19:33 +0000
Message-ID: <449851.patch.41f7858f5520@nixpkgs.nixlore.dev>
In-Reply-To: <449851@nixpkgs.nixlore.dev>
References: <449851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449851/commits/41f7858f5520effa85dbcd53f21978f1f023cfa3
X-GitHub-Login: sunworms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgba/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
index 3c8c2823445f..100ef2405845 100644
--- a/pkgs/by-name/mg/mgba/package.nix
+++ b/pkgs/by-name/mg/mgba/package.nix
@@ -71,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
 
   cmakeFlags = [
+    # TODO: drop in the next version bump
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
     (lib.cmakeBool "USE_DISCORD_RPC" enableDiscordRpc)
   ];
 
