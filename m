From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxotron: Mark borked and known-vulnerable
Date: Tue, 08 Dec 2026 14:16:02 +0000
Message-ID: <599341.patch.3ccbb86f0125@nixpkgs.nixlore.dev>
In-Reply-To: <599341@nixpkgs.nixlore.dev>
References: <599341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599341/commits/3ccbb86f0125c18385511b7b3d7cf6924822f16a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxotron/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
index 249ebbc03893..5bbfc5760794 100644
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ b/pkgs/by-name/fo/foxotron/package.nix
@@ -109,6 +109,35 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ OPNA2608 ];
     platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isLinux; # GCC bump borked smth in vendored assimp
+    knownVulnerabilities = [
+      # vendored assimp 6.0.4
+      "CVE-2026-10197"
+      "CVE-2026-10198"
+      "CVE-2026-10199"
+      "CVE-2026-10200"
+      "CVE-2026-10201"
+      "CVE-2026-10229"
+      "CVE-2026-10230"
+      "CVE-2026-10231"
+      "CVE-2026-10232"
+      "CVE-2026-10233"
+      "CVE-2026-108573"
+      "CVE-2026-111128"
+      "CVE-2026-129477"
+      "CVE-2026-129478"
+      "CVE-2026-129479"
+      "CVE-2026-129480"
+      "CVE-2026-134779"
+      "CVE-2026-134781"
+      "CVE-2026-134782"
+      "CVE-2026-136172"
+      "CVE-2026-136197"
+      "CVE-2026-136198"
+      "CVE-2026-136909"
+      "CVE-2026-137092"
+      "CVE-2026-138382"
+    ];
     mainProgram = "Foxotron";
   };
 })
