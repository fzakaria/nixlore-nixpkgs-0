From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus-fail2ban-exporter: init at 0.10.3
Date: Wed, 25 Feb 2026 21:40:52 +0000
Message-ID: <494160.patch.64200a80613c@nixpkgs.nixlore.dev>
In-Reply-To: <494160@nixpkgs.nixlore.dev>
References: <494160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494160/commits/64200a80613cda3654d6bc570d15274192f76fd0
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-fail2ban-exporter/package.nix  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-fail2ban-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-fail2ban-exporter/package.nix b/pkgs/by-name/pr/prometheus-fail2ban-exporter/package.nix
new file mode 100644
index 000000000000..115b97b10d41
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-fail2ban-exporter/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-fail2ban-exporter";
+  version = "0.10.3";
+
+  src = fetchFromGitLab {
+    owner = "hctrdev";
+    repo = "fail2ban-prometheus-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CyYGY6SovnvgExB22G+LEKRDRzbDZWhWUjctJMkprYs=";
+  };
+
+  vendorHash = "sha256-ogdRXbS1EG402qlnj5SfuI/1P/Pi0+xwJrJsc6vwdds=";
+
+  ldflags = [ "-s" ];
+
+  meta = {
+    description = "Collect and export metrics on Fail2Ban";
+    homepage = "https://gitlab.com/hctrdev/fail2ban-prometheus-exporter";
+    license = lib.licenses.mit;
+    mainProgram = "fail2ban-prometheus-exporter";
+    maintainers = with lib.maintainers; [
+      bartoostveen
+    ];
+  };
+})
