From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] w3m: split man output
Date: Wed, 21 Jan 2026 11:01:43 +0000
Message-ID: <482244.patch.4273705e8ba1@nixpkgs.nixlore.dev>
In-Reply-To: <482244@nixpkgs.nixlore.dev>
References: <482244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482244/commits/4273705e8ba1d39d3b9ee8571b89ba7f0a9d2170
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 73e82859bf63..cee39f32cdbc 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -115,6 +115,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace ./configure --replace /usr /no-such-path
   '';
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   enableParallelBuilding = false;
 
   passthru.tests.version = testers.testVersion {
