From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spamassassin: enable strictDeps
Date: Thu, 22 Oct 2026 22:19:29 +0000
Message-ID: <577552.patch.13f86a6c0caf@nixpkgs.nixlore.dev>
In-Reply-To: <577552@nixpkgs.nixlore.dev>
References: <577552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577552/commits/13f86a6c0caf128deb5279afdacd986f05a5e753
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
