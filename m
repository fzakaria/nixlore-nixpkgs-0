From: "germanphoneguy" <germanTECH@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] van: init at 0.8.5
Date: Tue, 23 Jun 2026 15:01:03 +0000
Message-ID: <534618.patch.4571e47d4f21@nixpkgs.nixlore.dev>
In-Reply-To: <534618@nixpkgs.nixlore.dev>
References: <534618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534618/commits/4571e47d4f2111b5f85c1d3c54bccb2dbbbf95eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  6 +++++
 pkgs/by-name/va/van/package.nix | 40 +++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/va/van/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 26d7e7fa77b5..7a5a26ce27d4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9821,6 +9821,12 @@
     githubId = 67984144;
     name = "Gerhard Schwanzer";
   };
+  germanphoneguy = {
+    email = "germanTECH@web.de";
+    github = "germanphoneguy";
+    githubId = 249116663;
+    name = "germanphoneguy";
+  };
   gernotfeichter = {
     email = "gernotfeichter@gmail.com";
     github = "gernotfeichter";
diff --git a/pkgs/by-name/va/van/package.nix b/pkgs/by-name/va/van/package.nix
new file mode 100644
index 000000000000..d150cf7e4051
--- /dev/null
+++ b/pkgs/by-name/va/van/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "van";
+  version = "0.8.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "germanphoneguy";
+    repo = "van";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xguz5jS4uln4BMKSgQMHKztSKpyNoMQqL+psDPPJO60=";
+  };
+
+  cargoHash = "sha256-KaMr6LEZMBZM2dFydW63ubd3ZqN+/SK+p56LeKXELPA=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = {
+    description = "Simple rust code editor with advanced vim-like features";
+    homepage = "https://github.com/germanphoneguy/van";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ germanphoneguy ];
+    mainProgram = "van";
+    platforms = lib.platforms.linux;
+  };
+})
