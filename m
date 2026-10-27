From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/78] python3Packages.vllm: add hipfile for ROCm 10
Date: Tue, 27 Oct 2026 04:27:20 +0000
Message-ID: <579527.patch.2cdf91ea55a1@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/2cdf91ea55a176b6b79e8db10eecded30fac9cc8
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vLLM's CMakeLists.txt runs find_package(Torch), and torch 2.14's
LoadHIP.cmake requires hipfile from ROCm 7.14 on, so configuring
against ROCm 10.1 failed with "Could not find a package configuration
file provided by hipfile". vLLM lists its ROCm libraries itself
rather than taking them from torch's cxxdev, so add hipfile there.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/vllm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 8b14479fa0c3..0290fc05f443 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -520,6 +520,8 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       rocshmem
       rocm-smi
       hipsparselt
+      # torch's LoadHIP requires hipfile from ROCm 7.14 on
+      hipfile
     ]
   )
   ++ lib.optionals stdenv.cc.isClang [
