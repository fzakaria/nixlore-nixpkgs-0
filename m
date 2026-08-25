From: "mijowi" <10594600+mijowi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] edamame: init at 0.1.6
Date: Tue, 25 Aug 2026 23:15:57 +0000
Message-ID: <556562.patch.cf3676640404@nixpkgs.nixlore.dev>
In-Reply-To: <556562@nixpkgs.nixlore.dev>
References: <556562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556562/commits/cf3676640404220a2b22aeb85c13be0381aefd0f
X-GitHub-Login: mijowi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edamame/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ed/edamame/package.nix

diff --git a/pkgs/by-name/ed/edamame/package.nix b/pkgs/by-name/ed/edamame/package.nix
new file mode 100644
index 000000000000..d746a36632a3
--- /dev/null
+++ b/pkgs/by-name/ed/edamame/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "edamame";
+  version = "0.1.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mijowi";
+    repo = "edamame";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0Ru2bo9flr1RDQ+wld3+cMNYyMc2zFP1HN/AK8MzHuc=";
+  };
+
+  cargoHash = "sha256-fW64rRP89nKHGoFp0z9NJSDIxO2XgWPeMeNWu95q9Rw=";
+
+  # The watcher tests need live inotify/FSEvents notifications, which the Nix
+  # build sandbox doesn't deliver — on Darwin builders not at all.  Both skips
+  # are needed: the second test's name does not contain "watcher", so the
+  # first pattern misses it.  Everything else runs offline fine.
+  checkFlags = [
+    "--skip=watcher"
+    "--skip=rewatching_a_different_file_redirects_events"
+  ];
+
+  meta = {
+    description = "Fast TUI Markdown editor and viewer";
+    homepage = "https://github.com/mijowi/edamame";
+    changelog = "https://github.com/mijowi/edamame/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mijowi ];
+    mainProgram = "edamame";
+    platforms = lib.platforms.unix; # dist ships macOS + Linux, no Windows
+  };
+})
