From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jrsonnet: 0.4.2 -> 0.5.0-pre98
Date: Sat, 09 May 2026 12:07:37 +0000
Message-ID: <518363.patch.b32c0d7d4a4d@nixpkgs.nixlore.dev>
In-Reply-To: <518363@nixpkgs.nixlore.dev>
References: <518363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518363/commits/b32c0d7d4a4d73efc3e1b0fffd0e6edfa788f19a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrsonnet/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/jr/jrsonnet/package.nix b/pkgs/by-name/jr/jrsonnet/package.nix
index 63a3de66c531..61efa5875744 100644
--- a/pkgs/by-name/jr/jrsonnet/package.nix
+++ b/pkgs/by-name/jr/jrsonnet/package.nix
@@ -8,34 +8,28 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jrsonnet";
-  version = "0.4.2";
+  version = "0.5.0-pre98";
 
   src = fetchFromGitHub {
-    rev = "v${finalAttrs.version}";
     owner = "CertainLach";
     repo = "jrsonnet";
-    sha256 = "sha256-OX+iJJ3vdCsWWr8x31psV9Vne6xWDZnJc83NbJqMK1A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2dNzxZnvnw8TsKnnIlHGpuixrqe4z0a4faOBPv2N+ws=";
   };
 
-  cargoHash = "sha256-DA31NatwQyf3RPpaI38DdAujpRyZfJvoHgr2CZSjH3s=";
+  cargoHash = "sha256-QPJ1kVk/TftAROiBVBN6J4PZ1pwjtjldtgmJxSTC1Ao=";
 
   nativeBuildInputs = [ installShellFiles ];
 
-  # skip flaky tests
-  checkFlags = [
-    "--skip=tests::native_ext"
-  ];
-
   postInstall = ''
     ln -s $out/bin/jrsonnet $out/bin/jsonnet
-
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     for shell in bash zsh fish; do
       installShellCompletion --cmd jrsonnet \
-        --$shell <($out/bin/jrsonnet --generate $shell /dev/null)
+        --$shell <($out/bin/jrsonnet generate $shell)
       installShellCompletion --cmd jsonnet \
-        --$shell <($out/bin/jrsonnet --generate $shell /dev/null | sed s/jrsonnet/jsonnet/g)
+        --$shell <($out/bin/jrsonnet generate $shell | sed s/jrsonnet/jsonnet/g)
     done
   '';
 
