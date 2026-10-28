From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.CryptRandomTESHA2: fix reproducibility
Date: Wed, 28 Oct 2026 00:21:18 +0000
Message-ID: <579859.patch.7dac3eedf4bd@nixpkgs.nixlore.dev>
In-Reply-To: <579859@nixpkgs.nixlore.dev>
References: <579859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579859/commits/7dac3eedf4bd8f85c788e2491b00e11b108c3346
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 623cc605ea60..0df6a531cfa9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7493,6 +7493,11 @@ with self;
       url = "mirror://cpan/authors/id/D/DA/DANAJ/Crypt-Random-TESHA2-0.01.tar.gz";
       hash = "sha256-oJErQsUr4XPaUo1VJ+QNlnMkvASseNn8LdyR/xb+ljM=";
     };
+    postInstall = ''
+      # The value should be '1.00' in the distribution as per the comment in Config.pm
+      # This also fixes reproducibility
+      sed -i 's/my $_entropy_per_byte =.*/my $_entropy_per_byte = 1.00;/' $(find $out -name Config.pm)
+    '';
     meta = {
       description = "Random numbers using timer/schedule entropy, aka userspace voodoo entropy";
       homepage = "https://github.com/danaj/Crypt-Random-TESHA2";
