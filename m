From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] avahi: Add commented-out `knownVulnerabilities` for CVE-2024-52615
Date: Mon, 01 Jun 2026 18:18:30 +0000
Message-ID: <526815.patch.0aaeac889bfe@nixpkgs.nixlore.dev>
In-Reply-To: <526815@nixpkgs.nixlore.dev>
References: <526815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526815/commits/0aaeac889bfe2e86ffb1e0164d0165d66b9e2bf3
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better if there was a way to mark those mitigated issues in
a way that can be machine-consumed, without causing the package to be
marked insecure.

In actuality, the `insecure` bit for this particular vulnerability would
dpeend on the daemon configuration. The package itself cannot depend on
the system configuration.

A warning could be added to the NixOS module when the mitigation is
disabled.

(cherry picked from commit 10557b50b5e7d25289dbbbeea8ee6bab9acc2c3f)
---
 pkgs/development/libraries/avahi/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index 8ae769086cfa..10f253601866 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -253,5 +253,10 @@ stdenv.mkDerivation rec {
       DNS") and DNS-SD (for "DNS-Based Service Discovery")
       protocols.
     '';
+
+    knownVulnerabilities = [
+      # NOTE: CVE-2024-52615 mitigated by the default NixOS configuration.
+      # "CVE-2024-52615: Avahi Wide-Area DNS Uses Constant Source Port"
+    ];
   };
 }
