From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/gs1200-exporter: migrate to nspawn container
Date: Thu, 18 Jun 2026 06:53:28 +0000
Message-ID: <532899.patch.b78c19a9cc2e@nixpkgs.nixlore.dev>
In-Reply-To: <532899@nixpkgs.nixlore.dev>
References: <532899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532899/commits/b78c19a9cc2e0431cdba6faa88c5821462839f22
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gs1200-exporter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gs1200-exporter.nix b/nixos/tests/gs1200-exporter.nix
index 5f4b4c611c36..03185a4b3b04 100644
--- a/nixos/tests/gs1200-exporter.nix
+++ b/nixos/tests/gs1200-exporter.nix
@@ -2,7 +2,7 @@
 {
   name = "gs1200-exporter";
   meta.maintainers = with lib.maintainers; [ DerGrumpf ];
-  nodes.machine = _: {
+  containers.machine = {
     services.gs1200-exporter = {
       enable = true;
       address = "192.168.2.4";
