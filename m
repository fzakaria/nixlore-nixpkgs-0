From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: fix static builds
Date: Mon, 19 Oct 2026 16:47:41 +0000
Message-ID: <576043.patch.c9714d08f12d@nixpkgs.nixlore.dev>
In-Reply-To: <576043@nixpkgs.nixlore.dev>
References: <576043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576043/commits/c9714d08f12d343a71c438c1d033c9bd6bc43191
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tpm2-tss/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 874c339b626d..2ce11dcab64b 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -126,6 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
       "--disable-policy"
       # uses fallocate
       "--disable-tcti-libtpms"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isStatic [
+      "--enable-nodl"
     ];
 
   postInstall = ''
