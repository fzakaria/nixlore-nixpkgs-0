From: "joschi" <joschi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-builder: 0.135.0 -> 0.142.0
Date: Wed, 26 Nov 2025 23:18:31 +0000
Message-ID: <450884.c3583518589@nixpkgs.nixlore.dev>
In-Reply-To: <450884@nixpkgs.nixlore.dev>
References: <450884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450884#issuecomment-3583518589
X-GitHub-Login: joschi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a small patch release (v0.140.1) for OpenTelemetry Collector Contrib.

This diff works for me:
```diff
diff --git pkgs/tools/misc/opentelemetry-collector/builder.nix pkgs/tools/misc/opentelemetry-collector/builder.nix
index 96b413748..afcf94094 100644
--- pkgs/tools/misc/opentelemetry-collector/builder.nix
+++ pkgs/tools/misc/opentelemetry-collector/builder.nix
@@ -7,17 +7,17 @@ buildGoModule rec {
   pname = "ocb";
   # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
   # whenever that version changes.
-  version = "0.135.0";
+  version = "0.140.1";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-collector";
     rev = "cmd/builder/v${version}";
-    hash = "sha256-ntRWAYbVbtZBqewXx4+YCZspRr+wSE2iGgmH8PEfj5o=";
+    hash = "sha256-0aEPCFruqYrmlQFPEy0F/Zaazu/ErHy6cY+GFgF+6o8=";
   };
 
   sourceRoot = "${src.name}/cmd/builder";
-  vendorHash = "sha256-my52TJ2D9RXbIqSaY4PHwrYVd93dXXeg/srXHt1jcoI=";
+  vendorHash = "sha256-1k4FaMxykZ0b5em/4+1dpxQLZNinxqiNzEiGRKWRQ64=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
diff --git pkgs/tools/misc/opentelemetry-collector/releases.nix pkgs/tools/misc/opentelemetry-collector/releases.nix
index dea4fe118..193e8c769 100644
--- pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -26,7 +26,7 @@ let
     owner = "open-telemetry";
     repo = "opentelemetry-collector-releases";
     rev = "v${version}";
-    hash = "sha256-/I6kYm/j2hO2OAZaWVIRYI1ejBTGMI3PzTjRLcmwziQ=";
+    hash = "sha256-YwrEp034YRdpg/nntpPcSMwSDsFHLCaHXyO9LaY8AZ0=";
   };
 
   # Then from this src, we use the tool to generate some go code, including
@@ -149,26 +149,26 @@ in
 lib.recurseIntoAttrs {
   otelcol = mkDistribution {
     name = "otelcol";
-    sourceHash = "sha256-XGQIHkRfCSdEnZlhodN38BKZGkgOPuUnxveG4yX0rMw=";
-    vendorHash = "sha256-0i+eHVBwYvEKf4kXfyOuN/gEkDk2/5s7+3HQjYCtI94=";
+    sourceHash = "sha256-pMND0+kaSGyuCuzf8XbzKM4+ScgRnLDBF6sVDjyZXNA=";
+    vendorHash = "sha256-gysfSNWIkQQA0k4wDzCs9uPMilnAKDoYpOO7rk+rErI=";
   };
 
   otelcol-contrib = mkDistribution {
     name = "otelcol-contrib";
-    sourceHash = "sha256-87VmiafluGem4p5hRP+UmPuSJeXdXjZkubWzqhXtyJg=";
-    vendorHash = "sha256-/qSXvt8oQ0C3V49an7TNUw0bcNVnXd5Qmz5oCRp+KTE=";
+    sourceHash = "sha256-4OxKSdeJpD89rsTZ2tBeT9HecXlw0qtnivg3+M15ZTI=";
+    vendorHash = "sha256-Q6CtYor5NfikZqNLEEQePjmfWb/ezkTYgJfwjt3Jdbs=";
     proxyVendor = true; # hash mismatch between linux and darwin
   };
 
   otelcol-k8s = mkDistribution {
     name = "otelcol-k8s";
-    sourceHash = "sha256-B5NbbQBIz3RZ/+jSxNhuY+zpfhHlg26cvUlMqlYXtq0=";
-    vendorHash = "sha256-2dGNrsskrCh76bTMuPYcRH+bMl/sE+KVn2mOqcF2PeI=";
+    sourceHash = "sha256-EKU/C4YHpt5k5piYvgdw+CQYBAfUyfe2/yje8I418OU=";
+    vendorHash = "sha256-bGa6THnFr2DmqmdgcJfE8CCziuC3k/7Jqlf3qWAhmEY=";
   };
 
   otelcol-otlp = mkDistribution {
     name = "otelcol-otlp";
-    sourceHash = "sha256-c83fzhC4XbvRHZ3XwXQgwsyW1TDiDs0T/bX3h53n2RE=";
-    vendorHash = "sha256-QVNQFsaACvlByQWwpl2emSIrL+how78WtU51YJ2AvAU=";
+    sourceHash = "sha256-SDHnnQUJaUeslbOjgRlwkOMuiE7vKsgiJGADXBP6noU=";
+    vendorHash = "sha256-ac49YNf3gPRXvIEs4OLmWFaf3F8waNNJLlOBK6kVLHk=";
   };
 }

```
