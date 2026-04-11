From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] callPackage: Add comment about callPackage/mkPackage usage
Date: Sat, 11 Apr 2026 15:41:58 +0000
Message-ID: <509008.patch.68d560ba6623@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/68d560ba66232d3184ca49994751602d900cf58a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 1249d9e5aa64..0c91a3a53e35 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -332,6 +332,10 @@ rec {
     if missingArgs == { } then
       if fargs ? mkPackage then
         if fargs != { mkPackage = false; } then
+          # If your file is e.g. an attrset with a package and something else,
+          # use `{ callPackage }: { foo = callPackage ({ mkPackage}: ...); ... }`
+          # Explaining that in the error message would be too verbose and confusing.
+          # TODO: link to docs
           throw ''
             callPackage: A package function that uses `mkPackage` must only have `{ mkPackage }:` as its arguments.
             Any other dependencies should be taken from the `mkPackage` callback.
