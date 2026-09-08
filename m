From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] oneuptime-kubernetes-cost-agent: init at 14.0.28
Date: Tue, 08 Sep 2026 14:27:38 +0000
Message-ID: <561283.patch.fa6ee204c264@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/fa6ee204c2647296f0f2f96a636c1bac0a0a4931
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-kubernetes-cost-agent/package.nix

diff --git a/pkgs/by-name/on/oneuptime-kubernetes-cost-agent/package.nix b/pkgs/by-name/on/oneuptime-kubernetes-cost-agent/package.nix
new file mode 100644
index 000000000000..93540aa827ef
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-kubernetes-cost-agent/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  nodejs_26,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "oneuptime-kubernetes-cost-agent";
+  version = "14.0.28";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OneUptime";
+    repo = "oneuptime";
+    tag = finalAttrs.version;
+    hash = "sha256-WeW9HxGNyR+Zh6M6e2lPgwHqHAjovxDROVsvYyEiY+s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/agents/KubernetesCostAgent";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-4XkTb5nJubNRFu7viVPv7aFR8Uz+A88Kp+2i3KCBku8=";
+
+  npmBuildScript = "compile";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase =
+    let
+      libDir = "$out/lib/oneuptime-kubernetes-cost-agent";
+    in
+    ''
+      runHook preInstall
+
+      install -d ${libDir}
+      cp -a build/dist ${libDir}/
+
+      makeWrapper ${lib.getExe nodejs_26} $out/bin/oneuptime-kubernetes-cost-agent \
+        --add-flags ${libDir}/dist/Index.js
+
+      runHook postInstall
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Agent that reports Kubernetes workload cost allocations to OneUptime";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-kubernetes-cost-agent";
+    platforms = lib.platforms.linux;
+  };
+})
