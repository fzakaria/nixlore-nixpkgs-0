From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metal-cli: drop
Date: Wed, 04 Nov 2026 00:16:18 +0000
Message-ID: <582914.patch.9f2579190d79@nixpkgs.nixlore.dev>
In-Reply-To: <582914@nixpkgs.nixlore.dev>
References: <582914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582914/commits/9f2579190d796643b761c065507f60b2e77163fc
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/equinix/metal-cli) was
archived on 4 September 2026.

The [Equinix Metal](https://docs.equinix.com/goodbye-metal/) service was
sunset.
---
 pkgs/by-name/me/metal-cli/package.nix | 54 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/me/metal-cli/package.nix

diff --git a/pkgs/by-name/me/metal-cli/package.nix b/pkgs/by-name/me/metal-cli/package.nix
deleted file mode 100644
index 159e413645af..000000000000
--- a/pkgs/by-name/me/metal-cli/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  versionCheckHook,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "metal-cli";
-  version = "0.26.1";
-
-  src = fetchFromGitHub {
-    owner = "equinix";
-    repo = "metal-cli";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-o2CXcwGowmQ4/BBXZXbR0uJ0AOARj2KbKhhtlRr7qpM=";
-  };
-
-  vendorHash = "sha256-oAghUkEhOkpCfRkDF+/Tfo45ihbXJabRkk7J3ghP36I=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/equinix/metal-cli/cmd.Version=${finalAttrs.version}"
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd metal \
-      --bash <($out/bin/metal completion bash) \
-      --fish <($out/bin/metal completion fish) \
-      --zsh <($out/bin/metal completion zsh)
-  '';
-
-  doCheck = false;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgram = "${placeholder "out"}/bin/metal";
-
-  meta = {
-    description = "Official Equinix Metal CLI";
-    homepage = "https://github.com/equinix/metal-cli/";
-    changelog = "https://github.com/equinix/metal-cli/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "metal";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ca3dc5ade6ae..7457d5464905 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1806,6 +1806,7 @@ mapAliases {
   melonDS = warnAlias "'melonDS' has been renamed to 'melonds'" melonds; # Added 2026-02-08
   meshlab-unstable = throw "meshlab-unstable has been removed, as it was behind meshlab"; # Added 2025-09-21
   metaBuildEnv = throw "'metaBuildEnv' has been removed, due to it being ancient unmaintained software"; # Added 2026-02-11
+  metal-cli = throw "'metal-cli' has been removed as the upstream is archvied and Equinix Metal is EOL"; # Added 2026-11-04
   meteo = throw "'meteo' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   metersLv2 = warnAlias "'metersLv2' has been renamed to 'meters-lv2'" meters-lv2; # Added 2026-02-08
   mhddfs = throw "'mhddfs' has been removed because upstream marked it as unmaintained on 2015-03-17. Consider using 'mergerfs' as potential alternative"; # Added 2026-05-31
