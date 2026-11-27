From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpf-check: fix darwin build
Date: Fri, 27 Nov 2026 08:26:26 +0000
Message-ID: <594013.patch.170db3e8e935@nixpkgs.nixlore.dev>
In-Reply-To: <594013@nixpkgs.nixlore.dev>
References: <594013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594013/commits/170db3e8e935647d2d285ee3097cca62939501de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpf-check/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpf-check/package.nix b/pkgs/by-name/mp/mpf-check/package.nix
index 932a8ac84397..d216c4a88e92 100644
--- a/pkgs/by-name/mp/mpf-check/package.nix
+++ b/pkgs/by-name/mp/mpf-check/package.nix
@@ -40,6 +40,8 @@ buildDotnetModule (finalAttrs: {
   dotnetFlags = [
     "-p:TargetFramework=net10.0"
     "-p:TreatWarningsAsErrors=false"
+    "-p:PublishSingleFile=false"
+    "-p:PublishSelfContained=false"
   ];
 
   # vstest can't bind IPv6 loopback in the darwin sandbox
