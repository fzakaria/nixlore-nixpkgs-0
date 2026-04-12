From: "chessMan" <71754779+mohitmishra786@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agentop: init at 0.1.1
Date: Sun, 12 Apr 2026 19:39:32 +0000
Message-ID: <509351.patch.50584835a57b@nixpkgs.nixlore.dev>
In-Reply-To: <509351@nixpkgs.nixlore.dev>
References: <509351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509351/commits/50584835a57bc484bbe94aa25574f9bbb79a2f09
X-GitHub-Login: mohitmishra786
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agentop/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ag/agentop/package.nix

diff --git a/pkgs/by-name/ag/agentop/package.nix b/pkgs/by-name/ag/agentop/package.nix
new file mode 100644
index 000000000000..9efe82491ecb
--- /dev/null
+++ b/pkgs/by-name/ag/agentop/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "agentop";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "mohitmishra786";
+    repo = "agentop";
+    rev = "v${version}";
+    hash = "sha256-7Wm9Y4M3saVRnRKZlfIlHbL5xTbVBms9BiwvBtblqlY=";
+  };
+
+  vendorHash = "sha256-xGmv9sg+MsAR3dpjBr4LlHoLTQig8MsfkwuimJoE/ow=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+  ];
+
+  meta = {
+    description = "Terminal dashboard for AI coding assistant sessions — token usage, cost, and cache efficiency";
+    homepage = "https://github.com/mohitmishra786/agentop";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "agentop";
+  };
+}
