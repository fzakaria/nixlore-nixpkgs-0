From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] typedb-console: init at 3.13.0
Date: Sat, 19 Sep 2026 23:13:07 +0000
Message-ID: <565068.patch.5ea0bafb2f4d@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/5ea0bafb2f4d819e2b623f88eb9db4773fcf58aa
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command-line client for TypeDB. Ships the Console binary only; loader
and typeql-check stay out of scope. Carries a one-line Cargo.lock
refresh (driver 3.12.0 -> 3.12.3, matching the manifests) until a
release tag ships a current lock.
---
 pkgs/by-name/typedb-console/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/typedb-console/package.nix

diff --git a/pkgs/by-name/typedb-console/package.nix b/pkgs/by-name/typedb-console/package.nix
new file mode 100644
index 000000000000..19875dc64f87
--- /dev/null
+++ b/pkgs/by-name/typedb-console/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchgit,
+  testers,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "typedb-console";
+  version = "3.13.0";
+
+  # fetchgit (not fetchFromGitHub): the repo's .gitattributes forces CRLF
+  # line endings on *.bat in GitHub-generated tarballs, which would change
+  # the nar hash depending on archive generation. A pinned-rev clone is
+  # byte-stable.
+  src = fetchgit {
+    url = "https://github.com/typedb/typedb-tools.git";
+    rev = "27547be8e39021dffd84c393185f4efcd049074c";
+    hash = "sha256-WOp5yKCK2hayW6NPKdJNLx+o+IiBBKAkR94AGdDbTCk=";
+  };
+
+  cargoHash = "sha256-G0+g5NJ6SJo3N5rsTVu7KQfCDQoz9NfENN4jeWH2MJI=";
+
+  # Upstream console-3.13.0 tag ships a Cargo.lock pinning typedb-driver
+  # 3.12.0 while the manifests require 3.12.3, so --locked resolution fails
+  # on the pristine tag. This is the same one-line refresh as upstream PR
+  # <typedb-tools lock refresh>; drop it once a release tag carries a
+  # current lock.
+  postPatch = ''
+    substituteInPlace Cargo.lock \
+      --replace-fail 'git+https://github.com/typedb/typedb-driver?tag=3.12.0#39db6731ba004c8c959cdb3b69a0f05a10793235' \
+      'git+https://github.com/typedb/typedb-driver?tag=3.12.3#f487d961884010ff305d4395c41e80fa620251c6'
+  '';
+
+  # This package ships the Console only (the task's "client"): the sibling
+  # loader and typeql-check binaries stay in their own future packages.
+  postInstall = ''
+    rm -f $out/bin/typedb-loader $out/bin/typeql-check
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "typedb-console --version";
+    version = finalAttrs.version;
+  };
+
+  meta = {
+    description = "Command-line client (Console) for TypeDB";
+    homepage = "https://typedb.com";
+    license = lib.licenses.mpl20;
+    mainProgram = "typedb-console";
+    maintainers = with lib.maintainers; [ caniko ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
