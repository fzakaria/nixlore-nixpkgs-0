From: "Crispy" <junkstuff7489@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] surge-downloader: init at 0.7.5
Date: Thu, 02 Apr 2026 03:17:14 +0000
Message-ID: <505892.patch.1fce24e4051b@nixpkgs.nixlore.dev>
In-Reply-To: <505892@nixpkgs.nixlore.dev>
References: <505892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505892/commits/1fce24e4051b032a37b67aa6c0a64b299d8db181
X-GitHub-Login: crispyfires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-downloader/package.nix | 44 ++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/su/surge-downloader/package.nix

diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
new file mode 100644
index 000000000000..4c4023206eb9
--- /dev/null
+++ b/pkgs/by-name/su/surge-downloader/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "surge-downloader";
+  version = "0.7.5";
+
+  src = fetchFromGitHub {
+    owner = "surge-downloader";
+    repo = "surge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zI2eCVvj+u16mQstdL9yY0eVSj2YIGRGHlmsbRHoPXA=";
+  };
+
+  vendorHash = "sha256-zaQPmtzGfdj959Mi0Zt1R097XkZFbtJspcYry4SkpEg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/surge-downloader/surge/cmd.Version=${finalAttrs.version}"
+    "-X=github.com/surge-downloader/surge/cmd.BuildTime=1970-01-01T00:00:00Z"
+  ];
+
+  # Workaround for a test that requires the root path /homeless-shelter to be writeable
+  postPatch = ''
+    substituteInPlace internal/utils/debug_test.go \
+    --replace-fail 'logsDir := config.GetLogsDir()' 'logsDir := config.GetLogsDir(); if v := os.Getenv("TMPDIR"); v != "" { logsDir = filepath.Join(v, "surge-logs") }'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Blazing fast TUI download manager built in Go for power users";
+    homepage = "https://github.com/surge-downloader/surge";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ crispyfires ];
+    mainProgram = "surge";
+  };
+})
