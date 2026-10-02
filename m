From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-desktop: use legacy async context on Intel Darwin
Date: Fri, 02 Oct 2026 19:56:33 +0000
Message-ID: <569561.patch.a12348bf9486@nixpkgs.nixlore.dev>
In-Reply-To: <569561@nixpkgs.nixlore.dev>
References: <569561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569561/commits/a12348bf9486b5b064dec9af9cd19dd3991daa5a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6 Astra
---
 pkgs/by-name/si/signal-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index b41824e8d5ca..5ae4ae456208 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -202,6 +202,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Signal enforces that builds expire 90 days after the last source code change to disallow sending messages from older versions.
     # We set the source-changed date to match the corresponding upstream release date.
     SOURCE_DATE_EPOCH = 1790198139;
+  }
+  // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-darwin") {
+    # Test Node's legacy async-context implementation for the Rolldown
+    # async-hook stack corruption on Intel Darwin. Keep integrity checks enabled.
+    NODE_OPTIONS = "--no-async-context-frame";
   };
 
   preBuild = ''
