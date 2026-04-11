From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] lib.customisation.hydraJob: system is optional
Date: Sat, 11 Apr 2026 15:42:00 +0000
Message-ID: <509008.patch.5699ce2b5400@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/5699ce2b54003f259f7967a4bc3be2a36edb7d82
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real _derivation system_ is best retrieved from `drvPath`.
Putting this in an attribute with this simple name is ambiguous,
because it can refer to either the `hostPlatform.system` or
`buildPlatform.system`, which are unequal in cross compilation.
The _system_ attribute tends to refer to the _derivation system_
which is the `buildPlatform.system`, but this is an implementation
detail of the package internals, and it is not relevant to any
in-language consumers of the package, especially considering that
knowledge about one `system` does not imply anything about the many
possible `system`s that can be in the derivation's build closure,
which tends to be equally relevant for the process of realisation.
---
 lib/customisation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0c91a3a53e35..2410322abf2e 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -493,9 +493,12 @@ rec {
       outputs = drv.outputs or [ "out" ];
 
       commonAttrs = {
-        inherit (drv) name system meta;
+        inherit (drv) name meta;
         inherit outputs;
       }
+      // optionalAttrs (drv ? system) {
+        inherit (drv) system;
+      }
       // optionalAttrs (drv._hydraAggregate or false) {
         _hydraAggregate = true;
         constituents = map hydraJob (flatten drv.constituents);
