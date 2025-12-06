From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-dnscollector: modernize
Date: Sat, 06 Dec 2025 14:07:54 +0000
Message-ID: <468433.patch.b85ac81b6948@nixpkgs.nixlore.dev>
In-Reply-To: <468433@nixpkgs.nixlore.dev>
References: <468433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468433/commits/b85ac81b694870b3b008cf3bdda6e0819151d4a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-dnscollector/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-dnscollector/package.nix b/pkgs/by-name/go/go-dnscollector/package.nix
index 997815307b9e..2aa1c845ba2a 100644
--- a/pkgs/by-name/go/go-dnscollector/package.nix
+++ b/pkgs/by-name/go/go-dnscollector/package.nix
@@ -11,8 +11,8 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "dmachard";
     repo = "go-dnscollector";
-    rev = "v${version}";
-    sha256 = "sha256-J6h/td5vCZwVruamZziIxRhAOdLdlv3Aupz9m0bExU4=";
+    tag = "v${version}";
+    hash = "sha256-J6h/td5vCZwVruamZziIxRhAOdLdlv3Aupz9m0bExU4=";
   };
 
   vendorHash = "sha256-BQLlEY9CJDwJRbzB5kflBwwxcWMLbaqgWUtz2p3CJsE=";
@@ -22,6 +22,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Ingesting, pipelining, and enhancing your DNS logs with usage indicators, security analysis, and additional metadata";
     homepage = "https://github.com/dmachard/go-dnscollector";
+    changelog = "https://github.com/dmachard/DNS-collector/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ shift ];
   };
