From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: set strictDeps
Date: Mon, 23 Nov 2026 17:38:46 +0000
Message-ID: <592201.patch.9f18b494b7bc@nixpkgs.nixlore.dev>
In-Reply-To: <592201@nixpkgs.nixlore.dev>
References: <592201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592201/commits/9f18b494b7bc5a213072da92d13c148eae84ba05
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/buildenv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 797126aa7644..a8c7cbe7900f 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -96,6 +96,7 @@ lib.makeOverridable (
       // {
         # Explicitly opt in: builder.pl reads all configuration from file $ENV["NIX_ATTRS_JSON_FILE"].
         __structuredAttrs = true;
+        strictDeps = true;
 
         inherit
           extraOutputsToInstall
