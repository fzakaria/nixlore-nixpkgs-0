From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/84] ghidra-delinker-extension: fix build on aarch64-darwin
Date: Mon, 19 Oct 2026 11:50:52 +0000
Message-ID: <575970.patch.89aec6e40d75@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/89aec6e40d75e8d8734639e40840f3c7e66303e1
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gradle client could not connect to its single-use daemon: the
daemon binds to 127.0.0.1, but the Nix darwin sandbox denies connect()
to 127.0.0.1 on hosts where "localhost" resolves to ::1 first. Since
Nix replaced the interface-based loopback filters
`(allow network* (local ip) (local tcp) (local udp))` with
`(allow network* (remote ip "localhost:*"))`, the only permitted
loopback address in that filter is ::1, and literal IPs like
"127.0.0.1:*" are rejected by the sandbox compiler with "host must be
* or localhost in network address".

The extension is affected because its mitmCache causes the Gradle
setup hook to pass JVM system properties on the command line, which
makes Gradle fork a single-use daemon that the client must reach over
loopback TCP.

Fix it by appending an interface-based loopback allowance to the
sandbox profile on Darwin via the sandboxProfile derivation attribute:

    (allow network* (local ip))

Linux builds are unaffected and keep an empty sandbox profile.

Assisted-by: OpenCode (GLM-5.3-Flash)
---
 .../extensions/ghidra-delinker-extension/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
index 14484df45efb..990ec9f3dac1 100644
--- a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
@@ -1,6 +1,7 @@
 {
   callPackage,
   lib,
+  stdenv,
   ghidra,
   gradle,
   fetchFromGitHub,
@@ -37,6 +38,17 @@ ghidra.buildGhidraExtension (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # Work around a Nix darwin sandbox regression: the default profile only
+  # allows outbound connections to `(remote ip "localhost:*")`, which on
+  # some hosts resolves to ::1 only, so connect() to 127.0.0.1 is denied
+  # (and literal IPs like "127.0.0.1:*" are rejected by the sandbox
+  # compiler). The Gradle client needs to connect to its daemon, which
+  # binds to 127.0.0.1. Restore the interface-based loopback allowance
+  # that Nix used before.
+  sandboxProfile = lib.optionalString stdenv.buildPlatform.isDarwin ''
+    (allow network* (local ip))
+  '';
+
   mitmCache = gradle.fetchDeps {
     pkg = finalAttrs.finalPackage;
     data = ./deps.json;
