From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuma: 2.12.3 -> 2.13.6
Date: Sun, 17 May 2026 11:07:10 +0000
Message-ID: <521224.patch.4a6121c4fd93@nixpkgs.nixlore.dev>
In-Reply-To: <521224@nixpkgs.nixlore.dev>
References: <521224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521224/commits/4a6121c4fd93b8a1936599902ba118ca17c58202
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kuma/default.nix        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
index a2d3ff4d459e..aa222b22873f 100644
--- a/pkgs/applications/networking/cluster/kuma/default.nix
+++ b/pkgs/applications/networking/cluster/kuma/default.nix
@@ -17,17 +17,21 @@
 
 buildGoModule rec {
   inherit pname;
-  version = "2.12.3";
+  version = "2.13.6";
   tags = lib.optionals enableGateway [ "gateway" ];
 
   src = fetchFromGitHub {
     owner = "kumahq";
     repo = "kuma";
-    tag = version;
-    hash = "sha256-C/q3fCcMMnqjXeoO/t/YOKHLq8HDNfF+x75nCcjwwvE=";
+    tag = "v${version}";
+    hash = "sha256-oA6yN369Ndkm4+B15RnFXPGRFVFhKwGRunMGHZ1DZKo=";
   };
 
-  vendorHash = "sha256-KgZYKopW+FOdwBIGxa2RLiEbefZ/1vAhcsWtcYhgdFs=";
+  vendorHash = "sha256-f8FBx4ODzJHk7CwRCZ7Ot/YUEGrLQVx/a22X1vWj3kQ=";
+
+  postPatch = ''
+    substituteInPlace go.mod --replace-fail "go 1.26.3" "go 1.26.2"
+  '';
 
   # no test files
   doCheck = false;
@@ -55,14 +59,14 @@ buildGoModule rec {
 
   ldflags =
     let
-      prefix = "github.com/kumahq/kuma/pkg/version";
+      prefix = "github.com/kumahq/kuma/v2/pkg/version";
     in
     [
       "-s"
       "-w"
       "-X ${prefix}.version=${version}"
-      "-X ${prefix}.gitTag=${version}"
-      "-X ${prefix}.gitCommit=${version}"
+      "-X ${prefix}.gitTag=v${version}"
+      "-X ${prefix}.gitCommit=v${version}"
       "-X ${prefix}.buildDate=${version}"
     ];
 
