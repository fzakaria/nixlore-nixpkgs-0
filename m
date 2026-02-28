From: "Ben Gubler" <me@bengubler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-pomodoro: init at 0.1.0
Date: Sat, 28 Feb 2026 21:06:48 +0000
Message-ID: <495307.patch.f74d9285d139@nixpkgs.nixlore.dev>
In-Reply-To: <495307@nixpkgs.nixlore.dev>
References: <495307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495307/commits/f74d9285d1396439d2e648e5de11114731f700e7
X-GitHub-Login: bgub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pomodoro timer applet for the COSMIC desktop.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 maintainers/maintainer-list.nix               |  6 +++
 .../co/cosmic-ext-applet-pomodoro/package.nix | 51 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-applet-pomodoro/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c304ebff9c23..a06bbabf14b1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3431,6 +3431,12 @@
     githubId = 1010174;
     name = "Ben Gamari";
   };
+  bgub = {
+    email = "nebrelbug@gmail.com";
+    github = "bgub";
+    githubId = 25597854;
+    name = "Ben Gubler";
+  };
   bhall = {
     email = "brendan.j.hall@bath.edu";
     github = "brendan-hall";
diff --git a/pkgs/by-name/co/cosmic-ext-applet-pomodoro/package.nix b/pkgs/by-name/co/cosmic-ext-applet-pomodoro/package.nix
new file mode 100644
index 000000000000..ac789b1c76e9
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-applet-pomodoro/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  libcosmicAppHook,
+  just,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-applet-pomodoro";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bgub";
+    repo = "cosmic-ext-applet-pomodoro";
+    tag = finalAttrs.version;
+    hash = "sha256-Ep0osOVon8DvhvQSHjAzYGrFBtEaqrVATOAnG4ujnYc=";
+  };
+
+  cargoHash = "sha256-ocELklj50LkRhXMF4igT6jIxOWPdY3Cr74CceB+0v24=";
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    just
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "bin-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-applet-pomodoro"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A pomodoro timer applet for the COSMIC desktop";
+    homepage = "https://github.com/bgub/cosmic-ext-applet-pomodoro";
+    changelog = "https://github.com/bgub/cosmic-ext-applet-pomodoro/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    mainProgram = "cosmic-ext-applet-pomodoro";
+    maintainers = with lib.maintainers; [ bgub ];
+    platforms = lib.platforms.linux;
+  };
+})
