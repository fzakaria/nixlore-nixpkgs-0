From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] epifaster: init at 1.0
Date: Sun, 31 May 2026 19:17:42 +0000
Message-ID: <526465.patch.e74083f6e0ab@nixpkgs.nixlore.dev>
In-Reply-To: <526465@nixpkgs.nixlore.dev>
References: <526465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526465/commits/e74083f6e0ab86ab94e67d20f70d67409b5cf005
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epifaster/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ep/epifaster/package.nix

diff --git a/pkgs/by-name/ep/epifaster/package.nix b/pkgs/by-name/ep/epifaster/package.nix
new file mode 100644
index 000000000000..1afd46f44d5d
--- /dev/null
+++ b/pkgs/by-name/ep/epifaster/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "epifaster";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "EpiSDK";
+    repo = "EpiFaster";
+    rev = "v${version}";
+    hash = "sha256-klTqsW6pzrlxoRhh/4DoVtMYEOkt62Hu+o4SKobJAV4=";
+  };
+
+  cargoHash = "sha256-LoSEGRgS/AuGk2KCEZKqDskPm083Jj59OtBShvBWxtQ=";
+
+  postPatch = ''
+    substituteInPlace src/main.rs \
+      --replace '".local/lib/epiclang/plugins"' '"${placeholder "out"}/lib/epiclang/plugins"'
+  '';
+
+  postInstall = ''
+    if ls $src/plugins/*.so 2>/dev/null; then
+      mkdir -p $out/lib/epifaster/plugins
+      cp $src/plugins/*.so $out/lib/epifaster/plugins/
+    fi
+  '';
+
+  meta = {
+    description = "Rewrite and optimization of Epiclang, ~57% faster";
+    homepage = "https://github.com/EpiSDK/EpiFaster";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lukas-sgx ];
+    mainProgram = "epiclang";
+    platforms = lib.platforms.all;
+  };
+}
