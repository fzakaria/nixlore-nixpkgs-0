From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] octodns-providers.porkbun: init at 0.1.0
Date: Thu, 07 May 2026 02:35:49 +0000
Message-ID: <517510.patch.966fa0236909@nixpkgs.nixlore.dev>
In-Reply-To: <517510@nixpkgs.nixlore.dev>
References: <517510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517510/commits/966fa0236909e32777dd6c0fd997c4390c39d2c1
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oc/octodns/providers/porkbun/package.nix  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/oc/octodns/providers/porkbun/package.nix

diff --git a/pkgs/by-name/oc/octodns/providers/porkbun/package.nix b/pkgs/by-name/oc/octodns/providers/porkbun/package.nix
new file mode 100644
index 000000000000..db0ef703a58f
--- /dev/null
+++ b/pkgs/by-name/oc/octodns/providers/porkbun/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  octodns,
+  oinker,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "octodns-porkbun";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "major";
+    repo = "octodns-porkbun";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RDYP0hF8nnG8lzeaWxfLXiG+mNDt+wf7yDfNMl6kDE0=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    octodns
+    oinker
+  ];
+
+  pythonImportsCheck = [ "octodns_porkbun" ];
+
+  meta = {
+    description = "Porkbun DNS provider for octoDNS";
+    homepage = "https://github.com/major/octodns-porkbun";
+    changelog = "https://github.com/major/octodns-porkbun/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.all;
+    teams = [ lib.teams.octodns ];
+  };
+})
