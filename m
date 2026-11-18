From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ostree.tests.installedTests: fix build
Date: Wed, 18 Nov 2026 17:26:21 +0000
Message-ID: <590006.patch.f341f40da1a1@nixpkgs.nixlore.dev>
In-Reply-To: <590006@nixpkgs.nixlore.dev>
References: <590006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590006/commits/f341f40da1a1de9af34cbe9f7dfc1c64f265297f
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build of installedTests for ostree.

The test script now requires jq. See `tests/admin-test.sh`.
---
 nixos/tests/installed-tests/ostree.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installed-tests/ostree.nix b/nixos/tests/installed-tests/ostree.nix
index b90870204225..fe0aa2d22d86 100644
--- a/nixos/tests/installed-tests/ostree.nix
+++ b/nixos/tests/installed-tests/ostree.nix
@@ -6,6 +6,7 @@ makeInstalledTest {
   testConfig = {
     environment.systemPackages = with pkgs; [
       gnupg
+      jq
       ostree
     ];
   };
