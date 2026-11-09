From: =?utf-8?q?Henrik_Sj=C3=B6strand?= <henrik@sjostrand.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jix: enable structured attributes
Date: Mon, 09 Nov 2026 09:47:05 +0000
Message-ID: <585345.patch.387bcae2dd74@nixpkgs.nixlore.dev>
In-Reply-To: <585345@nixpkgs.nixlore.dev>
References: <585345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585345/commits/387bcae2dd749271fe392e52bf85d65238ce25b8
X-GitHub-Login: hencjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable structured attributes for the new package, as required by nixpkgs-vet (NPV-166). The sandboxed package build, compatibility tests and local nixpkgs-vet check pass.

Assisted-by: OpenAI Codex (gpt-6.1-sol)
---
 pkgs/by-name/ji/jix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ji/jix/package.nix b/pkgs/by-name/ji/jix/package.nix
index 0d99fe9767aa..259b6d79d64e 100644
--- a/pkgs/by-name/ji/jix/package.nix
+++ b/pkgs/by-name/ji/jix/package.nix
@@ -20,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jix";
   version = "0.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "hencjo";
     repo = "jix";
