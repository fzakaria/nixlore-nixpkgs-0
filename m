From: "spaghetti_stack" <44814450+spaghetti-stack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-micro-benchmarks: init at 7.5.2
Date: Tue, 24 Feb 2026 17:08:54 +0000
Message-ID: <493715.patch.b62a82a75b8e@nixpkgs.nixlore.dev>
In-Reply-To: <493715@nixpkgs.nixlore.dev>
References: <493715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493715/commits/b62a82a75b8e9a615f5a1d61184c016075371cba
X-GitHub-Login: spaghetti-stack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os/osu-micro-benchmarks/package.nix       | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/os/osu-micro-benchmarks/package.nix

diff --git a/pkgs/by-name/os/osu-micro-benchmarks/package.nix b/pkgs/by-name/os/osu-micro-benchmarks/package.nix
new file mode 100644
index 000000000000..6ba29571ae30
--- /dev/null
+++ b/pkgs/by-name/os/osu-micro-benchmarks/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  mpi,
+}:
+
+let
+  mpiDev = lib.getDev mpi;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "osu-micro-benchmarks";
+  version = "7.5.2";
+
+  src = fetchurl {
+    url = "https://mvapich.cse.ohio-state.edu/download/mvapich/osu-micro-benchmarks-${finalAttrs.version}.tar.gz";
+    hash = "sha256-YY3j0LESL3OpIpF30toeXNYuQxGQWAy5FfJgWEnLu9w=";
+  };
+
+  nativeBuildInputs = [ mpi ];
+
+  buildInputs = [ mpi ];
+
+  configureFlags = [
+    "CC=${mpiDev}/bin/mpicc"
+    "CXX=${mpiDev}/bin/mpicxx"
+  ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    mkdir -p $out/bin
+    find $out/libexec -name 'osu_*' -type f -executable | while read -r f; do
+      ln -s "$f" "$out/bin/"
+    done
+  '';
+
+  meta = {
+    description = "OSU Micro-Benchmarks for MPI";
+    longDescription = ''
+      The OSU microbenchmark suite is a collection of independent message passing interface (MPI) performance
+      benchmarks. It includes performance measures such as latency, bandwidth, and host overhead.
+
+       Common benchmarks:
+       - osu_latency: Point-to-point latency
+       - osu_bw: Point-to-point bandwidth
+       - osu_bibw: Bidirectional bandwidth
+       - osu_allreduce: Collective allreduce
+       - osu_alltoall: Collective all-to-all
+    '';
+    homepage = "https://mvapich.cse.ohio-state.edu/benchmarks/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ spaghetti-stack ];
+    mainProgram = "osu_latency";
+  };
+})
