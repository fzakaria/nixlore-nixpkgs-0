From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] undertalemodcli: drop redundant dotnetTestFlags
Date: Mon, 23 Nov 2026 08:54:22 +0000
Message-ID: <592026.patch.c610ac966712@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026/commits/c610ac966712c8cb25e7a89af52e79492b5e6919
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/undertalemodcli/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/un/undertalemodcli/package.nix b/pkgs/by-name/un/undertalemodcli/package.nix
index 18e477f0537b..fb9d32e5b36e 100644
--- a/pkgs/by-name/un/undertalemodcli/package.nix
+++ b/pkgs/by-name/un/undertalemodcli/package.nix
@@ -29,12 +29,6 @@ buildDotnetModule rec {
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { LC_ALL = "en_US.UTF-8"; };
   # vstest talks to its test host over a loopback socket
   __darwinAllowLocalNetworking = true;
-  # __darwinAllowLocalNetworking does not cover IPv4-mapped IPv6 addresses
-  # See: https://github.com/NixOS/nix/pull/11270#issuecomment-3936740134
-  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--environment"
-    "DOTNET_SYSTEM_NET_DISABLEIPV6=1"
-  ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
