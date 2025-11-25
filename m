From: "Aiden Schembri" <aiden.schembri.23@um.edu.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] added readme
Date: Tue, 25 Nov 2025 18:48:45 +0000
Message-ID: <465019.patch.ad90b95d01e4@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/ad90b95d01e4c4b82fbdaaec6c0ff18a1e0c8544
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/README.md | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/fl/fladder/README.md

diff --git a/pkgs/by-name/fl/fladder/README.md b/pkgs/by-name/fl/fladder/README.md
new file mode 100644
index 000000000000..1c4693224bd9
--- /dev/null
+++ b/pkgs/by-name/fl/fladder/README.md
@@ -0,0 +1,51 @@
+# Building Fladder
+
+This package has placeholder hashes that need to be resolved during the build process.
+
+## Getting the correct hashes
+
+1. First, try to build the package:
+   ```bash
+   nix-build -A fladder
+   ```
+
+2. The build will fail with an error showing the expected hash for the source. Update the `hash` in `package.nix`:
+   ```nix
+   src = fetchFromGitHub {
+     owner = "DonutWare";
+     repo = "Fladder";
+     rev = "v0.8.0";
+     hash = "sha256-...";  # Replace with the hash from error message
+   };
+   ```
+
+3. Try building again. It will now fail with the git dependency hash. Update `media_kit-hash`:
+   ```nix
+   gitHashes =
+     let
+       media_kit-hash = "sha256-...";  # Replace with hash from error message
+     in
+     { ... };
+   ```
+
+4. Continue building and fixing hashes until the package builds successfully.
+
+## Testing the package
+
+Once built successfully:
+
+```bash
+# Run the application
+./result/bin/fladder
+
+# Or install it to your profile
+nix-env -f . -iA fladder
+```
+
+## Dependencies
+
+This package requires:
+- Flutter 3.35
+- mpv-unwrapped (for media playback)
+- sqlite (for database)
+- Standard GTK3/Linux desktop dependencies
