From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] amule-api: init at 3.1.0
Date: Wed, 30 Sep 2026 17:12:28 +0000
Message-ID: <568736.patch.5fb8c5b12a73@nixpkgs.nixlore.dev>
In-Reply-To: <568736@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736/commits/5fb8c5b12a73ac8f24ba56a6be47b0fa0c8be239
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (claude-opus-5-5)
---
 pkgs/by-name/am/amule-api/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/am/amule-api/package.nix

diff --git a/pkgs/by-name/am/amule-api/package.nix b/pkgs/by-name/am/amule-api/package.nix
new file mode 100644
index 000000000000..a27cb266ffee
--- /dev/null
+++ b/pkgs/by-name/am/amule-api/package.nix
@@ -0,0 +1,13 @@
+{
+  amule,
+  ...
+}@args:
+
+amule.override (
+  {
+    monolithic = false;
+    apiServer = true;
+    mainProgram = "amuleapi";
+  }
+  // removeAttrs args [ "amule" ]
+)
