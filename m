From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cassandra: expose the JRE in passthru
Date: Tue, 27 Oct 2026 19:28:49 +0000
Message-ID: <579761.patch.d20103549cc5@nixpkgs.nixlore.dev>
In-Reply-To: <579761@nixpkgs.nixlore.dev>
References: <579761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579761/commits/d20103549cc5775dd5cd371e53a595afee5df252
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally the JRE is hidden away nicely, but if you need to do something
non-trivial, it is useful to be able to get the right one reliably.

Motivating use case:
The NixOS test runs jcmd against the server, and the JRE that runs it
differs per platform.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/servers/nosql/cassandra/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index fa8cf79f4950..3ed2c87a7995 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -117,6 +117,8 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
+    inherit jre;
+
     tests =
       let
         test = nixosTests.cassandra;
