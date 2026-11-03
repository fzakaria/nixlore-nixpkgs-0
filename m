From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] perlPackages.Furl: fix CVE-2026-65059
Date: Tue, 03 Nov 2026 01:19:19 +0000
Message-ID: <582503.patch.37dbece7eebe@nixpkgs.nixlore.dev>
In-Reply-To: <582503@nixpkgs.nixlore.dev>
References: <582503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582503/commits/37dbece7eebe28edfa48207f660b795b9085be81
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
---
 pkgs/top-level/perl-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3017beac4b5c..dff5dc3ae8b5 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14806,6 +14806,12 @@ with self;
       url = "mirror://cpan/authors/id/S/SY/SYOHEX/Furl-3.15.tar.gz";
       hash = "sha256-3HfJVVkzaza7gjjfwQ1A3YEfxjwwbzM7g/AXmwOIrjE=";
     };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/tokuhirom/Furl/commit/aefd962428988265f687cea45511ad4942134cd9.patch";
+        hash = "sha256-wOO3b+V800wI+CzNZzaKSz3y8hweRx/u4Pra2wBdf7Q=";
+      })
+    ];
     propagatedBuildInputs = [
       ClassAccessorLite
       HTTPParserXS
