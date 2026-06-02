From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-lts: mark knownVulnerabilities
Date: Tue, 02 Jun 2026 13:34:08 +0000
Message-ID: <527134.patch.4bd12adb8ed4@nixpkgs.nixlore.dev>
In-Reply-To: <527134@nixpkgs.nixlore.dev>
References: <527134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527134/commits/4bd12adb8ed4b33f729e94e39a7ae35216991c87
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has yet to make progress on patching this release.
LTS version 7 is now available in unstable/26.05 and 25.11 (as `incus`).
---
 pkgs/by-name/in/incus/generic.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index b29bd24bd653..8c0423c0881e 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -213,5 +213,20 @@ buildGoModule (finalAttrs: {
     teams = [ lib.teams.lxc ];
     platforms = lib.platforms.linux;
     mainProgram = "incus";
+    knownVulnerabilities = lib.optionals (lib.versions.major finalAttrs.version == "6") [
+      "CVE-2026-35527 (Moderate)"
+      "CVE-2026-40195 (Moderate)"
+      "CVE-2026-40197 (Moderate)"
+      "CVE-2026-40251 (Moderate)"
+      "CVE-2026-41647 (Moderate)"
+      "CVE-2026-41684 (Moderate)"
+      "CVE-2026-41685 (Moderate)"
+      "CVE-2026-40243 (Low)"
+      "CVE-2026-41648 (Low)"
+      ''
+        incus-lts v6 is no longer supported in nixpkgs given the unpatched security vulnerabilities.
+        Please upgrade to NixOS 26.05 which includes incus-lts v7 or switch to the incus package.
+      ''
+    ];
   };
 })
