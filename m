From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] oneuptime-infrastructure-agent: init at 14.0.28
Date: Tue, 08 Sep 2026 14:27:35 +0000
Message-ID: <561283.patch.28781cec43cd@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/28781cec43cdf119ca6e34ece1479512e0db0978
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-infrastructure-agent/package.nix

diff --git a/pkgs/by-name/on/oneuptime-infrastructure-agent/package.nix b/pkgs/by-name/on/oneuptime-infrastructure-agent/package.nix
new file mode 100644
index 000000000000..91f85c070f23
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-infrastructure-agent/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "oneuptime-infrastructure-agent";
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
+  sourceRoot = "${finalAttrs.src.name}/agents/InfrastructureAgent";
+
+  vendorHash = "sha256-44Z1GWZcSCh+AFfsxwJIMw9pqzgg2IuzkQEpCUOephk=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Agent that reports host metrics to a OneUptime server";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-infrastructure-agent";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
