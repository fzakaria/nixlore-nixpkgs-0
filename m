From: "chengjilai" <chengjilai@sjtu.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lx: init at 0.40.2
Date: Fri, 07 Aug 2026 13:51:44 +0000
Message-ID: <550184.patch.00a5a6d122b7@nixpkgs.nixlore.dev>
In-Reply-To: <550184@nixpkgs.nixlore.dev>
References: <550184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550184/commits/00a5a6d122b7eea53ceeb80962ee465086080ff9
X-GitHub-Login: chengjilai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  6 +++++
 pkgs/by-name/lx/lx/package.nix  | 48 +++++++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/lx/lx/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 57ee4ba93897..68c533613654 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4962,6 +4962,12 @@
     githubId = 33503784;
     name = "Yucheng Zhang";
   };
+  chengjilai = {
+    email = "chengjilai@sjtu.edu.cn";
+    github = "chengjilai";
+    githubId = 191971401;
+    name = "Jilai Cheng";
+  };
   cheriimoya = {
     email = "github@hausch.xyz";
     github = "cheriimoya";
diff --git a/pkgs/by-name/lx/lx/package.nix b/pkgs/by-name/lx/lx/package.nix
new file mode 100644
index 000000000000..5b8c9adf16be
--- /dev/null
+++ b/pkgs/by-name/lx/lx/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+  libgpg-error,
+  gpgme,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lx";
+  version = "0.40.2";
+
+  src = fetchFromGitHub {
+    owner = "lumen-oss";
+    repo = "lux";
+    rev = "v${version}";
+    hash = "sha256-UOvVH/YnKI04is88FJpB04PG0umG/4ejSPhvALpv7tA=";
+  };
+
+  cargoHash = "sha256-RmWFFrHgb4EPwfJHCP4kbBKyLCNdSvKOfj5TaJLacSM=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    libgpg-error
+    gpgme
+  ];
+
+  env = {
+    # openssl-sys must use the system OpenSSL, not build its vendored copy
+    # (which fails in the nixpkgs build sandbox).
+    OPENSSL_NO_VENDOR = 1;
+  };
+
+  # Unit tests require network access (they download Lua from lua.org at
+  # test time), which is unavailable in the build sandbox.
+  doCheck = false;
+
+  meta = {
+    description = "A luxurious package manager for Lua";
+    homepage = "https://lux.lumen-labs.org";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ chengjilai ];
+    mainProgram = "lx";
+  };
+}
