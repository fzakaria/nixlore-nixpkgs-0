From: "VERA LVX" <veralvx@veralvx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wyoming-piper: use python3Packages.piper-tts
Date: Thu, 01 Oct 2026 10:55:38 +0000
Message-ID: <568982.patch.9e5f57d01cf9@nixpkgs.nixlore.dev>
In-Reply-To: <568982@nixpkgs.nixlore.dev>
References: <568982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568982/commits/9e5f57d01cf9142955e321f8daeaef0259a0d1e3
X-GitHub-Login: veralvx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wyoming-piper imports piper as a library and upstream requires no
extras. Taking the top-level application instead pulled in every
extra it enables by default, including torch and lightning.

Dropping the argument lets the existing references inside
`with python3Packages;` resolve to the library.

Assisted-by: Claude (claude.ai), model Claude Opus 5.5
---
 pkgs/by-name/wy/wyoming-piper/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index 3a5e668cde4c..8437e7dcc912 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   python3Packages,
-  piper-tts,
   fetchFromGitHub,
 }:
 
