From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trurl: fix tests with curl 8.21.0
Date: Thu, 23 Jul 2026 13:58:32 +0000
Message-ID: <544865.patch.cda95d4396c0@nixpkgs.nixlore.dev>
In-Reply-To: <544865@nixpkgs.nixlore.dev>
References: <544865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544865/commits/cda95d4396c0298407af419ac1ca9ba66ec1b45b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #543817

(cherry picked from commit ca615838aa11a5ec055a55a185d972a4c3d7137c)
---
 pkgs/by-name/tr/trurl/package.nix             |   2 +-
 .../tr/trurl/tests-uppercase-hex.patch        | 208 ++++++++++++++++--
 2 files changed, 187 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/tr/trurl/package.nix b/pkgs/by-name/tr/trurl/package.nix
index 345b14b03c74..09e53d2f4e35 100644
--- a/pkgs/by-name/tr/trurl/package.nix
+++ b/pkgs/by-name/tr/trurl/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
       url = "https://github.com/curl/trurl/commit/f22a2c45956f35702e437fb83ac05376f1956ec5.patch";
       hash = "sha256-7CkUs5tMk77WKc7SlgE2NslHtU5cViKSGhHj3IBlpWo=";
     })
-    # https://github.com/curl/trurl/pull/441
+    # https://github.com/curl/trurl/pull/441 + fix for more tests
     ./tests-uppercase-hex.patch
   ];
 
diff --git a/pkgs/by-name/tr/trurl/tests-uppercase-hex.patch b/pkgs/by-name/tr/trurl/tests-uppercase-hex.patch
index 8308b8e2c15f..5e8e61fa6f51 100644
--- a/pkgs/by-name/tr/trurl/tests-uppercase-hex.patch
+++ b/pkgs/by-name/tr/trurl/tests-uppercase-hex.patch
@@ -1,37 +1,66 @@
+diff --git a/tests.json b/tests.json
+index 891271c..c8606b0 100644
 --- a/tests.json
 +++ b/tests.json
-@@ -749,6 +749,7 @@
-                 "query=user=me"
+@@ -473,12 +473,27 @@
+                 "https://example.com/#%2e%61%13%Fa"
              ]
          },
 +        "excludes": ["uppercase-hex"],
          "expected": {
-             "stdout": "https://curl.se/hello?user%3dme\n",
+             "stdout": "https://example.com/#.a%13%fa\n",
              "stderr": "",
-@@ -761,6 +762,22 @@
-                 "--url",
-                 "https://curl.se/hello",
-                 "--set",
-+                "query=user=me"
+             "returncode": 0
+         }
+     },
++    {
++        "input": {
++            "arguments": [
++                "--url",
++                "https://example.com/#%2e%61%13%Fa"
 +            ]
 +        },
 +        "required": ["uppercase-hex"],
 +        "expected": {
-+            "stdout": "https://curl.se/hello?user%3Dme\n",
++            "stdout": "https://example.com/#.a%13%FA\n",
 +            "stderr": "",
 +            "returncode": 0
 +        }
 +    },
+     {
+         "input": {
+             "arguments": [
+@@ -749,12 +764,29 @@
+                 "query=user=me"
+             ]
+         },
++        "excludes": ["uppercase-hex"],
+         "expected": {
+             "stdout": "https://curl.se/hello?user%3dme\n",
+             "stderr": "",
+             "returncode": 0
+         }
+     },
 +    {
 +        "input": {
 +            "arguments": [
 +                "--url",
 +                "https://curl.se/hello",
 +                "--set",
-                 "fragment= hello"
-             ]
-         },
-@@ -2132,6 +2149,7 @@
++                "query=user=me"
++            ]
++        },
++        "required": ["uppercase-hex"],
++        "expected": {
++            "stdout": "https://curl.se/hello?user%3Dme\n",
++            "stderr": "",
++            "returncode": 0
++        }
++    },
+     {
+         "input": {
+             "arguments": [
+@@ -2132,12 +2164,33 @@
                  "query:=a&b&a%26b"
              ]
          },
@@ -39,10 +68,12 @@
          "expected": {
              "stdout": "http://localhost/ABC%5c%5c?a&b&a%26b\n",
              "returncode": 0,
-@@ -2141,6 +2159,26 @@
-     {
-         "input": {
-             "arguments": [
+             "stderr": ""
+         }
+     },
++    {
++        "input": {
++            "arguments": [
 +                "-s",
 +                "scheme:=http",
 +                "-s",
@@ -60,13 +91,37 @@
 +            "stderr": ""
 +        }
 +    },
+     {
+         "input": {
+             "arguments": [
+@@ -2811,12 +2864,26 @@
+                 "https://example.com/one/t%61o/%2F%42/"
+             ]
+         },
++        "excludes": ["uppercase-hex"],
+         "expected": {
+             "stdout": "https://example.com/one/tao/%2fB/\n",
+             "stderr": "",
+             "returncode": 0
+         }
+     },
 +    {
 +        "input": {
 +            "arguments": [
-                 "-g",
-                 "{query:b}\\t{query-all:a}\\n{:query:b}\\t{:query-all:a}",
-                 "https://example.org/foo?a=1&b=%23&a=%26#hello"
-@@ -2825,11 +2863,27 @@
++                "https://example.com/one/t%61o/%2F%42/"
++            ]
++        },
++        "required": ["uppercase-hex"],
++        "expected": {
++            "stdout": "https://example.com/one/tao/%2FB/\n",
++            "stderr": "",
++            "returncode": 0
++        }
++    },
+     {
+         "input": {
+             "arguments": [
+@@ -2825,12 +2892,28 @@
                  "path=%61"
              ]
          },
@@ -76,7 +131,7 @@
              "stderr": "",
              "returncode": 0
          }
-+    },
+     },
 +    {
 +        "input": {
 +            "arguments": [
@@ -91,6 +146,115 @@
 +            "stderr": "",
 +            "returncode": 0
 +        }
++    },
+     {
+         "input": {
+             "arguments": [
+@@ -2991,36 +3074,78 @@
+                 "http://example.com/?a=%5D"
+             ]
+         },
++        "excludes": ["uppercase-hex"],
+         "expected": {
+             "stdout": "http://example.com/?a=%5d\n",
+             "stderr": "",
+             "returncode": 0
+         }
+     },
++    {
++        "input": {
++            "arguments": [
++                "http://example.com/?a=%5D"
++            ]
++        },
++        "required": ["uppercase-hex"],
++        "expected": {
++            "stdout": "http://example.com/?a=%5D\n",
++            "stderr": "",
++            "returncode": 0
++        }
++    },
+     {
+         "input": {
+             "arguments": [
+                 "http://example.com/?a=%5D&b=%5D"
+             ]
+         },
++        "excludes": ["uppercase-hex"],
+         "expected": {
+             "stdout": "http://example.com/?a=%5d&b=%5d\n",
+             "stderr": "",
+             "returncode": 0
+         }
+     },
++    {
++        "input": {
++            "arguments": [
++                "http://example.com/?a=%5D&b=%5D"
++            ]
++        },
++        "required": ["uppercase-hex"],
++        "expected": {
++            "stdout": "http://example.com/?a=%5D&b=%5D\n",
++            "stderr": "",
++            "returncode": 0
++        }
++    },
+     {
+         "input": {
+             "arguments": [
+                 "sftp://us%65r:pwd;giraffe@odd"
+             ]
+         },
++        "excludes": ["uppercase-hex"],
+         "expected": {
+             "stdout": "sftp://user:pwd%3bgiraffe@odd/\n",
+             "stderr": "",
+             "returncode": 0
+         }
+     },
++    {
++        "input": {
++            "arguments": [
++                "sftp://us%65r:pwd;giraffe@odd"
++            ]
++        },
++        "required": ["uppercase-hex"],
++        "expected": {
++            "stdout": "sftp://user:pwd%3Bgiraffe@odd/\n",
++            "stderr": "",
++            "returncode": 0
++        }
++    },
+     {
+         "input": {
+             "arguments": [
+@@ -3055,12 +3180,28 @@
+                 "[:password]"
+             ]
+         },
++        "excludes": ["uppercase-hex"],
+         "expected": {
+             "stdout": "pwd%3bgiraffe\n",
+             "stderr": "",
+             "returncode": 0
+         }
      },
++    {
++        "input": {
++            "arguments": [
++                "sftp://us%65r:pwd;giraffe@odd",
++                "--get",
++                "[:password]"
++            ]
++        },
++        "required": ["uppercase-hex"],
++        "expected": {
++            "stdout": "pwd%3Bgiraffe\n",
++            "stderr": "",
++            "returncode": 0
++        }
++    },
      {
          "input": {
+             "arguments": [
