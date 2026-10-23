From: "Andrey" <alien1543@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openthread-border-router: enable RCP restoration
Date: Fri, 23 Oct 2026 08:10:02 +0000
Message-ID: <577705.patch.513301fe43ca@nixpkgs.nixlore.dev>
In-Reply-To: <577705@nixpkgs.nixlore.dev>
References: <577705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577705/commits/513301fe43ca73291727da3825e0530aae6e717d
X-GitHub-Login: apetrov-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/openthread-border-router/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index 4ed0ebb64346..83cf9e1d930d 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -91,6 +91,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.cmakeBool "OT_CHANNEL_MANAGER" true)
     (lib.cmakeBool "OT_CHANNEL_MONITOR" true)
+    # Recover from an RCP failure (e.g. a radio tx timeout) in-process, with a Spinel reset and a
+    # state restore, instead of exiting. OpenThread's default of 0 turns each one into a restart
+    # of otbr-agent. Matches OpenThread's own POSIX build (script/cmake-build) and the Home
+    # Assistant OTBR add-on.
+    (lib.cmakeFeature "OT_RCP_RESTORATION_MAX_COUNT" "2")
 
     # Required by protobuf
     (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
