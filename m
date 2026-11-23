From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gap: fix reproducibility
Date: Mon, 23 Nov 2026 17:01:44 +0000
Message-ID: <592193.patch.21624ce651b3@nixpkgs.nixlore.dev>
In-Reply-To: <592193@nixpkgs.nixlore.dev>
References: <592193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592193/commits/21624ce651b3ee0270819ff97e27fd080929e016
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ga/gap/package.nix b/pkgs/by-name/ga/gap/package.nix
index 43d3163bb422..6d5aa5fbbcb6 100644
--- a/pkgs/by-name/ga/gap/package.nix
+++ b/pkgs/by-name/ga/gap/package.nix
@@ -145,6 +145,8 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r "$out/share/gap/pkg"
     cp -ar pkg tst "$out/share/gap"
     cp -a etc/Makefile.gappkg "$out/share/gap/etc"
+    # log files contain impurities like the build date
+    find $out -name "*.log" -delete
   '';
 
   preFixup = ''
