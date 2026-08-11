From: "plrigaux" <491172+plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sysd-manager: init at 2.20.10
Date: Tue, 11 Aug 2026 19:50:38 +0000
Message-ID: <551594.patch.3cdd5c16d501@nixpkgs.nixlore.dev>
In-Reply-To: <551594@nixpkgs.nixlore.dev>
References: <551594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551594/commits/3cdd5c16d50157838d1f0f4fbeef7cb37deafc5a
X-GitHub-Login: plrigaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sysd-manager: init at 2.20.10
---
 pkgs/by-name/sy/sysd-manager/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
index 91127d3a567c..66d377dafe04 100644
--- a/pkgs/by-name/sy/sysd-manager/package.nix
+++ b/pkgs/by-name/sy/sysd-manager/package.nix
@@ -65,6 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     let
       conf_file = "$out/share/dbus-1/system.d/io.github.plrigaux.SysDManager.conf";
       service_file = "$out/lib/systemd/system/sysd-manager-proxy.service";
+      bus_name = "io.github.plrigaux.SysDManager";
     in
     ''
 
@@ -80,14 +81,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
       install -Dm644 sysd-manager-proxy/data/sysd-manager-proxy.service "${service_file}"
 
 
-      substituteInPlace "${conf_file}" "${service_file}" \
-        --replace-quiet '{BUS_NAME}' 'io.github.plrigaux.SysDManager' \
-        --replace-quiet '{DESTINATION}' 'io.github.plrigaux.SysDManager' \
-        --replace-quiet '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
-        --replace-quiet '{ENVIRONMENT}' "" \
-        --replace-quiet '{EXECUTABLE}' "$out/bin/sysd-manager-proxy" \
-        --replace-quiet '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
-        --replace-quiet '{SERVICE_ID}' 'sysd-manager-proxy'
+      substituteInPlace "${conf_file}" \
+        --replace-fail '{BUS_NAME}' "${bus_name}" \
+        --replace-fail '{DESTINATION}' "${bus_name}" \
+        --replace-fail '{INTERFACE}' "${bus_name}"
+
+      substituteInPlace "${service_file}" \
+        --replace-fail '{ENVIRONMENT}' "" \
+        --replace-fail '{EXECUTABLE}' "$out/bin/sysd-manager-proxy" \
+        --replace-fail '{DESTINATION}' "${bus_name}" \
+        --replace-fail '{SERVICE_ID}' 'sysd-manager-proxy'
 
       cp -r "./target/locale" "$out/share/"
     '';
