From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] dms-greeter: rename to dux-greeter, 1.6.2 -> 2.0.0
Date: Wed, 21 Oct 2026 14:49:12 +0000
Message-ID: <576876.patch.3e39e52d27c8@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/3e39e52d27c83655a8c4516720a2089860d1c709
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dms-greeter/package.nix | 63 ------------------------
 pkgs/by-name/du/dux-greeter/package.nix | 64 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 65 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/dm/dms-greeter/package.nix
 create mode 100644 pkgs/by-name/du/dux-greeter/package.nix

diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
deleted file mode 100644
index 0476165616f1..000000000000
--- a/pkgs/by-name/dm/dms-greeter/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  nix-update-script,
-}:
-buildGoModule (finalAttrs: {
-  pname = "dms-greeter";
-  version = "1.6.2";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "AvengeMedia";
-    repo = "dank-greeter";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kON8+yjGeCwjvULWNoaHlPmC5OglqL+IejtVlzsvqv4=";
-    fetchSubmodules = true;
-  };
-
-  vendorHash = "sha256-Ort6y6BTKfuMRjDpTjY5tnCE5VAS4CItwo1U5dAvHpw=";
-
-  modRoot = "core";
-  subPackages = [ "cmd/dms-greeter" ];
-
-  tags = [ "withshell" ];
-
-  # Bakes the quickshell UI into the binary
-  preBuild = ''
-    make sync-shell
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${finalAttrs.version}"
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
-    installShellCompletion --cmd dms-greeter \
-      --bash <($out/bin/dms-greeter completion bash) \
-      --fish <($out/bin/dms-greeter completion fish) \
-      --zsh <($out/bin/dms-greeter completion zsh)
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Greetd-based greeter for the Dank Material Linux suite";
-    homepage = "https://github.com/AvengeMedia/dank-greeter";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ johnrtitor ];
-    teams = [ lib.teams.duxlabs ];
-    mainProgram = "dms-greeter";
-  };
-})
diff --git a/pkgs/by-name/du/dux-greeter/package.nix b/pkgs/by-name/du/dux-greeter/package.nix
new file mode 100644
index 000000000000..dba98f39be43
--- /dev/null
+++ b/pkgs/by-name/du/dux-greeter/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+buildGo127Module (finalAttrs: {
+  pname = "dux-greeter";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-greeter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iUEGxdMLPMrS9sHP0LEWRc5DzyUGZquP+Ds0Eyc1Ibc=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-gtzhwzCoIwIeRFO4k6EKSThkLrzG0LECkQVuMVQNn88=";
+
+  modRoot = "core";
+  subPackages = [ "cmd/dms-greeter" ];
+
+  tags = [ "withshell" ];
+
+  # Bakes the quickshell UI into the binary
+  preBuild = ''
+    make sync-shell
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd dms-greeter \
+      --bash <($out/bin/dms-greeter completion bash) \
+      --fish <($out/bin/dms-greeter completion fish) \
+      --zsh <($out/bin/dms-greeter completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Greetd-based greeter from Dux Labs";
+    homepage = "https://github.com/duxlabs-dev/dux-greeter";
+    changelog = "https://github.com/duxlabs-dev/dux-greeter/releases/tag/v${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johnrtitor ];
+    teams = [ lib.teams.duxlabs ];
+    mainProgram = "dms-greeter";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d5e8f838ee65..5661c7af5bb0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -731,6 +731,7 @@ mapAliases {
   dleyna-core = throw "'dleyna-core' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-server = throw "'dleyna-server' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
+  dms-greeter = warnAlias "'dms-greeter' has been renamed to 'dux-greeter'" dux-greeter; # Added 2026-10-20
   dms-shell = warnAlias "'dms-shell' has been renamed to 'dux-shell'" dux-shell; # Added 2026-10-20
   dnscrypt-proxy2 = throw "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'"; # Converted to throw 2025-10-27
   dnslink-std-go = throw "'dnslink-std-go' has been removed as it is broken, unmaintained, and upstream archived the project in July 2026"; # Added 2026-09-18
