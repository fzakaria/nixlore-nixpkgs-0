From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-sumneko-lua: fix package-lock.json patch
Date: Wed, 07 Jan 2026 23:22:43 +0000
Message-ID: <477904.patch.efda8f24938d@nixpkgs.nixlore.dev>
In-Reply-To: <477904@nixpkgs.nixlore.dev>
References: <477904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477904/commits/efda8f24938d347237be2feea685a3ec057f1c2c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this broke? I'm not sure why at all it did.
---
 .../co/coc-sumneko-lua/package-lock-fix.patch | 1509 +++++++++++++++--
 pkgs/by-name/co/coc-sumneko-lua/package.nix   |    2 +-
 2 files changed, 1402 insertions(+), 109 deletions(-)

diff --git a/pkgs/by-name/co/coc-sumneko-lua/package-lock-fix.patch b/pkgs/by-name/co/coc-sumneko-lua/package-lock-fix.patch
index b29492f48824..9ac5aa09c6c6 100644
--- a/pkgs/by-name/co/coc-sumneko-lua/package-lock-fix.patch
+++ b/pkgs/by-name/co/coc-sumneko-lua/package-lock-fix.patch
@@ -1,9 +1,393 @@
 diff --git i/package-lock.json w/package-lock.json
-index 8ff8254..9ea50fc 100644
+index 8ff8254..a0d490b 100644
 --- i/package-lock.json
 +++ w/package-lock.json
-@@ -227,6 +227,8 @@
-     },
+@@ -166,7 +166,6 @@
+       "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.24.4.tgz",
+       "integrity": "sha512-zTvEBcghmeBma9QIGunWevvBAp4/Qu9Bdq+2k0Ot4fVMD6v3dsC9WOcRSKk7tRRyBM/53yKMJko9xOatGQAwSg==",
+       "dev": true,
+-      "peer": true,
+       "bin": {
+         "parser": "bin/babel-parser.js"
+       },
+@@ -225,8 +224,384 @@
+         "node": ">=16"
+       }
+     },
++    "node_modules/@esbuild/aix-ppc64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/aix-ppc64/-/aix-ppc64-0.20.2.tgz",
++      "integrity": "sha512-D+EBOJHXdNZcLJRBkhENNG8Wji2kgc9AZ9KiPr1JuZjsNtyHzrsfLRrY0tk2H2aoFu6RANO1y1iPPUCDYWkb5g==",
++      "cpu": [
++        "ppc64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "aix"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/android-arm": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/android-arm/-/android-arm-0.20.2.tgz",
++      "integrity": "sha512-t98Ra6pw2VaDhqNWO2Oph2LXbz/EJcnLmKLGBJwEwXX/JAN83Fym1rU8l0JUWK6HkIbWONCSSatf4sf2NBRx/w==",
++      "cpu": [
++        "arm"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "android"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/android-arm64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/android-arm64/-/android-arm64-0.20.2.tgz",
++      "integrity": "sha512-mRzjLacRtl/tWU0SvD8lUEwb61yP9cqQo6noDZP/O8VkwafSYwZ4yWy24kan8jE/IMERpYncRt2dw438LP3Xmg==",
++      "cpu": [
++        "arm64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "android"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/android-x64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/android-x64/-/android-x64-0.20.2.tgz",
++      "integrity": "sha512-btzExgV+/lMGDDa194CcUQm53ncxzeBrWJcncOBxuC6ndBkKxnHdFJn86mCIgTELsooUmwUm9FkhSp5HYu00Rg==",
++      "cpu": [
++        "x64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "android"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/darwin-arm64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/darwin-arm64/-/darwin-arm64-0.20.2.tgz",
++      "integrity": "sha512-4J6IRT+10J3aJH3l1yzEg9y3wkTDgDk7TSDFX+wKFiWjqWp/iCfLIYzGyasx9l0SAFPT1HwSCR+0w/h1ES/MjA==",
++      "cpu": [
++        "arm64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "darwin"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/darwin-x64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/darwin-x64/-/darwin-x64-0.20.2.tgz",
++      "integrity": "sha512-tBcXp9KNphnNH0dfhv8KYkZhjc+H3XBkF5DKtswJblV7KlT9EI2+jeA8DgBjp908WEuYll6pF+UStUCfEpdysA==",
++      "cpu": [
++        "x64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "darwin"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/freebsd-arm64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/freebsd-arm64/-/freebsd-arm64-0.20.2.tgz",
++      "integrity": "sha512-d3qI41G4SuLiCGCFGUrKsSeTXyWG6yem1KcGZVS+3FYlYhtNoNgYrWcvkOoaqMhwXSMrZRl69ArHsGJ9mYdbbw==",
++      "cpu": [
++        "arm64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "freebsd"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/freebsd-x64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/freebsd-x64/-/freebsd-x64-0.20.2.tgz",
++      "integrity": "sha512-d+DipyvHRuqEeM5zDivKV1KuXn9WeRX6vqSqIDgwIfPQtwMP4jaDsQsDncjTDDsExT4lR/91OLjRo8bmC1e+Cw==",
++      "cpu": [
++        "x64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "freebsd"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-arm": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-arm/-/linux-arm-0.20.2.tgz",
++      "integrity": "sha512-VhLPeR8HTMPccbuWWcEUD1Az68TqaTYyj6nfE4QByZIQEQVWBB8vup8PpR7y1QHL3CpcF6xd5WVBU/+SBEvGTg==",
++      "cpu": [
++        "arm"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-arm64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-arm64/-/linux-arm64-0.20.2.tgz",
++      "integrity": "sha512-9pb6rBjGvTFNira2FLIWqDk/uaf42sSyLE8j1rnUpuzsODBq7FvpwHYZxQ/It/8b+QOS1RYfqgGFNLRI+qlq2A==",
++      "cpu": [
++        "arm64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-ia32": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-ia32/-/linux-ia32-0.20.2.tgz",
++      "integrity": "sha512-o10utieEkNPFDZFQm9CoP7Tvb33UutoJqg3qKf1PWVeeJhJw0Q347PxMvBgVVFgouYLGIhFYG0UGdBumROyiig==",
++      "cpu": [
++        "ia32"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-loong64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-loong64/-/linux-loong64-0.20.2.tgz",
++      "integrity": "sha512-PR7sp6R/UC4CFVomVINKJ80pMFlfDfMQMYynX7t1tNTeivQ6XdX5r2XovMmha/VjR1YN/HgHWsVcTRIMkymrgQ==",
++      "cpu": [
++        "loong64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-mips64el": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-mips64el/-/linux-mips64el-0.20.2.tgz",
++      "integrity": "sha512-4BlTqeutE/KnOiTG5Y6Sb/Hw6hsBOZapOVF6njAESHInhlQAghVVZL1ZpIctBOoTFbQyGW+LsVYZ8lSSB3wkjA==",
++      "cpu": [
++        "mips64el"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-ppc64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-ppc64/-/linux-ppc64-0.20.2.tgz",
++      "integrity": "sha512-rD3KsaDprDcfajSKdn25ooz5J5/fWBylaaXkuotBDGnMnDP1Uv5DLAN/45qfnf3JDYyJv/ytGHQaziHUdyzaAg==",
++      "cpu": [
++        "ppc64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-riscv64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-riscv64/-/linux-riscv64-0.20.2.tgz",
++      "integrity": "sha512-snwmBKacKmwTMmhLlz/3aH1Q9T8v45bKYGE3j26TsaOVtjIag4wLfWSiZykXzXuE1kbCE+zJRmwp+ZbIHinnVg==",
++      "cpu": [
++        "riscv64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-s390x": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-s390x/-/linux-s390x-0.20.2.tgz",
++      "integrity": "sha512-wcWISOobRWNm3cezm5HOZcYz1sKoHLd8VL1dl309DiixxVFoFe/o8HnwuIwn6sXre88Nwj+VwZUvJf4AFxkyrQ==",
++      "cpu": [
++        "s390x"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/linux-x64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.20.2.tgz",
++      "integrity": "sha512-1MdwI6OOTsfQfek8sLwgyjOXAu+wKhLEoaOLTjbijk6E2WONYpH9ZU2mNtR+lZ2B4uwr+usqGuVfFT9tMtGvGw==",
++      "cpu": [
++        "x64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "linux"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/netbsd-x64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/netbsd-x64/-/netbsd-x64-0.20.2.tgz",
++      "integrity": "sha512-K8/DhBxcVQkzYc43yJXDSyjlFeHQJBiowJ0uVL6Tor3jGQfSGHNNJcWxNbOI8v5k82prYqzPuwkzHt3J1T1iZQ==",
++      "cpu": [
++        "x64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "netbsd"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/openbsd-x64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/openbsd-x64/-/openbsd-x64-0.20.2.tgz",
++      "integrity": "sha512-eMpKlV0SThJmmJgiVyN9jTPJ2VBPquf6Kt/nAoo6DgHAoN57K15ZghiHaMvqjCye/uU4X5u3YSMgVBI1h3vKrQ==",
++      "cpu": [
++        "x64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "openbsd"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/sunos-x64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/sunos-x64/-/sunos-x64-0.20.2.tgz",
++      "integrity": "sha512-2UyFtRC6cXLyejf/YEld4Hajo7UHILetzE1vsRcGL3earZEW77JxrFjH4Ez2qaTiEfMgAXxfAZCm1fvM/G/o8w==",
++      "cpu": [
++        "x64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "sunos"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/win32-arm64": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/win32-arm64/-/win32-arm64-0.20.2.tgz",
++      "integrity": "sha512-GRibxoawM9ZCnDxnP3usoUDO9vUkpAxIIZ6GQI+IlVmr5kP3zUq+l17xELTHMWTWzjxa2guPNyrpq1GWmPvcGQ==",
++      "cpu": [
++        "arm64"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "win32"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
++    "node_modules/@esbuild/win32-ia32": {
++      "version": "0.20.2",
++      "resolved": "https://registry.npmjs.org/@esbuild/win32-ia32/-/win32-ia32-0.20.2.tgz",
++      "integrity": "sha512-HfLOfn9YWmkSKRQqovpnITazdtquEW8/SoHW7pWpuEeguaZI4QnCRW6b+oZTztdBnZOS2hqJ6im/D5cPzBTTlQ==",
++      "cpu": [
++        "ia32"
++      ],
++      "dev": true,
++      "license": "MIT",
++      "optional": true,
++      "os": [
++        "win32"
++      ],
++      "engines": {
++        "node": ">=12"
++      }
++    },
      "node_modules/@esbuild/win32-x64": {
        "version": "0.20.2",
 +      "resolved": "https://registry.npmjs.org/@esbuild/win32-x64/-/win32-x64-0.20.2.tgz",
@@ -11,7 +395,7 @@ index 8ff8254..9ea50fc 100644
        "cpu": [
          "x64"
        ],
-@@ -343,6 +345,8 @@
+@@ -343,6 +718,8 @@
      },
      "node_modules/@isaacs/cliui": {
        "version": "8.0.2",
@@ -20,7 +404,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -359,6 +363,8 @@
+@@ -359,6 +736,8 @@
      },
      "node_modules/@isaacs/cliui/node_modules/ansi-regex": {
        "version": "6.0.1",
@@ -29,7 +413,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -370,11 +376,15 @@
+@@ -370,11 +749,15 @@
      },
      "node_modules/@isaacs/cliui/node_modules/emoji-regex": {
        "version": "9.2.2",
@@ -45,7 +429,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -391,6 +401,8 @@
+@@ -391,6 +774,8 @@
      },
      "node_modules/@isaacs/cliui/node_modules/strip-ansi": {
        "version": "7.1.0",
@@ -54,7 +438,17 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -427,6 +439,8 @@
+@@ -407,8 +792,7 @@
+       "version": "1.4.15",
+       "resolved": "https://registry.npmjs.org/@jridgewell/sourcemap-codec/-/sourcemap-codec-1.4.15.tgz",
+       "integrity": "sha512-eF2rxCRulEKXHTRiDrDy6erMYWqNw4LPdQ8UQA4huuxaQsVeRPFl2oM8oDGxMFhJUWZf9McpLtJasDDZb/Bpeg==",
+-      "dev": true,
+-      "peer": true
++      "dev": true
+     },
+     "node_modules/@jsdevtools/ez-spawn": {
+       "version": "3.0.4",
+@@ -427,6 +811,8 @@
      },
      "node_modules/@nodelib/fs.scandir": {
        "version": "2.1.5",
@@ -63,7 +457,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -439,6 +453,8 @@
+@@ -439,6 +825,8 @@
      },
      "node_modules/@nodelib/fs.stat": {
        "version": "2.0.5",
@@ -72,7 +466,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -447,6 +463,8 @@
+@@ -447,6 +835,8 @@
      },
      "node_modules/@nodelib/fs.walk": {
        "version": "1.2.8",
@@ -81,7 +475,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -459,6 +477,8 @@
+@@ -459,6 +849,8 @@
      },
      "node_modules/@pkgjs/parseargs": {
        "version": "0.11.0",
@@ -90,7 +484,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "optional": true,
-@@ -594,6 +614,8 @@
+@@ -594,6 +986,8 @@
      },
      "node_modules/@types/fs-extra": {
        "version": "11.0.4",
@@ -99,7 +493,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -609,6 +631,8 @@
+@@ -609,6 +1003,8 @@
      },
      "node_modules/@types/jsonfile": {
        "version": "6.1.4",
@@ -108,7 +502,13 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -632,6 +656,8 @@
+@@ -628,10 +1024,13 @@
+       "version": "16.18.96",
+       "resolved": "https://registry.npmjs.org/@types/node/-/node-16.18.96.tgz",
+       "integrity": "sha512-84iSqGXoO+Ha16j8pRZ/L90vDMKX04QTYMTfYeE1WrjWaZXuchBehGUZEpNgx7JnmlrIHdnABmpjrQjhCnNldQ==",
+-      "dev": true
++      "dev": true,
++      "peer": true
      },
      "node_modules/@types/node-fetch": {
        "version": "2.6.11",
@@ -117,7 +517,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -659,6 +685,8 @@
+@@ -659,6 +1058,8 @@
      },
      "node_modules/@types/yauzl": {
        "version": "2.10.0",
@@ -126,7 +526,65 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "optional": true,
-@@ -1952,6 +1980,8 @@
+@@ -976,7 +1377,6 @@
+       "resolved": "https://registry.npmjs.org/@vue/compiler-core/-/compiler-core-3.4.23.tgz",
+       "integrity": "sha512-HAFmuVEwNqNdmk+w4VCQ2pkLk1Vw4XYiiyxEp3z/xvl14aLTUBw2OfVH3vBcx+FtGsynQLkkhK410Nah1N2yyQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "@babel/parser": "^7.24.1",
+         "@vue/shared": "3.4.23",
+@@ -990,7 +1390,6 @@
+       "resolved": "https://registry.npmjs.org/@vue/compiler-dom/-/compiler-dom-3.4.23.tgz",
+       "integrity": "sha512-t0b9WSTnCRrzsBGrDd1LNR5HGzYTr7LX3z6nNBG+KGvZLqrT0mY6NsMzOqlVMBKKXKVuusbbB5aOOFgTY+senw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "@vue/compiler-core": "3.4.23",
+         "@vue/shared": "3.4.23"
+@@ -1019,7 +1418,6 @@
+       "resolved": "https://registry.npmjs.org/@vue/compiler-ssr/-/compiler-ssr-3.4.23.tgz",
+       "integrity": "sha512-hb6Uj2cYs+tfqz71Wj6h3E5t6OKvb4MVcM2Nl5i/z1nv1gjEhw+zYaNOV+Xwn+SSN/VZM0DgANw5TuJfxfezPg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "@vue/compiler-dom": "3.4.23",
+         "@vue/shared": "3.4.23"
+@@ -1029,8 +1427,7 @@
+       "version": "3.4.23",
+       "resolved": "https://registry.npmjs.org/@vue/shared/-/shared-3.4.23.tgz",
+       "integrity": "sha512-wBQ0gvf+SMwsCQOyusNw/GoXPV47WGd1xB5A1Pgzy0sQ3Bi5r5xm3n+92y3gCnB3MWqnRDdvfkRGxhKtbBRNgg==",
+-      "dev": true,
+-      "peer": true
++      "dev": true
+     },
+     "node_modules/@wongxy/eslint-config": {
+       "version": "0.0.17",
+@@ -1658,6 +2055,7 @@
+       "resolved": "https://registry.npmjs.org/vue-eslint-parser/-/vue-eslint-parser-9.4.2.tgz",
+       "integrity": "sha512-Ry9oiGmCAK91HrKMtCrKFWmSFWvYkpGglCeFAIqDdr9zdXmMMpJOmUJS7WWsW7fX81h6mwHmUZCQQ1E0PkSwYQ==",
+       "dev": true,
++      "peer": true,
+       "dependencies": {
+         "debug": "^4.3.4",
+         "eslint-scope": "^7.1.1",
+@@ -1742,6 +2140,7 @@
+       "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-7.7.0.tgz",
+       "integrity": "sha512-fNcDm3wSwVM8QYL4HKVBggdIPAy9Q41vcvC/GtDobw3c4ndVT3K6cqudUmjHPw8EAp4ufax0o58/xvWaP2FmTg==",
+       "dev": true,
++      "peer": true,
+       "dependencies": {
+         "@typescript-eslint/scope-manager": "7.7.0",
+         "@typescript-eslint/types": "7.7.0",
+@@ -1918,6 +2317,7 @@
+       "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.11.3.tgz",
+       "integrity": "sha512-Y9rRfJG5jcKOE0CLisYbojUjIrIEE7AGMzA/Sm4BslANhbS+cDMpgBdcPT91oJ7OuJ9hYJBx59RjbhxVnrF8Xg==",
+       "dev": true,
++      "peer": true,
+       "bin": {
+         "acorn": "bin/acorn"
+       },
+@@ -1952,6 +2352,8 @@
      },
      "node_modules/ansi-regex": {
        "version": "5.0.1",
@@ -135,7 +593,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -1960,6 +1990,8 @@
+@@ -1960,6 +2362,8 @@
      },
      "node_modules/ansi-styles": {
        "version": "4.3.0",
@@ -144,7 +602,23 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -2040,6 +2072,8 @@
+@@ -2005,7 +2409,6 @@
+       "resolved": "https://registry.npmjs.org/array-buffer-byte-length/-/array-buffer-byte-length-1.0.1.tgz",
+       "integrity": "sha512-ahC5W1xgou+KTXix4sAO8Ki12Q+jf4i0+tmk3sC+zgcynshkHxzpXdImBehiUYKKKDwvfFiJl1tZt6ewscS1Mg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.5",
+         "is-array-buffer": "^3.0.4"
+@@ -2022,7 +2425,6 @@
+       "resolved": "https://registry.npmjs.org/array-includes/-/array-includes-3.1.8.tgz",
+       "integrity": "sha512-itaWrbYbqpGXkGhZPGUulwnhVf5Hpy1xiCFsGqyIGglbBxmG5vSjxQen3/WGOjPpNEv1RtBLKxbmVXm8HpJStQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -2040,6 +2442,8 @@
      },
      "node_modules/array-union": {
        "version": "2.1.0",
@@ -153,7 +627,55 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -2157,6 +2191,8 @@
+@@ -2051,7 +2455,6 @@
+       "resolved": "https://registry.npmjs.org/array.prototype.findlast/-/array.prototype.findlast-1.2.5.tgz",
+       "integrity": "sha512-CVvd6FHg1Z3POpBLxO6E6zr+rSKEQ9L6rZHAaY7lLfhKsWYUBBOuMs0e9o24oopj6H+geRCX0YJ+TJLBK2eHyQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -2072,7 +2475,6 @@
+       "resolved": "https://registry.npmjs.org/array.prototype.flat/-/array.prototype.flat-1.3.2.tgz",
+       "integrity": "sha512-djYB+Zx2vLewY8RWlNCUdHjDXs2XOgm602S9E7P/UpHgfeHL00cRiIF+IN/G/aUJ7kGPb6yO/ErDI5V2s8iycA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2",
+         "define-properties": "^1.2.0",
+@@ -2091,7 +2493,6 @@
+       "resolved": "https://registry.npmjs.org/array.prototype.flatmap/-/array.prototype.flatmap-1.3.2.tgz",
+       "integrity": "sha512-Ewyx0c9PmpcsByhSW4r+9zDU7sGjFc86qf/kKtuSCRdhfbk0SNLLkaT5qvcHnRGgc5NP/ly/y+qkXkqONX54CQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2",
+         "define-properties": "^1.2.0",
+@@ -2110,7 +2511,6 @@
+       "resolved": "https://registry.npmjs.org/array.prototype.toreversed/-/array.prototype.toreversed-1.1.2.tgz",
+       "integrity": "sha512-wwDCoT4Ck4Cz7sLtgUmzR5UV3YF5mFHUlbChCzZBQZ+0m2cl/DH3tKgvphv1nKgFsJ48oCSg6p91q2Vm0I/ZMA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2",
+         "define-properties": "^1.2.0",
+@@ -2123,7 +2523,6 @@
+       "resolved": "https://registry.npmjs.org/array.prototype.tosorted/-/array.prototype.tosorted-1.1.3.tgz",
+       "integrity": "sha512-/DdH4TiTmOKzyQbp/eadcCVexiCb36xJg7HshYOYJnNZFDj33GEv0P7GxsynpShhq4OLYJzbGcBDkLsDt7MnNg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.5",
+         "define-properties": "^1.2.1",
+@@ -2137,7 +2536,6 @@
+       "resolved": "https://registry.npmjs.org/arraybuffer.prototype.slice/-/arraybuffer.prototype.slice-1.0.3.tgz",
+       "integrity": "sha512-bMxMKAjg13EBSVscxTaYA4mRc5t1UAXa2kXiGTNfZ079HIWXEkKmkgFrh/nJqamaLSrXO5H4WFFkPEaLJWbs3A==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "array-buffer-byte-length": "^1.0.1",
+         "call-bind": "^1.0.5",
+@@ -2157,6 +2555,8 @@
      },
      "node_modules/asynckit": {
        "version": "0.4.0",
@@ -162,7 +684,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -2178,6 +2214,8 @@
+@@ -2165,7 +2565,6 @@
+       "resolved": "https://registry.npmjs.org/available-typed-arrays/-/available-typed-arrays-1.0.7.tgz",
+       "integrity": "sha512-wvUjBtSGN7+7SjNpq/9M2Tg350UZD3q62IFZLbRAR1bSMlCo1ZaeW+BJ+D090e4hIIZLBcTDWe4Mh4jvUDajzQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "possible-typed-array-names": "^1.0.0"
+       },
+@@ -2178,6 +2577,8 @@
      },
      "node_modules/balanced-match": {
        "version": "1.0.2",
@@ -171,7 +701,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -2211,6 +2249,8 @@
+@@ -2211,6 +2612,8 @@
      },
      "node_modules/braces": {
        "version": "3.0.2",
@@ -180,7 +710,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -2254,6 +2294,8 @@
+@@ -2239,6 +2642,7 @@
+           "url": "https://github.com/sponsors/ai"
+         }
+       ],
++      "peer": true,
+       "dependencies": {
+         "caniuse-lite": "^1.0.30001587",
+         "electron-to-chromium": "^1.4.668",
+@@ -2254,6 +2658,8 @@
      },
      "node_modules/buffer-crc32": {
        "version": "0.2.13",
@@ -189,7 +727,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -2380,6 +2422,8 @@
+@@ -2328,7 +2734,6 @@
+       "resolved": "https://registry.npmjs.org/call-bind/-/call-bind-1.0.7.tgz",
+       "integrity": "sha512-GHTSNSYICQ7scH7sZ+M2rFopRoLh8t2bLSW6BbgrtLsahOIB5iyAVJf9GjWK3cYTDaMj4XdBpM1cA6pIS0Kv2w==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "es-define-property": "^1.0.0",
+         "es-errors": "^1.3.0",
+@@ -2380,6 +2785,8 @@
      },
      "node_modules/chalk": {
        "version": "4.1.2",
@@ -198,7 +744,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -2550,6 +2594,8 @@
+@@ -2550,6 +2957,8 @@
      },
      "node_modules/color-convert": {
        "version": "2.0.1",
@@ -207,7 +753,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -2561,11 +2607,15 @@
+@@ -2561,11 +2970,15 @@
      },
      "node_modules/color-name": {
        "version": "1.1.4",
@@ -223,7 +769,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -2620,6 +2670,8 @@
+@@ -2620,6 +3033,8 @@
      },
      "node_modules/cross-spawn": {
        "version": "7.0.3",
@@ -232,7 +778,31 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -2699,6 +2751,8 @@
+@@ -2648,7 +3063,6 @@
+       "resolved": "https://registry.npmjs.org/data-view-buffer/-/data-view-buffer-1.0.1.tgz",
+       "integrity": "sha512-0lht7OugA5x3iJLOWFhWK/5ehONdprk0ISXqVFn/NFrDu+cuc8iADFrGQz5BnRK7LLU3JmkbXSxaqX+/mXYtUA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.6",
+         "es-errors": "^1.3.0",
+@@ -2666,7 +3080,6 @@
+       "resolved": "https://registry.npmjs.org/data-view-byte-length/-/data-view-byte-length-1.0.1.tgz",
+       "integrity": "sha512-4J7wRJD3ABAzr8wP+OcIcqq2dlUKp4DVflx++hs5h5ZKydWMI6/D/fAot+yh6g2tHh8fLFTvNOaVN357NvSrOQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "es-errors": "^1.3.0",
+@@ -2684,7 +3097,6 @@
+       "resolved": "https://registry.npmjs.org/data-view-byte-offset/-/data-view-byte-offset-1.0.0.tgz",
+       "integrity": "sha512-t/Ygsytq+R995EJ5PZlD4Cu56sWa8InXySaViRzw9apusqsOO2bQP+SbYzAhR0pFKoB+43lYy8rWban9JSuXnA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.6",
+         "es-errors": "^1.3.0",
+@@ -2699,6 +3111,8 @@
      },
      "node_modules/debug": {
        "version": "4.3.4",
@@ -241,7 +811,23 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -2763,6 +2817,8 @@
+@@ -2724,7 +3138,6 @@
+       "resolved": "https://registry.npmjs.org/define-data-property/-/define-data-property-1.1.4.tgz",
+       "integrity": "sha512-rBMvIzlpA8v6E+SJZoo++HAYqsLrkg7MSfIinMPFhmkorw7X+dOXVJQs+QT69zGkzMyfDnIMN2Wid1+NbL3T+A==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "es-define-property": "^1.0.0",
+         "es-errors": "^1.3.0",
+@@ -2742,7 +3155,6 @@
+       "resolved": "https://registry.npmjs.org/define-properties/-/define-properties-1.2.1.tgz",
+       "integrity": "sha512-8QmQKqEASLd5nx0U1B1okLElbUuuttJ/AnYmRXbbbGDWh6uS208EjD4Xqq/I9wK7u0v6O08XhTWnt5XtEbR6Dg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "define-data-property": "^1.0.1",
+         "has-property-descriptors": "^1.0.0",
+@@ -2763,6 +3175,8 @@
      },
      "node_modules/delayed-stream": {
        "version": "1.0.0",
@@ -250,7 +836,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -2777,6 +2833,8 @@
+@@ -2777,6 +3191,8 @@
      },
      "node_modules/dir-glob": {
        "version": "3.0.1",
@@ -259,7 +845,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -2812,6 +2870,8 @@
+@@ -2812,6 +3228,8 @@
      },
      "node_modules/eastasianwidth": {
        "version": "0.2.0",
@@ -268,7 +854,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -2823,11 +2883,15 @@
+@@ -2823,11 +3241,15 @@
      },
      "node_modules/emoji-regex": {
        "version": "8.0.0",
@@ -284,7 +870,79 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -3037,6 +3101,8 @@
+@@ -2852,7 +3274,6 @@
+       "resolved": "https://registry.npmjs.org/entities/-/entities-4.5.0.tgz",
+       "integrity": "sha512-V0hjH4dGPh9Ao5p0MoRY6BVqtwCjhz6vI5LT8AJ55H+4g9/4vbHx1I54fS0XuclLhDHArPQCiMjDxjaL8fPxhw==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">=0.12"
+       },
+@@ -2874,7 +3295,6 @@
+       "resolved": "https://registry.npmjs.org/es-abstract/-/es-abstract-1.23.3.tgz",
+       "integrity": "sha512-e+HfNH61Bj1X9/jLc5v1owaLYuHdeHHSQlkhCBiTK8rBvKaULl/beGMxwrMXjpYrv4pz22BlY570vVePA2ho4A==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "array-buffer-byte-length": "^1.0.1",
+         "arraybuffer.prototype.slice": "^1.0.3",
+@@ -2935,7 +3355,6 @@
+       "resolved": "https://registry.npmjs.org/es-define-property/-/es-define-property-1.0.0.tgz",
+       "integrity": "sha512-jxayLKShrEqqzJ0eumQbVhTYQM27CfT1T35+gCgDFoL82JLsXqTJ76zv6A0YLOgEnLUMvLzsDsGIrl8NFpT2gQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "get-intrinsic": "^1.2.4"
+       },
+@@ -2948,7 +3367,6 @@
+       "resolved": "https://registry.npmjs.org/es-errors/-/es-errors-1.3.0.tgz",
+       "integrity": "sha512-Zf5H2Kxt2xjTvbJvP2ZWLEICxA6j+hAmMzIlypy4xcBg1vKVnx89Wy0GbS+kf5cwCVFFzdCFh2XSCFNULS6csw==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       }
+@@ -2958,7 +3376,6 @@
+       "resolved": "https://registry.npmjs.org/es-iterator-helpers/-/es-iterator-helpers-1.0.18.tgz",
+       "integrity": "sha512-scxAJaewsahbqTYrGKJihhViaM6DDZDDoucfvzNbK0pOren1g/daDQ3IAhzn+1G14rBG7w+i5N+qul60++zlKA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -2984,7 +3401,6 @@
+       "resolved": "https://registry.npmjs.org/es-object-atoms/-/es-object-atoms-1.0.0.tgz",
+       "integrity": "sha512-MZ4iQ6JwHOBQjahnjwaC1ZtIBH+2ohjamzAO3oaHcXYup7qxjF2fixyH+Q71voWHeOkI2q/TnJao/KfXYIZWbw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "es-errors": "^1.3.0"
+       },
+@@ -2997,7 +3413,6 @@
+       "resolved": "https://registry.npmjs.org/es-set-tostringtag/-/es-set-tostringtag-2.0.3.tgz",
+       "integrity": "sha512-3T8uNMC3OQTHkFUsFq8r/BwAXLHvU/9O9mE0fBc/MY5iq/8H7ncvO947LmYA6ldWw9Uh8Yhf25zu6n7nML5QWQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "get-intrinsic": "^1.2.4",
+         "has-tostringtag": "^1.0.2",
+@@ -3012,7 +3427,6 @@
+       "resolved": "https://registry.npmjs.org/es-shim-unscopables/-/es-shim-unscopables-1.0.2.tgz",
+       "integrity": "sha512-J3yBRXCzDu4ULnQwxyToo/OjdMx6akgVC7K6few0a7F/0wLtmKKN7I73AH5T2836UuXRqN7Qg+IIUw/+YJksRw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "hasown": "^2.0.0"
+       }
+@@ -3022,7 +3436,6 @@
+       "resolved": "https://registry.npmjs.org/es-to-primitive/-/es-to-primitive-1.2.1.tgz",
+       "integrity": "sha512-QCOllgZJtaUo9miYBcLChTUaHNjJF3PYs1VidD7AwiEj1kYxKeQTctLAezAOH5ZKRH0g2IgPn6KwB4IT8iRpvA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "is-callable": "^1.1.4",
+         "is-date-object": "^1.0.1",
+@@ -3037,6 +3450,8 @@
      },
      "node_modules/esbuild": {
        "version": "0.20.2",
@@ -293,7 +951,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "hasInstallScript": true,
        "license": "MIT",
-@@ -3083,6 +3149,8 @@
+@@ -3083,6 +3498,8 @@
      },
      "node_modules/escape-string-regexp": {
        "version": "4.0.0",
@@ -302,7 +960,39 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -3473,6 +3541,8 @@
+@@ -3097,6 +3514,7 @@
+       "resolved": "https://registry.npmjs.org/eslint/-/eslint-8.57.0.tgz",
+       "integrity": "sha512-dZ6+mexnaTIbSBZWgou51U6OmzIhYM2VcNdtiTtI7qPNZm35Akpr0f6vtw3w1Kmn5PYo+tZVfh13WrhpS6oLqQ==",
+       "dev": true,
++      "peer": true,
+       "dependencies": {
+         "@eslint-community/eslint-utils": "^4.2.0",
+         "@eslint-community/regexpp": "^4.6.1",
+@@ -3307,7 +3725,6 @@
+       "resolved": "https://registry.npmjs.org/eslint-plugin-react/-/eslint-plugin-react-7.34.1.tgz",
+       "integrity": "sha512-N97CxlouPT1AHt8Jn0mhhN2RrADlUAsk1/atcT2KyA/l9Q/E6ll7OIGwNumFmWfZ9skV3XXccYS19h80rHtgkw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "array-includes": "^3.1.7",
+         "array.prototype.findlast": "^1.2.4",
+@@ -3363,7 +3780,6 @@
+       "resolved": "https://registry.npmjs.org/doctrine/-/doctrine-2.1.0.tgz",
+       "integrity": "sha512-35mSku4ZXK0vfCuHEDAwt55dg2jNajHZ1odvF+8SSr82EsZY4QmXfuWso8oEd8zRhVObSN18aM0CjSdoBX7zIw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "esutils": "^2.0.2"
+       },
+@@ -3376,7 +3792,6 @@
+       "resolved": "https://registry.npmjs.org/semver/-/semver-6.3.1.tgz",
+       "integrity": "sha512-BR7VvDCVHO+q2xBEWskxS6DJE1qRnb7DxzUrogb71CWoSficBxYsiAGd+Kl0mmq/MprG9yArRkyrQxTO6XjMzA==",
+       "dev": true,
+-      "peer": true,
+       "bin": {
+         "semver": "bin/semver.js"
+       }
+@@ -3473,6 +3888,8 @@
      },
      "node_modules/esrecurse": {
        "version": "4.3.0",
@@ -311,7 +1001,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "BSD-2-Clause",
        "dependencies": {
-@@ -3484,6 +3554,8 @@
+@@ -3484,6 +3901,8 @@
      },
      "node_modules/estraverse": {
        "version": "5.3.0",
@@ -320,7 +1010,17 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "BSD-2-Clause",
        "engines": {
-@@ -3543,6 +3615,8 @@
+@@ -3494,8 +3913,7 @@
+       "version": "2.0.2",
+       "resolved": "https://registry.npmjs.org/estree-walker/-/estree-walker-2.0.2.tgz",
+       "integrity": "sha512-Rfkk/Mp/DL7JVje3u18FxFujQlTNR2q6QfMSMB7AvCBx91NGj/ba3kCfza0f6dVDbw7YlRf/nDrn7pQrCCyQ/w==",
+-      "dev": true,
+-      "peer": true
++      "dev": true
+     },
+     "node_modules/esutils": {
+       "version": "2.0.3",
+@@ -3543,6 +3961,8 @@
      },
      "node_modules/executable": {
        "version": "4.1.1",
@@ -329,7 +1029,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -3554,6 +3628,8 @@
+@@ -3554,6 +3974,8 @@
      },
      "node_modules/extract-zip": {
        "version": "2.0.1",
@@ -338,7 +1038,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "BSD-2-Clause",
        "dependencies": {
-@@ -3607,6 +3683,8 @@
+@@ -3607,6 +4029,8 @@
      },
      "node_modules/fastq": {
        "version": "1.13.0",
@@ -347,7 +1047,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -3615,6 +3693,8 @@
+@@ -3615,6 +4039,8 @@
      },
      "node_modules/fd-slicer": {
        "version": "1.1.0",
@@ -356,7 +1056,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -3635,6 +3715,8 @@
+@@ -3635,6 +4061,8 @@
      },
      "node_modules/fill-range": {
        "version": "7.0.1",
@@ -365,7 +1065,14 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -3727,6 +3809,8 @@
+@@ -3720,13 +4148,14 @@
+       "resolved": "https://registry.npmjs.org/for-each/-/for-each-0.3.3.tgz",
+       "integrity": "sha512-jqYfLp7mo9vIyQf8ykW2v7A+2N4QjeCeI5+Dz9XraiO1ign81wjiH7Fb9vSOWvQfNtmSa4H2RoQTrrXivdUZmw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "is-callable": "^1.1.3"
+       }
      },
      "node_modules/foreground-child": {
        "version": "3.1.1",
@@ -374,7 +1081,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -3742,6 +3826,8 @@
+@@ -3742,6 +4171,8 @@
      },
      "node_modules/form-data": {
        "version": "4.0.0",
@@ -383,7 +1090,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -3755,6 +3841,8 @@
+@@ -3755,6 +4186,8 @@
      },
      "node_modules/fs-extra": {
        "version": "11.2.0",
@@ -392,7 +1099,31 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -3879,6 +3967,8 @@
+@@ -3824,7 +4257,6 @@
+       "resolved": "https://registry.npmjs.org/function.prototype.name/-/function.prototype.name-1.1.6.tgz",
+       "integrity": "sha512-Z5kx79swU5P27WEayXM1tBi5Ze/lbIyiNgU3qyXUOf9b2rgXYyF9Dy9Cx+IQv/Lc8WCG6L82zwUPpSS9hGehIg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2",
+         "define-properties": "^1.2.0",
+@@ -3843,7 +4275,6 @@
+       "resolved": "https://registry.npmjs.org/functions-have-names/-/functions-have-names-1.2.3.tgz",
+       "integrity": "sha512-xckBUXyTIqT97tq2x2AMb+g163b5JFysYk0x4qxNFwbfQkmNZoiRHb6sPzI9/QV33WeuvVYBUIiD4NzNIyqaRQ==",
+       "dev": true,
+-      "peer": true,
+       "funding": {
+         "url": "https://github.com/sponsors/ljharb"
+       }
+@@ -3862,7 +4293,6 @@
+       "resolved": "https://registry.npmjs.org/get-intrinsic/-/get-intrinsic-1.2.4.tgz",
+       "integrity": "sha512-5uYhsJH8VJBTv7oslg4BznJYhDoRI6waYCxMmCdnTrcCrHA/fCFKoTFz2JKKE0HdDFUF7/oQuhzumXJK7paBRQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "es-errors": "^1.3.0",
+         "function-bind": "^1.1.2",
+@@ -3879,6 +4309,8 @@
      },
      "node_modules/get-stream": {
        "version": "5.2.0",
@@ -401,7 +1132,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -3942,6 +4032,8 @@
+@@ -3896,7 +4328,6 @@
+       "resolved": "https://registry.npmjs.org/get-symbol-description/-/get-symbol-description-1.0.2.tgz",
+       "integrity": "sha512-g0QYk1dZBxGwk+Ngc+ltRH2IBp2f7zBkBMBJZCDerh6EhlhSR6+9irMCuT/09zD6qkarHUSn529sK/yL4S27mg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.5",
+         "es-errors": "^1.3.0",
+@@ -3942,6 +4373,8 @@
      },
      "node_modules/glob": {
        "version": "10.3.10",
@@ -410,7 +1149,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -3963,6 +4055,8 @@
+@@ -3963,6 +4396,8 @@
      },
      "node_modules/glob-parent": {
        "version": "5.1.2",
@@ -419,7 +1158,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -3974,6 +4068,8 @@
+@@ -3974,6 +4409,8 @@
      },
      "node_modules/glob/node_modules/brace-expansion": {
        "version": "2.0.1",
@@ -428,7 +1167,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -3982,6 +4078,8 @@
+@@ -3982,6 +4419,8 @@
      },
      "node_modules/glob/node_modules/minimatch": {
        "version": "9.0.3",
@@ -437,7 +1176,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -4027,6 +4125,8 @@
+@@ -4014,7 +4453,6 @@
+       "resolved": "https://registry.npmjs.org/globalthis/-/globalthis-1.0.3.tgz",
+       "integrity": "sha512-sFdI5LyBiNTHjRd7cGPWapiHWMOXKyuBNX/cWJ3NfzrZQVa8GI/8cofCl74AOVqq9W5kNmguTIzJ/1s2gyI9wA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "define-properties": "^1.1.3"
+       },
+@@ -4027,6 +4465,8 @@
      },
      "node_modules/globby": {
        "version": "11.1.0",
@@ -446,7 +1193,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -4059,6 +4159,8 @@
+@@ -4049,7 +4489,6 @@
+       "resolved": "https://registry.npmjs.org/gopd/-/gopd-1.0.1.tgz",
+       "integrity": "sha512-d65bNlIadxvpb/A2abVdlqKqV563juRnZ1Wtk6s1sIR8uNsXR70xqIzVqxVf1eTqDunwT2MkczEeaezCKTZhwA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "get-intrinsic": "^1.1.3"
+       },
+@@ -4059,6 +4498,8 @@
      },
      "node_modules/graceful-fs": {
        "version": "4.2.10",
@@ -455,7 +1210,14 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC"
      },
-@@ -4080,6 +4182,8 @@
+@@ -4073,13 +4514,14 @@
+       "resolved": "https://registry.npmjs.org/has-bigints/-/has-bigints-1.0.2.tgz",
+       "integrity": "sha512-tSvCKtBr9lkF0Ex0aQiP9N+OpV4zi2r/Nee5VkRDbaqv35RLYMzbwQfFSZZH0kR+Rd6302UJZ2p/bJCEoR3VoQ==",
+       "dev": true,
+-      "peer": true,
+       "funding": {
+         "url": "https://github.com/sponsors/ljharb"
+       }
      },
      "node_modules/has-flag": {
        "version": "4.0.0",
@@ -464,7 +1226,39 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -4195,6 +4299,8 @@
+@@ -4091,7 +4533,6 @@
+       "resolved": "https://registry.npmjs.org/has-property-descriptors/-/has-property-descriptors-1.0.2.tgz",
+       "integrity": "sha512-55JNKuIW+vq4Ke1BjOTjM2YctQIvCT7GFzHwmfZPGo5wnrgkid0YQtnAleFSqumZm4az3n2BS+erby5ipJdgrg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "es-define-property": "^1.0.0"
+       },
+@@ -4104,7 +4545,6 @@
+       "resolved": "https://registry.npmjs.org/has-proto/-/has-proto-1.0.3.tgz",
+       "integrity": "sha512-SJ1amZAJUiZS+PhsVLf5tGydlaVB8EdFpaSO4gmiUKUOxk8qzn5AIy4ZeJUmh22znIdk/uMAUT2pl3FxzVUH+Q==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       },
+@@ -4117,7 +4557,6 @@
+       "resolved": "https://registry.npmjs.org/has-symbols/-/has-symbols-1.0.3.tgz",
+       "integrity": "sha512-l3LCuF6MgDNwTDKkdYGEihYjt5pRPbEg46rtlmnSPlUbgmB8LOIrKJbYYFBSbnPaJexMKtiPO8hmeRjRz2Td+A==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       },
+@@ -4130,7 +4569,6 @@
+       "resolved": "https://registry.npmjs.org/has-tostringtag/-/has-tostringtag-1.0.2.tgz",
+       "integrity": "sha512-NqADB8VjPFLM2V0VvHUewwwsw0ZWBaIdgo+ieHtK3hasLz4qeCRjYcqfB6AQrBggRKppKF8L52/VqdVsO47Dlw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "has-symbols": "^1.0.3"
+       },
+@@ -4195,6 +4633,8 @@
      },
      "node_modules/imurmurhash": {
        "version": "0.1.4",
@@ -473,7 +1267,71 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -4430,6 +4536,8 @@
+@@ -4231,7 +4671,6 @@
+       "resolved": "https://registry.npmjs.org/internal-slot/-/internal-slot-1.0.7.tgz",
+       "integrity": "sha512-NGnrKwXzSms2qUUih/ILZ5JBqNTSa1+ZmP6flaIp6KmSElgE9qdndzS3cqjrDovwFdmwsGsLdeFgB6suw+1e9g==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "es-errors": "^1.3.0",
+         "hasown": "^2.0.0",
+@@ -4270,7 +4709,6 @@
+       "resolved": "https://registry.npmjs.org/is-array-buffer/-/is-array-buffer-3.0.4.tgz",
+       "integrity": "sha512-wcjaerHw0ydZwfhiKbXJWLDY8A7yV7KhjQOpb83hGgGfId/aQa4TOvwyzn2PuswW2gPCYEL/nEAiSVpdOj1lXw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2",
+         "get-intrinsic": "^1.2.1"
+@@ -4293,7 +4731,6 @@
+       "resolved": "https://registry.npmjs.org/is-async-function/-/is-async-function-2.0.0.tgz",
+       "integrity": "sha512-Y1JXKrfykRJGdlDwdKlLpLyMIiWqWvuSd17TvZk68PLAOGOoF4Xyav1z0Xhoi+gCYjZVeC5SI+hYFOfvXmGRCA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "has-tostringtag": "^1.0.0"
+       },
+@@ -4309,7 +4746,6 @@
+       "resolved": "https://registry.npmjs.org/is-bigint/-/is-bigint-1.0.4.tgz",
+       "integrity": "sha512-zB9CruMamjym81i2JZ3UMn54PKGsQzsJeo6xvN3HJJ4CAsQNB6iRutp2To77OfCNuoxspsIhzaPoO1zyCEhFOg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "has-bigints": "^1.0.1"
+       },
+@@ -4334,7 +4770,6 @@
+       "resolved": "https://registry.npmjs.org/is-boolean-object/-/is-boolean-object-1.1.2.tgz",
+       "integrity": "sha512-gDYaKHJmnj4aWxyj6YHyXVpdQawtVLHU5cb+eztPGczf6cjuTdwve5ZIEfgXqH4e57An1D1AKf8CZ3kYrQRqYA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2",
+         "has-tostringtag": "^1.0.0"
+@@ -4366,7 +4801,6 @@
+       "resolved": "https://registry.npmjs.org/is-callable/-/is-callable-1.2.7.tgz",
+       "integrity": "sha512-1BC0BVFhS/p0qtw6enp8e+8OD0UrK0oFLztSjNzhcKA3WDuJxxAPXzPuPtKkjEY9UUoEWlX/8fgKeu2S8i9JTA==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       },
+@@ -4391,7 +4825,6 @@
+       "resolved": "https://registry.npmjs.org/is-data-view/-/is-data-view-1.0.1.tgz",
+       "integrity": "sha512-AHkaJrsUVW6wq6JS8y3JnM/GJF/9cf+k20+iDzlSaJrinEo5+7vRiteOSwBhHRiAyQATN1AmY4hwzxJKPmYf+w==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "is-typed-array": "^1.1.13"
+       },
+@@ -4407,7 +4840,6 @@
+       "resolved": "https://registry.npmjs.org/is-date-object/-/is-date-object-1.0.5.tgz",
+       "integrity": "sha512-9YQaSxsAiSwcvS33MBk3wTCVnWK+HhF8VZR2jRxehM16QcVOdHqPn4VPHmRK4lSr38n9JriurInLcP90xsYNfQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "has-tostringtag": "^1.0.0"
+       },
+@@ -4430,6 +4862,8 @@
      },
      "node_modules/is-extglob": {
        "version": "2.1.1",
@@ -482,7 +1340,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -4451,6 +4559,8 @@
+@@ -4441,7 +4875,6 @@
+       "resolved": "https://registry.npmjs.org/is-finalizationregistry/-/is-finalizationregistry-1.0.2.tgz",
+       "integrity": "sha512-0by5vtUJs8iFQb5TYUHHPudOR+qXYIMKtiUzvLIZITZUjknFmziyBJuLhVRc+Ds0dREFlskDNJKYIdIzu/9pfw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2"
+       },
+@@ -4451,6 +4884,8 @@
      },
      "node_modules/is-fullwidth-code-point": {
        "version": "3.0.0",
@@ -491,7 +1357,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -4475,6 +4585,8 @@
+@@ -4462,7 +4897,6 @@
+       "resolved": "https://registry.npmjs.org/is-generator-function/-/is-generator-function-1.0.10.tgz",
+       "integrity": "sha512-jsEjy9l3yiXEQ+PsXdmBwEPcOxaXWLspKdplFUVI9vq1iZgIekeC0L167qeu86czQaxed3q/Uzuw0swL0irL8A==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "has-tostringtag": "^1.0.0"
+       },
+@@ -4475,6 +4909,8 @@
      },
      "node_modules/is-glob": {
        "version": "4.0.3",
@@ -500,7 +1374,23 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -4522,6 +4634,8 @@
+@@ -4499,7 +4935,6 @@
+       "resolved": "https://registry.npmjs.org/is-map/-/is-map-2.0.3.tgz",
+       "integrity": "sha512-1Qed0/Hr2m+YqxnM09CjA2d/i6YZNfF6R2oRAOj36eUdS6qIV/huPJNSEpKbupewFs+ZsJlxsjjPbc0/afW6Lw==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       },
+@@ -4512,7 +4947,6 @@
+       "resolved": "https://registry.npmjs.org/is-negative-zero/-/is-negative-zero-2.0.3.tgz",
+       "integrity": "sha512-5KoIu2Ngpyek75jXodFvnafB6DJgr3u8uuK0LEZJjrU19DrMD3EVERaR8sjz8CCGgpZvxPl9SuE1GMVPFHx1mw==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       },
+@@ -4522,6 +4956,8 @@
      },
      "node_modules/is-number": {
        "version": "7.0.0",
@@ -509,7 +1399,93 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -4711,6 +4825,8 @@
+@@ -4533,7 +4969,6 @@
+       "resolved": "https://registry.npmjs.org/is-number-object/-/is-number-object-1.0.7.tgz",
+       "integrity": "sha512-k1U0IRzLMo7ZlYIfzRu23Oh6MiIFasgpb9X76eqfFZAqwH44UI4KTBvBYIZ1dSL9ZzChTB9ShHfLkR4pdW5krQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "has-tostringtag": "^1.0.0"
+       },
+@@ -4558,7 +4993,6 @@
+       "resolved": "https://registry.npmjs.org/is-regex/-/is-regex-1.1.4.tgz",
+       "integrity": "sha512-kvRdxDsxZjhzUX07ZnLydzS1TU/TJlTUHHY4YLL87e37oUA49DfkLqgy+VjFocowy29cKvcSiu+kIv728jTTVg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2",
+         "has-tostringtag": "^1.0.0"
+@@ -4575,7 +5009,6 @@
+       "resolved": "https://registry.npmjs.org/is-set/-/is-set-2.0.3.tgz",
+       "integrity": "sha512-iPAjerrse27/ygGLxw+EBR9agv9Y6uLeYVJMu+QNCoouJ1/1ri0mGrcWpfCqFZuzzx3WjtwxG098X+n4OuRkPg==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       },
+@@ -4588,7 +5021,6 @@
+       "resolved": "https://registry.npmjs.org/is-shared-array-buffer/-/is-shared-array-buffer-1.0.3.tgz",
+       "integrity": "sha512-nA2hv5XIhLR3uVzDDfCIknerhx8XUKnstuOERPNNIinXG7v9u+ohXF67vxm4TPTEPU6lm61ZkwP3c9PCB97rhg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7"
+       },
+@@ -4616,7 +5048,6 @@
+       "resolved": "https://registry.npmjs.org/is-string/-/is-string-1.0.7.tgz",
+       "integrity": "sha512-tE2UXzivje6ofPW7l23cjDOMa09gb7xlAqG6jG5ej6uPV32TlWP3NKPigtaGeHNu9fohccRYvIiZMfOOnOYUtg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "has-tostringtag": "^1.0.0"
+       },
+@@ -4632,7 +5063,6 @@
+       "resolved": "https://registry.npmjs.org/is-symbol/-/is-symbol-1.0.4.tgz",
+       "integrity": "sha512-C/CPBqKWnvdcxqIARxyOh4v1UUEOCHpgDa0WYgpKDFMszcrPcffg5uhwSgPCLD2WWxmq6isisz87tzT01tuGhg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "has-symbols": "^1.0.2"
+       },
+@@ -4648,7 +5078,6 @@
+       "resolved": "https://registry.npmjs.org/is-typed-array/-/is-typed-array-1.1.13.tgz",
+       "integrity": "sha512-uZ25/bUAlUY5fR4OKT4rZQEBrzQWYV9ZJYGGsUmEJ6thodVJ1HX64ePQ6Z0qPWP+m+Uq6e9UugrE38jeYsDSMw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "which-typed-array": "^1.1.14"
+       },
+@@ -4664,7 +5093,6 @@
+       "resolved": "https://registry.npmjs.org/is-weakmap/-/is-weakmap-2.0.2.tgz",
+       "integrity": "sha512-K5pXYOm9wqY1RgjpL3YTkF39tni1XajUIkawTLUo9EZEVUFga5gSQJF8nNS7ZwJQ02y+1YCNYcMh+HIf1ZqE+w==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       },
+@@ -4677,7 +5105,6 @@
+       "resolved": "https://registry.npmjs.org/is-weakref/-/is-weakref-1.0.2.tgz",
+       "integrity": "sha512-qctsuLZmIQ0+vSSMfoVvyFe2+GSEvnmZ2ezTup1SBse9+twCCeial6EEi3Nc2KFcf6+qz2FBPnjXsk8xhKSaPQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2"
+       },
+@@ -4690,7 +5117,6 @@
+       "resolved": "https://registry.npmjs.org/is-weakset/-/is-weakset-2.0.3.tgz",
+       "integrity": "sha512-LvIm3/KWzS9oRFHugab7d+M/GcBXuXX5xZkzPmN+NxihdQlZUQ4dWuSV1xR/sq6upL1TJEDrfBgRepHFdBtSNQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "get-intrinsic": "^1.2.4"
+@@ -4706,11 +5132,12 @@
+       "version": "2.0.5",
+       "resolved": "https://registry.npmjs.org/isarray/-/isarray-2.0.5.tgz",
+       "integrity": "sha512-xHjhDr3cNBK0BzdUJSPXZntQUx/mwMS5Rw4A7lPJ90XGAO6ISP/ePDNuo0vhqOZU+UD5JoodwCAAoZQd3FeAKw==",
+-      "dev": true,
+-      "peer": true
++      "dev": true
      },
      "node_modules/isexe": {
        "version": "2.0.0",
@@ -518,7 +1494,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC"
      },
-@@ -4730,6 +4846,8 @@
+@@ -4719,7 +5146,6 @@
+       "resolved": "https://registry.npmjs.org/iterator.prototype/-/iterator.prototype-1.1.2.tgz",
+       "integrity": "sha512-DR33HMMr8EzwuRL8Y9D3u2BMj8+RqSE850jfGu59kS7tbmPLzGkZmVSfyCFSDxuZiEY6Rzt3T2NA/qU+NwVj1w==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "define-properties": "^1.2.1",
+         "get-intrinsic": "^1.2.1",
+@@ -4730,6 +5156,8 @@
      },
      "node_modules/jackspeak": {
        "version": "2.3.6",
@@ -527,7 +1511,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "BlueOak-1.0.0",
        "dependencies": {
-@@ -4813,6 +4931,8 @@
+@@ -4813,6 +5241,8 @@
      },
      "node_modules/json-stable-stringify-without-jsonify": {
        "version": "1.0.1",
@@ -536,7 +1520,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -4848,6 +4968,8 @@
+@@ -4848,6 +5278,8 @@
      },
      "node_modules/jsonfile": {
        "version": "6.1.0",
@@ -545,7 +1529,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -4949,6 +5071,8 @@
+@@ -4862,7 +5294,6 @@
+       "resolved": "https://registry.npmjs.org/jsx-ast-utils/-/jsx-ast-utils-3.3.5.tgz",
+       "integrity": "sha512-ZZow9HBI5O6EPgSJLUb8n2NKgmVWTwCvHGwFuJlMjvLFqlGG6pjirPhtdsseaLZjSibD8eegzmYpUZwoIlj2cQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "array-includes": "^3.1.6",
+         "array.prototype.flat": "^1.3.1",
+@@ -4949,6 +5380,8 @@
      },
      "node_modules/lodash.merge": {
        "version": "4.6.2",
@@ -554,7 +1546,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -4967,6 +5091,8 @@
+@@ -4957,7 +5390,6 @@
+       "resolved": "https://registry.npmjs.org/loose-envify/-/loose-envify-1.4.0.tgz",
+       "integrity": "sha512-lyuxPGr/Wfhrlem2CL/UcnUc1zcqKAImBDzukY7Y5F/yQiNdko6+fRLevlw1HgMySw7f611UIY408EtxRSoK3Q==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "js-tokens": "^3.0.0 || ^4.0.0"
+       },
+@@ -4967,6 +5399,8 @@
      },
      "node_modules/lru-cache": {
        "version": "6.0.0",
@@ -563,7 +1563,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -5021,6 +5147,8 @@
+@@ -4981,7 +5415,6 @@
+       "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-0.30.10.tgz",
+       "integrity": "sha512-iIRwTIf0QKV3UAnYK4PU8uiEc4SRh5jX0mwpIwETPpHdhVM4f53RSwS/vXvN1JhGX+Cs7B8qIq3d6AH49O5fAQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "@jridgewell/sourcemap-codec": "^1.4.15"
+       }
+@@ -5021,6 +5454,8 @@
      },
      "node_modules/merge2": {
        "version": "1.4.1",
@@ -572,7 +1580,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -5049,6 +5177,8 @@
+@@ -5049,6 +5484,8 @@
      },
      "node_modules/micromatch": {
        "version": "4.0.5",
@@ -581,7 +1589,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -5061,6 +5191,8 @@
+@@ -5061,6 +5498,8 @@
      },
      "node_modules/mime-db": {
        "version": "1.52.0",
@@ -590,7 +1598,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -5069,6 +5201,8 @@
+@@ -5069,6 +5508,8 @@
      },
      "node_modules/mime-types": {
        "version": "2.1.35",
@@ -599,7 +1607,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -5113,6 +5247,8 @@
+@@ -5113,6 +5554,8 @@
      },
      "node_modules/minipass": {
        "version": "7.0.4",
@@ -608,7 +1616,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "engines": {
-@@ -5170,6 +5306,8 @@
+@@ -5170,6 +5613,8 @@
      },
      "node_modules/ms": {
        "version": "2.1.2",
@@ -617,7 +1625,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -5194,6 +5332,8 @@
+@@ -5184,7 +5629,6 @@
+           "url": "https://github.com/sponsors/ai"
+         }
+       ],
+-      "peer": true,
+       "bin": {
+         "nanoid": "bin/nanoid.cjs"
+       },
+@@ -5194,6 +5638,8 @@
      },
      "node_modules/natural-compare": {
        "version": "1.4.0",
@@ -626,7 +1642,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -5205,6 +5345,8 @@
+@@ -5205,6 +5651,8 @@
      },
      "node_modules/node-fetch": {
        "version": "2.7.0",
@@ -635,7 +1651,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -5236,6 +5378,8 @@
+@@ -5236,6 +5684,8 @@
      },
      "node_modules/node-version-compare": {
        "version": "1.0.3",
@@ -644,7 +1660,71 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -5471,6 +5615,8 @@
+@@ -5349,7 +5799,6 @@
+       "resolved": "https://registry.npmjs.org/object-assign/-/object-assign-4.1.1.tgz",
+       "integrity": "sha512-rJgTQnkUnH1sFw8yT6VSU3zD3sWmu6sZhIseY8VX+GRu3P6F7Fu+JNDoXfklElbLJSnc3FUQHVe4cU5hj+BcUg==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">=0.10.0"
+       }
+@@ -5359,7 +5808,6 @@
+       "resolved": "https://registry.npmjs.org/object-inspect/-/object-inspect-1.13.1.tgz",
+       "integrity": "sha512-5qoj1RUiKOMsCCNLV1CBiPYE10sziTsnmNxkAI/rZhiD63CF7IqdFGC/XzjWjpSgLf0LxXX3bDFIh0E18f6UhQ==",
+       "dev": true,
+-      "peer": true,
+       "funding": {
+         "url": "https://github.com/sponsors/ljharb"
+       }
+@@ -5369,7 +5817,6 @@
+       "resolved": "https://registry.npmjs.org/object-keys/-/object-keys-1.1.1.tgz",
+       "integrity": "sha512-NuAESUOUMrlIXOfHKzD6bpPu3tYt3xvjNdRIQ+FeT0lNb4K8WR70CaDxhuNguS2XG+GjkyMwOzsN5ZktImfhLA==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       }
+@@ -5379,7 +5826,6 @@
+       "resolved": "https://registry.npmjs.org/object.assign/-/object.assign-4.1.5.tgz",
+       "integrity": "sha512-byy+U7gp+FVwmyzKPYhW2h5l3crpmGsxl7X2s8y43IgxvG4g3QZ6CffDtsNQy1WsmZpQbO+ybo0AlW7TY6DcBQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.5",
+         "define-properties": "^1.2.1",
+@@ -5398,7 +5844,6 @@
+       "resolved": "https://registry.npmjs.org/object.entries/-/object.entries-1.1.8.tgz",
+       "integrity": "sha512-cmopxi8VwRIAw/fkijJohSfpef5PdN0pMQJN6VC/ZKvn0LIknWD8KtgY6KlQdEc4tIjcQ3HxSMmnvtzIscdaYQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -5413,7 +5858,6 @@
+       "resolved": "https://registry.npmjs.org/object.fromentries/-/object.fromentries-2.0.8.tgz",
+       "integrity": "sha512-k6E21FzySsSK5a21KRADBd/NGneRegFO5pLHfdQLpRDETUNJueLXs3WCzyQ3tFRDYgbq3KHGXfTbi2bs8WQ6rQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -5432,7 +5876,6 @@
+       "resolved": "https://registry.npmjs.org/object.hasown/-/object.hasown-1.1.4.tgz",
+       "integrity": "sha512-FZ9LZt9/RHzGySlBARE3VF+gE26TxR38SdmqOqliuTnl9wrKulaQs+4dee1V+Io8VfxqzAfHu6YuRgUy8OHoTg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "define-properties": "^1.2.1",
+         "es-abstract": "^1.23.2",
+@@ -5450,7 +5893,6 @@
+       "resolved": "https://registry.npmjs.org/object.values/-/object.values-1.2.0.tgz",
+       "integrity": "sha512-yBYjY9QX2hnRmZHAjG/f13MzmBzxzYgQhFrke06TTyKY5zSTEqkOeukBzIdVA3j3ulu8Qa3MbVFShV7T2RmGtQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -5471,6 +5913,8 @@
      },
      "node_modules/once": {
        "version": "1.4.0",
@@ -653,7 +1733,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -5625,6 +5771,8 @@
+@@ -5625,6 +6069,8 @@
      },
      "node_modules/path-key": {
        "version": "3.1.1",
@@ -662,7 +1742,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -5639,6 +5787,8 @@
+@@ -5639,6 +6085,8 @@
      },
      "node_modules/path-scurry": {
        "version": "1.10.1",
@@ -671,7 +1751,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "BlueOak-1.0.0",
        "dependencies": {
-@@ -5654,6 +5804,8 @@
+@@ -5654,6 +6102,8 @@
      },
      "node_modules/path-scurry/node_modules/lru-cache": {
        "version": "10.2.0",
@@ -680,7 +1760,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "engines": {
-@@ -5662,6 +5814,8 @@
+@@ -5662,6 +6112,8 @@
      },
      "node_modules/path-type": {
        "version": "4.0.0",
@@ -689,7 +1769,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -5676,6 +5830,8 @@
+@@ -5676,6 +6128,8 @@
      },
      "node_modules/pend": {
        "version": "1.2.0",
@@ -698,7 +1778,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -5693,6 +5849,8 @@
+@@ -5693,6 +6147,8 @@
      },
      "node_modules/picomatch": {
        "version": "2.3.1",
@@ -707,7 +1787,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -5704,6 +5862,8 @@
+@@ -5704,6 +6160,8 @@
      },
      "node_modules/pify": {
        "version": "2.3.0",
@@ -716,7 +1796,31 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -5818,6 +5978,8 @@
+@@ -5735,7 +6193,6 @@
+       "resolved": "https://registry.npmjs.org/possible-typed-array-names/-/possible-typed-array-names-1.0.0.tgz",
+       "integrity": "sha512-d7Uw+eZoloe0EHDIYoe+bQ5WXnGMOpmiZFTuMWCwpjzzkL2nTjcKiAk4hh8TjnGye2TwWOk3UXucZ+3rbmBa8Q==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">= 0.4"
+       }
+@@ -5759,7 +6216,6 @@
+           "url": "https://github.com/sponsors/ai"
+         }
+       ],
+-      "peer": true,
+       "dependencies": {
+         "nanoid": "^3.3.7",
+         "picocolors": "^1.0.0",
+@@ -5809,7 +6265,6 @@
+       "resolved": "https://registry.npmjs.org/prop-types/-/prop-types-15.8.1.tgz",
+       "integrity": "sha512-oj87CgZICdulUohogVAR7AjlC0327U4el4L6eAvOqCeudMDVU0NThNaV+b9Df4dXgSP1gXMTnPdhfe/2qDH5cg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "loose-envify": "^1.4.0",
+         "object-assign": "^4.1.1",
+@@ -5818,6 +6273,8 @@
      },
      "node_modules/pump": {
        "version": "3.0.0",
@@ -725,7 +1829,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -5836,6 +5998,8 @@
+@@ -5836,6 +6293,8 @@
      },
      "node_modules/queue-microtask": {
        "version": "1.2.3",
@@ -734,7 +1838,41 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "funding": [
          {
-@@ -6102,6 +6266,8 @@
+@@ -5867,8 +6326,7 @@
+       "version": "16.13.1",
+       "resolved": "https://registry.npmjs.org/react-is/-/react-is-16.13.1.tgz",
+       "integrity": "sha512-24e6ynE2H+OKt4kqsOvNd8kBpV65zoxbA4BVsEOB3ARVWQki/DHzaUoC5KuON/BiccDaCCTZBuOcfZs70kR8bQ==",
+-      "dev": true,
+-      "peer": true
++      "dev": true
+     },
+     "node_modules/read-pkg": {
+       "version": "5.2.0",
+@@ -5989,7 +6447,6 @@
+       "resolved": "https://registry.npmjs.org/reflect.getprototypeof/-/reflect.getprototypeof-1.0.6.tgz",
+       "integrity": "sha512-fmfw4XgoDke3kdI6h4xcUz1dG8uaiv5q9gcEwLS4Pnth2kxT+GZ7YehS1JTMGBQmtV7Y4GFGbs2re2NqhdozUg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -6020,7 +6477,6 @@
+       "resolved": "https://registry.npmjs.org/regexp.prototype.flags/-/regexp.prototype.flags-1.5.2.tgz",
+       "integrity": "sha512-NcDiDkTLuPR+++OCKB0nWafEmhg/Da8aUPLPMQbK+bxKKCm1/S5he+AqYa4PlMCVBalb4/yxIRub6qkEx5yJbw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.6",
+         "define-properties": "^1.2.1",
+@@ -6069,7 +6525,6 @@
+       "resolved": "https://registry.npmjs.org/resolve/-/resolve-2.0.0-next.5.tgz",
+       "integrity": "sha512-U7WjGVG9sH8tvjW5SmGbQuui75FiyjAX72HX15DwBBwF9dNiQZRQAg9nnPhYy+TUnE0+VcrttuvNI8oSxZcocA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "is-core-module": "^2.13.0",
+         "path-parse": "^1.0.7",
+@@ -6102,6 +6557,8 @@
      },
      "node_modules/reusify": {
        "version": "1.0.4",
@@ -743,7 +1881,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -6111,6 +6277,8 @@
+@@ -6111,6 +6568,8 @@
      },
      "node_modules/rimraf": {
        "version": "5.0.5",
@@ -752,7 +1890,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -6128,6 +6296,8 @@
+@@ -6128,6 +6587,8 @@
      },
      "node_modules/run-parallel": {
        "version": "1.2.0",
@@ -761,7 +1899,39 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "funding": [
          {
-@@ -6236,6 +6406,8 @@
+@@ -6153,7 +6614,6 @@
+       "resolved": "https://registry.npmjs.org/safe-array-concat/-/safe-array-concat-1.1.2.tgz",
+       "integrity": "sha512-vj6RsCsWBCf19jIeHEfkRMw8DPiBb+DMXklQ/1SGDHOMlHdPUkZXFQ2YdplS23zESTijAcurb1aSgJA3AgMu1Q==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "get-intrinsic": "^1.2.4",
+@@ -6172,7 +6632,6 @@
+       "resolved": "https://registry.npmjs.org/safe-regex-test/-/safe-regex-test-1.0.3.tgz",
+       "integrity": "sha512-CdASjNJPvRa7roO6Ra/gLYBTzYzzPyyBXxIMdGW3USQLyjWEls2RgW5UBTXaQVp+OrpeCK3bLem8smtmheoRuw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.6",
+         "es-errors": "^1.3.0",
+@@ -6205,7 +6664,6 @@
+       "resolved": "https://registry.npmjs.org/set-function-length/-/set-function-length-1.2.2.tgz",
+       "integrity": "sha512-pgRc4hJ4/sNjWCSS9AmnS40x3bNMDTknHgL5UaMBTMyJnU90EgWh1Rz+MC9eFu4BuN/UwZjKQuY/1v3rM7HMfg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "define-data-property": "^1.1.4",
+         "es-errors": "^1.3.0",
+@@ -6223,7 +6681,6 @@
+       "resolved": "https://registry.npmjs.org/set-function-name/-/set-function-name-2.0.2.tgz",
+       "integrity": "sha512-7PGFlmtwsEADb0WYyvCMa1t+yke6daIG4Wirafur5kcf+MhUnPms1UeR0CKQdTZD81yESwMHbtn+TR+dMviakQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "define-data-property": "^1.1.4",
+         "es-errors": "^1.3.0",
+@@ -6236,6 +6693,8 @@
      },
      "node_modules/shebang-command": {
        "version": "2.0.0",
@@ -770,7 +1940,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -6247,6 +6419,8 @@
+@@ -6247,6 +6706,8 @@
      },
      "node_modules/shebang-regex": {
        "version": "3.0.0",
@@ -779,7 +1949,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -6274,6 +6448,8 @@
+@@ -6258,7 +6719,6 @@
+       "resolved": "https://registry.npmjs.org/side-channel/-/side-channel-1.0.6.tgz",
+       "integrity": "sha512-fDW/EZ6Q9RiO8eFG8Hj+7u/oW+XrPTIChwCOM2+th2A6OblDtYYIpve9m+KvI9Z4C9qSEXlaGR6bTEYHReuglA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "es-errors": "^1.3.0",
+@@ -6274,6 +6734,8 @@
      },
      "node_modules/signal-exit": {
        "version": "4.1.0",
@@ -788,7 +1966,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "engines": {
-@@ -6291,6 +6467,8 @@
+@@ -6291,6 +6753,8 @@
      },
      "node_modules/slash": {
        "version": "3.0.0",
@@ -797,7 +1975,15 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -6360,6 +6538,8 @@
+@@ -6302,7 +6766,6 @@
+       "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.0.tgz",
+       "integrity": "sha512-itJW8lvSA0TXEphiRoawsCksnlf8SyvmFzIhltqAHluXd88pkCd+cXJVHTDwdCr0IzwptSm035IHQktUu1QUMg==",
+       "dev": true,
+-      "peer": true,
+       "engines": {
+         "node": ">=0.10.0"
+       }
+@@ -6360,6 +6823,8 @@
      },
      "node_modules/string-width": {
        "version": "4.2.3",
@@ -806,7 +1992,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -6374,6 +6554,8 @@
+@@ -6374,6 +6839,8 @@
      "node_modules/string-width-cjs": {
        "name": "string-width",
        "version": "4.2.3",
@@ -815,7 +2001,39 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -6466,6 +6648,8 @@
+@@ -6390,7 +6857,6 @@
+       "resolved": "https://registry.npmjs.org/string.prototype.matchall/-/string.prototype.matchall-4.0.11.tgz",
+       "integrity": "sha512-NUdh0aDavY2og7IbBPenWqR9exH+E26Sv8e0/eTe1tltDGZL+GtBkDAnnyBtmekfK6/Dq3MkcGtzXFEd1LQrtg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -6417,7 +6883,6 @@
+       "resolved": "https://registry.npmjs.org/string.prototype.trim/-/string.prototype.trim-1.2.9.tgz",
+       "integrity": "sha512-klHuCNxiMZ8MlsOihJhJEBJAiMVqU3Z2nEXWfWnIqjN0gEFS9J9+IxKozWWtQGcgoa1WUZzLjKPTr4ZHNFTFxw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -6436,7 +6901,6 @@
+       "resolved": "https://registry.npmjs.org/string.prototype.trimend/-/string.prototype.trimend-1.0.8.tgz",
+       "integrity": "sha512-p73uL5VCHCO2BZZ6krwwQE3kCzM7NKmis8S//xEC6fQonchbum4eP6kR4DLEjQFO3Wnj3Fuo8NM0kOSjVdHjZQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -6451,7 +6915,6 @@
+       "resolved": "https://registry.npmjs.org/string.prototype.trimstart/-/string.prototype.trimstart-1.0.8.tgz",
+       "integrity": "sha512-UXSH262CSZY1tfu3G3Secr6uGLCFVPMhIqHjlgCUtCCcgihYc/xKs9djMTMUOb2j1mVSeU8EU6NWc/iQKU6Gfg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "define-properties": "^1.2.1",
+@@ -6466,6 +6929,8 @@
      },
      "node_modules/strip-ansi": {
        "version": "6.0.1",
@@ -824,7 +2042,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -6478,6 +6662,8 @@
+@@ -6478,6 +6943,8 @@
      "node_modules/strip-ansi-cjs": {
        "name": "strip-ansi",
        "version": "6.0.1",
@@ -833,7 +2051,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -6525,6 +6711,8 @@
+@@ -6525,6 +6992,8 @@
      },
      "node_modules/supports-color": {
        "version": "7.2.0",
@@ -842,7 +2060,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -6595,11 +6783,15 @@
+@@ -6595,11 +7064,15 @@
      },
      "node_modules/text-table": {
        "version": "0.2.0",
@@ -858,7 +2076,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -6638,6 +6830,8 @@
+@@ -6638,6 +7111,8 @@
      },
      "node_modules/tr46": {
        "version": "0.0.3",
@@ -867,7 +2085,39 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT"
      },
-@@ -6770,6 +6964,8 @@
+@@ -6696,7 +7171,6 @@
+       "resolved": "https://registry.npmjs.org/typed-array-buffer/-/typed-array-buffer-1.0.2.tgz",
+       "integrity": "sha512-gEymJYKZtKXzzBzM4jqa9w6Q1Jjm7x2d+sh19AdsD4wqnMPDYyvwpsIc2Q/835kHuo3BEQ7CjelGhfTsoBb2MQ==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "es-errors": "^1.3.0",
+@@ -6711,7 +7185,6 @@
+       "resolved": "https://registry.npmjs.org/typed-array-byte-length/-/typed-array-byte-length-1.0.1.tgz",
+       "integrity": "sha512-3iMJ9q0ao7WE9tWcaYKIptkNBuOIcZCCT0d4MRvuuH88fEoEH62IuQe0OtraD3ebQEoTRk8XCBoknUNc1Y67pw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "for-each": "^0.3.3",
+@@ -6731,7 +7204,6 @@
+       "resolved": "https://registry.npmjs.org/typed-array-byte-offset/-/typed-array-byte-offset-1.0.2.tgz",
+       "integrity": "sha512-Ous0vodHa56FviZucS2E63zkgtgrACj7omjwd/8lTEMEPFFyjfixMZ1ZXenpgCFBBt4EC1J2XsyVS2gkG0eTFA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "available-typed-arrays": "^1.0.7",
+         "call-bind": "^1.0.7",
+@@ -6752,7 +7224,6 @@
+       "resolved": "https://registry.npmjs.org/typed-array-length/-/typed-array-length-1.0.6.tgz",
+       "integrity": "sha512-/OxDN6OtAk5KBpGb28T+HZc2M+ADtvRxXrKKbUwtsLgdoxgX13hyy7ek6bFRl5+aBs2yZzB0c4CnQfAtVypW/g==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.7",
+         "for-each": "^0.3.3",
+@@ -6770,8 +7241,11 @@
      },
      "node_modules/typescript": {
        "version": "4.9.5",
@@ -875,8 +2125,19 @@ index 8ff8254..9ea50fc 100644
 +      "integrity": "sha512-1FXk9E2Hm+QzZQ7z+McJiHL4NW1F2EzMu9Nq9i3zAaGqibafqYwCVU6WyWAuyQRRzOlxou8xZSyXLEN8oKj24g==",
        "dev": true,
        "license": "Apache-2.0",
++      "peer": true,
        "bin": {
-@@ -6829,6 +7025,8 @@
+         "tsc": "bin/tsc",
+         "tsserver": "bin/tsserver"
+@@ -6791,7 +7265,6 @@
+       "resolved": "https://registry.npmjs.org/unbox-primitive/-/unbox-primitive-1.0.2.tgz",
+       "integrity": "sha512-61pPlCD9h51VoreyJ0BReideM3MDKMKnh6+V9L08331ipq6Q8OFXZYiqP6n/tbHx4s5I9uRhcye6BrbkizkBDw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "call-bind": "^1.0.2",
+         "has-bigints": "^1.0.2",
+@@ -6829,6 +7302,8 @@
      },
      "node_modules/universalify": {
        "version": "2.0.0",
@@ -885,7 +2146,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -6902,11 +7100,15 @@
+@@ -6902,11 +7377,15 @@
      },
      "node_modules/webidl-conversions": {
        "version": "3.0.1",
@@ -901,7 +2162,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -6916,6 +7118,8 @@
+@@ -6916,6 +7395,8 @@
      },
      "node_modules/which": {
        "version": "2.0.2",
@@ -910,7 +2171,39 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC",
        "dependencies": {
-@@ -7013,6 +7217,8 @@
+@@ -6933,7 +7414,6 @@
+       "resolved": "https://registry.npmjs.org/which-boxed-primitive/-/which-boxed-primitive-1.0.2.tgz",
+       "integrity": "sha512-bwZdv0AKLpplFY2KZRX6TvyuN7ojjr7lwkg6ml0roIy9YeuSr7JS372qlNW18UQYzgYK9ziGcerWqZOmEn9VNg==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "is-bigint": "^1.0.1",
+         "is-boolean-object": "^1.1.0",
+@@ -6950,7 +7430,6 @@
+       "resolved": "https://registry.npmjs.org/which-builtin-type/-/which-builtin-type-1.1.3.tgz",
+       "integrity": "sha512-YmjsSMDBYsM1CaFiayOVT06+KJeXf0o5M/CAd4o1lTadFAtacTUM49zoYxr/oroopFDfhvN6iEcBxUyc3gvKmw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "function.prototype.name": "^1.1.5",
+         "has-tostringtag": "^1.0.0",
+@@ -6977,7 +7456,6 @@
+       "resolved": "https://registry.npmjs.org/which-collection/-/which-collection-1.0.2.tgz",
+       "integrity": "sha512-K4jVyjnBdgvc86Y6BkaLZEN933SwYOuBFkdmBu9ZfkcAbdVbpITnDmjvZ/aQjRXQrv5EPkTnD1s39GiiqbngCw==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "is-map": "^2.0.3",
+         "is-set": "^2.0.3",
+@@ -6996,7 +7474,6 @@
+       "resolved": "https://registry.npmjs.org/which-typed-array/-/which-typed-array-1.1.15.tgz",
+       "integrity": "sha512-oV0jmFtUky6CXfkqehVvBP/LSWJ2sy4vWMioiENyJLePrBO/yKyV9OyJySfAKosh+RYkIl5zJCNZ8/4JncrpdA==",
+       "dev": true,
+-      "peer": true,
+       "dependencies": {
+         "available-typed-arrays": "^1.0.7",
+         "call-bind": "^1.0.7",
+@@ -7013,6 +7490,8 @@
      },
      "node_modules/wrap-ansi": {
        "version": "8.1.0",
@@ -919,7 +2212,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -7030,6 +7236,8 @@
+@@ -7030,6 +7509,8 @@
      "node_modules/wrap-ansi-cjs": {
        "name": "wrap-ansi",
        "version": "7.0.0",
@@ -928,7 +2221,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -7046,6 +7254,8 @@
+@@ -7046,6 +7527,8 @@
      },
      "node_modules/wrap-ansi/node_modules/ansi-regex": {
        "version": "6.0.1",
@@ -937,7 +2230,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -7057,6 +7267,8 @@
+@@ -7057,6 +7540,8 @@
      },
      "node_modules/wrap-ansi/node_modules/ansi-styles": {
        "version": "6.2.1",
@@ -946,7 +2239,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "engines": {
-@@ -7068,11 +7280,15 @@
+@@ -7068,11 +7553,15 @@
      },
      "node_modules/wrap-ansi/node_modules/emoji-regex": {
        "version": "9.2.2",
@@ -962,7 +2255,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -7089,6 +7305,8 @@
+@@ -7089,6 +7578,8 @@
      },
      "node_modules/wrap-ansi/node_modules/strip-ansi": {
        "version": "7.1.0",
@@ -971,7 +2264,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "MIT",
        "dependencies": {
-@@ -7103,6 +7321,8 @@
+@@ -7103,6 +7594,8 @@
      },
      "node_modules/wrappy": {
        "version": "1.0.2",
@@ -980,7 +2273,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC"
      },
-@@ -7126,6 +7346,8 @@
+@@ -7126,6 +7619,8 @@
      },
      "node_modules/yallist": {
        "version": "4.0.0",
@@ -989,7 +2282,7 @@ index 8ff8254..9ea50fc 100644
        "dev": true,
        "license": "ISC"
      },
-@@ -7199,6 +7421,8 @@
+@@ -7199,6 +7694,8 @@
      },
      "node_modules/yauzl": {
        "version": "2.10.0",
diff --git a/pkgs/by-name/co/coc-sumneko-lua/package.nix b/pkgs/by-name/co/coc-sumneko-lua/package.nix
index 1de2513c650e..296a819dfde5 100644
--- a/pkgs/by-name/co/coc-sumneko-lua/package.nix
+++ b/pkgs/by-name/co/coc-sumneko-lua/package.nix
@@ -43,7 +43,7 @@ buildNpmPackage (finalAttrs: {
     ./package-lock-fix.patch
   ];
 
-  npmDepsHash = "sha256-NEUDQm4hzhGJyEdiBBrSWa8fMw3DcnnPJJo0m+HgZ5U=";
+  npmDepsHash = "sha256-w+KGPWPaIwIqr1HFAb9Nfq1s9/kDTESVzsw/Xky5R40=";
 
   nativeBuildInputs = [ esbuild' ];
 
