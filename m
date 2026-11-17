From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: add support for native windows configuration
Date: Tue, 17 Nov 2026 19:05:55 +0000
Message-ID: <589616.patch.47426e05e1ea@nixpkgs.nixlore.dev>
In-Reply-To: <589616@nixpkgs.nixlore.dev>
References: <589616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589616/commits/47426e05e1eabacf8507ecaf0150da00040b50e2
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index e2a921322408..fd471ccccd83 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -156,6 +156,12 @@ let
                 toString stdenv.hostPlatform.parsed.cpu.bits
               )
             }"
+          else if stdenv.hostPlatform.isWindows then
+            "./Configure VC-WIN${
+              lib.optionalString (stdenv.hostPlatform.parsed.cpu.bits != 32) (
+                toString stdenv.hostPlatform.parsed.cpu.bits
+              )
+            }"
           else if stdenv.hostPlatform.isLinux then
             if stdenv.hostPlatform.isx86_64 then
               "./Configure linux-x86_64"
