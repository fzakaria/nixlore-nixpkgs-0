From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libcap-text-verifier: init at 0-unstable
Date: Sun, 22 Mar 2026 21:19:21 +0000
Message-ID: <502310.patch.3fd778eb43a0@nixpkgs.nixlore.dev>
In-Reply-To: <502310@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310/commits/3fd778eb43a0f65e845034c67fbadb929711db63
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be used by the `security.wrappers` NixOS module.
---
 .../li/libcap-text-verifier/package.nix       | 27 ++++++++++++++
 .../li/libcap-text-verifier/src/Makefile      | 15 ++++++++
 .../li/libcap-text-verifier/src/main.c        | 35 +++++++++++++++++++
 3 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/li/libcap-text-verifier/package.nix
 create mode 100644 pkgs/by-name/li/libcap-text-verifier/src/Makefile
 create mode 100644 pkgs/by-name/li/libcap-text-verifier/src/main.c

diff --git a/pkgs/by-name/li/libcap-text-verifier/package.nix b/pkgs/by-name/li/libcap-text-verifier/package.nix
new file mode 100644
index 000000000000..f97e87b8224e
--- /dev/null
+++ b/pkgs/by-name/li/libcap-text-verifier/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  libcap,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "libcap-text-verifier";
+  version = "0-unstable";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = ./src;
+
+  buildInputs = [ libcap ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Verify textual POSIX capability sets";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ amarshall ];
+    mainProgram = "libcap-text-verifier";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/li/libcap-text-verifier/src/Makefile b/pkgs/by-name/li/libcap-text-verifier/src/Makefile
new file mode 100644
index 000000000000..968a24bbc4ae
--- /dev/null
+++ b/pkgs/by-name/li/libcap-text-verifier/src/Makefile
@@ -0,0 +1,15 @@
+.PHONY: all check install
+
+LDFLAGS = -lcap
+
+all: libcap-text-verifier
+
+libcap-text-verifier: main.c
+	$(CC) $(CFLAGS) -Wall -Wextra -Werror -o $@ $< $(LDFLAGS)
+
+install: libcap-text-verifier
+	install -Dm755 $< $(out)/bin/$<
+
+check: libcap-text-verifier
+	./$< "cap_setuid+ep" # should succeed
+	! ./$< "x=y" # should fail
diff --git a/pkgs/by-name/li/libcap-text-verifier/src/main.c b/pkgs/by-name/li/libcap-text-verifier/src/main.c
new file mode 100644
index 000000000000..1077acd56976
--- /dev/null
+++ b/pkgs/by-name/li/libcap-text-verifier/src/main.c
@@ -0,0 +1,35 @@
+/**
+ * Adapted from `man cap_from_text`
+ * https://git.kernel.org/pub/scm/libs/libcap/libcap.git/tree/doc/cap_from_text.3?id=e1e79bcbaec103c074dd4d501692ef8ff41d75ae
+ */
+
+#include <stdlib.h>
+#include <stdio.h>
+#include <sys/capability.h>
+
+#define handle_error(msg) do { perror(msg); exit(EXIT_FAILURE); } while (0)
+
+int main(int argc, char *argv[]) {
+   cap_t caps;
+   char *txt_caps;
+
+   if (argc != 2) {
+       fprintf(stderr, "%s <textual-cap-set>\n", argv[0]);
+       exit(EXIT_FAILURE);
+   }
+
+   caps = cap_from_text(argv[1]);
+   if (caps == NULL)
+       handle_error("cap_from_text");
+
+   txt_caps = cap_to_text(caps, NULL);
+   if (txt_caps == NULL)
+       handle_error("cap_to_text");
+
+   printf("caps_to_text() returned \"%s\"\n", txt_caps);
+
+   if (cap_free(txt_caps) != 0 || cap_free(caps) != 0)
+       handle_error("cap_free");
+
+   exit(EXIT_SUCCESS);
+}
