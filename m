From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: enable strictDeps and structuredAttrs
Date: Mon, 03 Aug 2026 10:37:29 +0000
Message-ID: <548764.patch.645a2650325c@nixpkgs.nixlore.dev>
In-Reply-To: <548764@nixpkgs.nixlore.dev>
References: <548764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548764/commits/645a2650325c54f3ad27692773ce6bc0cbac678b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 3df1b2289934..48e960daf418 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -176,6 +176,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.linuxHeaders = linuxHeaders;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Efficient, small, quality libc implementation";
     homepage = "https://musl.libc.org/";
