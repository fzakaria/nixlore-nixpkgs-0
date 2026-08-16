From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fetchurl: provide expectDrvArgs
Date: Sun, 16 Aug 2026 08:06:51 +0000
Message-ID: <553251.patch.05ba310d81fc@nixpkgs.nixlore.dev>
In-Reply-To: <553251@nixpkgs.nixlore.dev>
References: <553251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553251/commits/05ba310d81fc3f1a5f0954a1ed7fa31d3583655b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 8453c649a254..787363e911ec 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -126,6 +126,8 @@ let
 in
 
 lib.extendMkDerivation {
+  calculateExpectDrvArgs = true;
+
   constructDrv = stdenvNoCC.mkDerivation;
 
   excludeDrvArgNames = [
