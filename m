From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] fetchgit: provide expectDrvArgs
Date: Sun, 16 Aug 2026 08:06:52 +0000
Message-ID: <553251.patch.c72cc9c8b91a@nixpkgs.nixlore.dev>
In-Reply-To: <553251@nixpkgs.nixlore.dev>
References: <553251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553251/commits/c72cc9c8b91ab541d9f45a76936dbe2a8de9c467
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 990e6c6f9889..94364dded2f3 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -40,6 +40,8 @@ in
 
 lib.makeOverridable (
   lib.extendMkDerivation {
+    calculateExpectDrvArgs = true;
+
     constructDrv = stdenvNoCC.mkDerivation;
 
     excludeDrvArgNames = [
