From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.saxonche: 12.9.0 -> 13.1.0
Date: Thu, 11 Jun 2026 16:16:27 +0000
Message-ID: <530779.patch.32be25861ab1@nixpkgs.nixlore.dev>
In-Reply-To: <530779@nixpkgs.nixlore.dev>
References: <530779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530779/commits/32be25861ab163ad343b664e94640f4d0b97b8ee
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Ensure CPython implementation
- Add support for free-threaded Python 3.14 (cp314t)
---
 .../python-modules/saxonche/default.nix       |  16 +--
 .../python-modules/saxonche/releases.json     | 114 ++++++++++--------
 .../python-modules/saxonche/update.py         |   3 +-
 3 files changed, 75 insertions(+), 58 deletions(-)

diff --git a/pkgs/development/python-modules/saxonche/default.nix b/pkgs/development/python-modules/saxonche/default.nix
index c0b51c52deb2..8b0bdb1e6b93 100644
--- a/pkgs/development/python-modules/saxonche/default.nix
+++ b/pkgs/development/python-modules/saxonche/default.nix
@@ -8,7 +8,8 @@
   zlib,
 }:
 let
-  pythonVersionNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
+  interpreter = "cp${lib.replaceString "." "" python.pythonVersion}";
+  abi = builtins.elemAt python.pythonABITags 2;
   inherit (stdenv.hostPlatform) system;
   releases = lib.importJSON ./releases.json;
 in
@@ -17,15 +18,16 @@ buildPythonPackage rec {
   inherit (releases) version;
   format = "wheel";
 
+  disabled = python.implementation != "cpython";
+
   src = fetchPypi {
     pname = "saxonche";
-    inherit version;
+    inherit version abi;
     format = "wheel";
-    python = "cp${pythonVersionNoDot}";
-    abi = "cp${pythonVersionNoDot}";
-    dist = "cp${pythonVersionNoDot}";
-    platform = releases."cp${pythonVersionNoDot}-${system}".platform or (throw "unsupported system");
-    hash = releases."cp${pythonVersionNoDot}-${system}".hash or (throw "unsupported system");
+    python = interpreter;
+    dist = interpreter;
+    platform = releases."${interpreter}-${abi}-${system}".platform or (throw "unsupported system");
+    hash = releases."${interpreter}-${abi}-${system}".hash or (throw "unsupported system");
   };
 
   dontBuild = true;
diff --git a/pkgs/development/python-modules/saxonche/releases.json b/pkgs/development/python-modules/saxonche/releases.json
index 9a6e61e21b78..4bafcd8745fb 100644
--- a/pkgs/development/python-modules/saxonche/releases.json
+++ b/pkgs/development/python-modules/saxonche/releases.json
@@ -1,99 +1,115 @@
 {
-  "version": "12.9.0",
-  "cp310-x86_64-darwin": {
+  "version": "13.1.0",
+  "cp310-cp310-x86_64-darwin": {
     "platform": "macosx_10_11_x86_64",
-    "hash": "sha256-SnYpDIY8EFfSkb3BynBB4ZH0+nZyPuWLNPXWR1CIMLY="
+    "hash": "sha256-h/RF6T+M2Klz2lLl6qdF+jZWCNIG5iwvE4kTsSm9B2g="
   },
-  "cp310-aarch64-darwin": {
+  "cp310-cp310-aarch64-darwin": {
     "platform": "macosx_11_0_arm64",
-    "hash": "sha256-3o9mr1BFQLZZCcpDZBxMmt88FD7XHJEBuJegXYBjaak="
+    "hash": "sha256-ClYmdpJGWrxyA4+P6x+zSxhJcPQSxaXM/w/SiXWWUnI="
   },
-  "cp310-aarch64-linux": {
+  "cp310-cp310-aarch64-linux": {
     "platform": "manylinux_2_24_aarch64",
-    "hash": "sha256-8nTz+9AWp4sle4wahXJKZL72OMfAP+moTJXBH3ILn5U="
+    "hash": "sha256-dRt3a2rC52h2F4rsrk23Dx+wIdCKqDh+C3pl6GbQBks="
   },
-  "cp310-x86_64-linux": {
+  "cp310-cp310-x86_64-linux": {
     "platform": "manylinux_2_24_x86_64",
-    "hash": "sha256-ITbgS01T8huu8QAUw2SHSCQgWdeoghX+UAsOVL2c4ww="
+    "hash": "sha256-oznf9R9fBzMgfQumdoqcOQuST/BcWmLicM53jfqfk7g="
   },
-  "cp311-x86_64-darwin": {
+  "cp311-cp311-x86_64-darwin": {
     "platform": "macosx_10_11_x86_64",
-    "hash": "sha256-C+swRRRBF43QEVkjQp/0M00phpr+/PcDoesjIEuuS8o="
+    "hash": "sha256-CC/Cbb9SlKZg1BSW+D2+Lmuu84ROJ7xwiHb2UOVLHu0="
   },
-  "cp311-aarch64-darwin": {
+  "cp311-cp311-aarch64-darwin": {
     "platform": "macosx_11_0_arm64",
-    "hash": "sha256-DlHMuRRdBtkYdEGok8PomfSHcRXHuVpqKCM4rek5prg="
+    "hash": "sha256-DemCcncctdJEGSYt2AaiyM5/8bAVENKfubjePHsS8v0="
   },
-  "cp311-aarch64-linux": {
+  "cp311-cp311-aarch64-linux": {
     "platform": "manylinux_2_24_aarch64",
-    "hash": "sha256-ZWN2m242Q8u/cZ8rHzipx0YdfY3elQGnfFuFbCemGOI="
+    "hash": "sha256-4Kc8QCzR+peri6rhiyvtHwOKFHR5rJD7UohbG2GuBGU="
   },
-  "cp311-x86_64-linux": {
+  "cp311-cp311-x86_64-linux": {
     "platform": "manylinux_2_24_x86_64",
-    "hash": "sha256-hlqyyA2T1wSBZmKdE0KJ4TY+wUd3ADuTd5pFeY5C4MY="
+    "hash": "sha256-Ig4I9SpZwMMRWFJ8/AWwt1IiIY1SqdB0PkywcldPSik="
   },
-  "cp312-x86_64-darwin": {
+  "cp312-cp312-x86_64-darwin": {
     "platform": "macosx_10_11_x86_64",
-    "hash": "sha256-wDl0O7SuQgqkzar66IBIqXNdP6jns9iS0orklSjbo7E="
+    "hash": "sha256-T+iK42v0khed2Ewm2ymfGbBpf5Y6FlHS5MsbrUDgx4o="
   },
-  "cp312-aarch64-darwin": {
+  "cp312-cp312-aarch64-darwin": {
     "platform": "macosx_11_0_arm64",
-    "hash": "sha256-mXKva5ajdH5Lb6enbgNtK8SDEI3HH+ufeA7OUeNOBr4="
+    "hash": "sha256-xE2cQVxEuLP1hLb8+VktX+Mc/DCvhCNuXdEsSdoI82E="
   },
-  "cp312-aarch64-linux": {
+  "cp312-cp312-aarch64-linux": {
     "platform": "manylinux_2_24_aarch64",
-    "hash": "sha256-Us12nO+baJ731z1Jfs/Lr3m+CuH1GtcZDMK6awsFw/E="
+    "hash": "sha256-ojh+FCyhemK8kn30p6B4H++pJ/DoXxnhrUoTy2kfWlA="
   },
-  "cp312-x86_64-linux": {
+  "cp312-cp312-x86_64-linux": {
     "platform": "manylinux_2_24_x86_64",
-    "hash": "sha256-SQ8w6UhnUPagZt4rRnEU39bhTSPIzmRcrWTmY/WASQo="
+    "hash": "sha256-7fb/PDiDNDr9TpBxSwL8GeVWzFJ+qNj1KKOB1duZQIw="
   },
-  "cp313-x86_64-darwin": {
+  "cp313-cp313-x86_64-darwin": {
     "platform": "macosx_10_11_x86_64",
-    "hash": "sha256-pnAVA41KuwOaUbk1ry6YaoMTj5/ibIPyiOlydkS/g9c="
+    "hash": "sha256-hA0XoC0L94FApS1u7Qco7bo39E/+YSiXo9uqCULU3Rg="
   },
-  "cp313-aarch64-darwin": {
+  "cp313-cp313-aarch64-darwin": {
     "platform": "macosx_11_0_arm64",
-    "hash": "sha256-uqw/nArOticdA6hwBfbFMaq6wjserj7ssdxl1/iBfpE="
+    "hash": "sha256-nHX/3GFDxHOPxdJPalroPv1VVUQ6W1NEHZs3fHBP+3I="
   },
-  "cp313-aarch64-linux": {
+  "cp313-cp313-aarch64-linux": {
     "platform": "manylinux_2_24_aarch64",
-    "hash": "sha256-Wxap5a54viT4PaaixeaYtZyk3o9ogAIvBRNRFwtp+dA="
+    "hash": "sha256-dom3cvxiuNs327usHIQjPVAltA0Cvx4udk9v9TknU54="
   },
-  "cp313-x86_64-linux": {
+  "cp313-cp313-x86_64-linux": {
     "platform": "manylinux_2_24_x86_64",
-    "hash": "sha256-t9KV3erj58NVz1MDXsR6HbMBqLm8kXY2+JO1ajGkgYc="
+    "hash": "sha256-ehhYoLMXYPIuFi8Sks9KduXmD5hSxNE/6r9Pkand7uM="
   },
-  "cp314-aarch64-darwin": {
+  "cp314-cp314-aarch64-darwin": {
     "platform": "macosx_11_0_arm64",
-    "hash": "sha256-O0UUZ3D2RZ4QxwkR/SjodB/NLN4HtTY58gCPmNWxUGc="
+    "hash": "sha256-xxfLddJCD7efhYnn5+9qdOI4y3X0J0K4jSsAfQUA6fY="
   },
-  "cp314-x86_64-darwin": {
+  "cp314-cp314-x86_64-darwin": {
     "platform": "macosx_11_0_x86_64",
-    "hash": "sha256-y1k0A3c3+3ly9T6UCBZfGHxOzqXvIT/NvCG3hvRnp4Q="
+    "hash": "sha256-TPr+pSyGjWH/L0bjm1Di4XGV4zwHUA/AETb7kBSDTIE="
   },
-  "cp314-aarch64-linux": {
+  "cp314-cp314-aarch64-linux": {
     "platform": "manylinux_2_24_aarch64",
-    "hash": "sha256-oaebbnE665TMMIFSU73pbG36vo6m8hSWntDkrmCYD2g="
+    "hash": "sha256-pQ2diOmDJbj83eT5H2ASieWfzmOrs6+qzIaxkMizilg="
   },
-  "cp314-x86_64-linux": {
+  "cp314-cp314-x86_64-linux": {
     "platform": "manylinux_2_24_x86_64",
-    "hash": "sha256-tq0/kHqHERdyuIexF1QrT9AwJTwjaxu3GQKXLO/PVdo="
+    "hash": "sha256-+IAn8tSzFdFrgiDjIWPUkw9xA+bQa9pz+Rhkq408JEE="
   },
-  "cp39-x86_64-darwin": {
+  "cp314-cp314t-aarch64-darwin": {
+    "platform": "macosx_11_0_arm64",
+    "hash": "sha256-XjHsn1QC8yRn8V+GYef/EEZlHkkbT0YX0DH5sKwXBFc="
+  },
+  "cp314-cp314t-x86_64-darwin": {
+    "platform": "macosx_11_0_x86_64",
+    "hash": "sha256-cN/XcKJDyJ4KcmvmSSBTSwsw9DPXZV/AusOs1OXyU/w="
+  },
+  "cp314-cp314t-aarch64-linux": {
+    "platform": "manylinux_2_24_aarch64",
+    "hash": "sha256-cBUZ0EVocAFZkvmDYcXCIYE3i40yXoLsB96ZC6UALhA="
+  },
+  "cp314-cp314t-x86_64-linux": {
+    "platform": "manylinux_2_24_x86_64",
+    "hash": "sha256-0Y0ypp8FZ1CfCfl5BjtpmBm6yyY5/IqWGV5kfm2Uzow="
+  },
+  "cp39-cp39-x86_64-darwin": {
     "platform": "macosx_10_11_x86_64",
-    "hash": "sha256-FhKq8g/NedtAhhVoxxJqIg3iPreWXJQXM6CADOQmqts="
+    "hash": "sha256-IPTKv5az2k9bqnIr3pjCMYugNcY4Ew7Fho/uotheu5o="
   },
-  "cp39-aarch64-darwin": {
+  "cp39-cp39-aarch64-darwin": {
     "platform": "macosx_11_0_arm64",
-    "hash": "sha256-9zNMcbScwKokc+sXvM1GH4GBE3Nsvm8kl/KKNbCqOxQ="
+    "hash": "sha256-4pigAM0Bk92x1sZekCWkX5fFwDqkE9Dt5u/gjhsjz/o="
   },
-  "cp39-aarch64-linux": {
+  "cp39-cp39-aarch64-linux": {
     "platform": "manylinux_2_24_aarch64",
-    "hash": "sha256-+fpWZqMiOOUJpLpEDYXF8aIHhq9Hn8wlXqYc5Cb9NHc="
+    "hash": "sha256-FrUVsrlIrWDT+mq6TvLnCEfVI6MsVOqStAEHuBGUgvo="
   },
-  "cp39-x86_64-linux": {
+  "cp39-cp39-x86_64-linux": {
     "platform": "manylinux_2_24_x86_64",
-    "hash": "sha256-37G/UxcYnNQKbaxJaN8D4TuA2UbDJK/EgAlx4G/3VP0="
+    "hash": "sha256-PfqnFJD2LOnTl0KjLg/JI6YhrZyU4g1hDRAGuC9ES2c="
   }
 }
diff --git a/pkgs/development/python-modules/saxonche/update.py b/pkgs/development/python-modules/saxonche/update.py
index 87489705c575..933c629e30ca 100755
--- a/pkgs/development/python-modules/saxonche/update.py
+++ b/pkgs/development/python-modules/saxonche/update.py
@@ -24,7 +24,6 @@ version = resp["info"]["version"]
 wheels["version"] = version
 
 for file in resp["urls"]:
-    python_version: str = file["python_version"]  # for example "cp310"
     _, _, _, tags = parse_wheel_filename(file["filename"])
     (tag,) = tags  # There should only be one tag, take it from the frozenset
     platform = tag.platform
@@ -46,7 +45,7 @@ for file in resp["urls"]:
     hex_hash: str = file["digests"]["sha256"]
     sri_hash = f"sha256-{base64.b64encode(bytes.fromhex(hex_hash)).decode('utf-8')}"
 
-    wheels[f"{python_version}-{isa}-{os}"] = {
+    wheels[f"{tag.interpreter}-{tag.abi}-{isa}-{os}"] = {
         "platform": platform,
         "hash": sri_hash,
     }
