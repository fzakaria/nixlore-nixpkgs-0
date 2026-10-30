From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pscale: 0.293.0 -> 0.348.0
Date: Fri, 30 Oct 2026 18:42:45 +0000
Message-ID: <581076.patch.fe703eacfda5@nixpkgs.nixlore.dev>
In-Reply-To: <581076@nixpkgs.nixlore.dev>
References: <581076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581076/commits/fe703eacfda5d9665c03bd51cca0ae5828f0826a
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The importcmd tests added since 0.293.0 create a state directory under
$HOME, which is not writable in the sandbox. Give the check phase a
temporary HOME.

Changelog: https://github.com/planetscale/cli/releases/tag/v0.348.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ps/pscale/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/pscale/package.nix b/pkgs/by-name/ps/pscale/package.nix
index ada4f79bc2ce..60598e1890b7 100644
--- a/pkgs/by-name/ps/pscale/package.nix
+++ b/pkgs/by-name/ps/pscale/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pscale";
-  version = "0.293.0";
+  version = "0.348.0";
 
   src = fetchFromGitHub {
     owner = "planetscale";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eROK3Bqp72rhUTUUZZlIUbMLTNmjEUXw2TBSsNVLONQ=";
+    sha256 = "sha256-HNkw13EFAU7R9wXlGZKo3wt5Gpdy8QwwqqVpu1R2az8=";
   };
 
-  vendorHash = "sha256-IkqXij3i3nUCHfu36yS7e4+5PM6ZHmPuYbgVo7Uv0X8=";
+  vendorHash = "sha256-OWL5fC8Lb5cieig/DMNhOZjyGYibeSqgMaLp9VjRfNU=";
 
   ldflags = [
     "-s"
@@ -31,6 +31,11 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  # The importcmd tests write a state directory under $HOME.
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd pscale \
       --bash <($out/bin/pscale completion bash) \
