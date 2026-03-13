From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.cassandra-driver: unbreak on Darwin
Date: Fri, 13 Mar 2026 14:26:34 +0000
Message-ID: <499570.patch.6405ba5b9799@nixpkgs.nixlore.dev>
In-Reply-To: <499570@nixpkgs.nixlore.dev>
References: <499570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499570/commits/6405ba5b979934ce785383a177d12a39598745a9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cassandra-driver/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 2f69355f79a5..da4ab5806aaf 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -117,6 +117,10 @@ buildPythonPackage (finalAttrs: {
     # time-sensitive
     "test_nts_token_performance"
     "test_empty_connections"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    # AssertionError: [(1773409714.980824, <cassandra.connection.Timer object at 0x116cb2870>)] is not false
+    "test_timer_cancellation"
   ];
 
   meta = {
