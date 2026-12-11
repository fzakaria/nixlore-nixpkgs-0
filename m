From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] cht-sh: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:32 +0000
Message-ID: <600691.patch.20157af33402@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/20157af334023f317b3041f15d3b15056da9e03b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cht-sh/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ch/cht-sh/package.nix b/pkgs/by-name/ch/cht-sh/package.nix
index a6d6b68164d6..e5863c669e64 100644
--- a/pkgs/by-name/ch/cht-sh/package.nix
+++ b/pkgs/by-name/ch/cht-sh/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   unstableGitUpdater,
+  bashNonInteractive,
   makeWrapper,
   curl,
   ncurses,
@@ -14,8 +15,15 @@ stdenv.mkDerivation {
   pname = "cht.sh";
   version = "0-unstable-2026-09-22";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of cht.sh
+  ];
+
   src = fetchFromGitHub {
     owner = "chubin";
     repo = "cheat.sh";
