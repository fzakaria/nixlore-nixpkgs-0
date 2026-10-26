From: "JohnSmith-dink" <184856902+JohnSmith-dink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kaltsit-cursors: enable strictDeps and structured attributes
Date: Mon, 26 Oct 2026 04:56:46 +0000
Message-ID: <579084.patch.30336013d5a4@nixpkgs.nixlore.dev>
In-Reply-To: <579084@nixpkgs.nixlore.dev>
References: <579084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579084/commits/30336013d5a4bc6c8c6a602082d6d2876fcc87bc
X-GitHub-Login: JohnSmith-dink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Satisfy the nixpkgs-vet requirements for new packages (NPV-164 and NPV-166). The sandbox build still passes all 28 tests with native libXcursor checks.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ka/kaltsit-cursors/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kaltsit-cursors/package.nix b/pkgs/by-name/ka/kaltsit-cursors/package.nix
index 38fd7938e1a5..b3edcf31a056 100644
--- a/pkgs/by-name/ka/kaltsit-cursors/package.nix
+++ b/pkgs/by-name/ka/kaltsit-cursors/package.nix
@@ -10,6 +10,9 @@ stdenvNoCC.mkDerivation {
   pname = "kaltsit-cursors";
   version = "1.0.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "JohnSmith-dink";
     repo = "kaltsit-cursors";
