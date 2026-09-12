From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa-agent-skills: init at 2026.09.11-e7de871
Date: Sat, 12 Sep 2026 04:35:14 +0000
Message-ID: <562466.patch.5d5ca6aeb397@nixpkgs.nixlore.dev>
In-Reply-To: <562466@nixpkgs.nixlore.dev>
References: <562466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562466/commits/5d5ca6aeb39791f096d855f7a8709d389f514b6a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this work was sponsored by exa.ai!

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ex/exa-agent-skills/package.nix | 32 ++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ex/exa-agent-skills/package.nix

diff --git a/pkgs/by-name/ex/exa-agent-skills/package.nix b/pkgs/by-name/ex/exa-agent-skills/package.nix
new file mode 100644
index 000000000000..92ba785e06ee
--- /dev/null
+++ b/pkgs/by-name/ex/exa-agent-skills/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installAgentSkills,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "exa-agent-skills";
+  version = "2026.09.11-e7de871";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exa-labs";
+    repo = "agent-skills";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XUMCRlom4VVVbdkYa9Ez1eWHOeEr0C74BGAzk7i5Nto=";
+  };
+
+  nativeBuildInputs = [ installAgentSkills ];
+
+  meta = {
+    description = "Skills for the Exa API";
+    homepage = "https://github.com/exa-labs/agent-skills";
+    downloadPage = "https://github.com/exa-labs/agent-skills";
+    changelog = "https://github.com/exa-labs/agent-skills/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+})
