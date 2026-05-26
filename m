From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/92] vimPlugins.vim-protobuf: override license to bsd3
Date: Tue, 26 May 2026 16:17:08 +0000
Message-ID: <524501.patch.6ef2dfbb9798@nixpkgs.nixlore.dev>
In-Reply-To: <524501@nixpkgs.nixlore.dev>
References: <524501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524501/commits/6ef2dfbb979871a97627b3cdb2e40b33a1bae6a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ShadowRZ <shadowrz+nixpkgs@disroot.org>
(cherry picked from commit 587b8ec0f72d448dde51ecf57e378dab3366335e)
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 171005fe2843..7f539f37d1cd 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5593,6 +5593,12 @@ assertNoAdditions {
     };
   });
 
+  vim-protobuf = super.vim-protobuf.overrideAttrs (old: {
+    meta = old.meta // {
+      license = lib.licenses.bsd3;
+    };
+  });
+
   vim-ps1 = super.vim-ps1.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.asl20;
