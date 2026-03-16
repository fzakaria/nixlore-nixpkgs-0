From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitleaks: remove $out/bin/config
Date: Mon, 16 Mar 2026 18:24:02 +0000
Message-ID: <500477.patch.2affe0d81f21@nixpkgs.nixlore.dev>
In-Reply-To: <500477@nixpkgs.nixlore.dev>
References: <500477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500477/commits/2affe0d81f2106ff09f6a1ffeb70960f97111073
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmd/generate/config/main.go is an internal tool
---
 pkgs/by-name/gi/gitleaks/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix
index 865eec358be7..7f34fe401c88 100644
--- a/pkgs/by-name/gi/gitleaks/package.nix
+++ b/pkgs/by-name/gi/gitleaks/package.nix
@@ -28,6 +28,10 @@ buildGoModule rec {
     "-X=github.com/zricethezav/gitleaks/v${lib.versions.major version}/version.Version=${version}"
   ];
 
+  subPackages = [
+    "."
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     versionCheckHook
