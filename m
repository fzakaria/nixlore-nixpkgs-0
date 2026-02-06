From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] various: fix pname misuse in fetcher arguments
Date: Fri, 06 Feb 2026 14:42:53 +0000
Message-ID: <487638.patch.d3c84c2d1247@nixpkgs.nixlore.dev>
In-Reply-To: <487638@nixpkgs.nixlore.dev>
References: <487638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487638/commits/d3c84c2d12475d25becaa460520d2f0ce4472fab
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alarm-clock-applet/package.nix | 2 +-
 pkgs/by-name/go/go-jet/package.nix             | 2 +-
 pkgs/by-name/ip/ipinfo/package.nix             | 2 +-
 pkgs/by-name/li/libstrangle/package.nix        | 4 ++--
 pkgs/by-name/me/mergerfs-tools/package.nix     | 4 ++--
 pkgs/by-name/me/mergerfs/package.nix           | 2 +-
 pkgs/by-name/ne/networkd-notify/package.nix    | 4 ++--
 pkgs/by-name/nz/nzbhydra2/package.nix          | 2 +-
 pkgs/by-name/sc/scalingo/package.nix           | 2 +-
 pkgs/by-name/un/unetbootin/package.nix         | 4 ++--
 10 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/al/alarm-clock-applet/package.nix b/pkgs/by-name/al/alarm-clock-applet/package.nix
index a0582077b736..8744ad108aea 100644
--- a/pkgs/by-name/al/alarm-clock-applet/package.nix
+++ b/pkgs/by-name/al/alarm-clock-applet/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "0.4.1";
 
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "alarm-clock-applet";
     repo = "alarm-clock";
     tag = version;
     hash = "sha256-10hkWWEsAUJnGeu35bR5d0RFKd9CKDZI7WGMzmEM3rI=";
diff --git a/pkgs/by-name/go/go-jet/package.nix b/pkgs/by-name/go/go-jet/package.nix
index 599295fb4eea..87f7d7ba2a90 100644
--- a/pkgs/by-name/go/go-jet/package.nix
+++ b/pkgs/by-name/go/go-jet/package.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
   version = "2.14.1";
 
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "go-jet";
     repo = "jet";
     rev = "v${version}";
     sha256 = "sha256-BwhatFakmd2ksLQv7OLwvkuDHqnZI4HRnldfyJhR+i8=";
diff --git a/pkgs/by-name/ip/ipinfo/package.nix b/pkgs/by-name/ip/ipinfo/package.nix
index e54ac0d2b3bf..037732247e4b 100644
--- a/pkgs/by-name/ip/ipinfo/package.nix
+++ b/pkgs/by-name/ip/ipinfo/package.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
   version = "3.3.1";
 
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "ipinfo";
     repo = "cli";
     tag = "${pname}-${version}";
     hash = "sha256-sdQdCP2NotrdeqYrSd9c6sExFeuX54I4fxJfEyULPuk=";
diff --git a/pkgs/by-name/li/libstrangle/package.nix b/pkgs/by-name/li/libstrangle/package.nix
index a4bf68ab9bb9..30f4ddeac2d1 100644
--- a/pkgs/by-name/li/libstrangle/package.nix
+++ b/pkgs/by-name/li/libstrangle/package.nix
@@ -7,7 +7,7 @@
   libx11,
 }:
 
-stdenv_32bit.mkDerivation rec {
+stdenv_32bit.mkDerivation {
   pname = "libstrangle";
   version = "unstable-202202022";
 
@@ -18,7 +18,7 @@ stdenv_32bit.mkDerivation rec {
 
   src = fetchFromGitLab {
     owner = "torkel104";
-    repo = pname;
+    repo = "libstrangle";
     rev = "0273e318e3b0cc759155db8729ad74266b74cb9b";
     hash = "sha256-h10QA7m7hIQHq1g/vCYuZsFR2NVbtWBB46V6OWP5wgM=";
   };
diff --git a/pkgs/by-name/me/mergerfs-tools/package.nix b/pkgs/by-name/me/mergerfs-tools/package.nix
index 0edb96509d45..a466c79f6264 100644
--- a/pkgs/by-name/me/mergerfs-tools/package.nix
+++ b/pkgs/by-name/me/mergerfs-tools/package.nix
@@ -8,13 +8,13 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mergerfs-tools";
   version = "20230912";
 
   src = fetchFromGitHub {
     owner = "trapexit";
-    repo = pname;
+    repo = "mergerfs-tools";
     rev = "80d6c9511da554009415d67e7c0ead1256c1fc41";
     hash = "sha256-9sn2ziIjes2squSGbjjXVch2zDFjQruWB4282p4jWcY=";
   };
diff --git a/pkgs/by-name/me/mergerfs/package.nix b/pkgs/by-name/me/mergerfs/package.nix
index fa15973aec95..4e425866d0ca 100644
--- a/pkgs/by-name/me/mergerfs/package.nix
+++ b/pkgs/by-name/me/mergerfs/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "trapexit";
-    repo = pname;
+    repo = "mergerfs";
     rev = version;
     sha256 = "sha256-pXge+/5Ti4+e0aSbWLg6roIcg+3foAvSHP/Obd0EiE4=";
   };
diff --git a/pkgs/by-name/ne/networkd-notify/package.nix b/pkgs/by-name/ne/networkd-notify/package.nix
index 435e251bbc1c..def199aa7686 100644
--- a/pkgs/by-name/ne/networkd-notify/package.nix
+++ b/pkgs/by-name/ne/networkd-notify/package.nix
@@ -7,7 +7,7 @@
   wrapGAppsNoGuiHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "networkd-notify";
   version = "unstable-2022-11-29";
   # There is no setup.py, just a single Python script.
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
 
   src = fetchFromGitLab {
     owner = "wavexx";
-    repo = pname;
+    repo = "networkd-notify";
     rev = "c2f3e71076a0f51c097064b1eb2505a361c7cc0e";
     hash = "sha256-fanP1EWERT2Jy4OnMo8OMdR9flginYUgMw+XgmDve3o=";
   };
diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index 5b63f7ba78bf..34d2f36381de 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -39,7 +39,7 @@ maven.buildMavenPackage rec {
 
   src = fetchFromGitHub {
     owner = "theotherp";
-    repo = pname;
+    repo = "nzbhydra2";
     tag = "v${version}";
     hash = "sha256-7CYMh/viZ/9bVZ4gNNZRnKHh4uDH4E5Td2oVC4Rok0M=";
   };
diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
index 98c682fa8588..45bd6be5a01a 100644
--- a/pkgs/by-name/sc/scalingo/package.nix
+++ b/pkgs/by-name/sc/scalingo/package.nix
@@ -10,7 +10,7 @@ buildGoModule rec {
   version = "1.43.0";
 
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "scalingo";
     repo = "cli";
     rev = version;
     hash = "sha256-A1kz4Zh6SiXcsmFqHuldRTa1qI8+bJBALjweWYBvnTo=";
diff --git a/pkgs/by-name/un/unetbootin/package.nix b/pkgs/by-name/un/unetbootin/package.nix
index f0179e7ec99c..cd5f49bcfe9d 100644
--- a/pkgs/by-name/un/unetbootin/package.nix
+++ b/pkgs/by-name/un/unetbootin/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   version = "702";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "unetbootin";
+    repo = "unetbootin";
     rev = version;
     sha256 = "sha256-psX15XicPXAsd36BhuvK0G3GQS8hV/hazzO0HByCqV4=";
   };
