From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier-plugin-tailwindcss: init at 0.7.2
Date: Fri, 09 Jan 2026 14:53:29 +0000
Message-ID: <478435.patch.4df4ce11f7e5@nixpkgs.nixlore.dev>
In-Reply-To: <478435@nixpkgs.nixlore.dev>
References: <478435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478435/commits/4df4ce11f7e55aedf3f9f25b78261543bbb7ce38
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: Ib88035aaba36de489e8007d001eb6d676a6a6964
Co-authored-by: İlkecan Bozdoğan <ilkecan@venesis.com.tr>
---
 .../prettier-plugin-tailwindcss/package.nix   | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix

diff --git a/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix b/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix
new file mode 100644
index 000000000000..5b2b0f1c8b2c
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  prettier,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "prettier-plugin-tailwindcss";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "tailwindlabs";
+    repo = "prettier-plugin-tailwindcss";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-/zRz0mP2P8xX8n0UQmzWt0eYNYA5S4RrD0lRzQYt03M=";
+  };
+
+  npmDepsHash = "sha256-J2TTD4rsEG2CYtGWfksbGdTD/yFOX/WeVwaUdlyjuPQ=";
+
+  # Prettier plugin for Tailwind CSS fail to resolve prettier dependency
+  postInstall = ''
+    mkdir -p $out/lib/node_modules/prettier-plugin-tailwindcss/node_modules
+    ln -s ${prettier}/lib/node_modules/prettier $out/lib/node_modules/prettier-plugin-tailwindcss/node_modules/prettier
+  '';
+
+  meta = with lib; {
+    description = "Prettier plugin for Tailwind CSS";
+    homepage = "https://github.com/tailwindlabs/prettier-plugin-tailwindcss";
+    changelog = "https://github.com/tailwindlabs/prettier-plugin-tailwindcss/releases/tag/v${finalAttrs.version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shikanime ];
+  };
+})
