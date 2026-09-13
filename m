From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap_ng: disable tests on static
Date: Sun, 13 Sep 2026 07:45:29 +0000
Message-ID: <562812.patch.18219b32ad56@nixpkgs.nixlore.dev>
In-Reply-To: <562812@nixpkgs.nixlore.dev>
References: <562812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562812/commits/18219b32ad562755274e15f7c1797391931c3e30
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap_ng/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index cda180fb5d72..c9aaca668faa 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -86,7 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   # assumption: build machine runs linux kernel 5.0 or newer
   # see https://github.com/stevegrubb/libcap-ng?tab=readme-ov-file#note-to-distributions
-  doCheck = true;
+  # disabled on static due to symbol collision in test file compilation
+  # see https://github.com/stevegrubb/libcap-ng/issues/85
+  doCheck = !stdenv.hostPlatform.isStatic;
 
   pythonImportsCheck = [
     "capng"
