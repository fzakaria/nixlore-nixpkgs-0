From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp: 2025.07.21 -> 2025.08.11
Date: Thu, 14 Aug 2025 17:13:15 +0000
Message-ID: <433741.patch.e5b6a23dcf4b@nixpkgs.nixlore.dev>
In-Reply-To: <433741@nixpkgs.nixlore.dev>
References: <433741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433741/commits/e5b6a23dcf4befd710851fb3c4017fe5c16e6624
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/yt-dlp/releases/tag/2025.08.11
Diff: https://github.com/yt-dlp/yt-dlp/compare/2025.07.21...2025.08.11
(cherry picked from commit d5c8a3b4c0bb3b490fdada2c3bc7894a652e6d2d)
---
 pkgs/by-name/yt/yt-dlp/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index fac030114823..41b44b21706c 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -19,16 +19,21 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2025.07.21";
+  version = "2025.08.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "yt-dlp";
     tag = version;
-    hash = "sha256-VNUkCdrzbOwD+iD9BZUQFJlWXRc0tWJAvLnVKNZNPhQ=";
+    hash = "sha256-j7x844MPPFdXYTJiiMnru3CE79A/6JdfJDdh8it9KsU=";
   };
 
+  postPatch = ''
+    substituteInPlace yt_dlp/version.py \
+      --replace-fail "UPDATE_HINT = None" 'UPDATE_HINT = "Nixpkgs/NixOS likely already contain an updated version.\n       To get it run nix-channel --update or nix flake update in your config directory."'
+  '';
+
   build-system = with python3Packages; [ hatchling ];
 
   nativeBuildInputs = [
