From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmpp-dns: init at 0.6.3
Date: Sun, 05 Jul 2026 18:20:35 +0000
Message-ID: <538745.patch.8be6c32707f3@nixpkgs.nixlore.dev>
In-Reply-To: <538745@nixpkgs.nixlore.dev>
References: <538745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538745/commits/8be6c32707f38e8a7bbf7941be5f9f4f68f973d6
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmpp-dns/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/xm/xmpp-dns/package.nix

diff --git a/pkgs/by-name/xm/xmpp-dns/package.nix b/pkgs/by-name/xm/xmpp-dns/package.nix
new file mode 100644
index 000000000000..683c1aa4458a
--- /dev/null
+++ b/pkgs/by-name/xm/xmpp-dns/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "xmpp-dns";
+  version = "0.6.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "mdosch";
+    repo = "xmpp-dns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GLTAV8LtOtgYwb261m3gq+AwFQspFUjVl4Si/A5ZmzI=";
+  };
+  vendorHash = "sha256-KFDnFD6g88zIRt08aL/0Obik70oELCDb7piKZaSXGY4=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = "installManPage man/xmpp-dns.1";
+
+  meta = {
+    description = "CLI tool to check XMPP SRV records";
+    homepage = "https://salsa.debian.org/mdosch/xmpp-dns";
+    changelog = "https://salsa.debian.org/mdosch/xmpp-dns/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ haansn08 ];
+    platforms = lib.platforms.all;
+    mainProgram = "xmpp-dns";
+  };
+})
