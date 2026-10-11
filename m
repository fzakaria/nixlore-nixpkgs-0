From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guac: init at 1.1.0
Date: Sun, 11 Oct 2026 22:17:29 +0000
Message-ID: <572989.patch.78ea665552a6@nixpkgs.nixlore.dev>
In-Reply-To: <572989@nixpkgs.nixlore.dev>
References: <572989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572989/commits/78ea665552a6781f3fee7c82f6fdca089a60f80c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guac/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/gu/guac/package.nix

diff --git a/pkgs/by-name/gu/guac/package.nix b/pkgs/by-name/gu/guac/package.nix
new file mode 100644
index 000000000000..f66c11d5acdc
--- /dev/null
+++ b/pkgs/by-name/gu/guac/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "guac";
+  version = "1.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "guacsec";
+    repo = "guac";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-THrTOqT8xs4EtWL+k7WfiR2SrF5UM4RlhOFd01mJKxs=";
+  };
+
+  vendorHash = "sha256-WnP3aKPq2ki1PGYoDT1zvjWdF0h8EeKLF2cG3EpZr2I=";
+
+  subPackages = [
+    "cmd/guaccollect"
+    "cmd/guaccsub"
+    "cmd/guacgql"
+    "cmd/guacingest"
+    "cmd/guacone"
+    "cmd/guacrest"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/guacsec/guac/pkg/version.Version=v${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Aggregator for software security metadata";
+    longDescription = ''
+      Graph for Understanding Artifact Composition (GUAC) aggregates software
+      security metadata into a high fidelity graph database—normalizing entity
+      identities and mapping standard relationships between them.
+      Querying this graph can drive higher-level organizational outcomes such
+      as audit, policy, risk management, and even developer assistance.
+    '';
+    homepage = "https://guac.sh/";
+    changelog = "https://github.com/guacsec/guac/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.skyesoss ];
+    mainProgram = "guacone";
+  };
+})
