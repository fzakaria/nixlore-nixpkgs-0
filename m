From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr-sync: init at 0.4
Date: Sun, 26 Oct 2025 10:29:46 +0000
Message-ID: <455778.patch.97d53a34aed4@nixpkgs.nixlore.dev>
In-Reply-To: <455778@nixpkgs.nixlore.dev>
References: <455778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455778/commits/97d53a34aed469c2f6e546229be91e52c2e4c573
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazarr-sync/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ba/bazarr-sync/package.nix

diff --git a/pkgs/by-name/ba/bazarr-sync/package.nix b/pkgs/by-name/ba/bazarr-sync/package.nix
new file mode 100644
index 000000000000..203f2a05d90f
--- /dev/null
+++ b/pkgs/by-name/ba/bazarr-sync/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "bazarr-sync";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "ajmandourah";
+    repo = "bazarr-sync";
+    rev = "v${version}";
+    hash = "sha256-WyZmuXq0LVyT/6zpIfWyC+i6KIKGVryC1kaCNiQtG64=";
+  };
+
+  vendorHash = "sha256-0K5uBgJ4/QXGd17iNuenB6nXiY2DZn5PIs1jdd10sCs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bulk sync your subtitles via Bazarr";
+    homepage = "https://github.com/ajmandourah/bazarr-sync";
+    # fix once upstream has a LICENSE
+    # https://github.com/ajmandourah/bazarr-sync/issues/15
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ eyjhb ];
+    mainProgram = "bazarr-sync";
+  };
+}
