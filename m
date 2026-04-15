From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocmPackages.rocprofiler-sdk: set updateScript
Date: Wed, 15 Apr 2026 16:33:13 +0000
Message-ID: <510349.patch.7e6ebca4ba6c@nixpkgs.nixlore.dev>
In-Reply-To: <510349@nixpkgs.nixlore.dev>
References: <510349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510349/commits/7e6ebca4ba6c529074502b56d0bdab9eddc3833b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/rocprofiler-sdk/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
index 7e8cd74115f0..1f9d2bd7e693 100644
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
@@ -12,6 +12,7 @@
   rocprof-trace-decoder,
   aqlprofile,
   rocm-comgr,
+  rocmUpdateScript,
   rccl,
   python3,
   python3Packages,
@@ -201,6 +202,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/share/rocprofiler-sdk/{samples,tests} $dev/share/rocprofiler-sdk/
   '';
 
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
   meta = {
     description = "ROCm GPU performance analysis SDK";
     homepage = "https://github.com/ROCm/rocprofiler-sdk";
