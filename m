From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/42] kmodigest: init at 0.1.0
Date: Thu, 15 Oct 2026 11:29:45 +0000
Message-ID: <574418.patch.50935bcfd810@nixpkgs.nixlore.dev>
In-Reply-To: <574418@nixpkgs.nixlore.dev>
References: <574418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574418/commits/50935bcfd810bed9cb28145d9eb96fb6df113984
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmodigest/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/km/kmodigest/package.nix

diff --git a/pkgs/by-name/km/kmodigest/package.nix b/pkgs/by-name/km/kmodigest/package.nix
new file mode 100644
index 000000000000..9b087428ae8d
--- /dev/null
+++ b/pkgs/by-name/km/kmodigest/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kmodigest";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "emilazy";
+    repo = "boot-security-tools";
+    tag = "kmodigest/v${finalAttrs.version}";
+    hash = "sha256-DXgDf6GHEz6N3YWwsBIQOZm7m5OCoJMeK+357zcU5tc=";
+  };
+
+  cargoHash = "sha256-tTsPubllIqtCoVGk81ZK34NkuqElm6OQjwWp4xdt/Ek=";
+
+  buildAndTestSubdir = "kmodigest";
+
+  useNextest = true;
+
+  cargoTestFlags = [ "--max-fail=all" ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Tool to produce deterministic Linux kernel module signatures and certificates";
+    homepage = "https://github.com/emilazy/boot-security-tools/tree/main/kmodigest";
+    license = lib.licenses.blueOak100;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    teams = [ lib.teams.boot-security ];
+    mainProgram = "kmodigest";
+  };
+})
