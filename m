From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/llama-cpp: add state and cache directory
Date: Thu, 05 Feb 2026 21:51:15 +0000
Message-ID: <487436.patch.97b35f642037@nixpkgs.nixlore.dev>
In-Reply-To: <487436@nixpkgs.nixlore.dev>
References: <487436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487436/commits/97b35f64203727331dc095664934070eef9e827d
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to allow automatic download from huggingface etc.

They are placed in LLAMA_CACHE which is now the cache directory.
---
 nixos/modules/services/misc/llama-cpp.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 65ed2880b0b2..df9538d5137c 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -77,6 +77,10 @@ in
       serviceConfig = {
         Type = "idle";
         KillSignal = "SIGINT";
+        StateDirectory = "llama-cpp";
+        CacheDirectory = "llama-cpp";
+        WorkingDirectory = "/var/lib/llama-cpp";
+        Environment = [ "LLAMA_CACHE=/var/cache/llama-cpp" ];
         ExecStart =
           let
             args = [
