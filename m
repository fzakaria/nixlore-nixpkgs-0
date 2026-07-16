From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/atticd: enable Nix in PostgreSQL upload test
Date: Thu, 16 Jul 2026 11:01:22 +0000
Message-ID: <542533.patch.b4a4f5d8a322@nixpkgs.nixlore.dev>
In-Reply-To: <542533@nixpkgs.nixlore.dev>
References: <542533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542533/commits/b4a4f5d8a322e95b291fec96f97a5d7955e7d3b6
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PostgreSQL node uses attic push, which requires paths registered in
the guest Nix database. NixOS tests now disable Nix by default, while the
existing local and S3 nodes explicitly opt in. Enable it for PostgreSQL
and wait for store registration before exercising cache uploads.

Assisted-by: OpenCode (GPT-6.1 Sol, xhigh)
---
 nixos/tests/atticd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/atticd.nix b/nixos/tests/atticd.nix
index 82c6d24ac083..c408de7cf3ea 100644
--- a/nixos/tests/atticd.nix
+++ b/nixos/tests/atticd.nix
@@ -27,6 +27,9 @@ in
     };
 
     postgres = {
+      # The upload client needs the guest's registered Nix store paths.
+      nix.enable = true;
+
       services.atticd = {
         enable = true;
         inherit environmentFile;
@@ -93,6 +96,7 @@ in
           local.succeed("attic push test-cache ${environmentFile}")
 
       with subtest("PostgreSQL metadata survives a restart"):
+          postgres.wait_for_unit("register-nix-paths.service")
           postgres.wait_for_unit("postgresql.service")
           postgres.wait_for_unit("atticd.service")
           postgres.succeed(
