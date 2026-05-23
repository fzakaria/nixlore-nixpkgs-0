From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scion-apps: disable url-parse tests on go 1.26
Date: Sat, 23 May 2026 08:40:18 +0000
Message-ID: <523278.patch.0584843042a1@nixpkgs.nixlore.dev>
In-Reply-To: <523278@nixpkgs.nixlore.dev>
References: <523278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523278/commits/0584843042a1b0e6489b94bab0543f0349b18fc3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scion-apps/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scion-apps/package.nix b/pkgs/by-name/sc/scion-apps/package.nix
index 2be8d1b1ec98..b3a48aac2684 100644
--- a/pkgs/by-name/sc/scion-apps/package.nix
+++ b/pkgs/by-name/sc/scion-apps/package.nix
@@ -43,6 +43,8 @@ buildGoModule {
     openpam
   ];
 
+  checkFlags = [ "-skip=^(TestMangleSCIONAddrURL|TestRoundTripper)$" ];
+
   ldflags = [
     "-s"
     "-w"
