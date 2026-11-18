From: "Mateusz Wykurz" <wykurz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: remove build dependencies from runtime closure
Date: Wed, 18 Nov 2026 20:05:18 +0000
Message-ID: <590053.patch.706ed1e83352@nixpkgs.nixlore.dev>
In-Reply-To: <590053@nixpkgs.nixlore.dev>
References: <590053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590053/commits/706ed1e83352b5685d39f0363bb945b3759d4025
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/rc/rcp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index ec32ef54184e..8f7af25c7aba 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -40,6 +40,14 @@ pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
   ];
 
+  # pkgsStatic propagates build inputs for libraries, but this package only installs executables.
+  postFixup = ''
+    rm -f "$out/nix-support/propagated-build-inputs"
+  '';
+
+  # Keep the static executable package free of runtime dependencies.
+  allowedReferences = [ ];
+
   meta = {
     changelog = "https://github.com/wykurz/rcp/releases/tag/v${finalAttrs.version}";
     description = "Tools to efficiently copy, remove and link large filesets";
