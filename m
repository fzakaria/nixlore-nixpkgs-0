From: "b2dennis" <dennis.winghardtdd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] storii: init at 0-unstable-2025-09-26
Date: Fri, 26 Sep 2025 16:45:27 +0000
Message-ID: <446398.patch.92d345551b84@nixpkgs.nixlore.dev>
In-Reply-To: <446398@nixpkgs.nixlore.dev>
References: <446398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446398/commits/92d345551b84f50cd78d986dae4a718eab2bd9eb
X-GitHub-Login: b2dennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/storii/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/st/storii/package.nix

diff --git a/pkgs/by-name/st/storii/package.nix b/pkgs/by-name/st/storii/package.nix
new file mode 100644
index 000000000000..2d2a176f8eba
--- /dev/null
+++ b/pkgs/by-name/st/storii/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  xorg,
+}:
+
+buildGoModule rec {
+  pname = "storii";
+  version = "0-unstable-2025-09-26";
+
+  src = fetchFromGitHub {
+    owner = "b2dennis";
+    repo = "storii";
+    rev = "da5d8ce2b12bd68a1b8a348202dc6f6b81f79c3c";
+    hash = "sha256-7/bvthvx1BX+krcXv6x68DMdiraYr0R8h9D/eOZD4Ew=";
+  };
+
+  vendorHash = "sha256-lsRchL36mpOAY21qqTQ4+lhIpvoQq/jksBNWgqD5xo4=";
+
+  subPackages = [ "cmd/storii-cli" ];
+
+  buildInputs = [
+    xorg.libX11
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    mv $out/bin/storii-cli $out/bin/storii
+  '';
+
+  meta = {
+    description = "Secret manager written in golang";
+    homepage = "https://github.com/b2dennis/storii";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ b2dennis ];
+    mainProgram = "storii";
+    platforms = lib.platforms.linux;
+  };
+}
