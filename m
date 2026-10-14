From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/82] swiftPackages.fetchSwiftPMDeps: match identity to subpath
Date: Wed, 14 Oct 2026 12:57:13 +0000
Message-ID: <574002.patch.6a2a8924009a@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/6a2a8924009a5eeb8d841a8ad7321311deb4c9e5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for version 1 resolved files where the package name does
not match the package identity, which should be the last component of
the Git URL. For example, `swift-docc-symbolkit` has the name
`SymbolKit`. If that is populated as the identity, builds using that
dependency will fail when SwiftPM tries to fetch it again.
---
 .../swift/by-name/fe/fetchSwiftPMDeps/package.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix b/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
index 3a6301fa0203..80f05b6f7951 100644
--- a/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
+++ b/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
@@ -84,10 +84,10 @@ runCommand "${name}-vendor"
                         "basedOn": {
                             "basedOn": null,
                             "packageRef": {
-                                "identity": .identity,
+                                "identity": .location | sub("\\.git$"; "") | split("/")[-1],
                                 "kind": .kind,
                                 "location": .location,
-                                "name": .location | sub("\\.git$"; "") | split("/")[-1]
+                                "name": .identity
                             },
                             "state": {
                                 "checkoutState": .state,
@@ -96,10 +96,10 @@ runCommand "${name}-vendor"
                             "subpath": .location | sub("\\.git$"; "") | split("/")[-1]
                         },
                         "packageRef": {
-                            "identity": .identity,
+                            "identity": .location | sub("\\.git$"; "") | split("/")[-1],
                             "kind": .kind,
                             "location": .location,
-                            "name": .location | sub("\\.git$"; "") | split("/")[-1]
+                            "name": .identity
                         },
                         "state": {
                             "name": "edited",
