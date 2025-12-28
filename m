From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] peertubePlugins.akismet: init at 0-unstable-2025-11-20
Date: Sun, 28 Dec 2025 20:16:47 +0000
Message-ID: <474874.patch.492c3bc9fd9a@nixpkgs.nixlore.dev>
In-Reply-To: <474874@nixpkgs.nixlore.dev>
References: <474874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474874/commits/492c3bc9fd9af3cd49d21ac5ac29aa7942d8901b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../pe/peertube/plugins/akismet/default.nix   | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/pe/peertube/plugins/akismet/default.nix

diff --git a/pkgs/by-name/pe/peertube/plugins/akismet/default.nix b/pkgs/by-name/pe/peertube/plugins/akismet/default.nix
new file mode 100644
index 000000000000..edd9a41f34dd
--- /dev/null
+++ b/pkgs/by-name/pe/peertube/plugins/akismet/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitLab,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "akismet";
+  version = "0-unstable-2025-11-20";
+
+  src = fetchFromGitLab {
+    domain = "framagit.org";
+    owner = "framasoft";
+    repo = "peertube/official-plugins";
+    rev = "b0f4f4ba5c6708ebade66dc1b17000ca640ad9e9";
+    sparseCheckout = [ "peertube-plugin-akismet" ];
+    hash = "sha256-lz9qzSpz0z7R9bwWnYKVnZHvGJhMQLHS17jP/QzXIN8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/peertube-plugin-akismet";
+
+  npmDepsHash = "sha256-cd/vCw2oP8lOEeg9LFj1Zh2Mmj+KKArFhtjd5G7hhTo=";
+
+  meta = {
+    description = "Reject local comments, remote comments and registrations based on Akismet service";
+    homepage = "https://framagit.org/framasoft/peertube/official-plugins/tree/master/peertube-plugin-akismet";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    teams = [ lib.teams.ngi ];
+    platforms = lib.platforms.unix;
+  };
+})
