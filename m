From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurial: restore Rust extensions after pyproject switch
Date: Sat, 05 Dec 2026 00:34:31 +0000
Message-ID: <597733.patch.ace4bd150424@nixpkgs.nixlore.dev>
In-Reply-To: <597733@nixpkgs.nixlore.dev>
References: <597733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597733/commits/ace4bd1504244becd71f0a715466f36f887f3bb4
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit f6c6885 switched pyproject to true, which replaced the Makefile
build with the pypa build hook, which ignores makeFlags.
That caused the "PURE=--rust" flag to be ignored and the Rust exts to
be silently dropped, falling back to the C ones.

Fixed by passing the flag through pypaBuildFlags instead, mirroring the
build target of mercurial's Makefile.
---
 pkgs/by-name/me/mercurial/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index ca98f39e2887..248f20189a01 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -91,7 +91,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     zstd
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional rustSupport "PURE=--rust";
+  pypaBuildFlags = lib.optional rustSupport "--config-setting=--global-option=--rust";
 
   postInstall =
     (lib.optionalString guiSupport ''
