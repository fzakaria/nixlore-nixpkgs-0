From: "Bruno Paz" <184563+brpaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-test-html-report: init at 0.1.3
Date: Sat, 27 Sep 2025 16:53:13 +0000
Message-ID: <446710.patch.3d7da70fe3d4@nixpkgs.nixlore.dev>
In-Reply-To: <446710@nixpkgs.nixlore.dev>
References: <446710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446710/commits/3d7da70fe3d4106e4d748a8416f6c2af575f2b56
X-GitHub-Login: brpaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix format
---
 .../go/go-test-html-report/package.nix        | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/go/go-test-html-report/package.nix

diff --git a/pkgs/by-name/go/go-test-html-report/package.nix b/pkgs/by-name/go/go-test-html-report/package.nix
new file mode 100644
index 000000000000..d1431ff03e78
--- /dev/null
+++ b/pkgs/by-name/go/go-test-html-report/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "go-test-html-report";
+  version = "0.1.3";
+  commit = "7da29ba48cc98393e14968fab1ccfd3f5e9da30e";
+
+  src = fetchFromGitHub {
+    owner = "brpaz";
+    repo = pname;
+    rev = "${version}";
+    hash = "sha256-qPsXYTyoiKV7CondIPUERKmAnPtfZRlxVJ6E5I+ms1I=";
+  };
+  vendorHash = "sha256-KkTloTW0IhdULyOm3OB+LHKa7phYGJa1Pmf6nfmAsd0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.commit=${commit}"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/go-test-html-report" ];
+
+  meta = with lib; {
+    description = "Generate HTML test reports from 'go test -json' output";
+    homepage = "https://github.com/brpaz/go-test-html-report";
+    license = licenses.mit;
+    maintainers = with maintainers; [ brpaz ];
+    mainProgram = "go-test-html-report";
+  };
+}
