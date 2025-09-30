From: "Iljo" <160267545+iljod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vagrant: fix broken gemdir that caused build failure
Date: Tue, 30 Sep 2025 08:17:54 +0000
Message-ID: <447420.patch.00ae18e6ad13@nixpkgs.nixlore.dev>
In-Reply-To: <447420@nixpkgs.nixlore.dev>
References: <447420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447420/commits/00ae18e6ad137f0fac8a409e82f29486a859d306
X-GitHub-Login: iljod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vagrant/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vagrant/package.nix b/pkgs/by-name/va/vagrant/package.nix
index 6c3c4344ebce..b7c3fb89c1ef 100644
--- a/pkgs/by-name/va/vagrant/package.nix
+++ b/pkgs/by-name/va/vagrant/package.nix
@@ -21,7 +21,7 @@ let
     owner = "hashicorp";
     repo = "vagrant";
     rev = "v${version}";
-    hash = "sha256-xlL0YLY5yG9Q2L93Ag1pO/F8LOp+JdcgrvWyw+bZP/I=";
+    hash = "sha256-8csEIkXI5LPf5aZUuKYKALgwtG/skXFvMBimbCerEPY=";
   };
 
   ruby = ruby_3_4;
@@ -32,6 +32,7 @@ let
     inherit version;
 
     inherit ruby;
+    gemdir = src;
     gemfile = writeText "Gemfile" "";
     lockfile = writeText "Gemfile.lock" "";
     gemset = lib.recursiveUpdate (import ./gemset.nix) (
