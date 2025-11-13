From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcld: fix build on Linux
Date: Thu, 13 Nov 2025 11:55:48 +0000
Message-ID: <461217.patch.f48f44fd84d6@nixpkgs.nixlore.dev>
In-Reply-To: <461217@nixpkgs.nixlore.dev>
References: <461217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461217/commits/f48f44fd84d6d3caf454e2fb31eac1509cc3230c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcld/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
index eb093842494b..00f2f57b38c1 100644
--- a/pkgs/by-name/tc/tcld/package.nix
+++ b/pkgs/by-name/tc/tcld/package.nix
@@ -46,9 +46,10 @@ buildGoModule (finalAttrs: {
   # FIXME: Remove after https://github.com/temporalio/tcld/pull/447 lands.
   patches = [ ./compgen.patch ];
 
-  # NOTE: Some tests appear to require (local only?) network access, which
-  # doesn't work in the sandbox.
-  __darwinAllowLocalNetworking = true;
+  checkFlags = [
+    # This test appears to require network access and does not work in the sandbox.
+    "-skip=^TestFxDependencyInjection$"
+  ];
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
