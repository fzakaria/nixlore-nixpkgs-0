From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] swiftPackages_ng.swiftpm: propagate `swiftpmHook`
Date: Sun, 30 Aug 2026 03:43:08 +0000
Message-ID: <557896.patch.da05dc18ce58@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/da05dc18ce586df60d69656cfbac6f1d912aa20a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, packages would opt into hook behavior by including the hook
explicitly, but that would be a significantly breaking change. At least
for now, propagate the hook for compatibility.
---
 .../compilers/swift_ng/by-name/sw/swiftpm/package.nix          | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm/package.nix
index e80082a64aef..3f879b94da5e 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpm/package.nix
@@ -21,6 +21,7 @@
   swift-syntax,
   swift-system,
   swift-tools-support-core,
+  swiftpmHook,
   swift_release,
   swift_sources,
 }:
@@ -117,6 +118,8 @@ stdenv.mkDerivation (finalAttrs: {
     swift
   ];
 
+  propagatedBuildInputs = [ swiftpmHook ];
+
   buildInputs = [
     sqlite
     swift-argument-parser
