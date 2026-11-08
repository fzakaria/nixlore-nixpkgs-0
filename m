From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] heroic-unwrapped: install helpers under the host arch
Date: Sun, 08 Nov 2026 02:46:18 +0000
Message-ID: <584805.patch.06b9891a5889@nixpkgs.nixlore.dev>
In-Reply-To: <584805@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805/commits/06b9891a5889848254292b9973faa56fcc9b3d89
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heroic looks up helpers in bin/<process.arch>/linux and only some fall
back to x64, so vulkan-helper was not found on aarch64.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index c0a872ce71ae..0b2ca4044938 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -34,8 +34,9 @@ let
 
   epic-integration = callPackage ./epic-integration.nix { };
 
+  # Heroic looks up helpers by Node's arch name (x64, arm64).
   helpersDir = "$out/share/heroic/resources/app.asar.unpacked/build/bin";
-  linuxHelpersDir = "${helpersDir}/x64/linux";
+  linuxHelpersDir = "${helpersDir}/${stdenv.hostPlatform.node.arch}/linux";
   linuxHelpers = lib.concatMapStringsSep " " lib.getExe [
     comet-gog_heroic
     gogdl
