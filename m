From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: Add comment explaining expiration date
Date: Sun, 30 Aug 2026 21:34:13 +0000
Message-ID: <558172.patch.e17fda833c62@nixpkgs.nixlore.dev>
In-Reply-To: <558172@nixpkgs.nixlore.dev>
References: <558172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558172/commits/e17fda833c628de4d67911c64064aa77685f69bd
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed there was a SOURCE_DATE_EPOCH without explanation, so I'm
adding a comment explaining the need to update it.

With contributions from GitHub user eclairevoyant.
---
 pkgs/by-name/si/signal-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 2b4ed5058ecb..6b9bb6501819 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -197,6 +197,8 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     SIGNAL_ENV = "production";
+    # Signal enforces that builds expire 90 days after the last source code change to disallow sending messages from older versions.
+    # We set the source-changed date to match the corresponding upstream release date.
     SOURCE_DATE_EPOCH = 1787765339;
   };
 
