From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] audit: disallow bash requirement for lib output
Date: Tue, 29 Jul 2025 19:03:14 +0000
Message-ID: <429438.patch.025afda8d8ea@nixpkgs.nixlore.dev>
In-Reply-To: <429438@nixpkgs.nixlore.dev>
References: <429438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429438/commits/025afda8d8ea5076e8ade471dfd476a7ff33cb82
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index bae6e65ee2b8..e33b1116c061 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   bash,
+  bashNonInteractive,
   buildPackages,
   linuxHeaders,
   python3,
@@ -89,6 +90,14 @@ stdenv.mkDerivation (finalAttrs: {
     (if enablePython then "--with-python" else "--without-python")
   ];
 
+  __structuredAttrs = true;
+
+  # lib output is part of the mandatory nixos system closure, so avoid bash here
+  outputChecks.lib.disallowedRequisites = [
+    bash
+    bashNonInteractive
+  ];
+
   postInstall = ''
     installShellCompletion --bash init.d/audit.bash_completion
   '';
