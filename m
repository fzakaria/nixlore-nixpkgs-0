From: "Iain Lane" <iain@orangesquash.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] t3code: skip stripping JavaScript and metadata
Date: Tue, 03 Nov 2026 10:29:23 +0000
Message-ID: <582628.patch.c82050268c60@nixpkgs.nixlore.dev>
In-Reply-To: <582628@nixpkgs.nixlore.dev>
References: <582628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582628/commits/c82050268c60eaedfa4d407bdd998a2698c31a39
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default fixup hook invokes strip on every regular file under
libexec. Most of T3 Code's installed files are JavaScript, type
declarations, source maps or metadata, so those attempts add process
startup cost without changing the files.

Exclude JavaScript and TypeScript variants, source maps, JSON and
Markdown while keeping native modules and executables eligible for
stripping.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index e5f14a2a5268..36e85d4486cf 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -140,6 +140,18 @@ stdenv.mkDerivation (
     # some dependencies' static foreign-platform binaries.
     noAuditTmpdir = true;
 
+    stripExclude = [
+      "*.js"
+      "*.mjs"
+      "*.cjs"
+      "*.ts"
+      "*.mts"
+      "*.cts"
+      "*.map"
+      "*.json"
+      "*.md"
+    ];
+
     installPhase = ''
       runHook preInstall
 
