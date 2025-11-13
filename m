From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint-rule-diacritics: unbreak
Date: Thu, 13 Nov 2025 13:21:53 +0000
Message-ID: <461245.patch.5900224d37fe@nixpkgs.nixlore.dev>
In-Reply-To: <461245@nixpkgs.nixlore.dev>
References: <461245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461245/commits/5900224d37fee47eaa79710509c3fa687279e578
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textlint-rule-diacritics/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/textlint-rule-diacritics/package.nix b/pkgs/by-name/te/textlint-rule-diacritics/package.nix
index 95c11c40c30c..3689563bcdf9 100644
--- a/pkgs/by-name/te/textlint-rule-diacritics/package.nix
+++ b/pkgs/by-name/te/textlint-rule-diacritics/package.nix
@@ -21,6 +21,8 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
+  dontCheckForBrokenSymlinks = true;
+
   passthru.tests = textlint.testPackages {
     rule = textlint-rule-diacritics;
     testFile = ./test.md;
