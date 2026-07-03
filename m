From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk-sync: init at 0.1.2
Date: Fri, 03 Jul 2026 20:31:50 +0000
Message-ID: <538225.patch.7bf1fe6add46@nixpkgs.nixlore.dev>
In-Reply-To: <538225@nixpkgs.nixlore.dev>
References: <538225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538225/commits/7bf1fe6add460b89ff48693050501239517ac7f8
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Add worktrunk-sync 0.1.2 as a Rust by-name package.
---
 pkgs/by-name/wo/worktrunk-sync/package.nix | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/wo/worktrunk-sync/package.nix

diff --git a/pkgs/by-name/wo/worktrunk-sync/package.nix b/pkgs/by-name/wo/worktrunk-sync/package.nix
new file mode 100644
index 000000000000..fe46cd91f2c8
--- /dev/null
+++ b/pkgs/by-name/wo/worktrunk-sync/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  makeWrapper,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "worktrunk-sync";
+  version = "0.1.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pablospe";
+    repo = "worktrunk-sync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LGxTzXF/AWNWajH8gygbSQVpIidbArUZRaokefeD7es=";
+  };
+
+  cargoHash = "sha256-iClMQtyDH6SPJSaHXzOsme4uAJCoLQA9QF8EUu/FQDM=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  postInstall = ''
+    wrapProgram $out/bin/wt-sync \
+      --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rebase stacked worktree branches in dependency order";
+    homepage = "https://github.com/pablospe/worktrunk-sync";
+    changelog = "https://github.com/pablospe/worktrunk-sync/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ steveej ];
+    mainProgram = "wt-sync";
+  };
+})
