From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golangci-lint: do not compile packages for tests to then not run any at all
Date: Mon, 26 Oct 2026 15:51:36 +0000
Message-ID: <579286.patch.30824a77c9ee@nixpkgs.nixlore.dev>
In-Reply-To: <579286@nixpkgs.nixlore.dev>
References: <579286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579286/commits/30824a77c9eea6546e6cba8a72fd5f5c8ab55e12
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golangci-lint/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
index b87d24af9679..9b74649161ca 100644
--- a/pkgs/by-name/go/golangci-lint/package.nix
+++ b/pkgs/by-name/go/golangci-lint/package.nix
@@ -27,6 +27,9 @@ buildGo127Module (finalAttrs: {
 
   subPackages = [ "cmd/golangci-lint" ];
 
+  # Tests exist, but not in the selected subPackages
+  doCheck = false;
+
   nativeBuildInputs = [ installShellFiles ];
 
   ldflags = [
