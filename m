From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mango-lsp: init at 0.1.0
Date: Wed, 15 Jul 2026 10:30:52 +0000
Message-ID: <542187.patch.de5d8815ec8c@nixpkgs.nixlore.dev>
In-Reply-To: <542187@nixpkgs.nixlore.dev>
References: <542187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542187/commits/de5d8815ec8c1b6bd0daec138ac2b9a9135a1da6
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango-lsp/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ma/mango-lsp/package.nix

diff --git a/pkgs/by-name/ma/mango-lsp/package.nix b/pkgs/by-name/ma/mango-lsp/package.nix
new file mode 100644
index 000000000000..936925e0ccae
--- /dev/null
+++ b/pkgs/by-name/ma/mango-lsp/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mango-lsp";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ernestoCruz05";
+    repo = "mangolsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uyUZddpGZodNwgP0trwggKejIjGuLkMK3q45qrZyBsg=";
+  };
+
+  postPatch = ''
+    rm -rf vendor
+  '';
+
+  vendorHash = "sha256-ojp/l2cc64wimABFH13tonHr5fmvzd4c81PsPCBRG0I=";
+
+  subPackages = [ "cmd/mangolsp" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server for mango (mangowm) config files";
+    homepage = "https://github.com/ernestoCruz05/mangolsp";
+    changelog = "https://github.com/ernestoCruz05/mangolsp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yvnth ];
+    mainProgram = "mangolsp";
+    platforms = lib.platforms.linux;
+  };
+})
