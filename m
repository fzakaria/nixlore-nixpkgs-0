From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] logana: Init at 1.0.1
Date: Sun, 16 Nov 2025 15:58:00 +0000
Message-ID: <462283.patch.86aa9b4e0432@nixpkgs.nixlore.dev>
In-Reply-To: <462283@nixpkgs.nixlore.dev>
References: <462283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462283/commits/86aa9b4e0432a73072941f3846f2e2d842477a54
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logana/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/lo/logana/package.nix

diff --git a/pkgs/by-name/lo/logana/package.nix b/pkgs/by-name/lo/logana/package.nix
new file mode 100644
index 000000000000..8840c9c96c70
--- /dev/null
+++ b/pkgs/by-name/lo/logana/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "logana";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "emilycares";
+    repo = "logana";
+    tag = version;
+    hash = "sha256-Ke5QTJutGB4f4tnH8CekDXVA1CDU9jkIlGiBhnLxb5c=";
+  };
+
+  cargoHash = "sha256-usn4tk4fdiu5dvbwF/8HnJOWH5OWtETXBHpUj/0GbZw=";
+
+  meta = {
+    description = "Build log analysis tool";
+    homepage = "https://github.com/emilycares/logana";
+    mainProgram = "logana";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ emilycares ];
+  };
+}
