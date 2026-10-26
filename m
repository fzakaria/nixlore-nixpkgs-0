From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/41] perl5Packages.InlineJava: enable strictDeps, enable structuredAttrs
Date: Mon, 26 Oct 2026 11:59:17 +0000
Message-ID: <579193.patch.3562434d0ed8@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/3562434d0ed86c6595c2d130f5303fd741b3535a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8b1de18861fe..623cc605ea60 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18450,6 +18450,7 @@ with self;
 
     buildInputs = [ FileWhich ];
     propagatedBuildInputs = [ Inline ];
+    strictDeps = true;
 
     # TODO: upgrade https://github.com/NixOS/nixpkgs/pull/89731
     makeMakerFlags = [ "J2SDK=${pkgs.jdk8}" ];
@@ -18457,6 +18458,8 @@ with self;
     # FIXME: Apparently tests want to access the network.
     doCheck = false;
 
+    __structuredAttrs = true;
+
     meta = {
       description = "Write Perl classes in Java";
       longDescription = ''
