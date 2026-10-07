From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_04/18]_linux:_don=E2=80=99t_append_`extraMakeFlags`_to_`?= =?utf-8?q?buildFlags`?=
Date: Wed, 07 Oct 2026 01:38:22 +0000
Message-ID: <571141.patch.470dce2c9e0e@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/470dce2c9e0e1327e843d31f518dcee5a39f0544
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They’re already appended to `makeFlags`, so this was appending
them twice.
---
 pkgs/os-specific/linux/kernel/build.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 390238c89ba0..2167ff2c6b40 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -227,8 +227,7 @@ lib.makeOverridable (
     ++ optionals buildDTBs [
       "dtbs"
       "DTC_FLAGS=-@"
-    ]
-    ++ extraMakeFlags;
+    ];
 
     installFlags = [
       "INSTALL_PATH=${placeholder "out"}"
