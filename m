From: "adam" <adas1per@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocheat: init at 0.1.1
Date: Fri, 17 Oct 2025 10:11:12 +0000
Message-ID: <452884.patch.9db770b44888@nixpkgs.nixlore.dev>
In-Reply-To: <452884@nixpkgs.nixlore.dev>
References: <452884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452884/commits/9db770b448880aef731adfe9d42b337eaa39fc72
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sebaguardian <Sebaguardian@users.noreply.github.com>
Signed-off-by: adam <adas1per@protonmail.com>
---
 pkgs/by-name/go/gocheat/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/go/gocheat/package.nix

diff --git a/pkgs/by-name/go/gocheat/package.nix b/pkgs/by-name/go/gocheat/package.nix
new file mode 100644
index 000000000000..2812b11318c7
--- /dev/null
+++ b/pkgs/by-name/go/gocheat/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gocheat";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Achno";
+    repo = "gocheat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9Xw1GVfqk0Se8pLx3vzqR+f9GgX4LDo/H3iq1fzoTRs=";
+  };
+
+  vendorHash = "sha256-CByVf4+WWUlFGJcqt7aq5bHXiLMjdHTKvv6PQYEbLqc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "TUI Cheatsheet for keybindings, hotkeys and more";
+    homepage = "https://github.com/Achno/gocheat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      adamperkowski
+      sebaguardian
+    ];
+    mainProgram = "gocheat";
+  };
+})
