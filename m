From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lumen: init at 2.30.0
Date: Thu, 25 Jun 2026 20:08:58 +0000
Message-ID: <535385.patch.8344230bf478@nixpkgs.nixlore.dev>
In-Reply-To: <535385@nixpkgs.nixlore.dev>
References: <535385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535385/commits/8344230bf4780100efae632bf49fabc08c69f364
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent with kimi-k2.7-code
---
 pkgs/by-name/lu/lumen/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/lu/lumen/package.nix

diff --git a/pkgs/by-name/lu/lumen/package.nix b/pkgs/by-name/lu/lumen/package.nix
new file mode 100644
index 000000000000..c80a233f2a1c
--- /dev/null
+++ b/pkgs/by-name/lu/lumen/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lumen";
+  version = "2.30.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jnsahaj";
+    repo = "lumen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EoxMYlWHmuprjjhvj3GyCxGDIcT/d+JMda9j75pqs+k=";
+  };
+
+  cargoHash = "sha256-qTFRfy+Wutee5SbaMaqcYjXgr6xZKYYBIuyVA7jAGiY=";
+
+  strictDeps = true;
+
+  # use the non-vendored openssl
+  env.OPENSSL_NO_VENDOR = 1;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  # tests that require a git repository to run
+  checkFlags = [
+    "--skip=vcs::git::tests::test_get_merge_base_returns_ancestor"
+    "--skip=vcs::git::tests::test_working_copy_parent_ref_returns_head"
+  ];
+
+  meta = {
+    description = "A fast terminal diff viewer and code review TUI";
+    homepage = "https://github.com/jnsahaj/lumen";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "lumen";
+  };
+})
