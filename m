From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open62541pp: mark broken
Date: Tue, 08 Sep 2026 22:29:34 +0000
Message-ID: <561440.patch.d8e78300abb5@nixpkgs.nixlore.dev>
In-Reply-To: <561440@nixpkgs.nixlore.dev>
References: <561440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561440/commits/d8e78300abb5b2773e280bc91eee3dd37ed7d3de
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

open62541pp is incompatible with open62541 >= 1.5.0.
---
 pkgs/by-name/op/open62541pp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/open62541pp/package.nix b/pkgs/by-name/op/open62541pp/package.nix
index 8bb8eea83036..83def0b66388 100644
--- a/pkgs/by-name/op/open62541pp/package.nix
+++ b/pkgs/by-name/op/open62541pp/package.nix
@@ -36,5 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ sikmir ];
     platforms = lib.platforms.unix;
+    # open62541pp is not yet ported to open62541 1.5.x
+    # https://github.com/open62541pp/open62541pp/issues/695
+    broken = lib.versionAtLeast open62541.version "1.5.0";
   };
 })
