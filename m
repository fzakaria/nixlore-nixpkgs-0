From: "Chris Hill" <chris.hill@wizards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: fix Bun 1.4 runtime server error
Date: Thu, 17 Sep 2026 04:14:27 +0000
Message-ID: <564101.patch.994643a136e9@nixpkgs.nixlore.dev>
In-Reply-To: <564101@nixpkgs.nixlore.dev>
References: <564101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564101/commits/994643a136e95ac0c28dc1c33ac404244d131eeb
X-GitHub-Login: robotron2084
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 316bd5233cbb..1b54846cfebb 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -110,6 +110,11 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail \
         'if (item.os === process.platform && item.arch === process.arch && !item.abi)' \
         'if (false)'
+    ''
+    # Bun 1.4.x regressed compiled executable code splitting.
+    + ''
+      substituteInPlace packages/opencode/script/build.ts \
+        --replace-fail 'splitting: true,' 'splitting: false,'
     '';
 
   nativeBuildInputs = [
