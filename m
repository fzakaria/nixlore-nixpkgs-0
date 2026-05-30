From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scion-apps: disable url-parse tests on go 1.26
Date: Sat, 30 May 2026 01:32:22 +0000
Message-ID: <525804.patch.92c9e3735ce8@nixpkgs.nixlore.dev>
In-Reply-To: <525804@nixpkgs.nixlore.dev>
References: <525804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525804/commits/92c9e3735ce8cfaa4df4d8c38ae9186d2dcde541
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0584843042a1b0e6489b94bab0543f0349b18fc3)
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
