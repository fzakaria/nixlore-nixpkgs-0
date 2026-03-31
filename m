From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cassandra: Use our cassandra-driver for cqlsh
Date: Tue, 31 Mar 2026 19:32:34 +0000
Message-ID: <505432.patch.b376c14b43fa@nixpkgs.nixlore.dev>
In-Reply-To: <505432@nixpkgs.nixlore.dev>
References: <505432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505432/commits/b376c14b43fa39add20d58adf7bf0d34f06f1754
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... instead of bundled `cassandra-driver-internal-only-*.zip`.
This way it's more up to date, and follows our best practices.
"internal" plainly confirms that this is better.
---
 pkgs/servers/nosql/cassandra/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index 816b97f4c2c8..fa8cf79f4950 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -111,6 +111,8 @@ stdenv.mkDerivation rec {
     rm $out/bin/cqlsh
     # Make "cqlsh.py" accessible by invoking "cqlsh"
     ln -s $out/bin/cqlsh.py $out/bin/cqlsh
+    # Use nixpkgs Python packages instead of bundled zips
+    makeWrapperArgs+=("--set" "CQLSH_NO_BUNDLED" "1")
     wrapPythonPrograms
   '';
 
