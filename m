From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpfvet: init at 0.2.1
Date: Sun, 30 Aug 2026 13:41:37 +0000
Message-ID: <558031.patch.9909206e20c7@nixpkgs.nixlore.dev>
In-Reply-To: <558031@nixpkgs.nixlore.dev>
References: <558031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558031/commits/9909206e20c7d3f66941c68ac6f66796fde718a2
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpfvet/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/bp/bpfvet/package.nix

diff --git a/pkgs/by-name/bp/bpfvet/package.nix b/pkgs/by-name/bp/bpfvet/package.nix
new file mode 100644
index 000000000000..3549fb37e783
--- /dev/null
+++ b/pkgs/by-name/bp/bpfvet/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bpfvet";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "boratanrikulu";
+    repo = "bpfvet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-++vCltHBmy0JPzNjZ7qe1I9eValBcw2V+j9WRZKVAG8=";
+  };
+
+  vendorHash = "sha256-hnkmkHUS5QzhnlDXB6CF683aDBTnJC86J4//IBcJLOA=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "BPF portability analyzer for compiled eBPF object files";
+    homepage = "https://github.com/boratanrikulu/bpfvet";
+    changelog = "https://github.com/boratanrikulu/bpfvet/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stepbrobd ];
+    mainProgram = "bpfvet";
+  };
+})
