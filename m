From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitMinimal: disable yet another flaky test
Date: Thu, 16 Jul 2026 12:26:11 +0000
Message-ID: <542558.patch.5fabda3b95f9@nixpkgs.nixlore.dev>
In-Reply-To: <542558@nixpkgs.nixlore.dev>
References: <542558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542558/commits/5fabda3b95f983409bd2c230d73c3ba6a3e2dad9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index bda0344badb9..00206a115abf 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -533,6 +533,8 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t1301-shared-repo
     # /build/git-2.44.0/contrib/completion/git-completion.bash: line 452: compgen: command not found
     disable_test t9902-completion
+    # Fails in CI under heavy load: Dubious, test returned 1 (wstat 256, 0x100)
+    disable_test t0050-filesystem.sh
   ''
   + lib.optionalString (!sendEmailSupport) ''
     # Disable sendmail tests
