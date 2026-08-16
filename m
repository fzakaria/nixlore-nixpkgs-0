From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fetchzip: provide expectDrvArgs
Date: Sun, 16 Aug 2026 08:06:50 +0000
Message-ID: <553251.patch.ddcc5f7afd67@nixpkgs.nixlore.dev>
In-Reply-To: <553251@nixpkgs.nixlore.dev>
References: <553251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553251/commits/ddcc5f7afd67cf10ea77a92a4cc8ee5fdd63067b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 4878ece47f76..67566836a635 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -15,6 +15,8 @@
 }:
 
 lib.extendMkDerivation {
+  calculateExpectDrvArgs = true;
+
   constructDrv = fetchurl;
 
   excludeDrvArgNames = [
