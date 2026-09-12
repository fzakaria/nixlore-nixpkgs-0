From: "Mikhail Makeev" <mihail.makeev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alphai-tui: init at 0.36.0
Date: Sat, 12 Sep 2026 06:35:52 +0000
Message-ID: <562488.patch.3a9a2fb9d22c@nixpkgs.nixlore.dev>
In-Reply-To: <562488@nixpkgs.nixlore.dev>
References: <562488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562488/commits/3a9a2fb9d22c9a5575e016815c7d698c0c5e6198
X-GitHub-Login: makeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bloomberg-style stock dashboard for the terminal (Rust/ratatui): live quotes and candlestick charts next to AI-scored news, SEC Form 4 insider filings and earnings reads.

https://github.com/makeev/alphai-tui

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/al/alphai-tui/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/al/alphai-tui/package.nix

diff --git a/pkgs/by-name/al/alphai-tui/package.nix b/pkgs/by-name/al/alphai-tui/package.nix
new file mode 100644
index 000000000000..8e38cb7a05af
--- /dev/null
+++ b/pkgs/by-name/al/alphai-tui/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cacert,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "alphai-tui";
+  version = "0.36.0";
+
+  src = fetchFromGitHub {
+    owner = "makeev";
+    repo = "alphai-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jN26sc9R0OWhH5HBBTvJAhLrU/XCR0kXP/bU1lwp7Iw=";
+  };
+
+  cargoHash = "sha256-eph3o5/grdFHP7cE78kGVooKhSbhsAjVm/s2hn1bfc4=";
+
+  __structuredAttrs = true;
+
+  # The tests build HTTP clients, which load the system CA certificates, and
+  # bind mock servers on localhost.
+  __darwinAllowLocalNetworking = true;
+
+  preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bloomberg-style stock dashboard for the terminal";
+    longDescription = ''
+      alphai-tui is a stock dashboard for the terminal built on ratatui. It
+      shows live quotes and candlestick charts from Yahoo Finance (no API key
+      needed), Finnhub, Alpaca or Tiingo next to AI-scored news, SEC Form 4
+      insider filings and earnings reads from the AlphAI API.
+    '';
+    homepage = "https://github.com/makeev/alphai-tui";
+    changelog = "https://github.com/makeev/alphai-tui/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ makeev ];
+    mainProgram = "alphai-tui";
+  };
+})
