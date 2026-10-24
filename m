From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.InlineJava: enable strictDeps, enable structuredAttrs
Date: Sat, 24 Oct 2026 10:25:30 +0000
Message-ID: <578267.patch.cd552fefeff9@nixpkgs.nixlore.dev>
In-Reply-To: <578267@nixpkgs.nixlore.dev>
References: <578267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578267/commits/cd552fefeff9484c48fd25bcaf26f2bcca1c0294
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8986e0b13b67..27833589441f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18394,6 +18394,7 @@ with self;
 
     buildInputs = [ FileWhich ];
     propagatedBuildInputs = [ Inline ];
+    strictDeps = true;
 
     # TODO: upgrade https://github.com/NixOS/nixpkgs/pull/89731
     makeMakerFlags = [ "J2SDK=${pkgs.jdk8}" ];
@@ -18401,6 +18402,8 @@ with self;
     # FIXME: Apparently tests want to access the network.
     doCheck = false;
 
+    __structuredAttrs = true;
+
     meta = {
       description = "Write Perl classes in Java";
       longDescription = ''
