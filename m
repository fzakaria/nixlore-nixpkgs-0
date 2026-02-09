From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/51] docuseal: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:27 +0000
Message-ID: <488870.patch.d829bdf1152d@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/d829bdf1152de34aa2cbd8bf0f3c4a94d68e57a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docuseal/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
index 1b2f33d88b7d..b4117db3dbec 100644
--- a/pkgs/by-name/do/docuseal/package.nix
+++ b/pkgs/by-name/do/docuseal/package.nix
@@ -86,8 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  RAILS_ENV = "production";
-  BUNDLE_WITHOUT = "development:test";
+  env = {
+    RAILS_ENV = "production";
+    BUNDLE_WITHOUT = "development:test";
+  };
 
   installPhase = ''
     runHook preInstall
