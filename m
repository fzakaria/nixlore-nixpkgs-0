From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/48] chromium: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:13 +0000
Message-ID: <573073.patch.e7033d87509c@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/e7033d87509c966d8b93a584e49d8498eb3cf4a6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 235d2ec696f9..ea0d18f6f818 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -110,7 +110,7 @@
 buildFun:
 
 let
-  python3WithPackages = python3.pythonOnBuildForHost.withPackages (
+  python3WithPackages = python3.withPackages (
     ps: with ps; [
       ply
       jinja2
