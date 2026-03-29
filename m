From: "Mugahed Izzeldin" <mugahedman@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pomo: init at 1.2.1
Date: Sun, 29 Mar 2026 20:23:13 +0000
Message-ID: <504796.patch.62993a3a8f58@nixpkgs.nixlore.dev>
In-Reply-To: <504796@nixpkgs.nixlore.dev>
References: <504796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504796/commits/62993a3a8f583cc5e1b3eabb48cf7cc64de67ee2
X-GitHub-Login: mugaizzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pomo: init at 1.2.1 apply suggestion

Update pkgs/by-name/po/pomo/package.nix

Co-authored-by: Arne Keller <arne.keller@posteo.de>

fmt

fmt
---
 pkgs/by-name/po/pomo/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/po/pomo/package.nix

diff --git a/pkgs/by-name/po/pomo/package.nix b/pkgs/by-name/po/pomo/package.nix
new file mode 100644
index 000000000000..869588b34639
--- /dev/null
+++ b/pkgs/by-name/po/pomo/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  iana-etc,
+  libredirect,
+  stdenvNoCC,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pomo";
+  version = "1.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Bahaaio";
+    repo = "pomo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gQ7bHQGaQPujpOwVdcwKgiYQjUECi/Pjt5LKwa1v1J8=";
+  };
+
+  vendorHash = "sha256-kbTYq4Xc86bcmNMhInq1rwYTbGRmu2TEXT2e7bqT5YY=";
+
+  nativeCheckInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ libredirect.hook ];
+
+  preCheck = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
+  '';
+
+  meta = {
+    description = "Customizable TUI Pomodoro timer with ASCII art, progress bar, notifications, and stats";
+    homepage = "https://github.com/Bahaaio/pomo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mugaizzo
+    ];
+    mainProgram = "pomo";
+  };
+})
