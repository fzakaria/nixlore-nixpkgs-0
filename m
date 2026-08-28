From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] beamPackages.mixRelease: enable __structuredAttrs and strictDeps
Date: Fri, 28 Aug 2026 18:58:18 +0000
Message-ID: <557472.patch.4633d5570ab1@nixpkgs.nixlore.dev>
In-Reply-To: <557472@nixpkgs.nixlore.dev>
References: <557472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557472/commits/4633d5570ab162b7681f19b15bfa111a89ef79b3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index f4911e378449..56e62453113a 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -122,6 +122,9 @@ lib.extendMkDerivation {
 
       buildInputs = buildInputs ++ lib.optionals (escriptBinName != null) [ erlang ];
 
+      __structuredAttrs = true;
+      strictDeps = true;
+
       __darwinAllowLocalNetworking = true;
 
       env = {
