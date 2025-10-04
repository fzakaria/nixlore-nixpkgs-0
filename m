From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sat, 04 Oct 2025 15:23:03 +0000
Message-ID: <448561.patch.977fa287f1b7@nixpkgs.nixlore.dev>
In-Reply-To: <448561@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561/commits/977fa287f1b7ec009a3d38bd70da5dc1e6312a33
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-oneapi/base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
index 749009ad48b7..065c9dabe9c8 100644
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -226,7 +226,7 @@ intel-oneapi.mkIntelOneApi (fa: {
       # sycl-ls, sycl-trace: doesn't respect --help
       regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
       export I_MPI_ROOT="${intel-oneapi.base}/mpi/latest"
-      for bin in "${intel-oneapi}"/bin/*; do
+      for bin in "${intel-oneapi.base}"/bin/*; do
         if [[ "$bin" =~ $regex_skip ]] || [ ! -f "$bin" ] || [[ ! -x "$bin" ]]; then
           echo "skipping $bin"
           continue
