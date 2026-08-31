From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: Add comment explaining expiration date
Date: Mon, 31 Aug 2026 23:18:47 +0000
Message-ID: <558616.patch.e5edee80f03f@nixpkgs.nixlore.dev>
In-Reply-To: <558616@nixpkgs.nixlore.dev>
References: <558616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558616/commits/e5edee80f03ff9ebf2093846bb00d5e546c809cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed there was a SOURCE_DATE_EPOCH without explanation, so I'm
adding a comment explaining the need to update it.

With contributions from GitHub user eclairevoyant.

(cherry picked from commit e17fda833c628de4d67911c64064aa77685f69bd)
---
 pkgs/by-name/si/signal-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 598dc91697ef..0ff11ef9c128 100644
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
 
