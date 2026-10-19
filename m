From: "Jonas Dedden" <jonas.dedden@blackforestlabs.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubelogin: 0.2.14 -> 0.2.21
Date: Mon, 19 Oct 2026 13:12:20 +0000
Message-ID: <575995.patch.3fc2664a10d8@nixpkgs.nixlore.dev>
In-Reply-To: <575995@nixpkgs.nixlore.dev>
References: <575995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575995/commits/3fc2664a10d8a9ac5ffd450b9c2c4e9e293b2982
X-GitHub-Login: jonasdedden-bfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ku/kubelogin/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubelogin/package.nix b/pkgs/by-name/ku/kubelogin/package.nix
index 80fecbc5ed36..a9e3b1200c68 100644
--- a/pkgs/by-name/ku/kubelogin/package.nix
+++ b/pkgs/by-name/ku/kubelogin/package.nix
@@ -10,20 +10,23 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubelogin";
-  version = "0.2.14";
+  version = "0.2.21";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "kubelogin";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-s9W5wvA4L0Qbn5vimLU03oqx10XqCybE3YvC9gV3y7A=";
+    hash = "sha256-sZMFx8rv3SFEqfETtLm6WCVeGN4ia41egJwXLC8e/fI=";
   };
 
   patches = [
     ./disable-nix-incompatible-test.patch
   ];
 
-  vendorHash = "sha256-CWgvbN8NnroSVqfKF8UG6kXqVWrQ0TmKwri1f218K+M=";
+  vendorHash = "sha256-S5seDNIrtjt+MOJ2C8tVCEWy7FpDP8qjb9MTFMrkEJ0=";
+
+  # hack/changelog-generator is a separate Go module since 0.2.15
+  subPackages = [ "." ];
 
   ldflags = [
     "-X main.gitTag=v${finalAttrs.version}"
