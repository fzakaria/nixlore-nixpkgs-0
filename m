From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-keylookup: init at 0.10.0
Date: Wed, 11 Feb 2026 08:30:35 +0000
Message-ID: <489352.patch.2f7996b5f17d@nixpkgs.nixlore.dev>
In-Reply-To: <489352@nixpkgs.nixlore.dev>
References: <489352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489352/commits/2f7996b5f17d0159a0bd56f6eba09d4df146205e
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-keylookup/package.nix | 34 +++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ag/age-keylookup/package.nix

diff --git a/pkgs/by-name/ag/age-keylookup/package.nix b/pkgs/by-name/ag/age-keylookup/package.nix
new file mode 100644
index 000000000000..7589dd51e378
--- /dev/null
+++ b/pkgs/by-name/ag/age-keylookup/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "age-keylookup";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "FiloSottile";
+    repo = "torchwood";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eSDbIOzWKRlmGXj+/LlaT22HDC77Uyz96fTTR9vWbWk=";
+  };
+
+  subPackages = [ "cmd/age-keylookup" ];
+
+  vendorHash = "sha256-S1/PInF5TvvuY/lcn5DPQS5NJJaiH3y1gXZZzJzWvtU=";
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://github.com/FiloSottile/torchwood";
+    description = "Tool to look up age public keys from a keyserver";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rixxc ];
+    platforms = lib.platforms.all;
+  };
+})
