From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] popt: enable strictDeps
Date: Tue, 24 Nov 2026 11:44:31 +0000
Message-ID: <592534.patch.083b29747d6c@nixpkgs.nixlore.dev>
In-Reply-To: <592534@nixpkgs.nixlore.dev>
References: <592534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592534/commits/083b29747d6cac8a0c0a698fec34833a272409fc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
index abe07f84237b..6dfda2b81125 100644
--- a/pkgs/by-name/po/popt/package.nix
+++ b/pkgs/by-name/po/popt/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
+  strictDeps = true;
+
   patches =
     lib.optionals stdenv.hostPlatform.isCygwin [
       ./1.16-cygwin.patch
