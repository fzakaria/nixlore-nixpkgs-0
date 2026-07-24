From: "Dageus" <jomouzio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] curd: init at 2.0.2
Date: Fri, 24 Jul 2026 14:58:54 +0000
Message-ID: <545259.patch.5c4c77e5d8fe@nixpkgs.nixlore.dev>
In-Reply-To: <545259@nixpkgs.nixlore.dev>
References: <545259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545259/commits/5c4c77e5d8fe8cb7d96a9818fd4548cae91cb059
X-GitHub-Login: Dageus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curd/package.nix | 67 ++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/cu/curd/package.nix

diff --git a/pkgs/by-name/cu/curd/package.nix b/pkgs/by-name/cu/curd/package.nix
new file mode 100644
index 000000000000..cc77fdbe86a3
--- /dev/null
+++ b/pkgs/by-name/cu/curd/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  mpv,
+  rofi,
+  ueberzugpp,
+  testers,
+  curd,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "curd";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Wraient";
+    repo = "curd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yuHWluuJMWBr4wVRa8yEphpkef0YZrSilpCybMRS6o4=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/curd" ];
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/curd \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          mpv
+          rofi
+          ueberzugpp
+        ]
+      }
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = curd;
+      command = ''
+        export HOME=$(mktemp -d)
+        curd -v
+      '';
+    };
+  };
+
+  meta = {
+    description = "Watch anime in CLI with AniList Tracking, MAL Integration and Discord RPC";
+    homepage = "https://github.com/Wraient/curd";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dageus ];
+    mainProgram = "curd";
+    platforms = lib.platforms.unix;
+  };
+})
