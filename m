From: "mmkaram" <mahdykaram@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prisma-language-server: init at 6.16.2
Date: Thu, 18 Sep 2025 14:34:44 +0000
Message-ID: <444038.patch.6e616015251a@nixpkgs.nixlore.dev>
In-Reply-To: <444038@nixpkgs.nixlore.dev>
References: <444038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444038/commits/6e616015251aef27732e4a324f4cdb6fe00f2c03
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prisma-language-server/package.nix     | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pr/prisma-language-server/package.nix

diff --git a/pkgs/by-name/pr/prisma-language-server/package.nix b/pkgs/by-name/pr/prisma-language-server/package.nix
new file mode 100644
index 000000000000..b7cb50fadb81
--- /dev/null
+++ b/pkgs/by-name/pr/prisma-language-server/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  pkg-config,
+  libsecret,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "prisma-language-server";
+  version = "6.16.2";
+
+  src = fetchFromGitHub {
+    owner = "prisma";
+    repo = "language-tools";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-UZP0pLcbMeaYI0ytOJ68l/ZEC9dBhohJZyTU99p+1QM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/language-server";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libsecret ];
+
+  npmDepsHash = "sha256-UAGz/qCYf+jsgCWqvR52mW6Ze3WWP9EHuE4k9wCbnH0=";
+
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  NODE_OPTIONS = "--openssl-legacy-provider";
+
+  meta = {
+    description = "Language server for Prisma";
+    homepage = "https://github.com/prisma/language-tools";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mmkaram ];
+    mainProgram = "prisma-language-server";
+  };
+})
