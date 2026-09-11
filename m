From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/rustc-wrapper: use target runtime shell
Date: Fri, 11 Sep 2026 04:56:25 +0000
Message-ID: <562139.patch.40e647143a49@nixpkgs.nixlore.dev>
In-Reply-To: <562139@nixpkgs.nixlore.dev>
References: <562139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562139/commits/40e647143a4998302049758989a4b9d56489f487
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rustc-wrapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
index 0ec66da5ab1a..8c05f94721a1 100644
--- a/pkgs/build-support/rust/rustc-wrapper/default.nix
+++ b/pkgs/build-support/rust/rustc-wrapper/default.nix
@@ -3,8 +3,8 @@
   runCommand,
   rustc-unwrapped,
   sysroot ? null,
-  stdenvNoCC,
-  shell ? stdenvNoCC.shell,
+  runtimeShell,
+  shell ? runtimeShell,
 }:
 let
   sysrootFlag = lib.optionalString (sysroot != null) "--sysroot ${sysroot}";
