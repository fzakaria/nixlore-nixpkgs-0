From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattpocock-skills: init at 1.3.2
Date: Sun, 22 Nov 2026 08:01:34 +0000
Message-ID: <591632.patch.076e43e8cf77@nixpkgs.nixlore.dev>
In-Reply-To: <591632@nixpkgs.nixlore.dev>
References: <591632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591632/commits/076e43e8cf773450114be614264a2c8874f3b96c
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattpocock-skills/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ma/mattpocock-skills/package.nix

diff --git a/pkgs/by-name/ma/mattpocock-skills/package.nix b/pkgs/by-name/ma/mattpocock-skills/package.nix
new file mode 100644
index 000000000000..8c4c1679be3b
--- /dev/null
+++ b/pkgs/by-name/ma/mattpocock-skills/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  installAgentSkills,
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mattpocock-skills";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "mattpocock";
+    repo = "skills";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ej0ATi0BWaAx+83dBwgCQxr9J2L2qEwKhUIeIRJ03Go=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ installAgentSkills ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/mattpocock/skills/releases/tag/${finalAttrs.src.tag}";
+    description = "Agent skills for software engineering and productivity";
+    homepage = "https://www.aihero.dev/skills";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ connor-grady ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
