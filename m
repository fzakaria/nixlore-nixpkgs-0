From: "marin" <git+jj@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stinkpot: init at 0.1.0
Date: Tue, 11 Aug 2026 16:10:05 +0000
Message-ID: <551548.patch.e345db5172e0@nixpkgs.nixlore.dev>
In-Reply-To: <551548@nixpkgs.nixlore.dev>
References: <551548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551548/commits/e345db5172e0dddb9c5f38e75f0a5fec9cf0524d
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stinkpot/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/st/stinkpot/package.nix

diff --git a/pkgs/by-name/st/stinkpot/package.nix b/pkgs/by-name/st/stinkpot/package.nix
new file mode 100644
index 000000000000..c4d01190bc87
--- /dev/null
+++ b/pkgs/by-name/st/stinkpot/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchgit,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "stinkpot";
+  version = "0.1.0";
+  env.CGO_ENABLED = "0";
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+  src = fetchgit {
+    url = "https://tangled.org/oppi.li/stinkpot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-grsoctCXQf7uzf6jmPQpfT+O7imnLQIp66/tPMeT3dY=";
+  };
+
+  vendorHash = "sha256-IVPACl1oWnBKGzcXvG5gzev8MwhzIKNI7zwEKJjhFc8=";
+
+  passthru.updateScript = nix-update-script { };
+  __structuredAttrs = true;
+
+  meta = {
+    description = "sqlite-backed shell history";
+    homepage = "https://tangled.org/oppi.li/stinkpot";
+    license = lib.licenses.mit;
+    mainProgram = "stinkpot";
+    maintainers = [ lib.maintainers.supermarin ];
+    platforms = lib.platforms.unix;
+  };
+})
