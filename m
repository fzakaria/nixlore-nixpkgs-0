From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu{17,21,25,27}: update Linux JDKs for CVE-2026-114938
Date: Wed, 18 Nov 2026 17:06:23 +0000
Message-ID: <589999.patch.9c20dbdc920a@nixpkgs.nixlore.dev>
In-Reply-To: <589999@nixpkgs.nixlore.dev>
References: <589999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589999/commits/9c20dbdc920acc0dbbfb0750c4ede9b8bbdd67e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the plain Linux JDKs to the November 2026 security releases.

https://docs.azul.com/core/cve

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
Assisted-by: OpenAI Codex ([GPT-6.2 Sol](https://models.dev/models/openai/gpt-6.2-sol/))
(cherry picked from commit 4eb9e2c0f7bab3fcb7b3f492b3690e79060a9614)
---
 pkgs/development/compilers/zulu/17.nix | 13 +++++++++----
 pkgs/development/compilers/zulu/21.nix | 13 +++++++++----
 pkgs/development/compilers/zulu/25.nix | 13 +++++++++----
 pkgs/development/compilers/zulu/27.nix | 13 +++++++++----
 4 files changed, 36 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/zulu/17.nix b/pkgs/development/compilers/zulu/17.nix
index fa68676e51b0..76382c61e9f0 100644
--- a/pkgs/development/compilers/zulu/17.nix
+++ b/pkgs/development/compilers/zulu/17.nix
@@ -6,6 +6,9 @@
 let
   zuluVersion = "17.66.19";
   jdkVersion = "17.0.19";
+  # The November security update is available for the plain Linux JDK.
+  linuxZuluVersion = if enableJavaFX then zuluVersion else "17.70.201";
+  linuxJdkVersion = if enableJavaFX then jdkVersion else "17.0.21.1";
 in
 callPackage ./common.nix (
   {
@@ -13,21 +16,23 @@ callPackage ./common.nix (
     # Note that the latest build may differ by platform
     dists = {
       x86_64-linux = {
-        inherit zuluVersion jdkVersion;
+        zuluVersion = linuxZuluVersion;
+        jdkVersion = linuxJdkVersion;
         hash =
           if enableJavaFX then
             "sha256-FCp5FoevH8ekD+AZhapvcqc8EpD08ubJ+UFCzwzDWJQ="
           else
-            "sha256-rTGaq+ZZwY+mP620RgJqfH9SYPAqYVn1EZVzXSDnqhw=";
+            "sha256-KDeu50Jn4CEG7mAGgJuw3iPM+kO/UAViFRcZS3mXVpU=";
       };
 
       aarch64-linux = {
-        inherit zuluVersion jdkVersion;
+        zuluVersion = linuxZuluVersion;
+        jdkVersion = linuxJdkVersion;
         hash =
           if enableJavaFX then
             "sha256-NzY55vSha3gxmPS9dQK2827q8eAfkcfPXoiZ6KODpfQ="
           else
-            "sha256-wX1WV6ZzwM/AmenYA+0wSYSViU1zWf0QZNRjCT7ZhQs=";
+            "sha256-v4pB+51Gnm1kXNZNm9RyajXUlv+CHoEsQgRub+d7RYc=";
       };
 
       x86_64-darwin = {
diff --git a/pkgs/development/compilers/zulu/21.nix b/pkgs/development/compilers/zulu/21.nix
index 8ac8b68956a3..1831acda5c0f 100644
--- a/pkgs/development/compilers/zulu/21.nix
+++ b/pkgs/development/compilers/zulu/21.nix
@@ -8,6 +8,9 @@ let
   # JDK FX can potentially be different version than regular JDK
   zuluVersion = if enableJavaFX then "21.50.19" else "21.50.19";
   jdkVersion = "21.0.11";
+  # The November security update is available for the plain Linux JDK.
+  linuxZuluVersion = if enableJavaFX then zuluVersion else "21.54.201";
+  linuxJdkVersion = if enableJavaFX then jdkVersion else "21.0.13.1";
 in
 callPackage ./common.nix (
   {
@@ -15,21 +18,23 @@ callPackage ./common.nix (
     # Note that the latest build may differ by platform
     dists = {
       x86_64-linux = {
-        inherit zuluVersion jdkVersion;
+        zuluVersion = linuxZuluVersion;
+        jdkVersion = linuxJdkVersion;
         hash =
           if enableJavaFX then
             "sha256-YG9T25gv8n+LQ5yHPCNnpcv5D5/YVXj6jrB8AWqzbY4="
           else
-            "sha256-vF4zg0Mct/Hc6MJi3UdFAe6b11afHFmotv5cFYmqSlg=";
+            "sha256-UQaW99p5Xgi0hDImgXOwYKSaajsFQwaQ53a1893srF4=";
       };
 
       aarch64-linux = {
-        inherit zuluVersion jdkVersion;
+        zuluVersion = linuxZuluVersion;
+        jdkVersion = linuxJdkVersion;
         hash =
           if enableJavaFX then
             "sha256-yIcj1OeL2mGJwF0SYGYnuc03OvhpIupo/BC8qINnIUs="
           else
-            "sha256-zUvl6u1Q0rgUhd/iYOL6t+LJCoVL8Rt7+07raTZ1fEo=";
+            "sha256-ekaDQS9e7ukCYax+2o16lgdteUZWy1B42PD7OL8ttVQ=";
       };
 
       x86_64-darwin = {
diff --git a/pkgs/development/compilers/zulu/25.nix b/pkgs/development/compilers/zulu/25.nix
index 02565164dc60..c901c2e7db04 100644
--- a/pkgs/development/compilers/zulu/25.nix
+++ b/pkgs/development/compilers/zulu/25.nix
@@ -8,6 +8,9 @@ let
   # For Zulu 25, FX and non-FX versions can differ
   zuluVersion = if enableJavaFX then "25.34.17" else "25.34.17";
   jdkVersion = "25.0.3";
+  # The November security update is available for the plain Linux JDK.
+  linuxZuluVersion = if enableJavaFX then zuluVersion else "25.38.201";
+  linuxJdkVersion = if enableJavaFX then jdkVersion else "25.0.5.1";
 in
 callPackage ./common.nix (
   {
@@ -15,21 +18,23 @@ callPackage ./common.nix (
     # Note that the latest build may differ by platform
     dists = {
       x86_64-linux = {
-        inherit zuluVersion jdkVersion;
+        zuluVersion = linuxZuluVersion;
+        jdkVersion = linuxJdkVersion;
         hash =
           if enableJavaFX then
             "sha256-gL7WgJFifVy3wYYqLFE13c7GZ6YMi3BVWhL+1+yTFN8="
           else
-            "sha256-OpMjX05bMTIyZHkWIZ6R3FzKC5g1ybUqQEuljENXFpc=";
+            "sha256-/Ho9k5a0QxNGZrnPfNlGtTLcF4H1NQxyWEmsUNFqcZg=";
       };
 
       aarch64-linux = {
-        inherit zuluVersion jdkVersion;
+        zuluVersion = linuxZuluVersion;
+        jdkVersion = linuxJdkVersion;
         hash =
           if enableJavaFX then
             "sha256-K/vR9QBMbtW3KBePsoyIas9l64s6hf/uMuhAm53himE="
           else
-            "sha256-JhDlxk35TO5ftZHXAYPFv4Uy2OHTlMdU6LoGdRvM6xs=";
+            "sha256-fww1aBPeMV26xE0aKi1hpcq51qyPLN/24yyZS+XALaE=";
       };
 
       x86_64-darwin = {
diff --git a/pkgs/development/compilers/zulu/27.nix b/pkgs/development/compilers/zulu/27.nix
index ba6866f93865..07872f4fb9d9 100644
--- a/pkgs/development/compilers/zulu/27.nix
+++ b/pkgs/development/compilers/zulu/27.nix
@@ -8,6 +8,9 @@ let
   # For Zulu 27, FX and non-FX versions can differ
   zuluVersion = if enableJavaFX then "27.28.103" else "27.28.101";
   jdkVersion = "27.0.0";
+  # The November security update is available for the plain Linux JDK.
+  linuxZuluVersion = if enableJavaFX then zuluVersion else "27.30.201";
+  linuxJdkVersion = if enableJavaFX then jdkVersion else "27.0.1.1";
 in
 callPackage ./common.nix (
   {
@@ -15,21 +18,23 @@ callPackage ./common.nix (
     # Note that the latest build may differ by platform
     dists = {
       x86_64-linux = {
-        inherit zuluVersion jdkVersion;
+        zuluVersion = linuxZuluVersion;
+        jdkVersion = linuxJdkVersion;
         hash =
           if enableJavaFX then
             "sha256:19wgslvpcz2jk8gwc4gb5y09cssn1s2cakjfm65ilh1wfdpdrpsj"
           else
-            "sha256:0rq26lvvpz70xkapvnjczdprxbvd5jma4a9d7k0drpxyxp21bg6c";
+            "sha256-xNe/TICiHpNRh+zcsRHksvFOH90YNkl0/n99pUsSvqA=";
       };
 
       aarch64-linux = {
-        inherit zuluVersion jdkVersion;
+        zuluVersion = linuxZuluVersion;
+        jdkVersion = linuxJdkVersion;
         hash =
           if enableJavaFX then
             "sha256:0rwrn0k0wrd4c4x8kcpg4y5w85vy0yi7plfdw0adrqwpnzskbzbm"
           else
-            "sha256:0f5sib00gy3v4h36iwhizvsdlq1b4ajw7k8z2103ii43ay3bz9cz";
+            "sha256-GIdbkq0lNSMKExdfcYkz98wFk7Sv+i2rRCgV7CRdrLs=";
       };
 
       aarch64-darwin = {
