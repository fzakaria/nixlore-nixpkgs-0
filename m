From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] llama-cpp-turboquant-amesianx: init at 1.6.0
Date: Wed, 15 Apr 2026 12:35:39 +0000
Message-ID: <510288.patch.22e658c83da2@nixpkgs.nixlore.dev>
In-Reply-To: <510288@nixpkgs.nixlore.dev>
References: <510288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510288/commits/22e658c83da2983d81631262ec075b3e590c5041
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AmesianX/TurboQuant/releases/tag/v1.6.0
---
 .../llama-cpp-turboquant-amesianx/package.nix | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix

diff --git a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
new file mode 100644
index 000000000000..a838351e50b8
--- /dev/null
+++ b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  llama-cpp,
+  nix-update-script,
+}:
+
+llama-cpp.overrideAttrs (oa: {
+  pname = "llama-cpp-turboquant";
+
+  src = fetchFromGitHub {
+    owner = "AmesianX";
+    repo = "TurboQuant";
+    rev = "v1.6.0";
+    hash = "sha256-K/07z6xePGV2AJD38AHy2XDIeS1hEeng4hrR/nP5UQQ=";
+    leaveDotGit = true;
+    postFetch = ''
+      git -C "$out" rev-parse --short HEAD > $out/COMMIT
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  npmDepsHash = "sha256-RAFtsbBGBjteCt5yXhrmHL39rIDJMCFBETgzId2eRRk=";
+
+  strictDeps = true;
+
+  __structuredAttrs = false;
+
+  cmakeFlags = oa.cmakeFlags ++ [
+    # Disables automatic use of ccache or sccache — compiler caching tools that speed up rebuilds by caching compilation results
+    (lib.cmakeBool "GGML_CCACHE" false)
+
+    # Disables Microsoft's DirectML backend for GGML — a hardware-accelerated compute API on Windows
+    (lib.cmakeBool "GGML_DML" false)
+
+    # F16C provides a fast hardware instruction for converting between: float (32b) ↔ half (16b) FP
+    (lib.cmakeBool "GGML_F16C" true)
+
+    # FMA (Fused Multiply-Add) CPU instruction set combines a multiplication and addition into a single CPU instruction: a = a*b + c
+    (lib.cmakeBool "GGML_FMA" true)
+  ];
+
+  passthru.updateScript = nix-update-script {
+    attrPath = "llama-cpp-turboquant-amesianx";
+    extraArgs = [
+      "--version-regex"
+      "v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "LLaMA-CPP with TurboQuant KV cache compression";
+    homepage = "https://github.com/AmesianX/TurboQuant";
+    license = lib.licenses.mit;
+    mainProgram = "llama";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
