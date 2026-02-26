From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg: skip failing test
Date: Thu, 26 Feb 2026 23:14:26 +0000
Message-ID: <494510.patch.8de77ffdf9a1@nixpkgs.nixlore.dev>
In-Reply-To: <494510@nixpkgs.nixlore.dev>
References: <494510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494510/commits/8de77ffdf9a1351651febc1becd46e8e7b55767c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psycopg/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 021393718212..708b453074ea 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -198,6 +198,9 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
+    # error connecting in 'pool-35': connection failed: connection to server at "127.0.0.1",
+    # port 53809 failed: server closed the connection unexpectedly
+    "test_stats_connect"
     # don't depend on mypy for tests
     "test_version"
     "test_package_version"
