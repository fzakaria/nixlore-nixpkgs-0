From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_12: add CVE-2026-145650 to knownVulnerabilities
Date: Tue, 08 Dec 2026 21:47:55 +0000
Message-ID: <599586.patch.30c417753bef@nixpkgs.nixlore.dev>
In-Reply-To: <599586@nixpkgs.nixlore.dev>
References: <599586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599586/commits/30c417753bef9a89d95adfa9733eb05c2ae92599
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/advisories/GHSA-385w-h9pq-mg7q

It is high severity so definitely not something we can ignore.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/tools/pnpm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 5333cbe69310..db1a23ecc7cd 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -59,6 +59,9 @@ let
       # webpki-root-certs 1.0.10 removes emSign ECC Root CA - G3.
       # rustls-webpki 0.103.16 blocks the revoked eMudhra intermediates.
       cargoPatches = [ ./12-bump-webpki.patch ];
+      knownVulnerabilities = [
+        "CVE-2026-145650"
+      ];
     };
   };
 
