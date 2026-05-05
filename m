From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stellar-core: cleanup
Date: Tue, 05 May 2026 21:33:44 +0000
Message-ID: <517032.patch.ac0a406b35cc@nixpkgs.nixlore.dev>
In-Reply-To: <517032@nixpkgs.nixlore.dev>
References: <517032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517032/commits/ac0a406b35cc37d5561062feb7d99917d8f0f4ea
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stellar-core/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 45ea186d0da4..70fb523e412d 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -79,15 +79,16 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Implements the Stellar Consensus Protocol, a federated consensus protocol";
-    homepage = "https://www.stellar.org/";
-    license = lib.licenses.asl20;
+    description = "Reference peer-to-peer agent that manages the Stellar network";
     longDescription = ''
-      Stellar-core is the backbone of the Stellar network. It maintains a
-      local copy of the ledger, communicating and staying in sync with other
-      instances of stellar-core on the network. Optionally, stellar-core can
-      store historical records of the ledger and participate in consensus.
+      Stellar-core is a replicated state machine that maintains a local copy of
+      the Stellar cryptographic ledger and processes transactions against it in
+      consensus with a set of peers. It implements the Stellar Consensus
+      Protocol, a federated consensus protocol.
     '';
+    homepage = "https://www.stellar.org/";
+    changelog = "https://github.com/stellar/stellar-core/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.linux;
     mainProgram = "stellar-core";
