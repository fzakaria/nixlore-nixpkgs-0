From: "fschn90" <79014934+fschn90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus-adguard-exporter: init at 1.2.1
Date: Tue, 10 Feb 2026 16:02:30 +0000
Message-ID: <489129.patch.7778092585dc@nixpkgs.nixlore.dev>
In-Reply-To: <489129@nixpkgs.nixlore.dev>
References: <489129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489129/commits/7778092585dc4963c00bb45ef9889870846ff7f2
X-GitHub-Login: fschn90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-adguard-exporter/package.nix   | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-adguard-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-adguard-exporter/package.nix b/pkgs/by-name/pr/prometheus-adguard-exporter/package.nix
new file mode 100644
index 000000000000..65c37342e130
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-adguard-exporter/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nixosTests
+,
+}:
+
+buildGoModule rec {
+  pname = "adguard-exporter";
+  version = "1.2.1";
+  rev = "v${version}";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "henrywhitaker3";
+    repo = "adguard-exporter";
+    sha256 = "sha256-OltYzxBOOcaW3oYNFvxxjG1qRvuLaZfReSeQaNGiRDc=";
+  };
+
+  vendorHash = "sha256-fDSR0+INsVBD5XauPdSETMNJZkrIbpKwZ/6Tb2Po4fY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=${rev}"
+    "-X github.com/prometheus/common/version.Branch=unknown"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+  ];
+
+  meta = with lib; {
+    description = "A Prometheus exporter for AdGuard Home.";
+    mainProgram = "adguard-exporter";
+    homepage = "https://github.com/henrywhitaker3/adguard-exporter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      fschn90
+    ];
+  };
+}
