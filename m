From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfcpsim: init at 1.4.4
Date: Tue, 11 Aug 2026 15:08:52 +0000
Message-ID: <551526.patch.fab298bd49ee@nixpkgs.nixlore.dev>
In-Reply-To: <551526@nixpkgs.nixlore.dev>
References: <551526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551526/commits/fab298bd49ee5ee550fb7d503cb77d85d35090ce
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfcpsim/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/pf/pfcpsim/package.nix

diff --git a/pkgs/by-name/pf/pfcpsim/package.nix b/pkgs/by-name/pf/pfcpsim/package.nix
new file mode 100644
index 000000000000..e1813f1f1af0
--- /dev/null
+++ b/pkgs/by-name/pf/pfcpsim/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pfcpsim";
+  version = "1.4.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "omec-project";
+    repo = "pfcpsim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c66j610yiifHM9RMuzWyzLbflz0hqdgPWFCXYJEF3ww=";
+  };
+
+  vendorHash = "sha256-Y2Ro+p2OJIlSvkf+nbGLv07F4UyV+0S+5FXyggYEZkE=";
+
+  # Fuzzing cannot be performed without user plane function (upf)
+  checkFlags = [ "-skip=^Fuzz$" ];
+
+  meta = {
+    description = "PFCP client simulator used for UPF testing";
+    homepage = "https://github.com/omec-project/pfcpsim";
+    changelog = "https://github.com/omec-project/pfcpsim/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    mainProgram = "pfcpctl";
+  };
+})
