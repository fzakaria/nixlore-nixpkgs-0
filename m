From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-seccomp-bpf-hook: modernize package expression
Date: Wed, 02 Sep 2026 15:36:33 +0000
Message-ID: <559189.patch.2ac7f4e8b757@nixpkgs.nixlore.dev>
In-Reply-To: <559189@nixpkgs.nixlore.dev>
References: <559189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559189/commits/2ac7f4e8b7575b3cbdcffaf403240fadca3b4520
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `tag` instead of `rev` in fetchFromGitHub
- Use `hash` instead of `sha256`
- Use `--replace-fail` instead of deprecated `--replace`

Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
---
 pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix b/pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix
index 8fec18ab6576..f2a60a508d56 100644
--- a/pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix
+++ b/pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix
@@ -15,8 +15,8 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "containers";
     repo = "oci-seccomp-bpf-hook";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-seizupkZHWCPsnPMiLlEZrw1cPQNsfsGxYg2S9ZGBbw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-seizupkZHWCPsnPMiLlEZrw1cPQNsfsGxYg2S9ZGBbw=";
   };
   vendorHash = null;
 
@@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
   '';
 
   postBuild = ''
-    substituteInPlace oci-seccomp-bpf-hook.json --replace HOOK_BIN_DIR "$out/bin"
+    substituteInPlace oci-seccomp-bpf-hook.json --replace-fail HOOK_BIN_DIR "$out/bin"
   '';
 
   installPhase = ''
