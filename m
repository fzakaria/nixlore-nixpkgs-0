From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] kdePackages.aerothemeplasma-libplasma: init at 6.7.4-unstable-2026-08-07
Date: Sat, 05 Sep 2026 10:45:42 +0000
Message-ID: <560156.patch.021ac894f9a8@nixpkgs.nixlore.dev>
In-Reply-To: <560156@nixpkgs.nixlore.dev>
References: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156/commits/021ac894f9a8c9b6c3d47bd918dc046fd3842767
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../aerothemeplasma-libplasma/default.nix     | 41 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/kde/third-party/aerothemeplasma-libplasma/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 59a8c96d37b8..a93798925be7 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -95,6 +95,7 @@ let
         aeroshell-uac-polkit-agent = self.callPackage ./third-party/aeroshell-uac-polkit-agent { };
         aerothemeplasma = self.callPackage ./third-party/aerothemeplasma { };
         aerothemeplasma-icons = self.callPackage ./third-party/aerothemeplasma-icons { };
+        aerothemeplasma-libplasma = self.callPackage ./third-party/aerothemeplasma-libplasma { };
         aerothemeplasma-sounds = self.callPackage ./third-party/aerothemeplasma-sounds { };
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
diff --git a/pkgs/kde/third-party/aerothemeplasma-libplasma/default.nix b/pkgs/kde/third-party/aerothemeplasma-libplasma/default.nix
new file mode 100644
index 000000000000..75c1439d3026
--- /dev/null
+++ b/pkgs/kde/third-party/aerothemeplasma-libplasma/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitLab,
+  libplasma,
+  nix-update-script,
+}:
+
+let
+  version = "6.7.4-unstable-2026-08-07";
+in
+(libplasma.overrideAttrs (old: {
+  pname = "aerothemeplasma-libplasma";
+  inherit version;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitgud.io";
+    owner = "aeroshell";
+    repo = "libplasma";
+    rev = "da45ff7247e42afec0fa84e32ca851bc8773378b";
+    hash = "sha256-ci/z9YaQxoYG70FUG9fCYi2zeepGMgHWO5AumdIE8Ck=";
+  };
+
+  # Stock release patches do not apply to the fork, so drop them
+  patches = [ ];
+
+  passthru = (old.passthru or { }) // {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch=Plasma/${lib.versions.majorMinor version}" ];
+    };
+  };
+
+  meta = old.meta // {
+    description = "Foundational libraries, components, and tools of the Plasma workspaces";
+    homepage = "https://gitgud.io/aeroshell/libplasma";
+    maintainers = with lib.maintainers; [ aaravrav ];
+    teams = [ ];
+    broken = lib.versions.majorMinor version != lib.versions.majorMinor libplasma.version;
+  };
+}))
