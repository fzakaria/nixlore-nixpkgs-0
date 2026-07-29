From: "yueyinqiu" <yueyinqiu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mihomo-manager-mihomo-mixin: init at 0.2.2
Date: Wed, 29 Jul 2026 14:28:46 +0000
Message-ID: <547105.patch.9a629d4700bc@nixpkgs.nixlore.dev>
In-Reply-To: <547105@nixpkgs.nixlore.dev>
References: <547105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547105/commits/9a629d4700bca001b6cff292ba0a16c73ac1bdef
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mi/mihomo-manager-mihomo-mixin/deps.nix   | 18 ++++++++++
 .../mihomo-manager-mihomo-mixin/package.nix   | 34 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/mi/mihomo-manager-mihomo-mixin/deps.nix
 create mode 100644 pkgs/by-name/mi/mihomo-manager-mihomo-mixin/package.nix

diff --git a/pkgs/by-name/mi/mihomo-manager-mihomo-mixin/deps.nix b/pkgs/by-name/mi/mihomo-manager-mihomo-mixin/deps.nix
new file mode 100644
index 000000000000..c88a08ca979a
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-manager-mihomo-mixin/deps.nix
@@ -0,0 +1,18 @@
+{ fetchNuGet }:
+[
+  (fetchNuGet {
+    pname = "Jint";
+    version = "4.9.2";
+    sha256 = "hQwVQLZdrwDwwLa7l07GOYmzHDaFiwKW5VIF7XviLR0=";
+  })
+  (fetchNuGet {
+    pname = "SharpYaml";
+    version = "3.7.1";
+    sha256 = "HXIOrvrhkxNCFjPunOOV/v+F2IVFDJeE5gk+4JPXy2M=";
+  })
+  (fetchNuGet {
+    pname = "acornima";
+    version = "1.6.2";
+    sha256 = "gDsCbrtcu6rfbEz10iYOOrnfwo1oeH3/HBYmWGeNPVs=";
+  })
+]
diff --git a/pkgs/by-name/mi/mihomo-manager-mihomo-mixin/package.nix b/pkgs/by-name/mi/mihomo-manager-mihomo-mixin/package.nix
new file mode 100644
index 000000000000..e506849c5cf0
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-manager-mihomo-mixin/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+  dotnetCorePackages,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "mihomo-manager-mihomo-mixin";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "MihomoManager";
+    repo = "MihomoManager.MihomoMixin";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-9+Dg6LRDmH7AE7J0yCM3kNcdiywUuJRwVS/f6DQPv8c=";
+  };
+
+  projectFile = "src/MihomoManager.MihomoMixin/MihomoManager.MihomoMixin.csproj";
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+
+  nugetDeps = ./deps.nix;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Mihomo configuration merge tool with merge, edit, and JS scripting actions";
+    homepage = "https://github.com/MihomoManager/MihomoManager.MihomoMixin";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yueyinqiu ];
+    mainProgram = "MihomoManager.MihomoMixin";
+  };
+})
