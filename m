From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] open-policy-agent: skip test too dependent on go version
Date: Sat, 02 Aug 2025 14:43:51 +0000
Message-ID: <430394.patch.6d1a9eb04708@nixpkgs.nixlore.dev>
In-Reply-To: <430394@nixpkgs.nixlore.dev>
References: <430394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430394/commits/6d1a9eb0470842f86e32e78d17aae50c954fa0ad
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes a build failure since go 1.24.5 by disabling
a test that would check for specific metrics being exposed.

(cherry picked from commit 419622880a89aa83c8f2fe108611b08573564a64)
---
 pkgs/by-name/op/open-policy-agent/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 1d637fc6640b..51aee9311bcf 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -49,6 +49,10 @@ buildGoModule (finalAttrs: {
         "TestInterQueryCache_ClientError"
         "TestIntraQueryCache_ClientError"
         "TestSSOCredentialService"
+
+        # This test depends on the metrics available in go not changing. This is a bit
+        # too unstable for us updating go independently.
+        "TestJSONSerialization"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # Skip tests that require network, not available in the darwin sandbox
