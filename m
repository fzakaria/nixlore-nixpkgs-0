From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-oneapi-toolkit: 2026.0.1.27 -> 2026.2.0.667
Date: Tue, 20 Oct 2026 22:53:57 +0000
Message-ID: <576585.patch.1afb59c58bbe@nixpkgs.nixlore.dev>
In-Reply-To: <576585@nixpkgs.nixlore.dev>
References: <576585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576585/commits/1afb59c58bbe26e504c896aefd889c0c1b0738ed
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-oneapi-toolkit/package.nix | 6 +++---
 pkgs/by-name/in/intel-oneapi-toolkit/tests.nix   | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index a890d3b7d481..5eb03d4b1621 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -212,7 +212,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-oneapi-toolkit";
 
-  version = "2026.0.1.27";
+  version = "2026.2.0.667";
   versionYear = lib.versions.major finalAttrs.version;
   versionMajor = lib.versions.minor finalAttrs.version;
 
@@ -220,8 +220,8 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchurl {
-    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/c9c3d3e3-ddb4-490e-bb41-6e9041ba32a7/intel-oneapi-toolkit-2026.0.1.27_offline.sh";
-    hash = "sha256-MCMdAN4BCIkuptUOeFCRtAy4eQuwBryl5PXmRzWjPPo=";
+    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/902d3dfc-ece4-4282-9a4a-48020ca454e6/intel-oneapi-toolkit-2026.2.0.667_offline.sh";
+    hash = "sha256-WbZe6YkOFpMtLOvdWXZrbvlEBDRntO4e9v+iK1bMGJQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix b/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
index 4fe3de40afbb..89c3cb4c348e 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
@@ -44,11 +44,12 @@
     # .*-32: 32-bit executables can't be properly patched by patchelf
     # IMB-.*: all fail with a weird "bad file descriptor" error
     # fi_info, fi_pingpong: exits with 1 even if ran with `--help`
+    # fi_strerror: rejects `--help` and `-help`, only accepts an error code
     # gdb-oneapi: Python not initialized
     # hydra_bstrap_proxy, hydra_nameserver, hydra_pmi_proxy: doesn't respect --help
     # mpirun: can't find mpiexec.hydra for some reason
     # sycl-ls, sycl-trace: doesn't respect --help
-    regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
+    regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|fi_strerror|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
     export I_MPI_ROOT="${kit}/mpi/latest"
     export PATH="${kit}/bin:$PATH"
     for bin in "${kit}"/bin/*; do
