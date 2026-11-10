From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koji: fix build with system libgit2
Date: Tue, 10 Nov 2026 20:18:38 +0000
Message-ID: <586363.patch.806ac9d75699@nixpkgs.nixlore.dev>
In-Reply-To: <586363@nixpkgs.nixlore.dev>
References: <586363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586363/commits/806ac9d7569973ba830ea76dffdba2fa3ab80dc6
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koji/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ko/koji/package.nix b/pkgs/by-name/ko/koji/package.nix
index a447dd084512..c6c8fb15fc8e 100644
--- a/pkgs/by-name/ko/koji/package.nix
+++ b/pkgs/by-name/ko/koji/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   perl,
   udev,
+  libgit2,
   openssl,
   gitMinimal,
   writableTmpDirAsHomeHook,
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
