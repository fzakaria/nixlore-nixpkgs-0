From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-tools: do not compile packages for tests to then not run any at all
Date: Mon, 26 Oct 2026 15:51:38 +0000
Message-ID: <579287.patch.7e5364e5a6dd@nixpkgs.nixlore.dev>
In-Reply-To: <579287@nixpkgs.nixlore.dev>
References: <579287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579287/commits/7e5364e5a6dd69707bd8f9ff08c68b7a46f32fce
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-tools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ss/ssh-tools/package.nix b/pkgs/by-name/ss/ssh-tools/package.nix
index 28bc6cd628ea..b44874cfc1ab 100644
--- a/pkgs/by-name/ss/ssh-tools/package.nix
+++ b/pkgs/by-name/ss/ssh-tools/package.nix
@@ -25,6 +25,9 @@ buildGoModule (finalAttrs: {
     "cmd/go/ssh-sig"
   ];
 
+  # No Go test exist
+  doCheck = false;
+
   nativeBuildInputs = [ installShellFiles ];
 
   buildInputs = [
