From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handlr: fix build with shared-mime-info 2.5
Date: Fri, 02 Oct 2026 10:15:59 +0000
Message-ID: <569391.patch.6354703c95ad@nixpkgs.nixlore.dev>
In-Reply-To: <569391@nixpkgs.nixlore.dev>
References: <569391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569391/commits/6354703c95ad34754a1c05f4c2e70021b850bdb8
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handlr/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ha/handlr/package.nix b/pkgs/by-name/ha/handlr/package.nix
index 2c4cd6dba005..282b2ad0a1d1 100644
--- a/pkgs/by-name/ha/handlr/package.nix
+++ b/pkgs/by-name/ha/handlr/package.nix
@@ -32,6 +32,12 @@ rustPlatform.buildRustPackage {
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
+  # shared-mime-info 2.5 aliased application/x-shellscript to text/x-shellscript
+  postPatch = ''
+    substituteInPlace src/common/mime_types.rs \
+      --replace-fail '"application/x-shellscript"' '"text/x-shellscript"'
+  '';
+
   postInstall = ''
     installShellCompletion \
       --zsh  completions/_handlr \
