From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undertalemodcli: fix tests with non-English locales
Date: Sat, 14 Nov 2026 15:43:11 +0000
Message-ID: <588243.patch.ebc27c3beecf@nixpkgs.nixlore.dev>
In-Reply-To: <588243@nixpkgs.nixlore.dev>
References: <588243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588243/commits/ebc27c3beecf2eea740daeab1fc936ee3d950d8e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/un/undertalemodcli/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/un/undertalemodcli/package.nix b/pkgs/by-name/un/undertalemodcli/package.nix
index 25ff3baa77e8..18e477f0537b 100644
--- a/pkgs/by-name/un/undertalemodcli/package.nix
+++ b/pkgs/by-name/un/undertalemodcli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   dotnetCorePackages,
   buildDotnetModule,
@@ -23,6 +24,17 @@ buildDotnetModule rec {
     "UndertaleModLibTests"
     "Underanalyzer/UnderanalyzerTest"
   ];
+  # Some tests format doubles with the current culture, which on darwin comes
+  # from the builder's system locale when LANG is unset
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { LC_ALL = "en_US.UTF-8"; };
+  # vstest talks to its test host over a loopback socket
+  __darwinAllowLocalNetworking = true;
+  # __darwinAllowLocalNetworking does not cover IPv4-mapped IPv6 addresses
+  # See: https://github.com/NixOS/nix/pull/11270#issuecomment-3936740134
+  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--environment"
+    "DOTNET_SYSTEM_NET_DISABLEIPV6=1"
+  ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
