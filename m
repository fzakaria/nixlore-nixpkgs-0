From: "Kayleb Barker" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsakura: init at 0.1.0
Date: Sun, 28 Jun 2026 18:20:49 +0000
Message-ID: <536394.patch.9c7b4e7377a5@nixpkgs.nixlore.dev>
In-Reply-To: <536394@nixpkgs.nixlore.dev>
References: <536394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536394/commits/9c7b4e7377a5c5b7935f63aed9305c9b178e88ae
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsakura/lock.json   |  0
 pkgs/by-name/ns/nsakura/package.nix | 32 +++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ns/nsakura/lock.json
 create mode 100644 pkgs/by-name/ns/nsakura/package.nix

diff --git a/pkgs/by-name/ns/nsakura/lock.json b/pkgs/by-name/ns/nsakura/lock.json
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/ns/nsakura/package.nix b/pkgs/by-name/ns/nsakura/package.nix
new file mode 100644
index 000000000000..dc6c5964784f
--- /dev/null
+++ b/pkgs/by-name/ns/nsakura/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildNimPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNimPackage (finalAttrs: {
+  pname = "nsakura";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "KornelHajto";
+    repo = "nsakura";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/PAcHS0Yxhwp76FlyQXvBmlcSvaOsLtBEbgAKmmASIg=";
+  };
+
+  #lockFile = ./lock.json;
+
+  passthru.updatescript = nix-update-script { };
+
+  nimFlags = [ "-d:NimblePkgVersion=${finalAttrs.version}" ];
+
+  meta = {
+    description = "Tui that generates a cherry blossom for screensaver";
+    homepage = "https://github.com/KornelHajto/nsakura";
+    changelog = "https://github.com/KornelHajto/nsakura/commits/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+  };
+})
