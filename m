From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shira: fix build
Date: Mon, 17 Aug 2026 19:38:27 +0000
Message-ID: <553696.patch.a9e39c3aa102@nixpkgs.nixlore.dev>
In-Reply-To: <553696@nixpkgs.nixlore.dev>
References: <553696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553696/commits/a9e39c3aa1022a67956e28b9695c98b32f76a526
X-GitHub-Login: chocoblocko9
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
 
