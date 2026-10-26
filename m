From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/41] perl5Packages.GnuPGInterface: enable strictDeps, enable structuredAttrs
Date: Mon, 26 Oct 2026 11:58:58 +0000
Message-ID: <579193.patch.54581a8ce17c@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/54581a8ce17c102f09f4460adf952fb2d0db8b9d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 153269d744da..414d61a686f7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15337,7 +15337,7 @@ with self;
       url = "mirror://cpan/authors/id/B/BP/BPS/GnuPG-Interface-1.03.tar.gz";
       hash = "sha256-WvVmMPD6wpDXJCGD9kSaoOAoKfRhHcYrxunps4CPGHo=";
     };
-    buildInputs = [
+    nativeBuildInputs = [
       pkgs.which
       pkgs.gnupg
     ];
@@ -15345,6 +15345,8 @@ with self;
       MooXHandlesVia
       MooXlate
     ];
+    strictDeps = true;
+    __structuredAttrs = true;
     doCheck = false;
     meta = {
       description = "Supply object methods for interacting with GnuPG";
