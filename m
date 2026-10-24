From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] navidrome-unwrapped: Fix when there are no plugins
Date: Sat, 24 Oct 2026 02:14:27 +0000
Message-ID: <578132.patch.389a2d4ad276@nixpkgs.nixlore.dev>
In-Reply-To: <578132@nixpkgs.nixlore.dev>
References: <578132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578132/commits/389a2d4ad2767023f2765fd601648eb8141443e7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
index 6abcb24e785d..20a58ee008f4 100644
--- a/pkgs/by-name/na/navidrome-unwrapped/package.nix
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -88,6 +88,11 @@ buildGo127Module (finalAttrs: {
     "sqlite_fts5"
   ];
 
+  # Required for navidrome without any plugins to launch
+  postInstall = ''
+    mkdir -p "$out/share/plugins"
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
