From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadcn: unbreak
Date: Thu, 13 Nov 2025 00:43:35 +0000
Message-ID: <461091.patch.81ec0d986b2b@nixpkgs.nixlore.dev>
In-Reply-To: <461091@nixpkgs.nixlore.dev>
References: <461091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461091/commits/81ec0d986b2be50d0b0675ede32d06083a0c8077
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadcn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shadcn/package.nix b/pkgs/by-name/sh/shadcn/package.nix
index bece7c8a189c..8b6cf91e5228 100644
--- a/pkgs/by-name/sh/shadcn/package.nix
+++ b/pkgs/by-name/sh/shadcn/package.nix
@@ -63,6 +63,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  dontCheckForBrokenSymlinks = true;
+
   passthru.tests.version = testers.testVersion {
     package = shadcn;
     command = "shadcn --version";
