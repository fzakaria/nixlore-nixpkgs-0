From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktea: init at 0.8.0
Date: Mon, 03 Nov 2025 18:36:51 +0000
Message-ID: <458187.patch.542db0c07da0@nixpkgs.nixlore.dev>
In-Reply-To: <458187@nixpkgs.nixlore.dev>
References: <458187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458187/commits/542db0c07da0202d1e000f3abc6ab222f32bbce0
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktea/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/kt/ktea/package.nix

diff --git a/pkgs/by-name/kt/ktea/package.nix b/pkgs/by-name/kt/ktea/package.nix
new file mode 100644
index 000000000000..932a2122541a
--- /dev/null
+++ b/pkgs/by-name/kt/ktea/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ktea";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jonas-grgt";
+    repo = "ktea";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MAE0ILiZHKKgYEoovOvLymjsxVKCrUxXoyHpK3kxzLs=";
+  };
+
+  vendorHash = "sha256-bw8vjb4ih7gjpoFPorg1GFGrHw2gHW0AyMD0thiAfVw=";
+
+  subPackages = [ "cmd/ktea" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kafka TUI client";
+    homepage = "https://github.com/jonas-grgt/ktea";
+    changelog = "https://github.com/jonas-grgt/ktea/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.kpbaks ];
+    mainProgram = "ktea";
+  };
+})
