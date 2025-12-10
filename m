From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: mark vulnerable due to GHSA-vg28-83rp-8xx4
Date: Wed, 10 Dec 2025 22:30:04 +0000
Message-ID: <469732.patch.8b2c37f61d50@nixpkgs.nixlore.dev>
In-Reply-To: <469732@nixpkgs.nixlore.dev>
References: <469732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469732/commits/8b2c37f61d50f7ca9d6e0b632144c3ae1470fdaf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any user can delete any other user account, even the admin account. This
can lead to denial of service and affects data integrity.

Frigate 0.15.2 does not yet have a role concept, so we can't easily
backport the security fixes from 0.16.3.

https://github.com/blakeblackshear/frigate/security/advisories/GHSA-vg28-83rp-8xx4
---
 pkgs/by-name/fr/frigate/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 5f6306cf115c..9f67b8809b69 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -226,5 +226,8 @@ python.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/blakeblackshear/frigate";
     license = licenses.mit;
     maintainers = with maintainers; [ hexa ];
+    knownVulnerabilities = [
+      "https://github.com/blakeblackshear/frigate/security/advisories/GHSA-vg28-83rp-8xx4"
+    ];
   };
 }
