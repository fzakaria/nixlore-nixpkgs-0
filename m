From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: show live Ninja build log
Date: Fri, 04 Dec 2026 15:17:07 +0000
Message-ID: <597538.patch.f47cdb4e013f@nixpkgs.nixlore.dev>
In-Reply-To: <597538@nixpkgs.nixlore.dev>
References: <597538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597538/commits/f47cdb4e013fc483bab9abc8bcd01cc84fb5b58d
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-6.2-sol
---
 pkgs/development/python-modules/torch/source/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index cf054210a34b..b8d97addc893 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -598,6 +598,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   preBuild = ''
     export MAX_JOBS=$NIX_BUILD_CORES
+    export TERM=dumb
   '';
 
   preFixup = ''
