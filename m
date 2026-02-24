From: "Jonathan Hult" <Jonathan@JonathanHult.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-pagecrypt: init at 0.1.2
Date: Tue, 24 Feb 2026 03:23:08 +0000
Message-ID: <493544.patch.558fd9ef7bf6@nixpkgs.nixlore.dev>
In-Reply-To: <493544@nixpkgs.nixlore.dev>
References: <493544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493544/commits/558fd9ef7bf6ee2df42a922a3e87c21594356f1b
X-GitHub-Login: jhult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-pagecrypt/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-pagecrypt/package.nix

diff --git a/pkgs/by-name/md/mdbook-pagecrypt/package.nix b/pkgs/by-name/md/mdbook-pagecrypt/package.nix
new file mode 100644
index 000000000000..2dc4df32a5aa
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-pagecrypt/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdbook-pagecrypt";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "Wybxc";
+    repo = "mdbook-pagecrypt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pwEiqLJM4EXqt32j5h7aaJdcdauRtkvxSSu1wbtWr5E=";
+  };
+
+  cargoHash = "sha256-muhLJfOh5riSuymmu1NSemM+c+7Y1Ya/YG9TjFQgPkk=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Encrypt your mdBook-built site with password protection";
+    mainProgram = "mdbook-pagecrypt";
+    homepage = "https://github.com/Wybxc/mdbook-pagecrypt";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jhult ];
+  };
+})
