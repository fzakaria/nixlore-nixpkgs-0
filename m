From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sso-cli: only add getent to nativeCheckInputs on Linux
Date: Fri, 16 Oct 2026 02:58:13 +0000
Message-ID: <574682.patch.54ef73950503@nixpkgs.nixlore.dev>
In-Reply-To: <574682@nixpkgs.nixlore.dev>
References: <574682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574682/commits/54ef73950503e7bad297c029fb40e9d7b8ab0e4b
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sso-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sso-cli/package.nix b/pkgs/by-name/aw/aws-sso-cli/package.nix
index 686cb69780ce..f7687b13fdbc 100644
--- a/pkgs/by-name/aw/aws-sso-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sso-cli/package.nix
@@ -43,9 +43,9 @@ buildGoModule (finalAttrs: {
   '';
 
   nativeCheckInputs = [
-    getent
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ getent ];
 
   preCheck = ''
     mkdir -p "$HOME/.config/aws-sso"
