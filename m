From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildTypstPackage: enable strictDeps, __structuredAttrs
Date: Sat, 04 Jul 2026 01:19:00 +0000
Message-ID: <538288.patch.9fb8d43cff63@nixpkgs.nixlore.dev>
In-Reply-To: <538288@nixpkgs.nixlore.dev>
References: <538288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538288/commits/9fb8d43cff63c5c082da6697ab44670b55e7346d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/build-typst-package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
index 13e1ddd2537c..ead6d68a1395 100644
--- a/pkgs/build-support/build-typst-package.nix
+++ b/pkgs/build-support/build-typst-package.nix
@@ -40,6 +40,9 @@ lib.extendMkDerivation {
     {
       name = "typst-package-${finalAttrs.pname}-${finalAttrs.version}";
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       dontBuild = true;
 
       installPhase =
