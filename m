From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidiaPackages.production: 580.105.08 -> 580.119.02
Date: Fri, 12 Dec 2025 20:48:55 +0000
Message-ID: <470243.patch.35ce6685f085@nixpkgs.nixlore.dev>
In-Reply-To: <470243@nixpkgs.nixlore.dev>
References: <470243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470243/commits/35ce6685f085c3ff34437662f4314d0c4e564c98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c58fa01ea6b04da0e71a85d821ee5f3cca18380)
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 32 ++++---------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index ba2a6be25cc7..5ead9e00683c 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -72,32 +72,12 @@ rec {
   stable = if stdenv.hostPlatform.system == "i686-linux" then legacy_390 else production;
 
   production = generic {
-    version = if stdenv.hostPlatform.system == "aarch64-linux" then "580.95.05" else "580.105.08";
-    sha256_64bit =
-      if stdenv.hostPlatform.system == "aarch64-linux" then
-        "sha256-hJ7w746EK5gGss3p8RwTA9VPGpp2lGfk5dlhsv4Rgqc="
-      else
-        "sha256-2cboGIZy8+t03QTPpp3VhHn6HQFiyMKMjRdiV2MpNHU=";
-    sha256_aarch64 =
-      if stdenv.hostPlatform.system == "aarch64-linux" then
-        "sha256-zLRCbpiik2fGDa+d80wqV3ZV1U1b4lRjzNQJsLLlICk="
-      else
-        null;
-    openSha256 =
-      if stdenv.hostPlatform.system == "aarch64-linux" then
-        "sha256-RFwDGQOi9jVngVONCOB5m/IYKZIeGEle7h0+0yGnBEI="
-      else
-        "sha256-FGmMt3ShQrw4q6wsk8DSvm96ie5yELoDFYinSlGZcwQ=";
-    settingsSha256 =
-      if stdenv.hostPlatform.system == "aarch64-linux" then
-        "sha256-F2wmUEaRrpR1Vz0TQSwVK4Fv13f3J9NJLtBe4UP2f14="
-      else
-        "sha256-YvzWO1U3am4Nt5cQ+b5IJ23yeWx5ud1HCu1U0KoojLY=";
-    persistencedSha256 =
-      if stdenv.hostPlatform.system == "aarch64-linux" then
-        "sha256-QCwxXQfG/Pa7jSTBB0xD3lsIofcerAWWAHKvWjWGQtg="
-      else
-        "sha256-qh8pKGxUjEimCgwH7q91IV7wdPyV5v5dc5/K/IcbruI=";
+    version = "580.119.02";
+    sha256_64bit = "sha256-gCD139PuiK7no4mQ0MPSr+VHUemhcLqerdfqZwE47Nc=";
+    sha256_aarch64 = "sha256-eYcYVD5XaNbp4kPue8fa/zUgrt2vHdjn6DQMYDl0uQs=";
+    openSha256 = "sha256-l3IQDoopOt0n0+Ig+Ee3AOcFCGJXhbH1Q1nh1TEAHTE=";
+    settingsSha256 = "sha256-sI/ly6gNaUw0QZFWWkMbrkSstzf0hvcdSaogTUoTecI=";
+    persistencedSha256 = "sha256-j74m3tAYON/q8WLU9Xioo3CkOSXfo1CwGmDx/ot0uUo=";
   };
 
   latest = selectHighestVersion production (generic {
