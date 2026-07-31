From: "barrelful" <unvaguely_lay@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Fri, 31 Jul 2026 17:30:49 +0000
Message-ID: <547840.patch.b20aed4279d8@nixpkgs.nixlore.dev>
In-Reply-To: <547840@nixpkgs.nixlore.dev>
References: <547840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547840/commits/b20aed4279d8f2b9cd7e5b1e54eefa0ea68c9cc4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, GPT-5.6 Sol

Co-authored-by: Toma <62384384+TomaSajt@users.noreply.github.com>
(cherry picked from commit da1cbfb3861d192eeef075aa8d121991d2f37f5d)
---
 pkgs/by-name/st/stirling-pdf/deps.json        | 1389 ++++++++---------
 .../st/stirling-pdf/fix-cargo-lock.patch      |   33 -
 pkgs/by-name/st/stirling-pdf/package.nix      |   77 +-
 .../skip-sandbox-incompatible-tests.patch     |   26 +
 4 files changed, 722 insertions(+), 803 deletions(-)
 delete mode 100644 pkgs/by-name/st/stirling-pdf/fix-cargo-lock.patch
 create mode 100644 pkgs/by-name/st/stirling-pdf/skip-sandbox-incompatible-tests.patch

diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
index 047791732301..148482db4c2e 100644
--- a/pkgs/by-name/st/stirling-pdf/deps.json
+++ b/pkgs/by-name/st/stirling-pdf/deps.json
@@ -1,100 +1,6 @@
 {
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
- "https://build.shibboleth.net/maven/releases": {
-  "net/shibboleth#parent/11.3.5": {
-   "pom": "sha256-eiTicASF7qCHNw8dym/gKR14k9OMEaq/6Xd4T9k7gIw="
-  },
-  "net/shibboleth#parent/17.1.6": {
-   "pom": "sha256-aNv/XNcQQnaE2RkPqDD+f6Qeh4bw3L4KnFCJ4eOHw8g="
-  },
-  "net/shibboleth#shib-networking/9.1.6": {
-   "jar": "sha256-Ww5GLaPgvmLBGQR4SLTo5a8OJfXjCby05QaTioYzj74=",
-   "pom": "sha256-8FG81s/DfZGF1YpnTOh5iZ2doFWhbbPBLJqsHK6C2oU="
-  },
-  "net/shibboleth#shib-security/9.1.6": {
-   "jar": "sha256-kOubnfH+6FFByJ+2YsT6oP4h3YYpT36OFmq4mPasZ9A=",
-   "pom": "sha256-Dr66teDUxKCJjrIIgYn8noqlTCVVamzF+QDmoPWEeOE="
-  },
-  "net/shibboleth#shib-shared-parent/9.1.6": {
-   "pom": "sha256-j4sB3+mRMM0/QoznqI6NOrx3sqxXVUrdc8b16RMcpWg="
-  },
-  "net/shibboleth#shib-support/9.1.6": {
-   "jar": "sha256-xlSJQYwyKJxfp6f+sa2NUHXk4K0U/RcLlZ61krU/BVo=",
-   "pom": "sha256-riBk/pidZt1CAKUWtTE5YzWAT+16mEIWTwpdDVSf7PU="
-  },
-  "net/shibboleth#shib-velocity/9.1.6": {
-   "jar": "sha256-mVU61oIHyVUhkSilUh3Oxi1HbaVlCao6VIpmI0AtdhU=",
-   "pom": "sha256-8UOidJfxQAGbjkNG+XagOfJISPIJFrwzHNj15ygbo4Q="
-  },
-  "org/opensaml#opensaml-bom/4.3.0": {
-   "pom": "sha256-TfzHzZaiZFxuKN+fFm8OWysaRKoQmzEAzbDuF+AeAtI="
-  },
-  "org/opensaml#opensaml-core-api/5.1.6": {
-   "jar": "sha256-NY2Z8rkgSj9EplQqKhGzzoCTKLq3xveKjQnpk7W2EjI=",
-   "pom": "sha256-KLydV1CtSAjvRiPnua7lbNwvXWbYbSxsSfB7X3nt1hg="
-  },
-  "org/opensaml#opensaml-core-impl/5.1.6": {
-   "jar": "sha256-p9Py9PeDT6qobb8jK9uLX3/bdjOwaqiWInmWicl+rPw=",
-   "pom": "sha256-lDTcZGlRP9OnrTuvPCOxCk0DUjg1YHhLR6OcPGHUt+0="
-  },
-  "org/opensaml#opensaml-messaging-api/5.1.6": {
-   "jar": "sha256-O4XvHBaRIIm85hCbzXBxJASSFmTzI+ODrO7A7AeXly4=",
-   "pom": "sha256-A7jojHwsel7XGAp7fbM3FXZ9I85amClvWzjZ26meNd4="
-  },
-  "org/opensaml#opensaml-parent/4.3.0": {
-   "pom": "sha256-Xp2y8tw5OINadvUzSZfXnIeBURyLaMH232s4QwaQAxk="
-  },
-  "org/opensaml#opensaml-parent/5.1.6": {
-   "pom": "sha256-1k/F9INWa1g1+d2UHHFgbJftsIKD3OI7Cn+ezOQxV9Q="
-  },
-  "org/opensaml#opensaml-profile-api/5.1.6": {
-   "jar": "sha256-dur3E8hULBZJZYzwDkXs08GYEvJmy9swbarhG/b2o+c=",
-   "pom": "sha256-b6x+EVSFJyNYQzzZ0a4vY9UbjQMZokb7lIdmlK+wI8s="
-  },
-  "org/opensaml#opensaml-saml-api/4.3.0": {
-   "pom": "sha256-hrUKkkxqSM1wzsy+3khWt4PS+uJUWQkK///VY860nV8="
-  },
-  "org/opensaml#opensaml-saml-api/5.1.6": {
-   "jar": "sha256-lPBZ8oagnmdj2wpGOLETOH8dxBBHynrR+jdALZhWtO4=",
-   "pom": "sha256-AJuIQlzZcbavF4SqEBYuuyd6/4vkGOHvFrldSKfmP8A="
-  },
-  "org/opensaml#opensaml-saml-impl/4.3.0": {
-   "pom": "sha256-xXkdPjmSgcUM688VsRD0di1o8N4t7N8toHpQb21PndE="
-  },
-  "org/opensaml#opensaml-saml-impl/5.1.6": {
-   "jar": "sha256-z1cqxCYb97Jgnjb87IAC3CUTeu+za35FCcHuInLzc30=",
-   "pom": "sha256-WsNwzuck0q/9QTgSZvNJNryeS/V7zz4nwnjXAHeXO2I="
-  },
-  "org/opensaml#opensaml-security-api/5.1.6": {
-   "jar": "sha256-WRp/0A2Ob8OwRYYQkSGtWiqlo3DeQb/L4hcMIKTxfzY=",
-   "pom": "sha256-p2+jySSXit4I2+HjqLPX5G32LBAKcx4nUMFmQ3R+ms4="
-  },
-  "org/opensaml#opensaml-security-impl/5.1.6": {
-   "jar": "sha256-PTI7fOq8+MvAPgVR0MB3+7S5r6aHTf6ZiJjot1Yf+So=",
-   "pom": "sha256-75bpXyDyXyq0m1nzuqJttMLGmcbhTseg5uXzvHNj/l4="
-  },
-  "org/opensaml#opensaml-soap-api/5.1.6": {
-   "jar": "sha256-iTZQK4KevjruTlhjxY7DoavTKO7boRJi0bU8lpsSesY=",
-   "pom": "sha256-NaUOG8SvqQxiuE4udAql31PegaRljeAAn7fw6kS9rO4="
-  },
-  "org/opensaml#opensaml-soap-impl/5.1.6": {
-   "jar": "sha256-viV1dvA/lhUtX99P6K+t2ynpYvQMaZ8DpVUhcZpob+Q=",
-   "pom": "sha256-tehuGTUBL8IZH3u5DYz4Ru+5zIIFMXCOMhru3UDcnwY="
-  },
-  "org/opensaml#opensaml-storage-api/5.1.6": {
-   "jar": "sha256-WDucdSqeGVk3+i63zjXTEz1VASr1pSgyIDUykUpoxYs=",
-   "pom": "sha256-bkxutjl4NC28TWCfXT1zugOS4RJtI7bcgt9KNkzrZhw="
-  },
-  "org/opensaml#opensaml-xmlsec-api/5.1.6": {
-   "jar": "sha256-5Z62Vb0/a/+MFQp4GAB2YkU0mqD6syywRl59IgP6+GE=",
-   "pom": "sha256-0tHFYo4LMh7YT7sFOv/lBApMy8jydZ+/MFRyN4tmc3U="
-  },
-  "org/opensaml#opensaml-xmlsec-impl/5.1.6": {
-   "jar": "sha256-emdGM8hYG1nGzp4U7Y2W6y1wxW03rU2hSSV5v1dlK4A=",
-   "pom": "sha256-bmywWOHZroZQYymviIzY232xu6QG1vKh9du234BARyg="
-  }
- },
  "https://plugins.gradle.org/m2": {
   "com/diffplug/durian#durian-collect/1.2.0": {
    "jar": "sha256-sZTAuIAhzBFsIcHcdvScLB/hda9by3TIume527+aSMw=",
@@ -113,23 +19,23 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.4.0": {
-   "pom": "sha256-qJGqi+ZCZ2IVBb6uY6jeAqGACX3PO/wnBZ38b510pEA="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.5.0": {
+   "pom": "sha256-e2OlaOqqqJg6bI53vUe5HCKHVsx6edJi7MYPWh8zzo0="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.5.0": {
-   "jar": "sha256-dU+ATAnfouuNU5YzEdK+aPG0pWIQEdy1UNcC6tKGUdk=",
-   "module": "sha256-Bf7t0gVQynxXCeUc7zgpPFADpcx/qrdU6dusW3Vd4KU=",
-   "pom": "sha256-UPJN+KOGtZ48rS2ylhjHOYgEgZAQYENCsX5jxubdPGU="
+  "com/diffplug/spotless#spotless-lib-extra/4.6.0": {
+   "jar": "sha256-ho9O9vCcjdbpdvX44TqUWErLPPMgu58JT2ZRDfW2A+w=",
+   "module": "sha256-zSUBCqIo+uAURznndwg1mj9svO4W91h7z4UjT91DX38=",
+   "pom": "sha256-MoY2uafCJbYxl8Dm3IfYIftzgINJwFpMY/Ho6hc57SA="
   },
-  "com/diffplug/spotless#spotless-lib/4.5.0": {
-   "jar": "sha256-mM2f5ktjmNp6kPL9kG7wq8Gg5tZvUZ/mrwilhde7bak=",
-   "module": "sha256-AlNtIagrdaWmOaPNQWCgg5oanDXy3EwP9FJBtHafXTU=",
-   "pom": "sha256-SvSliKd1rChPrVC/EUkkZwAE9rgKCSkT9QSOb9Gj2fI="
+  "com/diffplug/spotless#spotless-lib/4.6.0": {
+   "jar": "sha256-UL64DqEpIJgmO7gBW1WGRFKi0IB1gxHbQyFkzlCdDYs=",
+   "module": "sha256-iusnUGPKZwJTfK48GExNmqX+6f7KhPcShH1ViplbysA=",
+   "pom": "sha256-D+1Hx5JmvvntudPgpkKUiV6Gb2fyzSPDtpBSb8k87AI="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.4.0": {
-   "jar": "sha256-oHy1L8S4IhcWeW63AyMQakSjMZ7Itk5ugFb+gn+UOLo=",
-   "module": "sha256-lQhXXODePA1p+l+xrTWo2/iQKuoQVe/E0328FjyHMmc=",
-   "pom": "sha256-d0glMskp8EZGF/iXUT/CJNeuMlFeNIKaPO3F5WlH59s="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.5.0": {
+   "jar": "sha256-RsI5vj2fEDna/l4Z37FtRiP8M7N+wMBCHdNWqoEev/8=",
+   "module": "sha256-E03bo8ZkJZ7YRKVSshsxtkd2hbC32Tmbzti4BxA04FE=",
+   "pom": "sha256-5KopOyPFsV9svw4Bzh418mS6DGHEOsRlepQ4eLsSthQ="
   },
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
@@ -207,9 +113,9 @@
   "commons-codec#commons-codec/1.17.1": {
    "pom": "sha256-f6DbTYFQ2vkylYuK6onuJKu00Y4jFqXeU1J4/BMVEqA="
   },
-  "commons-codec#commons-codec/1.20.0": {
-   "jar": "sha256-avZllfn2p7tYzmZRjWiI1AtUfDZtImLwZnbu4ZUo/2Y=",
-   "pom": "sha256-r/ZFxYzUGsUYTZds6O443laU2Zq4dk1u5/FPcOrV+Ys="
+  "commons-codec#commons-codec/1.21.0": {
+   "jar": "sha256-TahRy2q/uYv+nrd8Xl/Ef1QU+ii5TiG3/ZpkZwXcFn8=",
+   "pom": "sha256-sjBBa6b1v534/Lbn9KbCa4+w/oXONx0T1YRu03aDCbc="
   },
   "commons-io#commons-io/2.16.1": {
    "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
@@ -290,6 +196,9 @@
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
+  "org/apache#apache/37": {
+   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
+  },
   "org/apache/commons#commons-compress/1.27.1": {
    "pom": "sha256-34zBqDh9TOhCNjtyCf3G0135djg5/T/KtVig+D+dhBw="
   },
@@ -325,12 +234,12 @@
   "org/apache/commons#commons-parent/85": {
    "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
-  "org/apache/commons#commons-parent/91": {
-   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
-  },
   "org/apache/commons#commons-parent/92": {
    "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
+  "org/apache/commons#commons-parent/96": {
+   "pom": "sha256-LNMom0TvpTBS2c2vPwVUSDOlIKaC+cf/1AOgC7sVf5o="
+  },
   "org/apache/httpcomponents#httpcomponents-parent/13": {
    "pom": "sha256-5Ch4ZwNYVsc3QgNo3VhuXlfnAgmBNYQM89c+nINj17M="
   },
@@ -370,12 +279,12 @@
    "jar": "sha256-gs86Kvdmw7yHT202ufIKi5mo8Jdi3HduiiJ6Rdjaqvs=",
    "pom": "sha256-yHzwb1qsRlY4Dx1EGyRZ++Bm7IErKUab0LP8uLsgV0o="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.5.0.202512021534-r": {
-   "pom": "sha256-fjiAaoU2kaSdsW6sg2/mtiYnaUOxCLZ3VKPVx0D7vA4="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.6.0.202603022253-r": {
+   "pom": "sha256-Gyfwh66N5oI7rDQ3iMszFe/S5dKaEXZm/nWj/WVGwpc="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.5.0.202512021534-r": {
-   "jar": "sha256-FZe8eKjYwBFpdtRqlIcqLMKGVnDrpNsLn1GBGzSTbXI=",
-   "pom": "sha256-bJVN/BDxwwG9uiXT1jCfd0eYBDY891VuUei7NxRVXGQ="
+  "org/eclipse/jgit#org.eclipse.jgit/7.6.0.202603022253-r": {
+   "jar": "sha256-oZv0QZBRZ7Oual3VjxlUq/skOt1CDjggcF3VvePjVgM=",
+   "pom": "sha256-juyILa3+FAIv6OGJcofDRVCyfUhhaZGs3vBHcPJkJoo="
   },
   "org/eclipse/platform#org.eclipse.osgi/3.24.100": {
    "jar": "sha256-0g+JIDBZb7wsJdoArNvSdQ93zv1oE2wzo+J5uJSYZ6g=",
@@ -474,6 +383,10 @@
    "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
    "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
   },
+  "org/junit#junit-bom/5.14.2": {
+   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
+   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
+  },
   "org/junit#junit-bom/5.9.3": {
    "module": "sha256-tAH9JZAeWCpSSqU0PEs54ovFbiSWHBBpvytLv87ka5M=",
    "pom": "sha256-TQMpzZ5y8kIOXKFXJMv+b/puX9KIg2FRYnEZD9w0Ltc="
@@ -584,6 +497,13 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
+  "args4j#args4j-site/2.0.28": {
+   "pom": "sha256-eeFR+5OfbJyNj5rlnlsOeoYt1aaZtNSVRwTnziXU+sg="
+  },
+  "args4j#args4j/2.0.28": {
+   "jar": "sha256-EbAppgLnh+K8COs7d+2hpPXosmPSLjxdYiDNXFHzCxg=",
+   "pom": "sha256-H4Ick2YLf6VzaSwwXKlwkuq2R87+zPyz9UdxEXw3N9M="
+  },
   "biz/aQute/bnd#biz.aQute.bnd.annotation/7.1.0": {
    "jar": "sha256-9pwt46aVwRPRJayAU8kqaAo86dAuolhFCVzy1GJqdmM=",
    "pom": "sha256-WCLfSRg9+SK6Wa53Oi2Mzrhq4eIPQfGYcxMd0YJJT3o="
@@ -603,9 +523,17 @@
    "jar": "sha256-j3AzxXm5n6DZ1t3LlEiHW15LV3w1AAInjORpl9Z4tzc=",
    "pom": "sha256-cZEYGCECwlM+kqL2fANRAmTmFgVxpzishj51cSQXMj0="
   },
-  "com/bucket4j#bucket4j_jdk17-core/8.18.0": {
-   "jar": "sha256-DOjQqUKkmM6iYAb3Sub9G+1pUnJg3TuJeN8Z/haia4U=",
-   "pom": "sha256-ZIEK/GLmDET5YYHtnXSjAVA0QMX+y9WWtBfd+U16nUE="
+  "com/bucket4j#bucket4j_jdk17-core/8.19.0": {
+   "jar": "sha256-YDiFZjeZ4gP34XOUMV/b3FhP4CFkNhTYo0tJtT5hjHQ=",
+   "pom": "sha256-8bhzDzG0shjjzcw6BmW3cluLCZQBgDE/qA/2YFvhrfg="
+  },
+  "com/bucket4j#bucket4j_jdk17-lettuce/8.19.0": {
+   "jar": "sha256-rU+7Ydrh+s0ECwZLwu9Qi+couKChs5vWdHv1LfDXjQc=",
+   "pom": "sha256-D2F0M8DDGryFWq7+vjSluP1nrX566sjtj+KHcWp7nUQ="
+  },
+  "com/bucket4j#bucket4j_jdk17-redis-common/8.19.0": {
+   "jar": "sha256-p+og8gDLIpCZrc8+gMQlj5HvYrob9aTK9WUTmb8VrZQ=",
+   "pom": "sha256-4Tnf8308Ekal3WZiW/L8JIO+lRdvcLHWHZuMRc+ATDQ="
   },
   "com/coveo#saml-client/5.0.0": {
    "jar": "sha256-cgI4UPOCtJ2FbfvKbBKym87l6gmJQEQleG4UbkuUXIo=",
@@ -640,9 +568,6 @@
   "com/fasterxml/jackson#jackson-bom/2.19.1": {
    "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.1": {
-   "pom": "sha256-jXx43eEPTQjnKWzvCEzzC3etzqejbiPRUgeT/exj/yg="
-  },
   "com/fasterxml/jackson#jackson-bom/2.21.2": {
    "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
   },
@@ -715,6 +640,33 @@
    "module": "sha256-jZo7mA6b1wQS7jObJFYxNhezuK4uhon5s8vwZAzVjzw=",
    "pom": "sha256-n3BPkIN5e099DB1chV00zSaNVEzwa0KD1c5CiKz8nuA="
   },
+  "com/github/docker-java#docker-java-api/3.4.2": {
+   "jar": "sha256-Z4nWj5WQTPJ0pkEP38xVMJdryUGXyFaQlFm7jGTbVXs=",
+   "pom": "sha256-XZTShVo2NqawsyHOTQL846UhFZvMPxWqX3YJycwMYYA="
+  },
+  "com/github/docker-java#docker-java-api/3.7.1": {
+   "pom": "sha256-jTWG1wgOB4enISvtT2/hGlTVL5q+7KX4m+4gjGMIsWw="
+  },
+  "com/github/docker-java#docker-java-parent/3.4.2": {
+   "pom": "sha256-ZEWE+f5lQvtha3fA+RLb7zm7RYP0eX6uaAXxBymH72Y="
+  },
+  "com/github/docker-java#docker-java-parent/3.7.1": {
+   "pom": "sha256-eOZzQ04OGkuCWGOo/k1kF/SVr/3Oe00wjzd0RHpzsP8="
+  },
+  "com/github/docker-java#docker-java-transport-zerodep/3.4.2": {
+   "jar": "sha256-WCt3LgxS+p0kcQYX72EGVUZe3ZopMLDbdfyGZ9ao0Cs=",
+   "pom": "sha256-z5zk8OucYAWVt+iE+So/SvS3ZLR7ZKl96/TzSI0Uelw="
+  },
+  "com/github/docker-java#docker-java-transport-zerodep/3.7.1": {
+   "pom": "sha256-1y9psvQLp5HzsyyrTxZczBGDb/GBHQUzdRzy3MV0le0="
+  },
+  "com/github/docker-java#docker-java-transport/3.4.2": {
+   "jar": "sha256-vJmBIk/cLUcmVm/HI0cGAc6xQ3gmXIZbTCAxRqTjl2U=",
+   "pom": "sha256-eHHbIs6S2rk1Xaj35L1uI6BoEC54zvpACo2AQbi1zJc="
+  },
+  "com/github/docker-java#docker-java-transport/3.7.1": {
+   "pom": "sha256-O675mY7uojjvRDL+LOD/Dur5D+jToD/Qal4iSBS+SRY="
+  },
   "com/github/jai-imageio#jai-imageio-core/1.4.0": {
    "jar": "sha256-itPGjp7/+xCsh/+LxYmt9ksEpynFGUwHnv0GQ2B/1yo=",
    "pom": "sha256-Ac0LjPRGoe4kVuyeg8Q11gRH0G6fVJBMTm/sCPfO8qw="
@@ -743,10 +695,17 @@
   "com/google/code/gson#gson-parent/2.13.2": {
    "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
   },
+  "com/google/code/gson#gson-parent/2.14.0": {
+   "pom": "sha256-grD2aUxXWKuLsH4FYwII1Q9YnUteBP0KBG1Zzfe6PR0="
+  },
   "com/google/code/gson#gson/2.13.2": {
    "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
    "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
   },
+  "com/google/code/gson#gson/2.14.0": {
+   "jar": "sha256-LL0Rm/GWHCh4gxCWPcgLpl9Yze7B3ROci9sSQPqiw28=",
+   "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
+  },
   "com/google/errorprone#error_prone_annotations/2.41.0": {
    "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
   },
@@ -754,12 +713,19 @@
    "jar": "sha256-U2S8byLnLpgZXkBqWNO6HAn/oR3qBylZLLhw3C3kBW0=",
    "pom": "sha256-2AyImkpvcR9pRfvueeBewkexeKVn6dWr9Y6ybr8KB1I="
   },
+  "com/google/errorprone#error_prone_annotations/2.48.0": {
+   "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
+   "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
+  },
   "com/google/errorprone#error_prone_parent/2.41.0": {
    "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
   },
   "com/google/errorprone#error_prone_parent/2.47.0": {
    "pom": "sha256-I2ipkMemMJXh0NREWdWkCS8Osx+FYr0SzfDhyHe2poU="
   },
+  "com/google/errorprone#error_prone_parent/2.48.0": {
+   "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
+  },
   "com/google/guava#failureaccess/1.0.3": {
    "jar": "sha256-y/w5BrGbj1XdfP1t/gqkUy6DQlDX8IC9jSEaPiRrWcs=",
    "pom": "sha256-xUvv839tQtQ+FHItVKUiya1R75f8W3knfmKj6/iC87s="
@@ -888,6 +854,36 @@
    "module": "sha256-yEQahybbGk+dTzngaOu0LfalnWR+MqnGHBW1OQ7VklI=",
    "pom": "sha256-CPvpfh4ugVoUyvFv9ayHCFEb713ec51gwHE5UYdtomM="
   },
+  "com/stirling#jpdfium-natives-darwin-arm64/1.0.2": {
+   "jar": "sha256-Jy3uCtUMP9v7CnP0Ax223rRCMG5uxUHpl4JcOR+c4WY=",
+   "module": "sha256-x1gci7X676q26K4oKG1P/1THjPVo8ofwT/c2Zxb5OkY=",
+   "pom": "sha256-4BlPDsF6qNpIsPt1sGe3PDoDXeTNPIR/KJ2nZKVdtlQ="
+  },
+  "com/stirling#jpdfium-natives-darwin-x64/1.0.2": {
+   "jar": "sha256-MOknHnAXXSuX9EicEI02bxeD0CZ7u5RD4uPfuMUa7JQ=",
+   "module": "sha256-ftSn7FE43X1Daf5S3JtKdV5Z284/wIVayo5dXlOVH0g=",
+   "pom": "sha256-Niue51BiUHVNrKTOWoYlX5JvR2KVkSrZK09LlfkDrv4="
+  },
+  "com/stirling#jpdfium-natives-linux-arm64/1.0.2": {
+   "jar": "sha256-PyV9SSpu26fjnBVSjWPk7ZdeqNd+w84to80fyB6RJJQ=",
+   "module": "sha256-PehWG6orSRJ/x/TMaTH7E0nSclIQFc5apD6Tzg1rtPk=",
+   "pom": "sha256-vkeoUt2Ol7DbFPuRqA3bfv3RHhmefEQctCfnBGu0PiM="
+  },
+  "com/stirling#jpdfium-natives-linux-x64/1.0.2": {
+   "jar": "sha256-SL8w09JO+B07MMq0/I9zNf11YcoiyIHOzVw+bkOa2fY=",
+   "module": "sha256-8mm3odjyo8gozfNk8YaFBGP17Wggr1QfY89zoIa6REE=",
+   "pom": "sha256-0YRWllBTpznT+9RfdlyseRMezCs3JxtEEWHkNMCSTLg="
+  },
+  "com/stirling#jpdfium-natives-windows-x64/1.0.2": {
+   "jar": "sha256-x+zlqBIhD+qUBFbYNQIYiSsDgKLYZFoObz8h5QaYbv8=",
+   "module": "sha256-B8lrv5noknHeZGIO2spu4fDzJ+KD7MpQSGuz5jW/BEo=",
+   "pom": "sha256-h5aXa6biCbWGtWe+Z7sbOBVU8fjfDshdBusdpvPoiOw="
+  },
+  "com/stirling#jpdfium/1.0.2": {
+   "jar": "sha256-m5vQo+K1whZs+3LV8etFnT047pTIayWhCB98lZ636+Y=",
+   "module": "sha256-iLo6iB9ancv1mXJFZ1oNBMRwZrx5vDEcmCGFm+Ti07U=",
+   "pom": "sha256-d6xFgvn13+/ancvKfseKA+cDSckKlHXYmI6bNNbv0KU="
+  },
   "com/sun/activation#all/1.2.0": {
    "pom": "sha256-HYUY46x1MqEE5Pe+d97zfJguUwcjxr2z1ncIzOKwwsQ="
   },
@@ -945,6 +941,26 @@
   "com/sun/xml/bind/mvn#jaxb-txw-parent/4.0.6": {
    "pom": "sha256-ObTY7GM3l0Di+zGP13zuOG65h8IzTW5famTs5hTDj+M="
   },
+  "com/tngtech/archunit#archunit-junit5-api/1.4.2": {
+   "jar": "sha256-1RVEzEjhycgFZw2jh24ouysH6QmE9eST0VsGHRHbtx4=",
+   "pom": "sha256-w20V+8fAQOsZfozhjET4d4xd7IzoUuXAL0lbJITq7W0="
+  },
+  "com/tngtech/archunit#archunit-junit5-engine-api/1.4.2": {
+   "jar": "sha256-erpADbEkEysUKjh+3Sok5E79wUtMo7KpGBUsV3DRaf0=",
+   "pom": "sha256-0gzTmpWUeisN5vVPluY2q4E3kXB7y1sPvCnKLavXc5g="
+  },
+  "com/tngtech/archunit#archunit-junit5-engine/1.4.2": {
+   "jar": "sha256-lk99cEJhWtj3rESdF0KFrPwvuq9ccG337eeDf7fOKEU=",
+   "pom": "sha256-vTs/jEXOt4bLLTU3J35QiAsjgEux0K9VBeOgxZKE94U="
+  },
+  "com/tngtech/archunit#archunit-junit5/1.4.2": {
+   "jar": "sha256-zSZB30HHBZ4h1GMcB8C6KEkVphhrhn9MAHXVa+Q8nkw=",
+   "pom": "sha256-Ivkt37EdweOiUrNRvjP4gYWvw4koGsFQE5ZN2PL/QGk="
+  },
+  "com/tngtech/archunit#archunit/1.4.2": {
+   "jar": "sha256-bYrfaaPxCevhs5V2T+sH+Rnp4OKrXi6hQdLmJRun0X8=",
+   "pom": "sha256-BWGCmFRShtaX+m0Gb2Wuv/f2jo7IjL8sPn13zhjyZjY="
+  },
   "com/twelvemonkeys#twelvemonkeys/3.13.1": {
    "pom": "sha256-MY7BaWEIe8rvIqNKm9IZSFShQGs9OQ2Cx0m91y4lyVg="
   },
@@ -1120,9 +1136,12 @@
   "commons-io#commons-io/2.19.0": {
    "pom": "sha256-VCt6UC7WGVDRuDEStRsWF9NAfjpN9atWqY12Dg+MWVA="
   },
-  "commons-io#commons-io/2.21.0": {
-   "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
-   "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
+  "commons-io#commons-io/2.20.0": {
+   "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
+  },
+  "commons-io#commons-io/2.22.0": {
+   "jar": "sha256-K5p7H3JvuGIW29LIMh6r4CIdvVsb6BwY4ctTgRsQR1g=",
+   "pom": "sha256-ZCXOwOp2ADXvp3J33oX4n6bb7RR6s92VuNLLxVNArM8="
   },
   "commons-logging#commons-logging/1.3.6": {
    "jar": "sha256-+OrYlDQBCB3qCqgktbG6QKDk7Sl6VyoPAiWBUKC2I1c=",
@@ -1175,64 +1194,112 @@
   "io/jsonwebtoken#jjwt-root/0.13.0": {
    "pom": "sha256-1RQ/LH01XhRXBmg0cgHHGj4f7m0dqRFfhr0RfdfWSWo="
   },
+  "io/lettuce#lettuce-core/6.8.2.RELEASE": {
+   "jar": "sha256-QKVQddXyb9sgQGOjPnSzbcBK3EhD/+wkWNzdwVCp/QE=",
+   "pom": "sha256-YpaLrHKRkLgnfIX/F/2of+rZbP4n2M3llnKzG71Ej5M="
+  },
   "io/micrometer#micrometer-bom/1.16.4": {
    "pom": "sha256-MzctnkRE2kislUebqJKUK21O/ftHKZNcPV11MjfJfck="
   },
   "io/micrometer#micrometer-bom/1.16.5": {
    "pom": "sha256-PmDAwxRRYkpywnRzAZIrk4dCr5WCa9P2W/MySYjQJjw="
   },
-  "io/micrometer#micrometer-commons/1.16.4": {
-   "jar": "sha256-0TMHhAqAeKvtxZeRaMC+eHfS26TH22wBZlvkV1cSE8Q=",
-   "pom": "sha256-EnHQPB8vu6En0qwu1oAu7iH3WaQAIfdijTcu8RAZ+KI="
-  },
   "io/micrometer#micrometer-commons/1.16.5": {
    "jar": "sha256-sMyMYgRT73HiLWxOxcSWzBEvlktOgmufhxgvyXUSyPk=",
    "pom": "sha256-8LaEiLA1apDXrD48txBQGGez+mPrEtV41VdxhkifQpA="
   },
-  "io/micrometer#micrometer-core/1.16.4": {
-   "jar": "sha256-x+YAjw/IcLlBKKEhyg5Sd84krJtBZB6KOrtMJTmZSZU=",
-   "pom": "sha256-dMTyHtgq/dvWhPa7hi3E5pS8Xwyo1dJac0J/NnIfGUs="
-  },
   "io/micrometer#micrometer-core/1.16.5": {
    "jar": "sha256-KQgiLS7tlBHQ0qejclAmzW2Kj3o/6rcAl0YAmBAkgWQ=",
    "pom": "sha256-CI1/TDLQIbD4Pma/bfeo3wGVMrqllMicTuGsnH3uxzM="
   },
-  "io/micrometer#micrometer-jakarta9/1.16.4": {
-   "jar": "sha256-nqCbWaYiepO0NzazO+FAipA4BR4PPkFXTc+WsDQT30A=",
-   "pom": "sha256-OR76IHoYTylbx0VAK9jyA8PR+fcNPQSAlSqP1uxotqI="
-  },
   "io/micrometer#micrometer-jakarta9/1.16.5": {
    "jar": "sha256-9A4H3qEPSQXPMhvZ5xmoeyiEk8uxDAwKG65xlLWZatQ=",
    "pom": "sha256-+cHTYpRF9jjEvepkK1Vx1qQ3tiSXpU0LOfndO+pqZ3s="
   },
-  "io/micrometer#micrometer-observation/1.16.4": {
-   "jar": "sha256-3UEMakIlcxo0ZuVrgf8JfRTNCS28m5c4T9lv7sHMNq8=",
-   "pom": "sha256-sEWLWEDBsj9FI8doywyEmcZ5puTWxo5ah/TFbDjadi4="
-  },
   "io/micrometer#micrometer-observation/1.16.5": {
    "jar": "sha256-RAbzNTUYX/iWN16agaS4aU4ovyDBCJsk3gMl2H9j3+c=",
    "pom": "sha256-aB5lE9G41sIiflUsDq3tI+JLo8dn0BBQRfc3KStVrjM="
   },
-  "io/micrometer#micrometer-registry-prometheus/1.16.4": {
-   "jar": "sha256-tzOQ+wkH8Rwqg3ptWOrfmv5F5nubxsxBPomkNlnclhM=",
-   "pom": "sha256-nb//Clgkuz19CA+6vuMm9XGfgsyIVay/kgvZ4/0zdkA="
-  },
   "io/micrometer#micrometer-registry-prometheus/1.16.5": {
    "jar": "sha256-yO5mJ7qhRYpiXu46rwAFVctK83k10LjDax7AzD3TG6s=",
    "pom": "sha256-TMfbwdnZRmh9XZRGj01uqvPnwGybGufnhdMzS8CInpY="
   },
-  "io/micrometer#micrometer-tracing-bom/1.6.4": {
-   "pom": "sha256-Iw5SQasDKgT3VvOK60TBb3cmflg/2VfCZcqq7Zrv+WM="
-  },
   "io/micrometer#micrometer-tracing-bom/1.6.5": {
    "pom": "sha256-DN4vpHYDj89HUT15Td58p3dHgazFcXdHJcxe5m8cDXE="
   },
-  "io/netty#netty-bom/4.2.10.Final": {
-   "pom": "sha256-m53avElJ8n+DSPTKo0SwOATPfwuyhnStDjff84rrHF8="
-  },
   "io/netty#netty-bom/4.2.12.Final": {
    "pom": "sha256-Sx6sh5HJMaM9ni+4wINDJVLPh0adtBm30kNBeONPBww="
   },
+  "io/netty#netty-bom/4.2.3.Final": {
+   "pom": "sha256-l9nxng/skazXb+tRGEAgxxZqIKMbjkhsabvH5XWTggQ="
+  },
+  "io/netty#netty-buffer/4.2.12.Final": {
+   "jar": "sha256-IN/6DkLHuQuMEU0Axzvfj4/1s2PjGAtEk1myYJ4zlWE=",
+   "pom": "sha256-N8uv6YOYW1xbVVYZrbui7jVG9gJhvu7trTbPLKttzvE="
+  },
+  "io/netty#netty-codec-base/4.2.12.Final": {
+   "jar": "sha256-6iZ+EAY4b6JMQAiel3QJBAlbut2eUBTS6VOQeBbfniU=",
+   "pom": "sha256-miXClAcoC7waJWsgRJLbA39TFsX42BKhh6kp99l0qj0="
+  },
+  "io/netty#netty-codec-compression/4.2.12.Final": {
+   "jar": "sha256-uhIyMt1WJxB0S5i5kXCD22MnkZCGL4PzwMcqJPcUrhU=",
+   "pom": "sha256-gucgtDDQwyWUgxEgavy3nYD0XhrRZo9DiWsJI0G8AWs="
+  },
+  "io/netty#netty-codec-dns/4.2.12.Final": {
+   "jar": "sha256-dHPBl5/2UCygFGMqH1umCcdWzwVsK5DWhxt2HjR5Mms=",
+   "pom": "sha256-Um9njVt5VEysxS4TSU9GwV7OPYz8/5Amn4U+bRjfbhg="
+  },
+  "io/netty#netty-codec-http/4.2.12.Final": {
+   "jar": "sha256-Lpp0iTtz+puuvsHYgMJ0t1pi2y1Wo6pLp4Pzj9I1WAU=",
+   "pom": "sha256-HV2TrnoNkUXFM8cTBllh+5sD78SwikJKOepOJVHJWcg="
+  },
+  "io/netty#netty-codec-http2/4.2.12.Final": {
+   "jar": "sha256-VO752FVxCDx2ckvSY/YJgjp0FiBnZWQrXOE6sPCoB8w=",
+   "pom": "sha256-wCvESvbxO+K1EKbZcXaiBHjelw7F7L4dwjV5VhE/dRA="
+  },
+  "io/netty#netty-codec-marshalling/4.2.12.Final": {
+   "jar": "sha256-n+VE1BmeXR7VhLIDOdcEYY86DZ7g4K7sKObLGGMAnwo=",
+   "pom": "sha256-1YICe5PiHJqCeOoYuLQebhYUAq77d8lCL35QofN5UKw="
+  },
+  "io/netty#netty-codec-protobuf/4.2.12.Final": {
+   "jar": "sha256-j/lr78LmviXbZ9K3PDQ/slPKEBjt5oJoLxNX6FrSOJY=",
+   "pom": "sha256-E7TVb1xPfAP4vx2KkGFu3fecI+w7nA9mLZPj1tNJL4U="
+  },
+  "io/netty#netty-codec/4.2.12.Final": {
+   "jar": "sha256-/RNFeaAh5uEMAAP6CmT/VrQ/eYhaMOCQm+h1edMuRhA=",
+   "pom": "sha256-FuHLq7SlMf8as56dStfZ2zMo62Gfrfxbj3zZxagKY5Y="
+  },
+  "io/netty#netty-common/4.2.12.Final": {
+   "jar": "sha256-mwPk0I70w+TpcGUYb9PhSFMBUy70MD+fwpBJ3RNHW40=",
+   "pom": "sha256-PVWLvNf9+Mt/2+VsEQJCV4pIkYQnjLWE5/lHQf8O0gA="
+  },
+  "io/netty#netty-handler/4.2.12.Final": {
+   "jar": "sha256-ePpzRia8Z87zkZHRKEMl2VQA4e/LGz/nW1mvP6tpktk=",
+   "pom": "sha256-ViiYrLDYNGqD2g+CY3zlFCX1LuJIJFzhhpklWgbIvnw="
+  },
+  "io/netty#netty-parent/4.2.12.Final": {
+   "pom": "sha256-bv+/y4g0EQ9E7cLzBgeRrctwgf2gFgFE4pwX3sfwrMU="
+  },
+  "io/netty#netty-resolver-dns/4.2.12.Final": {
+   "jar": "sha256-UMHiU5BTx0fbLSdtLWm/qqve2fZE3EDswLF14Phj+tc=",
+   "pom": "sha256-Nzl0Tzyltqo9ewxifbfLm3AIOD04MSRll9OgSlFkg2E="
+  },
+  "io/netty#netty-resolver/4.2.12.Final": {
+   "jar": "sha256-UzvlcV+XtaNAmETAlbjdSrfimI/RkgzYJUWHPd3IEso=",
+   "pom": "sha256-Hg6+bYSCTcwKNAAf/cLHmDx8VrcW2ycbfpC+66/3xSY="
+  },
+  "io/netty#netty-transport-classes-epoll/4.2.12.Final": {
+   "jar": "sha256-9FgM0hZNEfPDWP57SF11qZwlQbds0SLo+w6EnQoSINU=",
+   "pom": "sha256-pwbxOwOeTXlAv+0ai6UK3Mz0YOjrrhgvFUTkg9Or6aA="
+  },
+  "io/netty#netty-transport-native-unix-common/4.2.12.Final": {
+   "jar": "sha256-GKsB1roPRLsqQ5MCCjDzofU5mOoMbinVB2trZS1MkCM=",
+   "pom": "sha256-DiIEn5AIOUVZdxT42ldJraMV7N209FvRIohEItQuhYo="
+  },
+  "io/netty#netty-transport/4.2.12.Final": {
+   "jar": "sha256-Wt2ZI27fldAF1Cm8DLl0hnh0m1sB/WlVeqf2O2Iy/qg=",
+   "pom": "sha256-+DlWDaKMQKQKE097exEnOg2hNexbgrt9F/7OyT6pygE="
+  },
   "io/opentelemetry#opentelemetry-bom-alpha/1.50.0-alpha": {
    "module": "sha256-motyKjX+LhSR/JEgCdMdXZ0XyRe/gYq2eumOKXyfxmg=",
    "pom": "sha256-gkb0AxHagYEEX+g3T0Vxm693rCteW2iYa6ljEQi2WIQ="
@@ -1261,6 +1328,11 @@
    "module": "sha256-cDXYCyd4P8iFB6PNi52z5dVwHdy5Gyne2oPemSe5vXY=",
    "pom": "sha256-c6XvkM/Nrys9ke0mX+my222OHRaa8jqnxe6Yy6pdpns="
   },
+  "io/projectreactor#reactor-core/3.8.5": {
+   "jar": "sha256-xKHMi85/XnQ61rNNzyygsQH0uS1WT+fgBkVTJL5iUoE=",
+   "module": "sha256-yEaOjNj1+FYyFWrNTxM4Bjg+8ikVh7SJbLwGubpHIJk=",
+   "pom": "sha256-fzFLGyJMxU7Ycj2xiZC8octbIaUZSyvAsr/O6TrLtUY="
+  },
   "io/prometheus#client_java/1.4.3": {
    "pom": "sha256-dmdgOlsaUgKU2Lnb9yRlgAlrENWQ2JcFboXMrDWVDQE="
   },
@@ -1455,6 +1527,13 @@
   "net/java#jvnet-parent/5": {
    "pom": "sha256-GvaZ+Nndq2f5oNIC+9eRXrA2Klpt/V/8VMr6NGXJywo="
   },
+  "net/java/dev/jna#jna/5.13.0": {
+   "jar": "sha256-ZtT4GaBipRodVie//CP6xV0Wd/Dgof66FEqr3WcKZLs=",
+   "pom": "sha256-9RXCV4F49FJH7Mp6nh2xCVMbHELyQk4lPO6w9rjUI3Q="
+  },
+  "net/java/dev/jna#jna/5.18.1": {
+   "pom": "sha256-mLYq5v8oDXR/s1n8QuSP7RE9Rbw3Kagj3DC4MIqAZkU="
+  },
   "net/java/dev/stax-utils#stax-utils/20070216": {
    "jar": "sha256-fH/QiSyzNi7S5Dzi92yPGPLX/x03HtdJB3W3No8/7po=",
    "pom": "sha256-BKPo5xarrKTmj49f+ddxJuTWFR194VfKFalup9JRteQ="
@@ -1527,6 +1606,10 @@
    "jar": "sha256-APkyY8JnviAbiuUhtEpxNycbFmiENTQL9inbG6wKWEU=",
    "pom": "sha256-xwD5mOHXpqXArvHUzutrrH0XAt1tbtpzoX1n9dbyRn0="
   },
+  "org/apache/commons#commons-compress/1.24.0": {
+   "jar": "sha256-+/LF0nXlE8CPTk+1OXJtvzrCFCr5VrqT77mDJE8MNr0=",
+   "pom": "sha256-g1qmZTLHql7G6F+FKJ2NP6raDGmLmLmxpBC4pUmcMMU="
+  },
   "org/apache/commons#commons-compress/1.28.0": {
    "jar": "sha256-4VIpRSGEVvNkmjm8Sv1wzkvUZiIVGdun03jyFBpGQso=",
    "pom": "sha256-Az9MeNYy2ojQ646tl0/BSiZDks6/EqtsaNbOp63wxko="
@@ -1562,6 +1645,9 @@
   "org/apache/commons#commons-parent/54": {
    "pom": "sha256-AA2Bh5UrIjcC/eKW33mVY/Nd6CznKttOe/FXNCN4++M="
   },
+  "org/apache/commons#commons-parent/61": {
+   "pom": "sha256-0+wtNYSB/lEmDBNbtg+lIRwvXhhaFOp/eNA6Fr2QmNc="
+  },
   "org/apache/commons#commons-parent/64": {
    "pom": "sha256-bxljiZToNXtO1zRpb5kgV++q+hI1ZzmYEzKZeY4szds="
   },
@@ -1577,15 +1663,15 @@
   "org/apache/commons#commons-parent/88": {
    "pom": "sha256-i/cmFQ0dakO6CqkgYOVSkzyvKHOqGTlS2dSWRw+p+9g="
   },
-  "org/apache/commons#commons-parent/91": {
-   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
-  },
   "org/apache/commons#commons-parent/92": {
    "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
   "org/apache/commons#commons-parent/97": {
    "pom": "sha256-FDZty+9nppuyqP6cpyicIVOBxcJQk1QqSZ+dUjosrXs="
   },
+  "org/apache/commons#commons-parent/98": {
+   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
+  },
   "org/apache/commons#commons-text/1.10.0": {
    "jar": "sha256-dwzZA/p7YE0ffve6F/hBCGZylLK0eL6O0a87/7SuABg=",
    "pom": "sha256-OI3VI0i6GEKqOK64l8kdJwsUZh64daIP2YAxU1qydWc="
@@ -1606,10 +1692,17 @@
    "module": "sha256-IcH7KJaH1hb9GKUNgd8L8bewa4zP1Ghh1CuqXfXQJX8=",
    "pom": "sha256-CP5CqV2uwLpAU03pQ0cAC03bghw1ZP5WDFjI1vV3jgM="
   },
+  "org/apache/httpcomponents#httpclient/4.5.13": {
+   "jar": "sha256-b+kCalZsalABYIzz/DIZZkH2weXhmG0QN8zb1fMe90M=",
+   "pom": "sha256-eOua2nSSn81j0HrcT0kjaEGkXMKdX4F79FgB9RP9fmw="
+  },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
    "pom": "sha256-8YNVr0z4CopO8E69dCpH6Qp+rwgMclsgldvE/F2977c="
   },
+  "org/apache/httpcomponents#httpcomponents-client/4.5.13": {
+   "pom": "sha256-nLpZTAjbcnHQwg6YRdYiuznmlYORC0Xn1d+C9gWNTdk="
+  },
   "org/apache/httpcomponents#httpcomponents-client/4.5.14": {
    "pom": "sha256-W60d5PEBRHZZ+J0ImGjMutZKaMxQPS1lQQtR9pBKoGE="
   },
@@ -1658,11 +1751,6 @@
   "org/apache/logging#logging-parent/11.3.0": {
    "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
   },
-  "org/apache/logging/log4j#log4j-api/2.25.3": {
-   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
-   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
-   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
-  },
   "org/apache/logging/log4j#log4j-api/2.25.4": {
    "jar": "sha256-xLZCp/BHJ1IV3hF+DjhH6yx3EdhKCqdDPns8CW2vNB0=",
    "module": "sha256-vtG2eRoxTiT5fbBjv2vQXTp/12wUUNbHtF/bvXpPWP8=",
@@ -1680,19 +1768,11 @@
   "org/apache/logging/log4j#log4j-bom/2.25.4": {
    "pom": "sha256-cxPTOftjKoYQ4RQLMpD8JNY3Q7mqYl4qC9Wd7UCjrlQ="
   },
-  "org/apache/logging/log4j#log4j-to-slf4j/2.25.3": {
-   "jar": "sha256-kKCSgDkMVKKKwVFN7XxSk/P+YvREi/NxtOJBUnLmej0=",
-   "module": "sha256-oXaPj8XLbB42RED1g9HFQGoUqZO9A+4de1dYXrrXUJg=",
-   "pom": "sha256-JnzbczCa9mht2FbfmpGEfHQE1zWHDaLhILLZzEfCbzY="
-  },
   "org/apache/logging/log4j#log4j-to-slf4j/2.25.4": {
    "jar": "sha256-17ePwKqqXoraOIsp1xiwqxh+USllvtCyWbtKspnxPbI=",
    "module": "sha256-g5iFkez2alL4vYyBlzsMaI1aCER5J6eAZA6yZwApWfA=",
    "pom": "sha256-tPPdJ8bmJiPdGiV0UvRLvUnhxhEMDHeFzeqtfbDhQ8M="
   },
-  "org/apache/logging/log4j#log4j/2.25.3": {
-   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
-  },
   "org/apache/logging/log4j#log4j/2.25.4": {
    "pom": "sha256-+K6JBKKONPoEw103QGGdroNjJAG6HjE7r9fM9aMADew="
   },
@@ -1754,19 +1834,15 @@
    "jar": "sha256-rTnIQiwKkNVDd9U+EgDVloeedECriNsLHhX7BBCUDxE=",
    "pom": "sha256-sl1DnUt0EN2yOG5aBct6IMsvqZgLgJzBxuf0nOC8WyY="
   },
-  "org/apache/tomcat/embed#tomcat-embed-core/11.0.20": {
-   "pom": "sha256-YSs4OFnBY6JeL2fJYcBi4bEmycRQCibi8TLZctcW10k="
-  },
-  "org/apache/tomcat/embed#tomcat-embed-el/11.0.20": {
-   "jar": "sha256-YYpbaSFvSbT2RtT9SlDm6RBIJwIuZnDZOwpWL2mgnHA=",
-   "pom": "sha256-HnWlVFNyho0oRhiLLLq5GBoDhVm42XHy+YahYDQMrZw="
+  "org/apache/tomcat/embed#tomcat-embed-core/11.0.21": {
+   "pom": "sha256-ZsZ8YNNPrTY8km81vYTPYe/xzTCmoE906jkZNQ44I88="
   },
   "org/apache/tomcat/embed#tomcat-embed-el/11.0.21": {
    "jar": "sha256-N0XLdo9O10wvSvj8JFOZIUOZcBlxj3HJFdRUX9vvH7M=",
    "pom": "sha256-y6omxPCgRM12hrO3iUYvKFb3xQWzBnwhTuDOazcWdNU="
   },
-  "org/apache/tomcat/embed#tomcat-embed-websocket/11.0.20": {
-   "pom": "sha256-IYnFCq14YIeoURFx/M8zBui7Isp+CEluxhl0gsuy+f0="
+  "org/apache/tomcat/embed#tomcat-embed-websocket/11.0.21": {
+   "pom": "sha256-Ej4ZuWDWzzS4RKCho1B6H2LvWBLfX96GCB964Wk0V+Q="
   },
   "org/apache/velocity#velocity-engine-core/2.3": {
    "jar": "sha256-sIbO6P2Bg+JAtK/PVP447DPdjrDaQUY25b96pNmFZik=",
@@ -1880,6 +1956,10 @@
    "jar": "sha256-7lhWjqWUXc+YhVFQFlUYPcGE4j5FqOAT/f2QNhlOb3s=",
    "pom": "sha256-7IF1FsgxQaM/aV/49Nc8pt868mjDqzd+XO5+/8zKgUA="
   },
+  "org/bouncycastle#bc-jdk18on-bom/1.83": {
+   "module": "sha256-f9LoflQtKLgyIIewgLg60pWZssGzUAOuDgrmKiAgIe8=",
+   "pom": "sha256-aKi4X0QK23JLJ+ZXJphw4QlcVgJ/+oh6C1J3ZW+2ZqQ="
+  },
   "org/bouncycastle#bcmail-jdk15on/1.69": {
    "pom": "sha256-fWl5LshLpoLSSajkm4IU5Aq+TlsKhbRiOqmAK6p/kto="
   },
@@ -1889,13 +1969,13 @@
   "org/bouncycastle#bcpkix-jdk18on/1.77": {
    "pom": "sha256-j7CSbwLixLLcUuR+uwk/kvHTu28UnCpcyl4qZI0sSY0="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.83": {
-   "jar": "sha256-08TGtwDHTvgWS7FeVJ2TlyG48U/A/4n+GbIgJDvPy9g=",
-   "pom": "sha256-AmbklH6pJ2AXKslf4UwuEzRJlT9Sa1smO/ql4i0MDe0="
+  "org/bouncycastle#bcpkix-jdk18on/1.84": {
+   "jar": "sha256-yH8W7Z5exhvJQVHp82RqxE5QzUSBIc6ENn+kt+x+wbs=",
+   "pom": "sha256-wSge1er48+QFVX56UgXLbzzfdT+E3psagVx16965mSo="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.83": {
-   "jar": "sha256-gs86Kvdmw7yHT202ufIKi5mo8Jdi3HduiiJ6Rdjaqvs=",
-   "pom": "sha256-yHzwb1qsRlY4Dx1EGyRZ++Bm7IErKUab0LP8uLsgV0o="
+  "org/bouncycastle#bcprov-jdk18on/1.84": {
+   "jar": "sha256-ZNbFphIfzZJxUt0YLL7Tmv4P2mQalw2bzAycsYWLJzE=",
+   "pom": "sha256-znq7SpG6XSpz/fF6PfR2LjYFoDksx5g+8vGuFs04TMM="
   },
   "org/bouncycastle#bcutil-jdk15on/1.69": {
    "pom": "sha256-p2e8fzQtGTKJfso8i6zHAEygOAv6dSnyOpc0VJZcffw="
@@ -1903,9 +1983,9 @@
   "org/bouncycastle#bcutil-jdk18on/1.77": {
    "pom": "sha256-Fj36ZjL/uSinBcqDciNQys6knM1iPOc2RaXMOw+p5ug="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.83": {
-   "jar": "sha256-7n0OtOdN5wpzX3+za2BN1catNXINULkUYE2wQhFKAYU=",
-   "pom": "sha256-NQafSI8HXgWdVe3jqKgsi+FmOWqR2T56Fve4XT9ESiI="
+  "org/bouncycastle#bcutil-jdk18on/1.84": {
+   "jar": "sha256-s3ThaWNCH7nPsBzCDXrY/S+LgYjj7vDsColl4kX3YZo=",
+   "pom": "sha256-Cwy4GmXuFzfVEoY1Cp5WSJM2uPmQgZj+vQSUJD7qKXg="
   },
   "org/checkerframework#checker-qual/3.52.0": {
    "jar": "sha256-C1uxpL3E5LEhdIL+WY78qrTh+6ezf5QSY5F4/IEW/AU=",
@@ -1963,40 +2043,21 @@
   "org/eclipse/ee4j#project/2.0.0-M1": {
    "pom": "sha256-GGpzaiANE3/mHNM2ANNEUBqsCzVspfHOR3PlhsDJRwc="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.1.7": {
-   "jar": "sha256-DXRQWLudupVKL+ErAGzem3pzz/O2MKiB/vC5t1tWTLQ=",
-   "pom": "sha256-ZF6GiH+1RqZ7E8BxbSV0AJvcF2gzlhGc+Zkhz5RfJTg="
-  },
   "org/eclipse/jetty#jetty-alpn-client/12.1.8": {
    "jar": "sha256-kZU/SgNFkOfaxFiQOP4O90AOBM0uHlTAAn2IugxUXxg=",
    "pom": "sha256-4nR9Cjdo1r46kyH5x2161xMyEfhi1OhJTlORHSbvOB4="
   },
-  "org/eclipse/jetty#jetty-alpn-java-server/12.1.7": {
-   "jar": "sha256-TLsbt/2ovP8JTBro2cQp81z0g7zbEq9N4GVkbN7IujE=",
-   "pom": "sha256-4pkuyyJmc8IGjtXyuGZ4+e9aWE0F+aCUErnS/TMXlcM="
-  },
   "org/eclipse/jetty#jetty-alpn-java-server/12.1.8": {
    "jar": "sha256-Ns+W9eJUeS/weM5WJC/8Woyy3NG6+4Nk+NjbDyhgBNs=",
    "pom": "sha256-CYzzN/SZq5yFxy6ZCnyVO5hgj7OPrKGQfsxkHmlkBNY="
   },
-  "org/eclipse/jetty#jetty-alpn-server/12.1.7": {
-   "jar": "sha256-AQpKo4jt0sbZlW+dR1XACjlSrDJGFNf8MlpCXRsAbUQ=",
-   "pom": "sha256-DXwlAgGVJVrwCKyoBbfw7C+rYSdwwxw+4SoC2NKGuyc="
-  },
   "org/eclipse/jetty#jetty-alpn-server/12.1.8": {
    "jar": "sha256-fzUgTgg3FU9DSOgdzITRUYcFX8zAqSLMDHUd2ydT6N0=",
    "pom": "sha256-mxgNxhe8Zf7vyjqZU4E1jLOuGOUZu/0LLLf192Q6bgE="
   },
-  "org/eclipse/jetty#jetty-alpn/12.1.7": {
-   "pom": "sha256-m2K3A8wVn4eGAaA93OWTIxmoHXmLRc1ktK97/mswSzc="
-  },
   "org/eclipse/jetty#jetty-alpn/12.1.8": {
    "pom": "sha256-LfJfUa7gtRUl1+dCWLRHWZeu3LKnTHO52kQ5NvYqHEM="
   },
-  "org/eclipse/jetty#jetty-annotations/12.1.7": {
-   "jar": "sha256-kSOPL/LAcUqNJRHWmxvBxACnDXXLVsCbzW9qBl0tAmo=",
-   "pom": "sha256-ART7eSNiDOtRXSXpm9YNIpic++CG32mREUGDaEnhEQs="
-  },
   "org/eclipse/jetty#jetty-annotations/12.1.8": {
    "jar": "sha256-fO+ye0R4xOMNM3yishWEC7AJqsPixsaaML9B7R3okrM=",
    "pom": "sha256-CZ4yGnGGQXYSW127btcx20rguNY2pJJTCpTyYQLrC4k="
@@ -2007,138 +2068,73 @@
   "org/eclipse/jetty#jetty-bom/12.1.8": {
    "pom": "sha256-bJqdYfWY6aVLTV8cO/sAvqF4fST1XLTUEfboZtbJiGc="
   },
-  "org/eclipse/jetty#jetty-client/12.1.7": {
-   "jar": "sha256-+Mro/SRwb07HUuUKqu4BZoKmPhTas8Vff5zQ4Zz8zdE=",
-   "pom": "sha256-3aI60PrNZ2cbqReJIWsCIVv8EBEqH4yNcXYtAvwjbKA="
+  "org/eclipse/jetty#jetty-bom/9.4.45.v20220203": {
+   "pom": "sha256-6GaLKkTnymO8Jr36Iyevfj+X9wncvMXnsQnYH+w6VbY="
   },
   "org/eclipse/jetty#jetty-client/12.1.8": {
    "jar": "sha256-Rg1NdMlaWRv2wWvmOIGGQnt3PAEQYFs9MplV96RCEiw=",
    "pom": "sha256-26jhtwCIjJ+oxVCks5BQsT4W/duhyj0BHh7YxVLHuhY="
   },
-  "org/eclipse/jetty#jetty-core/12.1.7": {
-   "pom": "sha256-v0tmU9wW+meLGply0/uFMmKOongO+4gB1dc1S9bbYQA="
-  },
   "org/eclipse/jetty#jetty-core/12.1.8": {
    "pom": "sha256-iUrAFn9p/BOSFP5qRu81Vuoxu67IrgWPY3uc8x4m0io="
   },
-  "org/eclipse/jetty#jetty-http/12.1.7": {
-   "jar": "sha256-jw7R2OwYnLyqFtly/D4Slrl/+d/isoDv9ypbsKNfyn0=",
-   "pom": "sha256-I9cy16XsMhXY9eXlhArR2G9j6y4zPavneuY4CzzOc9k="
-  },
   "org/eclipse/jetty#jetty-http/12.1.8": {
    "jar": "sha256-MsNRmE/XTn25sxIPeqQ8A0qdf+KQOGdH/zGPTEIh2Us=",
    "pom": "sha256-DCi4i54+S05kI8zWJjcd5ykHaYNLOhw1YHMtXiaOhDQ="
   },
-  "org/eclipse/jetty#jetty-io/12.1.7": {
-   "jar": "sha256-oJ+7ZbRrluxC1iENq2UKbQSHnLozWqkhBr9d/50Kpuk=",
-   "pom": "sha256-kfELV/nTp/3jWDy3cVOO0sGjUD5atacfEg0yPV0YHEQ="
-  },
   "org/eclipse/jetty#jetty-io/12.1.8": {
    "jar": "sha256-xFpozu01JvXKCXR2jKph9mg8PVWRqBn7zzwEgKZKskU=",
    "pom": "sha256-dVmajLMrSwvAKolDr10y0QeSztMpVZRenwzn+VvWcjo="
   },
-  "org/eclipse/jetty#jetty-plus/12.1.7": {
-   "jar": "sha256-AR4+9WhdMta714wnqXrkR4Ftw5eJlo+qZzU6SToy2b0=",
-   "pom": "sha256-Hmw/dpV83tuJarQPZD1H0BaB1FvO06f1IwH/f6jCwyI="
-  },
   "org/eclipse/jetty#jetty-plus/12.1.8": {
    "jar": "sha256-kSo8QjxaiRH7B0UZAW1pm0Ih5yJTauZjFafC21ld9fk=",
    "pom": "sha256-DHPveS8RiyTsT58bk+dZCQYHrT2qBg1vYCcDm1X05T8="
   },
-  "org/eclipse/jetty#jetty-project/12.1.7": {
-   "pom": "sha256-eIO4Ip1M14TjnurehD0oaZ8Bsn1e69MZPBK6y7KHr4k="
-  },
   "org/eclipse/jetty#jetty-project/12.1.8": {
    "pom": "sha256-hZ8clGmMGVBcFDzh4h9D8pQhcBZlvDNU38LXBao6gpI="
   },
-  "org/eclipse/jetty#jetty-security/12.1.7": {
-   "jar": "sha256-WGrDYM47Qy1kceAEBlHbV2SR3UKb1PIIbyplzMrLv7k=",
-   "pom": "sha256-Jvsgn9Y/4oy2Ud6XZrIZ1eJxVh4Epzx5hRPCjBBFQvM="
-  },
   "org/eclipse/jetty#jetty-security/12.1.8": {
    "jar": "sha256-RK3Z7pW5Vdlpecx04y7HUeqAfrwPUTnrE63PwjcSxY8=",
    "pom": "sha256-OLElGts7MltXZLOH6jxQH0r9k41uphOuLJicgphCZ8w="
   },
-  "org/eclipse/jetty#jetty-server/12.1.7": {
-   "jar": "sha256-wKT03rsjfMGD2CqUgYTv4YKaWqHNbvI6N9Vjm/M/qfM=",
-   "pom": "sha256-mH25Scs+iAhQNiuXlKrStun8DvRsSBETrfk6Ccb91Hc="
-  },
   "org/eclipse/jetty#jetty-server/12.1.8": {
    "jar": "sha256-cbiGKnIwWuu2WQm4ufPJoMeQ7zJFxgVuVrSBF67COP4=",
    "pom": "sha256-w2I8/+mzl3IWwg10shibqFxpvDDv2Yy/jcFxGnweBRU="
   },
-  "org/eclipse/jetty#jetty-session/12.1.7": {
-   "jar": "sha256-ZmRjoKv+1fuVbom97/+fCGbPYvWN88rxrS8CfX2b9gU=",
-   "pom": "sha256-GzS6uAiEWlX9SVqsJqlwXR8xz19Z0ImiUxiZp0W2k6k="
-  },
   "org/eclipse/jetty#jetty-session/12.1.8": {
    "jar": "sha256-6+hN1BlC163aX30TBAldJ055FZmUUdhI6IfL1An5R+o=",
    "pom": "sha256-Lgkr5cJPlt57w+0YU3VQLFzF4hASyNoOViovqZUxKaQ="
   },
-  "org/eclipse/jetty#jetty-util/12.1.7": {
-   "jar": "sha256-jLhdgOScmp3yEa5PdQ++tc/2slmqXklaNsYvLseXDHA=",
-   "pom": "sha256-mtstfYegkvH37j1UZLrZ8iyMAF1LDbZGWAN9gySmmQ4="
-  },
   "org/eclipse/jetty#jetty-util/12.1.8": {
    "jar": "sha256-AEMnFfIMPdyNT+OwGXQlOndy8YMPdxLaca8wNIsByCI=",
    "pom": "sha256-2ttvRP4IoAh3i2Lz/46UQxAsQGqWXXer1OFmlGKKIg0="
   },
-  "org/eclipse/jetty#jetty-xml/12.1.7": {
-   "jar": "sha256-saZnxiRzhIBcmi24IkQvdLHe0v7FaVu2YYP9gZOwkF4=",
-   "pom": "sha256-6Gj7PtRtBsylV1MO4pf7ueaYNu9wlDeWFOy0WQmjSdU="
-  },
   "org/eclipse/jetty#jetty-xml/12.1.8": {
    "jar": "sha256-DY7vM11L0ZYeOIYdzpEo4NZbo6IdPnce9Pp4BF/rNRY=",
    "pom": "sha256-YEa0MzFhclZhrI2K2JAFVW4S5A9SWMK86nKweayrOA8="
   },
-  "org/eclipse/jetty/compression#jetty-compression-common/12.1.7": {
-   "jar": "sha256-D5QYNojsVFyeXhKU7crFS38ON8m3xquEQ3DL5Q2LqGs=",
-   "pom": "sha256-ET57e9N9EeOiLIn1PpLjowW7IKNiSem99ajRJOS+nX4="
-  },
   "org/eclipse/jetty/compression#jetty-compression-common/12.1.8": {
    "jar": "sha256-RvEtNIEV8xATDH325zYBfG59wDLxm5ag3CZY9W7EO/E=",
    "pom": "sha256-1ROIqrZYpyJaeAVRHQA+ZfaLZ0S6eIq/W+QwsezC3+Q="
   },
-  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.7": {
-   "jar": "sha256-2L1d1ldBkyh9QzyLBZp8MgvTv59ab2Kxjv/QP2hLwrM=",
-   "pom": "sha256-3BdvR1smPKtp3oiEXfg8W5+Ft/Wgz4f7+sd1htCMcIU="
-  },
   "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.8": {
    "jar": "sha256-SCRVwuSyQ5EzVN/VLPKmi+z7mnR5wd6zhQGfl5JfCuA=",
    "pom": "sha256-dl52ndpDk2/Qe0//VqwoSESLrhoc4NyG8X+83krbZOA="
   },
-  "org/eclipse/jetty/compression#jetty-compression-server/12.1.7": {
-   "jar": "sha256-spHtfU9qu2MS0/q34bQ2+0AvCfiJw2LSuvZ8/kMJHCk=",
-   "pom": "sha256-w2jdSGcNbNYgIrefMJsJWG5YnnpzdGJsaPgZrGBxu9o="
-  },
   "org/eclipse/jetty/compression#jetty-compression-server/12.1.8": {
    "jar": "sha256-+reU31YJu+l+f/BNjV/zRGBI3Hr3ymTOUrvhnTHEIKU=",
    "pom": "sha256-RNKA32YwEJFdpAgYyi6QFLxID7VD+XnZeoq5Ka5uUpg="
   },
-  "org/eclipse/jetty/compression#jetty-compression/12.1.7": {
-   "pom": "sha256-4cftq/rThgd7EbLYmtl67z36ExI6gvQ0YlEQjkhFhHk="
-  },
   "org/eclipse/jetty/compression#jetty-compression/12.1.8": {
    "pom": "sha256-qV8RxaYrRTdzk+73vbH4BaTxIWb/5++jyc+sTpXof6I="
   },
-  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.7": {
-   "jar": "sha256-CTZtQObbo/I1pFksulMWb0uJuq2vI/YtB6gr2eXa3TQ=",
-   "pom": "sha256-/6Ph6KgzGnSH6hmLGyR5HAPuPtL8TC4mXteM/qxdqcg="
-  },
   "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.8": {
    "jar": "sha256-6f7E2SuLC1tq3hgmiUTeKHEN+P6DQXwtVnDLQlQLCkU=",
    "pom": "sha256-9z3zxNRBbdI0rpEJF8Yk7lC3Dbfi06l1sD2s3Gp+VF8="
   },
-  "org/eclipse/jetty/ee#jetty-ee/12.1.7": {
-   "pom": "sha256-id72+SXP0VjuCeWcm8dy57knMjVLgVz+smaaAB4hqdY="
-  },
   "org/eclipse/jetty/ee#jetty-ee/12.1.8": {
    "pom": "sha256-2JMFMmNMUhu/i6wOTmv93LSJELUCqR1JqKz+XXH6FsM="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-annotations/12.1.7": {
-   "jar": "sha256-Jv593ID18+aOcXfv+ydxKhBq5hM4TwQWhD8stmXi7qo=",
-   "pom": "sha256-NqShKK0P7e1Ubu/Y8nGXl9DNFOHEJezBPXY7PY9E/8A="
-  },
   "org/eclipse/jetty/ee11#jetty-ee11-annotations/12.1.8": {
    "jar": "sha256-tVef6z/GfcoPnwvQAHVmwkGOJs4TXgM7mVnSy2Id55A=",
    "pom": "sha256-B9hIhYsjgKUzBow5fYFaa5iBJK2zSrSEO4UZ/G2NGds="
@@ -2149,163 +2145,83 @@
   "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.8": {
    "pom": "sha256-fdsX1uYjp3oCE0SHbFMhqFHhx5IopS+njTCDHt8Pync="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-plus/12.1.7": {
-   "jar": "sha256-/R01qbImNqnswI1tP20NLNlraAkEGvH+YpbNgL9Z+EA=",
-   "pom": "sha256-cxBws2RgSvhhpDW32iHQmqnNfnX+2mlRt++7KHXrRjo="
-  },
   "org/eclipse/jetty/ee11#jetty-ee11-plus/12.1.8": {
    "jar": "sha256-hb2ZyW5QrCzN1Djpcd59gsXda6GuI4lV2GD3bLGxcN8=",
    "pom": "sha256-rPQmWnPOWhD7joTNspqT5xzwLhR1zN02HgyYo/aiZHg="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-servlet/12.1.7": {
-   "jar": "sha256-igdfYbMWzTHl0apivK8mNYlhsA5NOL+LJp9xM89zTwI=",
-   "pom": "sha256-nTz2lvip6M0VpdR5EluEXx6ipkynio+Nq+L/Sn+5Iak="
-  },
   "org/eclipse/jetty/ee11#jetty-ee11-servlet/12.1.8": {
    "jar": "sha256-whIPn+Y5pc7PUlEmEsVa7CpTuy6JPGJ2dj/8nMER7PQ=",
    "pom": "sha256-HUaZZ/oaqJqBJMwFZoM51yMB1BIObLbAtw20qRZIXvQ="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-webapp/12.1.7": {
-   "jar": "sha256-IVMUQBYZkL7FnsCQxdbgkLf/UkyBh5LKaFFSNzsgej0=",
-   "pom": "sha256-M1bUfa7Id9C7GuzbP5nvqk+2hJVAPkNk3VfOi9o8u60="
-  },
   "org/eclipse/jetty/ee11#jetty-ee11-webapp/12.1.8": {
    "jar": "sha256-k6v4f8DNLUR1UvKy9NJ3sCQ+W95rTn9rrN1D5ysYT9c=",
    "pom": "sha256-RJ8ZPfeCM0imLxln5s6VLeh0ciVNiti9Yq47Yi64OeM="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11/12.1.7": {
-   "pom": "sha256-2T79EmehHQ9i4xSb+5Fv7VWpqYE4Kj9GfWjvuPShklw="
-  },
   "org/eclipse/jetty/ee11#jetty-ee11/12.1.8": {
    "pom": "sha256-Gorww6gwNMZ3Ppx06XWrzcezwuS9+qiVLGkd6j/mTPY="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-client/12.1.7": {
-   "jar": "sha256-UF/Qkx0fx9mK76FNj5e5OnnLu2CDZPqzz02Br09Jdk4=",
-   "pom": "sha256-VeKoUrCWufNV1jJb1s2pmVIUxGJ8enbgCMoCmaxOIU4="
-  },
   "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-client/12.1.8": {
    "jar": "sha256-TUeIztLlE/fIc/ITZSVautXY+P8A3Hb8aJ2CFTXudgg=",
    "pom": "sha256-mT3F9JQXY4OBzNfMb1aBrE5G3Y680jSVShHK31e+oyg="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-common/12.1.7": {
-   "jar": "sha256-e65Fsb0u0s5V6+tjs1JcUVS0LAYSM1EiHJ3qVswAV7E=",
-   "pom": "sha256-bODSqiUgHy4iHKIoqY1guyglrqT4wl+BypmL19xW120="
-  },
   "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-common/12.1.8": {
    "jar": "sha256-MQKO+u1MakVz1/Jgg+Tsj35gGeSxUemzz/uzNXpie7k=",
    "pom": "sha256-KY15KaP/43+ZZv1BX1Y66WE4jbfl63hL4LmWb33VE3M="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-server/12.1.7": {
-   "jar": "sha256-9HEsMVLuB3vsP47fIghI65PLHELG/UywYWLa9vicpkc=",
-   "pom": "sha256-0l/Wkc6T7B9xecC/bA2CW4aU11sLSYqKvGkCBcxrXWM="
-  },
   "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-server/12.1.8": {
    "jar": "sha256-vSZ0FZTzmnxnzH3PF5dCKKYM4dDSW8P1EbzmDq3uL8I=",
    "pom": "sha256-gzAdXKFu/tiR9g2vofwDbbDKuzLC4uM7hVJ3uMOIIHQ="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jetty-server/12.1.7": {
-   "jar": "sha256-2zAympvjcsyWJDR0/lzeeh3zsx2VjAYd0kfXhvAKhIk=",
-   "pom": "sha256-NPK2VVbrFr9PrIWzGuwBOOYJ0nMVpuF/E4eOx4Jlvwc="
-  },
   "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jetty-server/12.1.8": {
    "jar": "sha256-P9n9ct5ZVVZpwni3lg2R9u82OaGd47S258gCFJViTOo=",
    "pom": "sha256-1VamuHGQoQ9bBH7QBxSZ+aejTrwazPDaMufy0LPd0rc="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-servlet/12.1.7": {
-   "jar": "sha256-EZwnQmWXvtS7WTTOc8RcxexIwq2ByU9RuNSs2zlMTRM=",
-   "pom": "sha256-FFxA7EB5wlGL00xEONsQ4fwRk187oAu7G07c6YMl0Zs="
-  },
   "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-servlet/12.1.8": {
    "jar": "sha256-bkTVEouNRUwnxle9mT1HVNUCF+LtrSMhh7hTYCOhxJo=",
    "pom": "sha256-DuzqHNZ/h44fd7cPs4FMQALz2LD0tty1vd/uBZz3Iz0="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket/12.1.7": {
-   "pom": "sha256-7MDQuVi1oaDh/Z+1Y5TnWQ4hD7ixxQYjJRXXjLhjtAU="
-  },
   "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket/12.1.8": {
    "pom": "sha256-H5z/IYoEa7cMrgt8+fuBG9BldW9RiEG43GdJlxNw9R4="
   },
-  "org/eclipse/jetty/http2#jetty-http2-common/12.1.7": {
-   "jar": "sha256-NdAYu/mJzbFJO77P5537TrAfFe1/G6GPZphReni7SO4=",
-   "pom": "sha256-uwaS//2N38+0GwadzJFUqeQUin2IoYKyktEWmxgApFY="
-  },
   "org/eclipse/jetty/http2#jetty-http2-common/12.1.8": {
    "jar": "sha256-+6Y4pTq9OYXQy1aO01Fwy3CNvdo2SqbAh6TlSkrYUMs=",
    "pom": "sha256-E/Vb3/5e1m8bDl/7CCFGMm7vvvhsd3okT2h+a7N5kc8="
   },
-  "org/eclipse/jetty/http2#jetty-http2-hpack/12.1.7": {
-   "jar": "sha256-QSH9F9r9Iw3N5KUxx8DexKKoSH3GoEofY76TRQ2mC7Q=",
-   "pom": "sha256-9xnq8L2RCrfQav12dJIw/W6pvYVGCdgHGFizzCaPlwA="
-  },
   "org/eclipse/jetty/http2#jetty-http2-hpack/12.1.8": {
    "jar": "sha256-frf8PRQg/MjATffN2ONfbpapJ/WkzEVXNNEIr3B5qJg=",
    "pom": "sha256-NH2Y8/knqJUCF5WUJGV+fyMlMbEik5y3Gwfr8Kkmj3o="
   },
-  "org/eclipse/jetty/http2#jetty-http2-server/12.1.7": {
-   "jar": "sha256-o4xHxSLHm/BALD5gtmItr+pjjmIeoSKg+rFMrt7B3so=",
-   "pom": "sha256-0QMb2I+urtmcESyInjAz4ow+TCKKXuISB7qtefmfvd8="
-  },
   "org/eclipse/jetty/http2#jetty-http2-server/12.1.8": {
    "jar": "sha256-5cmei33DhvbmGmYUWBKODApqQL4p3xMzcVMo4PX+soQ=",
    "pom": "sha256-lW5INFPqEllBlU3D10znENnmzXZEDMyS91c3tauMJEg="
   },
-  "org/eclipse/jetty/http2#jetty-http2/12.1.7": {
-   "pom": "sha256-SSYDrziC+6VSJ0DoBUZGtR4T58AIEseqkTc9fKRZ82A="
-  },
   "org/eclipse/jetty/http2#jetty-http2/12.1.8": {
    "pom": "sha256-gKR2mP3cZPExvQHzGC9JM2vyiwl9Vow00GJ2vtJU1/8="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.7": {
-   "jar": "sha256-ZoSkWSxk7e3+fWOmN7GiWn5baKp0YlTgJoNcHWzdLIE=",
-   "pom": "sha256-o3Op0dH5vuuN3DK7KLXEvAGtauttr7ZrYqG7HED1l54="
-  },
   "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.8": {
    "jar": "sha256-fi2zeW52Cyf/uViAQ7O58gUUn9xX438VUjtzBlpQFtE=",
    "pom": "sha256-jDihyDQJyWTaZze+Je2oEjoxNdKDk3dZpLLNHjadUec="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.7": {
-   "jar": "sha256-py3EGZMiF5sulZh2mi7A5O+iWgc7hCyQHy1OGMOg/aA=",
-   "pom": "sha256-lmikq1rbcBpPOhbn90hI6/l0EGjlZombxx4RrgspJ8I="
-  },
   "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.8": {
    "jar": "sha256-HVo2LjDvERVsgcKysS1mXlQB+K48R7XH9u5vt63OMOQ=",
    "pom": "sha256-qvPpFC43j0QsJ+r5PxRaWcMzjj2VyMBNVDwQN+Dzdog="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.7": {
-   "jar": "sha256-qsNyTU8pZ6AyUUl5PW8TvzkGGomBMINJtySR3MAwn2Y=",
-   "pom": "sha256-Kt4ivBQ3BrBjSwxkrZ533b2uVGjoFLATTyaIQxXlj98="
-  },
   "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.8": {
    "jar": "sha256-2hqkRw6T0Y3H2Is61w4lm2xilxkrxwM2izw7dZrKr4U=",
    "pom": "sha256-gq+fYGbU5XikMXrdZQI44J9hNHO7pQisI+1Cb/4HsDA="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.7": {
-   "jar": "sha256-Bfh78PC8/vckB/WO32iHTCnq41MLsnbCRcDBYPCYN/4=",
-   "pom": "sha256-tnnl4Al6rJMx05iXaBLlcyqJtHANbY3sLA3AztEi0eg="
-  },
   "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.8": {
    "jar": "sha256-MO+WkBgyV+Ww5WgzYnNZNB0VL5/1HGSuUrXijEC89IQ=",
    "pom": "sha256-crMtSCp7KvG/bfFV3Chv2DCtOndBUVzYhuJE5nffwpc="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.7": {
-   "jar": "sha256-gd/fbJN7IK0x6qqFgo2TkqBr7e7+S23WcI/xAnQY5ps=",
-   "pom": "sha256-LZl7IKqN2xcbN0U22ZUQPcltqObgzXqk3KJnDqaGYHk="
-  },
   "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.8": {
    "jar": "sha256-mBdJ6axfSa6ccaw34dhk1gAPQ8J7o2uUfRC3fx1Pylc=",
    "pom": "sha256-Sh1Uq1JT258Z0Yg7iKBqlP0GsjgeaCGbmOCkrCpejdk="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.7": {
-   "jar": "sha256-MSsSSANbkuw23Y0NB/3oHbwIPHCMVUsNLX2DuoHLf8c=",
-   "pom": "sha256-UHh+g0V5ZobMgMZ9F6wKbKli+hNjMNXRj66D6UaHTUg="
-  },
   "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.8": {
    "jar": "sha256-wWQG09MPYhbW4iolwDar+2gVIbrR5TNDg4htY2i+Yhs=",
    "pom": "sha256-fZMw27S4hK11rk/2UJ+3va6zKkcwegegYvWgrN991ZY="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.1.7": {
-   "pom": "sha256-7ik5Wx/oz2r/Ipqryj/5KuSfNitTT+C8TvskGq+ktPg="
-  },
   "org/eclipse/jetty/websocket#jetty-websocket/12.1.8": {
    "pom": "sha256-q/OEPucjRgV6n5gzrnRYOykvCIUzluOf3wvdlCOkldM="
   },
@@ -2368,13 +2284,6 @@
    "jar": "sha256-5x89QI82qJY0u7mEIgRR/BnLrRbYuzoL3B6JIAAh7fA=",
    "pom": "sha256-Dr+JZYMYoE9CkpL7RHFr4p8nq9+KBHfu7oXyCrGBrR4="
   },
-  "org/hibernate/orm#hibernate-core/7.2.7.Final": {
-   "jar": "sha256-fETYrudTxMmLIZD4v42WXXiYd5pwqZy+mXZ7qeFpARU=",
-   "pom": "sha256-ebzzbk5RTWTpIlpcvcuQM1bEebBsRKey695YAcantT4="
-  },
-  "org/hibernate/search#hibernate-search-bom/8.2.2.Final": {
-   "pom": "sha256-yEQk4HUV3LTnbNE+w9up1WgyL2nh782aoByocdkv24A="
-  },
   "org/hibernate/search#hibernate-search-bom/8.3.0.Final": {
    "pom": "sha256-rTA228LCnKccrDyAWDr4NCKYNkfYqA9LmJmd7n00RZQ="
   },
@@ -2385,9 +2294,6 @@
   "org/infinispan#infinispan-bom/15.2.6.Final": {
    "pom": "sha256-u5OCufYvaxwsp5SsAO/N9r9Jgimo1jJg/li5dezIuG4="
   },
-  "org/infinispan#infinispan-bom/16.1.0.Dev02": {
-   "pom": "sha256-HQiV4DQDjxc4+WwKwKxRKF1TXvFqiX+RUoIQN3obbkE="
-  },
   "org/infinispan#infinispan-bom/16.1.3": {
    "pom": "sha256-/eUzwbp3B2nw2ogRH5xgKBDYYOsWHFqIdFcMM/s1pqw="
   },
@@ -2398,6 +2304,9 @@
    "jar": "sha256-nbPJ1ddPqHCyYbZKMIJBLhvW4i6fqY9HN7G/+K+cxk0=",
    "pom": "sha256-auuUf988z1Qlydq41oPWu+MPCSjEWnAuYlWMblXmRLc="
   },
+  "org/jacoco#org.jacoco.agent/0.8.13/runtime": {
+   "jar": "sha256-R+cAzLD9ueJ8UkE1P4Fhk49OU8NWHdNeBjxf6I3DNJs="
+  },
   "org/jacoco#org.jacoco.ant/0.8.13": {
    "jar": "sha256-ZDS4VS/z0OSi+70Tpu+xJODJykU4F8YsA96DkNh//RE=",
    "pom": "sha256-I4tCPVxuZQ9LQPF1T42iYQDHpzYz5d1RKIxzgHRj744="
@@ -2405,6 +2314,10 @@
   "org/jacoco#org.jacoco.build/0.8.13": {
    "pom": "sha256-mUw64c/KZ2WWj+Pt5PN5mGrrLn61GiAUyqSgnXGo9KM="
   },
+  "org/jacoco#org.jacoco.cli/0.8.13": {
+   "jar": "sha256-I589wznLfE1SOzIuLughlTLl23MBG9owGMrFMGAfg9A=",
+   "pom": "sha256-FGVk+6dstSSnsWLXKD4ZH4VmtoGMSCbDfhK926Z16Sc="
+  },
   "org/jacoco#org.jacoco.core/0.8.13": {
    "jar": "sha256-UUwj32z9AV19g8EKeS41q2int+gvPWo6RIF2LBMuM6k=",
    "pom": "sha256-73/2F3zZcB1QXv6C9N1P6l5fcssEesK088qitBbaD08="
@@ -2423,6 +2336,9 @@
   "org/jetbrains#annotations/13.0": {
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
+  "org/jetbrains#annotations/17.0.0": {
+   "pom": "sha256-g5DuC03/f1aLEzbgYfaU5312GlBRaa7Ylk51SCyZDu0="
+  },
   "org/jetbrains#annotations/24.0.1": {
    "jar": "sha256-YWZtvOfkLmyFtDwE/PuCk6Idy1WzyA6GknDOQsAaazU=",
    "pom": "sha256-mb7eKcAzHBlS7uBL+ZeN5TWpDJfi3v/6XgCTNRcZJbA="
@@ -2441,9 +2357,6 @@
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.9.0": {
    "pom": "sha256-bX/zZcDvHNN2+1SxoWyAoh7Vj+tGwz80ULbPIuKxNT0="
   },
-  "org/jmolecules#jmolecules-bom/2025.0.0": {
-   "pom": "sha256-MiFyJtFVyacdi+kJiDx3TF/9n7iuqpUkD1mQfA4275Q="
-  },
   "org/jmolecules#jmolecules-bom/2025.0.2": {
    "pom": "sha256-19pW5hKtkYCw5/uv75E+mZaUIYMykkdbzCTZt79K2HI="
   },
@@ -2470,6 +2383,10 @@
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
   },
+  "org/junit#junit-bom/5.10.3": {
+   "module": "sha256-qnlAydaDEuOdiaZShaqa9F8U2PQ02FDujZPbalbRZ7s=",
+   "pom": "sha256-EJN9RMQlmEy4c5Il00cS4aMUVkHKk6w/fvGG+iX2urw="
+  },
   "org/junit#junit-bom/5.11.4": {
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
@@ -2510,10 +2427,6 @@
    "module": "sha256-kCbBZWaQ+hRa117Og2dCEaoSrYkwqRsQfC9c3s4vGxw=",
    "pom": "sha256-sWPBz8j8H9WLRXoA1YbATEbphtdZBOnKVMA6l9ZbSWw="
   },
-  "org/junit#junit-bom/6.0.0": {
-   "module": "sha256-R98chw1F2mEXtKYNzAYhRmrD332s6I2aL5TXhAYkbkU=",
-   "pom": "sha256-s9mDL1wRu7aw5ihRuTqinSeMOfsadR63cbRtAEohYhk="
-  },
   "org/junit#junit-bom/6.0.1": {
    "module": "sha256-xI2Y9e3P2cVeefrLugEB98G6CIY0ib6EqRYrmaGG0cI=",
    "pom": "sha256-4xXFzLsIchbc4ErnDDK/F2K+KguKQ++B47p4MXpM1cg="
@@ -2557,6 +2470,9 @@
    "module": "sha256-glZnrWqEsMW6dTdSvpqZ4wFL/lKRQ7xmtGdNkbA/pbg=",
    "pom": "sha256-TTngPyCTd29BkwccjN8ZgTa5YWbHtDteN+fWFWudmO0="
   },
+  "org/kohsuke#pom/8": {
+   "pom": "sha256-HvoC08DxECQxnG4li7nHb2JVqPowKg2AAaJTpL6NfOM="
+  },
   "org/latencyutils#LatencyUtils/2.0.3": {
    "jar": "sha256-oyqf+gay9OAcU2D4+d97xdlFSl03PNjzYTR/paVxZew=",
    "pom": "sha256-jwwBU3kLhK9sCTFtVpvRBu4PAIuTk+gLpHj1v2Vziig="
@@ -2681,9 +2597,21 @@
    "jar": "sha256-yrHNZ8+iXCXeQ0jlMimAKCiKh3ugHHfRYZ/kVBYZM4c=",
    "pom": "sha256-KTQ79/n1Jz41ElfEm8EDoHXwsf9SS5tivYSUKZVmsb8="
   },
-  "org/projectlombok#lombok/1.18.44": {
-   "jar": "sha256-xukb/cNYux77Je4YXpWq+bYABD5fgdA712rvwBA1v4Y=",
-   "pom": "sha256-OVHse72PKj1jcndGuCxzpU0+xEqe4l/8L2PGmW6eUGo="
+  "org/postgresql#postgresql/42.7.11": {
+   "jar": "sha256-GYGzHTmTxYcCeDwc3fEKNOSMH0E9cP8ctt7woUNIRkc=",
+   "pom": "sha256-RDynyNg1qdOWYwhwZmhFpwx6io1Or1xS4hB2/KjYNZ4="
+  },
+  "org/projectlombok#lombok/1.18.46": {
+   "jar": "sha256-AfexoBXjPiti1fXzcFMwY1erFBX9GB/Lp3lPXRmMESY=",
+   "pom": "sha256-KU6YfPJrN+2d4bl9MgOQkNJ8WH0OBM6irkd2b6cDiZU="
+  },
+  "org/reactivestreams#reactive-streams/1.0.4": {
+   "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
+   "pom": "sha256-VLoj2HotQ4VAyZ74eUoIVvxXOiVrSYZ4KDw8Z+8Yrag="
+  },
+  "org/rnorth/duct-tape#duct-tape/1.0.8": {
+   "jar": "sha256-Mc7xLd7JedH4bXz3CMQaF9pSPQXGhf1mQunQsq3bckA=",
+   "pom": "sha256-Jjb2bevm4SQ3Yy8jpnubyWGwNjMAnlJSeju8hx9AabQ="
   },
   "org/seleniumhq/selenium#selenium-bom/4.37.0": {
    "pom": "sha256-RPEDRxkvwDC27s5Y8NEPWKpTvCgwVyvb8QD6H3G6vB4="
@@ -2750,71 +2678,36 @@
   "org/springdoc#springdoc-openapi/3.0.3": {
    "pom": "sha256-Xy6nRNQfujUohddAT7/Avgl4e2aMYC+iNEmPOgueCc4="
   },
-  "org/springframework#spring-aop/7.0.6": {
-   "jar": "sha256-0CqeHjCpuFsCxeVLDoZ0WmVwEbHdEkAoubw4fun0OmU=",
-   "module": "sha256-im8Xa0K7hiMpWN5huhcDsFE3afsQcAbWaxpmoXXlnTk=",
-   "pom": "sha256-OmoQ6FzjfxaWCVdWOYXMDkx1Vf9NGCFFwJIPoFOd0nk="
-  },
   "org/springframework#spring-aop/7.0.7": {
    "jar": "sha256-wFA7fzGDaPN/DQ4FV/ZeVyzr32HPnDGKfLyteCSw8oQ=",
    "module": "sha256-89AvInYK4yXmmFU3wvcAsvObVKV9P5gW4++QHn7Z/Eg=",
    "pom": "sha256-5Lk8y4EMmn3hIZ37F8Try0aHVk4NG5OmmQu8OpgLve4="
   },
-  "org/springframework#spring-aspects/7.0.6": {
-   "jar": "sha256-oaamr2rj8Ki8wduUAlVCIz9D/Js9rsiiGwGuT+AByFA=",
-   "module": "sha256-juAhRDtqEnjWDkbAudZDRJdG+rUK1iCLsO35pCyKBdc=",
-   "pom": "sha256-ofanZeP7XYixo2K33MPD1OyeIN9ehelUx6GbkrqvD08="
-  },
   "org/springframework#spring-aspects/7.0.7": {
    "jar": "sha256-qkoiKfTKmF3Zyj+2YMf7dD4lhiUIepl0bTutTBuH8bs=",
    "module": "sha256-MacJLAmKtzKbXAGalvJvskKAI8qzKHEMa/IkZzautKA=",
    "pom": "sha256-s5bd9oyXC2SXtsZZ/td1LUpjjO+b6IvfGqDeciHW7OY="
   },
-  "org/springframework#spring-beans/7.0.6": {
-   "jar": "sha256-Xnic8+fI7nSMJs5q3NdvUMTx32tN7tcFSDx6Ow9tmR8=",
-   "module": "sha256-ahcFzEVHFy/eAq8zRVQmnQu2GcvVRlnHGjeV2obKQ2w=",
-   "pom": "sha256-/Mk5mcn+7Q62o91kJ7Jp3k0b/Nq2rwZb9Kf50dtRld8="
-  },
   "org/springframework#spring-beans/7.0.7": {
    "jar": "sha256-E3db5CaabMguvO5hmp/vFUXJCuVMb7qEoNjG15/2h3o=",
    "module": "sha256-WpbuprqJtLZ37rR3qUCMeM9qKElbzTQNpOfL8OThsGk=",
    "pom": "sha256-iwdvUSMA17GyzxsYWo7MhoRVKfCj4R4vgFWAM4JFWUs="
   },
-  "org/springframework#spring-context-support/7.0.6": {
-   "jar": "sha256-9IgZ2xBhW0FZCHvENVcDaaHvsfOS3fsNzXPsx9bEKzs=",
-   "module": "sha256-O2nrsw1EgEK/xmz1+Minnf9OcI9CvdLUpDMvtiZqJDo=",
-   "pom": "sha256-c1lBO7QFHpHABZE3U8qyTcA9F2F72FOviIMemWe0Uys="
-  },
   "org/springframework#spring-context-support/7.0.7": {
    "jar": "sha256-wqUM7NNCrmvffHCugVDKBVajyoQ1rdY27sOmmcCKShY=",
    "module": "sha256-gKSlvLHRUuSCiaoAs0GTIW/WdsWArB0swJVd1lHQ7WA=",
    "pom": "sha256-C7cTfyhfNu6je8V9WxxqFUogCr5b0GwGy3lzt6T4dOw="
   },
-  "org/springframework#spring-context/7.0.6": {
-   "jar": "sha256-uikg1p2WaDQlwObMNxdxXY7BIlmI3LGmAXgVtwzynWY=",
-   "module": "sha256-s06MP6khFf1yLZF5RKzoFbP0Ees4v5xIRieQ8eu83V0=",
-   "pom": "sha256-MpgB2uZOLWPw5p4H59wzwAxEcAB+r+BkBnc0NnYS/eQ="
-  },
   "org/springframework#spring-context/7.0.7": {
    "jar": "sha256-SiUgUP2FlcWSLE15Vyj4quSV5BFxs6lYsM7jSbXjWGs=",
    "module": "sha256-4tPsjUJvGGWoYOClaCFzM4FG2X6NVFnH0BwcWydKkBc=",
    "pom": "sha256-eRIlh5u6tHmSqBChPvQNbx74EZ2zk7kMOirbv9cREg4="
   },
-  "org/springframework#spring-core/7.0.6": {
-   "jar": "sha256-z7eoJVdIyGxZtzYRzKFo50dts42GIcmSy28cxV81fo4=",
-   "module": "sha256-pYMAlwbW27NyvPAfosNcJIOdqAAQy9Atqz6lK7lpp9k=",
-   "pom": "sha256-FC2hGRhzB/0SAlqQJtYulQt0QhTJt8/Qgl5q6I0wftU="
-  },
   "org/springframework#spring-core/7.0.7": {
    "jar": "sha256-nhwT7W1pACqufrxLfS0dB+MJATovu2OrJmvqhgEil4U=",
    "module": "sha256-kGfzR6oMhumLbEslGecUGTbBfWAplzHukM43Rsu+Xcw=",
    "pom": "sha256-QQ754R/UyLt8a0dUd/Pv4nWIVg0Ye9yHVuYDxGDeuUY="
   },
-  "org/springframework#spring-expression/7.0.6": {
-   "jar": "sha256-FLEaKUjO4TZ+9mG1bXU9xwURm2u1O6v3BKIiHTfu1Cc=",
-   "module": "sha256-S18VYL1hGQdQ1D0/E9Zx6bpwqOjie7X9f1hbNvv79sc=",
-   "pom": "sha256-Aliqm0fCtHyFOWMiaFq4S0bW99ezuV2tQ8wsyBTTt+w="
-  },
   "org/springframework#spring-expression/7.0.7": {
    "jar": "sha256-PCPX62K7P73cCtHX+UvpTRUYQk8cmhtN5rG2kG6NDFQ=",
    "module": "sha256-ByhHw73//Mvv0aQPVU6omdVOSylgzN37C8nXeYQcKSY=",
@@ -2840,61 +2733,36 @@
    "module": "sha256-6apmYMEqVIBrM6sgp+h1Zd5Aq30HXHceyV2v6FAuNJU=",
    "pom": "sha256-eXzUb/4oYGqLqEW0jslgo3irKX3BpFBmgedJ5yLsybA="
   },
-  "org/springframework#spring-jdbc/7.0.6": {
-   "jar": "sha256-c4os6s76074eSNBw5yPe9Hd4tqCdhEYeivjmOeAyPEA=",
-   "module": "sha256-FqtXyCpc/T4HNApA4yUMSdCT0hzkB/QGts7fZDgjUao=",
-   "pom": "sha256-BWMGqNaPzukXRIMWH6tgO0T7TVPnUpw3cVPLZyzpSYM="
-  },
   "org/springframework#spring-jdbc/7.0.7": {
    "jar": "sha256-e/h2DryhRFcGgSXdzvLKGxezFH4B0WGqwjRjYmzRI6U=",
    "module": "sha256-/2Vl0ASWw5H8YB+KLf4qmLVN0k5qwNmfW+GJfpV+U8g=",
    "pom": "sha256-8SmDhJKYsDjdFceJJPh2dO610Wj2QcD+6ykVOpZ2JaU="
   },
-  "org/springframework#spring-orm/7.0.6": {
-   "jar": "sha256-RXxIg34bYH6Iq6a0BW892imBV87FhOKuba8kBR4Hx6g=",
-   "module": "sha256-+N0oGOl1OjfjzRjxNeiCOEIEUveu8rTtviD1OoLAK2c=",
-   "pom": "sha256-t3ludc77ZwyAA/U+P31JfICErwZx/z82Zo9tRITOlEo="
-  },
   "org/springframework#spring-orm/7.0.7": {
    "jar": "sha256-5JuLjuSvDMMizz3y1y7gPaTw72/EsQVxfjLJXlEQVpk=",
    "module": "sha256-9ClPUcJGeeaCFtp53MkxU/KkN0VZ1vUoMlSJChbYWFE=",
    "pom": "sha256-dx+38Q9fpC2+C6+CszkTPtd76FF4vdXltUWWj+9Muy0="
   },
-  "org/springframework#spring-test/7.0.6": {
-   "jar": "sha256-qgmctmbUMLZl1SolRt3wQKjZai+gZVH09FqFHZb7bjc=",
-   "module": "sha256-TQjmIVrfZ+9+0It/ddS3mOzSseK3K0Cj7NaasRucHAk=",
-   "pom": "sha256-CgCscSJxWXL3K8d4h6vbYUyMnaGTM7DA9BTHtJYnCSg="
+  "org/springframework#spring-oxm/7.0.7": {
+   "jar": "sha256-rlui2MmlpqDpx5cgLLcqVVjT/u1RzV0/WYHFJ7u8EXQ=",
+   "module": "sha256-Mw4BF2WqOSdeNYNuJNWCChiCGnukJLD9IrNwJvNLI20=",
+   "pom": "sha256-Z9JPjcmjyDyJRk40CSb5zoP3o79V/vD4k74EpMhZsuM="
   },
   "org/springframework#spring-test/7.0.7": {
    "jar": "sha256-ntX9plILefH1NxSy8weJGhnF/BgYEWn+gdUnLv1zqTQ=",
    "module": "sha256-dKDBLmSAGUqmDOAgab/h9CiCBF9xLq+JcNNtnD/kOdc=",
    "pom": "sha256-H3HYJS5rJ81hg/X+kQ7JWxHJmh14vI/z+S+uAJV42dU="
   },
-  "org/springframework#spring-tx/7.0.6": {
-   "jar": "sha256-ungklrvIeDHgKuUCsAiN4YHLoalRjKiw8v/q39LLgJI=",
-   "module": "sha256-QI7LgWNLJL553bNzLmkJCGiGJdhrAH1GpraHeFKisWU=",
-   "pom": "sha256-FbXCD1y2Ceuc27ATT3I5p67+C2gpE0/2aYwo9erCQUs="
-  },
   "org/springframework#spring-tx/7.0.7": {
    "jar": "sha256-1lF6AWS74fdSWtbxrWIZE7OpzolGDnVYATAxavAir/0=",
    "module": "sha256-DA3dEXu/8StdFk+6/+8HiB7zV5tUg8GZobHd72jnq3w=",
    "pom": "sha256-vLJrAsrnNNQiS13/Ox8d0aUQLxOVSUvN2efnaW6dkyE="
   },
-  "org/springframework#spring-web/7.0.6": {
-   "jar": "sha256-amP/t7dE8+SK0ElXb2NpfWNcMIn1UTeTaOBqItLQRsk=",
-   "module": "sha256-7KTmUDcvJOnZWrpbDk767zqCe3e6HRgBaIWp97QESZw=",
-   "pom": "sha256-HdUgoxjJ7E34QeNjm0kkacchba/NISKT6hmzV8AUjQ8="
-  },
   "org/springframework#spring-web/7.0.7": {
    "jar": "sha256-28kpjYOEn7AlV5H7hrgOmWz8SCgBzkh5SBrXM9IlxRg=",
    "module": "sha256-pr9Z7LzcVY91ZKHvZFaXoI+I1CKQ4/p6I+o7A/qO3D4=",
    "pom": "sha256-MOx1cnJ5tml46fGwel3oSvyzCGm9ba578DeU+/aPlNI="
   },
-  "org/springframework#spring-webmvc/7.0.6": {
-   "jar": "sha256-/I3s681dAvM922+QDns0JBxqD6qCyUWFnFqNVsouDjA=",
-   "module": "sha256-qh5ri6yE7AzFzE3VtsiqSmfK1sKBnjdNavs4C+GWHfk=",
-   "pom": "sha256-Mp9wHqlQGxRy29rJjtL6EExidpHIRSle2cMfHJU1LRw="
-  },
   "org/springframework#spring-webmvc/7.0.7": {
    "jar": "sha256-QcDG7SJEzbzYSplVtLJxfoRm4g6CM1sEPqnOdo3DjZw=",
    "module": "sha256-w09Ehim8rcWcQzrNE2xEK3lnSPqEWHpXwMr5AYmTSgk=",
@@ -2914,487 +2782,292 @@
   "org/springframework/batch#spring-batch-bom/6.0.3": {
    "pom": "sha256-gM/L8eVFdL7J8FGjCk32HQ4o4N3/FqjJyMJ7t2007VM="
   },
-  "org/springframework/boot#spring-boot-actuator-autoconfigure/4.0.5": {
-   "jar": "sha256-YpG7UMOBSldOgn5Vb2LVqmZfdvnXIW2BjxOdbyC5M7g=",
-   "module": "sha256-nD4kwFhyedE3IRt3FECJdDukj0anR5QjL+923fpAmx8=",
-   "pom": "sha256-RAfvAWVnbCDba/ziqg1y9g1VdG/CxJHXqNjV5GHSbus="
-  },
   "org/springframework/boot#spring-boot-actuator-autoconfigure/4.0.6": {
    "jar": "sha256-0reY0C0x++IN+hKPVh5528lqRgpn4LaartHgeCZzjAI=",
    "module": "sha256-5+DeZLqYXJ6rS3H0cBL+k3TSLKQjCQZLrkblz7gbALQ=",
    "pom": "sha256-PVnqNT16smOar38Px1uGP6/K/+558iZiHrZWDagHWXA="
   },
-  "org/springframework/boot#spring-boot-actuator/4.0.5": {
-   "jar": "sha256-WzbDZWHAxi8jvoJDiDXjLbxXa4cdlWMzylslipUT/Lg=",
-   "module": "sha256-aKdDBoI+pTl613aTgemm4cRYkQJrsdLYOICP6LBC/JI=",
-   "pom": "sha256-JtNJpPSVXKpw8ZlX6GPe0ZZfy/b4xt4MQjJKzqNiBYc="
-  },
   "org/springframework/boot#spring-boot-actuator/4.0.6": {
    "jar": "sha256-xbSQIFPGGSPYHm+umGTzlt1a2pI+FFvDOAV7Or8PHtQ=",
    "module": "sha256-zz8RWMQReGk5ILL/XFYV8V9sgGxoWf1xXW51Ib9rPLo=",
    "pom": "sha256-20ZBUJcRF8Yxz6Fx3e7AvJme5Wz8AzNe4CdKuANp21Q="
   },
-  "org/springframework/boot#spring-boot-autoconfigure/4.0.5": {
-   "jar": "sha256-9ApuYF4R6vIbt8BCdmARDdLMzFd+mTRxKmBOVmtEBMA=",
-   "module": "sha256-u3eXKQzRJ7d+ovSWbkncwH1+FYq7JVZwTVBn1VWZkIE=",
-   "pom": "sha256-UQ+7zBylZcsA9wvVZE6WQsDMwnK37Nt+S1PBjxDcO7Q="
-  },
   "org/springframework/boot#spring-boot-autoconfigure/4.0.6": {
    "jar": "sha256-poqaVvGXarnWaecyiJ3p3nPxJi74hU0O/3CAbM+NxoQ=",
    "module": "sha256-6YXllDRI/nOHMoIM7T4wld0j0FA8O0ddoDkIYPNGah0=",
    "pom": "sha256-+MgVd0bpF9d6gx74BPRO+jkrCzd+xFCFblqPOOiVh0w="
   },
-  "org/springframework/boot#spring-boot-cache/4.0.5": {
-   "jar": "sha256-UTkp2yNxLkkGoj5v4vV+lAMpb+7ied9IZ9ZuJ/B+5qA=",
-   "module": "sha256-OBRq2bkMmknocUcfc5dVkd4X/izJpa/n/QeKUFnpB2Q=",
-   "pom": "sha256-zPXlCGGX6zQdvSB2cBPdM8uY0qq4UxuAXKUKbsRr3K0="
-  },
   "org/springframework/boot#spring-boot-cache/4.0.6": {
    "jar": "sha256-Xvw7z9JyvCNZx5ZrCwIzpTOFVti2bnDQn1+J921pkQ8=",
    "module": "sha256-cwmGWzoN9LBShbzdcr/avfJr9DouRA/GjWUvbNY/U1c=",
    "pom": "sha256-Df05Q1FXrCG1IkJGU+MqeRn07OrcaWsI92gCI15l4c4="
   },
-  "org/springframework/boot#spring-boot-data-commons/4.0.5": {
-   "jar": "sha256-b3AI72jF14aH0aHLrse8fE3ba8aVsechiKsopksfgKU=",
-   "module": "sha256-I4i/QSayRxHwuk+qmkJI09wN9OFeUpjAZVxVC1Btb1A=",
-   "pom": "sha256-19Gb6xvrr9lRfB2Pma+HDtaIamxVCenKXV7dvBaPhaQ="
-  },
   "org/springframework/boot#spring-boot-data-commons/4.0.6": {
    "jar": "sha256-x1yZA0AJ1n5D/H9owuC9t4U5KVORexG748dIIf2AKCo=",
    "module": "sha256-FpqETkmT1L/iIqmFhboRwY5MDj5QNjFeHeQnw6wHekU=",
    "pom": "sha256-cIkmnGJ8OlJDK7QazZbFJXViyNJtrlEr9SqwMqNtqfg="
   },
-  "org/springframework/boot#spring-boot-data-jpa/4.0.5": {
-   "jar": "sha256-Z/o3Zp7EjJlrrhDOzThA9QeL7yvx+FSNinIrVIgAm1c=",
-   "module": "sha256-z72IkDFY0z4EZnFxBx4EoDw4aXwpjeuRLr5c89fYFy0=",
-   "pom": "sha256-sxmkEkkEK6x2X0/AaFvripB6+RAGRCjdl9VWnKf1fo4="
-  },
   "org/springframework/boot#spring-boot-data-jpa/4.0.6": {
    "jar": "sha256-9b+aO2Zkd0y1D5xvOhUSBLV2rSdiY4KnR3qEKzI+g9k=",
    "module": "sha256-NzJCn6SaIcI2aoPSHAUoi6lY1E8Fdw9kustG+Br4vV0=",
    "pom": "sha256-ZB3HRzOoigD6+Jky39nbEgdjUEUiBJ++tU6TMhALk3g="
   },
+  "org/springframework/boot#spring-boot-data-redis/4.0.6": {
+   "jar": "sha256-RBuynR37ixtdxMEnrn738nyjeEkzTNl/D2z4Tmkhg20=",
+   "module": "sha256-cR5pe+aRtSYb7Ubi8J8cruaOT6ooLYPSU85qDGTZl7o=",
+   "pom": "sha256-O4N4Q5VUSc5EUaWmUgmMNOKkDy6laFc6Blt/Hnvo01g="
+  },
   "org/springframework/boot#spring-boot-dependencies/4.0.5": {
    "pom": "sha256-bvJiVf9HiNx7c4S7p/oUc2V18TqXZwCgBdrqNHjS1F4="
   },
   "org/springframework/boot#spring-boot-dependencies/4.0.6": {
    "pom": "sha256-jBGAcWlNyHndpnyC1E4VKEUSgypSrpZV06639wabORI="
   },
-  "org/springframework/boot#spring-boot-devtools/4.0.5": {
-   "jar": "sha256-tQYbWOL7OaKBFtGc91Lqt+TOUeOONRP3vZJjrfSPx/E=",
-   "module": "sha256-aeYQQzX4BRZj9LvTx0meP8c12P5dFBziHRGdG+9Bpxg=",
-   "pom": "sha256-RHOVrVPoNT86LISNbJuIfg5eDxkU1iCOHzUxz0Lv2X8="
-  },
-  "org/springframework/boot#spring-boot-health/4.0.5": {
-   "jar": "sha256-/zt+ZaXK37r3pCKsOwFHFm3nHwqe1gs6fwwWwdDqprA=",
-   "module": "sha256-8HyymAgHonBEPdtSAp8TXK0nPo9TVu/bo5DEfGOJ3rk=",
-   "pom": "sha256-FIY96eTwy9G7GkwV3T9fCDl16QtOtHOWf9q9QMX8dmw="
+  "org/springframework/boot#spring-boot-devtools/4.0.6": {
+   "jar": "sha256-CJL/z8dJchpR0P5k7z8YL+uL/0dUNyMtmKyshLOkMs4=",
+   "module": "sha256-c/RKp7S4QqxqvNkSf5J20Bqk6fgi80eFhelh25FdZeo=",
+   "pom": "sha256-a1nFAmKIHhsvv6l4LJ5NtFuUNCNc+5hwFvgbkiWUJ+I="
   },
   "org/springframework/boot#spring-boot-health/4.0.6": {
    "jar": "sha256-B9/U9WmVWI+mx33Dr8sm81Wf+zTuudvHKarXD+VR8Lw=",
    "module": "sha256-fcXG5PabW1ohpYf8Sx5aPXNjykAAzPFrPn37TH9TQ5o=",
    "pom": "sha256-JIK8Q6pTrKDHORU7ihx3yLcC0cFuuxcZiMKNyyaxiIw="
   },
-  "org/springframework/boot#spring-boot-hibernate/4.0.5": {
-   "jar": "sha256-UBmF05RpvQgZsTG8Pg7say6yLDtEXbX/lzCMh7ZiR0o=",
-   "module": "sha256-1vY/X4frq8JDuNM+dihSTk6K5MMGGAjt6YJfTq2Euts=",
-   "pom": "sha256-5Zg7v7v4nBlIcxkkY4MVMF7oDAugFY0h1L540OyH8S0="
-  },
   "org/springframework/boot#spring-boot-hibernate/4.0.6": {
    "jar": "sha256-K9+QwcOyx7VhnsmhgbEErcY0DTzcHNkmkZi3Gde0kqw=",
    "module": "sha256-DlNiEUAIwii9EORDV/Z474azp65r3zGiouwd2mMpiV8=",
    "pom": "sha256-39+NxbrRBTVxjx/3uskqE2756dkWcXXQkCBTZHVXYOA="
   },
-  "org/springframework/boot#spring-boot-http-converter/4.0.5": {
-   "jar": "sha256-5bCS1RcoxrBkuRCLPHSa/ahqo1SQDBZKriIvIQUXcVY=",
-   "module": "sha256-yndK/vQEj/neY/rRRjXX+7sCM3FAvjZ8ce84RqdD25w=",
-   "pom": "sha256-gUzFgFCB32eTI9xG5CXyGjMMvVTx2cFrKnobaW7nGn4="
-  },
   "org/springframework/boot#spring-boot-http-converter/4.0.6": {
    "jar": "sha256-0Bg3tfxz+qaXz6wHkSN45/JPkld0phZm2abXHSD3OUs=",
    "module": "sha256-9T3gk3ktn9oabkugq0TNTrBq+S0aVaDoQWTmfjTLvNg=",
    "pom": "sha256-eeyFYxHVWrO57jjppR+YUBSj29bKEmTX+3xrMUIq0mI="
   },
-  "org/springframework/boot#spring-boot-jackson/4.0.5": {
-   "jar": "sha256-g3dug1XGC/Us+lxvgnEpG1Q5TIqeJxmxgZNlxNUVxto=",
-   "module": "sha256-zvePGdQKHWlKZkVDZYNx09PzhI8FceISEHdlaJYMjj8=",
-   "pom": "sha256-2108yipeTl1W8lqyVVClrAuk4N/uVZP17hb/LjpoWkw="
-  },
   "org/springframework/boot#spring-boot-jackson/4.0.6": {
    "jar": "sha256-gvuCj0wPPkaPBVPy4CVQetIHYdsCUDfOA7Xxf+WZicg=",
    "module": "sha256-h586dKitkvu73X14VSGmRm3W/27UQEP+BK8LBQB9BlQ=",
    "pom": "sha256-+VjMcoMltBsesNMMr9nkOjM1vVeAAr4oGZPcdhdfoP4="
   },
-  "org/springframework/boot#spring-boot-jdbc/4.0.5": {
-   "jar": "sha256-b5/haXopkMN9/1fVEQjOZ5x0i/J0SJtab2tVIAS477w=",
-   "module": "sha256-3HT8p10HNFo3YqVGktFg5zp61eRlXK73z8ZdD9TtGCA=",
-   "pom": "sha256-x51if1ovOQZXxVRlh6qFiIdywHRXgapEuLvJUzO+xuI="
-  },
   "org/springframework/boot#spring-boot-jdbc/4.0.6": {
    "jar": "sha256-oYrz2ByWF1ss5D4nb875vfhCoaAmSza9mzHJVxwDGpI=",
    "module": "sha256-biBCobuiR9as5o31o/Gu15kcUIp5n3VTW3/USdUbFM4=",
    "pom": "sha256-/CLiqJ6jOLoO8a9nKB7yNWqoR/ouh4gszoy3A5Kus9g="
   },
-  "org/springframework/boot#spring-boot-jetty/4.0.5": {
-   "jar": "sha256-4EXPVbdZsl1e9fZeE0miUXKEJZfj2qQ1XHCzhxRXyUs=",
-   "module": "sha256-8OT223quhVkhiZPflyuOEUqjbfz2+J7StvQwOk8tFLU=",
-   "pom": "sha256-N9LXfeapOmK6tfiRaR7mlCTme9KrysMc6pqIR2b0QWA="
-  },
   "org/springframework/boot#spring-boot-jetty/4.0.6": {
    "jar": "sha256-UnTzgSw6oDzFfhLyfMFdwoeG9neHkcPAyCqdrpCK7dw=",
    "module": "sha256-4mWDFed1PPH2RyCqEK5AffWeSSjkJ5LE+LIKlifj/78=",
    "pom": "sha256-Q+gJ3i0cI65mjlXtUVwGiZmN0I1FT1yayCE6cAn4kv0="
   },
-  "org/springframework/boot#spring-boot-jpa/4.0.5": {
-   "jar": "sha256-tlWuBmtQETuiftGuyihAl4Waza1jmrmV8zms4NF9QJ0=",
-   "module": "sha256-0fSvI+ZSm7CAP+G3AmTfGPvafz3EYphBGiYksT7HZ30=",
-   "pom": "sha256-Ley9UptOQBMnFmGXly4ynXO/DylW909sOR8ZYgYVPBg="
-  },
   "org/springframework/boot#spring-boot-jpa/4.0.6": {
    "jar": "sha256-mUAc2uMd6T/+qxoQBgpvMmR35CxElHviWnTx0CPxMfY=",
    "module": "sha256-y8RmUGoAJUVvblfwGIbBDQoAi1HXksCqx9qIo9R0AkI=",
    "pom": "sha256-NVZtuu86oUErjwb/N6R6TM5037KX9C/OFwyK94xxIcw="
   },
-  "org/springframework/boot#spring-boot-mail/4.0.5": {
-   "jar": "sha256-lPlQSIptdVo26BMUYkQQlHL3Ql2UPA0NyOKnkYnItPc=",
-   "module": "sha256-SlP7plJtf+Rp41jRh3ooOS6bOPHyn79uJso5x+k89ZU=",
-   "pom": "sha256-pb3SmgF8seTZ3hZ8oC0NYCW+tkzDAIX2dcdSiPI6Cgw="
-  },
   "org/springframework/boot#spring-boot-mail/4.0.6": {
    "jar": "sha256-Wj7WNsIoDNhZTeaK96Qb6OBeCEgaWHJSWnLvPqXeSIQ=",
    "module": "sha256-heajTkW1sZaRP+cAmE3kt3gN84fC8nWXt2SKh032Zrk=",
    "pom": "sha256-NRw/lTOtuVTuR/9GtDSbdq4cx2yytjeKyJED14o2dOs="
   },
-  "org/springframework/boot#spring-boot-micrometer-metrics/4.0.5": {
-   "jar": "sha256-TLeoyiGxejG11rbKHlV8RmsPnO2AvV8DWbWq05DbAAQ=",
-   "module": "sha256-DObr/E+fYc/RB2jVtdZqMYC4JRf5Rco27JUSUVVMvRs=",
-   "pom": "sha256-xWVr+W0ZhlCFJUFzGDMsSuj/M50WaMvqA0nmXH3U+RU="
-  },
   "org/springframework/boot#spring-boot-micrometer-metrics/4.0.6": {
    "jar": "sha256-oh4eQVwearMlKzdFEQ8HF+YCy2sf+lnS8qKbw6tFvbA=",
    "module": "sha256-9o864VKvFihqLn4/f3QwPUbuMZRFTGM1YwE3k5yBmcE=",
    "pom": "sha256-IrB33aHDIz1IK7pfRKwud2FJdH74FE8tZhgh2Of1s6M="
   },
-  "org/springframework/boot#spring-boot-micrometer-observation/4.0.5": {
-   "jar": "sha256-WenzbuLzSSr+DtIaD4H18uATG4mq8AHqAkStPpyTmz4=",
-   "module": "sha256-w02uiCU/liaS1AskA2xNYgvKXroAhcNI5HF0Tl9+Zmg=",
-   "pom": "sha256-ADoa4NDZhDw/fdzTpe8Tn8VhUj3F42R5h29iPhSNKIE="
-  },
   "org/springframework/boot#spring-boot-micrometer-observation/4.0.6": {
    "jar": "sha256-NoS0eVWrgLp5aRigdhC3lX9KZjZsO2e1G/jrTNxt9/Y=",
    "module": "sha256-CLCuExDKJBvfun588BlRbR5mE+RAFVCaK7DRN52DD78=",
    "pom": "sha256-RV+LN9C1vU8LGZSpY/WQ0Zb9zmk3Aj+3krV/g/bOuKI="
   },
-  "org/springframework/boot#spring-boot-persistence/4.0.5": {
-   "jar": "sha256-rdkhkxIbbZKidVckrX5ZYXt3K1QdS876+W5VLuR4psc=",
-   "module": "sha256-esde4n/ycSJyU5KNa5HLVP3nGAAZ8jtgOMtdBPBiBGU=",
-   "pom": "sha256-beGbItPt8/pnTlBpt9ODuw0LOQ4uPDMMRybw4csLSx0="
+  "org/springframework/boot#spring-boot-netty/4.0.6": {
+   "jar": "sha256-zDKvk4oVc7nAW75exGxSiK9Qb1q81YLL2GtD+jdJNuQ=",
+   "module": "sha256-nR4c2ffHPIFhEqhU0zoXp9U6KnthLrE4cIjum+Km/Vw=",
+   "pom": "sha256-jbNZaAe5LMszFwb9eT5qVkdc9kcCcQCgswa0+pMCj+E="
   },
   "org/springframework/boot#spring-boot-persistence/4.0.6": {
    "jar": "sha256-DHCLoZUBJizwdTl6fAihGsj5PnRb+dvjfiCaEvRkuDQ=",
    "module": "sha256-r9QtbAOphazN+IkW6wp1rPc5cGkzTSuHuKXfIozoXSw=",
    "pom": "sha256-FTNxPSkRQCL8v6IrB6BIwvEcgjPuuM8Uoz1qF3ANUps="
   },
-  "org/springframework/boot#spring-boot-resttestclient/4.0.5": {
-   "jar": "sha256-0Nu4LxKzGj6rF7CO3bUy4NSNqqaUuJ33Xv0dC2HB9z0=",
-   "module": "sha256-mFd1PKMGaf9AZKha5SRgVzwR1A/8AY/J4AiuRsOU72w=",
-   "pom": "sha256-qn4ig5RA8OUfl83bTGbebeHCJgte/zLpad0Bkh9EUjg="
-  },
-  "org/springframework/boot#spring-boot-security-oauth2-client/4.0.5": {
-   "jar": "sha256-GCHgkdKqFXskn7vaKJSFSxSbp+tSpN3/vZIamZU2fyE=",
-   "module": "sha256-tw+3vfVHv48dShvuLKEreO3LwgY9yGutmwRiP9Shw/Q=",
-   "pom": "sha256-p1vXO0fdpfljbFpsP8YJ2214D+G1YYVullYkIHESkw4="
+  "org/springframework/boot#spring-boot-resttestclient/4.0.6": {
+   "jar": "sha256-Z1+kuOIUjSVnpJgHCfBGwCk3su7AYhPqIevdZDNlSvw=",
+   "module": "sha256-Q5XbyvZsQIFhIBrUXTEizQEZWkc760s77W+J5cwBS4c=",
+   "pom": "sha256-4IRX/6HH5IFKIJJ4cAOJdPgxMwRMUPv/siCWXnhexqs="
   },
   "org/springframework/boot#spring-boot-security-oauth2-client/4.0.6": {
    "jar": "sha256-1DU0Gl2vnwi49F8cYM26ffL7wmuzJh4r/gnVH0QkmRk=",
    "module": "sha256-0Qbr8cRHZTcmlLGfYKfS9WiRD0lTdUY2JBWF5rDajvE=",
    "pom": "sha256-c8oEN6nDPlAjoVZpSGBO3zi7ujxHDQp2UyAZnyKHExA="
   },
-  "org/springframework/boot#spring-boot-security/4.0.5": {
-   "jar": "sha256-KvkFbACKn/Ue9PvxVk9IxVAkjgpyscHOUiDOmJ0lrws=",
-   "module": "sha256-/a84dupJHYtK0r1DOnxwUVE9VlgVRtxwpAsgL0m4j7w=",
-   "pom": "sha256-V+KXmVxKafeSk/VfLSTlSbKUMatlO1AI19t2PYUgvzU="
+  "org/springframework/boot#spring-boot-security-oauth2-resource-server/4.0.6": {
+   "jar": "sha256-g0/lhlzM6qfeB90gEUzO+i4IdnAdlb2gzWcI+24KWGQ=",
+   "module": "sha256-l9KgjLRFB4OrOAx2MSg5AxOKnm3mYWiQsU7Q/zaVyyo=",
+   "pom": "sha256-kD66Ajkrt0QfrTNIJUZCFhocQQ3R3A/98z9Sf2Ei3oo="
   },
   "org/springframework/boot#spring-boot-security/4.0.6": {
    "jar": "sha256-8Z53UqUaxUA1r0MjGxNoPtOG/u2AcDtGcE3XrTH1TdA=",
    "module": "sha256-dPnj2lsPJDGqh8saZVzZCBFkYsjHnLKs1ijXLpuobVM=",
    "pom": "sha256-Fj/H9vboSvt+UvAW1E7obk9Uue7o7Hzrsh634AeWp9o="
   },
-  "org/springframework/boot#spring-boot-servlet/4.0.5": {
-   "jar": "sha256-L+eFWHEQoPKAigBNv7MdkJ2mqS/vCrsUvrHwhbgNvnY=",
-   "module": "sha256-gl9Ko191aYUSHpADKTqrKJJozGbQHeF5k/U/A7qHZuU=",
-   "pom": "sha256-ZCf/UvRQu5uvWt/Xt0FHVIbepzn7OIYV51wSOMLbaAs="
-  },
   "org/springframework/boot#spring-boot-servlet/4.0.6": {
    "jar": "sha256-8vdeveKW4Q4Bu4jrcBXerfNu+InlUmcXYzhmRU0SULQ=",
    "module": "sha256-mYK+6u+nXQEZrI2Ba7udMr71G/6L1lcoPwpQ1buCK4M=",
    "pom": "sha256-P9khjiKxsyjAmb+ZXWiXTHLaUHn1SqEaZIefC8r9n1M="
   },
-  "org/springframework/boot#spring-boot-sql/4.0.5": {
-   "jar": "sha256-NTOGxbO811TqLsNUmQjxuAMYbm3gHNYkiUf8nQAwZH4=",
-   "module": "sha256-33V7RQ0ngNaEr49Z1jw/M0aymCVo1cLRDOjHdNeyILk=",
-   "pom": "sha256-FStk+cNuyPr1+UgWzp2jSwxlFEl1PRU5rCLqdIoN3jc="
-  },
   "org/springframework/boot#spring-boot-sql/4.0.6": {
    "jar": "sha256-qpjLpqAZXOCmzEjgdfN/SxFYfZHxAEs7N7R6WYl95hU=",
    "module": "sha256-fgsylQzf5YZIGManC72BIFObjEQETkfR6Tb6YgIo/1E=",
    "pom": "sha256-7iq2bArFrXm45V30YHZSMEQwxlmkvXfXu3+CI2ZLkhI="
   },
-  "org/springframework/boot#spring-boot-starter-actuator/4.0.5": {
-   "jar": "sha256-+0rWxCv4xgrSOKDWSmMHAwfVwMWRVwaraeyrazV3z24=",
-   "module": "sha256-hf1AvazZv/quR+usGbUwgZzSZnRQmoJkwtyAbTZZ7TM=",
-   "pom": "sha256-SIelRt+2bSyuc1xCXIaR1N5RKcpaTP7PU2NkhhYr0Ng="
-  },
   "org/springframework/boot#spring-boot-starter-actuator/4.0.6": {
    "jar": "sha256-4dx5kjvCgVrMTciMmFcVU0kQr1Z99wf3W5bMou1pKoU=",
    "module": "sha256-MIgnCjjAnUJvVQswzpKY5FkZZveDDyf8d0t5WPmYcII=",
    "pom": "sha256-bRD9MM4RRxr0n5hu03wGjoFN5Slp4ev7yTgYkMI87vA="
   },
-  "org/springframework/boot#spring-boot-starter-aspectj/4.0.5": {
-   "jar": "sha256-gk8CJ1Js+VTLZMuuk/8wC4r5x/iSLDAEJgFpHFJUOVY=",
-   "module": "sha256-ovzeS2pTjsEN/vUfKXnqxfYKTQxbchAbkGUFeKeBLwA=",
-   "pom": "sha256-89+92CbsVCWjSMmUsEHh9RhA4hiTHRYho5XtO6Lrd6o="
-  },
   "org/springframework/boot#spring-boot-starter-aspectj/4.0.6": {
    "jar": "sha256-kyPUz7mV5BF6upePeJXPc1jo1fS7xPKecIUUmvUmuF8=",
    "module": "sha256-3WEyUXxut0b5SAjQMbh48D+wDF92M8JN3dy1utfnCqw=",
    "pom": "sha256-j974hJTwcl6d8Ef/u7QcHpJUIcgW7SM71Vkzjc1RSjM="
   },
-  "org/springframework/boot#spring-boot-starter-cache/4.0.5": {
-   "jar": "sha256-xPD6MdHyQPE308OGL96myYzck/tIZVIvZG6w49eaXrU=",
-   "module": "sha256-ShKk9X/zMRA7Ld7UbGsHJ4AAg93Fju8AUUwCIHJDKUU=",
-   "pom": "sha256-YTBcFxFd9tcpd0xYyElpOfIQW6Mz4ui21Xjl+9/Lo5M="
-  },
   "org/springframework/boot#spring-boot-starter-cache/4.0.6": {
    "jar": "sha256-TwC//0/eZTD+8TsjRbLDIdi62dZr36mz49Ly2YQ0UlM=",
    "module": "sha256-f9S3UUkQ91vN4+CAMTIwgLPnKeZH4zAlMO0hxzgwrno=",
    "pom": "sha256-33ZRZAhRhLAsXFMZfYGM945W5C43hAxNSOTdJJ5Pqoc="
   },
-  "org/springframework/boot#spring-boot-starter-data-jpa/4.0.5": {
-   "jar": "sha256-QYaJ0aqNPr4feqd+Ccg7hO5x8DBESNSSodwQPmivoBs=",
-   "module": "sha256-qg6B3Wopo8RRI79rUkMmzVuJIeMLmZYSzfgyQAGOYsA=",
-   "pom": "sha256-zL+BziYDNKDNvLOtZ77w55JKacyEHcjXYzDInQKydCE="
-  },
   "org/springframework/boot#spring-boot-starter-data-jpa/4.0.6": {
    "jar": "sha256-pKIkkzH6LSZ8GddIQTLLgYvvVqSHT2mIQ5ZOCzTdzEg=",
    "module": "sha256-OJQByWPujiZbIopCKERVMqGHy44XqQlop7VFCBFKRcY=",
    "pom": "sha256-HQKBg5nWlrjMGCHv9zYpSMpbVL0nsiOzoY9pM13Sblw="
   },
-  "org/springframework/boot#spring-boot-starter-jackson-test/4.0.5": {
-   "jar": "sha256-PnrYCe4q3Vc2/IjzEZ4e2Ep/5abNRtCuXGCNYxCtT7s=",
-   "module": "sha256-/tk4IvR65XA/mkvbvXiTfUyjuDYHUc8NY8hSpLmYogI=",
-   "pom": "sha256-OCy+laUiq/+7XO6HLP6uMN+LYd1cG4jAAwDPWB1gqKw="
+  "org/springframework/boot#spring-boot-starter-data-redis/4.0.6": {
+   "jar": "sha256-sCsOVuT3qNjTKHrVjSqhI9OT+h7LRIHmMqlRMp57Qr4=",
+   "module": "sha256-s31Fek6gwPQEoXjoA3dm1ApmNtwWjlF4jgXjDcchbNE=",
+   "pom": "sha256-7t1GsGi93k1TIN/KDOMdxDlKCj4Y7AvEOKjQOAq7UeA="
   },
-  "org/springframework/boot#spring-boot-starter-jackson/4.0.5": {
-   "jar": "sha256-KVJ2HW0xLuzSDRmZD36q5uYQ13Q9QFN+7OrWWmhaRtA=",
-   "module": "sha256-imXCQ/OKu+ytQ99qRmoKUc3U7kQERKo8knhaNoLXRiw=",
-   "pom": "sha256-vugxymtllOJzEf5bOKsu+mv0O5WSUZnt93zxeLyg+U0="
+  "org/springframework/boot#spring-boot-starter-jackson-test/4.0.6": {
+   "jar": "sha256-Z63wfUndUCYqCe6lX+2a9SJUxFfUypH3P61W/z+/5vw=",
+   "module": "sha256-H2DJ1djZzHEaODrrWs8Xl2yugops/3e9NloONLotCx0=",
+   "pom": "sha256-BptofvesxlFwn8bNlry+ZR9qOZ9oQxhETekAeGMXYkY="
   },
   "org/springframework/boot#spring-boot-starter-jackson/4.0.6": {
    "jar": "sha256-eKP7zjLkG5GFo+oyJ19JRSms6ZV48+wQWy+gPfIEPoM=",
    "module": "sha256-iYpsGqtA/1hnzJBsrTj9pWUqzQV2Rs5atUyjFgjluks=",
    "pom": "sha256-GHxcIdzMFNqR/lNhK4RDBzbOeJV7UbAcFy6B9t8PfxA="
   },
-  "org/springframework/boot#spring-boot-starter-jdbc/4.0.5": {
-   "jar": "sha256-Bxv0TFLnBvVD1BEQ01XIJ8lv4F4KE+fojfupJRBNP10=",
-   "module": "sha256-lF308Q9IeJ4KetOwdBbjFdFPWK9/QJl/JZVE3NJhy4A=",
-   "pom": "sha256-mJap4X+uZcTdBLaEJT0RGnxze3etHbC+HL9JmzpK+O0="
-  },
   "org/springframework/boot#spring-boot-starter-jdbc/4.0.6": {
    "jar": "sha256-DNlKZR0b4gnHAb5OzFm0cVounFPzs1BpAMd12vqaa/E=",
    "module": "sha256-aZ3F+EsxRaWJ12xZiEgIRf4o6w+fFYjIL4h18cO7sGY=",
    "pom": "sha256-Ef2sEl0pz2eloQX6OAqjvUylAixU4zyerEA9DrI+AbQ="
   },
-  "org/springframework/boot#spring-boot-starter-jetty-runtime/4.0.5": {
-   "jar": "sha256-bLBlBmQKkPKmkmLaOsLQKYNGurS6YiK2EZMbnSBmfyo=",
-   "module": "sha256-Xa655ERP1PZevI2OntCmSQeEZYdmRs5wcljanb8rN2s=",
-   "pom": "sha256-IfJ/WWiX3fc67l4qIItrmLsd6XaHTRRzUQE/Hp+DYHs="
-  },
   "org/springframework/boot#spring-boot-starter-jetty-runtime/4.0.6": {
    "jar": "sha256-pfitfR1NOxbyVlmuMNSZ34yATzC9lOMu0IbZhD81HGc=",
    "module": "sha256-0aQHWfR9NDMkJcU6pqA0lnue0VXzAx78vgM4hc5x84c=",
    "pom": "sha256-JgxqrAv6fTQxbSVaAjyj8cm0cTChf98KWQdBbnrODV4="
   },
-  "org/springframework/boot#spring-boot-starter-jetty/4.0.5": {
-   "jar": "sha256-NTtm3yyjsAA9Xbwhl6uN5COli2tys2VdS8x+HMR0DNU=",
-   "module": "sha256-5ZSShdDVpyTc3k1xtuYDFTGg3EGmlHy0PWqXQxbranU=",
-   "pom": "sha256-EtgMkBECuQVndyMJuce68k8wxAnAwNoeukEmbEv0Ipo="
-  },
   "org/springframework/boot#spring-boot-starter-jetty/4.0.6": {
    "jar": "sha256-vfIUPr20MUqUyOU8Sy3nkzrQDfAE57zbxjzl6GPrp2I=",
    "module": "sha256-Cc8ESGjMBSr1HWYYXEFOD/eljBl/7we+SeJfQ55f5LA=",
    "pom": "sha256-was6gstwWLVvRaepZJfCJsE2IjhSYtN/h9QjSB439b8="
   },
-  "org/springframework/boot#spring-boot-starter-logging/4.0.5": {
-   "jar": "sha256-rGR0l5i6NafPdz9hVFrP/i/qQobsJHPNKORCBoMYcnQ=",
-   "module": "sha256-y8zFLWMIyRZ0CuMwxrYGeHKKWP5gYD5iXwBdXk5LDuo=",
-   "pom": "sha256-Y6siluSj+HD8EzHBALzy7PHuCs7gYzGAenQm6XaQEe8="
-  },
   "org/springframework/boot#spring-boot-starter-logging/4.0.6": {
    "jar": "sha256-q9HaQq9a/E9gZUlP07UNGkeMdiHOoLAMM+8OmcCYu5E=",
    "module": "sha256-+y74WT19aUD72/et5Y5ejpu55SdfcYU1tRoJz8Nr72M=",
    "pom": "sha256-zCPEfsM/R5YiF9KqqFfnZ7K2CeR0r0xHQaCA8J0U5RU="
   },
-  "org/springframework/boot#spring-boot-starter-mail/4.0.5": {
-   "jar": "sha256-6LKDVzYDW5x46nD87AI/UNZob3r3GyHl4Lxki2S68/Q=",
-   "module": "sha256-04ei6aSWY9vNzLORZnp1kxh7k9PZ4kTupqG6dKSwdCM=",
-   "pom": "sha256-Cl/vxOVFnqbJ7rcJCD6gbpOvtlsVIlnTi0ledQxS4ek="
-  },
   "org/springframework/boot#spring-boot-starter-mail/4.0.6": {
    "jar": "sha256-UElncCl254XSvsgXFVRqxlQNqhljKANqSsmq33M+cvE=",
    "module": "sha256-KBeHvJSNqwJDvYZCoAUxHiQDQpB8xvNNsZUmWboS/Ps=",
    "pom": "sha256-ZVB4iprq0S3MakZgz2ygOW12FbTJ9Ownzo8k+z4lAaM="
   },
-  "org/springframework/boot#spring-boot-starter-micrometer-metrics/4.0.5": {
-   "jar": "sha256-eKN6qHjDuJmSn9F9MfPVybltiCp9msuwt/YtFU0PS6w=",
-   "module": "sha256-J1bzBNduhB0ey85UapIN/l2+Q2OzTDJjh+QqufGAWD4=",
-   "pom": "sha256-yv4T4PHHSYyzcs7oGG5FW5ycIRd4C+cjjtEheudyJQU="
-  },
   "org/springframework/boot#spring-boot-starter-micrometer-metrics/4.0.6": {
    "jar": "sha256-fj2hqdra1U4Ii9dk1L/GrwYRrVLuBZMmb71JppRtIAg=",
    "module": "sha256-HsT6zkwuSdWl2ECYVp0bfEqL+ggpXN3+jn3VyVFJSVE=",
    "pom": "sha256-y8Y/eRvvv14lLxxkmDVIbzoLjbb5IdRxH3mYPWFEoj8="
   },
+  "org/springframework/boot#spring-boot-starter-oauth2-resource-server/4.0.6": {
+   "jar": "sha256-UbjOmJ3tRrJNh08QD4BAYPQ6+JBqmFnPrTMtTI7uJjk=",
+   "module": "sha256-cg1MHYw2hAdL0lUq108nlyP0d88jW5Sjl0ff8yMXwuk=",
+   "pom": "sha256-ZdAUhWebD5Ji7TIlllZhUk1Eduu0TfHavVhvOYUlF8U="
+  },
   "org/springframework/boot#spring-boot-starter-parent/4.0.5": {
    "pom": "sha256-lEUWG1cN/NEp8jR+nVQORBScsLzjaDfGaMiujY2SuhI="
   },
-  "org/springframework/boot#spring-boot-starter-security-oauth2-client/4.0.5": {
-   "jar": "sha256-2npZ4Ptw/v1Q7H82F+wN0/q3DLYEq+MbitSzz52Yqgc=",
-   "module": "sha256-HR2Lldu9A1foZGgf5P5KBvwLo3VRu7ViUbZHBtr5bHA=",
-   "pom": "sha256-xSWdpZI/pr9Ex3+eBbKreU9/M1U3ULrH8XiYY30hn0Y="
-  },
   "org/springframework/boot#spring-boot-starter-security-oauth2-client/4.0.6": {
    "jar": "sha256-dWVPTnIYDw2V9KD4W1KDZbnz48eYZQCC9HeXbWynPs0=",
    "module": "sha256-Kul7nFqZa8lpJiMLblGvJ4y6fKsjdXftXZxZn64PeYw=",
    "pom": "sha256-TArxVjJpNf6f3lxL1EVgHD3+hctjEWBK3LpRpWBGWqA="
   },
-  "org/springframework/boot#spring-boot-starter-security/4.0.5": {
-   "jar": "sha256-vVLfph8wHNtcj7JFrsN+IatQX4Bh7HlaswAUXET5GC8=",
-   "module": "sha256-7ljECSWgZkK7bk8kJeDGhpb/7QptzC9bWxsXlABj3dg=",
-   "pom": "sha256-B3VApe/+gB1wawC+6vHz2LDJdrU+vxlVT7DYJpeeFxI="
-  },
   "org/springframework/boot#spring-boot-starter-security/4.0.6": {
    "jar": "sha256-lN8pM8M4hkfyPWT44f19FdO3UthoTpH3xYJy06DbcOo=",
    "module": "sha256-vS+pb96/b1KWYsesmeARgXnUkOgsuG/6tQftvIdVpQM=",
    "pom": "sha256-FpMnWMU/l8cV7EtV4E/xJMlZ/qTFzwiqHqR9jUEsWME="
   },
-  "org/springframework/boot#spring-boot-starter-test/4.0.5": {
-   "jar": "sha256-4b73IrDoAEqbCzXrS5RTD0FfTANANxJ9xwhArwfKDX4=",
-   "module": "sha256-aU97P8FaIUjnqW0tpyNl7SKNgLQsLhK/LDup0SoTRB0=",
-   "pom": "sha256-TfgEU07Kd/mcTqi6FlLimeLUGmJMvXkPN6vpJpGPFo8="
-  },
   "org/springframework/boot#spring-boot-starter-test/4.0.6": {
    "jar": "sha256-cGjmKaC3nIOO1FT+o3yUyxpqxwW3wUjJAueOj8ZjS5k=",
    "module": "sha256-x7Ao3P6DtaPqEqhD0yIUFv8vrjM3nzBZn7FnO99Rpjc=",
    "pom": "sha256-6xRUlKzBKtHJf0K6XVIfg6lfxvzj7moEz79u0beEJfk="
   },
-  "org/springframework/boot#spring-boot-starter-tomcat-runtime/4.0.5": {
-   "module": "sha256-oQdzmpqroO2E8jpexs2mQm6zthG5YmigrXSAQMvM8B8=",
-   "pom": "sha256-LkSkuryKUzWvsMfcUyhY536Mgld7AVEOrq8GCYVN0gI="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat/4.0.5": {
-   "module": "sha256-chY21Ng49AyQj6gDKtuNGcr5w5dk5+hg0ocqvjah4yM=",
-   "pom": "sha256-J112yINLJWrc5LimpemRYxude6PvJdfpdx7eOiMnOU4="
+  "org/springframework/boot#spring-boot-starter-tomcat-runtime/4.0.6": {
+   "module": "sha256-Rd2WTXoZTrPCc9rMp+wzg0yxCB9mPRbhAFjTIpjT88s=",
+   "pom": "sha256-13+msogwDX79ta9NVsN1gEyMdJnyK+cSB8f+KBjcFfk="
   },
-  "org/springframework/boot#spring-boot-starter-webmvc-test/4.0.5": {
-   "jar": "sha256-CK1cjli/E5euhiWX8zx+uQVQypRK69PK8V5/lOTk0xs=",
-   "module": "sha256-LaLAC42sWh+YAGVgy2D1Clro1WMMUtlbMlwvUyuk9T8=",
-   "pom": "sha256-o8QNXANbKHzbT3fuxi5rcaAB1bi4X14IFLuuFAIm3Xo="
+  "org/springframework/boot#spring-boot-starter-tomcat/4.0.6": {
+   "module": "sha256-V2Qa88iDPTRJv40TjGLn181apaq2OJA4I367/hCNhOw=",
+   "pom": "sha256-7GqIX6+fOc6dpB6pCl6n9O1ul7cpjD7VPpN5mN2pZjQ="
   },
-  "org/springframework/boot#spring-boot-starter-webmvc/4.0.5": {
-   "jar": "sha256-pZ7SgV5VMZV3JmIKX2yA0uRvjD7yuLNchJxmHnO3ygY=",
-   "module": "sha256-SAft3PkbsLnzWyEJsRL9LYY6U/FVAzzO1DmvUFe/AJY=",
-   "pom": "sha256-+Cux750W09j47YTjggpANO6pP/ecml0yxmnJvSVhrQ8="
+  "org/springframework/boot#spring-boot-starter-webmvc-test/4.0.6": {
+   "jar": "sha256-UkSG30xuEZbYgaEq7jk+0VXm5f2F8zPqNgx6IGsjKuU=",
+   "module": "sha256-TiCssbbg8A8REhgAM9da0IgeKbS61C4YLgQ+UX+MMXE=",
+   "pom": "sha256-1bP0oSvMtFavRtSsUCP74rwWCxuXFg+ep+Id7Gp5QR0="
   },
   "org/springframework/boot#spring-boot-starter-webmvc/4.0.6": {
    "jar": "sha256-oyO7HXLWgKnkkr3PE3Ma6f9EO5bM5oByrCsT/h/o/4I=",
    "module": "sha256-nC/rKLUgABlp+uQu8ETXzOnpyuBrrcrzGfbSrKq/ZEg=",
    "pom": "sha256-1Ekm9hJiITwpCk8UjN4RWQ2OpFg7Dsac6eoOWmSYnCg="
   },
-  "org/springframework/boot#spring-boot-starter/4.0.5": {
-   "jar": "sha256-pmr03CZ+d99I+RHs4B3IJbbJB1pm0ZlLBn2D5E4vKoE=",
-   "module": "sha256-CkG9g+QE0GVpH0dgGdBaRGVolQAW9JAgolh1ccORJnQ=",
-   "pom": "sha256-7ldQxBwxDpMvIrbURdLv5RCfoxk9FMeE0yM2JxDg128="
-  },
   "org/springframework/boot#spring-boot-starter/4.0.6": {
    "jar": "sha256-TLDtHPJTqpO26Ao51p5opI/0oB1gw8EnUzEytGvbeQo=",
    "module": "sha256-tlAmA3gkjwJ/U2cH7ZsA/GV90073q8UT7Rf9HcDfhrM=",
    "pom": "sha256-VYOks8/DVqVFmqNlgclxOzKgX3X+H8euWa/EiNvpteY="
   },
-  "org/springframework/boot#spring-boot-test-autoconfigure/4.0.5": {
-   "jar": "sha256-BfbPymp/EEutZGqzE66l7yI0ecZVK7/MPNBN7iavpjo=",
-   "module": "sha256-ANhn06SD6UEja5UKr9LAel7cr8r4kEy5L3vgPkUHZE4=",
-   "pom": "sha256-TQHqcZysbCQMKNGGdm5VIeM9G3vqOW1Pi+o8XRGjKbc="
-  },
   "org/springframework/boot#spring-boot-test-autoconfigure/4.0.6": {
    "jar": "sha256-3rGkq/6r7RTvb1AbWMEhXwoki6JP+e+IZR4Wd0oy7ok=",
    "module": "sha256-yEWv+wC4cVp0UzmT0kMfy+wEFB4itJNSgusjs2U+VB8=",
    "pom": "sha256-8lgs03ToHn+SCFUjtazHKCsTuv+11nz2MIw/FQfuNwg="
   },
-  "org/springframework/boot#spring-boot-test/4.0.5": {
-   "jar": "sha256-0PPe126cMTLTpI1zTSn3HznkMlIDbnW3CQeEBR+Y6Gk=",
-   "module": "sha256-9ZoSksLAwzebEHalBdl52Eiu0ZJAM5mbf2+HZU03WXs=",
-   "pom": "sha256-0R9Exfc8O7YtEuLQbhrnGVUozg3VyP6N3SuxnsPslfA="
-  },
   "org/springframework/boot#spring-boot-test/4.0.6": {
    "jar": "sha256-M3VwbfoLAhOOXO9CCL1vJY1FuQ2X+vz4Wa7yXuImdFU=",
    "module": "sha256-WIapyoStv+wkGfj0Qc/lnEs7HIGMgZ0bS+q3DsSejCA=",
    "pom": "sha256-FcjmJwNI75St23jDa0M+lFUSQc3iaFDmE/pTrh/rZbU="
   },
-  "org/springframework/boot#spring-boot-tomcat/4.0.5": {
-   "module": "sha256-u/9+4v8k8rj7pyZVOv6CZSxmFZtY+4HpxsPp7VlIp1U=",
-   "pom": "sha256-C4oUPDVfdW3kR87TW7KLUpIwVSBKz+VhvLwBBBhZYfo="
-  },
-  "org/springframework/boot#spring-boot-transaction/4.0.5": {
-   "jar": "sha256-ZP69yrJ8TBy3TMUl5XbwSWodG2tXtxhZzJ2h6omMdTc=",
-   "module": "sha256-zMYGoJzy5mD2I2d5fXvHzrvFacSXFnKPxD/l1louDsA=",
-   "pom": "sha256-CWRUdz0PoFA9F/Y+WKuXfFU0spSsB4QekvM4zTQbOCg="
+  "org/springframework/boot#spring-boot-tomcat/4.0.6": {
+   "module": "sha256-xKFl5IJ1qG9aria+dU9styLaryrML08eDmE8tNu1V5k=",
+   "pom": "sha256-tyljBZKDF0U9+NPI2BfCEKV6ZlOsd+e2hhqW+lAWnlU="
   },
   "org/springframework/boot#spring-boot-transaction/4.0.6": {
    "jar": "sha256-euVoXLftyeDXiLqqbAytTvY8nWgmRG8gWA9vCDn8qpA=",
    "module": "sha256-N1yXLk2qzeHZeiYt9rIkgryRpHekzLMfOonzXkYXKIg=",
    "pom": "sha256-yWP9XRLyMjIYPYFg0TxDqWNtyS3WAuAiCiSQArRKf2I="
   },
-  "org/springframework/boot#spring-boot-validation/4.0.5": {
-   "jar": "sha256-uOkSZCLvtxZBYM9rjIaZ3dWJTnrpXnKg2TW5nC0X+PQ=",
-   "module": "sha256-l8a48NDpNzEo6mGSEiUL5dKnHEGZOQMD7sYb4nD+/Pw=",
-   "pom": "sha256-+DfORx5rzvLTysH99N+x7Dy2n+s3O6g0t35OwFhWg8A="
-  },
   "org/springframework/boot#spring-boot-validation/4.0.6": {
    "jar": "sha256-YJQKdr0ZxsW+4pZZR3JNZyJSodH0DKd36cvQnbTE45U=",
    "module": "sha256-PW/rw1OerubQmyEBo6KLIuiAMsjstZd567gYPr5U6Vo=",
    "pom": "sha256-WDirBaoRrkZ5AcpF8nVJXaFx8SGIOJm3jZovqPyR11o="
   },
-  "org/springframework/boot#spring-boot-web-server/4.0.5": {
-   "jar": "sha256-IhNGF23diNbAdzvbPTeUitm8iDJlhix8k2XdmhY9rC8=",
-   "module": "sha256-ThZ750hM82Wvlp5gEo8h/cZVC8Ll0uiIhRfc99UY0sg=",
-   "pom": "sha256-AzYb+NRqQPePMCbt0j+kS4n5OKlqa6ghqRd0IvlhweQ="
-  },
   "org/springframework/boot#spring-boot-web-server/4.0.6": {
    "jar": "sha256-113MRd17Ca6YFtdKrnctwirH/ubKaejglPK2kyKdxVY=",
    "module": "sha256-f0Ko/l8l5NaRjRme/JlKi70MbmJ7PIPRSsqfdlIeTvI=",
    "pom": "sha256-cDeuiAq1wCpBbIJmunlHCt6HceAdSGTMQIaywEWJwGE="
   },
-  "org/springframework/boot#spring-boot-webmvc-test/4.0.5": {
-   "jar": "sha256-R538t/BlE0oY0eUzu5GgPZtJBGZuzv/R4bwm8WdyeqI=",
-   "module": "sha256-YsVEOXv0J10ANDlv03Sg3X2/hGEBpJ8RiXdVURTKp+c=",
-   "pom": "sha256-cBGtc5BoOOUOpiTg/cgIAL+IdC9p7TVNeF7I6BzduI0="
-  },
-  "org/springframework/boot#spring-boot-webmvc/4.0.5": {
-   "jar": "sha256-NgX2/4unZaV9oih6Lu2rnM3lR3cIZJe9ij5eOBn+hwc=",
-   "module": "sha256-mB8l1qXAUxe8AIjIYtVy5sQX0v0fB7LKb9ZXXFdMwAw=",
-   "pom": "sha256-9eYQJ0LP0OMIHb+dyBkNbgiUAmUcRFao+92hvKsfIXA="
+  "org/springframework/boot#spring-boot-webmvc-test/4.0.6": {
+   "jar": "sha256-uzN33LXlKaJESH9XLUx0d0yCLXVA+WEGbQO+SnXAdfY=",
+   "module": "sha256-S0dm1vVp0dDSGLVtGLCg1FDgviMYnEAtFUnLTSU4d90=",
+   "pom": "sha256-9XoPwKw9Imp/hR/xDh1KO7JLx/7yGvHqyCttN4uchdY="
   },
   "org/springframework/boot#spring-boot-webmvc/4.0.6": {
    "jar": "sha256-YaH+gYlEIC8nXGO87dA0nUMzDh9wDsZ0RbPFtbHL3/I=",
    "module": "sha256-O4c3vqlQQf7sAEio1x2DvJj591PQ7j3DIP19DDnXP/g=",
    "pom": "sha256-xKzJ6ix3mvrP/fem+NlldIsIofUGDplbdWolwGleYOc="
   },
-  "org/springframework/boot#spring-boot/4.0.5": {
-   "jar": "sha256-CRcVjECloS9ciip5Os4uVWr00Es2MqOpMhDuai3n7ss=",
-   "module": "sha256-sjTRpuGTghi0OJKaUo4Q925pAMXAkE86ZX+mBlh/BaA=",
-   "pom": "sha256-wqg6Q1ufyW7N9WvYOy6nEyxWNDrnSU+D3x95CfP6MDY="
-  },
   "org/springframework/boot#spring-boot/4.0.6": {
    "jar": "sha256-Fj0Md8x+i2otUj5dDrw6/oONM9yJFixhOnWmO8GXueY=",
    "module": "sha256-LvumSxeZAULgBmh7hCmniMzvx96PZLGygsmFz0gnLNM=",
@@ -3412,37 +3085,28 @@
   "org/springframework/data#spring-data-bom/2025.1.5": {
    "pom": "sha256-0nf8VDBSUR7WZe6wWu9zpph8sC6UW3LwcCjcLfJbUiw="
   },
-  "org/springframework/data#spring-data-commons/4.0.4": {
-   "jar": "sha256-zLxgnB2KwPrsQ+HyoZYIr4jlyrjr4FIq5/DRYHUYK7o=",
-   "pom": "sha256-az3p1O8l9lLg2Ef7Z+pv9VIqaiRXghJHDvG3utdnBkA="
-  },
   "org/springframework/data#spring-data-commons/4.0.5": {
    "jar": "sha256-t1yVe3mEl0NbkWjJZ3+uPFysWDHRutzygLK7TFexLk8=",
    "pom": "sha256-wBu0IJebS/Xkaz1jDzrU+SWnz5bJPpO/I99UZm+8Oh8="
   },
-  "org/springframework/data#spring-data-jpa-parent/4.0.4": {
-   "pom": "sha256-rqEMXjN7ztapeHn2TDGg6jxywqReCWC7fHxmo6qRfdw="
-  },
   "org/springframework/data#spring-data-jpa-parent/4.0.5": {
    "pom": "sha256-TuMhqrXLxzj0EhephMgfEm3Abcqu708jjQLm8PJdQLw="
   },
-  "org/springframework/data#spring-data-jpa/4.0.4": {
-   "jar": "sha256-u9SFwrjtxn6B37gQe6Iy2O3pAOeLDpj6GyNn15xdPd8=",
-   "pom": "sha256-7JHsTDEJlp91YRxKfhevu97Cx5zBKJaBsmJMZylA/uE="
-  },
   "org/springframework/data#spring-data-jpa/4.0.5": {
    "jar": "sha256-r2Ddw59w3er5fh3ZiVzTV8iEqC9+hj7ALolHrabWBRI=",
    "pom": "sha256-Mt73to2AFkbOABPG7VYnsMNDYESG/qPgzxdngWjRkfU="
   },
-  "org/springframework/data/build#spring-data-build/4.0.4": {
-   "pom": "sha256-C9+knC7YaPlEpNiY8fdsG73JOnvk5lUZBzjZPoCn9oE="
+  "org/springframework/data#spring-data-keyvalue/4.0.5": {
+   "jar": "sha256-Ua0MGVxqAPUuF7ljQNVClPzkwHvViNql2tt8HvzmXhU=",
+   "pom": "sha256-B/rTDESU5wkwXG/Hv3RS/bOXXJSATtyhdAQqlWjqv/o="
+  },
+  "org/springframework/data#spring-data-redis/4.0.5": {
+   "jar": "sha256-ZebC+QD1Im3XFCn79BNtWr5785NB6TAUcS56siI5JOw=",
+   "pom": "sha256-Tpnt2lXXjWRF/WNGyPsFh3bGN35IdUzbe362vfBxcfE="
   },
   "org/springframework/data/build#spring-data-build/4.0.5": {
    "pom": "sha256-ev1THh08uRqgSMNaLTqQsHRHD2A3A4T4KtUQz6D+DaY="
   },
-  "org/springframework/data/build#spring-data-parent/4.0.4": {
-   "pom": "sha256-oLXdlevaSEKt//NWw4kIrwBTXJg7QhJCG2hj7US1zeE="
-  },
   "org/springframework/data/build#spring-data-parent/4.0.5": {
    "pom": "sha256-Mvp9lqiOeaG8q32Jxl1Iq7677UZUmMNAIHU/8r/nxGY="
   },
@@ -3469,81 +3133,46 @@
    "module": "sha256-x9gJrWe019T3wGUAEMGcjOQnsJQ7RMBVl8tCKiMlcM0=",
    "pom": "sha256-7brA3IB3Yq46m7M7EtQDVo83pDYYjchBh6CT4iF9jeA="
   },
-  "org/springframework/security#spring-security-config/7.0.4": {
-   "jar": "sha256-hjHqfVEx/9GOco5VzMBukU2gVCMI6o8BZpbf8hT9OYQ=",
-   "module": "sha256-5Bbkdf1ZPeC7lI0ReD81ENfziYc2FhKWlD2dffJkx14=",
-   "pom": "sha256-BIC1XOe4g38svsXUB7VMF+ZMTU/uIvq3EhoVWaD4P2U="
-  },
   "org/springframework/security#spring-security-config/7.0.5": {
    "jar": "sha256-NoIoX4ZoGpO921wU2LLfoRGqaAmxlbjBLRiXwXgdL94=",
    "module": "sha256-fTZbY5dpg6QWLRq4N0D46CNJ9iM6iW8LqWlETw8SYCw=",
    "pom": "sha256-6mNVLZ+Y+OLiEybsekdlCHyNqHpCcZf77VFtAGo5NLI="
   },
-  "org/springframework/security#spring-security-core/7.0.4": {
-   "jar": "sha256-8XeusAo14SmANQJidUd2gXnp+v6FsWkZVMUf3rSMrz0=",
-   "module": "sha256-c1VF47fmg9Vkh0+m17/fmRYz2k48fqg8ssnncokfZOI=",
-   "pom": "sha256-dZJ124AFx57y+V9BvChiqBIbUib5StblYShLY9ZB/Bo="
-  },
   "org/springframework/security#spring-security-core/7.0.5": {
    "jar": "sha256-NEv77YAlAxeBIYy9eJH2uf11DU9SySP3WUjV57Efwuo=",
    "module": "sha256-pjJ6Wq7uRpiAo5PMLzmGk9s6uLVqvJV+z4IxUrHsQyA=",
    "pom": "sha256-cuJGjbvjbWDarVC8qq6ZZFyTa8MBTRSCkwNSJSjIc+E="
   },
-  "org/springframework/security#spring-security-crypto/7.0.4": {
-   "jar": "sha256-4vJ/3nXx263Ny3GEVI0btR+eH00yec4Z8cIyix9n7Rw=",
-   "module": "sha256-V+3hVSOoltCIO6+ydU4Rr0GqifDYwQRcTCs7Af3Tres=",
-   "pom": "sha256-ysjQzV11YbyiBuHek1aQTHSJHa5C0odiSLDo2e4uQ8g="
-  },
   "org/springframework/security#spring-security-crypto/7.0.5": {
    "jar": "sha256-+i2+fOauqLOwzIK80JtbTvAwzaxRuF5U14XYXxo9Qtk=",
    "module": "sha256-IaUCjbPfuL49RoQICpaXSbMdHmYn0adVIYUTnSmzPtg=",
    "pom": "sha256-50txeP5doBSHA6JFcTsxw8fN6/5v6rEJUdB5MBHiyEs="
   },
-  "org/springframework/security#spring-security-oauth2-client/7.0.4": {
-   "jar": "sha256-TpmsQEyCj1oTdVhneTz1FKWxMasF7n8GMJTCeQRXjdw=",
-   "module": "sha256-wGZ4aHKdaT/m+8TnLvSzzhYLCTzlhYyzlUT6iShk3/Q=",
-   "pom": "sha256-IVAWYfdFM5riFFZCPEc1wJBay960Np6G2cYUp6gAFOk="
-  },
   "org/springframework/security#spring-security-oauth2-client/7.0.5": {
    "jar": "sha256-nFvjqT+rKut1Miq2hLCEX3jGJEZFAOcmh+XWjSUSsk4=",
    "module": "sha256-uPZvxFdEtMuBXUtKJ57korquM7CXwhVO+kf5+NfjPoA=",
    "pom": "sha256-Q9th/QSG4fh/EBCinu8z4nj6gaRpjIp+SNZy/Jz1hWQ="
   },
-  "org/springframework/security#spring-security-oauth2-core/7.0.4": {
-   "jar": "sha256-DiNi7ufWwZt69gbx6x2qNeGEL6kqEmflY8IO2sSf6KM=",
-   "module": "sha256-WX+cReFTh6gP8lAEbtiGRWEAv2R8RA5Xvc+4rPEPjgM=",
-   "pom": "sha256-yq7LtCZY5XEEqPwdnHo7B340YhNXNuoaPgAaBmLI4A0="
-  },
   "org/springframework/security#spring-security-oauth2-core/7.0.5": {
    "jar": "sha256-Pl06hVVD1LgFVR0WhafOAezDLHu4T4VXmlb92P6ShuY=",
    "module": "sha256-mENEQPwA4xu3xwju5QzjEJIMu9MP87oDw8Kgje+5hrU=",
    "pom": "sha256-Q2S1oeFdcgmFkC/jeByJ4bhMSj3A3uzaLGI3z0UMd7o="
   },
-  "org/springframework/security#spring-security-oauth2-jose/7.0.4": {
-   "jar": "sha256-benuV5qZDZDvFi3/7irKMip7XbK2RVpfSq5LldZAqdA=",
-   "module": "sha256-OfuTuhVhk5jxVPiYtm0W+yyO8clAFMubyLWjuIQlrY0=",
-   "pom": "sha256-mQQEKtXyVu0qPcl8FF0H6Lx90sbWXBhZtnBTTTQnGE4="
-  },
   "org/springframework/security#spring-security-oauth2-jose/7.0.5": {
    "jar": "sha256-bE8eaDmy+pYMiWGz2WSSXkSJbLiDqvrI9FaIcBZXcDo=",
    "module": "sha256-D0NL0/pc7UAvmJgDXJ9LkZhydiufJLtEo7StQdC3qVw=",
    "pom": "sha256-oko9gTJacKysAY0dSzh5yo8u3iT+khZTCwFQ7nv8wh8="
   },
-  "org/springframework/security#spring-security-saml2-service-provider/7.0.4": {
-   "jar": "sha256-41gyFFUCsk3+3f9ZWF2l8cvIQ5tnrkEmWY9aJ4JIF9I=",
-   "module": "sha256-jejb6a1SnXnKvcwd2+PZeY/siVR4Y2NNOBnl27l/mIQ=",
-   "pom": "sha256-MvKnUq1dtFpypFPyUJOiASQsOFxx3ZdbXvDcw6qnobE="
+  "org/springframework/security#spring-security-oauth2-resource-server/7.0.5": {
+   "jar": "sha256-iUJKSLJuFQfe0Zl91A6B2hygXx+TaucaHK32q7rWCek=",
+   "module": "sha256-jEaCx4p170AIPsDmsBn8azmdT+Erbrj9nlNdk9Yirg8=",
+   "pom": "sha256-Mg+Af1yMbz3p0gU7Tj6GnEIT8ODmLwmWBKoQltnM428="
   },
   "org/springframework/security#spring-security-saml2-service-provider/7.0.5": {
    "jar": "sha256-WcyVn9nxQllnKIS5Iy4ZpcApTVwu/rxd3Mp1HHhG7VQ=",
    "module": "sha256-3bICxIwovrzwxAYoFUvKBe5PkTevJ2wyplir3pVJcQw=",
    "pom": "sha256-rwaJoeb+ZLQTDyuITdJaE1JWVKJQ1ELhE/cXMxDSllk="
   },
-  "org/springframework/security#spring-security-web/7.0.4": {
-   "jar": "sha256-YskkdJkQVGuILglpkJpz3jJAAY4S/dJ2b9lxQ8PzAK4=",
-   "module": "sha256-IZm9UnV0gan8YpKvEzrM8Q5Z3WcGaQfqf2Qkpxd4QRU=",
-   "pom": "sha256-+IhMy+gQttN8gIKKQBbCIar156SRjpVAxSGsxDPlFlU="
-  },
   "org/springframework/security#spring-security-web/7.0.5": {
    "jar": "sha256-RhbxOv4jNgDfrYz6TvFHLDeKCApsv1FnOcd52SZ+29k=",
    "module": "sha256-cmRiwQN1ted8DGmuEHZAStYA4emOAI0gPxFBILv3yuk=",
@@ -3557,11 +3186,6 @@
    "module": "sha256-0sRMKo21d0nDvzqGTFeUZeQljWy1g3DT+fNqKRQexno=",
    "pom": "sha256-kgg/9irYXyiE1+HZ5AApij2Fqv7YuG8mj+BJjMiNe3Q="
   },
-  "org/springframework/session#spring-session-core/4.0.2": {
-   "jar": "sha256-TCUhtxtwUbRTE0FplOXAzs9Uoywcf9BqeYdcF2LO40M=",
-   "module": "sha256-c9tqrz+vBMSGmmD1u0iZ2VIKXPxbadcXF3WF10ypxzk=",
-   "pom": "sha256-9MtAbZJovF1frUfLX6Xde37kujJvCdpnGJbMvY/vi+M="
-  },
   "org/springframework/session#spring-session-core/4.0.3": {
    "jar": "sha256-wc0Fx9Lsqtc8uECYcQNLg0O5a4Mel6KB935gxL2HtnM=",
    "module": "sha256-xpMUyi/JtsYHBDLKmzkwIA7XvOWt/Em6P/9jA8uzkJU=",
@@ -3581,8 +3205,17 @@
    "jar": "sha256-v8yh9rLEoNTg/YUoj3y9qUg68kFeZtHbacJmHDX/UR8=",
    "pom": "sha256-fftfinQkB6hvrZXwM6zdAp4DIRgHAyB3bScXmTlXMAY="
   },
-  "org/testcontainers#testcontainers-bom/2.0.3": {
-   "pom": "sha256-/IQ6LTIby99a5ugFEYESr/69A8fl+IJTKp0XIx87Xyc="
+  "org/testcontainers#junit-jupiter/1.21.4": {
+   "jar": "sha256-kt8qb9Z8MKy1s1IRGFWAM/cRx5c/q19FlyEf8/0T9BY=",
+   "pom": "sha256-HwphNbP+f3N5YcpDBXSZQ5bqjY5OCR8BUUd0EWsJEk0="
+  },
+  "org/testcontainers#localstack/1.21.4": {
+   "jar": "sha256-4aNPKc9LvTf+E/s9Cz8oc77J1WHidM7234xD3c7XU64=",
+   "pom": "sha256-+Sp2eIP57TTFgy6YMBiwWi/8PSmENzZZvaHCgHGMeaA="
+  },
+  "org/testcontainers#minio/1.21.4": {
+   "jar": "sha256-yUF6P2YNrBNgn7MoAy/jwEeYCbEs9nLeT3giQzuC2io=",
+   "pom": "sha256-3iRZURWiCFa66GlMj5cUY6iGnv0y9W7NHzZdbjMuM4U="
   },
   "org/testcontainers#testcontainers-bom/2.0.4": {
    "pom": "sha256-Ua73WDIROPjgGuJ2k4FJLj66Aew2jgM+yAgcHYchStI="
@@ -3590,6 +3223,13 @@
   "org/testcontainers#testcontainers-bom/2.0.5": {
    "pom": "sha256-u7oTdgIfv04UZjph8QzRr/FKXXT7VfGhS+b9beg9fu8="
   },
+  "org/testcontainers#testcontainers/1.21.4": {
+   "jar": "sha256-6oGpyjN7uufug/NyuS1VFAx6uXa85z/xt58t0VHKlhA=",
+   "pom": "sha256-ucSUsVkj1/2U15O9Hn1FiH91A1AmXq7r9+KJGRgDKHQ="
+  },
+  "org/testcontainers#testcontainers/2.0.5": {
+   "pom": "sha256-eIOaqo402hxIPetX5PODqARaus2lVJvHmEDyV5SWMQM="
+  },
   "org/verapdf#core/1.28.2": {
    "jar": "sha256-hHsNWsnv+nbTENuS37jhGmfJT3AnH1SXH8vHWjWKvwE=",
    "pom": "sha256-E2UJcFzRbZjVjKoPotfmIWArLKh1vNGXwk+OfuVWNg4="
@@ -3646,13 +3286,163 @@
    "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
    "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
   },
+  "redis/clients/authentication#redis-authx-core/0.1.1-beta2": {
+   "jar": "sha256-zFbtsIs9+FYs3awQjcphkH0hzErQTeBen10bAQWDkK8=",
+   "pom": "sha256-ts6SnYo8uaOsuaueqQioOyDvMVbVTdNYnxkkMir/+yU="
+  },
+  "software/amazon/awssdk#annotations/2.44.12": {
+   "jar": "sha256-4oFB7qgB9O1AWWmK2RZScNIaCRWIVeZMRm9kLIBJY8w=",
+   "pom": "sha256-AJXd/hbqAysb+4zkRUKoGSa34fU9gxPlIJmOJmlzr0E="
+  },
+  "software/amazon/awssdk#apache-client/2.44.12": {
+   "jar": "sha256-mlPS2KyquIX6CLTVH/d16tSZLSV9uPO79+OWGbSDdic=",
+   "pom": "sha256-aTAhK8uWiyt5xdVe+LQPPddXrdM8sjARFl34SILT/xc="
+  },
+  "software/amazon/awssdk#arns/2.44.12": {
+   "jar": "sha256-jo39bipMtkbhSmg10tTmywGQES3xNQkLmSajWWf06Zc=",
+   "pom": "sha256-Sl1yEN103BXCwg7GaSAMVOIIvuTGN2xz4WvCl2EjMlg="
+  },
+  "software/amazon/awssdk#auth/2.44.12": {
+   "jar": "sha256-C9l1zEt7NfN08/pPz4xqgSuzxvFHXe/+6XxCuAcp6M8=",
+   "pom": "sha256-TtVDyi/o0tBvOvvzzOqf05sCiayOp4pwuix8m592X3c="
+  },
+  "software/amazon/awssdk#aws-core/2.44.12": {
+   "jar": "sha256-Cmbm06Ii9pohu4kcevUcggnQ7oOQA6uDKpwPaySG1E0=",
+   "pom": "sha256-7IHrHG54/AJhrZ2a4a6or8h8N1cQrcGU6uJiUe8URw8="
+  },
+  "software/amazon/awssdk#aws-query-protocol/2.44.12": {
+   "jar": "sha256-0VsomlUT9HTZfQQ0AvTvRRX3+ayYp2CF2ZwNp/U3O2Q=",
+   "pom": "sha256-O7NUPDGVpSpuLbTxKJQU5+Y220n1DKe7hfHH4Xb4JyU="
+  },
+  "software/amazon/awssdk#aws-sdk-java-pom/2.44.12": {
+   "pom": "sha256-6aq/S1Ga8j34WuqqD3jQ8WfrlDE1arB4pAoo4/hkki0="
+  },
+  "software/amazon/awssdk#aws-xml-protocol/2.44.12": {
+   "jar": "sha256-UfkKE/Om50iH0P5GZWzCtdjtdTWtCVP1ZF5DG4vEdQI=",
+   "pom": "sha256-Cnqfbctx7Q5yaHnCBjvJTqV/hDG+IG0o8yegN0l2uBc="
+  },
+  "software/amazon/awssdk#bom-internal/2.44.12": {
+   "pom": "sha256-u+Eo0vgfUD29dFzhPAzbUtF5GYb2lQjDGCRC7YXJ8Pw="
+  },
+  "software/amazon/awssdk#checksums-spi/2.44.12": {
+   "jar": "sha256-ckFEv8hiVTmc37UzevnMMWG8hAeCSfF63wXPvB20N8Q=",
+   "pom": "sha256-wRzAXcIAO/HuChGHVfcRU2dencawkKOvI1wmddSJN0c="
+  },
+  "software/amazon/awssdk#checksums/2.44.12": {
+   "jar": "sha256-hfW4QJnL+YXAyE9blIWzzjVsq66Pl2rIJKHQ1nZ3ymE=",
+   "pom": "sha256-+7aUu/bijEpYQfyMEx5VVXLxO5a6H0kzHnOs21/GB2o="
+  },
+  "software/amazon/awssdk#core/2.44.12": {
+   "pom": "sha256-rG4x7WVYFUyROBLnDYF7LLo7frtVb9geCRMqiVpxJ+w="
+  },
+  "software/amazon/awssdk#crt-core/2.44.12": {
+   "jar": "sha256-gdRDol4mkNXx8KyCvkOBU7G69H9h1/7IyupeouWTnS0=",
+   "pom": "sha256-01FLRreyaB8IOrgdGP87UZwqrWgJ29upRIYTf+R4PRo="
+  },
+  "software/amazon/awssdk#endpoints-spi/2.44.12": {
+   "jar": "sha256-K+TLBkoCCI4U8W7794HOW1i1k8DJB6CkxNY4GglpNqw=",
+   "pom": "sha256-nzQWR5ibhp9ZR73JDVRh94UsiWVMYEKfjkBkuGNxUpw="
+  },
+  "software/amazon/awssdk#http-auth-aws-eventstream/2.44.12": {
+   "jar": "sha256-KGBgQnz4jlSDDg09WqXeUReej9xpj/z3teSnlzI9/AQ=",
+   "pom": "sha256-cbrpm3aUpBFK48471pPm/skiwCzFsi7KNl2OkxxZ9Ps="
+  },
+  "software/amazon/awssdk#http-auth-aws/2.44.12": {
+   "jar": "sha256-8S8feYgRf/nijeN74HP8dMyywegpOt8eKJE3yUmTjeM=",
+   "pom": "sha256-wx5lDYsIuAeNml/bYkl9Ql8mE7X6qFgJIXMF3mT60HA="
+  },
+  "software/amazon/awssdk#http-auth-spi/2.44.12": {
+   "jar": "sha256-q2WiSUh7CXMBJ+5UH3iFcWg+NP/zbUfoufnUIEvRHfM=",
+   "pom": "sha256-g9cA0oxfMhX813jAOZSD12ewMkyJEhpGR9KsKP+wXmE="
+  },
+  "software/amazon/awssdk#http-auth/2.44.12": {
+   "jar": "sha256-wMxKJFzNWB+MZ5Fv98+/5dz7E3LNu6/V102l5psHM0g=",
+   "pom": "sha256-L4I3rHa/Drzr1tat7O5PaToM5eTcr4zFbRycqPXMukQ="
+  },
+  "software/amazon/awssdk#http-client-spi/2.44.12": {
+   "jar": "sha256-ozlMTxJMc3TVrkIg48q8WOtb6qmmb8hW6W3/Hnh6Qfw=",
+   "pom": "sha256-Th0btRuNPLMgKCxKkfC2pQADss7XMVj6PtdC5ZJBJ+Y="
+  },
+  "software/amazon/awssdk#http-clients/2.44.12": {
+   "pom": "sha256-AMAllIJqeoRy4WGgzNd420E9MG0cHG8KB+Kb3W1cFBk="
+  },
+  "software/amazon/awssdk#identity-spi/2.44.12": {
+   "jar": "sha256-rB759gQBMxdCbrQcu8JO/vIodxQ6eCDGs4bHkGw1WX0=",
+   "pom": "sha256-dywfDsIRjdzOxc3LE/pR1z5pfCLMRxMVXP8Za0JCziI="
+  },
+  "software/amazon/awssdk#json-utils/2.44.12": {
+   "jar": "sha256-4Pf6nzTAJZch4tQs1eHP4RT/MWRZpWYOeqNkpLpoyvM=",
+   "pom": "sha256-/KWAguxnrzk66bNRnymQsZMyYlQDB0bGrfzaJbdCWD0="
+  },
+  "software/amazon/awssdk#metrics-spi/2.44.12": {
+   "jar": "sha256-nzVqfvzwKsvqj/coNBGyfHXa8Ehtz1Z4o63T8vPKCOs=",
+   "pom": "sha256-2m8158qrO6dRcxSuVDb1zbyAYVznvhvJlXoTaLwrKZ4="
+  },
+  "software/amazon/awssdk#netty-nio-client/2.44.12": {
+   "jar": "sha256-rJh7qcSNQ0ig/prhJ21p/Siu48stQJa8b97SM49mNK0=",
+   "pom": "sha256-rNFCrg8aZIc0XqFv2oApFxKhT6rnaF4eEIbUq3NqzRs="
+  },
+  "software/amazon/awssdk#profiles/2.44.12": {
+   "jar": "sha256-Kx6TKfH4v3Wxg+SDqgaPnDwPwct1xRM1+/umhE3nJUA=",
+   "pom": "sha256-OSQE2QrEbn0nKw3hoy/siBzc7dZRnhWM+TXXzYc+YWU="
+  },
+  "software/amazon/awssdk#protocol-core/2.44.12": {
+   "jar": "sha256-EDGHvu4Wk/iqx95Ar96EW/jI++uLFCNqMGuz8NnTa9M=",
+   "pom": "sha256-8RE1x3/18q2HrRAtVsAhTZqorbvfEMiaKP5GS002El4="
+  },
+  "software/amazon/awssdk#protocols/2.44.12": {
+   "pom": "sha256-sXFppss5gFFyz1YF8ODzwLjt2/Pzq7ZnNORB8M6MgLw="
+  },
+  "software/amazon/awssdk#regions/2.44.12": {
+   "jar": "sha256-tr9NUZngH/tXZ5pj+gIu09BXiUC5LaGbgtMztcOTpqQ=",
+   "pom": "sha256-1C61PAQA0Q9qiIU1PPVZg1eTLZIE3vcEztYYQhzDoxQ="
+  },
+  "software/amazon/awssdk#retries-spi/2.44.12": {
+   "jar": "sha256-Yjk1vfTGzynInuWhAuPcZq2JvZA3iNuONBGjlPWs0Oo=",
+   "pom": "sha256-urULW2J9WM+NxMxo9qKH/uuy2WhsRBVYWTnl+QQBwTc="
+  },
+  "software/amazon/awssdk#retries/2.44.12": {
+   "jar": "sha256-0s/sTut3aHoY/rHfn5zzQ1jVQ2VvPiObFr83M3mXRmk=",
+   "pom": "sha256-Z8ytRLsOjArtjN7fPb2EICqoa/bw92cjd3uF39XxqPo="
+  },
+  "software/amazon/awssdk#s3/2.44.12": {
+   "jar": "sha256-zD0rweY9ofs2JRdXpwh6+hFNPLE3wijOFXdu7EjpQDU=",
+   "pom": "sha256-+MhO62JJBQv3zUIO/b6Mh51qd7pMoXbG3xb4CgadlRc="
+  },
+  "software/amazon/awssdk#sdk-core/2.44.12": {
+   "jar": "sha256-nF5A607EUcHz5UwwK744j1d9sg1ijHZE0uSYJ/DsrqE=",
+   "pom": "sha256-YrA+OPBGeNHgG7Bh1M6SAHFq3Zb3PG5nNCuMgi1xVSI="
+  },
+  "software/amazon/awssdk#services/2.44.12": {
+   "pom": "sha256-wcZvElJeVfmTMXz/DepM49uLwhw2K+SquiUCldfCeeM="
+  },
+  "software/amazon/awssdk#third-party-jackson-core/2.44.12": {
+   "jar": "sha256-2f0M26qi5lVbiHZu5GR0rq4wma5L8EwxveJZrMjFnro=",
+   "pom": "sha256-poG1vigc9QsJUwJyUOULb1pSPfoBPUKbKlQEOnU+W/k="
+  },
+  "software/amazon/awssdk#third-party/2.44.12": {
+   "pom": "sha256-rFyFjy89XtctHEiimdkxLXesJyg3QmusqCJ1F9g/GCE="
+  },
+  "software/amazon/awssdk#url-connection-client/2.44.12": {
+   "jar": "sha256-JbtxDZkeUgJT5uAoa/thyVL+vjdA5fsX0pClf0NWEIM=",
+   "pom": "sha256-1tkok2cObTh8JhQtDsKb+j6QfmMG7nIKHsYluOYP0Bk="
+  },
+  "software/amazon/awssdk#utils-lite/2.44.12": {
+   "jar": "sha256-Q791PCxZ5aHJr/+SayveJjbssZ/57kwUUWpCcb4Dezw=",
+   "pom": "sha256-8PXvziEjsDmXqo32zykQ9A5ETW7wXAd7qNoUC+v2IDE="
+  },
+  "software/amazon/awssdk#utils/2.44.12": {
+   "jar": "sha256-pjzwTkwYwouhKLi78HEFyq2nfcPWNPt3OFTgMtVgQ1I=",
+   "pom": "sha256-gqYWH77dpD4y70LHcAYZQ0IHGlRuMy0JxwmnYusoP68="
+  },
+  "software/amazon/eventstream#eventstream/1.0.1": {
+   "jar": "sha256-DDfY5pYRfwLDAhkbgRCw0Osg+kEvzjTDomnsc8Fs6CI=",
+   "pom": "sha256-+UYMt5Sgp69oJ377V2lWno5mUVJQJ2w35ip+i9SyV8w="
+  },
   "technology/tabula#tabula/1.0.5": {
    "jar": "sha256-0xB/NyGu3/bPO8Ob+XnVZLvQV75gVrNUsMcHSKN9O0I=",
    "pom": "sha256-mGSPnQ0/apzUwEEAVK/5AHcjGAy2Mk0Xe9ULwUKF1iE="
   },
-  "tools/jackson#jackson-base/3.1.0": {
-   "pom": "sha256-SJlqUQiUU3caUU8YO+xxEVba/8voy7FUISS8HuPzXGs="
-  },
   "tools/jackson#jackson-base/3.1.2": {
    "pom": "sha256-cLeSujP055WEWZ0gJt89RjdNbDcOFVWE4g3bqYLsKrk="
   },
@@ -3662,21 +3452,11 @@
   "tools/jackson#jackson-bom/3.1.2": {
    "pom": "sha256-vg5eRYB/TeVRTR55M/rPc4gSGz3ZvzGjqz+HogBlCqI="
   },
-  "tools/jackson/core#jackson-core/3.1.0": {
-   "jar": "sha256-TdOD+WtRubmsS3S98cFQ3wEARD4dofukgPV9oJotzvc=",
-   "module": "sha256-xCmkd4tW+L6sZhHi1m9wn/WzNSvVq6XKttqqz/1ydug=",
-   "pom": "sha256-gm7btuGKf7kydoYXFtS6mvtIEOLa+TXQbYPa80+cm1g="
-  },
   "tools/jackson/core#jackson-core/3.1.2": {
    "jar": "sha256-u7AHY/WZjwOibyHkftUA8lPH/FwVj6PopB2/l6p0Fv0=",
    "module": "sha256-nTb0dEnZ6TnNEHcOTaPYVc6h9KbSfVBJX3YQTp07n24=",
    "pom": "sha256-PHY46PnAnIkkT3coVSEJNvC5rmAHlUl9as3tpyOn6rk="
   },
-  "tools/jackson/core#jackson-databind/3.1.0": {
-   "jar": "sha256-G/VFSh1Ymifdu5HuFvMfFpsIUwhD9S9eg/YsZQxkUWs=",
-   "module": "sha256-GD86rez6To0WF9ffgJKqYhtoP5jGBAP6MzpMwQq8zy0=",
-   "pom": "sha256-ivk5XYOG4DkhDRJBX61spqLutiMm+Gohyhrz0CdH42g="
-  },
   "tools/jackson/core#jackson-databind/3.1.2": {
    "jar": "sha256-CjZrHC9jIeRmwpcIR7ElGl3HIBtoDzIFlCMLd7/I3bI=",
    "module": "sha256-6JInXdaRVAn7PJRIAyB5rZZfTtQtVb9wqCLcV9UtcpY=",
@@ -3692,8 +3472,97 @@
   }
  },
  "https://repository.jboss.org": {
-  "org/jboss#jboss-parent/52": {
-   "pom": "sha256-BhW0KeOiGg1r2SXQnt4pN4kgNCcrTNBLuathfVfnK0I="
+  "net/shibboleth#parent/11.3.5": {
+   "pom": "sha256-eiTicASF7qCHNw8dym/gKR14k9OMEaq/6Xd4T9k7gIw="
+  },
+  "net/shibboleth#parent/17.1.6": {
+   "pom": "sha256-aNv/XNcQQnaE2RkPqDD+f6Qeh4bw3L4KnFCJ4eOHw8g="
+  },
+  "net/shibboleth#shib-networking/9.1.6": {
+   "jar": "sha256-Ww5GLaPgvmLBGQR4SLTo5a8OJfXjCby05QaTioYzj74=",
+   "pom": "sha256-8FG81s/DfZGF1YpnTOh5iZ2doFWhbbPBLJqsHK6C2oU="
+  },
+  "net/shibboleth#shib-security/9.1.6": {
+   "jar": "sha256-kOubnfH+6FFByJ+2YsT6oP4h3YYpT36OFmq4mPasZ9A=",
+   "pom": "sha256-Dr66teDUxKCJjrIIgYn8noqlTCVVamzF+QDmoPWEeOE="
+  },
+  "net/shibboleth#shib-shared-parent/9.1.6": {
+   "pom": "sha256-j4sB3+mRMM0/QoznqI6NOrx3sqxXVUrdc8b16RMcpWg="
+  },
+  "net/shibboleth#shib-support/9.1.6": {
+   "jar": "sha256-xlSJQYwyKJxfp6f+sa2NUHXk4K0U/RcLlZ61krU/BVo=",
+   "pom": "sha256-riBk/pidZt1CAKUWtTE5YzWAT+16mEIWTwpdDVSf7PU="
+  },
+  "net/shibboleth#shib-velocity/9.1.6": {
+   "jar": "sha256-mVU61oIHyVUhkSilUh3Oxi1HbaVlCao6VIpmI0AtdhU=",
+   "pom": "sha256-8UOidJfxQAGbjkNG+XagOfJISPIJFrwzHNj15ygbo4Q="
+  },
+  "org/opensaml#opensaml-bom/4.3.0": {
+   "pom": "sha256-TfzHzZaiZFxuKN+fFm8OWysaRKoQmzEAzbDuF+AeAtI="
+  },
+  "org/opensaml#opensaml-core-api/5.1.6": {
+   "jar": "sha256-NY2Z8rkgSj9EplQqKhGzzoCTKLq3xveKjQnpk7W2EjI=",
+   "pom": "sha256-KLydV1CtSAjvRiPnua7lbNwvXWbYbSxsSfB7X3nt1hg="
+  },
+  "org/opensaml#opensaml-core-impl/5.1.6": {
+   "jar": "sha256-p9Py9PeDT6qobb8jK9uLX3/bdjOwaqiWInmWicl+rPw=",
+   "pom": "sha256-lDTcZGlRP9OnrTuvPCOxCk0DUjg1YHhLR6OcPGHUt+0="
+  },
+  "org/opensaml#opensaml-messaging-api/5.1.6": {
+   "jar": "sha256-O4XvHBaRIIm85hCbzXBxJASSFmTzI+ODrO7A7AeXly4=",
+   "pom": "sha256-A7jojHwsel7XGAp7fbM3FXZ9I85amClvWzjZ26meNd4="
+  },
+  "org/opensaml#opensaml-parent/4.3.0": {
+   "pom": "sha256-Xp2y8tw5OINadvUzSZfXnIeBURyLaMH232s4QwaQAxk="
+  },
+  "org/opensaml#opensaml-parent/5.1.6": {
+   "pom": "sha256-1k/F9INWa1g1+d2UHHFgbJftsIKD3OI7Cn+ezOQxV9Q="
+  },
+  "org/opensaml#opensaml-profile-api/5.1.6": {
+   "jar": "sha256-dur3E8hULBZJZYzwDkXs08GYEvJmy9swbarhG/b2o+c=",
+   "pom": "sha256-b6x+EVSFJyNYQzzZ0a4vY9UbjQMZokb7lIdmlK+wI8s="
+  },
+  "org/opensaml#opensaml-saml-api/4.3.0": {
+   "pom": "sha256-hrUKkkxqSM1wzsy+3khWt4PS+uJUWQkK///VY860nV8="
+  },
+  "org/opensaml#opensaml-saml-api/5.1.6": {
+   "jar": "sha256-lPBZ8oagnmdj2wpGOLETOH8dxBBHynrR+jdALZhWtO4=",
+   "pom": "sha256-AJuIQlzZcbavF4SqEBYuuyd6/4vkGOHvFrldSKfmP8A="
+  },
+  "org/opensaml#opensaml-saml-impl/4.3.0": {
+   "pom": "sha256-xXkdPjmSgcUM688VsRD0di1o8N4t7N8toHpQb21PndE="
+  },
+  "org/opensaml#opensaml-saml-impl/5.1.6": {
+   "jar": "sha256-z1cqxCYb97Jgnjb87IAC3CUTeu+za35FCcHuInLzc30=",
+   "pom": "sha256-WsNwzuck0q/9QTgSZvNJNryeS/V7zz4nwnjXAHeXO2I="
+  },
+  "org/opensaml#opensaml-security-api/5.1.6": {
+   "jar": "sha256-WRp/0A2Ob8OwRYYQkSGtWiqlo3DeQb/L4hcMIKTxfzY=",
+   "pom": "sha256-p2+jySSXit4I2+HjqLPX5G32LBAKcx4nUMFmQ3R+ms4="
+  },
+  "org/opensaml#opensaml-security-impl/5.1.6": {
+   "jar": "sha256-PTI7fOq8+MvAPgVR0MB3+7S5r6aHTf6ZiJjot1Yf+So=",
+   "pom": "sha256-75bpXyDyXyq0m1nzuqJttMLGmcbhTseg5uXzvHNj/l4="
+  },
+  "org/opensaml#opensaml-soap-api/5.1.6": {
+   "jar": "sha256-iTZQK4KevjruTlhjxY7DoavTKO7boRJi0bU8lpsSesY=",
+   "pom": "sha256-NaUOG8SvqQxiuE4udAql31PegaRljeAAn7fw6kS9rO4="
+  },
+  "org/opensaml#opensaml-soap-impl/5.1.6": {
+   "jar": "sha256-viV1dvA/lhUtX99P6K+t2ynpYvQMaZ8DpVUhcZpob+Q=",
+   "pom": "sha256-tehuGTUBL8IZH3u5DYz4Ru+5zIIFMXCOMhru3UDcnwY="
+  },
+  "org/opensaml#opensaml-storage-api/5.1.6": {
+   "jar": "sha256-WDucdSqeGVk3+i63zjXTEz1VASr1pSgyIDUykUpoxYs=",
+   "pom": "sha256-bkxutjl4NC28TWCfXT1zugOS4RJtI7bcgt9KNkzrZhw="
+  },
+  "org/opensaml#opensaml-xmlsec-api/5.1.6": {
+   "jar": "sha256-5Z62Vb0/a/+MFQp4GAB2YkU0mqD6syywRl59IgP6+GE=",
+   "pom": "sha256-0tHFYo4LMh7YT7sFOv/lBApMy8jydZ+/MFRyN4tmc3U="
+  },
+  "org/opensaml#opensaml-xmlsec-impl/5.1.6": {
+   "jar": "sha256-emdGM8hYG1nGzp4U7Y2W6y1wxW03rU2hSSV5v1dlK4A=",
+   "pom": "sha256-bmywWOHZroZQYymviIzY232xu6QG1vKh9du234BARyg="
   }
  }
 }
diff --git a/pkgs/by-name/st/stirling-pdf/fix-cargo-lock.patch b/pkgs/by-name/st/stirling-pdf/fix-cargo-lock.patch
deleted file mode 100644
index 78d4caddc442..000000000000
--- a/pkgs/by-name/st/stirling-pdf/fix-cargo-lock.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/frontend/src-tauri/Cargo.lock b/frontend/src-tauri/Cargo.lock
-index 87d5531..39b03ed 100644
---- a/frontend/src-tauri/Cargo.lock
-+++ b/frontend/src-tauri/Cargo.lock
-@@ -1966,7 +1966,7 @@ dependencies = [
-  "js-sys",
-  "log",
-  "wasm-bindgen",
-- "windows-core 0.61.2",
-+ "windows-core 0.62.2",
- ]
- 
- [[package]]
-@@ -6041,6 +6041,19 @@ dependencies = [
-  "windows-core 0.61.2",
- ]
- 
-+[[package]]
-+name = "windows-core"
-+version = "0.61.2"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "c0fdd3ddb90610c7638aa2b3a3ab2904fb9e5cdbecc643ddb3647212781c4ae3"
-+dependencies = [
-+ "windows-implement",
-+ "windows-interface",
-+ "windows-link 0.1.3",
-+ "windows-result 0.3.4",
-+ "windows-strings 0.4.2",
-+]
-+
- [[package]]
- name = "windows-core"
- version = "0.62.2"
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 47d96968363e..a95f181e28af 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -12,8 +12,11 @@
   makeBinaryWrapper,
   nodejs,
   npmHooks,
+  pax-utils,
   pkg-config,
+  unzip,
   wrapGAppsHook3,
+  zip,
 
   glib-networking,
   jdk25,
@@ -25,7 +28,7 @@
   nixosTests,
 
   isDesktopVariant ? false,
-  withAdditionalFeatures ? true,
+  withAdditionalFeatures ? !isDesktopVariant,
   buildWithFrontend ? !isDesktopVariant,
 }:
 
@@ -35,36 +38,83 @@ assert isDesktopVariant -> !buildWithFrontend;
 let
   gradle = gradle_8;
   jre = jdk25;
+  # jpdfium 1.0.2's bundled x86_64 libicudata.so.74 has an erroneous executable
+  # PT_GNU_STACK; the arm64 archive was checked and already has a non-executable stack.
+  # Fixed upstream for the next natives release; remove when Stirling-PDF updates jpdfium.
+  # https://github.com/Stirling-Tools/Stirling-PDF/issues/6869
+  # https://github.com/Stirling-Tools/JPDFium/pull/19
+  patchJpdfium = lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) ''
+    nativeJars=(
+      "$GRADLE_USER_HOME"/caches/modules-2/files-2.1/com.stirling/jpdfium-natives-linux-x64/*/*/jpdfium-natives-linux-x64-*.jar
+    )
+    if (( ''${#nativeJars[@]} != 1 )); then
+      echo "expected exactly one jpdfium native JAR, found ''${#nativeJars[@]}" >&2
+      exit 1
+    fi
+    nativeJar="''${nativeJars[0]}"
+
+    patchDir="$(mktemp -d)"
+    unzip -q "$nativeJar" natives/linux-x64/libicudata.so.74 -d "$patchDir"
+    scanelf -X -e "$patchDir/natives/linux-x64/libicudata.so.74"
+    touch --date=@315532800 "$patchDir/natives/linux-x64/libicudata.so.74"
+
+    chmod u+w "$nativeJar"
+    (cd "$patchDir" && zip -q -X "$nativeJar" natives/linux-x64/libicudata.so.74)
+
+    bootJars=( ./app/core/build/libs/stirling-pdf-*.jar )
+    if (( ''${#bootJars[@]} != 1 )); then
+      echo "expected exactly one Stirling-PDF JAR, found ''${#bootJars[@]}" >&2
+      exit 1
+    fi
+    bootJar="$(realpath "''${bootJars[0]}")"
+    nestedJar="BOOT-INF/lib/$(basename "$nativeJar")"
+    mkdir -p "$patchDir/$(dirname "$nestedJar")"
+    cp "$nativeJar" "$patchDir/$nestedJar"
+    touch --date=@315532800 "$patchDir/$nestedJar"
+
+    chmod u+w "$bootJar"
+    (cd "$patchDir" && zip -q -X -0 "$bootJar" "$nestedJar")
+    rm -rf "$patchDir"
+  '';
 in
 stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "stirling-pdf" + lib.optionalString isDesktopVariant "-desktop";
-  version = "2.10.1";
+  version = "2.14.2";
 
   src = fetchFromGitHub {
     owner = "Stirling-Tools";
     repo = "Stirling-PDF";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qod8x8aB6qDxbRTE5rWUoqVka5kizfXJAWkKo5lhnFQ=";
+    hash = "sha256-2u4d9K4OEuOw9qE4YgpGXDvVLExVGUKAeXYNCySqy1c=";
   };
 
   patches = [
     # remove timestamp from the header of a generated .properties file
     ./remove-props-file-timestamp.patch
 
-    # upstream probably forgot to commit the lockfile after a bump
-    ./fix-cargo-lock.patch
+    # tests require network facilities intentionally unavailable in the Nix sandbox
+    ./skip-sandbox-incompatible-tests.patch
   ];
 
+  postPatch = lib.optionalString isDesktopVariant ''
+    # Nixpkgs does not produce artifacts for Stirling-PDF's upstream updater
+    # and does not have access to upstream's private signing key.
+    substituteInPlace frontend/editor/src-tauri/tauri.conf.json \
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
+  '';
+
   npmRoot = "frontend";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src patches;
     postPatch = "cd ${finalAttrs.npmRoot}";
-    hash = "sha256-y+mviHatwhdIGCOKir1nnG/0Zm8oSoLKW345tU9upls=";
+    hash = "sha256-ujvSzang7n6DJZbNU/lDlG0x1265N5LJ6prkPbBYEic=";
   };
 
-  cargoRoot = "frontend/src-tauri";
+  cargoRoot = "frontend/editor/src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -75,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       cargoRoot
       ;
-    hash = "sha256-Tx6twcyFupNOzuXbW8uUulMJFObyPg/i2U0QnvyhIRQ=";
+    hash = "sha256-YhDFSmx6XK7x5wzQaPslyuaRbiX8W/X8y/Z0fxjbGwk=";
   };
 
   mitmCache = gradle.fetchDeps {
@@ -102,6 +152,9 @@ stdenv.mkDerivation (finalAttrs: {
     gradle
     jre # one of the tests also require that the `java` command is available on the command line
     makeBinaryWrapper
+    pax-utils
+    unzip
+    zip
   ]
   ++ lib.optionals (buildWithFrontend || isDesktopVariant) [
     nodejs
@@ -132,15 +185,18 @@ stdenv.mkDerivation (finalAttrs: {
 
     # this simulates what the desktop:jlink:jar would do
     gradle bootJar
-    install -Dm644 ./app/core/build/libs/stirling-pdf-*.jar -t ./frontend/src-tauri/libs
+    ${patchJpdfium}
+    install -Dm644 ./app/core/build/libs/stirling-pdf-*.jar -t ./frontend/editor/src-tauri/libs
 
     # creates as minimal jre via jlink
     task desktop:jlink:runtime
 
-    substituteInPlace frontend/src-tauri/stirling-pdf.desktop \
+    substituteInPlace frontend/editor/src-tauri/stirling-pdf.desktop \
       --replace-fail 'MimeType=application/pdf;' 'MimeType=application/pdf;x-scheme-handler/stirlingpdf;'
   '';
 
+  postBuild = lib.optionalString (!isDesktopVariant) patchJpdfium;
+
   # we use the installPhase from cargo-tauri-hook when we're building the desktop variant
   installPhase = lib.optionalString (!isDesktopVariant) ''
     runHook preInstall
@@ -177,6 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode # java deps
+      binaryNativeCode # bundled jpdfium inside jar
     ];
   };
 })
diff --git a/pkgs/by-name/st/stirling-pdf/skip-sandbox-incompatible-tests.patch b/pkgs/by-name/st/stirling-pdf/skip-sandbox-incompatible-tests.patch
new file mode 100644
index 000000000000..8d8cc79ce66d
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/skip-sandbox-incompatible-tests.patch
@@ -0,0 +1,26 @@
+diff --git a/app/core/src/test/java/stirling/software/SPDF/controller/api/misc/ConfigControllerTest.java b/app/core/src/test/java/stirling/software/SPDF/controller/api/misc/ConfigControllerTest.java
+index 2ed6bb29f..8c48c1da2 100644
+--- a/app/core/src/test/java/stirling/software/SPDF/controller/api/misc/ConfigControllerTest.java
++++ b/app/core/src/test/java/stirling/software/SPDF/controller/api/misc/ConfigControllerTest.java
+@@ -230,4 +230,5 @@ class ConfigControllerTest {
+     @Test
++    @org.junit.jupiter.api.Disabled("requires a non-loopback network interface")
+     void resolveFrontendUrl_fallsThroughOnLoopbackHost() {
+         System sys = mock(System.class);
+         when(applicationProperties.getSystem()).thenReturn(sys);
+@@ -251,4 +252,5 @@ class ConfigControllerTest {
+     @Test
++    @org.junit.jupiter.api.Disabled("requires a non-loopback network interface")
+     void resolveFrontendUrl_usesActualPortWhenServerPortIsEphemeral() {
+         System sys = mock(System.class);
+         when(applicationProperties.getSystem()).thenReturn(sys);
+diff --git a/app/proprietary/src/test/java/stirling/software/proprietary/cluster/s3/S3ClientsTest.java b/app/proprietary/src/test/java/stirling/software/proprietary/cluster/s3/S3ClientsTest.java
+index 8f57e15bc..143155191 100644
+--- a/app/proprietary/src/test/java/stirling/software/proprietary/cluster/s3/S3ClientsTest.java
++++ b/app/proprietary/src/test/java/stirling/software/proprietary/cluster/s3/S3ClientsTest.java
+@@ -16,4 +16,5 @@ class S3ClientsTest {
+     @Test
++    @org.junit.jupiter.api.Disabled("requires DNS access")
+     void validateEndpointHost_publicAwsHost_passes() {
+         assertThatCode(
+                         () ->
