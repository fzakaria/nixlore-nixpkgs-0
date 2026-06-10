From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gob: init at 3.5.0
Date: Wed, 10 Jun 2026 17:29:46 +0000
Message-ID: <530438.patch.9c9f9a57a4e0@nixpkgs.nixlore.dev>
In-Reply-To: <530438@nixpkgs.nixlore.dev>
References: <530438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530438/commits/9c9f9a57a4e0c2dbc5afe81f15c62b06d176c9ce
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gob/package.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/go/gob/package.nix

diff --git a/pkgs/by-name/go/gob/package.nix b/pkgs/by-name/go/gob/package.nix
new file mode 100644
index 000000000000..de722b39f269
--- /dev/null
+++ b/pkgs/by-name/go/gob/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gob";
+  version = "3.5.0";
+
+  src = fetchFromGitHub {
+    owner = "juanibiapina";
+    repo = "gob";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YJdYfaa8AySfhTowVdMd4fWJa4oSxwtxJwoOX69tUkk=";
+  };
+
+  vendorHash = "sha256-5eqJDZ5EwLfcfIMe1lD5+0bkMG3OKy4ZBmqlsHdz27E=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/juanibiapina/gob/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # spins up an httptest server, which cannot bind a loopback socket in the darwin sandbox
+    "-skip=^TestLoggerDoesNotOutputToStderr$"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Process manager for AI agents and humans";
+    homepage = "https://github.com/juanibiapina/gob";
+    changelog = "https://github.com/juanibiapina/gob/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ilya-epifanov ];
+    mainProgram = "gob";
+  };
+})
