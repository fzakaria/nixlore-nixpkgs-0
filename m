From: "Ton Sharp" <45160296+66Ton99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nerdctl: use home data root on darwin
Date: Thu, 09 Apr 2026 23:10:24 +0000
Message-ID: <508463.patch.1d271e09f157@nixpkgs.nixlore.dev>
In-Reply-To: <508463@nixpkgs.nixlore.dev>
References: <508463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508463/commits/1d271e09f157c5a6dca80dc83555d2ad1ef3b6c3
X-GitHub-Login: 66Ton99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdctl/package.nix | 82 +++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
index 11d6dc923d38..ae49d7ed3a9c 100644
--- a/pkgs/by-name/ne/nerdctl/package.nix
+++ b/pkgs/by-name/ne/nerdctl/package.nix
@@ -49,6 +49,88 @@ buildGoModule (finalAttrs: {
   # Many checks require a containerd socket and running nerdctl after it's built
   doCheck = false;
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cat > pkg/defaults/defaults_darwin.go <<'EOF'
+    /*
+       Copyright The containerd Authors.
+
+       Licensed under the Apache License, Version 2.0 (the "License");
+       you may not use this file except in compliance with the License.
+       You may obtain a copy of the License at
+
+           http://www.apache.org/licenses/LICENSE-2.0
+
+       Unless required by applicable law or agreed to in writing, software
+       distributed under the License is distributed on an "AS IS" BASIS,
+       WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+       See the License for the specific language governing permissions and
+       limitations under the License.
+    */
+
+    // This is a dummy file to allow usage of library functions
+    // on Darwin-based systems.
+    // All functions and variables are empty/no-ops
+
+    package defaults
+
+    import (
+      "os"
+      "path/filepath"
+
+      gocni "github.com/containerd/go-cni"
+    )
+
+    const (
+      AppArmorProfileName = ""
+      SeccompProfileName  = ""
+      Runtime             = ""
+    )
+
+    func CNIPath() string {
+      return gocni.DefaultCNIDir
+    }
+
+    func CNIRuntimeDir() (string, error) {
+      return "/var/run/cni", nil
+    }
+
+    func CNINetConfPath() string {
+      return gocni.DefaultNetDir
+    }
+
+    func DataRoot() string {
+      if home, err := os.UserHomeDir(); err == nil && home != "" {
+        return filepath.Join(home, ".local", "share", "nerdctl")
+      }
+      return "/var/lib/nerdctl"
+    }
+
+    func CgroupManager() string {
+      return ""
+    }
+
+    func CgroupnsMode() string {
+      return ""
+    }
+
+    func NerdctlTOML() string {
+      return "/etc/nerdctl/nerdctl.toml"
+    }
+
+    func HostsDirs() []string {
+      return []string{}
+    }
+
+    func HostGatewayIP() string {
+      return ""
+    }
+
+    func CDISpecDirs() []string {
+      return []string{"/etc/cdi", "/var/run/cdi"}
+    }
+    EOF
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/nerdctl \
       --prefix PATH : "${lib.makeBinPath ([ buildkit ] ++ extraPackages)}"${lib.optionalString stdenv.hostPlatform.isLinux '' \
