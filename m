From: =?utf-8?q?Stefan_N=C3=BCrnberger?= <stefan.nuernberger@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix cpe string element order
Date: Mon, 16 Mar 2026 17:20:03 +0000
Message-ID: <500461.patch.8eb01d8a1c47@nixpkgs.nixlore.dev>
In-Reply-To: <500461@nixpkgs.nixlore.dev>
References: <500461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500461/commits/8eb01d8a1c479d9b4d8805be63f9a762217bf155
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index cb5b6b7b50c7..82bbdb5a1cbf 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -500,13 +500,13 @@ let
       version,
       update,
       edition,
+      language,
       sw_edition,
       target_sw,
       target_hw,
-      language,
       other,
     }:
-    "cpe:2.3:${part}:${vendor}:${product}:${version}:${update}:${edition}:${sw_edition}:${target_sw}:${target_hw}:${language}:${other}";
+    "cpe:2.3:${part}:${vendor}:${product}:${version}:${update}:${edition}:${language}:${sw_edition}:${target_sw}:${target_hw}:${other}";
   possibleCPEPartsFuns = [
     (vendor: version: {
       success = true;
