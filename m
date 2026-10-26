From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/41] spamassassin: enable strictDeps
Date: Mon, 26 Oct 2026 11:58:48 +0000
Message-ID: <579193.patch.34ef61af09c0@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/34ef61af09c069c9e6bd206946ab21adca30451a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spamassassin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spamassassin/package.nix b/pkgs/by-name/sp/spamassassin/package.nix
index 38246bbf77e4..e6391911552a 100644
--- a/pkgs/by-name/sp/spamassassin/package.nix
+++ b/pkgs/by-name/sp/spamassassin/package.nix
@@ -67,6 +67,8 @@ perlPackages.buildPerlPackage rec {
       openssl
     ];
 
+  strictDeps = true;
+
   makeFlags = [
     "PERL_BIN=${perlPackages.perl}/bin/perl"
     "ENABLE_SSL=yes"
