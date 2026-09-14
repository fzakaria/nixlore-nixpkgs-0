From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rogitproxy: init at 0-unstable-2026-11-21
Date: Mon, 14 Sep 2026 09:21:26 +0000
Message-ID: <563144.patch.0908a850e99c@nixpkgs.nixlore.dev>
In-Reply-To: <563144@nixpkgs.nixlore.dev>
References: <563144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563144/commits/0908a850e99cc3b95d90065f49be24852e7df283
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogitproxy/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ro/rogitproxy/package.nix

diff --git a/pkgs/by-name/ro/rogitproxy/package.nix b/pkgs/by-name/ro/rogitproxy/package.nix
new file mode 100644
index 000000000000..e569bfbd7d5f
--- /dev/null
+++ b/pkgs/by-name/ro/rogitproxy/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  openssh,
+}:
+
+buildGoModule {
+  pname = "rogitproxy";
+  version = "0-unstable-2026-11-21";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tailscale";
+    repo = "rogitproxy";
+    rev = "e16c8c66946a691a9577552719b397de2476b392";
+    hash = "sha256-+IqojurYdwCSgDvvHI0n7AWXdvcC9/vqSVaGgQPohvo=";
+  };
+
+  vendorHash = "sha256-3jWwr4mnd5IkAYMQnpbKvRPt9cSWqXW9pZI8N32IM0c=";
+
+  nativeCheckInputs = [
+    gitMinimal
+    openssh
+  ];
+
+  preCheck = ''
+    export GIT_AUTHOR_NAME="Test"
+    export GIT_AUTHOR_EMAIL="test@test"
+    export GIT_COMMITTER_NAME="Test"
+    export GIT_COMMITTER_EMAIL="test@test"
+  '';
+
+  meta = {
+    description = "Read-only Git protocol proxy for a Tailscale tailnet";
+    homepage = "https://github.com/tailscale/rogitproxy";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.squat ];
+    mainProgram = "rogitproxy";
+  };
+}
