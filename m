From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] audit: point ausearch to correct auditctl path
Date: Fri, 19 Sep 2025 09:04:05 +0000
Message-ID: <444275.patch.8ba4115c7ca0@nixpkgs.nixlore.dev>
In-Reply-To: <444275@nixpkgs.nixlore.dev>
References: <444275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444275/commits/8ba4115c7ca0f7b89463cc982b46c7cda87eb65a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 617d1f30f6d0..704b5bbffdb1 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -116,7 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     substituteInPlace $bin/bin/augenrules \
-      --replace-fail "/sbin/auditctl" "$bin/bin/auditctl" \
+      --replace-fail "/sbin/auditctl -R" "$bin/bin/auditctl -R" \
+      --replace-fail "auditctl -s" "$bin/bin/auditctl -s" \
       --replace-fail "/bin/ls" "ls"
     wrapProgram $bin/bin/augenrules \
       --prefix PATH : ${
