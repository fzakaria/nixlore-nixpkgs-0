From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audit: disable python on different cpu bits
Date: Mon, 13 Oct 2025 08:49:32 +0000
Message-ID: <451600.patch.dc53b6976a6b@nixpkgs.nixlore.dev>
In-Reply-To: <451600@nixpkgs.nixlore.dev>
References: <451600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451600/commits/dc53b6976a6b4e5e48a968f886cc5462df34651c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python wants the cpu to have the same bit size, otherwise the build
fails with `error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."`
---
 pkgs/by-name/au/audit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 215cda4ba459..7395ada94e13 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -16,7 +16,9 @@
   gnugrep,
   coreutils,
 
-  enablePython ? !stdenv.hostPlatform.isStatic,
+  enablePython ?
+    !stdenv.hostPlatform.isStatic
+    && stdenv.hostPlatform.parsed.cpu.bits == stdenv.buildPlatform.parsed.cpu.bits,
 
   # passthru
   nix-update-script,
