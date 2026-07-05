From: "Darshit Shah" <darnir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] korgalore: init at 0.6.1
Date: Sun, 05 Jul 2026 23:00:15 +0000
Message-ID: <538814.patch.543f334dc006@nixpkgs.nixlore.dev>
In-Reply-To: <538814@nixpkgs.nixlore.dev>
References: <538814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538814/commits/543f334dc0061e2aeae7826c2560aefd09dcad27
X-GitHub-Login: darnir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/korgalore/package.nix | 66 +++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ko/korgalore/package.nix

diff --git a/pkgs/by-name/ko/korgalore/package.nix b/pkgs/by-name/ko/korgalore/package.nix
new file mode 100644
index 000000000000..63a70fd4f517
--- /dev/null
+++ b/pkgs/by-name/ko/korgalore/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3Packages,
+  fetchgit,
+  git,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "korgalore";
+  version = "0.6.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/utils/korgalore/korgalore.git";
+    tag = "v${version}";
+    hash = "sha256-fd1y7nBqdtr6cJBV6NirlcaVkxxE7r1TC98F/6rodsE=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    google-auth
+    google-auth-oauthlib
+    google-auth-httplib2
+    google-api-python-client
+    click
+    click-log
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # We're not dependencing on PyGObject here since it is only required for the
+  # GTK GUI. This current package, does not build the GUI, only the command line
+  # application.
+
+  # korgalore shells out to `git` to read public-inbox repositories, so put it
+  # on the runtime PATH.
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ git ])
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ] ++ [ git ];
+
+  # A couple of tests write into $HOME; the sandbox default (/homeless-shelter)
+  # is not writable.
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "korgalore" ];
+
+  meta = {
+    description = "Tool to feed public-inbox messages into your Gmail inbox";
+    homepage = "https://korgalore.docs.kernel.org/";
+    changelog = "https://git.kernel.org/pub/scm/utils/korgalore/korgalore.git/tree/CHANGELOG";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ darnir ];
+    mainProgram = "kgl";
+  };
+}
