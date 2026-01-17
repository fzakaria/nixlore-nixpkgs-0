From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxychains-ng: apply patch for CVE-2025-34451
Date: Sat, 17 Jan 2026 12:03:36 +0000
Message-ID: <481004.patch.da1887d8a747@nixpkgs.nixlore.dev>
In-Reply-To: <481004@nixpkgs.nixlore.dev>
References: <481004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481004/commits/da1887d8a74732bc08cd96d1b2a74b240d41f699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #479074

(cherry picked from commit 1168d1f48d1fc99ed5672af58c88a12641c4cd4d)
---
 pkgs/by-name/pr/proxychains-ng/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pr/proxychains-ng/package.nix b/pkgs/by-name/pr/proxychains-ng/package.nix
index 51bec90d5f7d..c1fe82b2e7f1 100644
--- a/pkgs/by-name/pr/proxychains-ng/package.nix
+++ b/pkgs/by-name/pr/proxychains-ng/package.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/rofl0r/proxychains-ng/commit/fffd2532ad34bdf7bf430b128e4c68d1164833c6.patch";
       hash = "sha256-l3qSFUDMUfVDW1Iw+R2aW/wRz4CxvpR4eOwx9KzuAAo=";
     })
+    (fetchpatch {
+      name = "CVE-2025-34451.patch";
+      url = "https://github.com/httpsgithu/proxychains-ng/commit/cc005b7132811c9149e77b5e33cff359fc95512e.patch";
+      hash = "sha256-taCNTm3qvBmLSSO0DEBu15tDZ35PDzHGtbZW7nLrRDw=";
+    })
   ];
 
   configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
