From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] dankcalendar: rename to dux-calendar, 1.6.1 -> 2.0.0
Date: Wed, 21 Oct 2026 14:49:13 +0000
Message-ID: <576876.patch.829224c9225c@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/829224c9225c585dd12694f997a698ee51a30a8e
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dankcalendar/package.nix | 78 ------------------------
 pkgs/by-name/du/dux-calendar/package.nix | 78 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 79 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/by-name/da/dankcalendar/package.nix
 create mode 100644 pkgs/by-name/du/dux-calendar/package.nix

diff --git a/pkgs/by-name/da/dankcalendar/package.nix b/pkgs/by-name/da/dankcalendar/package.nix
deleted file mode 100644
index fb56d4b51461..000000000000
--- a/pkgs/by-name/da/dankcalendar/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  nix-update-script,
-  stdenv,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "dankcalendar";
-  version = "1.6.1";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "AvengeMedia";
-    repo = "dankcalendar";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-Gaa6FkFLuX4g2oivHypbs6f8zf9wRWny5sAIndNDj7A=";
-  };
-
-  modRoot = "core";
-
-  vendorHash = "sha256-sCGKtWWOzARUz+whX6tDfWTYb8jIGO3o4fhndMGCm9c=";
-
-  subPackages = [ "cmd/dcal" ];
-
-  # Embeds the quickshell UI into the binary, as upstream's Makefile does for
-  # releases. Untagged builds carry no UI and require an external shell dir.
-  tags = [ "withshell" ];
-
-  postPatch = ''
-    make -C core sync-shell
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${finalAttrs.version}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    install -Dm644 $src/assets/com.danklinux.dankcalendar.desktop \
-      $out/share/applications/com.danklinux.dankcalendar.desktop
-    install -Dm644 $src/assets/com.danklinux.dankcalendar.svg \
-      $out/share/icons/hicolor/scalable/apps/com.danklinux.dankcalendar.svg
-
-    install -Dm644 $src/assets/systemd/dcal.service \
-      $out/lib/systemd/user/dcal.service
-    substituteInPlace $out/lib/systemd/user/dcal.service \
-      --replace-fail /usr/bin/dcal $out/bin/dcal
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd dcal \
-      --bash <($out/bin/dcal completion bash) \
-      --fish <($out/bin/dcal completion fish) \
-      --zsh <($out/bin/dcal completion zsh)
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Local, Google, Microsoft, and CalDAV calendars for the dank desktop";
-    homepage = "https://github.com/AvengeMedia/dankcalendar";
-    changelog = "https://github.com/AvengeMedia/dankcalendar/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.th1nkk1d ];
-    teams = [ lib.teams.duxlabs ];
-    mainProgram = "dcal";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/du/dux-calendar/package.nix b/pkgs/by-name/du/dux-calendar/package.nix
new file mode 100644
index 000000000000..7fb8c6619e7f
--- /dev/null
+++ b/pkgs/by-name/du/dux-calendar/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  stdenv,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "dux-calendar";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-calendar";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-a+9wcGGdyTfffUXO/bHfxll8uQfTQ97LeNZuz9kXFNk=";
+  };
+
+  modRoot = "core";
+
+  vendorHash = "sha256-fsrxRMdOG+XfAHBnnhtOsP/8tRl7vyHhT9mPUiozqQ8=";
+
+  subPackages = [ "cmd/dcal" ];
+
+  # Embeds the quickshell UI into the binary, as upstream's Makefile does for
+  # releases. Untagged builds carry no UI and require an external shell dir.
+  tags = [ "withshell" ];
+
+  postPatch = ''
+    make -C core sync-shell
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    install -Dm644 $src/assets/dev.duxlabs.calendar.desktop \
+      $out/share/applications/dev.duxlabs.calendar.desktop
+    install -Dm644 $src/assets/dev.duxlabs.calendar.svg \
+      $out/share/icons/hicolor/scalable/apps/dev.duxlabs.calendar.svg
+
+    install -Dm644 $src/assets/systemd/dcal.service \
+      $out/lib/systemd/user/dcal.service
+    substituteInPlace $out/lib/systemd/user/dcal.service \
+      --replace-fail /usr/bin/dcal $out/bin/dcal
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dcal \
+      --bash <($out/bin/dcal completion bash) \
+      --fish <($out/bin/dcal completion fish) \
+      --zsh <($out/bin/dcal completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Local, Google, Microsoft, and CalDAV calendars from Dux Labs";
+    homepage = "https://github.com/duxlabs-dev/dux-calendar";
+    changelog = "https://github.com/duxlabs-dev/dux-calendar/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.th1nkk1d ];
+    teams = [ lib.teams.duxlabs ];
+    mainProgram = "dcal";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5661c7af5bb0..d2ce11205f2f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -698,6 +698,7 @@ mapAliases {
   cyber = throw "cyber has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
   daed = throw "daed has been removed, as it has been unmaintained and archived upstream"; # Added 2026-09-24
   dale = throw "dale has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
+  dankcalendar = warnAlias "'dankcalendar' has been renamed to 'dux-calendar'" dux-calendar; # Added 2026-10-20
   daq = throw "'daq' has been removed as it is unmaintained and broken. Snort2 has also been removed, which depended on this"; # Added 2025-05-21
   darkly-qt5 = throw "'darkly-qt' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   daytona-bin = throw "'daytona-bin' has been removed, as it was unmaintained in nixpkgs"; # Added 2025-07-21
