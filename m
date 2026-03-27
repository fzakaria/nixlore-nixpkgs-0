From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fail2ban-ui: init at 1.4.9
Date: Fri, 27 Mar 2026 17:14:29 +0000
Message-ID: <504161.patch.69fd34b0c4d1@nixpkgs.nixlore.dev>
In-Reply-To: <504161@nixpkgs.nixlore.dev>
References: <504161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504161/commits/69fd34b0c4d193d2f0213416ff3f6e36a861f6bc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/fa/fail2ban-ui/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/fa/fail2ban-ui/package.nix

diff --git a/pkgs/by-name/fa/fail2ban-ui/package.nix b/pkgs/by-name/fa/fail2ban-ui/package.nix
new file mode 100644
index 000000000000..08aff1d24460
--- /dev/null
+++ b/pkgs/by-name/fa/fail2ban-ui/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "fail2ban-ui";
+  version = "1.4.9";
+
+  src = fetchFromGitHub {
+    owner = "swissmakers";
+    repo = "fail2ban-ui";
+    rev = "v.${finalAttrs.version}";
+    sha256 = "sha256-zss+bsilPN7pLap3MmUK3xCIdakArVMQZt87ajtfUyM=";
+  };
+
+  vendorHash = "sha256-8HGWl2BgI39MkQIloBtatHxGDPcKj7uNBFu0vJGbYnY=";
+
+  # They name their main binary "server" O.o
+  postInstall = ''
+    mv $out/bin/server $out/bin/${finalAttrs.meta.mainProgram}
+  '';
+
+  meta = {
+    description = "swissmade web interface for operating Fail2Ban across one or more Linux hosts";
+    longDescription = ''
+      Fail2Ban UI is a swissmade web interface for operating Fail2Ban across
+      one or more Linux hosts. It provides a central place to review bans,
+      search and unban IPs, manage jails and filters, and receive
+      notifications.
+    '';
+    homepage = "https://github.com/swissmakers/fail2ban-ui";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    mainProgram = "fail2ban-ui";
+  };
+})
