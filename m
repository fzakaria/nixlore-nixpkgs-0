From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladspa-header: enable strictDeps, enable structuredAttrs
Date: Thu, 26 Nov 2026 12:59:13 +0000
Message-ID: <593609.patch.6b18d68571f2@nixpkgs.nixlore.dev>
In-Reply-To: <593609@nixpkgs.nixlore.dev>
References: <593609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593609/commits/6b18d68571f2ef6f21b5959f2bb99ffa18539916
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladspa-header/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/ladspa-header/package.nix b/pkgs/by-name/la/ladspa-header/package.nix
index 0eaa2ee9c675..f19d120db4eb 100644
--- a/pkgs/by-name/la/ladspa-header/package.nix
+++ b/pkgs/by-name/la/ladspa-header/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp src/ladspa.h $out/include/ladspa.h
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     inherit (ladspa-sdk.meta) homepage license maintainers;
     description = "LADSPA format audio plugins header file";
