From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rubash: init at 1.5.1
Date: Mon, 23 Nov 2026 22:22:32 +0000
Message-ID: <592305.patch.f2034330ccce@nixpkgs.nixlore.dev>
In-Reply-To: <592305@nixpkgs.nixlore.dev>
References: <592305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592305/commits/f2034330ccce3f463d9febf6c3b1efe541ba0e20
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubash/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ru/rubash/package.nix

diff --git a/pkgs/by-name/ru/rubash/package.nix b/pkgs/by-name/ru/rubash/package.nix
new file mode 100644
index 000000000000..df2b3ed40090
--- /dev/null
+++ b/pkgs/by-name/ru/rubash/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rubash";
+  version = "1.5.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "unixwin";
+    repo = "rubash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xsPCBoTdrVylbP5i+sQGh39WaImu+4ee0aSFzzxbCoI=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-FZ4yiWJJpkWecsprCvIE+pFla9WOddYRHpqjGHWw+KQ=";
+
+  doCheck = false; # Tests are running too slow.
+
+  passthru = {
+    shellPath = "/bin/rubash";
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Rust GNU Bash compatible shell engine with no POSIX emulation layer";
+    homepage = "https://github.com/unixwin/rubash";
+    changelog = "https://github.com/unixwin/rubash/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+    mainProgram = "rubash";
+  };
+})
