From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] couchdb3: switch to beamMinimalPackages.erlang
Date: Sun, 17 Aug 2025 15:12:48 +0000
Message-ID: <434496.patch.f31b4450df40@nixpkgs.nixlore.dev>
In-Reply-To: <434496@nixpkgs.nixlore.dev>
References: <434496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434496/commits/f31b4450df40031919ce48178ed7a12e1cadf68d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This heavily reduces the closure size, because the regular BEAM package
includes many graphical libraries that are not needed for couchdb. This
reduces the closure size by over 1Gib in total, to about 350Mib instead
of 1.4Gib, which is a great improvement in non-graphical server
environments where couchdb is likely to be running.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 413c9d330f41..4d210e107fc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9990,7 +9990,9 @@ with pkgs;
 
   clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
 
-  couchdb3 = callPackage ../servers/http/couchdb/3.nix { };
+  couchdb3 = callPackage ../servers/http/couchdb/3.nix {
+    erlang = beamMinimalPackages.erlang;
+  };
 
   dcnnt = python3Packages.callPackage ../servers/dcnnt { };
 
