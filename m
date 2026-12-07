From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-scheduler-hook: fix build with slurm 26.11
Date: Mon, 07 Dec 2026 06:59:24 +0000
Message-ID: <598637.patch.76a804576a26@nixpkgs.nixlore.dev>
In-Reply-To: <598637@nixpkgs.nixlore.dev>
References: <598637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598637/commits/76a804576a2610bf32b3bd7f71349a87810e7578
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-scheduler-hook/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
index e92bdd52f8ce..d4d79ce2a8fc 100644
--- a/pkgs/by-name/ni/nix-scheduler-hook/package.nix
+++ b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
@@ -66,6 +66,12 @@ clangStdenv.mkDerivation rec {
     cp -r ${restclient-cpp} $sourceRoot/subprojects/restclient-cpp
   '';
 
+  # Slurm 26.11 moved the job exit code into job_exit_rc
+  postPatch = ''
+    substituteInPlace src/slurm-native.cc \
+      --replace-fail "resp->job_array->exit_code" "resp->job_array->job_exit_rc.exit_code"
+  '';
+
   installPhase = ''
     mkdir -p $out/bin
     mv src/nsh $out/bin
