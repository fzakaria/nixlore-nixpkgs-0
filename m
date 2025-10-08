From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smtp-user-enum: init at 0.7.0
Date: Wed, 08 Oct 2025 23:48:16 +0000
Message-ID: <450118.patch.7869bf20c75e@nixpkgs.nixlore.dev>
In-Reply-To: <450118@nixpkgs.nixlore.dev>
References: <450118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450118/commits/7869bf20c75e2e102376554c0930b91671939f75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SMTP user enumeration via VRFY, EXPN and RCPT with clever timeout,
retry and reconnect functionality

https://github.com/cytopia/smtp-user-enum
---
 pkgs/by-name/sm/smtp-user-enum/package.nix | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sm/smtp-user-enum/package.nix

diff --git a/pkgs/by-name/sm/smtp-user-enum/package.nix b/pkgs/by-name/sm/smtp-user-enum/package.nix
new file mode 100644
index 000000000000..dbc0e14f564a
--- /dev/null
+++ b/pkgs/by-name/sm/smtp-user-enum/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "smtp-user-enum";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cytopia";
+    repo = "smtp-user-enum";
+    tag = version;
+    hash = "sha256-2GI//nv87H2zDkkgjAHSx2Zm2Sk0EpxmXQAN+I1K65I=";
+  };
+
+  pythonRemoveDeps = [
+    # https://github.com/cytopia/smtp-user-enum/pull/21
+    "argparse"
+  ];
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  # Project has no tests
+  doCheck = false;
+
+  meta = {
+    description = "SMTP user enumeration via VRFY, EXPN and RCPT with clever timeout, retry and reconnect functionality";
+    homepage = "https://github.com/cytopia/smtp-user-enum";
+    changelog = "https://github.com/cytopia/smtp-user-enum/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "smtp-user-enum";
+  };
+}
