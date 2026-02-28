From: "Dave" <dave@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init ntfy-sh-client at 1.0.3
Date: Sat, 28 Feb 2026 23:15:38 +0000
Message-ID: <495344.patch.30406d333063@nixpkgs.nixlore.dev>
In-Reply-To: <495344@nixpkgs.nixlore.dev>
References: <495344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495344/commits/30406d333063a844cf5556f8d3092b048796e1f4
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy-sh-client/package.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntfy-sh-client/package.nix

diff --git a/pkgs/by-name/nt/ntfy-sh-client/package.nix b/pkgs/by-name/nt/ntfy-sh-client/package.nix
new file mode 100644
index 000000000000..b9b00b2b4e3f
--- /dev/null
+++ b/pkgs/by-name/nt/ntfy-sh-client/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  curl,
+}:
+
+stdenv.mkDerivation {
+  pname = "ntfy-sh-client";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "virusdave";
+    repo = "ntfy-sh-client";
+    rev = "v1.0.2";
+    hash = "sha256-gwtXDTzhjVRqCBiqM0k7+awppQbSn7NN/mH3ldNFb1s=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ curl ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ntfy-sh-client.sh $out/bin/ntfy-sh-client
+    chmod +x $out/bin/ntfy-sh-client
+
+    wrapProgram $out/bin/ntfy-sh-client \
+      --prefix PATH : ${lib.makeBinPath [ curl ]}
+  '';
+
+  meta = {
+    description = "A convenience flake CLI wrapper around curl for using ntfy.sh alerting";
+    homepage = "https://github.com/virusdave/ntfy-sh-client";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ virusdave ];
+    platforms = lib.platforms.all;
+    mainProgram = "ntfy-sh-client";
+  };
+}
