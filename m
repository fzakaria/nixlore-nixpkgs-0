From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: mark insecure
Date: Tue, 09 Dec 2025 13:09:20 +0000
Message-ID: <469284.patch.5e3131824bae@nixpkgs.nixlore.dev>
In-Reply-To: <469284@nixpkgs.nixlore.dev>
References: <469284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469284/commits/5e3131824baed9e780b472528ceb6e8e463484c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc78fd575abac5e9f6461bf5d82cf19ff2ae8187)
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index 4bcef84d11e2..5268e3ce2a5e 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -168,5 +168,9 @@ buildNpmPackage (finalAttrs: {
     ];
     platforms = lib.platforms.linux;
     mainProgram = "pangolin";
+    insecure = true;
+    knownVulnerabilities = [
+      "CVE-2025-55182"
+    ];
   };
 })
