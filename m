From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] meson: use system=cygwin for cygwin cross
Date: Tue, 30 Sep 2025 16:23:41 +0000
Message-ID: <447520.patch.0703769cfcef@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/0703769cfcefb3a6f8ac2a8a06b90b03e46d7990
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/lib/meson.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
index e6ae12392eec..535344d177cf 100644
--- a/pkgs/build-support/lib/meson.nix
+++ b/pkgs/build-support/lib/meson.nix
@@ -24,7 +24,9 @@ let
     needs_exe_wrapper = ${boolToString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)}
 
     [host_machine]
-    system = '${stdenv.targetPlatform.parsed.kernel.name}'
+    system = '${
+      if stdenv.targetPlatform.isCygwin then "cygwin" else stdenv.targetPlatform.parsed.kernel.name
+    }'
     cpu_family = '${cpuFamily stdenv.targetPlatform}'
     cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
     endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
