From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-rtorrent-exporter: init at 1.7.0
Date: Sat, 18 Apr 2026 06:02:31 +0000
Message-ID: <511086.patch.a8fac3dd2e9b@nixpkgs.nixlore.dev>
In-Reply-To: <511086@nixpkgs.nixlore.dev>
References: <511086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511086/commits/a8fac3dd2e9b6755eb1c981ac694c8edd95429f1
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-rtorrent-exporter/package.nix  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-rtorrent-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-rtorrent-exporter/package.nix b/pkgs/by-name/pr/prometheus-rtorrent-exporter/package.nix
new file mode 100644
index 000000000000..bcceb061b791
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-rtorrent-exporter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  __structuredAttrs = true;
+
+  pname = "prometheus-rtorrent-exporter";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "aauren";
+    repo = "rtorrent-exporter";
+    rev = "v${version}";
+    hash = "sha256-hlqlRTZGJ3kg4kvgmORGrhvQrUh4kFXl372LsqisE0U=";
+  };
+
+  vendorHash = "sha256-rIXqoGPgaP65yf8r4+n73+Ie0b5uiWCr/fo6YCZ1rGY=";
+
+  ldflags = [
+    "-X github.com/aauren/rtorrent-exporter/cmd.Version=v${version}"
+    "-X github.com/aauren/rtorrent-exporter/cmd.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) rtorrent;
+  };
+
+  meta = {
+    description = "Prometheus exporter for rTorrent";
+    homepage = "https://github.com/aauren/rtorrent-exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ananthb ];
+    mainProgram = "rtorrent-exporter";
+  };
+}
