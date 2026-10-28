From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] silverbullet-cli: drop
Date: Wed, 28 Oct 2026 22:31:00 +0000
Message-ID: <580259.patch.bafff28fea6c@nixpkgs.nixlore.dev>
In-Reply-To: <580259@nixpkgs.nixlore.dev>
References: <580259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580259/commits/bafff28fea6c8008dafea90f94da8afd7d3d68e3
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet-cli/package.nix | 49 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/si/silverbullet-cli/package.nix

diff --git a/pkgs/by-name/si/silverbullet-cli/package.nix b/pkgs/by-name/si/silverbullet-cli/package.nix
deleted file mode 100644
index ecf6dde3ef90..000000000000
--- a/pkgs/by-name/si/silverbullet-cli/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-buildGoModule (finalAttrs: {
-  pname = "silverbullet-cli";
-  version = "2.6.1";
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "silverbulletmd";
-    repo = "silverbullet";
-    tag = finalAttrs.version;
-    hash = "sha256-vHRLOYsFsQjpDu3mlbJxWq+P07JnHdO54myFb2Rm18s=";
-  };
-
-  vendorHash = "sha256-SvMPyJbSVrj+lwXrNh2WEYNI41oqlzchFxCtXvIl4/4=";
-  subPackages = [ "cmd/cli" ];
-
-  env.CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-X main.version=${finalAttrs.version}"
-  ];
-
-  postInstall = ''
-    mv $out/bin/cli $out/bin/silverbullet-cli
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "version";
-  doInstallCheck = true;
-
-  meta = {
-    changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/website/CHANGELOG.md";
-    description = "CLI for SilverBullet, an open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";
-    homepage = "https://silverbullet.md";
-    downloadPage = "https://github.com/silverbulletmd/silverbullet";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      aorith
-      gleber
-    ];
-    mainProgram = "silverbullet-cli";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e305356d650..3bc175f443ef 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2464,6 +2464,7 @@ mapAliases {
   signal-desktop-bin = throw "'signal-desktop-bin' has been replaced by 'signal-desktop' which is built from source"; # Added 2026-03-02
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
   silver-searcher = throw "'silver-searcher' has been removed as it has seen no development since 2020 and is stuck on the obsolete pcre library. Consider using 'silver-searcher-ng', which is a fork with support for PCRE2.";
+  silverbullet-cli = lib.warnOnInstantiate "'silverbullet-cli' has been merged with 'silverbullet'. This package is now redundant." silverbullet; # Added 2026-10-28
   simple64-netplay-server = gopher64-netplay-server; # Added 2026-08-01
   simple-mtpfs = throw "'simple-mtpfs has been removed because it is unmaintained upstream.'"; # Added 2026-07-30
   simpleBluez = warnAlias "'simpleBluez' has been renamed to 'simplebluez'" simplebluez; # Added 2026-02-18
