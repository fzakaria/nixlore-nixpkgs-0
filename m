From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-stack: remove unexpected test binary
Date: Sun, 22 Nov 2026 20:34:02 +0000
Message-ID: <591833.patch.6fa0e03e7123@nixpkgs.nixlore.dev>
In-Reply-To: <591833@nixpkgs.nixlore.dev>
References: <591833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591833/commits/6fa0e03e7123400f12eef63d71e216294c973519
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default installer for gh-stack installs a "test" binary.  This isn't
useful for end users, and can clash with the "test" binary that's
provided by coreutils and similar.
---
 pkgs/by-name/gh/gh-stack/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
index 9f233aaf553a..925f61dfe920 100644
--- a/pkgs/by-name/gh/gh-stack/package.nix
+++ b/pkgs/by-name/gh/gh-stack/package.nix
@@ -42,6 +42,14 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  # By default, a "test" binary is installed in the bin directory.  That
+  # doesn't seem to be useful for end users, and can conflict with the "test"
+  # binary that some applications expect to find on the PATH as provided by
+  # coreutils or similar.
+  fixupPhase = ''
+    rm "$out"/bin/test
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
