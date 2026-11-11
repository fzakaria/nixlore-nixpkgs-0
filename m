From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dashboard-icons: init at 0-unstable-2026-11-08
Date: Wed, 11 Nov 2026 16:21:01 +0000
Message-ID: <586796.patch.423bdf1a38fd@nixpkgs.nixlore.dev>
In-Reply-To: <586796@nixpkgs.nixlore.dev>
References: <586796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586796/commits/423bdf1a38fd1b29dcb62f60f0df69ab705a823a
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (glm-5.3)
---
 pkgs/by-name/da/dashboard-icons/package.nix | 55 +++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/da/dashboard-icons/package.nix

diff --git a/pkgs/by-name/da/dashboard-icons/package.nix b/pkgs/by-name/da/dashboard-icons/package.nix
new file mode 100644
index 000000000000..dc81d0e3b676
--- /dev/null
+++ b/pkgs/by-name/da/dashboard-icons/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+# Pure asset package: upstream publishes no releases/tags, main is the
+# source of truth and is updated frequently, so this tracks a pinned commit
+# with an unstable date version.
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dashboard-icons";
+  version = "0-unstable-2026-11-08";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "homarr-labs";
+    repo = "dashboard-icons";
+    rev = "d767d7327db7f8ebd3715b552523f61889eea41c";
+    hash = "sha256-cfhHffmJ0P/AaHYpLgkzj5NfhrbI4xEeYKhLMAMvL/c=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    # png/svg/webp icon sets + metadata.json (tag/color index used by
+    # consumers); LICENSE is shipped alongside the assets it covers, since
+    # the icon directories are typically served verbatim by dashboards.
+    mkdir -p $out/share/dashboard-icons
+    cp -r png svg webp metadata.json $out/share/dashboard-icons/
+    install -Dm644 LICENSE $out/share/dashboard-icons/LICENSE
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Source of uniquely designed icons for self-hosted dashboards";
+    longDescription = ''
+      Community-maintained icon library (3,400+ curated icons) used across
+      the self-hosted dashboard ecosystem: Homarr, Homepage, Dashy and
+      others. Icons are provided in png, svg and webp, plus metadata.json
+      with tags and brand colors for search UIs.
+    '';
+    homepage = "https://github.com/homarr-labs/dashboard-icons";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ luochen1990 ];
+    platforms = lib.platforms.all;
+  };
+})
