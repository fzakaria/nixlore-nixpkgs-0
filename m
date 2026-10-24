From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upterm: 0.29.0 -> 0.41.1
Date: Sat, 24 Oct 2026 03:19:18 +0000
Message-ID: <578147.patch.acf003ab5b0a@nixpkgs.nixlore.dev>
In-Reply-To: <578147@nixpkgs.nixlore.dev>
References: <578147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578147/commits/acf003ab5b0a96dc47b444e003dc715dca988054
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.uptermd` tests were always failing in #568678. I cannot rebase change
requests created by merge bot, so re-creating it here

* diff: https://github.com/owenthereal/upterm/compare/v0.22.0...v0.41.1
* changelog: https://github.com/owenthereal/upterm/releases/tag/v0.41.1
* minor tweaks to module (rev -> tag)

Supersedes: #568678
---
 pkgs/by-name/up/upterm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/up/upterm/package.nix b/pkgs/by-name/up/upterm/package.nix
index 79ab98ed9afa..725194b9d30d 100644
--- a/pkgs/by-name/up/upterm/package.nix
+++ b/pkgs/by-name/up/upterm/package.nix
@@ -12,23 +12,23 @@
 
 buildGoModule (finalAttrs: {
   pname = "upterm";
-  version = "0.29.0";
+  version = "0.41.1";
 
   src = fetchFromGitHub {
     owner = "owenthereal";
     repo = "upterm";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Dnfbmvt4IsW+DDfqTZXf4bz6L9byhQfzBLHQbFy+ZpQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XDD7qC7TBfNUz7QQnQI+p1CddrzUWXR7mokXEcRBr28=";
   };
 
+  vendorHash = "sha256-/or+hvaOm6WLJGBt+49g5QBZLZuXGYQGKbwTudCIq2I=";
+
   ldflags = [
     "-s"
     "-w"
     "-X github.com/owenthereal/upterm/internal/version.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-GI8EnQAuzQmpYgGCr2FgfbTyIDkLdMgyvBDOfllqthk=";
-
   subPackages = [
     "cmd/upterm"
     "cmd/uptermd"
