From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slurm: drop gtk2
Date: Sat, 04 Oct 2025 01:30:37 +0000
Message-ID: <448397.patch.5986595fb7c6@nixpkgs.nixlore.dev>
In-Reply-To: <448397@nixpkgs.nixlore.dev>
References: <448397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448397/commits/5986595fb7c6937d394eadbddc391e1a5cfee377
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 pkgs/by-name/sl/slurm/package.nix                 | 4 ----
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 7203addaa835..4ac8d3cbd5e1 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -373,6 +373,8 @@
 
 - `strongSwan` has been updated to 6.0. See [strongSwan 6.0.0 release notes](https://github.com/strongswan/strongswan/releases/tag/6.0.0) for a complete list of changes.
 
+- `slurm` no longer supports gtk2.
+
 - `amdgpu` kernel driver overdrive mode can now be enabled by setting [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable) and customized through [hardware.amdgpu.overdrive.ppfeaturemask](#opt-hardware.amdgpu.overdrive.ppfeaturemask).
   This allows for fine-grained control over the GPU's performance and maybe required by overclocking softwares like Corectrl and Lact. These new options replace old options such as {option}`programs.corectrl.gpuOverclock.enable` and {option}`programs.tuxclocker.enableAMD`.
 
diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
index 5b8872a81de6..7912050f5bea 100644
--- a/pkgs/by-name/sl/slurm/package.nix
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -33,8 +33,6 @@
   http-parser,
   # enable internal X11 support via libssh2
   enableX11 ? true,
-  enableGtk2 ? false,
-  gtk2,
   enableNVML ? config.cudaSupport,
   nvml,
 }:
@@ -109,7 +107,6 @@ stdenv.mkDerivation rec {
     http-parser
   ]
   ++ lib.optionals enableX11 [ xorg.xauth ]
-  ++ lib.optionals enableGtk2 [ gtk2 ]
   ++ lib.optionals enableNVML [
     (runCommand "collect-nvml" { } ''
       mkdir $out
@@ -133,7 +130,6 @@ stdenv.mkDerivation rec {
     "--with-bpf=${libbpf}"
     "--without-rpath" # Required for configure to pick up the right dlopen path
   ]
-  ++ (lib.optional enableGtk2 "--disable-gtktest")
   ++ (lib.optional (!enableX11) "--disable-x11")
   ++ (lib.optional (enableNVML) "--with-nvml");
 
