From: "Adam Colwell" <adam@colwell.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] larksuite: enable strictDeps and structured attrs
Date: Fri, 20 Feb 2026 06:28:45 +0000
Message-ID: <492376.patch.08d03995143f@nixpkgs.nixlore.dev>
In-Reply-To: <492376@nixpkgs.nixlore.dev>
References: <492376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376/commits/08d03995143f352ba8e7b897cf14f43352f2ed4d
X-GitHub-Login: adamcolwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/larksuite/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/larksuite/package.nix b/pkgs/by-name/la/larksuite/package.nix
index 5a7ee19bf52c..c0c46dbccbfd 100644
--- a/pkgs/by-name/la/larksuite/package.nix
+++ b/pkgs/by-name/la/larksuite/package.nix
@@ -132,6 +132,8 @@ let
 in
 stdenv.mkDerivation {
   inherit pname version;
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src =
     sources.${stdenv.hostPlatform.system}
