From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] shira: fix build
Date: Wed, 02 Sep 2026 23:15:03 +0000
Message-ID: <559318.patch.f94b5f8aec4b@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/f94b5f8aec4b22afed6c0f7832db1a520c486619
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shira/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
index 418b9d1f3c85..080bc689f4da 100644
--- a/pkgs/by-name/sh/shira/package.nix
+++ b/pkgs/by-name/sh/shira/package.nix
@@ -32,8 +32,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   # Needed because of:
+  # ytmusicapi==1.12.1 not satisfied by version 1.12.2
   # yt-dlp==2026.3.17 not satisfied by version 2026.7.4
   pythonRelaxDeps = [
+    "ytmusicapi"
     "yt-dlp"
   ];
 
