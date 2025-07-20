From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastui: init at 0-unstable-2025-07-31
Date: Sun, 20 Jul 2025 22:30:53 +0000
Message-ID: <427028.patch.0372acea6772@nixpkgs.nixlore.dev>
In-Reply-To: <427028@nixpkgs.nixlore.dev>
References: <427028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427028/commits/0372acea67728c7fb224a704277f81447d513a21
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ma/mastui/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ma/mastui/package.nix

diff --git a/pkgs/by-name/ma/mastui/package.nix b/pkgs/by-name/ma/mastui/package.nix
new file mode 100644
index 000000000000..ce821d8ab962
--- /dev/null
+++ b/pkgs/by-name/ma/mastui/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mastui";
+  version = "0-unstable-2025-07-31";
+
+  src = fetchFromGitea {
+    domain = "git.andmc.ca";
+    owner = "rozodru";
+    repo = "mastui";
+    rev = "724f078cb1542f2873f77598979738dc48bec904";
+    hash = "sha256-sfuaG5t2vBlsuK6SoK2Il1ohcllSzJFJ2j88iHOgifc=";
+  };
+
+  cargoHash = "sha256-F+w19Suq1vR89y44yBTYRIIyeBtvkefoYLoQ48ChFAk=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for Mastodon";
+    homepage = "https://github.com/rozodru/Mastui";
+    changelog = "https://github.com/rozodru/Mastui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "mastui";
+    platforms = lib.platforms.unix;
+  };
+})
