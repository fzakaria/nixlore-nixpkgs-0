From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.reva: 7.3.1 -> 7.3.2
Date: Sat, 14 Nov 2026 09:23:18 +0000
Message-ID: <588040.patch.59780fd61f1a@nixpkgs.nixlore.dev>
In-Reply-To: <588040@nixpkgs.nixlore.dev>
References: <588040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588040/commits/59780fd61f1ae7ac15d7bf1fb72cd1bf0e918e58
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cyberkaida/reverse-engineering-assistant/releases/tag/v7.3.2
---
 .../gh/ghidra/extensions/reva/default.nix     |   6 +-
 .../gh/ghidra/extensions/reva/deps.json       | 144 ++++++++++--------
 2 files changed, 81 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/gh/ghidra/extensions/reva/default.nix b/pkgs/by-name/gh/ghidra/extensions/reva/default.nix
index a022ac1ab4e9..1157ca0ff16f 100644
--- a/pkgs/by-name/gh/ghidra/extensions/reva/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/reva/default.nix
@@ -6,13 +6,13 @@
 }:
 buildGhidraExtension (finalAttrs: {
   pname = "reva";
-  version = "7.3.1";
+  version = "7.3.2";
 
   src = fetchFromGitHub {
     owner = "cyberkaida";
     repo = "reverse-engineering-assistant";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-eYZeyhXlGwLVa/k77Y5x2OeGo/m9fh3VauzAqB+obxw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rCLaC2VZyKpgFsAgY9gxWmHCMccyRsoRncynur4zvhs=";
   };
 
   mitmCache = gradle.fetchDeps {
diff --git a/pkgs/by-name/gh/ghidra/extensions/reva/deps.json b/pkgs/by-name/gh/ghidra/extensions/reva/deps.json
index 6f212910bf2b..7c0d37b6a5f5 100644
--- a/pkgs/by-name/gh/ghidra/extensions/reva/deps.json
+++ b/pkgs/by-name/gh/ghidra/extensions/reva/deps.json
@@ -12,11 +12,14 @@
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-base/2.22.1": {
-   "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
+  "com/fasterxml/jackson#jackson-base/2.22.4": {
+   "pom": "sha256-UbXMV9949QpDIQ5XcHX2g5njHd5xUEVeF50knmN1gqE="
   },
-  "com/fasterxml/jackson#jackson-bom/2.22.1": {
-   "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
+  "com/fasterxml/jackson#jackson-bom/2.22.2": {
+   "pom": "sha256-qTrVuEYvjVkgsShkepufI2NCtP1OcSh9qfcYf9hkLwI="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.22.4": {
+   "pom": "sha256-o8AGiKe/jhKEURN7aPkNkTeVejcnVgg9dFVaRyQdFjY="
   },
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
@@ -29,41 +32,41 @@
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.22.1": {
-   "jar": "sha256-lB/wKbzbk+g9IJzlFsGn+4u6wH0KL6Ei9b8ZSyzXtPQ=",
-   "module": "sha256-2nBmcafpaPNqosDDxCOXdRzkfMlSsmS8KnRG2iddjgs=",
-   "pom": "sha256-NFUcbI1ypKIhX9Bf3PL05pPv+Z5uVGMr1XzyZ0R44pM="
+  "com/fasterxml/jackson/core#jackson-core/2.22.4": {
+   "jar": "sha256-LTDDdc3eqWV6Hh75dUeiaUtmOzVfrLTeU6CXeCsxLRo=",
+   "module": "sha256-9IozAFtJUPkK8K7XNcKcnn5D354qTWSdt6LcLpDOlvU=",
+   "pom": "sha256-NxtoWbWMP8HAgj/mbh5tarJRupmyb33OiDu7fEOQbCE="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.22.1": {
-   "jar": "sha256-fc1+U77B9Wx60ni9HKCEC+vMWV1hzkTWqEOau3W5ZbI=",
-   "module": "sha256-BU8QUBvTY+X9iCI7aoKAEJ+L+gx2EGgeWGadVyC3GrI=",
-   "pom": "sha256-C8j5jHvXIyvJAyT8Y8L1b3rpLe4r8NwwNmn04t6MH2k="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.4": {
+   "jar": "sha256-1Mv4lHCH8wWGmCaAGROr3FBzWh+rIHShmT57xnypdKM=",
+   "module": "sha256-/fYppFUne4aWoOeVM9mVMb6n9fXtr2yrOGRmCLjLucM=",
+   "pom": "sha256-gYZ8PJnA4BTRM1VPLTDNrXjsWM8bVghwiCBOHl6zS6o="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.1": {
-   "jar": "sha256-zDoOVAeRqaHLzXWEdnuEVy/9oLcoI4VlWPR96mmujtE=",
-   "module": "sha256-9BhDAoPmesN0h+Ny16vC+952P+OeAK06Y+hkQ1bRpG4=",
-   "pom": "sha256-SDRavJ9jg35z7wr4MZOyaOBdHA5j4pNP3L144m6JMv8="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.4": {
+   "jar": "sha256-L1XiuGT2NUsk1LzM1Ij3xKP85Jd/jI260HJCpo4R3ek=",
+   "module": "sha256-pd8Y3nAhyJoWYJNQ0AnghDR7uaqvGhcft1t4l6gBqZc=",
+   "pom": "sha256-y3aV5D+ZrouyQPHkMBNXx7Hn9VsKdumbyVnVGu3tXkE="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.1": {
-   "pom": "sha256-gWgEG1ExNxbE/aqgRjdrDv7nixxCznOipdHEr4oboLY="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.4": {
+   "pom": "sha256-V8orRfO0AV7kLovOpLiGuqhWnqtLw0ZUy/NBC8u3qP4="
   },
-  "com/networknt#json-schema-validator/2.0.0": {
-   "jar": "sha256-7pQCQQQ64BgB31lUvDdEv3I8RJ/w2nGfl+G5poiXOdc=",
-   "pom": "sha256-k1SvFT2v0SLKW3LRr+szoE0CYqZKTBW/sNjzCNmC0jE="
+  "com/networknt#json-schema-validator/2.0.4": {
+   "jar": "sha256-SFZynI84/7oCOAsIlbfpilEfbmih+2QkeC8+ZUnbugc=",
+   "pom": "sha256-YtbnP0+uVRUztMObpgy9uyUI+WHx91L2QxVJsWWzRgQ="
   },
-  "io/modelcontextprotocol/sdk#mcp-bom/2.0.0": {
-   "pom": "sha256-NcwG5FYENe0OmKHbBB8UjkmeQXwvUGrqftldzTt2a54="
+  "io/modelcontextprotocol/sdk#mcp-bom/2.1.0": {
+   "pom": "sha256-jGwTrBP+uziMI/NtaBP8RTH3OtMBPal4TOQ4qPTc4J8="
   },
-  "io/modelcontextprotocol/sdk#mcp-core/2.0.0": {
-   "jar": "sha256-VsH5nMXpky/Ou1fU2C+J0LZB+QJ1/BnQsTL2zn0eqyw=",
-   "pom": "sha256-FyKaqFvCwejRsfFw6lD6RzBS7dvOy6KggcXSzqEunfc="
+  "io/modelcontextprotocol/sdk#mcp-core/2.1.0": {
+   "jar": "sha256-RQ6yJ4qL2LppQGRmf4TSalLi1oReyB37Qohc1elqf3U=",
+   "pom": "sha256-5YJLNEO6mMucUZtJlugTJRM1cC0QvefPXcYZ0dMQdwA="
   },
-  "io/modelcontextprotocol/sdk#mcp-json-jackson2/2.0.0": {
-   "jar": "sha256-p730Z/tZsWdaPkGRtJ6wcAhpyCzPKthe9w2WKuWejJw=",
-   "pom": "sha256-9VcWQXlN32HSTTLcNgAD2QUWzGK60ClwpnAQqImHEkw="
+  "io/modelcontextprotocol/sdk#mcp-json-jackson2/2.1.0": {
+   "jar": "sha256-mv3wLLek1BaO3w4//B4QalmX46Cp6wKd00Zg+5ZcAqM=",
+   "pom": "sha256-unzSmawZOELlWnA62vlIcDAI47000CS3pMMCcFyO1BY="
   },
-  "io/netty#netty-bom/4.2.16.Final": {
-   "pom": "sha256-WdUPXJUeZFXEdP5SYbfYSyxUa5wfxzl2+yzWbbWEkzg="
+  "io/netty#netty-bom/4.2.18.Final": {
+   "pom": "sha256-EnSGndEVWbhJAJmn5vPtlO3freKCvpFieGPKyPxwVmM="
   },
   "io/projectreactor#reactor-core/3.7.0": {
    "jar": "sha256-FK661Igt7x+IOJZWz5tGF39rCQuwCgcHAl12rqyq6tI=",
@@ -95,48 +98,57 @@
    "jar": "sha256-NXXcuKmPr5Q9PBWVxHoWBHxPzoqD67smJi8aL2dUY1c=",
    "pom": "sha256-7n+6hWnDu1wekeWBL9n0oPMb4n5WjVNU4a39GRGfl7M="
   },
+  "org/apache#apache/38": {
+   "pom": "sha256-mwpfKN37S3UAo3AivugkXv3QRPuaPXn7gnVQkj7MxLU="
+  },
+  "org/apache/directory/api#api-parent/2.1.8": {
+   "pom": "sha256-vn3PG2mqTAWD0i/KTI8S50KZH3JOBJ7+jqIzizmHnfw="
+  },
+  "org/apache/directory/project#project/51": {
+   "pom": "sha256-5XxxI8G+vC3kKVaPvJ3wAZzys7clMeP3Iq3GwuVBJyA="
+  },
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-core/12.1.12": {
-   "pom": "sha256-nqpkHNv0IG7bApKpwZPuVtUv7Vuq1fdJjli6NmToRGo="
+  "org/eclipse/jetty#jetty-core/12.1.14": {
+   "pom": "sha256-Esdo/NRlScw6xbcTnclZVPG9Hjom6jeux/j2Clo/BL4="
   },
-  "org/eclipse/jetty#jetty-http/12.1.12": {
-   "jar": "sha256-VHbhbvfiiIPbo2ae4GSRAh5Kmuupp2+QGj9cK7UlKj4=",
-   "pom": "sha256-bgPuJmgZ6Yxx0jKDjCk93oOQXoK8RbIHIIK8mb4kxdI="
+  "org/eclipse/jetty#jetty-http/12.1.14": {
+   "jar": "sha256-qJjz2tmcJQVAkEfYScrH9lLs7VhT+drXETlaJs1oHhM=",
+   "pom": "sha256-p8688ejxWCHke/mTUTHLUad3iUxtj33XOuTbKRGbuIM="
   },
-  "org/eclipse/jetty#jetty-io/12.1.12": {
-   "jar": "sha256-qAmmpTStzPqgi8qUqlQyjjrIWJc8zdvadw9+ng9Qmfw=",
-   "pom": "sha256-SMaPqYI3xlbbZmpMPG71jmK4KSInPwXndlX4ANPvofU="
+  "org/eclipse/jetty#jetty-io/12.1.14": {
+   "jar": "sha256-mkFFLzYvW9luAX8W1rZtGdLWClmB6v03KTZ8HVNetek=",
+   "pom": "sha256-ecSUyrc46e1/SPGxkP7eBV+x2zxxlRyFItIgjCFWBzI="
   },
-  "org/eclipse/jetty#jetty-project/12.1.12": {
-   "pom": "sha256-VH0wCHuiHkP+WYaP1SotJ5Z6J5wYfkQAnY77UuYH0II="
+  "org/eclipse/jetty#jetty-project/12.1.14": {
+   "pom": "sha256-VQANUfuc8zdvoIUeTM9b+dBAoK/12VYkqz1A1UsR3vU="
   },
-  "org/eclipse/jetty#jetty-security/12.1.12": {
-   "jar": "sha256-/MAgbBrGa2Mu8ppZzPdsPzc3pi71RpSx0RHusubv6AQ=",
-   "pom": "sha256-U4FyvhR2cddMhkGrBGmOiu6g1VeyUjRlzX/QEGYtc+4="
+  "org/eclipse/jetty#jetty-security/12.1.14": {
+   "jar": "sha256-YtSiRrl4re5k0IECVUZGagXue1ex3WKT2TlTqAuky+c=",
+   "pom": "sha256-OuQANxWh3Nhnt/lUkyz+qd33Grlom/Rk8r3PUJBUS2o="
   },
-  "org/eclipse/jetty#jetty-server/12.1.12": {
-   "jar": "sha256-m6BLuNARREoQhzpRscuCl8BPcNtVyKjZ78w6m5eJZ4c=",
-   "pom": "sha256-Tu5M9deg/cJE25qcciRNg/R0EnPnl/8qm1bVPIhBU/A="
+  "org/eclipse/jetty#jetty-server/12.1.14": {
+   "jar": "sha256-YqLGkeyztgF457GmTUmCYdMbzvdt0ZFHuJ3LLG94TzA=",
+   "pom": "sha256-dQoGe8xPaR7IXRZcktgpRf784FET19xyx5VMf7hNeeI="
   },
-  "org/eclipse/jetty#jetty-session/12.1.12": {
-   "jar": "sha256-c66kzdkfICfaGgnNWVO2YWJQF5cdU9jh/zQvhUd1KwY=",
-   "pom": "sha256-vePNbJU36R+gzMfRnX8GrgMVtTrMe1cITr69CBNHon4="
+  "org/eclipse/jetty#jetty-session/12.1.14": {
+   "jar": "sha256-WwkeYTK6MKVs6HLgfNwN4mMWPkb4jV3qmTENOm0AiZo=",
+   "pom": "sha256-qGJ1dj+4IMd2abQKWERE//eSzwIfkA/rMfZcFrBSkFc="
   },
-  "org/eclipse/jetty#jetty-util/12.1.12": {
-   "jar": "sha256-9vv6Yc/MoDL/gq2P87ZqFDdAR/FUhlIdvImmwN8ZzPI=",
-   "pom": "sha256-eCrCEhiwTfZ9iul15efruAnU5xqaOmns/3WTLSUJ2Dc="
+  "org/eclipse/jetty#jetty-util/12.1.14": {
+   "jar": "sha256-3rKke7llnGkHbaECDQWMDt7bph3NGuvM+D/ORxkWStw=",
+   "pom": "sha256-amQplMjFB6O4BojLoqimYL7Ohi9vO76cYjItVS3V1xQ="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.12": {
-   "jar": "sha256-AhN16oDYS1+dRiYJFvwEUNxPrlqVzoD4KJ6HoNsH3kc=",
-   "pom": "sha256-Zrs4kWuCCy+UOLo+oEx0qk/++fPFaJ8pPEl+iBYB6J0="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.14": {
+   "jar": "sha256-z+pvqDG4vxGauXpzJx+2EZSmeMn/ygZhquzv3lM2jto=",
+   "pom": "sha256-Uqsk7eNSwd8ofgksGeJQB3VFthfepxucYqHXSw9BvgM="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.1.12": {
-   "pom": "sha256-MUmlwSd9YfONJkjw3seW504+23kJ/f5VdCakwh80Zoo="
+  "org/eclipse/jetty/ee10#jetty-ee10/12.1.14": {
+   "pom": "sha256-ayhe7Isq3+zvvJ63PkZ9mSVfKtbrxVlDn3I+HCDbDmo="
   },
   "org/hamcrest#hamcrest-core/1.3": {
    "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
@@ -153,20 +165,20 @@
   "org/hibernate/search#hibernate-search-bom/8.4.0.Final": {
    "pom": "sha256-XC3/spXiWY2OZ6MBzD73SddpQwKAAM+M57wyErh1qgI="
   },
-  "org/infinispan#infinispan-bom/16.2.1": {
-   "pom": "sha256-i4oxvfLj/PIiZWkxsjMcku/AIZAcfTpj4HuJ2XuDQpA="
+  "org/infinispan#infinispan-bom/16.2.3": {
+   "pom": "sha256-7dF3o+O9mnR62a/EFj3uksf6/OQptu4O8GhEVtLXcro="
   },
   "org/junit#junit-bom/5.14.3": {
    "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
    "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
   },
-  "org/junit#junit-bom/6.1.1": {
-   "module": "sha256-QLwON45eR3J0jqqc5ZM0dNSI0lq8TpJQsEVT1hb7mug=",
-   "pom": "sha256-EKrIAzxbuWlykvg3Zdo6yRdSJL6ttrnXVfOLW0ymozU="
+  "org/junit#junit-bom/6.1.3": {
+   "module": "sha256-n11X2tz6B/ezjvz7IrBS7OGIkiod92tamORKHfencBs=",
+   "pom": "sha256-qQAAQ2EKPpDIUud5prGo63JKnzEs9ffd1XhisBDGXcg="
   },
-  "org/mockito#mockito-core/5.23.0": {
-   "jar": "sha256-rilb69XRH6uXqyl4Fdx2FxiLhgA8vOPf1cDVw6bMSgw=",
-   "pom": "sha256-wC4pALknetv+EnVtfQuUcua55Zcq4fKNGaQaplE3d+M="
+  "org/mockito#mockito-core/5.24.0": {
+   "jar": "sha256-l6H4Na2EB1JVqjeAnkN57/VBJzwCxiAcutSb1ZUJMs0=",
+   "pom": "sha256-cYB0v8ujWS4yg6HLz/LrAWPd3XQuLtItVKeOr+2twGI="
   },
   "org/mockito#mockito-inline/5.2.0": {
    "jar": "sha256-7lLhwpmmMhhPuidKk3CZPgkUBCn15RbmxVcP1ldLKX8=",
