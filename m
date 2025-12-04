From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Justfile: init Justfile with common operations
Date: Thu, 04 Dec 2025 06:07:21 +0000
Message-ID: <467740.patch.5f74000a1497@nixpkgs.nixlore.dev>
In-Reply-To: <467740@nixpkgs.nixlore.dev>
References: <467740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467740/commits/5f74000a14974c99da855d252aee83d3e394b0eb
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Justfile | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 Justfile

diff --git a/Justfile b/Justfile
new file mode 100644
index 000000000000..219673989970
--- /dev/null
+++ b/Justfile
@@ -0,0 +1,42 @@
+# Format
+#
+# Formats all files
+fmt:
+	nix fmt
+
+# Build {{PACKAGE}}
+#
+# Builds a package
+build PACKAGE:
+	nix-build \
+	  --verbose \
+	  --attr {{PACKAGE}}
+
+
+# Update {{PACKAGE}}
+#
+# Requires it defining its own UpdateScript
+# - https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts
+#
+# Updates a package
+update PACKAGE:
+	nix-shell maintainers/scripts/update.nix \
+	  --argstr skip-prompt true \
+	  --argstr package {{PACKAGE}}
+
+# Update and Commit {{PACKAGE}}
+#
+# Requires it defining its own UpdateScript
+# - https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts
+#
+# Updates a package and creates its update commit
+update_and_commit PACKAGE:
+	nix-shell maintainers/scripts/update.nix \
+	  --argstr commit true \
+	  --argstr skip-prompt true \
+	  --argstr package {{PACKAGE}}
+
+# Review a nixpkgs Pull Request
+pull_request_review PR:
+	nixpkgs-review pr {{PR}}
+
