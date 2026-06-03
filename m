From: "ranidspace" <dev@ranid.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ryubing: add strictDeps and __structuredAttrs
Date: Wed, 03 Jun 2026 19:34:18 +0000
Message-ID: <527708.patch.b268c7e2cead@nixpkgs.nixlore.dev>
In-Reply-To: <527708@nixpkgs.nixlore.dev>
References: <527708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527708/commits/b268c7e2cead59629a67e43f258dd8338964145a
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryubing/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 7f548cb6cace..b45d9e6565d7 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -48,6 +48,9 @@ buildDotnetModule {
     ./remove-unused-glfw.patch
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       wrapGAppsHook3
