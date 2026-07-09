From: "Johannes Jeising" <jeising@magazino.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wtp: init at 2.10.3
Date: Thu, 09 Jul 2026 10:45:05 +0000
Message-ID: <539946.patch.09009d3835d3@nixpkgs.nixlore.dev>
In-Reply-To: <539946@nixpkgs.nixlore.dev>
References: <539946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539946/commits/09009d3835d36a996e3a25576b026534e2cb782f
X-GitHub-Login: jsqu4re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtp/package.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/wt/wtp/package.nix

diff --git a/pkgs/by-name/wt/wtp/package.nix b/pkgs/by-name/wt/wtp/package.nix
new file mode 100644
index 000000000000..fff9d6fe39b8
--- /dev/null
+++ b/pkgs/by-name/wt/wtp/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "wtp";
+  version = "2.10.3";
+
+  src = fetchFromGitHub {
+    owner = "satococoa";
+    repo = "wtp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KgayKjH4iHi7LgWwk2Laba33bMVZdbiMQgSmqBSTfZ0=";
+  };
+
+  vendorHash = "sha256-zsSNo1MQgpvH3ZSd3kmvdIpOCVJgSu1/pYLltx/9dZg=";
+
+  subPackages = [ "cmd/wtp" ];
+  __structuredAttrs = true;
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  preCheck = ''
+    git init .
+    git config user.name "nixpkgs"
+    git config user.email "nixpkgs@example.invalid"
+    touch .nixpkgs-wtp-test
+    git add .nixpkgs-wtp-test
+    git commit -m "Init test repo" >/dev/null
+  '';
+
+  meta = {
+    description = "Git worktree CLI with automated setup, branch tracking, and navigation";
+    homepage = "https://github.com/satococoa/wtp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jsqu4re ];
+    mainProgram = "wtp";
+  };
+})
