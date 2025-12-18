From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapGAppsNoGuiHook: fix cross usage
Date: Thu, 18 Dec 2025 13:46:33 +0000
Message-ID: <472023.patch.08b7d845bb61@nixpkgs.nixlore.dev>
In-Reply-To: <472023@nixpkgs.nixlore.dev>
References: <472023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472023/commits/08b7d845bb617d9add7ba1b8a102cc2b8777ab8a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before it would fail like:

networkd-dispatcher> Running phase: gappsWrapperArgsHook
networkd-dispatcher> Running phase: fixupPhase
networkd-dispatcher> Wrapping program '/nix/store/gl6mh6rxwdf2jahn285asqd2nf13c3sm-networkd-dispatcher-aarch64-unknown-linux-gnu-2.2.4/bin/networkd-dispatcher'
networkd-dispatcher> /nix/store/6b7dnfcjbdmhw33j0pzhvz3599vdigbx-gcc-wrapper-14.3.0/bin/cc: line 273: /nix/store/l5dgbva6qgv631d22p08in1my589ssmp-gcc-14.3.0-aarch64-unknown-linux-gnu/bin/gcc: cannot execute binary file: Exec format error
networkd-dispatcher> /nix/store/5wbhq6vqdjl2n1pzzw2q3lhgmm8v5d98-make-binary-wrapper-hook/nix-support/setup-hook: line 84: printf: Broken pipe
networkd-dispatcher> /nix/store/5wbhq6vqdjl2n1pzzw2q3lhgmm8v5d98-make-binary-wrapper-hook/nix-support/setup-hook: line 84: printf: write error: Broken pipe
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d751f8a13b1..1cbfc30ebf36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -918,7 +918,7 @@ with pkgs;
   };
 
   wrapGAppsNoGuiHook = callPackage ../build-support/setup-hooks/wrap-gapps-hook {
-    makeWrapper = makeBinaryWrapper;
+    makeWrapper = buildPackages.makeBinaryWrapper;
   };
 
   separateDebugInfo = makeSetupHook {
