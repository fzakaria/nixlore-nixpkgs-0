From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitnapped: init at 0.1.4
Date: Fri, 09 Jan 2026 03:06:43 +0000
Message-ID: <478276.patch.4935c497ebd7@nixpkgs.nixlore.dev>
In-Reply-To: <478276@nixpkgs.nixlore.dev>
References: <478276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478276/commits/4935c497ebd7a93d117574f4fbd208b815444f76
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitnapped/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitnapped/package.nix

diff --git a/pkgs/by-name/gi/gitnapped/package.nix b/pkgs/by-name/gi/gitnapped/package.nix
new file mode 100644
index 000000000000..7c68d7d0d7d3
--- /dev/null
+++ b/pkgs/by-name/gi/gitnapped/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeBinaryWrapper,
+  git,
+}:
+
+let
+  wrapperPath = lib.makeBinPath [
+    git
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gitnapped";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "Solexma";
+    repo = "gitnapped";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DkKei7PnQnF+0odsPwJJ/pwO/yqdZGRrJQcdIMQ/3uI=";
+  };
+
+  cargoHash = "sha256-AIYDgjDYOwIi6KK5GzMF5UWYe9h7mGNONdwtlNygod4=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/gitnapped \
+      --prefix PATH : ${wrapperPath}
+  '';
+
+  meta = {
+    description = "Git commit timeline analyzer";
+    homepage = "https://site.gitnapped.dev";
+    maintainers = with lib.maintainers; [
+      nicknb
+    ];
+    mainProgram = "gitnapped";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.unix;
+  };
+})
