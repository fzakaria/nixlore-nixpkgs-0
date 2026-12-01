From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-script-exporter: 3.3.0 -> 3.3.1
Date: Tue, 01 Dec 2026 14:27:50 +0000
Message-ID: <596126.patch.a72b3ed388b0@nixpkgs.nixlore.dev>
In-Reply-To: <596126@nixpkgs.nixlore.dev>
References: <596126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596126/commits/a72b3ed388b0cc6a2593fdc8e34f563d67c701e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-script-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-script-exporter/package.nix b/pkgs/by-name/pr/prometheus-script-exporter/package.nix
index b26dd0a35e67..c04106538579 100644
--- a/pkgs/by-name/pr/prometheus-script-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-script-exporter/package.nix
@@ -11,13 +11,13 @@ buildGoModule rec {
   '';
 
   pname = "script_exporter";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "ricoberger";
     repo = "script_exporter";
     rev = "v${version}";
-    hash = "sha256-dw8hncDm4u99BJuMcEm0Y0IxhIPHoohMbZ6Pg2bDO0k=";
+    hash = "sha256-tVjwOuaRv3zk7r9UFKdKmcnfaq7YtRVt4pSZt2NAhvI=";
   };
 
   postPatch = ''
@@ -26,7 +26,7 @@ buildGoModule rec {
     sed -i '/func TestHandler/a\\    t.Skip("skipped in Nix build")' prober/handler_test.go
   '';
 
-  vendorHash = "sha256-H0VcA+jzejUeExi9nyxdEN4Wx0rSD1OwVY5hzlOfX58=";
+  vendorHash = "sha256-c5VCUWt/5RB0/t//n8Hyoq1IY7av2sY9yudnQpjPyqY=";
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) script; };
 
