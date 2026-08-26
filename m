From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] delly: update `passthru.tests.simple`
Date: Wed, 26 Aug 2026 20:22:07 +0000
Message-ID: <556825.patch.e2fed1195e63@nixpkgs.nixlore.dev>
In-Reply-To: <556825@nixpkgs.nixlore.dev>
References: <556825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556825/commits/e2fed1195e63b8515ba8c0121ae912e664db4ef8
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* since `v2.3.0`, the `call` subcommand was renamed to `sr` (https://github.com/dellytools/delly/releases/tag/v2.3.0)

Related to: #556820
---
 pkgs/by-name/de/delly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/delly/package.nix b/pkgs/by-name/de/delly/package.nix
index 38ae3f74f5f9..f0ad36fbcb27 100644
--- a/pkgs/by-name/de/delly/package.nix
+++ b/pkgs/by-name/de/delly/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     simple = runCommand "${finalAttrs.pname}-test" { } ''
       mkdir $out
-      ${lib.getExe delly} call -g ${delly.src}/example/ref.fa ${delly.src}/example/sr.bam > $out/sr.vcf
+      ${lib.getExe delly} sr -g ${delly.src}/example/ref.fa ${delly.src}/example/sr.bam > $out/sr.vcf
       ${lib.getExe delly} lr -g ${delly.src}/example/ref.fa ${delly.src}/example/lr.bam > $out/lr.vcf
       ${lib.getExe delly} cnv -g ${delly.src}/example/ref.fa -m ${delly.src}/example/map.fa.gz ${delly.src}/example/sr.bam > cnv.vcf
     '';
