From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unigine-superposition: fix source hash
Date: Tue, 27 Jan 2026 07:00:26 +0000
Message-ID: <484298.patch.8fc69fec3ab4@nixpkgs.nixlore.dev>
In-Reply-To: <484298@nixpkgs.nixlore.dev>
References: <484298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484298/commits/8fc69fec3ab4146eb9d4cece2de61030f5863b6f
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream source file changed, causing a hash mismatch. This also
modernizes the hash format from base32 sha256 to SRI.

Fixes #469329
---
 pkgs/applications/graphics/unigine-superposition/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index c1bd6e8c12f7..00e4903f8a09 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -37,7 +37,7 @@ let
 
     src = fetchurl {
       url = "https://assets.unigine.com/d/Unigine_Superposition-${version}.run";
-      sha256 = "12hzlz792pf8pvxf13fww3qhahqzwzkxq9q3mq20hbhvaphbg7nd";
+      hash = "sha256-dJThxzv1nvIWFRPV1cudm/+9hHmSnUl2rFO2lV3lgPg=";
     };
 
     nativeBuildInputs = [
