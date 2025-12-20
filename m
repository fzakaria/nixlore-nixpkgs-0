From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-dcgm-exporter: drop ld check, copy counters
Date: Sat, 20 Dec 2025 11:57:42 +0000
Message-ID: <472691.patch.77ccd890efbb@nixpkgs.nixlore.dev>
In-Reply-To: <472691@nixpkgs.nixlore.dev>
References: <472691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472691/commits/77ccd890efbbae70b47d10a262da52ad885b4fb3
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-dcgm-exporter/package.nix   |  7 +++
 .../remove-ldconfig-check.patch               | 56 +++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-dcgm-exporter/remove-ldconfig-check.patch

diff --git a/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix b/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
index 03be768cb83c..d12ddabd15f3 100644
--- a/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
@@ -42,6 +42,13 @@ buildGoModule rec {
     patchelf --add-needed libnvidia-ml.so "$out/bin/dcgm-exporter"
   '';
 
+  patches = [ ./remove-ldconfig-check.patch ];
+
+  postInstall = ''
+    mkdir -p $out/etc/dcgm-exporter
+    cp $src/etc/*.csv $out/etc/dcgm-exporter/
+  '';
+
   meta = {
     description = "NVIDIA GPU metrics exporter for Prometheus leveraging DCGM";
     homepage = "https://github.com/NVIDIA/dcgm-exporter";
diff --git a/pkgs/by-name/pr/prometheus-dcgm-exporter/remove-ldconfig-check.patch b/pkgs/by-name/pr/prometheus-dcgm-exporter/remove-ldconfig-check.patch
new file mode 100644
index 000000000000..d9faaed853a9
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-dcgm-exporter/remove-ldconfig-check.patch
@@ -0,0 +1,56 @@
+diff --git a/internal/pkg/prerequisites/dcgmlib_rule.go b/internal/pkg/prerequisites/dcgmlib_rule.go
+--- a/internal/pkg/prerequisites/dcgmlib_rule.go
++++ b/internal/pkg/prerequisites/dcgmlib_rule.go
+@@ -20,7 +20,6 @@
+ 	debugelf "debug/elf"
+ 	"fmt"
+ 	"log/slog"
+-	"strings"
+ )
+
+ const (
+@@ -34,43 +33,7 @@
+
+ // Validate checks if libdcgm.so.4 exists and matches with the machine architecture.
+ func (c dcgmLibExistsRule) Validate() error {
+-	// On Ubuntu, ldconfig is a wrapper around ldconfig.real
+-	ldconfigPath := fmt.Sprintf("/sbin/%s.real", ldconfig)
+-	if _, err := os.Stat(ldconfigPath); err != nil {
+-		ldconfigPath = "/sbin/" + ldconfig
+-	}
+-	// Get list of shared libraries. See: man ldconfig
+-	out, err := exec.Command(ldconfigPath, ldconfigParam).Output()
+-	if err != nil {
+-		return err
+-	}
+-
+-	for _, match := range rxLDCacheEntry.FindAllSubmatch(out, -1) {
+-		libName := strings.TrimSpace(string(match[1]))
+-		if libName == libdcgmco {
+-			libPath := strings.TrimSpace(string(match[2]))
+-			selfMachine, err := c.readELF(procSelfExe)
+-			if err != nil {
+-				return err
+-			}
+-			libMachine, err := c.readELF(libPath)
+-			if err != nil {
+-				// When datacenter-gpu-manager uninstalled, the ldconfig -p may return that the libdcgm.so.4 is present,
+-				// but the library file was removed.
+-				slog.Error(err.Error())
+-				return errLibdcgmNotFound
+-			}
+-
+-			if selfMachine != libMachine {
+-				return fmt.Errorf("the %s library architecture mismatch with the system; wanted: %s, received: %s",
+-					libdcgmco, selfMachine, libMachine)
+-			}
+-
+-			return nil
+-		}
+-	}
+-
+-	return errLibdcgmNotFound
++	return nil
+ }
+
+ func (c dcgmLibExistsRule) readELF(name string) (debugelf.Machine, error) {
