From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libbpf: add bpftool to passthru.tests
Date: Mon, 19 Oct 2026 18:32:44 +0000
Message-ID: <576066.patch.72d87ef8ac0f@nixpkgs.nixlore.dev>
In-Reply-To: <576066@nixpkgs.nixlore.dev>
References: <576066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576066/commits/72d87ef8ac0f282b31d1c434a67ce68509abe015
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbpf/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libbpf/package.nix b/pkgs/by-name/li/libbpf/package.nix
index 6e6d4756f8b4..be990aa0cf65 100644
--- a/pkgs/by-name/li/libbpf/package.nix
+++ b/pkgs/by-name/li/libbpf/package.nix
@@ -7,6 +7,7 @@
   lib,
 
   # for passthru.tests
+  bpftool,
   knot-dns,
   nixosTests,
   systemd,
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.tests = {
-    inherit knot-dns tracee;
+    inherit knot-dns tracee bpftool;
     bpf = nixosTests.bpf;
     systemd = systemd.override { withLibBPF = true; };
   };
