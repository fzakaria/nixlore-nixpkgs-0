From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: prohibit unreleased packages
Date: Thu, 19 Nov 2026 15:30:04 +0000
Message-ID: <590497.patch.8e09e89038b1@nixpkgs.nixlore.dev>
In-Reply-To: <590497@nixpkgs.nixlore.dev>
References: <590497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590497/commits/8e09e89038b1b4a92233019ca12c579e37fa065e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the increase of patched vulns per release cycle this is just a
liability considering that RC releases happen out of sync with
coordinated security releases.

nix-phps, forks or other downstream flakes are much better suited for
this.
---
 pkgs/development/interpreters/php/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index df4cbfad0c42..958c03b04659 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -76,6 +76,8 @@ let
     );
 in
 {
+  # NOTE TO all contributors: from 2026-11 we no longer accept release candidates.
+
   php83 = mkPhp {
     version = "8.3.37";
     hash = "sha256-eDe0PNThjbXerCHubwCGbkd5pwXy5U+uqDyKbPVv0dg=";
