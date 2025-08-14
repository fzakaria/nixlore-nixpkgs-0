From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jspecify: init at 1.0.0
Date: Thu, 14 Aug 2025 21:08:22 +0000
Message-ID: <433781.patch.6098ce731ce1@nixpkgs.nixlore.dev>
In-Reply-To: <433781@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781/commits/6098ce731ce123e3bc60b78dc3e0871da575e080
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review by Yiyu Zhou <yiyuzhou19@gmail.com>

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/js/jspecify/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/js/jspecify/package.nix

diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
new file mode 100644
index 000000000000..9cd7fbff736c
--- /dev/null
+++ b/pkgs/by-name/js/jspecify/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchMavenArtifact,
+  jre_minimal,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jspecify";
+  version = "1.0.0";
+
+  src = fetchMavenArtifact {
+    groupId = "org.jspecify";
+    artifactId = "jspecify";
+    version = finalAttrs.version;
+    hash = "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 ${finalAttrs.src.jar} $out/share/java/${finalAttrs.pname}-${finalAttrs.version}.jar
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://jspecify.dev";
+    description = "Standard Annotations for Java Static Analysis";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    inherit (jre_minimal.meta) platforms;
+    maintainers = with lib.maintainers; [ msgilligan ];
+  };
+})
