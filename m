From: "jolheiser" <git@jolheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mazanoke: init at 1.1.5
Date: Thu, 12 Jun 2025 02:55:14 +0000
Message-ID: <416021.patch.20c3d6fe7c15@nixpkgs.nixlore.dev>
In-Reply-To: <416021@nixpkgs.nixlore.dev>
References: <416021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416021/commits/20c3d6fe7c15bc39dec4f05c8d6195643dffd5e5
X-GitHub-Login: jolheiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jolheiser <git@jolheiser.com>
---
 pkgs/by-name/ma/mazanoke/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ma/mazanoke/package.nix

diff --git a/pkgs/by-name/ma/mazanoke/package.nix b/pkgs/by-name/ma/mazanoke/package.nix
new file mode 100644
index 000000000000..f5e99deb712c
--- /dev/null
+++ b/pkgs/by-name/ma/mazanoke/package.nix
@@ -0,0 +1,33 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenvNoCC,
+}:
+let
+  version = "1.1.5";
+in
+stdenvNoCC.mkDerivation {
+  inherit version;
+  pname = "mazanoke";
+  src = fetchFromGitHub {
+    owner = "civilblur";
+    repo = "mazanoke";
+    tag = "v${version}";
+    hash = "sha256-B/AF4diMNxN94BzpZP/C+K8kNj9q+4SDKWa/qd4LrVU=";
+  };
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/mazanoke
+    cp ./index.html ./favicon.ico ./manifest.json ./service-worker.js $out/share/mazanoke
+    cp -r ./assets $out/share/mazanoke/assets
+
+    runHook postBuild
+  '';
+  meta = {
+    homepage = "https://MAZANOKE.com";
+    description = "Self-hosted local image optimizer that runs in your browser";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ jolheiser ];
+  };
+}
