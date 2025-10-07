From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-openbaod: init at 0.0.0-unstable-2025-11-17
Date: Tue, 07 Oct 2025 17:20:17 +0000
Message-ID: <449574.patch.68fe18a039fd@nixpkgs.nixlore.dev>
In-Reply-To: <449574@nixpkgs.nixlore.dev>
References: <449574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449574/commits/68fe18a039fd3503313a4ab4c650ee4876ea53fd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 pkgs/by-name/sy/systemd-openbaod/package.nix | 25 ++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/sy/systemd-openbaod/package.nix

diff --git a/pkgs/by-name/sy/systemd-openbaod/package.nix b/pkgs/by-name/sy/systemd-openbaod/package.nix
new file mode 100644
index 000000000000..363e0eae4409
--- /dev/null
+++ b/pkgs/by-name/sy/systemd-openbaod/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
+buildGoModule {
+  pname = "systemd-openbaod";
+  version = "0.0.0-unstable-2025-10-06";
+  src = fetchFromGitea {
+    domain = "git.lix.systems";
+    owner = "the-distro";
+    repo = "systemd-openbao";
+    rev = "93fa80b0687ffb9c4507694be06b0148ba8966c2";
+    hash = "sha256-8Us8WbEC9L7VdHT3gd7OYqJdGi7WWyV6gLMXR6n2TMg=";
+  };
+  vendorHash = null;
+  meta = {
+    description = "Proxy for secrets between systemd services and openbao";
+    homepage = "https://git.lix.systems/the-distro/systemd-openbao.git";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kiara ];
+    platforms = lib.platforms.unix;
+    mainProgram = "systemd-openbaod";
+  };
+}
