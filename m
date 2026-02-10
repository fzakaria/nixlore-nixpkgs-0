From: "Keith Collister" <hnefatl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-container-toolkit: propagate subprocess failures
Date: Tue, 10 Feb 2026 21:38:53 +0000
Message-ID: <489218.patch.9b3676d105a2@nixpkgs.nixlore.dev>
In-Reply-To: <489218@nixpkgs.nixlore.dev>
References: <489218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489218/commits/9b3676d105a2f3beebab28c16cd4665b75daa76c
X-GitHub-Login: hnefatl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/hardware/nvidia-container-toolkit/cdi-generate.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
index 801750e67312..2938ee0802c2 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
@@ -27,6 +27,7 @@ let
 in
 writeScriptBin "nvidia-cdi-generator" ''
   #! ${runtimeShell}
+  set -e -u -o pipefail
 
   function cdiGenerate {
     ${lib.getExe' nvidia-container-toolkit "nvidia-ctk"} cdi generate \
