From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nsd: add protobufc to nativeBuildInputs
Date: Tue, 08 Dec 2026 16:39:44 +0000
Message-ID: <599482.patch.7040eeaa7b9d@nixpkgs.nixlore.dev>
In-Reply-To: <599482@nixpkgs.nixlore.dev>
References: <599482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599482/commits/7040eeaa7b9dc1cb82c2f4cb796fecfd67d27de1
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208163944.bdPrklMwRYiSD5Q0TD_ELE62gpUdjgGjz4IK-l5B9HE@z>

without this cross compiled build on `armv7l` fails to pick it up.
---
 pkgs/by-name/ns/nsd/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index 2486c61e50fa..9280191296e6 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     removeReferencesTo
   ]
-  ++ lib.optionals withDnstap [ protobuf ];
+  ++ lib.optionals withDnstap [
+    protobuf
+    protobufc
+  ];
 
   buildInputs = [
     libevent
