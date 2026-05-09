From: "typechecks" <282957152+typechecks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anitui: init at 0.1.0
Date: Sat, 09 May 2026 17:17:46 +0000
Message-ID: <518442.patch.e007bd33eb67@nixpkgs.nixlore.dev>
In-Reply-To: <518442@nixpkgs.nixlore.dev>
References: <518442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518442/commits/e007bd33eb67ea961d3453c7bae5c09c45d27812
X-GitHub-Login: typechecks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a tui for browsing and streaming anime
---
 maintainers/maintainer-list.nix    |  6 +++++
 pkgs/by-name/an/anitui/package.nix | 36 ++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/an/anitui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a546da93b463..3e6fad7d0364 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28414,6 +28414,12 @@
     githubId = 1983821;
     name = "Eric Wolf";
   };
+  typechecks = {
+    email = "282957152+typechecks@users.noreply.github.com";
+    github = "typechecks";
+    githubId = 282957152;
+    name = "typechecks";
+  };
   u2x1 = {
     email = "u2x1@outlook.com";
     github = "u2x1";
diff --git a/pkgs/by-name/an/anitui/package.nix b/pkgs/by-name/an/anitui/package.nix
new file mode 100644
index 000000000000..f264080fb3a5
--- /dev/null
+++ b/pkgs/by-name/an/anitui/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "anitui";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "typechecks";
+    repo = "anitui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+
+  vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+
+  subPackages = [ "cmd/anitui" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/anitui/anitui/internal/tui.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "a tui for browsing and streaming anime";
+    homepage = "https://github.com/typechecks/anitui";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "anitui";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ typechecks ];
+  };
+})
