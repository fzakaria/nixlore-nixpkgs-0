From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mucommander: 1.5.2-1 -> 1.6.2-1
Date: Thu, 15 Oct 2026 08:48:58 +0000
Message-ID: <574359.patch.ac8e93ab965b@nixpkgs.nixlore.dev>
In-Reply-To: <574359@nixpkgs.nixlore.dev>
References: <574359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574359/commits/ac8e93ab965b497d3a6a3febfba9bbb179d32231
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi 1.2.0 (deepseek-flash)
---
 pkgs/by-name/mu/mucommander/deps.json   | 1533 +++++++++++++++++------
 pkgs/by-name/mu/mucommander/package.nix |    8 +-
 2 files changed, 1147 insertions(+), 394 deletions(-)

diff --git a/pkgs/by-name/mu/mucommander/deps.json b/pkgs/by-name/mu/mucommander/deps.json
index 0e59cecc9375..05810f404b7e 100644
--- a/pkgs/by-name/mu/mucommander/deps.json
+++ b/pkgs/by-name/mu/mucommander/deps.json
@@ -2,15 +2,15 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains": {
-  "jediterm#jediterm-core/3.44": {
-   "jar": "sha256-Q/2Dc3iZNA/xep98U1lyHbJStLNihN8n9s4LqmzmAaM=",
-   "module": "sha256-67xQBnyqqFEYVDLmEyEBPI1Ytp23Sg+v7UB4cgmrObc=",
-   "pom": "sha256-U5/B6iPpNAxjy8RhgGbDAu76qqTQfWpKPYHrO7eyb4Y="
+  "jediterm#jediterm-core/3.57": {
+   "jar": "sha256-49fGCt/evkdzKInR/yG8k23fmZBgmsVFAcfPdJsP5kA=",
+   "module": "sha256-l97aDD+lnzZft64YM7jCjZV4+6OUpvhKStOuscOHe5s=",
+   "pom": "sha256-Z6PY+zkHJxnj0Ub8NoLYN9ckg2GIs+D6P5RnsjP2sqg="
   },
-  "jediterm#jediterm-ui/3.44": {
-   "jar": "sha256-ytRKdiuw4QmysGYckbDXfCLR1YTYRc/aEc0TgOz9miQ=",
-   "module": "sha256-1Sm+X5gRtwUTawDUZ0gT2ZkMh8L/UhF7A/B/2NaP7rM=",
-   "pom": "sha256-OqwtXLhLqTLfJ2nh2eUdXqSQMLt0+usdlDiltgbBnpQ="
+  "jediterm#jediterm-ui/3.57": {
+   "jar": "sha256-BaUQWIgPrOF5O83umzFXjQyhYPz2A+dz06EsQdNf1D8=",
+   "module": "sha256-Yyu3/Uh+bdrwfZG3FXwwYTtiOvbhTEZhIEc6HeFN+a8=",
+   "pom": "sha256-TLaHjIF9FfpURyaNpuPHrH+GKi/Vl6e7SQ0MQ3D8AHA="
   },
   "pty4j#purejavacomm/0.0.11.1": {
    "jar": "sha256-McBIqGBX4HJyQpqibpBxPtvelq+XRzYvJ0cNjoajmKM=",
@@ -38,72 +38,52 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ant#ant/1.6.5": {
-   "jar": "sha256-8GpgHHGKfJJi10t+w7qtFMglhOiSNQibT4IdakTZ4eQ=",
-   "pom": "sha256-b83RPYGzLw7byJCBHS9z1HU7ZebkKe3QByxBYP4Hd0A="
+  "aopalliance#aopalliance/1.0": {
+   "jar": "sha256-Ct3sZw/tzT8RPFyAkdeDKA0j9146y4QbYanNsHk3agg=",
+   "pom": "sha256-JugjMBV9a4RLZ6gGSUXiBlgedyl3GD4+Mf7GBYqppZs="
   },
-  "avalon-framework#avalon-framework-api/4.3": {
-   "jar": "sha256-/tYc754BBkWve1K2lMlYmv5TLKF/SOl3+xysa8A5UL4=",
-   "pom": "sha256-rIWI73kN92pgZnpBEagAqhv6c9iFiYu/q4htrwyOtwY="
+  "biz/aQute/bnd#biz.aQute.bnd.annotation/7.1.0": {
+   "jar": "sha256-9pwt46aVwRPRJayAU8kqaAo86dAuolhFCVzy1GJqdmM=",
+   "pom": "sha256-WCLfSRg9+SK6Wa53Oi2Mzrhq4eIPQfGYcxMd0YJJT3o="
   },
-  "avalon-logkit#avalon-logkit/2.1": {
-   "jar": "sha256-XxE+SyULTHwh3T3aG7nkKgGwoBRTLjP8mnxzKr3Erpo=",
-   "pom": "sha256-7EPVfBpfHAORFIJgN67WhfuRZ17q7IXZ6h3MVgSJG6Y="
+  "biz/aQute/bnd#biz.aQute.bnd.embedded-repo/7.1.0": {
+   "jar": "sha256-5WPpmNGkCqFps7QEmbH+WykFxf+O+m8x1mkoF1CuAWY=",
+   "pom": "sha256-tvR+IDYZ2I8kZZX5nAuNkboc6eSVH0ze36/d7p/tk+o="
   },
-  "biz/aQute/bnd#biz.aQute.bnd.embedded-repo/6.4.0": {
-   "jar": "sha256-G9LIOa4YEoDsBrXCBRuE+sf1mZagUZQOGk24RtvG828=",
-   "pom": "sha256-677wPInYJxwp7I2b7oZWCG+D5M273AKTUtcBWk/mMNk="
+  "biz/aQute/bnd#biz.aQute.bnd.gradle/7.1.0": {
+   "jar": "sha256-suyhZYhs+loEQCDZK2qjXS3TTcJ1owebw13likTmqlc=",
+   "pom": "sha256-b0wmKOQ3xc/EnDrctgKQhApgxdNOOREKyefvPrAg7Yg="
   },
-  "biz/aQute/bnd#biz.aQute.bnd.gradle/6.4.0": {
-   "jar": "sha256-lakUFc2tA0LJJb97sDgwVye9TU1+MSLScClC/zWbCTo=",
-   "pom": "sha256-IhATjNEm8dfAKe0waawigmXckZfw3XSjyESPKwoXIpQ="
+  "biz/aQute/bnd#biz.aQute.bnd.util/7.1.0": {
+   "jar": "sha256-yNByfcawYZ3MfLEXS9yiHMmGKpFxUVH+MYg0c/bqeyc=",
+   "pom": "sha256-B09aeI8o6C9LOx4PkyMA1YSRLdd7f5rOFuyFqpZzz40="
   },
-  "biz/aQute/bnd#biz.aQute.bnd.util/6.4.0": {
-   "jar": "sha256-ZbW9Sg+rFoEvGADJj/dKA483o4v+iZrzgu/tTv3B4+E=",
-   "pom": "sha256-o9QfkwNfFvSai1AFrNPQlrfzJoagUVMNmhiuzT25DCE="
+  "biz/aQute/bnd#biz.aQute.bndlib/7.1.0": {
+   "jar": "sha256-loZCHwFO8vLLzT7zuZ3+tJLa/jSUoBZKkzN9+thMdoQ=",
+   "pom": "sha256-t6x1il/x+1A+xpLzeNLqEmzbdIEtW4W31Y6HyBskvgE="
   },
-  "biz/aQute/bnd#biz.aQute.bndlib/6.4.0": {
-   "jar": "sha256-NXFFB0hy+dv2fmKfzSN+YVJwflddc130U1KC+fWI0tg=",
-   "pom": "sha256-6jk7yLU4PHFhu+XjqqjPvQCzZkR1GiI4VaTJAEumrZw="
+  "biz/aQute/bnd#biz.aQute.repository/7.1.0": {
+   "jar": "sha256-6ovSZePE1iTMPfhVq2OYrlx0wm8FNv6CxYTgOrTInWo=",
+   "pom": "sha256-FpetB4Rx6ruAY5MblbOLNLEePzbRfpc0DZ2yM0g10z8="
   },
-  "biz/aQute/bnd#biz.aQute.repository/6.4.0": {
-   "jar": "sha256-0k3V0QvZ5gZ2FlJzpq6NWsYS4d/Mm4w0kSCWeciBL/U=",
-   "pom": "sha256-++slSN+o3ttLLtBwWu6vImqbriDrDwJdxHuKb366iXo="
+  "biz/aQute/bnd#biz.aQute.resolve/7.1.0": {
+   "jar": "sha256-+qICWE0kOcJhY784w7sBWwBMh2zBXqPqG9j0T09qTDQ=",
+   "pom": "sha256-rKn5kputqqO5Zi9gdS5cRYPne38sKpEXQEbfu1tYHDQ="
   },
-  "biz/aQute/bnd#biz.aQute.resolve/6.4.0": {
-   "jar": "sha256-wxf5KC5I2FlOK5d0mYbS2WX7vaYMO4MModjDcS14p+g=",
-   "pom": "sha256-290Wg307M+k0i/9KhTgPuiee4UapzAI6Ch9zm2y0FY4="
+  "ch/qos/logback#logback-classic/1.2.13": {
+   "jar": "sha256-k3r7IguR2KOU14vv2/WHxxru0onVguKpHnKn2SFyNx0=",
+   "pom": "sha256-kBqporUqpfsUyFP6vN1mCQyRUwa2I8QekeQ8EeyF8wE="
   },
-  "ch/qos/logback#logback-classic/1.2.3": {
-   "jar": "sha256-+1P4U55/y48JOlbhOBEgVuwdyAnrsCC1nYo2peusN+A=",
-   "pom": "sha256-oFHrGiVIuTyZq8qOtx1cddL/BpdmgpYDSBJLxJAaUxU="
+  "ch/qos/logback#logback-core/1.2.13": {
+   "jar": "sha256-B7FYb68iDAWCHQ8+2OLkF+IUyD9AZB926KkLE0wx/2s=",
+   "pom": "sha256-ahQC7PSHu4JzFdpnnhMG41eyrtJEhXio3gWNWvOd6b4="
   },
-  "ch/qos/logback#logback-core/1.2.3": {
-   "jar": "sha256-WUbYN/5vlgwCpT7aemkm7MPHWLvdaapFPuQp+FghfyI=",
-   "pom": "sha256-301xgexRZVuqqrBnlxGA12gWQ93SdBOfDDB426FOl+A="
+  "ch/qos/logback#logback-parent/1.2.13": {
+   "pom": "sha256-+ggxXoNuY/M3rZ0lIZQIav9UHNvXh6i3kDUVrDRpNk8="
   },
-  "ch/qos/logback#logback-core/1.4.0": {
-   "jar": "sha256-FOCaeJa+5u8uAFtI/FVg/iKZpXqCa8TB8cbUMALwUSw=",
-   "pom": "sha256-OQogrYWjQk0RPwyNj2ZNenc15gXEUwyuaxs/qz3EdQU="
-  },
-  "ch/qos/logback#logback-core/1.5.12": {
-   "pom": "sha256-q9tuWJh422jJrYYSyt8KIQm3hYd8ZGZnBafxaiTlouA="
-  },
-  "ch/qos/logback#logback-parent/1.2.3": {
-   "pom": "sha256-ec0CHa/HsCVdPN0/1wy6pjjfc5lXSaNI7oLEVjXqsmo="
-  },
-  "ch/qos/logback#logback-parent/1.4.0": {
-   "pom": "sha256-ybgE3cIX34pXkK2CP+5lVTGWzxnpVnn9Jc91LexG5Jo="
-  },
-  "ch/qos/logback#logback-parent/1.5.12": {
-   "pom": "sha256-5mDh8HDVA4UK4HUhcOBVzgLrb4KVb0wq816AFMPuWtU="
-  },
-  "ch/qos/logback/logback-core/maven-metadata": {
-   "xml": {
-    "groupId": "ch.qos.logback",
-    "lastUpdated": "20241025204506",
-    "release": "1.5.12"
-   }
+  "ch/qos/reload4j#reload4j/1.2.22": {
+   "jar": "sha256-Ii+Q0+aVQSGO9ucFR3SdaTvUwYRoF+W9eUmz4olQ+Z8=",
+   "pom": "sha256-8Tj74PC/646UKudkhCloKL2a77Z6qztIceyFhzdn5Pw="
   },
   "ch/randelshofer#fastdoubleparser/0.8.0": {
    "jar": "sha256-EP4oj9eiza9RdTMrc1Kfmr+P1U3P/zF9aWfAw1/7Ezs=",
@@ -157,9 +137,21 @@
    "module": "sha256-si4Dd4nD+0ukio8ctHk/86ftF4FFnQ/CxZmMmSpZfqo=",
    "pom": "sha256-IrYUPdZNJ/9S41KMkmXYsUeMhGEZE2lvBgK4n3E3DvE="
   },
+  "com/fasterxml#oss-parent/28": {
+   "pom": "sha256-xMNp42uIIK0m0ubHD/RK2Z76/hk5ml0ReOnqgvTS/Tg="
+  },
+  "com/fasterxml#oss-parent/33": {
+   "pom": "sha256-xUNwlkz8ziMZvZqF9eFPUAyFGJia5WsbR13xs0i3MQg="
+  },
+  "com/fasterxml#oss-parent/37": {
+   "pom": "sha256-YKEr3AmZFKsceL60ylMSgea2yQcZtnvCp/Z/YcIOep4="
+  },
   "com/fasterxml#oss-parent/38": {
    "pom": "sha256-yD+PRd/cqNC2s2YcYLP4R4D2cbEuBvka1dHBodH5Zug="
   },
+  "com/fasterxml#oss-parent/41": {
+   "pom": "sha256-r2UPpN1AC8V2kyC87wjtk4E/NJyr6CE9RprK+72UXYo="
+  },
   "com/fasterxml#oss-parent/43": {
    "pom": "sha256-5VhcwcNwebLjgXqJl5RXNvFYgxhE1Z0OTTpFsnYR+SY="
   },
@@ -169,36 +161,57 @@
   "com/fasterxml#oss-parent/50": {
    "pom": "sha256-9dpV3XuI+xcMRoAdF3dKZS+y9FgftbHQpfyGqhgrhXc="
   },
-  "com/fasterxml#oss-parent/56": {
-   "pom": "sha256-/UkfeIV0JBBtLj1gW815m1PTGlZc3IaEY8p+h120WlA="
+  "com/fasterxml#oss-parent/68": {
+   "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
   "com/fasterxml/jackson#jackson-base/2.10.0": {
    "pom": "sha256-r5dC9EUhQ/GySYSfgioZ84drb40wyufDVeu0oopIPQ4="
   },
+  "com/fasterxml/jackson#jackson-base/2.12.7": {
+   "pom": "sha256-F55U/ibI1N/pJf7jHUqH0cwl+LfgCUik5laxIp4rdq4="
+  },
   "com/fasterxml/jackson#jackson-base/2.13.5": {
    "pom": "sha256-8uQSGN1QuSzkmDxdLAQgndYc0eAPwSXjYAqp6vRQHeo="
   },
+  "com/fasterxml/jackson#jackson-base/2.14.3": {
+   "pom": "sha256-tCZ3oaaQlNeGgdkBy/vWw7CXIwjA+jxj4aPsWJCh1Wk="
+  },
   "com/fasterxml/jackson#jackson-base/2.15.0": {
    "pom": "sha256-UkKWvt4yGFrBEBLwfZJG44wZJTwrUT8c8oeZEho053A="
   },
+  "com/fasterxml/jackson#jackson-base/2.9.7": {
+   "pom": "sha256-vOsaZMqprWAJUBE/vk53cYzWLpiCp9OIAh7ALrOwmqc="
+  },
   "com/fasterxml/jackson#jackson-bom/2.10.0": {
    "pom": "sha256-LDGTpqe7yfycHmh8jwWtuWM7q8qAd6puqu4ZDYbhTVk="
   },
+  "com/fasterxml/jackson#jackson-bom/2.12.7": {
+   "pom": "sha256-GVVDL22K8ygG2C2CGP7f5L47s+I9WadNgUSf/HS/e9E="
+  },
   "com/fasterxml/jackson#jackson-bom/2.13.5": {
    "pom": "sha256-Cia280q5P5z6gBeYiMa/Ql8cF9zZwR22VhOTkw/bdGo="
   },
   "com/fasterxml/jackson#jackson-bom/2.14.2": {
    "pom": "sha256-mqIJuzI5HL9fG9Pn+hGQFnYWms0ZDZiWtcHod8mZ/rw="
   },
+  "com/fasterxml/jackson#jackson-bom/2.14.3": {
+   "pom": "sha256-6EUGPE0MV7Q64E8+ZA+FvYona7R8QvIDC3gmLWeF8lI="
+  },
   "com/fasterxml/jackson#jackson-bom/2.15.0": {
    "pom": "sha256-4AwuhiKc2Wh5RpGukO7hWwjE1PV0jJs0u0ItcTRG3ZU="
   },
-  "com/fasterxml/jackson#jackson-bom/2.16.0": {
-   "pom": "sha256-Wqooh0QFvwT7qOLFcVkieCRGG6b31VKr246NOgum+L8="
+  "com/fasterxml/jackson#jackson-bom/2.19.1": {
+   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.9.7": {
+   "pom": "sha256-YjWaX7MJwR5HQ9zKHWbXplfizL4xzu5/QI8n4mmW5lA="
   },
   "com/fasterxml/jackson#jackson-parent/2.10": {
    "pom": "sha256-pQ24CCnE+JfG0OfpVHLLtDsOvs4TWmjjnCe4pv4z5IE="
   },
+  "com/fasterxml/jackson#jackson-parent/2.12": {
+   "pom": "sha256-YqocFnmt4J8XPb8bbDLTXFXnWAAjj9XkjxOqQzfAh1s="
+  },
   "com/fasterxml/jackson#jackson-parent/2.13": {
    "pom": "sha256-K7qJl4Fyrx7/y00UPQmSGj8wgspNzxIrHe2Yv1WyrVc="
   },
@@ -208,23 +221,42 @@
   "com/fasterxml/jackson#jackson-parent/2.15": {
    "pom": "sha256-bN+XvGbzifY+NoUNL1UtEhZoj45aWHJ9P2qY7fhnXN4="
   },
-  "com/fasterxml/jackson#jackson-parent/2.16": {
-   "pom": "sha256-i/YUKBIUiiq/aFCycvCvTD2P8RIe1gTEAvPzjJ5lRqs="
+  "com/fasterxml/jackson#jackson-parent/2.19.2": {
+   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.9.0": {
+   "pom": "sha256-AAUIth3RJDh+WBmfueIRPBtdizhsW/eokbLeYEHrHVI="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.9.1.1": {
+   "pom": "sha256-IlykrxyJWrSEXPLSn9WsUOU4s1OAXnW7K3Shs7nYa8U="
   },
   "com/fasterxml/jackson/core#jackson-annotations/2.10.0": {
    "jar": "sha256-d6CEYhl3SoJpvBs4zAApSQjTTnf4qdo02XZzmC91hT0=",
    "pom": "sha256-FLGqxIj74H7Oqug/X8ppId8ETUX8hejG7DsW5zQ42tg="
   },
+  "com/fasterxml/jackson/core#jackson-annotations/2.12.7": {
+   "module": "sha256-udQUijW0OBPvz4AbJj7+jpyvHXWfbT6c/xIXrUs0uRQ=",
+   "pom": "sha256-u7b3aEXxQjrbJwnPw2M4OlKR/Blf407OEoYn/j9Z/dA="
+  },
   "com/fasterxml/jackson/core#jackson-annotations/2.13.5": {
    "jar": "sha256-gK6o7XIy21BAztSz+YLynalbs9gCND2/b9gszZjCHE8=",
    "module": "sha256-V1RHbNv+Hc5wH/QUQ7FHQSL+5TEHgMnRbEoK/vlzvZQ=",
    "pom": "sha256-RtVrd+RUf6R9Iq5EvJXgww76KFW56qsZ9TSfv+TAZMo="
   },
+  "com/fasterxml/jackson/core#jackson-annotations/2.14.3": {
+   "jar": "sha256-6hs6nsYKNT9NfnhVnHFAq7m89xsxRW6dV8gon3zzl/E=",
+   "module": "sha256-VWGuZhdQa5XeeUv0zS4s+iBgYFcoaldsboxnIyZ17EE=",
+   "pom": "sha256-Db1Hu/O/9RjbYLxTM8XQ5EOc9fB9HYpDmuDg3t6OyF0="
+  },
   "com/fasterxml/jackson/core#jackson-annotations/2.15.0": {
    "jar": "sha256-ka3NPc9f2aFkmZNOdTaiPUVmkqAJPj1P1S8TjDk2NIw=",
    "module": "sha256-vxVVouS7PyPbOR/EyN/GFX7GTow3ZYgUSiYPVBst4a4=",
    "pom": "sha256-L4FZtEIZb6qg4TdOLSI0tX/uwysnYX+h1/XZqOC+Nyg="
   },
+  "com/fasterxml/jackson/core#jackson-annotations/2.9.0": {
+   "jar": "sha256-RdMqxh74p0S0ZMVMKzQUvlcQFt1Gv8K+wiZ2HPeuRXo=",
+   "pom": "sha256-7eudm/ynJrRBv64Jtp2UtduZzVqdpfSgYbkOcrZAkFw="
+  },
   "com/fasterxml/jackson/core#jackson-core/2.10.0": {
    "jar": "sha256-aedpWx5Ag0+hJC/DKKQBBgeRHO03Bqt5q8dp1FEZdRM=",
    "pom": "sha256-rZo5sYeQgaVlVuUCd2742RD5BHMfhlXFJoH/882kr54="
@@ -234,11 +266,20 @@
    "module": "sha256-YmbmBIr3l7vrRuWx8bmjgyONWSjUD/ExgZkEUgGsMtk=",
    "pom": "sha256-rZGrYCXrSK4yYigMQu/rtXtw0lwAqwppxaPHyjqAeO4="
   },
+  "com/fasterxml/jackson/core#jackson-core/2.14.3": {
+   "jar": "sha256-fuLeutPAAul7KLhNXxsgRKOOeAq7ZzlII49bxlbi/kQ=",
+   "module": "sha256-8O/LPd9/yU/7srGMxvFovBX/jcxLeXILraWSUctZBOA=",
+   "pom": "sha256-LlZozOnwfK4RZSLpHsoSqHgl8Hp3HEB6oKkV3EqSANA="
+  },
   "com/fasterxml/jackson/core#jackson-core/2.15.0": {
    "jar": "sha256-W0g/aPqd1qo32jfR953VxLlGQjj08GYKJCy2tccklQw=",
    "module": "sha256-7h0Go46NRNgaLmpvVLfYZK5LL/cQ3fWKK9+4kfJxc4E=",
    "pom": "sha256-Cjr13zbx8n4XZEgXpiQJuqJYZKNJOj0ogK1wCbDnA64="
   },
+  "com/fasterxml/jackson/core#jackson-core/2.9.7": {
+   "jar": "sha256-nlvA76vZ8MrFwf3ZrjWxYzLtIqDuGaNW3jcKGKjLbIQ=",
+   "pom": "sha256-R2kVClyM06WzWO5z3+oaWnh1F5ruiM2PuTpmkWK+RLU="
+  },
   "com/fasterxml/jackson/core#jackson-databind/2.10.0": {
    "jar": "sha256-jmxWbGf8YalsXfxKcdQw8lZXZXeOyabvIWxUYKmRG2A=",
    "pom": "sha256-kAdHbEZ6U59DnFEiWw9s1MTiNNZ93pKaICEYZhAmkic="
@@ -248,11 +289,20 @@
    "module": "sha256-HQzgnWo05MaImApbbjp/xKrhFFid9Eqa7Jf2ERrYXfI=",
    "pom": "sha256-rhoE1XeQ6usGKh+iIGOraM7JCgMLc94tiasFIfJGVr4="
   },
+  "com/fasterxml/jackson/core#jackson-databind/2.14.3": {
+   "jar": "sha256-7waUBG3IbopgHmnv7yTNqIqFdzqvAS9bmxFn1vLn3kU=",
+   "module": "sha256-ql3oZ+gaibEXFqeJ9p+B1/lZSdlcuFtNFmnFEGQCrhQ=",
+   "pom": "sha256-Z20374jPm4wBo4MNwRFd5awf7k4CpxXo59Uuo3sS2qE="
+  },
   "com/fasterxml/jackson/core#jackson-databind/2.15.0": {
    "jar": "sha256-AMWl1a5xrI6NW42mBoQeIlHIBjVZOctdUcTNxrZEoNw=",
    "module": "sha256-oahCNG/envxI3bk4tE8e7r1EaGj1zXAxMmZToTLAb4M=",
    "pom": "sha256-jDgNP+PcwpjQKHmKH5Lfwxgk/aBBFEryNi8fzzDueI8="
   },
+  "com/fasterxml/jackson/core#jackson-databind/2.9.7": {
+   "jar": "sha256-Z1N23s/AcLA50r53OpcALx7h4TRtlb2Z/u4NVmg6kr8=",
+   "pom": "sha256-OY2UxkFv68+OL0fCMokLHrIS2pm7+19Me+GxyP+1ww8="
+  },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.13.5": {
    "jar": "sha256-7xXO3d3FjfvWhra3/QhT7TKP8Ixii9SjlXNL7CDKhXs=",
    "module": "sha256-xO6k314TZO0p8BDUoDffcWWydfDAIdkfb1q9isD5IKc=",
@@ -263,16 +313,55 @@
    "module": "sha256-nkeKUELDePkAYsbObhljySaYhK7DhLfz1xbspH1ZIME=",
    "pom": "sha256-sakbDIxFfs4JpHeRkyoKlBxQNz5frahmiIESH4J75jA="
   },
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.14.3": {
+   "jar": "sha256-UkfXsVy9t9EU4m5tcpUIzlwUSlHSyKCu9mEBy6PsHFo=",
+   "module": "sha256-CvJVsLZELg+srhWYRYraW7jDI/zukVW/DrPNwwmDusw=",
+   "pom": "sha256-s88sik6fPRtC610YzezyOQnfyeVF4mDpK1+2pzfr4AM="
+  },
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.12.7": {
+   "module": "sha256-pbmqikqDbXxoHHKVqqrODYVwR2r9IzLyx7xSSXvgCdc=",
+   "pom": "sha256-ylwQREKA7P00tXyizrqjQrE/nPkKqKzUCRlga05zWRw="
+  },
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.14.3": {
+   "jar": "sha256-ZT4RiAkOk/6I7dz8kdV4f1Q4n+KjjTjTjOOybfKGj1Q=",
+   "module": "sha256-Tf4+XQ4sw3UNszqOOMOACtdsOayc6g6Gn9RwqB/fGO8=",
+   "pom": "sha256-9CgAuCjGj2Of/5Fc6slgGoAmv94Xn48aS+HKr9nUFIE="
+  },
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.12.7": {
+   "pom": "sha256-NV+CA5jkX9dgCb7LEAA9k/bRE+op1Skd/EAXCrCp1Eg="
+  },
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.14.3": {
+   "pom": "sha256-RPO48xpuRReeSgMpOrvD+T7rRGmVRWZVYAcYaaQamYo="
+  },
+  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.12.7": {
+   "module": "sha256-wDgW20RCyzvDuEg3XZte4z0cjjmZnT6e/eVHzq8U20A=",
+   "pom": "sha256-9sHbW2XrT34FtcQu6/fXwzBtwn8gRkGreobv9+UCsWs="
+  },
+  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.14.3": {
+   "jar": "sha256-jfXjVC5Xe+Gm5eHwO8G7FbAa7K1NmWq5okH4qIXRO5M=",
+   "module": "sha256-O0e9Ep+XXNYUldqUs6wx+OUWcvJs0CcXzNuAqmNftCM=",
+   "pom": "sha256-s4A/pSVw42WKNqt5TXMwCq0UUqNnTKwAQ/qwmIWKOvU="
+  },
+  "com/fasterxml/jackson/module#jackson-modules-base/2.12.7": {
+   "pom": "sha256-EhnfADQxBTWu+hl6YsSgr7gjqIIu1Ch9F3kDElMmoVw="
+  },
+  "com/fasterxml/jackson/module#jackson-modules-base/2.14.3": {
+   "pom": "sha256-EHSxMgJagoCbD/SMHJXnjqIPoDu4YLKldvMQRNDg3W0="
+  },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.13.5": {
    "pom": "sha256-hg2LWRRPDSDOqtPIBztQbEKkrkjrpPu7El6fc+dj4fs="
   },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.15.0": {
    "pom": "sha256-GMM7hIDiDXY2SpvZyxoV/XUXVJDJ4NyxKitCIymmqCc="
   },
-  "com/fifesoft#rsyntaxtextarea/3.5.0": {
-   "jar": "sha256-pCYtsfsa3RuRLnEg44RFKCbWTrdxQn2Pd0Jqp6ReGoU=",
-   "module": "sha256-GwhM5SvwzNTjv7dCWsD9byRym/DEskhJq44N0tJczFg=",
-   "pom": "sha256-vlhVxdk8V/ViDaP4tljkeaN8kCWasK5t4Wag/6R5tVc="
+  "com/fasterxml/woodstox#woodstox-core/5.4.0": {
+   "jar": "sha256-27lYy4nx1FI4sGHhRiSUlP+If19CtnGjlW6YlW4NXFM=",
+   "pom": "sha256-jHGRPW4cpPSqyWhH0THrwrhbMRZymbliDBzypQS7l4g="
+  },
+  "com/fifesoft#rsyntaxtextarea/3.6.2": {
+   "jar": "sha256-WIgQOsFWExRp4PhnDzb5EX23pKNsk3HsvfBh6SmIYRo=",
+   "module": "sha256-acgg/VsIVq1MOX5jcvkxEQo6ACMwe4adiLWzcXfov80=",
+   "pom": "sha256-00WoQuZId6UgnqAe71GsXWtXaiQ2mO7dpCoHfXuxzhg="
   },
   "com/formdev#flatlaf/1.0": {
    "jar": "sha256-E12NWsOf7CnZs/9SyzBybT+XawaYYVvjJTT9eSTynsc=",
@@ -298,13 +387,17 @@
    "jar": "sha256-cX/gOLA7YG4J5nS60qw6e2qmQTEpHRzBxIn5nBqlY8o=",
    "pom": "sha256-3TLAFA6lM8J5cp34jMLfYQQwLDT0e7M+yrLv0G3hU8E="
   },
-  "com/github/pcorless/icepdf#icepdf-core/7.1.3": {
-   "jar": "sha256-XhWwX2/GNUqHLpXvcU9VbHlZZArXU+thAWwMDpZevEU=",
-   "pom": "sha256-xchpL8QmzK2SxF6xBShAEe/K7VSVtiaSM3x/NN2ov/g="
+  "com/github/pcorless/icepdf#icepdf-core/7.3.1": {
+   "jar": "sha256-BvrngQSjPIi8WiN2TezC+Pr7KbcfHZatw6iX8XHAZUo=",
+   "pom": "sha256-VF/qZiW6xQBm8xrBRXfWYY3/nU18a+0uEWPkHkApF/k="
+  },
+  "com/github/pcorless/icepdf#icepdf-viewer/7.3.1": {
+   "jar": "sha256-sgAAg3q2R4EGthURB+CAT366f3vn9CZosLjSAXU4bLQ=",
+   "pom": "sha256-2AVKbe9RZJRRWtL+BhvnxukSitT85s57a2iWCFvKLvY="
   },
-  "com/github/pcorless/icepdf#icepdf-viewer/7.1.3": {
-   "jar": "sha256-6kQABjXgnLQouNwIe2hWWgHA1nFxDajcdWcT5Kbtbrs=",
-   "pom": "sha256-G4hXWQ5g8pl8qQfPIXA9RYi1jZYUzJEfcBDd9cl60aY="
+  "com/github/pjfanning#jersey-json/1.22.0": {
+   "jar": "sha256-KnFhVQtWMrXI+GuxOxWgOuB/8nyS2dCJ2b8mQXNwZwI=",
+   "pom": "sha256-1xoIALgPOGHd9YOLoCziZtJMFld2UyFLtY/VT2qOB2w="
   },
   "com/github/spotbugs#spotbugs-annotations/4.7.3": {
    "jar": "sha256-wP0awuIqzdRpE6L/dFUbcfEkRXGZaIaYIEr0vz1DFl0=",
@@ -315,6 +408,9 @@
    "jar": "sha256-T8z/g4Kq/FiZYsTtsmL2qlleNPHhHmEFfRxqluj8cyM=",
    "pom": "sha256-aMKlqm6PNFdDCT5StbngGQuk1aUhXApZtNfTNkcgjLs="
   },
+  "com/google#google/5": {
+   "pom": "sha256-4J00XnPKP7yn8+BfMN63Tp053Wt5qT/ujFEfI0F7aCg="
+  },
   "com/google/android#annotations/4.1.1.4": {
    "jar": "sha256-unNOHoTAnWFa9qCdMwNLTwRC+Hct7BIO+zdthqVlrhU=",
    "pom": "sha256-5LtUdTw2onoOXXAVSlA0/t2P6sQoIpUDS/1IPWx6rng="
@@ -461,15 +557,15 @@
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.10.1": {
-   "pom": "sha256-QkjgiCQmxhUYI4XWCGw+8yYudplXGJ4pMGKAuFSCuDM="
+  "com/google/code/gson#gson-parent/2.11.0": {
+   "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
   },
   "com/google/code/gson#gson-parent/2.9.0": {
    "pom": "sha256-r3gcmldm/+oxGg3wU2V2pk3sxmGqEQxN5cc6yL9DRCQ="
   },
-  "com/google/code/gson#gson/2.10.1": {
-   "jar": "sha256-QkHBSncnw0/uplB+yAExij1KkPBw5FJWgQefuU7kxZM=",
-   "pom": "sha256-0rEVY09cCF20ucn/wmWOieIx/b++IkISGhzZXU2Ujdc="
+  "com/google/code/gson#gson/2.11.0": {
+   "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
+   "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
   },
   "com/google/code/gson#gson/2.9.0": {
    "jar": "sha256-yW1gVRMxoZbaxUt0WqZCzQeO+JtvJnFGtwXywsvvBS0=",
@@ -483,12 +579,36 @@
    "jar": "sha256-nmgUy3GBaYik/RsHqZOo8hu3BY1SLBYrHehJ4ZvqVK4=",
    "pom": "sha256-kgE1eX3MpZF7WlwBdkKljTQKTNG80S9W+JKlZjvXvdw="
   },
+  "com/google/errorprone#error_prone_annotations/2.2.0": {
+   "jar": "sha256-br0iyhudjsBtQd6NZOBZaYHZYHtCA1+e03T53icaSBo=",
+   "pom": "sha256-XgJY6huk5RoTN0JoC8IkSPerIUvkBz6GGfZF7xvkLdU="
+  },
+  "com/google/errorprone#error_prone_annotations/2.27.0": {
+   "jar": "sha256-JMkjNyxY410LnxagKJKbua7cd1IYZ8J08r0HNd9bofU=",
+   "pom": "sha256-TKWjXWEjXhZUmsNG0eNFUc3w/ifoSqV+A8vrJV6k5do="
+  },
+  "com/google/errorprone#error_prone_annotations/2.38.0": {
+   "jar": "sha256-ZmHVM1CQpfxh3YadIJW8bB4hVuOqR6bkq6vfZMmaeIk=",
+   "pom": "sha256-MAe++K/zro6hLYHD/qy08Vl5ss9cPjj8kYmpjeoUEWc="
+  },
   "com/google/errorprone#error_prone_parent/2.11.0": {
    "pom": "sha256-goPwy0TGJKedMwtv2AuLinFaaLNoXJqVHD3oN9RUBVE="
   },
   "com/google/errorprone#error_prone_parent/2.18.0": {
    "pom": "sha256-R/Iumce/RmOR3vFvg3eYXl07pvW7z2WFNkSAVRPhX60="
   },
+  "com/google/errorprone#error_prone_parent/2.2.0": {
+   "pom": "sha256-xGCQLd9ezmiDLGsnHOUqCSiwXPOmrIGo9UjHPL1UETg="
+  },
+  "com/google/errorprone#error_prone_parent/2.27.0": {
+   "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
+  },
+  "com/google/errorprone#error_prone_parent/2.38.0": {
+   "pom": "sha256-5iRYpqPmMIG8fFezwPrJ8E92zjL2BlMttp/is9R7k0w="
+  },
+  "com/google/guava#failureaccess/1.0": {
+   "pom": "sha256-zRZ5rfxetWp9ylft+oZJmHUwDnY7oi3J/0g/xcw8mpo="
+  },
   "com/google/guava#failureaccess/1.0.1": {
    "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
    "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
@@ -499,12 +619,25 @@
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
   },
+  "com/google/guava#guava-parent/27.0-jre": {
+   "pom": "sha256-3qbY6/nvTrp5y9KrpxhSVN5cP2Vumt9Lvu8lR1qtdQ4="
+  },
+  "com/google/guava#guava-parent/27.1-jre": {
+   "pom": "sha256-02EBZcbeK02NZBhIdxe2PFK1o5xeNaVT4khz7LYOBig="
+  },
   "com/google/guava#guava-parent/31.1-jre": {
    "pom": "sha256-RDliZ4O0StJe8F/wdiHdS7eWzE608pZqSkYf6kEw4Pw="
   },
   "com/google/guava#guava-parent/32.1.2-jre": {
    "pom": "sha256-iOnLAHM1q1/bMUpuPJh3NOwjCMmgY/90fHRpGJ0Kkr8="
   },
+  "com/google/guava#guava/27.0-jre": {
+   "pom": "sha256-h6fK4mWnYqmBl5RgHpNScC88Ma+rLuuHuS01kHeOYGU="
+  },
+  "com/google/guava#guava/27.1-jre": {
+   "jar": "sha256-SlqnDMlopNE35ZmtN1U+XP7tImXowZNHbXEZA2xTb+c=",
+   "pom": "sha256-vZnXUAYTGuJcmGCh1j6E42Nx8RL9sML+PV1qs46esnE="
+  },
   "com/google/guava#guava/31.1-jre": {
    "jar": "sha256-pC7cnKt5Ljn+ObuU8/ymVe0Vf/h6iveOHWulsHxKAKs=",
    "pom": "sha256-kZPQe/T2YBCNc1jliyfSG0TjToDWc06Y4hkWN28nDeI="
@@ -568,6 +701,23 @@
    "jar": "sha256-g043sK8s/oCyl75NalyP0MyrHQsT6bjXrJIejdLyUew=",
    "pom": "sha256-21zBH3o7xj6nYyIPc6n1GO173MhAZ2Mt5VXeWQPtmPI="
   },
+  "com/google/inject#guice-parent/3.0": {
+   "pom": "sha256-XG44w1mE5VAzSY/CLRUZslAcNqvwif1EUIFJH2/M6Ro="
+  },
+  "com/google/inject#guice-parent/4.2.3": {
+   "pom": "sha256-JHOhyZa8AFE4J5tiQEXAub3V4E5CnFC0u3nEq+bDIRg="
+  },
+  "com/google/inject#guice/3.0": {
+   "pom": "sha256-IogoDGRaFuamSRGbP0PrysKmmCFrgFssbw7uo5GR7cA="
+  },
+  "com/google/inject#guice/4.2.3": {
+   "jar": "sha256-oh5Q/7tn563FtGz3ueGkgPHg8E/UIB3bHGXakSkGAa8=",
+   "pom": "sha256-p3bQO20monbs8huLYmz3wl6lpuqWakwlUNbof6pl/mo="
+  },
+  "com/google/j2objc#j2objc-annotations/1.1": {
+   "jar": "sha256-KZSn63jycQvT07+2ObLJTiGc7awNTQhNUW54wW3d7PY=",
+   "pom": "sha256-8MmMVx6Tp8tN0Y3w+jCPCWPnoGIKwtQkTmHnCdA61r4="
+  },
   "com/google/j2objc#j2objc-annotations/1.3": {
    "jar": "sha256-Ia8wySJnvWEiwOC00gzMtmQaN+r5VsZUDsRx1YTmSns=",
    "pom": "sha256-X6yoJLoRW+5FhzAzff2y/OpGui/XdNQwTtvzD6aj8FU="
@@ -604,6 +754,10 @@
   "com/google/protobuf#protobuf-parent/3.23.2": {
    "pom": "sha256-kjOkIPNJLyzaTArVYRiN6VxSTs5pKSK1T+xQZ1JLbn4="
   },
+  "com/google/re2j#re2j/1.1": {
+   "jar": "sha256-JK2oTRtd5YTj6EsG8MfdVizubq/o3qgIO9jrEjgju+c=",
+   "pom": "sha256-vCMhS2Pv/U/xm0q6s3hEMwauR1NWesvqG/hFvcNbc38="
+  },
   "com/google/re2j#re2j/1.7": {
    "jar": "sha256-T2V69Rq4uwkJvMPrQIYtJhJa+MvPkqqrpZX+13+Ue8A=",
    "pom": "sha256-i7C3rpQfVyzEnH0DFdpHf89wHFkZPJalqP4tWcCVepo="
@@ -620,9 +774,19 @@
    "jar": "sha256-PXlPKAjQ6Qx+yIlljoQ/kqJEFL1N8Y7PnxR4cmrxI4w=",
    "pom": "sha256-irwhpc7IBIMPGpXg6ePumjP+vuugYUoKC39r1Q2sNoM="
   },
-  "com/ibm/icu#icu4j/59.2": {
-   "jar": "sha256-S+43qfIsCzNv6Km/6Lp+8XL6FBO+1Nfyb9Q1EQzIl5s=",
-   "pom": "sha256-rULdMCtmkeYiiWFf01Xd8XDArSvqYRG55SF1swkKmS0="
+  "com/hierynomus#asn-one/0.6.0": {
+   "jar": "sha256-5PcP2ShJtSJABIuOus4MmhfTu3uciCs8d3jOw0WElfU=",
+   "module": "sha256-kTF65Trklkji5iC7kCU8wz8Y+aKpbzxUHmY8XyIYDC4=",
+   "pom": "sha256-wuf3bSKfKjXjkpIqI6U6DjEQ6emHfafnFWbTuqM9B9I="
+  },
+  "com/hierynomus#smbj/0.13.0": {
+   "jar": "sha256-2aL7JYXsL2LSaJuJTguY8wrGlNPaGFCdvZntYJWasJM=",
+   "module": "sha256-0jZteodzmpkjvaqz9KODr/x/Afz8bgEJkmec84zxPmo=",
+   "pom": "sha256-Z9dks+NvrHGuFvPYKKOMMiamY5obdIeN773v8geG9os="
+  },
+  "com/ibm/icu#icu4j/78.3": {
+   "jar": "sha256-6WLBdY2WWeoeH7q5nFhoP2VNME4RJqzhmqq/454O2yU=",
+   "pom": "sha256-O1lA3xM8NasdURpLNOJx0VLhpRYJvFytLuIoKfrmrco="
   },
   "com/jamesmurty/utils#java-xmlbuilder/1.1": {
    "jar": "sha256-Ulf963GblQOfxs81ASUnk5hWsvLJ12PVk8wMtk6IqyQ=",
@@ -658,6 +822,10 @@
    "jar": "sha256-HF89lM09d9YXb4VPHHjrZYz7g++APw2lT7R59WFJce8=",
    "pom": "sha256-wI/3srHtdUZS3KQqwWyaPGqG8bj2gKY92nDx636/2fQ="
   },
+  "com/nimbusds#nimbus-jose-jwt/9.37.2": {
+   "jar": "sha256-c7ylKDP3rZVx+cBUlkAH5U8KvMYOBwOgA9HPoggDNrs=",
+   "pom": "sha256-xYGIHUcAtELtNoi7MgCFMX42cGZESdMfC86TF0VWhS4="
+  },
   "com/nimbusds#oauth2-oidc-sdk/10.7.1": {
    "jar": "sha256-8DsrqKUBzIfhuQcQbbsuU7wrfP+DUtC6gmi2NvhVXdo=",
    "pom": "sha256-uUig3Af6U7rd3OrxtihjiWzIpihNLBAh/AJ8/3mmMI8="
@@ -667,10 +835,10 @@
    "module": "sha256-VnwltR13eWF0Q5GE11JBK6l+2f22X8cYQNvFVjvrj6g=",
    "pom": "sha256-ei1Cezixfgdtpk7o0hAuZIiNyyOK7l4tukp3UslKP94="
   },
-  "com/squareup/okio#okio-jvm/3.5.0": {
-   "jar": "sha256-qheG6VYytxb1qFokMm3NUWwkqSlIkwjRTZIvGP44TTg=",
-   "module": "sha256-pz6DPrY/7Q4Y8j+WtjQdsyiaMY/eznVjsGeBVigOE5I=",
-   "pom": "sha256-BxH2z8tQUo9Jmf1NlzVFiAwSq5kMzprY3mSZmCmtRss="
+  "com/squareup/okio#okio-jvm/3.11.0": {
+   "jar": "sha256-LSJUGhkvkBpFyVJ0Vn1pV6we1hPUnkHbTl5dhhOc8CI=",
+   "module": "sha256-AOYfaQETdeeCYvf1PnoKcfjro+ScCUHVI9tQfumvdQY=",
+   "pom": "sha256-GnMR4mRILliufUvE1wgIfIhIz+RGC3Zyv19Qs09RS6k="
   },
   "com/squareup/okio#okio/3.2.0": {
    "module": "sha256-aB9c7BcN5FuVST6e5wWGjrNa34mO4G+W4i0ZclDBsQQ=",
@@ -679,10 +847,46 @@
   "com/sun/activation#all/1.2.0": {
    "pom": "sha256-HYUY46x1MqEE5Pe+d97zfJguUwcjxr2z1ncIzOKwwsQ="
   },
+  "com/sun/activation#all/1.2.1": {
+   "pom": "sha256-NgiDv2RIbs7xYbjygvZQNTbdGmcNU6Coccj7IBcOZ5U="
+  },
+  "com/sun/activation#all/1.2.2": {
+   "pom": "sha256-GXPUmcwsEmSv8tbQUqHHFq5hPQGK4cL2EN1qTRwkV44="
+  },
   "com/sun/activation#javax.activation/1.2.0": {
    "jar": "sha256-mTMCsWzXBW8h53nMV30XWoELtJAO9zzY+/K1D5KLqc4=",
    "pom": "sha256-+Hm26UWFTGkAsNvuHIOE16s95+FX/XrISTdAXEFtKl4="
   },
+  "com/sun/jersey#jersey-client/1.19.4": {
+   "jar": "sha256-Y5yCXF21gPgRW/Sf/Ikwk1JtLtEHn7ySm2pfvQsu2kA=",
+   "pom": "sha256-7mlR8qmX3ihlKT7/+GPSVo0l7a+5yxRLp1tD6bTW4dU="
+  },
+  "com/sun/jersey#jersey-core/1.19.4": {
+   "jar": "sha256-ZLAxmOAmSEnQ/DQYV+vMnIgrGQmi3DWgly/n2QG4JuU=",
+   "pom": "sha256-QK/tU2IQPB5j+E/AuJCfGazl/GwokjX81jhqTRT47+Y="
+  },
+  "com/sun/jersey#jersey-project/1.19.4": {
+   "pom": "sha256-RIFqqkqoyCfCKy1vyzhSJcId/03JeqZ6l3VlkGxX9j0="
+  },
+  "com/sun/jersey#jersey-server/1.19.4": {
+   "jar": "sha256-r8D2zSHUdC0xLLURqPoqJTITKF9UJd2gBXCP1ZKFBOY=",
+   "pom": "sha256-ALHWJKZdgbkiIsXH4nlZs1GebF8vZCvmN7m/f8Bowh8="
+  },
+  "com/sun/jersey#jersey-servlet/1.19.4": {
+   "jar": "sha256-CMgNToOtjSDc+8YzI1v6aPhRnO3bitLW0RLpX0MojpA=",
+   "pom": "sha256-BNjjTYceDqLYuFAEuN3uYLqsBWlq2WEKMg5dQtQGHxQ="
+  },
+  "com/sun/jersey/contribs#jersey-contribs/1.19.4": {
+   "pom": "sha256-FGPNsovwf4SxCDttDv4toAyLMnlrwpDulrs/4ftb130="
+  },
+  "com/sun/jersey/contribs#jersey-guice/1.19.4": {
+   "jar": "sha256-hlMyD3nyCjab+55v+EvpMVhDvEoEizfh3xPHd8fPyzM=",
+   "pom": "sha256-XK3IVyTaa52Biuv1oZROzYNFy2frXwa5QbRDVgbNgDE="
+  },
+  "com/sun/xml/bind#jaxb-impl/2.2.3-1": {
+   "jar": "sha256-+j4UmbGSwxAxK/AogSdLaDlKrqTJVj5sVUzEBq5kT/g=",
+   "pom": "sha256-UWWcwwIOwn3uvjlqp34WIP4gaTo4opedLNAzaReFc6Y="
+  },
   "com/thoughtworks/xstream#xstream-parent/1.4.19": {
    "pom": "sha256-DUgSxOMREJtuOk5gZvgh10kZgTl25P6p5CfPNi8vBYM="
   },
@@ -690,68 +894,58 @@
    "jar": "sha256-yayTUnlCGJron8kSBnY1jxHqj3E8Y1qfLHAGP+ZxZjQ=",
    "pom": "sha256-7odNIUDKTox3TojfZW7svJZT9bjLmAapq4UFwmm3s34="
   },
-  "com/twelvemonkeys#twelvemonkeys/3.11.0": {
-   "pom": "sha256-ELLAgOMiZw7tfeBiRNhMx8WVOSfuWvPdjESGVaOAW78="
-  },
-  "com/twelvemonkeys#twelvemonkeys/3.9.4": {
-   "pom": "sha256-gOzTBd8tVuolgm89azuQc6gopH6WUu8FZKOPHzt3VSc="
-  },
-  "com/twelvemonkeys/common#common-image/3.11.0": {
-   "jar": "sha256-Eh98YraQ0tUk6rzx8xrExnfBSPbDLXQpzMA6ZFFqr5M=",
-   "pom": "sha256-hY/Ng2sxCdCvls0v0+kjnlqrTneeS/o7VPgORp8q89U="
-  },
-  "com/twelvemonkeys/common#common-io/3.11.0": {
-   "jar": "sha256-mdLCffXUw84CSaPaoq1Jw5ZDo99lPAfL4igpiIklWMo=",
-   "pom": "sha256-5AuxgXc7Nc23kjFV8TbM2yg9+HZdRH+TQlFbNwlGfHE="
+  "com/twelvemonkeys#twelvemonkeys/3.12.0": {
+   "pom": "sha256-ttCYdPvd2bslDReBepMe+OCTvBjnQob/BrBAVBmAxzA="
   },
-  "com/twelvemonkeys/common#common-lang/3.11.0": {
-   "jar": "sha256-F7hKpUp7POYjD2FWfua6OTLL49AWRbBTh+0wcV07evo=",
-   "pom": "sha256-gkGjHq7rObaHS0h2amKKDOwrfzY8DvbCH7afao4JTvw="
+  "com/twelvemonkeys/common#common-image/3.12.0": {
+   "jar": "sha256-YqOCHHJPrf2jRsHi2DsMUGoMQHS+JppSv04xksfdkrw=",
+   "pom": "sha256-Mvxj0YSlsUAz7Z6uKPTH91cL6IUMZ+80q1DIpb3qlX8="
   },
-  "com/twelvemonkeys/common#common/3.11.0": {
-   "pom": "sha256-HjI1GeG/W9NRqeBIInSmPZ+SqtTGT8mRhl+3GGedUBQ="
+  "com/twelvemonkeys/common#common-io/3.12.0": {
+   "jar": "sha256-v6z+sCrKxH2/0fqwAC6uymVUfQQklJi2VDIMng/fZkc=",
+   "pom": "sha256-X7G3pgrtAmv+FsK7u0MDlUfe3Q1OYT6AEnuTtKLFY1k="
   },
-  "com/twelvemonkeys/imageio#imageio-core/3.11.0": {
-   "jar": "sha256-qlGUZvr/VPXhKXNxhWerSrPD0UxcW+1/wO7tQjmkjrk=",
-   "pom": "sha256-d8uK45DuE/xJIu4NYsJiZHaHQteb9ecMqA64gWAhNyM="
+  "com/twelvemonkeys/common#common-lang/3.12.0": {
+   "jar": "sha256-XGXlBLW2TYBoPg+nCh3RVN2D1N59o38h6VD1qcA7xm0=",
+   "pom": "sha256-nFFSKc9KTl73IdpjR/+hm5wCetXeEHmQWUBdf6MtjVI="
   },
-  "com/twelvemonkeys/imageio#imageio-jpeg/3.11.0": {
-   "jar": "sha256-QpHkgCWdoU8AUTiSgRL2s1rO/HKpVF6pjZl+hDxV2z4=",
-   "pom": "sha256-1zL4MhQY/ADaI1fEDNXlIL3evP+UAdd8+I+Bp2xjxhQ="
+  "com/twelvemonkeys/common#common/3.12.0": {
+   "pom": "sha256-2prJlYu3TvpH0EAuhjHAw4djh0qVMDcP9X8HMTLJVv8="
   },
-  "com/twelvemonkeys/imageio#imageio-metadata/3.11.0": {
-   "jar": "sha256-3j07qmCDbvYGmKf5vP2z4YAugUCh1TQtZmFS5qmR5ZY=",
-   "pom": "sha256-5FipFdep0DcdTYgyq90rP8Q2GKWj9/BFcRrL0FKMBK8="
+  "com/twelvemonkeys/imageio#imageio-core/3.12.0": {
+   "jar": "sha256-NMb5G/OyF+0BFbzoKDI4+9AmRWKqaCtCJqOWDQ7emBU=",
+   "pom": "sha256-N9att80pHm9n9inza8bpGiV6VFjj7lgf7BJ/aZIYG3g="
   },
-  "com/twelvemonkeys/imageio#imageio-psd/3.11.0": {
-   "jar": "sha256-akCfOParHTd/fFcU+OvAN+CVex8IjZwb1j7lPQWjoVo=",
-   "pom": "sha256-FQzNSOegAc61jrZg3FqGszM3dA+NhKa57QJaSoQxaaE="
+  "com/twelvemonkeys/imageio#imageio-jpeg/3.12.0": {
+   "jar": "sha256-/GL1198E0a8n3H5bdOpfk8I7EBMGTd1OdIedcJqdhZ4=",
+   "pom": "sha256-wvUpr7RBT5ksNy7InUwRucYqluw6jegRgFos1y1kP/4="
   },
-  "com/twelvemonkeys/imageio#imageio-tiff/3.11.0": {
-   "jar": "sha256-xEq8bYNS4rdXfquWKpS/CT+rftg3G9/dnJVd4y7NpRU=",
-   "pom": "sha256-/qrWPU1vaHuXMsWyRZ26lFtRnzSEloZypigWNX7ASW8="
+  "com/twelvemonkeys/imageio#imageio-metadata/3.12.0": {
+   "jar": "sha256-eX0Ca2fQfm1esAoatTpVrKq2+Apxxe4yVXIJPrkMDKo=",
+   "pom": "sha256-kIUqjzz4kZBqjShwC8/EQ/EZd1iEbm7lZR1pHBNCrpw="
   },
-  "com/twelvemonkeys/imageio#imageio-tiff/3.9.4": {
-   "jar": "sha256-RfOfSeOnDS2yzlSTtpp4nYACwSKqTk5gTZv6LfQmyDw=",
-   "pom": "sha256-yS09aeR3Rl6A44DDllbGypQmFyD3Xdxd/HYl9KVaGFo="
+  "com/twelvemonkeys/imageio#imageio-psd/3.12.0": {
+   "jar": "sha256-5JHRV29RfoJ7QF6kDixPCtgN3Z8Z8N1Ths7ujU44BrA=",
+   "pom": "sha256-qkA91Ia3q5x8CaQ4Ft3kRP/A2xjb10GqaxxtPkbFBuU="
   },
-  "com/twelvemonkeys/imageio#imageio-webp/3.11.0": {
-   "jar": "sha256-dgoMoYgzlI/TCvs0UlxW9b/xk+d4PUhSILaODVQ8QUA=",
-   "pom": "sha256-E/tHQxNVJpNOwb3iLbn6kqQtxOWBX/SCEZs5knu3STU="
+  "com/twelvemonkeys/imageio#imageio-tiff/3.12.0": {
+   "jar": "sha256-Aaxjgd4slWA8s8FcOxOW4o98PfEKn/VbAXw2ZjqdtFU=",
+   "pom": "sha256-avhVDUjIV5T6hW0LxeFbLpB8l6h0YV+t8qIQ/yRFHeQ="
   },
-  "com/twelvemonkeys/imageio#imageio/3.11.0": {
-   "pom": "sha256-VyQzrPzkVWEQr8x2N5AOyamDYJTMjtobIMDDuR/x24Q="
+  "com/twelvemonkeys/imageio#imageio-webp/3.12.0": {
+   "jar": "sha256-Q9xEfM/jTFxcb10xGQJw4fm/ZfYDddaXriqP9DNGhSY=",
+   "pom": "sha256-YciGwb7ZmY5w46JD9w11sWV7CIAgf+FdOgbEh7LhQfg="
   },
-  "com/twelvemonkeys/imageio#imageio/3.9.4": {
-   "pom": "sha256-q24dY2m5UtPiKwv8mmZYbKRhYX3oMEjDVQBp398INyo="
+  "com/twelvemonkeys/imageio#imageio/3.12.0": {
+   "pom": "sha256-ZI62q9rpluXh0kjqy1Gk3LYD4uwnHK6Mjh8PnLpK+Pk="
   },
   "commons-beanutils#commons-beanutils/1.9.4": {
    "jar": "sha256-fZOMgXiQKARcCMBl6UvnX8KAUnYg1b1itRnVg4UyNoo=",
    "pom": "sha256-w1zKe2HUZ42VeMvAuQG4cXtTmr+SVEQdp4uP5g3gZNA="
   },
-  "commons-cli#commons-cli/1.2": {
-   "jar": "sha256-582JUZVtNJtWi3zP1PWyUpqMET5nwysCj1L/2jcSWdk=",
-   "pom": "sha256-GPPpIHbgjC/eSDFwJQmOn2uqqF9pEutD8tfmjVcORWE="
+  "commons-cli#commons-cli/1.5.0": {
+   "jar": "sha256-vIuwH8D60lA4VwbiD5J93P9hc/Yzmzh9yHkjd1JWesY=",
+   "pom": "sha256-TuxDxPwoBMvrQ2mcq/qC+gYocfzB3P0QkCpdglIGdMA="
   },
   "commons-codec#commons-codec/1.11": {
    "jar": "sha256-5ZnVMY6Xqkj0ITaikn5t+k6Igd/w5sjjEJ3bv/Ude30=",
@@ -761,34 +955,29 @@
    "jar": "sha256-s+n21jp5AQm/DQVmEfvtHPaQVYJt7+uYlKcTadJG7WM=",
    "pom": "sha256-yG7hmKNaNxVIeGD0Gcv2Qufk2ehxR3eUfb5qTjogq1g="
   },
-  "commons-codec#commons-codec/1.17.1": {
-   "pom": "sha256-f6DbTYFQ2vkylYuK6onuJKu00Y4jFqXeU1J4/BMVEqA="
+  "commons-codec#commons-codec/1.17.0": {
+   "jar": "sha256-9wDegKwnDQNE/ep0aCAdi5yAXlxkgzHDYZ8u4GfM/Fk=",
+   "pom": "sha256-wBxM2l5Aj0HtHYPkoKFwz1OAG2M4q6SfD5BHhrwSFPw="
   },
-  "commons-codec#commons-codec/1.3": {
-   "jar": "sha256-G6/S7OLojbTN+DWn+PDeZfq1sRR5d6XcxZt8G4xvUIA=",
-   "pom": "sha256-0VfjQkTohN2R+gGSHKhDcuEfe7CP7bXUVsBnDCgFRjY="
+  "commons-codec#commons-codec/1.19.0": {
+   "jar": "sha256-XDiB5PVWhV6cUykn7gyd/elMxmdg1YBcAxpZiHBwr18=",
+   "pom": "sha256-4PMmn6I94MgxMMVln1+VFMxUIsC830Xy6uAEp4ufyjQ="
   },
   "commons-codec#commons-codec/1.9": {
    "jar": "sha256-rRnSYBw6vwuUa1w6QRPiJqjB4zBeOVuQATt43ZSnI84=",
    "pom": "sha256-5e/PA5zZCWiMIB3FR5sUT9bwHw5AJSt/xefS4bXAeZA="
   },
-  "commons-codec/commons-codec/maven-metadata": {
-   "xml": {
-    "groupId": "commons-codec",
-    "lastUpdated": "20240715222428",
-    "release": "1.17.1"
-   }
+  "commons-collections#commons-collections/3.2.2": {
+   "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
+   "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
   },
-  "commons-el#commons-el/1.0": {
-   "jar": "sha256-DWdVDsACK2U0U8dZ8GOmQ8L+ZLxI+qiyX5WiIOKiguI=",
-   "pom": "sha256-CvMQHgSH7l4LJ/6GusL2gvoSo6KSuzvRm58n1e2ArsQ="
+  "commons-io#commons-io/2.16.1": {
+   "jar": "sha256-9B97qs1xaJZEes6XWGIfYsHGsKkdiazuSI2ib8R3yE8=",
+   "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
   },
-  "commons-httpclient#commons-httpclient/3.0.1": {
-   "pom": "sha256-prCLPpblcaY7vWHEYzsfRrA4Y1JQ1uYn3TSkSjYetB4="
-  },
-  "commons-httpclient#commons-httpclient/3.1": {
-   "jar": "sha256-29SVPQE+EOfBzDcBo+bM2MlQyJLwjYBPq/rCFwWTBEM=",
-   "pom": "sha256-ipsH1FjT5zAiHb7N+vpzU+wbq9O5TIQyJ8RxBKkMbWw="
+  "commons-io#commons-io/2.20.0": {
+   "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
+   "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
   },
   "commons-logging#commons-logging/1.2": {
    "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
@@ -798,32 +987,32 @@
    "jar": "sha256-a4WEJPUYAV8yv80Rg6Nz9Kgn1y0Ca2Ax2gyRzw6PNIk=",
    "pom": "sha256-ZMFGqsSRjMPiHhMij1/kF4VZM7GBN0zML4me8eFWsm0="
   },
-  "commons-net#commons-net/1.4.1": {
-   "jar": "sha256-BaNhHe35DQqz6O2D3sTuSSABSMCUJUN+uTSFYv3n2Dw=",
-   "pom": "sha256-1REvVdum8eRbaz00zlvhox9BBFkwbbksME/spDBP7Ko="
+  "commons-logging#commons-logging/1.3.5": {
+   "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
+   "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
   },
   "commons-net#commons-net/3.8.0": {
    "jar": "sha256-NSsLocZX2JMAY6m4OHj7cX3u8tKe4l0TlDvpvszGTUk=",
    "pom": "sha256-WKIkqJs9YGMxCzm5riRAluoyPCMTH58YShS6d6CZ08k="
   },
-  "eu/agno3/jcifs#jcifs-ng/2.1.7": {
-   "jar": "sha256-6mlza+XKjx9l8dputipQaz/iX/SY/0uO2eWdpFBGqRU=",
-   "pom": "sha256-QWCb9JaBLTeupRJrjd65GD0tRWCMZr6h0FvIDLpe7ZI="
+  "commons-net#commons-net/3.9.0": {
+   "jar": "sha256-48FWb4IbhEiTCM2TP1fowA3YcU3Ja4mL74RDhlENNGE=",
+   "pom": "sha256-kxtVzJY4FiDqTKGeVjOQsErOQqLbV3o/yqtcEDZOYVw="
   },
-  "geronimo-spec#geronimo-spec-javamail/1.3.1-rc3": {
-   "jar": "sha256-2csVzW2TcROVzGxA9I3/XLhVvH93PC4LMLDg/U41zZE=",
-   "pom": "sha256-Dh0EUnPLYh/wfMrN03zjHThvUpKD+9rQQqzbKvH78X4="
+  "dnsjava#dnsjava/3.6.1": {
+   "jar": "sha256-+d7yIu9cBAYhZmPKRcoJUHgVQeIlWLIXqnefNvvSSrU=",
+   "pom": "sha256-pt46YjvXCzEvePbADM7Yl2ml7S+MIHIFPvoOh+28WQU="
   },
-  "geronimo-spec#geronimo-spec-jms/1.1-rc4": {
-   "jar": "sha256-g66m8pdo+3frakJkwH/onqxYZfIC34jsvJQGl5AfGP8=",
-   "pom": "sha256-D00st0zeuSzp+/tOaC1AP6Uq0D7d/b9FTLdmyAN8Bl8="
+  "eu/agno3/jcifs#jcifs-ng/2.1.10": {
+   "jar": "sha256-GUAzKkFmRLO0ZDNdDg+xJTD7LB5M+1fn0zObRrLwr0g=",
+   "pom": "sha256-UWMKFnkIGhCXg5/ibq/uGbMFRUUM79pl3s7aZLhPeZo="
   },
-  "hsqldb#hsqldb/1.8.0.10": {
-   "jar": "sha256-sEs7OsKV1JfIcjDutPiIMnpaFbnDwVZ9sgKlHYOsnkE=",
-   "pom": "sha256-2QDYa4u/4/bugeqfIgbwd5Myu8pYjmo1/Rh4agoRkzE="
+  "io/dropwizard/metrics#metrics-core/3.2.4": {
+   "jar": "sha256-oIPj8730Fz1wZc3UUhlkOUqEDVhr+GU2diA9GDVKbSw=",
+   "pom": "sha256-b9SMLPJD0KzC84dJv2QpNnU8gS8sPGWMfmpWVsbq/sY="
   },
-  "io/fabric8#kubernetes-client-bom/5.12.4": {
-   "pom": "sha256-0jI5KonD79yFqymcWpToud01vALzQM6ERv9lmqFZE6A="
+  "io/dropwizard/metrics#metrics-parent/3.2.4": {
+   "pom": "sha256-Gba2jKLORvwtzMlGAEz/V7RaWHZi95Zs1rlrC9eXJ40="
   },
   "io/github/x-stream#mxparser/1.2.2": {
    "jar": "sha256-ru7iOjMD2BG8qHkOp/JbU0MUhhwDz/Ntr9zCGAlp65c=",
@@ -895,65 +1084,158 @@
    "jar": "sha256-SZIL81LNp5o+9n9i/lJmV1IwkZtMRjZuvypJG6hernE=",
    "pom": "sha256-MzyGTZ2587ZofESBFEKfl0vDXYRP4N1KMQx3y2FPecM="
   },
-  "io/netty#netty-bom/4.1.104.Final": {
-   "pom": "sha256-WmXgahWdINO0gAYkpXDGRtvucQsrU5s0SaJoVYwonpw="
+  "io/netty#netty-all/4.1.100.Final": {
+   "jar": "sha256-j3e/HZyWJSbKrRijri7GTm1VPHWMNfxVGQF6VH9GX14=",
+   "pom": "sha256-NYizYg/pMwCYNyuEFBhtheFEFWrlYbVCtd2FGk2ojbo="
+  },
+  "io/netty#netty-buffer/4.1.100.Final": {
+   "jar": "sha256-Rih0tE7ngvvv7GQHjNpuuOe/nw4K9xqSjvTB8tVk9+4=",
+   "pom": "sha256-pKlxXeZ2+R2PiLQOt4c6DWN2mQIIZ5jTqJjKkwMlvTQ="
   },
   "io/netty#netty-buffer/4.1.94.Final": {
    "jar": "sha256-gGbufEn58p2pbuYvfLE77gIstLaOUUN7M9o7bQE5jxM=",
    "pom": "sha256-wEfWyvzJXBniBS2nvifsWk9xsgKqQE3whQGTrZjw9Nw="
   },
+  "io/netty#netty-codec-dns/4.1.100.Final": {
+   "jar": "sha256-9/Vb7pXSRn6L2m3amAooMLNRsN1vD4f+URRkUDXuVco=",
+   "pom": "sha256-j9xmJMttqQWk+g/91KrHYg+SyKCgioFJnFY8rKwmvN8="
+  },
   "io/netty#netty-codec-dns/4.1.93.Final": {
    "jar": "sha256-EKJ4sZ1jk9Vjf3RQB8sm1H3RbUaImNzEpD4m05xs3Sk=",
    "pom": "sha256-PxHNLCB0FVhNxGzw0H3qEb12cqgEZyA+AlxanLj/ST8="
   },
+  "io/netty#netty-codec-haproxy/4.1.100.Final": {
+   "jar": "sha256-Vojt+1VOP7t20+urwjVX5gq0lBuQPk/uGAPDVUZxjfE=",
+   "pom": "sha256-Pyc7ElznvfHyQwt3fha0sZUrNCdwrUQZBFvjgPgcpls="
+  },
+  "io/netty#netty-codec-http/4.1.100.Final": {
+   "jar": "sha256-MmgR0knLDlVV544Cbod4NOeSJhw48GZtgEZEJmldlZA=",
+   "pom": "sha256-5rfLfsxp5E8SdyWkEk1Qh2M0+JZPx0d/xpSnSSqV/4o="
+  },
   "io/netty#netty-codec-http/4.1.94.Final": {
    "jar": "sha256-GtpFgPaM0XpTT7PAM3CHBzIjp2y3cwTb5aGxnfPVPC8=",
    "pom": "sha256-Yr5AyhOzsJs3mAv93Ia/bzBzLZlSMb9FSdo2K/8Jy2Q="
   },
+  "io/netty#netty-codec-http2/4.1.100.Final": {
+   "jar": "sha256-I7SnQ1D0z41BuT+5PVK1BQZn2NU//8OFZyyG6rg7h0k=",
+   "pom": "sha256-4iMo6SZzeIbMW1eEC5GirtaP3oE6H1efmrWRF6KLmbw="
+  },
   "io/netty#netty-codec-http2/4.1.94.Final": {
    "jar": "sha256-j70ulavsYVW2DtPJwWAO1OF//j8FPNWkBnfYecCvlh8=",
    "pom": "sha256-SNwm8n9RUgpei2uZEZAWNP70JQWbdFBVVdSVhKzpuAk="
   },
+  "io/netty#netty-codec-memcache/4.1.100.Final": {
+   "jar": "sha256-8nHrN294ZeoJjFBrzbXXy0C3DGqe0Gugj3fJUWSmD0o=",
+   "pom": "sha256-Ztl95U7Eu3YQhAfAHRxhW4A5PlNJc1J97O5YDf3ZHgE="
+  },
+  "io/netty#netty-codec-mqtt/4.1.100.Final": {
+   "jar": "sha256-/t4uS0K0HwFIjEJfuxp1FR4dyTIOBRH29SMnMpnPyqA=",
+   "pom": "sha256-FGiWcNg+BuDJ4nIC1eND6zguqmW2mvt7O9+MThTGui8="
+  },
+  "io/netty#netty-codec-redis/4.1.100.Final": {
+   "jar": "sha256-vRUiEunCC8zwym+cy/xcyGZDpfFodamYWDxNMtDFxKs=",
+   "pom": "sha256-vwyBZkTXcUfPcJdXmW5mvZU6XhHIWTI61INEZHCRyfU="
+  },
+  "io/netty#netty-codec-smtp/4.1.100.Final": {
+   "jar": "sha256-BmUo7C0LsxUocnV+rx/QfigS/zVNPFOvgQIQhwfo4g0=",
+   "pom": "sha256-5TRqc4fsSLD19Na4zy/NTLm0YXC6HAuC6rMSrI+u2lA="
+  },
+  "io/netty#netty-codec-socks/4.1.100.Final": {
+   "jar": "sha256-YIpFO5D4OEuk783G23+Jmh8QueoYkJVGlubPrEX/G6k=",
+   "pom": "sha256-ZC/Mq+tvY/P2Ii/lz0rKwGoZJefZ7n6NEOQ5ISaIQoM="
+  },
   "io/netty#netty-codec-socks/4.1.94.Final": {
    "jar": "sha256-HAtO4LYjQC3Vu3j9Smm/gI2iUQUk9ImiSw88xY3tBG4=",
    "pom": "sha256-M0YjOPOtd9Y1CklWvzSnBXunDYGe0pMy3kU8iMc6Uhc="
   },
+  "io/netty#netty-codec-stomp/4.1.100.Final": {
+   "jar": "sha256-FIlbGiLbV2Cs9xx82nvCZNnhNj0ptuF2jDnjutztYfc=",
+   "pom": "sha256-XRRo7vnY7+z1DUEsrJCfGD048maKU79yxNm/gfK+JkE="
+  },
+  "io/netty#netty-codec-xml/4.1.100.Final": {
+   "jar": "sha256-hTx3xbpqn6oWODZ30xFFJNsy+k1yg5se4A9V7LIv4mw=",
+   "pom": "sha256-kGEOnpMNodiT5usUhjS4FvRarnwKAh3JkgE5Wcsu0xY="
+  },
+  "io/netty#netty-codec/4.1.100.Final": {
+   "jar": "sha256-GAoB7WevOZYC4k/xwyhk5/V/V8Sg+l6as/6bDl6c8FE=",
+   "pom": "sha256-iRrXaSyRGjVqC573wlW8ZK/FJui/zK5vGMXtKRJJj3U="
+  },
   "io/netty#netty-codec/4.1.94.Final": {
    "jar": "sha256-kSQ3dq1otNjjnq+57BFeG4+prs0UexLvFbtpFjlJgyg=",
    "pom": "sha256-A5MvNUvFsGjvSHAmD0GMmwsKdtlYDDt7TrKm5iKyV0c="
   },
+  "io/netty#netty-common/4.1.100.Final": {
+   "jar": "sha256-0pCDAfGsbykQkAdCRzwV1wF2XT1EZ6zbHuu53zqoKIU=",
+   "pom": "sha256-7/apmfoHAOALyd4Cj8yyoTEC57RJ87oqI6inaGAGMa8="
+  },
   "io/netty#netty-common/4.1.94.Final": {
    "jar": "sha256-y42Eo+Y66pDQ16MzoC5QrHUdKwXbVXRdmBte/4k/ZHs=",
    "pom": "sha256-rXG08enZZBfYFjTluaNyaZHNn0jVnbutI2/tWchYjSM="
   },
+  "io/netty#netty-handler-proxy/4.1.100.Final": {
+   "jar": "sha256-aG28LmFAfyFtbLJn3XlUiW+FHdNLWL4+dXxaifIKXmc=",
+   "pom": "sha256-vXMktUamMyKUzUnDaVi1BHbD+WU/ITqu9XP4v/lE1Ts="
+  },
   "io/netty#netty-handler-proxy/4.1.94.Final": {
    "jar": "sha256-N4c4v+uEyBIorl3iCflkyoeEn5pyDJFsd/fLpklLsew=",
    "pom": "sha256-NgLruOowisrwT/IrXBzqYKNIGCVcp+lmBHR50eAhDbQ="
   },
+  "io/netty#netty-handler-ssl-ocsp/4.1.100.Final": {
+   "jar": "sha256-2OBk8bWJpx+gGaPWO76R9plJhCRjVbX6iLCplHaOgq0=",
+   "pom": "sha256-W40onairYHYRlymMdzU/O6BJ+lhPP4tEv8W+dQu/O7Q="
+  },
+  "io/netty#netty-handler/4.1.100.Final": {
+   "jar": "sha256-DhDlhMLn/ff0gE4Udg7ZhwA/G2KrmC9i6vE6mJJ5PTo=",
+   "pom": "sha256-RuVkerE0TF+u/+oM1QmRNGWAjAlGnQX1S3pWPpbZ1T4="
+  },
   "io/netty#netty-handler/4.1.94.Final": {
    "jar": "sha256-jlBxmpq4njPvhcXzbXgODXBWs/dosH0mHYe67XCU6zw=",
    "pom": "sha256-Yq7ozQXp4OQdvbIqgtJWmvHuE3l4Unof/vU5SpEUxuM="
   },
+  "io/netty#netty-parent/4.1.100.Final": {
+   "pom": "sha256-JXh90dBp/s0Q5HNgpQz2V7w5vtluqn53QAGI7vUFh0E="
+  },
   "io/netty#netty-parent/4.1.93.Final": {
    "pom": "sha256-sQnLdvN1/tuKnvdaxYBjFw3rfqLd0CT0Zv723GXN/O4="
   },
   "io/netty#netty-parent/4.1.94.Final": {
    "pom": "sha256-LZcCadTW8qkWJJc6UCzA6+qDVgvA0RFquNyqlF6DTc0="
   },
+  "io/netty#netty-resolver-dns-classes-macos/4.1.100.Final": {
+   "jar": "sha256-b8pRgmylkriG5hRBRjGMwHqQmDieBxTsDfb82HlgASA=",
+   "pom": "sha256-55i7FzX5hdfaHHPlc9pE/Y4GyNe3M0QEGdu2fzsOvZo="
+  },
   "io/netty#netty-resolver-dns-classes-macos/4.1.93.Final": {
    "jar": "sha256-+6jtDTlTjr80APk5V8DqinRnVQGcThUHawRZH7XYU3M=",
    "pom": "sha256-abZMe18dLWPw+5hh1Ti1vyjEwm4VlfeIVFFI2jk5Yeg="
   },
+  "io/netty#netty-resolver-dns-native-macos/4.1.100.Final": {
+   "pom": "sha256-RhwZowHcGuL+ekHQZURtMdRULqPsJYYhaRzgGTxk9KI="
+  },
+  "io/netty#netty-resolver-dns-native-macos/4.1.100.Final/osx-aarch_64": {
+   "jar": "sha256-/rZMkaupMWNum4MaH3ylUzSRNt2pC6wZdocI7fGmG+k="
+  },
+  "io/netty#netty-resolver-dns-native-macos/4.1.100.Final/osx-x86_64": {
+   "jar": "sha256-tH8bbCrMMq5TzeEWAMaP9iVanM4WqUI8SH8TKD1o2SM="
+  },
   "io/netty#netty-resolver-dns-native-macos/4.1.93.Final": {
    "pom": "sha256-kDD8h0sfi1ru11HdajbiUjwujvFh3PVx0wIce9Etyno="
   },
   "io/netty#netty-resolver-dns-native-macos/4.1.93.Final/osx-x86_64": {
    "jar": "sha256-JpRFG7jjDxsZt4GULrZ+oP1ACv77kFg3MNuZaqzBuUg="
   },
+  "io/netty#netty-resolver-dns/4.1.100.Final": {
+   "jar": "sha256-S6+9Plce0tn7P5VQ+DSLo3wYPtpKJT+6U1QWbkCWJMQ=",
+   "pom": "sha256-aCFPp4MFBr0y7Vpar67TaDxO7MD0rlag+BJmxVp/HE4="
+  },
   "io/netty#netty-resolver-dns/4.1.93.Final": {
    "jar": "sha256-J0TMwbvWU8n2X1dkqyEfUcrlaqbC4iiIUKmt2cgFvlY=",
    "pom": "sha256-36WAR5mCVjNf+gW3hgERMcRhX1f7HhqQ2FxChvP2BVE="
   },
+  "io/netty#netty-resolver/4.1.100.Final": {
+   "jar": "sha256-xCxIHHdunTZ6Rcw6Z6BvZYl9KAM06zCyNiuMVbdSP08=",
+   "pom": "sha256-Ti52vDcKBWTdt++pzyAydS4yj83QdRcOHB4jE/qO/cY="
+  },
   "io/netty#netty-resolver/4.1.94.Final": {
    "jar": "sha256-vSbpvF6U4tOXSpP9+SFljv9PAzv9TFIIYHdgq1Qphhc=",
    "pom": "sha256-4yzEsSRK3sAhxaa1K82+c0QXab8PYNFUkgs8A2BLhV0="
@@ -969,30 +1251,77 @@
   "io/netty#netty-tcnative-parent/2.0.61.Final": {
    "pom": "sha256-flj/oEOq1khZmvTUONGwTghCycZRENP5a42WkJ7CDKo="
   },
+  "io/netty#netty-transport-classes-epoll/4.1.100.Final": {
+   "jar": "sha256-mrxLF7EhKzNmbq5OgBPQu3iporzQqaYhub0Gp+X8AFA=",
+   "pom": "sha256-bHkKddDuLakj/JXuMuvwGTqynytmeNms58AFqWdlT4s="
+  },
   "io/netty#netty-transport-classes-epoll/4.1.94.Final": {
    "jar": "sha256-nV1R60IIHW/BP03KaFXNMNCYpbHQsG1WRKE0K9HlCkQ=",
    "pom": "sha256-mY8rEt2tSQS/GdWXHQSJcPMbfXdL4GRJygRCj9SXX64="
   },
+  "io/netty#netty-transport-classes-kqueue/4.1.100.Final": {
+   "jar": "sha256-cLQJYrAatZS+1c0xHNh2iyJBVclIEYr2BBKrI7xV7VA=",
+   "pom": "sha256-4rCEYwwbuGvZkWGFlN2u91wp2JXusnlVKNeilhYLCy8="
+  },
   "io/netty#netty-transport-classes-kqueue/4.1.94.Final": {
    "jar": "sha256-M5oGbpiOdw4DiTNIREbtam6sfDQdnvR26VSKFvlPyIY=",
    "pom": "sha256-OAkgyGQEJb7eENPmpm1uheIUCd/0U4CherVt440wBjI="
   },
+  "io/netty#netty-transport-native-epoll/4.1.100.Final": {
+   "jar": "sha256-NIaHlSKN8xkUt1sQ6Xv02YDnjiY1aYUuMYXKjCoN4+k=",
+   "pom": "sha256-dZQKBsyRH8eJegj++7xK5l+5Uj32GQqY4AquEcIByhQ="
+  },
+  "io/netty#netty-transport-native-epoll/4.1.100.Final/linux-aarch_64": {
+   "jar": "sha256-gZkyZcP7kJjAFjlD5xwU+6pu0X40Xnv4IFyQrP32zvU="
+  },
+  "io/netty#netty-transport-native-epoll/4.1.100.Final/linux-x86_64": {
+   "jar": "sha256-oQj7R7q7dni1squx/Is0UQvS9wX6pFBEeGBkfy3k66o="
+  },
   "io/netty#netty-transport-native-epoll/4.1.94.Final": {
    "pom": "sha256-C5NMNOLBwkW5YSxZfq4LiNWs8jhh1Z26EogU4tzhmIc="
   },
   "io/netty#netty-transport-native-epoll/4.1.94.Final/linux-x86_64": {
    "jar": "sha256-4l4O80f3hQ5vPYpgMdZLDtsGug51Uzw27bNQ1N795fM="
   },
+  "io/netty#netty-transport-native-kqueue/4.1.100.Final": {
+   "pom": "sha256-i5t9rUb34/4GDWUTgriyj4ClwmDQkauHlGuYBDfxTlI="
+  },
+  "io/netty#netty-transport-native-kqueue/4.1.100.Final/osx-aarch_64": {
+   "jar": "sha256-D9wyOtLv2FNDcT+85uDCrsJ+aFJlmYTQOlQUAY4BgV8="
+  },
+  "io/netty#netty-transport-native-kqueue/4.1.100.Final/osx-x86_64": {
+   "jar": "sha256-nKK6ASHjXqJSKM8n7FUyeZZsoKf5xh4zrR2epQR3Ng0="
+  },
   "io/netty#netty-transport-native-kqueue/4.1.94.Final": {
    "pom": "sha256-PnZdVS07cYHBEEkreO2yooN/FdDKLhGO1LUv2Xvf6PY="
   },
   "io/netty#netty-transport-native-kqueue/4.1.94.Final/osx-x86_64": {
    "jar": "sha256-71vV+vjCqIRv/8Jq08qbq0Fi4Y8Z6P1fd9/GrSHtFpk="
   },
+  "io/netty#netty-transport-native-unix-common/4.1.100.Final": {
+   "jar": "sha256-XYiCMKBMSj5kfGTpM877ZP1JBW+Wm/tzTIo/zt8L6oo=",
+   "pom": "sha256-sWyNDgg/ZadLYRjCLtAsk9AbgIT2XB6sCPzm6BbVCxU="
+  },
   "io/netty#netty-transport-native-unix-common/4.1.94.Final": {
    "jar": "sha256-J9Df8c10MZAnm+ys+zcv5NRbJm7a+tnxxsAbBNACgOs=",
    "pom": "sha256-Es2Go+zkcrOyy4ErZhZHPk3gT8nZzs3dZtLVtqNOhg0="
   },
+  "io/netty#netty-transport-rxtx/4.1.100.Final": {
+   "jar": "sha256-hJn0gW9mFcl7ZkuIvCirD2iwMWds/PlSGOLD7GTF1bw=",
+   "pom": "sha256-W1TlDbNC3Ng1xCGC6SGruijfqiRADPK7o4qQRXIGzdI="
+  },
+  "io/netty#netty-transport-sctp/4.1.100.Final": {
+   "jar": "sha256-FdP/N7hPeHdEKqCYG4H1EG9h+L7SoJwY1SQgEKj0M28=",
+   "pom": "sha256-TwwlskNWv2gAKLXVs0Ui7Gktm3qvrC+E3UgwKMIZVgA="
+  },
+  "io/netty#netty-transport-udt/4.1.100.Final": {
+   "jar": "sha256-gkxdJtpsABNX7w6KmFB2qQk6YTzx9/fLcZv/6I3eflg=",
+   "pom": "sha256-v5t5VTxu1tD5Rqj4GE9wTtqw4zgXJDklSRgn8lJNbd0="
+  },
+  "io/netty#netty-transport/4.1.100.Final": {
+   "jar": "sha256-sd7s7tqzc0zblZxV9L5atKZnqK7VkSH/k3Y/SUcPVHA=",
+   "pom": "sha256-n+Q/DqN6PO7cz/FXy6YQMx065VyJpfmkj7x11+FVnjw="
+  },
   "io/netty#netty-transport/4.1.94.Final": {
    "jar": "sha256-p1r6hMo1pQIlmRs55rYngYbmEveioMDpgd5SOqrFFqQ=",
    "pom": "sha256-K2RhsxPlaRhBancyBv99ZM8QGmYssDoUKPBfnavkseo="
@@ -1027,6 +1356,13 @@
    "jar": "sha256-7JB8UimBFZ5Fqjij1fEYPo5XJd7j/llOjyGzuP5b6is=",
    "pom": "sha256-5frkQ0rlFQDP6PoFHuf425bf/oM05EhFmrQcX4mkOBQ="
   },
+  "jakarta/activation#jakarta.activation-api/1.2.1": {
+   "pom": "sha256-QlhcsH3afyOqBOteCUAGGUSiRqZ609FpQvvlaf8DzTE="
+  },
+  "jakarta/activation#jakarta.activation-api/1.2.2": {
+   "jar": "sha256-oYepORA671hJp6+EvX4nvi0SDEEK8pFDc3X/4GH08J0=",
+   "pom": "sha256-XlD+k4BoRx9QSn78QHGCNCW1IOq8b4DHLZNevVRoMJE="
+  },
   "jakarta/platform#jakarta.jakartaee-bom/9.1.0": {
    "pom": "sha256-35jgJmIZ/buCVigm15o6IHdqi6Aqp4fw8HZaU4ZUyKQ="
   },
@@ -1037,26 +1373,49 @@
    "jar": "sha256-ijH0ZfNZO/I1FTGlyVIBTrg52pamBbWCW5PdVHFMSMQ=",
    "pom": "sha256-G6+Lb6bQIYAwINCXDqQ/sH32beZskNKZohZ3Dwsz5K4="
   },
-  "javax/activation#activation/1.1.1": {
-   "jar": "sha256-rkdRIOn82ZtLALODKb1hzcXrdU7uA/5mwB9Q4TdyT5k=",
-   "pom": "sha256-I4FJ4En7vEM06sjt1ZzKVlp1COKDmEHn02zSaBFY//A="
+  "jakarta/xml/bind#jakarta.xml.bind-api-parent/2.3.3": {
+   "pom": "sha256-KA2lMXYBZtRBI2jQ3Yme9K6/0KfYK/IzUC4phWgGrak="
+  },
+  "jakarta/xml/bind#jakarta.xml.bind-api/2.3.3": {
+   "jar": "sha256-wEU59HLppt0MdoXqgtZ3KCJpq457rKLhRQDjgeDGzsU=",
+   "pom": "sha256-f+LKXc5LFKZGu/kh0TykLK8qLAZU2hVcdWOGXJiTlv0="
   },
   "javax/annotation#javax.annotation-api/1.3.2": {
    "jar": "sha256-4EulGVvNVV3JVlD3zGFNFR5LzVLSmhC4qiGX86uJq5s=",
    "pom": "sha256-RqSiUcpAbnjkhT16K66DKChEpJkoUUOe6aHyNxbwa5c="
   },
+  "javax/el#el-api/2.2": {
+   "jar": "sha256-GZggdbuc6H9bfXsfPpQiUrN80mazdF/l9jcXkPk1iYE=",
+   "pom": "sha256-BZjG6FXq7qvxxSzlQvQNqXRSx74v3+QfuYArRAr0wJ4="
+  },
+  "javax/inject#javax.inject/1": {
+   "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
+   "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
+  },
   "javax/jws#javax.jws-api/1.1": {
    "jar": "sha256-nyCrH+o/lXHtUqnZjjxlHMfATIpwmt3yODErYJh8byw=",
    "pom": "sha256-2MBdp0oEuZfbN+I8xFBokVMZkJXfvn5eR9HMRJT1zXM="
   },
-  "javax/servlet#servlet-api/2.3": {
-   "jar": "sha256-hHi5AtCBXtBm24YPsUzF1ARUjUtjSKuTC0YnD83eumg=",
-   "pom": "sha256-q7KUqPBkAY6iJqWtIXbqqdvxzeAppHgV/UpASdE3QWA="
+  "javax/servlet#javax.servlet-api/3.1.0": {
+   "jar": "sha256-r0VrLdQcToLPVPPnQ7xniXPZ/jW9TTBx+gXH5TM7hII=",
+   "pom": "sha256-sxEJ4i6j8t8a15VUMucYo13vUK5sGWmANK+ooM+ekGk="
+  },
+  "javax/servlet/jsp#jsp-api/2.1": {
+   "jar": "sha256-VF9OfcZ4/7TPi9D9QLSkRwpAmnh8DqfQrS8I1WESmHs=",
+   "pom": "sha256-BQw4ZOCnag8mCPsq3oPW0pykD34KJjnF05HiNlp1KMw="
+  },
+  "javax/ws/rs#jsr311-api/1.1.1": {
+   "jar": "sha256-qxU0tztfoFWAjmWYpec7WZzNoowxWcPAkIl3gJQi7ko=",
+   "pom": "sha256-c36yI7O3Ic6buTp/8k+RneGnZsOOY8/l8sr+vpLDAJk="
   },
   "javax/xml#jaxrpc-api/1.1": {
    "jar": "sha256-dF1OFvbzNlIC5VR4D9AFyri/XMDyjjceeAkw24pc9Yc=",
    "pom": "sha256-7l6D/wZZh4dIA7uRJ5r8zC8dP526odNX2f1X6Ls7xUY="
   },
+  "javax/xml/bind#jaxb-api/2.2.11": {
+   "jar": "sha256-Jz2C+GU7U62dAM4rL+uu81fnmic1YOeW/z/P7HZfiRA=",
+   "pom": "sha256-Ra/bEt8YMDEzU4BvPWfCCvsDx2ROgzzVyHTltSXbCI0="
+  },
   "javax/xml/bind#jaxb-api/2.2.9": {
    "jar": "sha256-FmXRK8xopBjKJNOJ3OPFhs0W/J1XHfIdQkn/Hjj8uZI=",
    "pom": "sha256-IfsrIZfYZypJLBrgGN18cxgwQeptHMmYSKSdYu7cHL0="
@@ -1077,17 +1436,9 @@
    "jar": "sha256-NqdHyh4LhvbqiAVbhyO7hwMNYndm2mKIvwd6/e6w91o=",
    "pom": "sha256-IqG/C6rothBretgCbs8nxZ5+R920nWKXUDa+rbLGLrU="
   },
-  "junit#junit/4.13.2": {
-   "jar": "sha256-jklbY0Rp1k+4rPo0laBly6zIoP/1XOHjEAe+TBbcV9M=",
-   "pom": "sha256-Vptpd+5GA8llwcRsMFj6bpaSkbAWDraWTdCSzYnq3ZQ="
-  },
-  "junit#junit/4.5": {
-   "jar": "sha256-kjurxR22dfOSN3fDn/fYaOenbmmkU0C6Ts84zlMa3w4=",
-   "pom": "sha256-dS6JNTrcfSfLat1xKija1YKK5zDhAuusLTSa9uLvda4="
-  },
-  "log4j#log4j/1.2.11": {
-   "jar": "sha256-imvHhajlKpfqdtfiHlkVJiImacQmLte5Haqccvz2zQc=",
-   "pom": "sha256-aaVvjRwzjc+J7p7XWzm52qqVZCxbbRMxMZ2HxNZJblw="
+  "net/engio#mbassador/1.3.0": {
+   "jar": "sha256-8GUDGkkMiMmyDTTzycTrbg3/4ynAkHiMODV04ax8a7o=",
+   "pom": "sha256-C9XdZoV4kN+J9j8UxSzP2PYfzcYfh4ck/XwcXKijwcc="
   },
   "net/iharder#base64/2.3.8": {
    "jar": "sha256-u/Qf2iKHelOPa8LVrQqjcqfd9KdWrzOGqgnT1O6oT38=",
@@ -1105,14 +1456,6 @@
   "net/java#jvnet-parent/5": {
    "pom": "sha256-GvaZ+Nndq2f5oNIC+9eRXrA2Klpt/V/8VMr6NGXJywo="
   },
-  "net/java/dev/jets3t#jets3t/0.7.1": {
-   "jar": "sha256-zzwEdXFHFoKn9Z31SAinFD14xrj2gmgJ7pWi+WN7fmA=",
-   "pom": "sha256-Ll4uq1m1a8DqquHRTgulO+6sYjvXK14c9UdcpcvR4Hs="
-  },
-  "net/java/dev/jets3t#jets3t/0.9.4": {
-   "jar": "sha256-oD8NJegQ7P8wE34NMUjRv5r9z2I1fr0bGvM49/YRW7s=",
-   "pom": "sha256-nqFHD161gt9fJa+pteIFPCy2GPJjlqG/IQ3m6T2XZGI="
-  },
   "net/java/dev/jna#jna-platform/5.12.1": {
    "jar": "sha256-jOlpEWyslb1hsHqNXgcXSzUuYzAUc8qscsOV48CEiNI=",
    "pom": "sha256-wnn/o7UWjiIDCHIxxjiRmnzsdFgAaxzaZpWXR4YPtFc="
@@ -1121,6 +1464,10 @@
    "jar": "sha256-R017iPbpcAm27B2YwwJN2VwjGHxl2r+8NTMbysPRc90=",
    "pom": "sha256-Y7IMivBXyYGW+HieGiGm3d8Cqo84XmsEtLT58N8lcGY="
   },
+  "net/java/dev/jna#jna-platform/5.14.0": {
+   "jar": "sha256-rkys6zhAcwwlN/m3+1WgG6ulgChrQSKVFIi87lWMJEk=",
+   "pom": "sha256-bLoOBPnuyxZIYAB5O7J+EDsPTQSF4FVOK0wK7RPS7RY="
+  },
   "net/java/dev/jna#jna-platform/5.5.0": {
    "jar": "sha256-JNgWIfgqwp/N2adBFgMfWQeiNDFY5hb0Vzu/okNK4NU=",
    "pom": "sha256-EFaeNiLpdNPmYlW6hZI8El2E+iV+8lQ9isHGWNnrzRA="
@@ -1136,6 +1483,10 @@
    "jar": "sha256-ZtT4GaBipRodVie//CP6xV0Wd/Dgof66FEqr3WcKZLs=",
    "pom": "sha256-9RXCV4F49FJH7Mp6nh2xCVMbHELyQk4lPO6w9rjUI3Q="
   },
+  "net/java/dev/jna#jna/5.14.0": {
+   "jar": "sha256-NO0eHyf6iWvKUNvE6ZzzcylnzsOHp6DV40hsCWc/6MY=",
+   "pom": "sha256-4E4llRUB3yWtx7Hc22xTNzyUiXuE0+FJISknY+4Hrj0="
+  },
   "net/java/dev/jna#jna/5.5.0": {
    "jar": "sha256-swj66/5O1AnehBDgpjLRZLISawNfbqz/lo05CMr7TZ4=",
    "pom": "sha256-pRrZTj90+Fo8362XU5KCkxZFJmn1iCA8e0nl+Beb5Tk="
@@ -1148,10 +1499,6 @@
    "jar": "sha256-cMq16UiGMNxjGx/G5/pVDZXN3Rm6FNs5zsp8q/vU5a4=",
    "pom": "sha256-qVnWK1dC8NmRu3zF15fvmHgT6U3pORcAzw2N9v0hOSs="
   },
-  "net/sf/kosmosfs#kfs/0.3": {
-   "jar": "sha256-GAfL/7bIh2z0QLj310j/9JzqQN3S0EK7tiuuPIe6iEI=",
-   "pom": "sha256-vh1i+xebfsSFJ1HqBmd9ZgUt9fwBwur8eUUudaXBZfg="
-  },
   "net/sf/launch4j#launch4j/3.14": {
    "pom": "sha256-xEYpdod2nJWyb2Qg9zsr0qKd90TYllTAdKhVb2Is+Vs="
   },
@@ -1181,6 +1528,9 @@
   "org/apache#apache/13": {
    "pom": "sha256-/1E9sDYf1BI3vvR4SWi8FarkeNTsCpSW+BEHLMrzhB0="
   },
+  "org/apache#apache/16": {
+   "pom": "sha256-n4X/L9fWyzCXqkf7QZ7n8OvoaRCfmKup9Oyj9J50pA4="
+  },
   "org/apache#apache/17": {
    "pom": "sha256-OYBEt0tacZMmviGK4IEk5eLzMYq114/hmdUE78Lg1D8="
   },
@@ -1196,6 +1546,15 @@
   "org/apache#apache/23": {
    "pom": "sha256-vBBiTgYj82V3+sVjnKKTbTJA7RUvttjVM6tNJwVDSRw="
   },
+  "org/apache#apache/27": {
+   "pom": "sha256-srD8aeIqZQw4kvHDZtdwdvKVdcZzjfTHpwpEhESEzfk="
+  },
+  "org/apache#apache/29": {
+   "pom": "sha256-PkkDcXSCC70N9jQgqXclWIY5iVTCoGKR+mH3J6w1s3c="
+  },
+  "org/apache#apache/3": {
+   "pom": "sha256-OTxQr7S3qm61flN3pVoaBhCxn3W1Ls4BMI2wShGHog4="
+  },
   "org/apache#apache/30": {
    "pom": "sha256-Y91KOTqcDfyzFO/oOHGkHSQ7yNIAy8fy0ZfzDaeCOdg="
   },
@@ -1205,26 +1564,66 @@
   "org/apache#apache/32": {
    "pom": "sha256-z9hywOwn9Trmj0PbwP7N7YrddzB5pTr705DkB7Qs5y8="
   },
-  "org/apache#apache/4": {
-   "pom": "sha256-npMjomuo6yOU7+8MltMbcN9XCAhjDcFHyrHnNUHMUZQ="
+  "org/apache#apache/33": {
+   "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
+  },
+  "org/apache#apache/35": {
+   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
   "org/apache#apache/9": {
    "pom": "sha256-SUbmClR8jtpp87wjxbbw2tz4Rp6kmx0dp940rs/PGN0="
   },
-  "org/apache/commons#commons-collections4/4.4": {
-   "jar": "sha256-Hfi5QwtcjtFD14FeQD4z71NxskAKrb6b2giDdi4IRtE=",
-   "pom": "sha256-JxvWc4Oa9G5zr/lX4pGNS/lvWsT2xs9NW+k/0fEnHE0="
+  "org/apache/avalon#avalon-framework/1": {
+   "pom": "sha256-eOAKsj3ANPmx0OAyYsmsl+pA1H7Y5cBUKvwBR2gUSoM="
+  },
+  "org/apache/avalon/framework#avalon-framework-api/4.3.1": {
+   "jar": "sha256-vKTJS15TrO48l/4RzOB0nWgtVZG/SiF81FJzresIxg8=",
+   "pom": "sha256-Ew1glxj5VsVsgWY/kLUhfIFljOS/yx6wJLrlNxDoxF0="
+  },
+  "org/apache/avro#avro-parent/1.11.4": {
+   "pom": "sha256-gXHal/gPKVLFEUeFbwIQY2ATJm2wFajK6xBaRMZqM+g="
+  },
+  "org/apache/avro#avro-toplevel/1.11.4": {
+   "pom": "sha256-tALXuZVKyurgyQz8COtIPVqUDHOP7qBabvJHNx+MfD4="
   },
-  "org/apache/commons#commons-compress/1.20": {
-   "jar": "sha256-CutiXJSMaX6nsgUVbhEjY7We1eJVEhLNTkYL23LHwG4=",
-   "pom": "sha256-2VZ4469WsXx9ts/5ZF761etZvp88HKqvXwFG7fBGkdc="
+  "org/apache/avro#avro/1.11.4": {
+   "jar": "sha256-7roRt3BwuapjN9iG/fd49mlfbEw9z9KgI4mSXIhQefo=",
+   "pom": "sha256-unWlf6mrBCfQT4DOOpgiSEIIfnx7rpGwXmeViI6w84U="
+  },
+  "org/apache/commons#commons-collections4/4.5.0": {
+   "jar": "sha256-APkyY8JnviAbiuUhtEpxNycbFmiENTQL9inbG6wKWEU=",
+   "pom": "sha256-xwD5mOHXpqXArvHUzutrrH0XAt1tbtpzoX1n9dbyRn0="
+  },
+  "org/apache/commons#commons-compress/1.26.2": {
+   "jar": "sha256-kWigMUHY/H7aIaI2DYPMBBK8ux1iBNmSvUjCVzyzxrg=",
+   "pom": "sha256-FChxmJXNCpE67jPiQkuagEsQ8Rl+XTWpzpnPKhF0yw4="
+  },
+  "org/apache/commons#commons-compress/1.28.0": {
+   "jar": "sha256-4VIpRSGEVvNkmjm8Sv1wzkvUZiIVGdun03jyFBpGQso=",
+   "pom": "sha256-Az9MeNYy2ojQ646tl0/BSiZDks6/EqtsaNbOp63wxko="
+  },
+  "org/apache/commons#commons-configuration2/2.10.1": {
+   "jar": "sha256-1WQhMfvX2F6aS4JMUnEVKKHd4KeGbfvSKocR26vZ6rw=",
+   "pom": "sha256-5cB4uReLK8lt//4C6PWS4ixGjzP4KeYbJLGOP8jSv24="
+  },
+  "org/apache/commons#commons-lang3/3.12.0": {
+   "pom": "sha256-gtMfHcxFg+/9dE6XkWWxbaZL+GvKYj/F0bA+2U9FyFo="
   },
   "org/apache/commons#commons-lang3/3.14.0": {
    "jar": "sha256-e5a/PuaJSau1vEZVWawnDgVRWW+jRSP934kOxBjd4Tw=",
    "pom": "sha256-EQQ4hjutN8KPkGv4cBbjjHqMdYujIeCdEdxaI2Oo554="
   },
-  "org/apache/commons#commons-parent/11": {
-   "pom": "sha256-ueAwbzk0YBBbij+lEFJQxSkbHvqpmVSs4OwceDEJoCo="
+  "org/apache/commons#commons-lang3/3.18.0": {
+   "jar": "sha256-Tu6ujSDAeKu2SwFewVit04OsWBVxzdxFxo8MmuAjByA=",
+   "pom": "sha256-qiVLNztvbUa8ncqGMxsHKoq4brJeqZIf1Dlhg5LpihY="
+  },
+  "org/apache/commons#commons-lang3/3.20.0": {
+   "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
+   "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
+  },
+  "org/apache/commons#commons-math3/3.6.1": {
+   "jar": "sha256-HlbXsFjSi2Wr0la4RY44hbZ0wdWI+kPNfRy7nH7yswg=",
+   "pom": "sha256-+tcjNup9fdBtoQMUTjdA21CPpLF9nFTXhHc37cJKfmA="
   },
   "org/apache/commons#commons-parent/32": {
    "pom": "sha256-5NJYr4sv9AMhSNQVN53veHB4mmAD6AV28VBLEPJrS+g="
@@ -1232,26 +1631,45 @@
   "org/apache/commons#commons-parent/34": {
    "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
   },
+  "org/apache/commons#commons-parent/39": {
+   "pom": "sha256-h80n4aAqXD622FBZzphpa7G0TCuLZQ8FZ8ht9g+mHac="
+  },
   "org/apache/commons#commons-parent/42": {
    "pom": "sha256-zTE0lMZwtIPsJWlyrxaYszDlmPgHACNU63ZUefYEsJw="
   },
   "org/apache/commons#commons-parent/47": {
    "pom": "sha256-io7LVwVTv58f+uIRqNTKnuYwwXr+WSkzaPunvZtC/Lc="
   },
-  "org/apache/commons#commons-parent/48": {
-   "pom": "sha256-Hh996TcKe3kB8Sjx2s0UIr504/R/lViw954EwGN8oLQ="
-  },
   "org/apache/commons#commons-parent/52": {
    "pom": "sha256-ddvo806Y5MP/QtquSi+etMvNO18QR9VEYKzpBtu0UC4="
   },
+  "org/apache/commons#commons-parent/54": {
+   "pom": "sha256-AA2Bh5UrIjcC/eKW33mVY/Nd6CznKttOe/FXNCN4++M="
+  },
   "org/apache/commons#commons-parent/64": {
    "pom": "sha256-bxljiZToNXtO1zRpb5kgV++q+hI1ZzmYEzKZeY4szds="
   },
+  "org/apache/commons#commons-parent/67": {
+   "pom": "sha256-UHrZeCzW5L8io0Eyk2TG2vqqAqsmswy8Z4XPsFlQZ1Y="
+  },
   "org/apache/commons#commons-parent/69": {
    "pom": "sha256-1Q2pw5vcqCPWGNG0oDtz8ZZJf8uGFv0NpyfIYjWSqbs="
   },
-  "org/apache/commons#commons-parent/71": {
-   "pom": "sha256-lbe+cPMWrkyiL2+90I3iGC6HzYdKZQ3nw9M4anR6gqM="
+  "org/apache/commons#commons-parent/81": {
+   "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
+  },
+  "org/apache/commons#commons-parent/85": {
+   "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
+  },
+  "org/apache/commons#commons-parent/92": {
+   "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
+  },
+  "org/apache/commons#commons-text/1.10.0": {
+   "pom": "sha256-OI3VI0i6GEKqOK64l8kdJwsUZh64daIP2YAxU1qydWc="
+  },
+  "org/apache/commons#commons-text/1.11.0": {
+   "jar": "sha256-Ks8woHCxkWPVpIDq5BGigTQehwAg41NMbV1MhHJznjA=",
+   "pom": "sha256-O0AZecBkEoXYUM8Ri04Y8EmsIj3Hherk0LNXKPxTTRE="
   },
   "org/apache/commons#commons-vfs2-project/2.3": {
    "pom": "sha256-esuoQCmKFoMHNgZkPcGX0+XwIoOrIMuUyLbjB18pU7E="
@@ -1260,6 +1678,24 @@
    "jar": "sha256-VtHuk/pi7VJzsUQDwZwAlV7vN5JgUwfksQa0GuXYOmY=",
    "pom": "sha256-HAjXM3vPvbo1PJKIYKRlE8A95kp4mTCs1rwQIE4pHjY="
   },
+  "org/apache/curator#apache-curator/5.2.0": {
+   "pom": "sha256-I/7GEMy8rUTvtq+/JvigiCyBYDcLvwe8Ngb4aVwEIbc="
+  },
+  "org/apache/curator#curator-client/5.2.0": {
+   "jar": "sha256-NF7ECbwCbhFOj9RxqSc/Yxo6SU8OCRsJLBrJRJnd7k8=",
+   "pom": "sha256-xZS4Xx8OOoywR4f/X4NbmqVrg3QAVt8TN/FIxnfK6Zk="
+  },
+  "org/apache/curator#curator-framework/5.2.0": {
+   "jar": "sha256-mmtuxxO9QUX6aRLyGXofZCgGwQ1LqHVh3+xVH26uxPE=",
+   "pom": "sha256-6gWWnBISf5Loeh8tJK5pDMVeIgZSfu5IRAq8nqGLXEE="
+  },
+  "org/apache/curator#curator-recipes/5.2.0": {
+   "jar": "sha256-RedVuVdjyduLjEZQmOxyoz7nyCEyFFoy3JhE1pnFt/M=",
+   "pom": "sha256-cne1iP3JaPa9q/RNqY/x6RQ2byCgzDoc2aQTdzdNhw4="
+  },
+  "org/apache/excalibur#excalibur/1": {
+   "pom": "sha256-ugO4Jx3ZuR2pxGNuq1bhJH68JcCwg6ZbNbeLPU5fbCE="
+  },
   "org/apache/felix#felix-parent/2.1": {
    "pom": "sha256-xVKlZDq0Z8MSJeB8tVsdwq5agR5WdIGnOiVKOJgThzY="
   },
@@ -1285,9 +1721,79 @@
    "jar": "sha256-xT4vgt58Qntj27+RG4uJA4b0qxI41s/olFsQ8B3YqgQ=",
    "pom": "sha256-E3gqgSD8OX+Fxl5jdRrxQhrWjxbqQ9etxpjI9wDJUeY="
   },
-  "org/apache/hadoop#hadoop-core/0.20.2": {
-   "jar": "sha256-NpnQfjXPWJgtIovrrzBz70z4Tg9PgtyRY2EYyrEy5PY=",
-   "pom": "sha256-8IygIDOByE19sy1x1giwIWt2NY8BBLLBcJ1uyCHs4A4="
+  "org/apache/groovy#groovy-bom/4.0.27": {
+   "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
+   "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
+  },
+  "org/apache/hadoop#hadoop-annotations/3.4.1": {
+   "jar": "sha256-spJxkh+vboghLw6TBL9xb0Zu7P83A31st1RQziAsd5E=",
+   "pom": "sha256-v9023WyYvawKz2KFCZqHCc6IL5CsZjcpxmbrth5AWcU="
+  },
+  "org/apache/hadoop#hadoop-auth/3.4.1": {
+   "jar": "sha256-nj9d39syeWkM2NXAPP2BF4e3s98Snd/0sJV00jBfNWc=",
+   "pom": "sha256-IkkLlLqzrLBK3pSXYy7DYHXxffKI+x0eMbDCemg6mI4="
+  },
+  "org/apache/hadoop#hadoop-client/3.4.1": {
+   "jar": "sha256-tWYWi/a88BLw6ChdKFd2iHd67ETPGwPzgZShRdeHH0o=",
+   "pom": "sha256-PeOrldmj+Hs0798QByGDFw36COGFDkzSRRI+JHJw2/4="
+  },
+  "org/apache/hadoop#hadoop-common/3.4.1": {
+   "jar": "sha256-has06w78QmUSkJkUczQfx3SR3i4M+n8tAtIMV6vtOus=",
+   "pom": "sha256-au29bFkc39/f3bB3/lONh9NB0J4SazHPkZjQbmG2sPQ="
+  },
+  "org/apache/hadoop#hadoop-hdfs-client/3.4.1": {
+   "jar": "sha256-0ALM2px/JqSDS737kGikmM31ZC6BO5wVQQhRU+PLLPE=",
+   "pom": "sha256-KJRwumF2Iqbs49VEeRZk6DLiQAFEP1mv0AZdpNLs4XY="
+  },
+  "org/apache/hadoop#hadoop-main/3.4.1": {
+   "pom": "sha256-VNTnb3p+eUgBDLLzYYDXeyPhBwDvLGEJaIHYClsW5zU="
+  },
+  "org/apache/hadoop#hadoop-mapreduce-client-common/3.4.1": {
+   "jar": "sha256-nETY/5hE6HJtkOIkbi99SKAifarmIbsIFveXiOHkEeU=",
+   "pom": "sha256-RGky6s1xjqSgwlGVRk7TV7LXpC6eW6KexzTTaAOiyz4="
+  },
+  "org/apache/hadoop#hadoop-mapreduce-client-core/3.4.1": {
+   "jar": "sha256-daaTE6NiuxeE5S6fXlMsbPLZBahxgB7Yb1Kdl8xcWWY=",
+   "pom": "sha256-fecjlDK+FxFnJgGXrkSmBB12yq5OcJwH3Zm5feDv0ro="
+  },
+  "org/apache/hadoop#hadoop-mapreduce-client-jobclient/3.4.1": {
+   "jar": "sha256-kP9NW/PQ0vNL5QYYWSityLKRHpBU8XdYBNfgqvj3MdA=",
+   "pom": "sha256-mjIOBFprRXH/ZNgBz+khNQ+SMIijlr8Y+33u5uikHpQ="
+  },
+  "org/apache/hadoop#hadoop-mapreduce-client/3.4.1": {
+   "pom": "sha256-TYUBtkna+xFpXeTKjakYRJiPE96m/L+rFFtkz77MSeM="
+  },
+  "org/apache/hadoop#hadoop-project-dist/3.4.1": {
+   "pom": "sha256-zU2VmEkLk87+iB4ChTPykrgaHDydNJ8wz73HwTxBVvQ="
+  },
+  "org/apache/hadoop#hadoop-project/3.4.1": {
+   "pom": "sha256-DliaO3hVcXBPsM08W0lczDip9ccOB15ABct0S0wor/c="
+  },
+  "org/apache/hadoop#hadoop-yarn-api/3.4.1": {
+   "jar": "sha256-8JQ/laTbmvSNCwd7SYuvEmuWGodSTxq2GbZM+P6DN6w=",
+   "pom": "sha256-PcPe3rmic16wjFHnqtQFJLf4f5XA+aJV2V0OFaYQ3V0="
+  },
+  "org/apache/hadoop#hadoop-yarn-client/3.4.1": {
+   "jar": "sha256-kTYy/VAx91FR2yac14UGIcj3pBOYSrdPz05E+MCuzhA=",
+   "pom": "sha256-YOGSbopScOW12PKdZIzXZih9hGwvxalBNvw7QknqhMI="
+  },
+  "org/apache/hadoop#hadoop-yarn-common/3.4.1": {
+   "jar": "sha256-Q9RX4lT809wA2gncglYkqmODF4pqYK20xDiOFpCIwe4=",
+   "pom": "sha256-hOUf2rMQNjHmJXhUWn7IQhWlIYvOi5DHDe4GF6DcBQk="
+  },
+  "org/apache/hadoop#hadoop-yarn/3.4.1": {
+   "pom": "sha256-e6txwIsb0sysGsZrAwomoQfNgBEDrK2uI5hm5y2oa5E="
+  },
+  "org/apache/hadoop/thirdparty#hadoop-shaded-guava/1.3.0": {
+   "jar": "sha256-qLg67O829V8+Y3fIUKdjuZXLjupimkPngynFgLplHdo=",
+   "pom": "sha256-tTa+ZIiKvykw2lDDDJfZly3JpABc9vkY7uYlxsAqszA="
+  },
+  "org/apache/hadoop/thirdparty#hadoop-shaded-protobuf_3_25/1.3.0": {
+   "jar": "sha256-aCS3Za/ArY9+xQwvi7FA1pMWZttP9k620qHtAYGe9fQ=",
+   "pom": "sha256-84eGFWCPGPdofCTVVLoPkYywTV64BY9tLcp75GHtudo="
+  },
+  "org/apache/hadoop/thirdparty#hadoop-thirdparty/1.3.0": {
+   "pom": "sha256-rCXvT3MR17MyH7fQkwnjNxTvDmsH2l9iYNJ8vP+JfH8="
   },
   "org/apache/httpcomponents#httpclient/4.5": {
    "jar": "sha256-o8FVmR3h416FHoKKZ/iU0QEVjEEkzA8d9fEtJ8+kd3I=",
@@ -1297,15 +1803,28 @@
    "jar": "sha256-b+kCalZsalABYIzz/DIZZkH2weXhmG0QN8zb1fMe90M=",
    "pom": "sha256-eOua2nSSn81j0HrcT0kjaEGkXMKdX4F79FgB9RP9fmw="
   },
+  "org/apache/httpcomponents#httpclient/4.5.9": {
+   "jar": "sha256-bH47tCPYxVdPKBV/5CtMONajR3v6KVTP5fMwsU7K2Kk=",
+   "pom": "sha256-o6HH5fHBYICMjGD4iOtIhN6C8kTdaBamVChHHAZLxz4="
+  },
   "org/apache/httpcomponents#httpcomponents-client/4.5": {
    "pom": "sha256-VPLVLc8b3fp7AEvsk8fmDjLyU6Rkj9ee8t/gOL1KrhM="
   },
   "org/apache/httpcomponents#httpcomponents-client/4.5.13": {
    "pom": "sha256-nLpZTAjbcnHQwg6YRdYiuznmlYORC0Xn1d+C9gWNTdk="
   },
+  "org/apache/httpcomponents#httpcomponents-client/4.5.9": {
+   "pom": "sha256-sU04xit53R+laPHyeNmRCAHTnz2AtjZj6tV3iaLTcoU="
+  },
   "org/apache/httpcomponents#httpcomponents-core/4.4.1": {
    "pom": "sha256-QSBuBZ8samqOylrk4YC0C5P2+raJ65tcCTa3K2K3GNI="
   },
+  "org/apache/httpcomponents#httpcomponents-core/4.4.11": {
+   "pom": "sha256-EjYLoW2AJcxKvWOTpipOLi6syQBsjsfkiMQIUqXN7Rw="
+  },
+  "org/apache/httpcomponents#httpcomponents-core/4.4.13": {
+   "pom": "sha256-xVTnAI5FF8fvVOAFzIt09Mh6VKDqLG9Xvl0Fad9Rk2s="
+  },
   "org/apache/httpcomponents#httpcomponents-core/4.4.15": {
    "pom": "sha256-YNQ3J6YXSATIrhf5PpzGMuR/PEEQpMVLn6/IzZqMpQk="
   },
@@ -1316,6 +1835,14 @@
    "jar": "sha256-3ROQwX1A92D35RuyBSOo1j3raelLq+r1Z+t27NLK1CI=",
    "pom": "sha256-uBpinKyR8Q4siiRfd0tvCIlQOerWifqITHj0csdSxIM="
   },
+  "org/apache/httpcomponents#httpcore/4.4.11": {
+   "jar": "sha256-15lSLVearAaxcGA/jwgPbjJI2twB+WUs3X6nvDGMIc4=",
+   "pom": "sha256-1WEbRtjJqHPjFgh91raE3fabdoyAhDraiyKiOuvGIwE="
+  },
+  "org/apache/httpcomponents#httpcore/4.4.13": {
+   "jar": "sha256-4G6J1AlDJF/Po57FN82/zjdirs3o+cWXeA0rAMK0NCQ=",
+   "pom": "sha256-j4Etn6e3Kj1Kp/glJ4kypd80S0Km2DmJBYeUMaG/mpc="
+  },
   "org/apache/httpcomponents#httpcore/4.4.15": {
    "jar": "sha256-PLrtCIxJmhD5bd5Y853A55hRcavYgTjKFlWocgEbsUI=",
    "pom": "sha256-Kaz+qoqIu2IPw0Nxows9QDKNxaecx0kCz0RsCUPBvms="
@@ -1323,61 +1850,139 @@
   "org/apache/httpcomponents#project/7": {
    "pom": "sha256-PW66QoVVpVjeBGtddurMH1pUtPXyC4TWNu16/xiqSMM="
   },
-  "org/apache/logging#logging-parent/10.5.0": {
-   "pom": "sha256-ngk5zAKXfp/1KOdmBj4PMiTTbok7pMkh8JINtI86xqk="
+  "org/apache/kerby#kerb-core/2.0.3": {
+   "jar": "sha256-iSR92lwOYejGWO02EJym7GYuuun6LEDZN0ZgNdAjQZs=",
+   "pom": "sha256-weCT/L7UqcBeFVxRbD+5G09Ibu0rK8q9L18DpKA9Ryw="
+  },
+  "org/apache/kerby#kerb-crypto/2.0.3": {
+   "jar": "sha256-njaL3B6KIuh8d15C0KFVmb3Z4WlU9VqWT0L/HZ+UrbI=",
+   "pom": "sha256-IRgRyyDHBoLiJyYxu6EvPoW8xmyeIW9yJlsIcnpxTuM="
+  },
+  "org/apache/kerby#kerb-util/2.0.3": {
+   "jar": "sha256-WdqVbRxl9d3+Q2Bsz8zNGkUIk2+3JtAbLzdTspK5ezQ=",
+   "pom": "sha256-GNtYEbMH+lzRJdXo7YLzJXpac0hXrWcgtha82uHlrzk="
+  },
+  "org/apache/kerby#kerby-all/2.0.3": {
+   "pom": "sha256-yVKIsKMcie5ucPk1UYFEtAHLhaRzdRjrbtoCDTAsWWs="
   },
-  "org/apache/logging/log4j#log4j-1.2-api/2.22.1": {
-   "jar": "sha256-mgJbJNffQl57IlkCdFRt+OsLBAzLOv84VvmiZvp4f9g=",
-   "pom": "sha256-W1sfYKOspQc8xMBTwEQlexBENzEaXGHgGCynDiZ2DUE="
+  "org/apache/kerby#kerby-asn1/2.0.3": {
+   "jar": "sha256-PxUy0r+g3W/sFxdEoHmQwARuDy8PZcoheAtAijgn29I=",
+   "pom": "sha256-qIQ9yQndAImCIWq7FsPm9rFrd1JYPAQv2H4TPIj4D34="
   },
-  "org/apache/logging/log4j#log4j-api/2.22.1": {
-   "jar": "sha256-XXvq5/8V2FFtZRcSHX8Sp5pqwYDfZLX87FXVviEFblM=",
-   "pom": "sha256-bVdUd3E5Sz7hj57T7/ohWXGeLzY0Ynhj0FAjup/Y4Ys="
+  "org/apache/kerby#kerby-common/2.0.3": {
+   "pom": "sha256-UGsWk3qKJe2JIdIXFKBS6/bJeJ11siYitwPVuCWe1Jw="
   },
-  "org/apache/logging/log4j#log4j-bom/2.22.1": {
-   "pom": "sha256-nxUjceNriy6m6yyb0YgnYAafNhgKbygXfmpIwoFMDyM="
+  "org/apache/kerby#kerby-config/2.0.3": {
+   "jar": "sha256-UTfKuP1wzjIvkqardnj2PSZg2rLBTTOdq66fjhQGfQY=",
+   "pom": "sha256-PnI94twcAd2pCVEPo97BLjWJxPLMmk1eQmObmYP+lRo="
   },
-  "org/apache/logging/log4j#log4j-core/2.22.1": {
-   "jar": "sha256-RtzOysVWYj2OLOhkhJaCSoKVHROQYqTmEUiv8aJe0Y0=",
-   "pom": "sha256-HPf2SP7UPwv6wzKNk/yCPHSZB4/XkE4YtlSbsQeKnFI="
+  "org/apache/kerby#kerby-kerb/2.0.3": {
+   "pom": "sha256-EkvvvTuX+7f9BPJQb1TZ/irxZqk7/BNjQhJlhKHNxXY="
   },
-  "org/apache/logging/log4j#log4j/2.22.1": {
-   "pom": "sha256-7Zibb7CaJW69TP3MIZaIuhw9beS087UUVC0WVj3CkJc="
+  "org/apache/kerby#kerby-pkix/2.0.3": {
+   "jar": "sha256-rsLYELCtP/k5vUxw6/zpZTlkLCD1LLP75IUtyCf+wsk=",
+   "pom": "sha256-kb8ZNj5lvYsL2g3acfqoKyxz2C3Y8j6BWzre0LHFxAE="
   },
-  "org/apache/pdfbox#fontbox/2.0.27": {
-   "jar": "sha256-3HQphoqvPTE8Ukuaq4RqQF6Jykkn81diyk0aYLzh1/Q=",
-   "pom": "sha256-q/mNDGhURYJaBs5q6wDrs1qRkgrhnO1GEl1afhAoMQY="
+  "org/apache/kerby#kerby-util/2.0.3": {
+   "jar": "sha256-Za/HoBptQ7fbngpnaKdQYH/TGGVtoQp/ZUQUpcz13Io=",
+   "pom": "sha256-/l88+VWI7+WG06mS94xitwRBw4MyhDYEwQelm5JrNYQ="
+  },
+  "org/apache/logging/log4j#log4j-1.2-api/2.25.3": {
+   "jar": "sha256-cqq4oGM1liv9RBYFy02pR3d5j2mUFOApMdKeY/0SrOQ=",
+   "module": "sha256-dbmPkb8iT1/J7PNq+EbGdrfoI19NY4iaJekdbVQgZPI=",
+   "pom": "sha256-Xbg6zT/uAeQ/ndtBt6bjjljiMfap2FzbtlrjMkgn12c="
+  },
+  "org/apache/logging/log4j#log4j-api/2.25.3": {
+   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
+   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
+   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
+  },
+  "org/apache/logging/log4j#log4j-bom/2.25.3": {
+   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
+  },
+  "org/apache/logging/log4j#log4j-core/2.25.3": {
+   "jar": "sha256-Nit/y2W3OqRsxLxTq/TrIW9ESoO10aA3y2/f/wrp8Pk=",
+   "module": "sha256-ChRnoKtPxLJSc7VVHGCL15UguZ/SgRGgM9M4jwJVYwA=",
+   "pom": "sha256-ysGDRqDJErAmrVF/SE78POgyZ/LPambKhGmRL/GYaw0="
+  },
+  "org/apache/logging/log4j#log4j/2.25.3": {
+   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
+  },
+  "org/apache/pdfbox#fontbox/3.0.3": {
+   "jar": "sha256-ZWkMPzmwShTRLBf0mYwVGGzod9Pi7CIscIV348wCgDA=",
+   "pom": "sha256-sik+UDqncEMGEVD4hGg9f2FMz1Fjvi0PBSyinzx2d+I="
   },
   "org/apache/pdfbox#jbig2-imageio/3.0.4": {
    "jar": "sha256-KcspUWIvEKz2H9BlbE5vpVYhlKkJX3odJqpCbi9rF+s=",
    "pom": "sha256-KOp8SskuCYX3lqi8aJCnvviSZwetrf0eLIVsmwvho4s="
   },
-  "org/apache/pdfbox#pdfbox-parent/2.0.27": {
-   "pom": "sha256-4mbfDSSS71+JopUQrkv35b0RW82duwFn+bZaPZzB3Po="
+  "org/apache/pdfbox#pdfbox-io/3.0.3": {
+   "jar": "sha256-Ej6jGHtJfFTmYdUMPIZ0eb93Zo/0UOUHEMZY8rtGh7o=",
+   "pom": "sha256-EXAbuMWnNaSzFA9zroM6KBzqCeO8P583kbmpenRekNQ="
+  },
+  "org/apache/pdfbox#pdfbox-parent/3.0.3": {
+   "pom": "sha256-yGXhzv8Jq1Kwh+cmDE8V025bW4vk/+IERvqkCiygvcw="
+  },
+  "org/apache/yetus#audience-annotations/0.12.0": {
+   "jar": "sha256-/7EB/AZjYP88d0V8kn/Xln+wlqbungRqtwcUR9ggjvw=",
+   "pom": "sha256-T+qUGgQ0RNU74TT8Lw2r86UTUIVq5L8XdCEmw0CZGx8="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.76": {
-   "jar": "sha256-k1o4iFTDKfmm8ycI8wyQBF0vkSlPpocoEnMUXUz5g0o=",
-   "pom": "sha256-9iHsfqzNMj59L7yvD/2HIM9uqEKmXCvTDoMFiJEslG4="
+  "org/apache/yetus#yetus-project/0.12.0": {
+   "pom": "sha256-PpbLDiyZEeRdbHorRdA1NrGuSX5rnlsyWL6N/ZYKra8="
   },
-  "org/bouncycastle#bcprov-ext-jdk18on/1.76": {
-   "jar": "sha256-KdZsEtOSFaKlY1+GskU+D59vP+MvQtzlN4++A21ZX7Q=",
-   "pom": "sha256-cGnxBvIKBvQFHbfJZ0Q2f3GOHEtbpDyLVX3nkhO/yJ4="
+  "org/apache/zookeeper#parent/3.8.4": {
+   "pom": "sha256-5YoHnYyZRCArtu7Wx1t1ecAfccUOWcaIPBXAxRn3eAU="
   },
-  "org/bouncycastle#bcprov-jdk15on/1.52": {
-   "jar": "sha256-DcTRgeTTR4k8LdvS5s1dcof8ZRwDZI+mSyNBxzZrF3M=",
-   "pom": "sha256-fko0x7Y9h5xc7EVOLkfrHmHicaWGcuflSGWfTyN0JQA="
+  "org/apache/zookeeper#zookeeper-jute/3.8.4": {
+   "jar": "sha256-k+hUtV1zHnRbr+wYfi578zif0qiOL8jRo8G5EQKEsoQ=",
+   "pom": "sha256-9LY7zCgJjKtSNGACgA3CkjWxqG2QP6Rt2AOc+Z50WE0="
   },
-  "org/bouncycastle#bcprov-jdk15on/1.69": {
-   "jar": "sha256-5Gm9Ofk2mZ8lYAJjEAP/AioilR2p1b2Xicer+pdjopI=",
-   "pom": "sha256-/YHicUSVvOeeauazAp2s0kzyz/NAJB2lgQVYlae6eN4="
+  "org/apache/zookeeper#zookeeper/3.8.4": {
+   "jar": "sha256-LXexUgOef4XcVDipME/r/4ai8+VciJdqi+MJrzkCjpc=",
+   "pom": "sha256-wTSG5DdBcmkOtH71lQ2U9z4G3OP22fqtzMM90pMPYb8="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.76": {
-   "jar": "sha256-/ahdd3qq4WgBWGCyOnfK2bjTodXJBP2odTE0J71WAXk=",
-   "pom": "sha256-FTAJWS07j4NJ+XuPFTi+8MgzQbAmkYojJ9rOIjNP/ug="
+  "org/apiguardian#apiguardian-api/1.1.2": {
+   "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
+   "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
+   "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.76": {
-   "jar": "sha256-GmWtApWCI6PzE3O9cu6pQsr9Gxh3o+0LSSwkh+d8PCc=",
-   "pom": "sha256-3l7TyhGMaT0ZDFxG2J4DgLtdd6zYpDtRkEA+dkg/ge0="
+  "org/bouncycastle#bcpkix-jdk18on/1.80": {
+   "jar": "sha256-T0umqSYX6hncGD8PpdtJLu5Cb93ioKLWyUd3/9GvZBM=",
+   "pom": "sha256-pKEiETRntyjhjyb7DP1X8LGg18SlO4Zxis5wv4uG7Uc="
+  },
+  "org/bouncycastle#bcprov-jdk15on/1.62": {
+   "jar": "sha256-L6CrcbFU2imsE0CXvGu6zZCYfdTEAFUWFZ5klNHVLqI=",
+   "pom": "sha256-cA/nligsj+84xi/Cw974WM5EmrXzwiCINjYXVth5viY="
+  },
+  "org/bouncycastle#bcprov-jdk18on/1.78.1": {
+   "jar": "sha256-rdWRXmrPxqtYNuH9il4hxkiFNqjB8h84bus78oC3Atc=",
+   "pom": "sha256-KJEtE5+e7RQcOUNx++W6b//5HnjxycuDSPlEok0gTtI="
+  },
+  "org/bouncycastle#bcprov-jdk18on/1.79": {
+   "jar": "sha256-DYHswxJFNrU5vOmqP+liG3+Eyc7jcbY1pbMceLeasdo=",
+   "pom": "sha256-2PGgaxSddG6dmN5U4veqmy62E/s1ymfYrjls6qxmHuQ="
+  },
+  "org/bouncycastle#bcprov-jdk18on/1.80": {
+   "pom": "sha256-oKdcdtkcQh7qVtD2Bi+49j7ff6x+xyT9QgzNytcYHUM="
+  },
+  "org/bouncycastle#bcprov-jdk18on/1.80.2": {
+   "jar": "sha256-szIn8H3OJk2vGqwueY7xCaSQHzGr7axTY1dG3ZNnnTs=",
+   "pom": "sha256-EqUFpxejvHZH99jt6ndzLJxty1PE32Kju1i3pUIooo8="
+  },
+  "org/bouncycastle#bcutil-jdk18on/1.80.2": {
+   "jar": "sha256-vHjTLX/7FB7ifk+3ffBCWdhCyJnn6Or5EvmQ1yU707Q=",
+   "pom": "sha256-Joi+GvSZ1SUJYRTML1HHp6TKI8PScxe3HhjByWvsA9E="
+  },
+  "org/bouncycastle/bcutil-jdk18on/maven-metadata": {
+   "xml": {
+    "groupId": "org.bouncycastle",
+    "lastUpdated": "20260911045245",
+    "release": "1.86"
+   }
+  },
+  "org/checkerframework#checker-qual/2.5.2": {
+   "jar": "sha256-ZLAmkci51OdwD47i50Lc5+osboHmYrdSLJ7jv1aMBAo=",
+   "pom": "sha256-3EzUOKNkYtATwjOMjiBtECoyKgDzNynolV7iGYWcnt4="
   },
   "org/checkerframework#checker-qual/3.12.0": {
    "jar": "sha256-/xB4WsKjV+xd6cKTy5gqLLtgXAMJ6kzBy5ubxtvn88s=",
@@ -1402,16 +2007,9 @@
   "org/codehaus#codehaus-parent/3": {
    "pom": "sha256-UOslOs0LbuBI9DLZ/Do7NiZO+z2h/6f7B/bE1LeoyjE="
   },
-  "org/codehaus/groovy#groovy-bom/3.0.19": {
-   "pom": "sha256-E+POc+1L+fxu4rVA2FVWh/astwf4SSOUFMgnfUMd7KE="
-  },
-  "org/codehaus/jackson#jackson-core-asl/1.9.13": {
-   "jar": "sha256-RAqctcqVshX5U9OiCmsaENofCbUpqd3qX4pJBd2rT1o=",
-   "pom": "sha256-95Xcr5QSdPZanVRaSSanQtCygttPLrGUADBgyvvv2QA="
-  },
-  "org/codehaus/jackson#jackson-mapper-asl/1.9.13": {
-   "jar": "sha256-dOegenby7breKTEqWi68z6AZEovAIezjhW12GX6b4MI=",
-   "pom": "sha256-MPLZHeJHhRcjaODaGKh5cQLHWZqJdmuhf+YzDCQMy/4="
+  "org/codehaus/mojo#animal-sniffer-annotations/1.17": {
+   "jar": "sha256-kmVPST7P7FIILnY1Tw6/h2SNw9XOwuPDzblHwBZ0elM=",
+   "pom": "sha256-6VarXS60j6uuEjANDNLTKU1KKkGrwgaMI8tNYK12y+U="
   },
   "org/codehaus/mojo#animal-sniffer-annotations/1.23": {
    "jar": "sha256-n/5Sa/Q6Y0jp2LM7nNb1gKf17tDPBVkTAH7aJj3pdNA=",
@@ -1421,6 +2019,9 @@
    "jar": "sha256-zZb+60fzSyVZcEcV23sXmgOjch+dxAksNFxxjim0LeQ=",
    "pom": "sha256-/nEJDiNXjdGapqj+9Rhvz6WPSPgHBnKprIlFhis7fz0="
   },
+  "org/codehaus/mojo#animal-sniffer-parent/1.17": {
+   "pom": "sha256-GKA98W4qGExYLbexJWM8Fft3FAJ6hMG1MtcpM9wIuB8="
+  },
   "org/codehaus/mojo#animal-sniffer-parent/1.23": {
    "pom": "sha256-a38FSrhqh/jiWZ81gIsJiZIuhrbKsTmIAhzRJkCktAQ="
   },
@@ -1430,25 +2031,85 @@
   "org/codehaus/mojo#mojo-parent/28": {
    "pom": "sha256-WrbfH5JfxhOX3y0XNSu8mK8UZOhT7SF+CeU9IKMm9wc="
   },
+  "org/codehaus/mojo#mojo-parent/40": {
+   "pom": "sha256-/GSNzcQE+L9m4Fg5FOz5gBdmGCASJ76hFProUEPLdV4="
+  },
   "org/codehaus/mojo#mojo-parent/74": {
    "pom": "sha256-FHIyWhbwsb2r7SH6SDk3KWSURhApTOJoGyBZ7cZU8rM="
   },
+  "org/codehaus/woodstox#stax2-api/4.2.1": {
+   "jar": "sha256-Z4Vn5ItRpCxlxpnyZlOa09Z21LGlsK19iezoudV3JXk=",
+   "pom": "sha256-edpBDIwPRqP46K2zDWwkzNYGW272v96HvZfpiB6gouc="
+  },
   "org/conscrypt#conscrypt-openjdk-uber/2.5.2": {
    "jar": "sha256-6vU32Y4DPQ8EUc0bjMdOAte1XsiC2mPIgGDYBrqJw0g=",
    "pom": "sha256-tf1UhzL5MlRdd3iQ65lSIr/oZiMjUb6QgTfjnDxnLYs="
   },
+  "org/eclipse/ee4j#project/1.0.2": {
+   "pom": "sha256-dJWgenl+iOQ8O8GodCG9ix/FXjIpH6GOTjLYAx3chz8="
+  },
+  "org/eclipse/ee4j#project/1.0.6": {
+   "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
+  },
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jdt#core/3.1.1": {
-   "jar": "sha256-+eOc9zJrYNHTAW7ZD63ASfcdMSyXqpfLqvhR1jdnMLo=",
-   "pom": "sha256-thSFD4+KUKt1m1nJIZqv+xxbzz7yQMbE0eFjN/9ZJao="
+  "org/eclipse/jetty#jetty-client/9.4.53.v20231009": {
+   "jar": "sha256-n1uD9kMHu7XULdQnPojWQiFLJ1SQNjuslUNp8ClkPGY=",
+   "pom": "sha256-x1FHtbCyn+4lUyXVRjmAZ5O9XMbsrC7RQpjOE73Vhfo="
+  },
+  "org/eclipse/jetty#jetty-http/9.4.53.v20231009": {
+   "jar": "sha256-wKDL0lmYoTzmhIHWACdX5kieoCU0Y9t2H+wMsw0V1hI=",
+   "pom": "sha256-W14fknMhrFcEuYiqPjOeJaSOoOAazQ0rltJAten9+dM="
+  },
+  "org/eclipse/jetty#jetty-io/9.4.53.v20231009": {
+   "jar": "sha256-d5qRdQpglXxhPOUBNAQmlxfFBMKyHzpzFF6Bw9xBxn8=",
+   "pom": "sha256-0yR4a3LGSxZlJpKv4wO5KDoNSMDaCUQ0ObJ7DzTcNUw="
+  },
+  "org/eclipse/jetty#jetty-project/9.4.53.v20231009": {
+   "pom": "sha256-SrAAApKCrSD4FLg1pZHDU2370iS+BzZtA2mONyNf7YY="
+  },
+  "org/eclipse/jetty#jetty-security/9.4.53.v20231009": {
+   "jar": "sha256-bZWNAGUBPgqNZLPmg9IwHPg95KJdNFUq1gcUtsvip74=",
+   "pom": "sha256-aNfHNb/q4YX+or0i0mpPPa55zSXjL/LVmcLTo/K3zts="
+  },
+  "org/eclipse/jetty#jetty-servlet/9.4.53.v20231009": {
+   "jar": "sha256-sNNy9wM7Qv9yw2OdDanJ/A2EqJ9UjwuIiHFoY0JO1Lc=",
+   "pom": "sha256-HipVPqQ7xxcSxkaHKtdwcLX4o7oZ/SlRbyKPoZTPZEg="
+  },
+  "org/eclipse/jetty#jetty-util-ajax/9.4.53.v20231009": {
+   "jar": "sha256-wyweFwYV42bZDZLBFyWIurxyujH9yoXYT6kXLbJrc/Q=",
+   "pom": "sha256-v0WH4DO8+VufMb8rrI3UHjBZN4kQOnD31BhLL/8uejk="
+  },
+  "org/eclipse/jetty#jetty-util/9.4.53.v20231009": {
+   "jar": "sha256-flNwAi7NH2gmU2QRaaM+YuJnMN0eeGQzvtUGyw3LGrw=",
+   "pom": "sha256-Wusa/g7085QhuvniNdiNIIp6ybtRrHW06J5J114vyjc="
   },
-  "org/eclipse/jetty#jetty-bom/9.4.53.v20231009": {
-   "pom": "sha256-+vlzoZh0JmzQhlsCmeup8WfLsHB13U/tvj1hVjV+ndU="
+  "org/eclipse/jetty#jetty-webapp/9.4.53.v20231009": {
+   "jar": "sha256-65zNX5y/R7vq+xU/v7U/8880wHd432gkdknKAKn1md4=",
+   "pom": "sha256-nRGyIpzdBRHrtEPFG2SvsHRjLoxBgpD0EcXRWZc/wyU="
+  },
+  "org/eclipse/jetty#jetty-xml/9.4.53.v20231009": {
+   "jar": "sha256-ySBdgWJoiL6Veif9HwUH4xvQHYOfHO/qcVB5ZItPfgs=",
+   "pom": "sha256-sbe+cxLxyJ1CuFTVC8XH/fhZjzXiiW09V4ZEl011lzs="
+  },
+  "org/eclipse/jetty/websocket#websocket-api/9.4.53.v20231009": {
+   "jar": "sha256-qQuOvTl+3SFCKcQLFBITzl3amoNz5+R7iwGaRqCE5a8=",
+   "pom": "sha256-0i9TX8QqF6fxLTUNeTqLR4vIUf/pL1Scw1h1UgGfZDg="
+  },
+  "org/eclipse/jetty/websocket#websocket-client/9.4.53.v20231009": {
+   "jar": "sha256-md5p0N/1DToSikKNjaa4K9yoH7lYE/YY9PklbbR1siw=",
+   "pom": "sha256-BxZLQicQrNXqwgVQVEzh53Pl77fJZsBTyfc6PtMGrAE="
+  },
+  "org/eclipse/jetty/websocket#websocket-common/9.4.53.v20231009": {
+   "jar": "sha256-8LdzN9APhbP+4JEChuckkly3iCiVIZZkhkaHPEen9Yw=",
+   "pom": "sha256-4bv6+VoAkUOPpBNIG+dBRU6Zs4ZPV3Yn8hiO7mGlRDU="
+  },
+  "org/eclipse/jetty/websocket#websocket-parent/9.4.53.v20231009": {
+   "pom": "sha256-8CRqbW/LRahvO/WF9jjAkdwMI0ZQAQsplaR8oOZp86U="
   },
   "org/eclipse/jgit#org.eclipse.jgit-parent/6.0.0.202111291000-r": {
    "pom": "sha256-KlNYEM2GhoEaaT0au4sQGRE1bfRlhdxpD0TNNGx3vwU="
@@ -1457,41 +2118,41 @@
    "jar": "sha256-NSkKqsxiVhMEzQLvjPpbKXqIAHVdfXQk5SlU/MUqEgM=",
    "pom": "sha256-pRCLLHNdZ7Zfh7f+77kxAUhCax4dAfHdY04zLB2mJUs="
   },
-  "org/exbin/auxiliary#binary_data-paged/0.2.1": {
-   "jar": "sha256-hrQsuJaXv56m0J6UYUjGil9nNRmZVBARar5RgiYiHgg=",
-   "pom": "sha256-hlRKJbEI0whPUNFB17aamkTAaevd2lptKraq3BsX/sM="
+  "org/exbin/auxiliary#binary_data-array/0.2.2": {
+   "jar": "sha256-E5SjC6S8EJ3IJf9aMZSyEWMscaaT82vAd33avycWBd0=",
+   "pom": "sha256-kvRjJ0EaMLAQ33Zdvsfjj52DE76LqHX1B4BYoCb6eig="
   },
-  "org/exbin/auxiliary#binary_data/0.2.1": {
-   "jar": "sha256-KHLdfwFwKe7K4e+6WK/Y8TtZmfILLXpwC/+wGe3rIXU=",
-   "pom": "sha256-cKKzkvsi9Wu4nFtboqlVD1oR9W0Iw/49tGoVUz4qZgU="
+  "org/exbin/auxiliary#binary_data/0.2.2": {
+   "jar": "sha256-rgAvcDLYd1YeLscZ3V2k2sQUJ1pnIetMxp0LAo0mlYo=",
+   "pom": "sha256-EEVff+yMFFu9AWFQNVUoLkohKka26J16qlB52PHcXNM="
   },
-  "org/exbin/bined#bined-core/0.2.1": {
-   "jar": "sha256-V8Zi/yltzudxUW8z4Q64xqXrmxtirHLImlOOjYN/Qt4=",
-   "pom": "sha256-ArlTnv30BNGe0EAImfsW47RFSXIdRBPE3T8NJ4mHols="
+  "org/exbin/bined#bined-core/0.2.2": {
+   "jar": "sha256-s2EfHQZ5gq91qKBt4fDgOCxqv4df9ULKcerdx6iZWQc=",
+   "pom": "sha256-qi0WGBuxvmpkEXlJmQVulE65yz6s3SA1Fxs/0If+pVM="
   },
-  "org/exbin/bined#bined-extended/0.2.1": {
-   "jar": "sha256-zI3bMximn51QCmBNdBxnrwtvxAf8D8zzH6decd10S8A=",
-   "pom": "sha256-Bw93++Ua68eldogvD/raSrnuw4m6na2TUPQpwbFgD1A="
+  "org/exbin/bined#bined-highlight-swing/0.2.2": {
+   "jar": "sha256-nWFhxlGjovqhiVWGBoMM3Wm08GHZGfVfSobU89DUV60=",
+   "pom": "sha256-msvWUndKEQElhKRBNLDZdsfNvhLopzw4uJhiT+sAi6E="
   },
-  "org/exbin/bined#bined-highlight-swing/0.2.1": {
-   "jar": "sha256-imLpd3jYhBi/6p7B+0xVAL4DBXZKttrRe3zRn120qkg=",
-   "pom": "sha256-+h9PY7ZMpk1f/aTppOv+H3jZPnHhRKgEOfaKOLNkm/A="
+  "org/exbin/bined#bined-operation-swing/0.2.2": {
+   "jar": "sha256-MNCNpmTBlRNdsl//UbfqMOWDYvEAgQ15lom37m6ny4Q=",
+   "pom": "sha256-T3yI47SUwmEfXRX1nt1uswvj8KbYCP+BEAHFaM+ITnk="
   },
-  "org/exbin/bined#bined-operation-swing/0.2.1": {
-   "jar": "sha256-W86xnZdd+QwMBtLBCfrLNc3Pfc9f22tPRuL9ZpQxYaM=",
-   "pom": "sha256-Yd1YChfo99RriJR8mbBrITv8twmRmJZImgR1VmeKPOM="
+  "org/exbin/bined#bined-operation/0.2.2": {
+   "jar": "sha256-8+H6Z4iR4BE5DbjjyxMhYRUIBSheFnrYXD4uSFTI95Q=",
+   "pom": "sha256-gmXbQhJ9T19f94qsdq+PZ+ATCmtqmifH0Ah8VbT3jQY="
   },
-  "org/exbin/bined#bined-operation/0.2.1": {
-   "jar": "sha256-xwCLqoH5wDRYluFnxjgL8vFl6dZiLYKFkTtiGqNJKq4=",
-   "pom": "sha256-KcLNRZ0lASxfY6qlETPNE5oi/db6+QBLLf8QaD9ob9k="
+  "org/exbin/bined#bined-section/0.2.2": {
+   "jar": "sha256-WlgYCiy2PvXX6yJ9MjOwWrkAk5g+eadlhMxRHJNuYRs=",
+   "pom": "sha256-IUnZCF4LlMAtlSWTb+KdfaS1Km2sejVewz1FbQbszJU="
   },
-  "org/exbin/bined#bined-swing-extended/0.2.1": {
-   "jar": "sha256-pjSlaelSrdddQXoV/YobVFPuifBBaTc/+kMwO7VO1Ig=",
-   "pom": "sha256-CUHcanE/2Kuupq59YJDGmiV9sVzuNqpgcooDh9Ljv5g="
+  "org/exbin/bined#bined-swing-section/0.2.2": {
+   "jar": "sha256-Mqi1bgigoai2Zw1ov9K0CY0WEwSQFqJk08SACpZJlPc=",
+   "pom": "sha256-1iMUd4xy/0fwVzoQb+6H+QYLwnRr0WD+51YGzlVNxfM="
   },
-  "org/exbin/bined#bined-swing/0.2.1": {
-   "jar": "sha256-uAI2FCXqNOP6XsoLiRLWjutzBcwsM6hU5fERpqE5e0Y=",
-   "pom": "sha256-VI8AQtjmm7ubBE9v3lsTrw6cHrcxwFFWuDP+Zt6n5AI="
+  "org/exbin/bined#bined-swing/0.2.2": {
+   "jar": "sha256-Lr1LEy0t7rqVeHdBLsAXbjGEPhs79ZabG/s8goDKq5U=",
+   "pom": "sha256-ZWXG9Y5EVc/ZQGkQWR3HcpKQUd4Iqn4/GxM9nHhSJyI="
   },
   "org/glassfish#glassfish-parent/10.0-b28": {
    "pom": "sha256-2DdvCwd5g3hYi0THaFhNWgg2IC/r1bthQV69NHlUhJw="
@@ -1506,19 +2167,29 @@
   "org/glassfish#pom/2": {
    "pom": "sha256-vjuPfQ8bH3mTTBvDAd133tVZpj8H+cBiEM1LTslohi4="
   },
+  "org/glassfish/web#el/2.2": {
+   "pom": "sha256-Fl/MPY4pNhOI1j6zmXk/q71tqieyU+jjtybz20rf12g="
+  },
   "org/hamcrest#hamcrest-core/1.1": {
    "jar": "sha256-A2HRST/w2U+GE1nv6pEgByBjUHITR5LvtyF/bgnVz/s=",
    "pom": "sha256-OXOH9AbGjMtAP0d8y+wcgYz8a4/0+tpaM+Jhg6hBfIM="
   },
-  "org/hamcrest#hamcrest-core/1.3": {
-   "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
-   "pom": "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM="
-  },
   "org/hamcrest#hamcrest-parent/1.1": {
    "pom": "sha256-FOaVChpimMvLg8+UKcrEFf8nMWf28Vh2hZQTsNbAfjo="
   },
-  "org/hamcrest#hamcrest-parent/1.3": {
-   "pom": "sha256-bVNflO+2Y722gsnyelAzU5RogAlkK6epZ3UEvBvkEps="
+  "org/infinispan#infinispan-bom/11.0.17.Final": {
+   "pom": "sha256-2F3hqveH9Q6Ndf9wfFtje7dEZYSEFSZB/QIsxGIvqwk="
+  },
+  "org/infinispan#infinispan-build-configuration-parent/11.0.17.Final": {
+   "pom": "sha256-UWPX48XG/VAykpGtLhDoIjSSiAR+Ekre44CSWO5s+pQ="
+  },
+  "org/jboss#jboss-parent/36": {
+   "pom": "sha256-AA3WFimK69IanVcxh03wg9cphCS5HgN7c8vdB+vIPg4="
+  },
+  "org/jcommander#jcommander/1.83": {
+   "jar": "sha256-5l9JwhGaGFm5B2Bh5WH7WVii+m/9tJ8FHKjVmgs/h+Q=",
+   "module": "sha256-4nbeXr/WJFWAgvhhhFxhYTNryhu8MNXFZIUeNR2bE0U=",
+   "pom": "sha256-BYh7BLFe8u4t+gZozEfCRaO4kLZzM+gjNgJEVAKLMCA="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
@@ -1528,64 +2199,100 @@
    "jar": "sha256-YWZtvOfkLmyFtDwE/PuCk6Idy1WzyA6GknDOQsAaazU=",
    "pom": "sha256-mb7eKcAzHBlS7uBL+ZeN5TWpDJfi3v/6XgCTNRcZJbA="
   },
-  "org/jetbrains#annotations/25.0.0": {
-   "jar": "sha256-nAoVKCQNH3Mr/qwYLhJudurS5t+hV/GtjjyJGxkoFTg=",
-   "module": "sha256-fO4TLOY6T5RuLOK3fmFl2m7AMtSvGsJzGdGsCvUq0fk=",
-   "pom": "sha256-uuyLRILZFgoxmWGrhrBQdjKo5V1Uv/rX0rQkB6ri5pw="
+  "org/jetbrains#annotations/26.0.2-1": {
+   "jar": "sha256-IDe+N4mA07qTM+l5VfOyzeOSqhJNBMpzzi7uZlcZkpc=",
+   "module": "sha256-n+hq62S4YyPo5XlQOxGgOKFAaUwTtoBDQ/ik3Jo6RrE=",
+   "pom": "sha256-mn4e3huQFzBSwebtck+w8OvMiP9oLQI/DJs0PhN3p/8="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
    "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/1.9.10": {
-   "jar": "sha256-ioNfUXY1UINmiv8O1u71s+sDDhDolnntPutwP9LVuQA=",
-   "pom": "sha256-6VNknBeNIuD+9U3JC3M/23UBAXJP5F1qnV+UsSmDEho="
+  "org/jetbrains/kotlin#kotlin-reflect/2.1.20": {
+   "jar": "sha256-QZd48reoJrrW7iyh5L3r5jmrMG0pBPo+8qMI7PqrOBE=",
+   "pom": "sha256-XgIIh67A2JqcFo79ka7WKGVVOHf5MD8UXby50jumDcc="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.1.20": {
+   "jar": "sha256-U0O/eVeDky5fpTiwvKBa+BC7ByE+25uqdwx4QGj1eGc=",
+   "pom": "sha256-3PPeG6Uzk6RJx4nx5RX5qojGA6bTVqSA6kL/fUqYtzc="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.1.20": {
+   "jar": "sha256-7SIhe13AlAoGjYvpRAu+L3+fUcRmzdEYXiOFzewZ8jg=",
+   "pom": "sha256-5VDFII038AtTOMefcivvkwaR2gWE8tPgfYPTOk2kBuk="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.10": {
-   "jar": "sha256-zeM0G6GKK6JisLfPbFWyDJDo1DTkLJoT5qP3cNuWWog=",
-   "pom": "sha256-fUtwVHkQZ2s738iSWojztr+yRYLJeEVCgFVEzu9JCpI="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.20": {
+   "jar": "sha256-G8x06M6E4sJeqv3hDxJINJzOMGK242l4y+7GENsekwo=",
+   "module": "sha256-VdKW5FRF9siGmbCJZwbqlVCvh62Uhz3BO2W+u9VmCm8=",
+   "pom": "sha256-Z1DheZ7lAgd9rlw9WZeW9mdgb2DTXpXLeQRI3HkStAs="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.9.10": {
-   "jar": "sha256-rGNhv5rR7TgsIQPZcSxHzewWYjK0kD7VluiHawaBybc=",
-   "pom": "sha256-x/pnx5YTILidhaPKWaLhjCxlhQhFWV3K5LRq9pRe3NU="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.21": {
+   "jar": "sha256-JjvcZ54fYgEtt7CReWJ5ttcc829Hl6mP8azgWDXyAcg=",
+   "module": "sha256-DTc1BD1ot6WvtE0n3mX4Cp0rIIRicJwu27SP1bOVrYo=",
+   "pom": "sha256-xVJAhso+SaZ5ht+P3M1mA3uvXzxaNYt2+d1gm+57tjg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.9.10": {
-   "jar": "sha256-pMdNlNZM4avlN2D+A4ndlB9vxVjQ2rNeR8CFoR7IDyg=",
-   "pom": "sha256-X0uU3TBlp3ZMN/oV3irW2B9A1Z+Msz8X0YHGOE+3py4="
+  "org/jetbrains/pty4j#pty4j/0.13.11": {
+   "jar": "sha256-AynuVSDzsBd6Cyve+sPExpzJ05FeTyEKi/Ob56s4h8g=",
+   "module": "sha256-eTWa/9ZV8g2eFDU5aDuke3OhqAOLLtP3uX3p3/RELhI=",
+   "pom": "sha256-NQ/chKePdmts52rZbY22ZL/3rjreQGLJKTblTCu4+S4="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.9.10": {
-   "jar": "sha256-VemJxRK4CQd5n4VDCfO8d4LFs9E5MkQtA3nVxHJxFQQ=",
-   "pom": "sha256-fin79z/fceBnnT3ufmgP1XNGT6AWRKT1irgZ0sCI09I="
+  "org/jets3t#jets3t/0.9.7": {
+   "jar": "sha256-etzTWN3VQtNrPIKPLnmvg3Imly3dZI7a0p0uokbRihw=",
+   "pom": "sha256-ddVtOqWywHmfAEaNXYHnhTE3DskXst9CSJV/JxV5x8w="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.9.22": {
-   "jar": "sha256-ar4UbCeGQTi4dMzM/l9TTj65I8maG3tdRUlO5WlPPgo=",
-   "module": "sha256-9IIxS1B5wUVfb7DUJXp0XRAcYSTOlhUiuob53JCQHkc=",
-   "pom": "sha256-zOLxUoXsgHijd0a1cwigVAQt1cwlQgxD9zt4V8JGjwM="
+  "org/jets3t#parent/0.9.7": {
+   "pom": "sha256-zzIKyr3K7B+xn6ipspnPW+fL86GompyLXuWPVzjYQn4="
   },
-  "org/jetbrains/pty4j#pty4j/0.12.35": {
-   "jar": "sha256-XMlLTyWRkTerRDwdticVB9pZlESLGELOBynZBsFImwA=",
-   "module": "sha256-CfCYdYzRcrVP+iFYFC9pMi+ehIX7HnP7SaG1tBz9Fd4=",
-   "pom": "sha256-rLLO0RQLfMjrcTjsCWBMqoQScunRA1ARQXKXkpjDauw="
+  "org/jline#jline-parent/3.9.0": {
+   "pom": "sha256-swI9oCYt9lEm2Nt5BMNExeenRSYhc8dxZwIFa5rIsRk="
+  },
+  "org/jline#jline/3.9.0": {
+   "jar": "sha256-0rmG/RXQXguQD6undsHem03EpPzf6qEqirj7KykO1Sc=",
+   "pom": "sha256-h5JOaI6YkthgfwCDUHmQoaPs+6KBEewDSfuIAKBf3Y0="
   },
   "org/jmdns#jmdns/3.5.5": {
    "jar": "sha256-iUyFKyYAHjuxrQ9pFec3BqpZBjftXXMbZSoUYYZQRzc=",
    "pom": "sha256-bQIQbpkKWGMuq2ujjSce09Gei6OubT8uM113G2FW8hY="
   },
+  "org/jspecify#jspecify/1.0.0": {
+   "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
+   "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
+   "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
+  },
   "org/junit#junit-bom/5.10.0": {
    "module": "sha256-6z7mEnYIAQaUqJgFbnQH0RcpYAOrpfXbgB30MLmIf88=",
    "pom": "sha256-4AbdiJT5/Ht1/DK7Ev5e2L5lZn1bRU+Z4uC4xbuNMLM="
   },
-  "org/junit#junit-bom/5.10.1": {
-   "module": "sha256-IbCvz//i7LN3D16wCuehn+rulOdx+jkYFzhQ2ueAZ7c=",
-   "pom": "sha256-IcSwKG9LIAaVd/9LIJeKhcEArIpGtvHIZy+6qzN7w/I="
-  },
   "org/junit#junit-bom/5.10.2": {
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
   },
-  "org/junit#junit-bom/5.11.0-M2": {
-   "module": "sha256-hkd6vPSQ1soFmqmXPLEI0ipQb0nRpVabsyzGy/Q8LM4=",
-   "pom": "sha256-Sj/8Sk7c/sLLXWGZInBqlAcWF5hXGTn4VN/ac+ThfMg="
+  "org/junit#junit-bom/5.11.4": {
+   "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
+   "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
+  },
+  "org/junit#junit-bom/5.13.1": {
+   "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
+   "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
+  },
+  "org/junit#junit-bom/5.13.2": {
+   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
+   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
+  },
+  "org/junit#junit-bom/5.13.4": {
+   "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
+   "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
+  },
+  "org/junit#junit-bom/5.14.1": {
+   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
+   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
+  },
+  "org/junit#junit-bom/5.7.1": {
+   "module": "sha256-mFTjiU1kskhSB+AEa8oHs9QtFp54L0+oyc4imnj67gQ=",
+   "pom": "sha256-C5sUo9YhBvr+jGinF7h7h60YaFiZRRt1PAT6QbaFd4Q="
+  },
+  "org/junit#junit-bom/5.9.0": {
+   "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
+   "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
   },
   "org/junit#junit-bom/5.9.1": {
    "module": "sha256-kCbBZWaQ+hRa117Og2dCEaoSrYkwqRsQfC9c3s4vGxw=",
@@ -1595,34 +2302,56 @@
    "module": "sha256-qxN7pajjLJsGa/kSahx23VYUtyS6XAsCVJdyten0zx8=",
    "pom": "sha256-LtB9ZYRRMfUzaoZHbJpAVrWdC1i5gVqzZ5uw82819wU="
   },
+  "org/junit/jupiter#junit-jupiter-api/5.14.1": {
+   "jar": "sha256-FvFvDDwe+XrbgwSEGUZp7ZaDtDTObzj+OgG9KQaubFk=",
+   "module": "sha256-HqGu5CCahEG/xHY0pqTWaNN/EHLJwk1y4znUcSjmHaI=",
+   "pom": "sha256-l4D8P9mTDQcs9gyFmJl286lLgBStYZGLdQqMiPG3THM="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/5.14.1": {
+   "jar": "sha256-30SqGNBc7RP6aDbKIUwiTK8//95N8g6c5936+1ydAvg=",
+   "module": "sha256-5atm8Uf7UmGRL5hwCi+EbAUqGumalvqK25oF+JzuajE=",
+   "pom": "sha256-tEleIOlqHWjoGA7m2QCdJ8QujM8zUr2X3QGe87VZGxw="
+  },
+  "org/junit/jupiter#junit-jupiter-params/5.14.1": {
+   "jar": "sha256-wHbjII28Ix0et+LZaVeMMUwWWPoaKcyPBEfIBPKTJ/o=",
+   "module": "sha256-/LLdLoK/0NxV5iKeEF6APkq0s7khNi7nbyMT0Lf2vUc=",
+   "pom": "sha256-UpQwRppD+ZAI/Em4+p8CjYa+aWvqubNt3rOqleGdBrY="
+  },
+  "org/junit/jupiter#junit-jupiter/5.14.1": {
+   "jar": "sha256-S7MGsRm8a4fIdNXOuqJajClWslSMsMakHop1a9HcYyc=",
+   "module": "sha256-aATtQZjfYJXpg3OSCieY4Xrh4JLqyLzHco1KjGuX3Ss=",
+   "pom": "sha256-JgudHCrOu1X3sOutbcSgD4JpT030o4DGgMLDt4clJmY="
+  },
+  "org/junit/platform#junit-platform-commons/1.14.1": {
+   "jar": "sha256-OaHyR6ujNGvgtORtuzwJAxwM/K0RHX2ZBHlbkX6MHHo=",
+   "module": "sha256-SuQSly6ZIp5QFsuYmrio5gGHRdA4kM7DfcBAr4f0dIA=",
+   "pom": "sha256-AFNyKBaiOCD49xkGajg8/6LbksfbUhEok8nEc790Bhg="
+  },
+  "org/junit/platform#junit-platform-engine/1.14.1": {
+   "jar": "sha256-qJMQ3WndmscDHbmZfcq5oUgVEvpUYHfkIZzvouKH68c=",
+   "module": "sha256-EyNTFL5HT0GAeK3pdyMBWxaR7uN25Ce+j4GfBUCV5CY=",
+   "pom": "sha256-REQYxkZ2Eo3MTsfMtmbIChg3cKXZ8eQ/gxD3kTwR3cA="
+  },
+  "org/junit/platform#junit-platform-launcher/1.14.1": {
+   "jar": "sha256-w6L9iZpsGZZGeIVFD4o5C/XKmaJGG1WJF+OjjXHqB7c=",
+   "module": "sha256-eI2j5KuAQTvLYylRt/cNtrhRrynQskIowFIcKue1cAI=",
+   "pom": "sha256-5AYKI9RxXTF6it+vKcZC1O+pgxhANROv0u7pklwAJYs="
+  },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
-  "org/mortbay/jetty#jetty-parent/7": {
-   "pom": "sha256-AXPY2/7SuKsqWza2CKnFCeoKP7tPrKZ85wZ2gMiVBmo="
-  },
-  "org/mortbay/jetty#jetty-util/6.1.14": {
-   "jar": "sha256-8mY5/R7P2Dpm+dilkyQvpavXW7R2TP2siLQHmpP+Mvk=",
-   "pom": "sha256-h1IR/PM+77cX+/94uqGmC+XJc/4gbP9HshlcUDN9hYQ="
-  },
-  "org/mortbay/jetty#jetty/6.1.14": {
-   "jar": "sha256-IwGVcKiM3lf3z572YuVvZssXnc9+KMvg0WKedk0Iw0M=",
-   "pom": "sha256-LYNk1QxMmFO2kNaGdQ5MnbRioQt/rfP0TpdOJJCtGRU="
+  "org/opentest4j#opentest4j/1.3.0": {
+   "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
+   "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
+   "pom": "sha256-m/fP/EEPPoNywlIleN+cpW2dQ72TfjCUhwbCMqlDs1U="
   },
-  "org/mortbay/jetty#jsp-2.1/6.1.14": {
-   "jar": "sha256-2VTa2Kpx8mmfNZAzPoybjY/B6ixZ12A1GTuP8q8F1j8=",
-   "pom": "sha256-OFFKit71HajPrD79tZosDfYiXBnUszHJy3bYeYXy+5Y="
+  "org/osgi#org.osgi.annotation.bundle/2.0.0": {
+   "jar": "sha256-uclUbsW+PrwuhbpJGRUK121kWUgFKC/IlRM6R9Jkp64=",
+   "pom": "sha256-i5z4pBKev1J48mNNNQnDcig5Ya0P3MhaJFuzXXoipcg="
   },
-  "org/mortbay/jetty#jsp-api-2.1/6.1.14": {
-   "jar": "sha256-2+YHBuGi8+PjeFsofXi1J7b0GqY37M2k48OEF2w1pAU=",
-   "pom": "sha256-jWdSNsVPkhg4bzacfuxMSLNHS7Kh1vT89VYzLyoyVwk="
-  },
-  "org/mortbay/jetty#project/6.1.14": {
-   "pom": "sha256-3LefygsrOTGr0/WwJYLF0jyeu9LnoN2Mk+/j0a0++l4="
-  },
-  "org/mortbay/jetty#servlet-api-2.5/6.1.14": {
-   "jar": "sha256-DtM+4wUYZqOmMxl2zfUJijau/RbsH6LYNusGfjfUbUc=",
-   "pom": "sha256-i3Fd2/c7vaY0TCI8E5hnWSLkF7o5ntPH+NepSVnA/4E="
+  "org/osgi#org.osgi.annotation.versioning/1.1.2": {
+   "jar": "sha256-9R8jXoDfj/vDDvG1V7bqOKaWYy1nVATsEX6VKXi4uGM=",
+   "pom": "sha256-sdMBKr/6K3/Eo9C67oeESUwHOYawANZVp4j6YXqqK8g="
   },
   "org/osgi#org.osgi.dto/1.0.0": {
    "jar": "sha256-y3Xzx+SOWjGjHfIuJoczRvW/ZZ4tyrI2ngMeSFDS/0M=",
@@ -1652,6 +2381,10 @@
    "jar": "sha256-0hLyvLRc++yQcxDXj1MNmJjeDM97B5Os8Ys4bwPH3jk=",
    "pom": "sha256-uPMUllLomdnRY/zyBKSD1Cq79OoT/+zI2aMyLIF84cI="
   },
+  "org/osgi#org.osgi.service.serviceloader/1.0.0": {
+   "jar": "sha256-j4ds4qmqTpWx8ZUpUCVRA+JIdCUFCmVPMoVEe6YBwVQ=",
+   "pom": "sha256-dVdRq2w3oaMa+1ueSllcDdLv0rUNcDshJVuCfFDtYVM="
+  },
   "org/osgi#org.osgi.util.function/1.2.0": {
    "jar": "sha256-IIgZx8cWkMFaa7ixh0dOf50BR5RraAGCpiufIirgFOw=",
    "pom": "sha256-9O3YQYEVfUNoGNRlZdSAN5wbBwAdXLEwtAZxlykRXqg="
@@ -1701,10 +2434,24 @@
    "jar": "sha256-0+9XXj5JeWeNwBvx3M5RAhSTtNEft/G+itmCh3wWocA=",
    "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
   },
+  "org/slf4j#slf4j-api/2.0.13": {
+   "jar": "sha256-58KkjoUVuh9J+mN9V7Ti9ZCz9b2XQHrGmcOqXvsSBKk=",
+   "pom": "sha256-UYBc/agMoqyCBBuQbZhl056YI+NYoO62I3nf7UdcFXE="
+  },
+  "org/slf4j#slf4j-api/2.0.16": {
+   "jar": "sha256-oSV43eG6AL2bgW04iguHmSjQC6s8g8JA9wE79BlsV5o=",
+   "pom": "sha256-saAPWxxNvmK4BdZdI5Eab3cGOInXyx6G/oOJ1hkEc/c="
+  },
   "org/slf4j#slf4j-api/2.0.9": {
    "jar": "sha256-CBiTDcjX3rtAMgRhFpHaWOSdQsULb/z9zgLa23w8K2w=",
    "pom": "sha256-nDplT50KoaNLMXjr5TqJx2eS4dgfwelznL6bFhBSM4U="
   },
+  "org/slf4j#slf4j-bom/2.0.13": {
+   "pom": "sha256-evJy16c44rmHY3kf/diWBA6L6ymKiP1gYhRAeXbNMQo="
+  },
+  "org/slf4j#slf4j-bom/2.0.16": {
+   "pom": "sha256-BWYEjsglzfKHWGIK9k2eFK44qc2HSN1vr6bfSkGUwnk="
+  },
   "org/slf4j#slf4j-bom/2.0.9": {
    "pom": "sha256-6u9FhIB9gSxqC2z4OdXkf1DHVDJ3GbnOCB4nHRXaYkM="
   },
@@ -1717,9 +2464,19 @@
   "org/slf4j#slf4j-parent/1.7.36": {
    "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
   },
+  "org/slf4j#slf4j-parent/2.0.13": {
+   "pom": "sha256-Z/rP1R8Gk1zqhWFaBHddcNgL/QOtDzdnA1H5IO0LtYo="
+  },
+  "org/slf4j#slf4j-parent/2.0.16": {
+   "pom": "sha256-CaC0zIFNcnRhbJsW1MD9mq8ezIEzNN5RMeVHJxsZguU="
+  },
   "org/slf4j#slf4j-parent/2.0.9": {
    "pom": "sha256-wwfwQkFB8cUArlzw04aOSGbLIZ7V45m2bFoHxh6iH9U="
   },
+  "org/slf4j#slf4j-reload4j/1.7.36": {
+   "jar": "sha256-rm/dXJVHiWEU1ex/p1A3M7fSiQVz04hvtUizEZxNP2c=",
+   "pom": "sha256-jBa9D2lAcIfYSNIJ37yTCxyPco2dG3fP3shguipG+yY="
+  },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
   },
@@ -1729,10 +2486,17 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/testng#testng/7.10.2": {
-   "jar": "sha256-Il/VZEfy5eQ52ztIOnnNnylPrZ81f4NSsS7mo0EeuxU=",
-   "module": "sha256-AOr53InkDueoM9nIgDjF3v94rH/DhNNyAsQlJwC46Bk=",
-   "pom": "sha256-1tUdZ4rUzT1bIoBmuguIZ3l28QrQNSH+MEM/JTJGFkc="
+  "org/springframework#spring-framework-bom/5.3.39": {
+   "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
+   "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
+  },
+  "org/testcontainers#testcontainers-bom/1.16.1": {
+   "pom": "sha256-UGG6hMmFNuWmtM4oD7zssA4zXzsExdSEYpFi/LRiR3g="
+  },
+  "org/testng#testng/7.11.0": {
+   "jar": "sha256-LtvmsiERhtj1Q5y6eZhpfM6INDLl8U4Glva1nQ1YWCs=",
+   "module": "sha256-K0EhPIPUoZMVc5aoxe/NT8DOSqG4W9FP75Zg/7wN3Zk=",
+   "pom": "sha256-TtQFbXY0nc63hEPEkRpAUyu3gG+HskFhnbX3E+1nEpM="
   },
   "org/threeten#threetenbp/1.6.8": {
    "jar": "sha256-5LHrPZDDilTH8zhP2pV+C1vwtBtAZypErosDy2yHzgY=",
@@ -1772,24 +2536,13 @@
    "jar": "sha256-JiAW3TpVnfh67745KATpv2IHh8kgTAq4Ui1MIx6mUJc=",
    "pom": "sha256-RnwtczAljAxt4ZrtKny/Bgo29MT1Jjf6wLNkMJqKpSA="
   },
-  "oro#oro/2.0.8": {
-   "jar": "sha256-4AzNrV3360P97kQjLvZGAr9jgHwtEzp76Dugn9Sa8m4=",
-   "pom": "sha256-mqnf6y6F4dXnkyyHFAaXzswrD63ZM9Z5/UIKLkODGoI="
-  },
-  "servletapi#servletapi/2.3": {
-   "pom": "sha256-e71KE8Qp8H1NGyGrY9K8XTKTdeXqk9KGvzNJ8RCs4C8="
-  },
-  "tomcat#jasper-compiler/5.5.12": {
-   "jar": "sha256-V2Z7FKEPkc7Y9uw4iBcIuJghH9D6ull8MS/R0cjGwKM=",
-   "pom": "sha256-eZ+lAPzpBrou6E+9mt409mN1p4oUgehMyuSgwdo+pWQ="
-  },
-  "tomcat#jasper-runtime/5.5.12": {
-   "jar": "sha256-EoqikuUM2Vbox7vakLfiINBECXdx7V1i671dNyU+vvQ=",
-   "pom": "sha256-Supxo2hAM7WFhsp6oMh6LOzgtN3LglNF8vOQz1lfYlA="
+  "org/xerial/snappy#snappy-java/1.1.10.4": {
+   "jar": "sha256-VbMMlOXEzC1LaXaRYJjQZ4qKbMdCf6jIdWIb2U5zGsg=",
+   "pom": "sha256-dqZw3uiX/AYQQT2nA115t264pOPC2ptn/nhM7WOFjM0="
   },
-  "xmlenc#xmlenc/0.52": {
-   "jar": "sha256-KCrhhfwv8n2ncUr5liiXwJz++vuIByIZxKL5xzYWwCY=",
-   "pom": "sha256-vSLwW83TfiJr9kJvIv73dI1y42TJ7xQAT3t7b4qC+EQ="
+  "org/yaml#snakeyaml/2.3": {
+   "jar": "sha256-Y6dv5mtlI2C9TCwQfm8CWNqn1LtJIAi6jCb80jD/kUY=",
+   "pom": "sha256-D1omWgYzGwBJ41K+MsoyLeGLF/PU27cGNdQNppLjWC8="
   },
   "xmlpull#xmlpull/1.1.3.1": {
    "jar": "sha256-NOCO5iEWBxy7acDtcNFaelsgjWJ5jFnyEgu4kpMky2M=",
@@ -1797,9 +2550,9 @@
   }
  },
  "https://repository.jboss.org/maven2/javax": {
-  "activation#activation/1.1.1": {
-   "jar": "sha256-rkdRIOn82ZtLALODKb1hzcXrdU7uA/5mwB9Q4TdyT5k=",
-   "pom": "sha256-D8ky5fICygzkukU/sdrMUoxhi76//h4igSYUrbcaU5Q="
+  "activation#activation/1.1": {
+   "jar": "sha256-KIHHnJ1u8BxY5ivuoT6dGsi4uqFvL8GYrW5ndt79zdM=",
+   "pom": "sha256-1JDlQKEVBLnXFxixyF/vez3mgCNhKQgkU5sHbVj6qKA="
   },
   "xml#jaxrpc-api/1.1": {
    "jar": "sha256-dF1OFvbzNlIC5VR4D9AFyri/XMDyjjceeAkw24pc9Yc=",
diff --git a/pkgs/by-name/mu/mucommander/package.nix b/pkgs/by-name/mu/mucommander/package.nix
index 71995d53328d..4bb8a59e9bbd 100644
--- a/pkgs/by-name/mu/mucommander/package.nix
+++ b/pkgs/by-name/mu/mucommander/package.nix
@@ -13,20 +13,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mucommander";
-  version = "1.5.2-1";
+  version = "1.6.2-1";
 
   src = fetchFromGitHub {
     owner = "mucommander";
     repo = "mucommander";
     rev = finalAttrs.version;
-    sha256 = "sha256-J1paBXlAGe2eKMg4wvaXTzMIiSMFIJ1XIAaKrfOwQLc=";
+    sha256 = "sha256-G57bcG/W0vcnanNMxbDc70X6Tdbd+cPk2M8QmU7pjnI=";
   };
 
   postPatch = ''
     # there is no .git anyway
     substituteInPlace build.gradle \
-      --replace "git = grgit.open(dir: project.rootDir)" "" \
-      --replace "revision = git.head().id" "revision = '${finalAttrs.version}'"
+      --replace-fail "git = grgit.open(dir: project.rootDir)" "git = null" \
+      --replace-fail "git.head().id.substring(0, 7)" "'${finalAttrs.version}'"
   '';
 
   nativeBuildInputs = [
