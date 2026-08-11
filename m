From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper: enable structuredAttrs
Date: Tue, 11 Aug 2026 12:14:20 +0000
Message-ID: <551467.patch.e3892c9feb3f@nixpkgs.nixlore.dev>
In-Reply-To: <551467@nixpkgs.nixlore.dev>
References: <551467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551467/commits/e3892c9feb3ff2387262e862175701189b8a1429
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d926d85425a3..6644eaba3e75 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -1043,6 +1043,8 @@ stdenvNoCC.mkDerivation {
       apple-sdk.__spliced.buildTarget or apple-sdk;
   };
 
+  __structuredAttrs = true;
+
   meta =
     let
       cc_ = optionalAttrs (cc != null) cc;
