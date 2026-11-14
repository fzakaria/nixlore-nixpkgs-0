From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] traccar: 6.16.0 -> 6.17.0
Date: Sat, 14 Nov 2026 19:07:43 +0000
Message-ID: <588307.patch.b14741956006@nixpkgs.nixlore.dev>
In-Reply-To: <588307@nixpkgs.nixlore.dev>
References: <588307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588307/commits/b1474195600622695f2632f7a267f374fb69408d
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f9c8e4f124a2f7d6988624d5fe4a38ff7bd0e4b)
[backport: update deps.json to accomodate for protobuf_33]
---
 pkgs/by-name/tr/traccar/deps.json   | 1285 +++++++++++++--------------
 pkgs/by-name/tr/traccar/package.nix |    6 +-
 2 files changed, 614 insertions(+), 677 deletions(-)

diff --git a/pkgs/by-name/tr/traccar/deps.json b/pkgs/by-name/tr/traccar/deps.json
index 5cc7a4508cb7..5a67233ea447 100644
--- a/pkgs/by-name/tr/traccar/deps.json
+++ b/pkgs/by-name/tr/traccar/deps.json
@@ -44,13 +44,13 @@
    "jar": "sha256-9B97qs1xaJZEes6XWGIfYsHGsKkdiazuSI2ib8R3yE8=",
    "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
   },
-  "io/github/ben-manes#gradle-versions-plugin/0.64.0": {
-   "jar": "sha256-tkGy5+maInkamrST1eQbL6yVWMJ9LL4lZz2jxAQkqhI=",
-   "module": "sha256-ZcaSxn0mw6BKpcgQe1fcBTWnSou6R6BITEqnGVyKbMI=",
-   "pom": "sha256-gJsgkIKiwkmHnyWPBPxGVxe5Jq4lqOpUJDkj0UG9oyM="
+  "io/github/ben-manes#gradle-versions-plugin/0.67.0": {
+   "jar": "sha256-GUlMRT4a2Dme34402vHgSX7bUpwZbBO/JDmH9D+iGuM=",
+   "module": "sha256-QaHH0AdRLSPekrrlQlOTUmUdDZjoAFY6JBOienD64Uw=",
+   "pom": "sha256-2lk3qIN1I8a2JHwWjI/lJyKtTRRQMFzPMzLhoNf7tDA="
   },
-  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.64.0": {
-   "pom": "sha256-ls50Ilh7bGzNvwDkRRq50J5OyGiO0tOrJ9jj1hD/atY="
+  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.67.0": {
+   "pom": "sha256-2vAtXwxdFR9nG4GI08/n1z2T5/FBpb4oNgmgKYm0SO0="
   },
   "kr/motd/maven#os-maven-plugin/1.7.1": {
    "jar": "sha256-9Hru+Ggh5SsrGHWJeL0EXwPXIikuMudHCCEixiKJUuA=",
@@ -154,10 +154,10 @@
    "jar": "sha256-Ct3sZw/tzT8RPFyAkdeDKA0j9146y4QbYanNsHk3agg=",
    "pom": "sha256-JugjMBV9a4RLZ6gGSUXiBlgedyl3GD4+Mf7GBYqppZs="
   },
-  "at/yawk/lz4#lz4-java/1.10.2": {
-   "jar": "sha256-JS2r1YbSIUmjFmGor8GlB0dxTrGimL1KbngMjJGhOGY=",
-   "module": "sha256-LYLf2sMRuwSqec4UpQGJCvdAbJyj6CQHMidx1/QaXrQ=",
-   "pom": "sha256-7o1bwxjqVI5VT8I/gm1Fooq5AEpGqZ4dkaZIQxuHcAc="
+  "at/yawk/lz4#lz4-java/1.11.2": {
+   "jar": "sha256-inRYZXk46baSIk24OqxFjBOr16Wat1w9Owi9IjOmRqI=",
+   "module": "sha256-Zn0d3vMcV2MZa7TdKx6XpqR1hoUPD6cKpRAvQCGoxEQ=",
+   "pom": "sha256-VfxtAnM84iOqLKc3BX8zj7I9WI5S7VcaJkVWYAbZJY8="
   },
   "ch/qos/logback#logback-core/1.2.13": {
    "jar": "sha256-B7FYb68iDAWCHQ8+2OLkF+IUyD9AZB926KkLE0wx/2s=",
@@ -169,17 +169,17 @@
   "com/azure#azure-client-sdk-parent/1.7.0": {
    "pom": "sha256-wefnVlRCMD/1TD6GNXTreh9pIR2EX6Q1/thCgxNL0Uo="
   },
-  "com/azure#azure-core-http-netty/1.16.7": {
-   "jar": "sha256-EabxfVue/vqrpI8FHBvurRI2ay3RwqXPAJK0LCQGrrQ=",
-   "pom": "sha256-Bo4UYE8WrzW/W8Z3Mm41F+9pcnr3Kv7Jg0dXjqvdgF0="
+  "com/azure#azure-core-http-netty/1.17.0": {
+   "jar": "sha256-16EDSlq1/ZDlMsASC7SlSi2o8KqabM8blRUZWYgUD70=",
+   "pom": "sha256-VRZC4vrTFuCxIKu/Jwx1BtCn4pS5a75UHFnlA9E6eWk="
   },
-  "com/azure#azure-core/1.59.1": {
-   "jar": "sha256-2LGyHusKYOfR+Y1DVVMnjxqJhL7BNz1yKokLuqf/+6U=",
-   "pom": "sha256-7kmq6Vl1JvXE+qGDTmvB9EN00xfuZT94MnZDOv49jw8="
+  "com/azure#azure-core/1.61.0": {
+   "jar": "sha256-TxKGcbcbh08ahYHuitKQb745It8FJnTTZIya8zrmZpo=",
+   "pom": "sha256-zA3i9NF6TZThwXIUTa8VCw/vxgF+gGdLxaYq4PbCqc8="
   },
-  "com/azure#azure-identity/1.18.6": {
-   "jar": "sha256-8V/XJfNlOSj3/2R66kulGlFW9/o0zmQ5pclR02C90WQ=",
-   "pom": "sha256-dWPev831mp2TlQMwE5nFFue8DSB4zlJB5C4i7ZVvaG4="
+  "com/azure#azure-identity/1.19.0": {
+   "jar": "sha256-I6iU5JnVX2cqKz7DE+hic2tQpniBLqSa1drjhpDQHb4=",
+   "pom": "sha256-wk4B2y4LR37f8j4V213aScSYEjoXj8WKzeVFBzJW0ao="
   },
   "com/azure#azure-json/1.5.1": {
    "jar": "sha256-utIdXrMG2CuFlRtYodnlAamwmXDkUr7m1NRF/VqRxRk=",
@@ -205,9 +205,6 @@
   "com/fasterxml#oss-parent/61": {
    "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
   },
-  "com/fasterxml#oss-parent/68": {
-   "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
-  },
   "com/fasterxml#oss-parent/69": {
    "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
@@ -217,32 +214,20 @@
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.3": {
-   "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
-  },
-  "com/fasterxml/jackson#jackson-base/2.18.9": {
-   "pom": "sha256-WFlgyN+6+wEIjVlhYhhgIhkHgagTgKvCBM8oBKagoSA="
-  },
-  "com/fasterxml/jackson#jackson-base/2.19.1": {
-   "pom": "sha256-tzFwCGYicYqn1sGsCpSbZVD5vRSkRnLBo/K457doLhQ="
-  },
-  "com/fasterxml/jackson#jackson-base/2.21.1": {
-   "pom": "sha256-YNTrZqAAoz+jfny1HiVQ2r50Z6C4rGCAbX07qXKMzWQ="
+  "com/fasterxml/jackson#jackson-base/2.18.11": {
+   "pom": "sha256-8Ns5BgSxVTXkK5VA3CpOdJEqTKc8Sy3+iLjmskrxi/s="
   },
   "com/fasterxml/jackson#jackson-base/2.21.2": {
    "pom": "sha256-OMeJjHY7iZH/+9dpRZly4Bdr8MUFxzlRjHD3xX0W7tc="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.3": {
-   "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.18.9": {
-   "pom": "sha256-7x+R2C7Rihw1Z8MohDKi1vULa766GOvtksIfyxDyitQ="
+  "com/fasterxml/jackson#jackson-base/2.22.3": {
+   "pom": "sha256-GZH/NYhbOJ6ynCOuMYyOymZWKRUgW97qU8cipb0bO8s="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.1": {
-   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  "com/fasterxml/jackson#jackson-bom/2.18.11": {
+   "pom": "sha256-PZKWQ7hSxGMJCjWXxj0E/LiNm8DyLFoMeBrmJLSd60A="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.1": {
-   "pom": "sha256-jXx43eEPTQjnKWzvCEzzC3etzqejbiPRUgeT/exj/yg="
+  "com/fasterxml/jackson#jackson-bom/2.18.3": {
+   "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
   },
   "com/fasterxml/jackson#jackson-bom/2.21.2": {
    "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
@@ -250,169 +235,106 @@
   "com/fasterxml/jackson#jackson-bom/2.22.2": {
    "pom": "sha256-qTrVuEYvjVkgsShkepufI2NCtP1OcSh9qfcYf9hkLwI="
   },
+  "com/fasterxml/jackson#jackson-bom/2.22.3": {
+   "pom": "sha256-j0mcaowBe7mHoac7kfcFwi/iTsJ3fnBVx6KpE/FLVEA="
+  },
   "com/fasterxml/jackson#jackson-parent/2.18.1": {
    "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
   },
   "com/fasterxml/jackson#jackson-parent/2.18.4": {
    "pom": "sha256-kW6bv0P8CZQpLz/eLThXZL0hBgxg3/6caVwJGXgIfQA="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19.2": {
-   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
-  },
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
   "com/fasterxml/jackson#jackson-parent/2.22": {
    "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.19.1": {
-   "module": "sha256-GpQP75txqcrROLbmRlagMsS82A2DieBXDbP478JMftA=",
-   "pom": "sha256-19pMaD48eSc1pvS2xxwEF0XisdcDWQNQq5rPSufzyy0="
-  },
-  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
-   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
-   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
-   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.19.1": {
-   "module": "sha256-SZrw5ZPg0uFL2SnjRJnXIqbtT0KxsJ4inrzUgCzsF60=",
-   "pom": "sha256-Ciaizbd+H4G9km0juNWGw5XPPYiRkyrXA3D9RhtIfRo="
+  "com/fasterxml/jackson/core#jackson-annotations/2.22": {
+   "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
+   "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
+   "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
   "com/fasterxml/jackson/core#jackson-core/2.21.2": {
    "jar": "sha256-EuhlWxACZ7RNDxTQGx9QgqUQXmFhdNxDB74adh6SQHs=",
    "module": "sha256-mO7k69IcgrUmtDiIjgOta245Zvxucizk433UWQ0+Sic=",
    "pom": "sha256-urDlWZZJzLWrIanPnS5XGS3h5I5tI1JNwlPWL8c8ljQ="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.1": {
-   "module": "sha256-XvVBTiXAofGXClB66vPoH8vMELeV2/fz8sO74iL0STw=",
-   "pom": "sha256-0FgUkLOlW0piD5Dx88rShW5vLYEOTntMrvCANYU5qMA="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.1": {
-   "module": "sha256-N6LHDjuXdNyGqlnQamQn5d51nuOA5m2VK+NLIse5tbM=",
-   "pom": "sha256-vUgX0LkXlK/29LEWtXa/7ckne+LWxlHJVm9VIiLGpVA="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.2": {
-   "jar": "sha256-jJgvAfFI2AXwqqwjOQESRHV+DffG/4lR8vo/QzuO2Ek=",
-   "module": "sha256-qODdfyv9PgmoyLc0nGEFb96cuGL4ZOvG8jGT5fYIXzg=",
-   "pom": "sha256-z44OzcNfAtoG4n9BV2ALqddknFJy5Na3le8qQvBwomI="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.18.3": {
-   "module": "sha256-yRDcLfF4q3BcuUnZn+2F0CshTXHtnELcfQk2Em/ciTc=",
-   "pom": "sha256-n6/XO7JGPKQ3K/v9t5lDLYr9tgWdT2rziTWNliwBmZM="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.21.2": {
-   "jar": "sha256-GCefSfcvq94DCpGrzg0rpd0msHejbT7RmCGOSI0tfW4=",
-   "module": "sha256-3m9iVDZj2qRIXGbT4PW8xX+tt7aIMcpemHh253Sd/Mw=",
-   "pom": "sha256-OnUdOjyurrLjxdCkAzWx8em5tR5OG7usgEGJUxI9Oxc="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.19.1": {
-   "module": "sha256-N6M5zx5Ne/wNuXaXz1ykZQB94HUFYMaSMqKJEBPLxrE=",
-   "pom": "sha256-TwERdtdCZj9e9Uqs+cCXrc2LZwpqjUjCEH6G1TZ7ggc="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.2": {
-   "jar": "sha256-0lVRgS+gwU83yrqpQB5j6tzqQs42MRGDr1Yi1byKG8c=",
-   "module": "sha256-Nbv6GN5I02+t9tOAcCICiJ27gVOEFFHTiTs/tZhUkCQ=",
-   "pom": "sha256-sUrUxGmsJiW4G4TTD/2hSKF0QiUI+DfHIbgIDfqfkYI="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.19.1": {
-   "pom": "sha256-IavO+hNWN28K4gqzheqg0inSqlm9CdTwi95GK7oL8Wo="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.2": {
-   "pom": "sha256-Z6nrQDTygtv09Ht5iBKUG+OJxgFLCdz02MJMp42fPpU="
-  },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jakarta-jsonp/2.19.1": {
-   "module": "sha256-QNbpPcy50CEj1dVwrK0FvdwIpxWJcvN4C4jI/Gl2tME=",
-   "pom": "sha256-8p2XiSx6MUqtUq9jPLhyIBXkCL99bmL1sf2VqAd98Fc="
-  },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jakarta-jsonp/2.21.2": {
-   "jar": "sha256-/7vqA1i4i5LoPJ6TDRMyWpXdirnoQq/P8FTKlW+j0IM=",
-   "module": "sha256-BU39DE2gBBTGIOgDIlx5oo2mMwm+J0yXLvwYVrN5d1c=",
-   "pom": "sha256-RT/2qF7yhRbUliFYcbsPHT56UCXNHR3M7AKRxoAhRcw="
-  },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.9": {
-   "module": "sha256-AAemwVKvUr6QaoNaIExgM5joDE0E1sEBBoLyR+QZsBA=",
-   "pom": "sha256-II+vKoDrsSpengWgVZmd3xVvKtTmpV1nm+qZkg5O8MI="
-  },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.19.1": {
-   "module": "sha256-ecqU3/ewblL4kY82bNhF8SrC9URx6FoI+8VnfgLDXMY=",
-   "pom": "sha256-Bb56epD6Z0lfYao8T73ptm/ql9IjrFafodODh1Ms1Kc="
+  "com/fasterxml/jackson/core#jackson-core/2.22.3": {
+   "module": "sha256-Wb6ia6QiWSDtkhIj0agzZkf5Uj94Cq72NP+bKKxs4ic=",
+   "pom": "sha256-vHTBiyTz67/UJ0Hysps37KmyXlEub6et139pc87lC/E="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.2": {
-   "jar": "sha256-oIPVfNHEoo/vzGvQcXQHeet/wcIqPBtARRtUd8RD8C8=",
-   "module": "sha256-OWVxUJp9tlv6x3emWatjRdujgYbax/yrWuizVVOYy94=",
-   "pom": "sha256-0Fd4iCjfgV6Y4BjJsAQBoR4boyctNNmEdqc2rG2X734="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.3": {
+   "jar": "sha256-VW21Q54gYRQ0YEP2jSAEl9yWoLymKjYKgXhAkuvQ4Kk=",
+   "module": "sha256-HoaGa0IAavelXx8YCM/LuHo6KSoi85ChXTn4//uwsK0=",
+   "pom": "sha256-J6XGZXuVXQiNr1hvK+l2kiTjNhirT0RoKhs27Zj3uQQ="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatypes-misc-parent/2.19.1": {
-   "pom": "sha256-RO0Oq0zsjHJVQv8rTnArkEVYfZIbZ/Teq4D8Ani0Dbs="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.22.3": {
+   "jar": "sha256-i5n0oRdhJG8tch8C0oZdzKMt2BAQguv7w8FhM7bA0+A=",
+   "module": "sha256-F9jsjiQf+0E9nfccq+Pu3XTX6n8dO/Mln4rEv9u6aIE=",
+   "pom": "sha256-c+WzLHl/ktrx2H2nye5FS8JS2weuBZZZZqnYWDAvnqE="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatypes-misc-parent/2.21.2": {
-   "pom": "sha256-IjAz6rzBucMdqaBxasOvezhp7D0LSvWuDBlWdCw/r/4="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.3": {
+   "jar": "sha256-K8vDuauu++uhFAm54w7DXtcHGmGkfIwqnGiOQORbkPk=",
+   "module": "sha256-6wdzfp3Um9aZsoFNMX+/Ox1m5DSZWg8aUBehu0wtwRw=",
+   "pom": "sha256-zi/vzdWCyxDmugi/CCku/kJ5ZUZODiKMrmo4oZPV5aM="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.19.1": {
-   "module": "sha256-Zw33hf/ew+GcghmGIqlVG258ARkCPRorbTmbhxy+W9M=",
-   "pom": "sha256-5jGnPLvVw3QuotbPBdP22w2W1Q+YNsSYeOhsQ3/2qos="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.3": {
+   "pom": "sha256-jPc2Zcm9n/l0NJvxV57Ap/qxwOlu+eceM5mYTnBOES8="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.21.2": {
-   "jar": "sha256-rmpcQT676mgqoD3cI83iglzPeOhHtl4C2IUkfyuABac=",
-   "module": "sha256-I9W1byQOgudJJasO8VJVsEI+Ags4PXYskrJzJlNWH5c=",
-   "pom": "sha256-zPLJw6S1coc7J03aNyv8G4V5U9r+p8DGIuxigQbfErg="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jakarta-jsonp/2.22.3": {
+   "jar": "sha256-lfRX15DZ0Hrm4FSPq11PhoGe/8xEmnNC6fOXd8J708I=",
+   "module": "sha256-fcry1brba4brZnRyaLzKWkTHg9DXswZKtp/8d9O9hsg=",
+   "pom": "sha256-az5/DDXaod7hi8pIULYoNv9rWMEdeSMPC7gvcK2okFQ="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.19.1": {
-   "module": "sha256-2bmzwltzN9acdDOCjtJpWiao44JYDX2MS3CpeJzHv6w=",
-   "pom": "sha256-6lrdrW8N/Ohj+XQv5wvmpYH0ulvfH9QuhYLztcE2sZ0="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.11": {
+   "module": "sha256-JS6Sm7m0tyMhu1y0g5rqHhend/UVlJ9NT1ewLOTvaus=",
+   "pom": "sha256-S35JWWotePvkE1uURYkuwmeMEZg7YHby6IFanFBBiBw="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.21.2": {
-   "jar": "sha256-WBYUmrfSM8OnjGyiWCs3riaShe6b2BgdC6EJGUbotS4=",
-   "module": "sha256-70h5cV7GLvlmveFR+ipl7oKsIsl2jKScOAyfVDU6thU=",
-   "pom": "sha256-pTdaKpMCt56T7Shp6XjygvHar8DdH6JqdGydcsQ4kCM="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.3": {
+   "jar": "sha256-7HBS7kjJ2HO7gUgzimQ/As+JwB0DXdIZQRRzAw1tKyI=",
+   "module": "sha256-Z9k1yLaWSqtUL2LHCbWrb08HupwT+1tNoulqMR5XpM8=",
+   "pom": "sha256-o60w0okruCnS08U19SN57qxpJPJcGA/uvR8uNMA7hoI="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.19.1": {
-   "pom": "sha256-S9IB9uCHfkq/N4vY6GKnub1ZAzrz1ct7hlNy9tXTHiY="
+  "com/fasterxml/jackson/datatype#jackson-datatypes-misc-parent/2.22.3": {
+   "pom": "sha256-SP+wfhb4oPiOaPY5KJOiOlOM42INt8Xar+ckBNkmK9s="
   },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.21.2": {
-   "pom": "sha256-Zje8MzXftTQ8oFzjZNCUyrIvfkwsJ7fIL5RIY7wK82Q="
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.22.3": {
+   "jar": "sha256-0TtbYlUljpZQEjBCyzPVDD+vUq/hXAo/ibQzCMKAD0A=",
+   "module": "sha256-qNdAl15DqMcYPrJbQs6RMZanguubLpaKxVrHsgbXGx8=",
+   "pom": "sha256-ZjzXj5tdYcOYSFK5FIBXJ0vX1wzfdHTGvE/I3mGw0YY="
   },
-  "com/fasterxml/jackson/module#jackson-module-blackbird/2.19.1": {
-   "module": "sha256-yEjZWrJRkXbjEZh71u7AY8trkK+IMotOGYv+Y8ibrSo=",
-   "pom": "sha256-pPx9HBN3DVoAtZtViwor8a/ZcBSmixaBFN5uSWNayCc="
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.22.3": {
+   "jar": "sha256-lhCMZjCbQvYYwHI39i6MmhVVhx3XSUxMPrnwtBp2Gq4=",
+   "module": "sha256-KPK1Dy3fiwSoqvOywYwMr8sOLgIzUWcjAWPeeBGCo8o=",
+   "pom": "sha256-uBQXRKwnTDByJj/T+AtJi/ZXmF812jWtCo/tMk9f8ZI="
   },
-  "com/fasterxml/jackson/module#jackson-module-blackbird/2.21.2": {
-   "jar": "sha256-XtYs3NNXoktz3pKA4WeqAU17TBfQSCOETUgidM8HCX4=",
-   "module": "sha256-Ya4AgCheDYlt0u1JkQskAtMehc0Y7VnGcysLID1aMoA=",
-   "pom": "sha256-E7eZS+VTMabe6jQIGrJQw3YM2eexSQtKy1EQDc4RLbE="
+  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.22.3": {
+   "pom": "sha256-9reOHiGk1muYIO0PzpOrPVbjZPbriXidlHfBo0r/VWg="
   },
-  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.19.1": {
-   "module": "sha256-hG4dNpaScxDoCFyMS4q7MnZktflKTJkW2k39jUklj/c=",
-   "pom": "sha256-CnvXqaEln/hnJ4V6SZU8zv4uXQeSjijpbOfaDddt7Ss="
+  "com/fasterxml/jackson/module#jackson-module-blackbird/2.22.3": {
+   "jar": "sha256-mruhC8D4KkmYy+6+f4RZiIKikGsIcghApIZV9lRl98s=",
+   "module": "sha256-1heLVHsNAhOf99Tv+GpU3GEzVxPMjtdSffgz0qz5kjM=",
+   "pom": "sha256-VzCuRWpumUwggoOnO8bFs7KlKH2kOr69sseWPg6NTSM="
   },
-  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.21.2": {
-   "jar": "sha256-9QdVHII7E3yEhydfwXFlKnik8INzLjSeHTy0LlaN1+Q=",
-   "module": "sha256-B06Ws55CQYkY7RjO9MoiAbdMP5+/VGw7anBHdEH7WPw=",
-   "pom": "sha256-wjV/yWS4hZBOqICjyiVpKrrhWLxbPOIcvr6mTI0k5DI="
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.22.3": {
+   "jar": "sha256-ziu8jT8n6TIagOMCMSiKoMNAwQDEXrQT7/+6t7mPPB4=",
+   "module": "sha256-KG5eKSnassWy1eDwRojyR4VoaoHovKSObV+nT1LI7a0=",
+   "pom": "sha256-ec4sk+MaciqGlEr7QHQorBHiC+hTX3vdb38/6611X5o="
   },
-  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.19.1": {
-   "module": "sha256-6KEd2QDmFlLW+rcmi3bLQz+9LiBahSCKQ7qKww1z4Gg=",
-   "pom": "sha256-TrJIxeeB/6N3ThweMOL+UmPxLWlKqZcPivI0xu5+Ksk="
+  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.22.3": {
+   "jar": "sha256-zfcnflfmrrhBSs3Byitd5h4VjbnJbSpV9vAihbh92oU=",
+   "module": "sha256-47I4KrdLamz+HeOZ8oEsG76YL3D1F/egCaQ3IGDfXYY=",
+   "pom": "sha256-SfQwtdiUyYPGoGOGBzq58mkn+vCBNP9wlqSDOgXQuNQ="
   },
-  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.21.2": {
-   "jar": "sha256-4M8Wro+JsWcwzixWCR8ZVoL6EDaILACJpUnVTzpty2c=",
-   "module": "sha256-GaK/MxNsW2gpKueprtbrzJ1bOFJrQPcNk600SApQ6DI=",
-   "pom": "sha256-/hzkIDxzyvb9TJpVo/vdmWAQGHSxdB3V/uRkN7jJdPc="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.22.3": {
+   "pom": "sha256-lPv5lD7ytbMvsf2RSEP3biItD0+Z5uW599QFYjEzkAM="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.19.1": {
-   "pom": "sha256-uyZ0KcR5L6jp8JcSsoxGbRtN5eIBrOXih8ET+KaWM0Y="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.11": {
+   "pom": "sha256-9zFyY1fdCGw7EFax/8QoqDCwanKbGQxwrpSJswEiZHs="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.21.2": {
-   "pom": "sha256-qVLG+eo23+odRjGC1fBqdFLbZ1Hcso/BrdN0ir/6WN4="
-  },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.9": {
-   "pom": "sha256-I9A17sv0z0Ivwxs0VSQ6juYY9R1tJTHvafpTHFFYEeE="
-  },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.1": {
-   "pom": "sha256-f8Z58ae3RvkFv2oMXH083ayiNnFadWqMwB6LilDxlU4="
-  },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.2": {
-   "pom": "sha256-T0KMISebw0vUTVHCeWdB53r9f523/0qTGkPHsBocRZU="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.3": {
+   "pom": "sha256-GaouH6SlQb0ggV8RD4DpIyvD3uh9JJK7BOVs38Tyi7Y="
   },
   "com/fasterxml/woodstox#woodstox-core/7.0.0": {
    "jar": "sha256-7rOFMoLCSWSpOm60wbvLYMjQn9jg/8datkrSEEWh+ng=",
@@ -422,39 +344,39 @@
    "jar": "sha256-/aZamtDhrAyImHEG6Jqk2LKiSV5+BCNx76g4E/ZbcpU=",
    "pom": "sha256-sNrLFHnNTb4IENGqM1vw+5vDxP9VNpyHWXumj1h5/k8="
   },
-  "com/github/jnr#jffi/1.4.3": {
-   "jar": "sha256-QC88RlL/M+88neuB7j6Uh71iqRYF/h8r3y4tby9LtP8=",
-   "pom": "sha256-LhHMPAGPgVeZzrj70kNUuUTQ34kW64/5fjL7Xs4fKIM="
+  "com/github/jnr#jffi/1.4.5": {
+   "jar": "sha256-JGSsPaq9ZSAEDna1ZQcUb3ITzlXnDh/K+aZ443uX1dc=",
+   "pom": "sha256-GL/jOse8YLpnqkTeqWkTYXLcEBKomfzCNymLxGY9C1A="
   },
-  "com/github/jnr#jffi/1.4.3/native": {
-   "jar": "sha256-J4kVvk/rpk1gUKq0u/slXV2q1JSsRC5IJtpV0qyBz+U="
+  "com/github/jnr#jffi/1.4.5/native": {
+   "jar": "sha256-/bXJBz3uh4dLRPS4U1HnbNoiByCiUIby3I+yIb7LlQs="
   },
   "com/github/jnr#jnr-a64asm/1.0.0": {
    "jar": "sha256-U65ep/pcKE6Ceao0jnud5FSLDK4Qv9BY+iF8eRh15M8=",
    "pom": "sha256-ndnCmco+ySh9suwmVxpcxhHcIaGk9dLvElWpJPrOR6g="
   },
-  "com/github/jnr#jnr-constants/0.11.2": {
-   "jar": "sha256-GrrY3cRQ1BXub8Yr/TyHudtY5xuLLjsEyHVw949m5SY=",
-   "pom": "sha256-/+15dnArkg6ngU+2vQgUtlafqEp6JXL3GL1J4Pvl9Ug="
+  "com/github/jnr#jnr-constants/0.11.3": {
+   "jar": "sha256-zUzqXdgGo268fOU+aAe3mD2Cqfcu8gEAGW110u/+Ud0=",
+   "pom": "sha256-IzzflPsvavcF+fZgvSEprUT5D+y2apZaEabLPR84bJs="
   },
-  "com/github/jnr#jnr-ffi/2.3.3": {
-   "jar": "sha256-x2cfoyCA3va07bzhAiSPizikUvDqCUojPm6OREEHXmc=",
-   "pom": "sha256-u6fe9LLjLj1IJg0zxlssPghSZNL5XBPAcVIy6lH/QYI="
+  "com/github/jnr#jnr-ffi/2.3.6": {
+   "jar": "sha256-qNBgM54os0lIxc8++GjIc4xTLYL0yhJ8lZeoKJNbahI=",
+   "pom": "sha256-Mh/bhDYymAtYaqMVYEnrNrFvIih+cP8UN5+KQoIWz+c="
   },
-  "com/github/jnr#jnr-parent/0.0.1": {
-   "pom": "sha256-OkGj0Hml7+F6ayqRieNljAdhQLXWWCdpFH3pnIs2hvo="
+  "com/github/jnr#jnr-parent/0.0.3": {
+   "pom": "sha256-3IdaQgeV/7b5MHCr0ct8x84yunvjAefrg72I1L+N6RY="
   },
-  "com/github/jnr#jnr-posix/3.2.4": {
-   "jar": "sha256-22S8YWjochV0GAcRS+CgzrMDfYUTLxVdEZoEGaECF2s=",
-   "pom": "sha256-x+MuRDvgrb0ZvH2qSfn3St8kE+pi6KqfZt8TSHlvS/E="
+  "com/github/jnr#jnr-posix/3.2.6": {
+   "jar": "sha256-wh9KBaKsnVDkHhaMqhx1nsFW4PVVtmreMCwhg7sQaWw=",
+   "pom": "sha256-u7DWqgd8pWSojGIINVY5wMCWOB74a3DG0uOpv/KkCe4="
   },
   "com/github/jnr#jnr-x86asm/1.0.2": {
    "jar": "sha256-OfNnW5EObpuTgl+ChL7J9K0wRM0gpvfI/54vhpXr8h4=",
    "pom": "sha256-6oYs472WzLjKNrjp57rvLaP7v73CVrrqqMioc5EQdOc="
   },
-  "com/github/luben#zstd-jni/1.5.6-10": {
-   "jar": "sha256-tsMjfiS4JSpanDoOGuMO+PMjQS50vTWFSLep5SfWdt8=",
-   "pom": "sha256-Ijs8c37Ux3ZmQGFJdz/vNb7nsL/t31t5TpTHoipqmB8="
+  "com/github/luben#zstd-jni/1.5.7-17": {
+   "jar": "sha256-yQQ+LaihbBO2zXZhpctWaFpXPDVG70vQ6tZ7C2fC4Qc=",
+   "pom": "sha256-aThqFSfXY7bleK+uIs8M64qnHEuriMYHRhcABO3xUew="
   },
   "com/github/stephenc/jcip#jcip-annotations/1.0-1": {
    "jar": "sha256-T8z/g4Kq/FiZYsTtsmL2qlleNPHhHmEFfRxqluj8cyM=",
@@ -1988,8 +1910,8 @@
   "com/google/guava#guava-parent/33.6.0-jre": {
    "pom": "sha256-N0vTH2Gxz2Er7pqy5NcLvfd92FpJtDH4CdT73JAfLdQ="
   },
-  "com/google/guava#guava-parent/33.7.1-jre": {
-   "pom": "sha256-QBXmFaVnR1XIjYES2LvXY+iv3lYb52xnkGme211WCPU="
+  "com/google/guava#guava-parent/33.7.2-jre": {
+   "pom": "sha256-qBVw1TyHEDVeAhakQFr6k4NLF8TN0O2aqL7t46Eyu74="
   },
   "com/google/guava#guava/31.0.1-jre": {
    "pom": "sha256-K+VmkgwhxgxcyvKCeGfK/3ZmRuIRO3/MPunCSkCy85Y="
@@ -1999,10 +1921,10 @@
    "module": "sha256-K69zzoOa5I5LngCD4law5Y/Dv4/Hj8P755e7yJARIW4=",
    "pom": "sha256-tFt4lEKABUMRxT2pJwgJ+0Dcq8QIzmbOVXMAmbT1fTI="
   },
-  "com/google/guava#guava/33.7.1-jre": {
-   "jar": "sha256-eW2OKKxk6DpHxMWTWo/sxGgmUKBLverXOO8PWjoObEY=",
-   "module": "sha256-wBLsy/seEqDAbtIxdczNGcig3LQ/GhaUdxWDqQbZXlY=",
-   "pom": "sha256-tbOA2yMtjZVkV/Ekpf+O00lY4HTc0gZRQEtSKYau/tw="
+  "com/google/guava#guava/33.7.2-jre": {
+   "jar": "sha256-tTCUIlf7k1+LLPql+Otb1ZxVX9jo0BuM6YkS4HfqYGw=",
+   "module": "sha256-cXC0K9xqnL/XiiFC1t+0I0c1A8WEvtuuhdJDWdylAp8=",
+   "pom": "sha256-XRUBqXIw+Q31TqMxZIMaYcZxSosqTGoE6Qu3KVgburw="
   },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
@@ -2096,23 +2018,26 @@
   "com/google/protobuf#protobuf-bom/4.33.6": {
    "pom": "sha256-GGpoENQV4YYUVTMTCLB1x/mmpzlow0YyHiv6ytPpsVs="
   },
-  "com/google/protobuf#protobuf-bom/4.33.6": {
-   "pom": "sha256-GGpoENQV4YYUVTMTCLB1x/mmpzlow0YyHiv6ytPpsVs="
+  "com/google/protobuf#protobuf-bom/4.36.1": {
+   "pom": "sha256-ScD6WTN6HW9W57AyoUMbBbq89ymkd8xlIyiU6CL+lA4="
   },
   "com/google/protobuf#protobuf-java-util/4.33.6": {
    "jar": "sha256-jkDejlIncOg+tEW/rQ+1Xt5kZI+vcDZ/J+YsSleLkLQ=",
    "pom": "sha256-E+20StVDCfsYOg5eLJXU3faIV/+38lQ4oEpfeBsAW4U="
   },
   "com/google/protobuf#protobuf-java/4.33.6": {
-   "jar": "sha256-wkskZOz+msHUTjqP4oH8oJ5q0spz29aJ3X1tcZ35h7U=",
    "pom": "sha256-/61VaM9LJIhTM7ZqBdBnr4y5DVWXatfjBjCw1ahDTS4="
   },
-  "com/google/protobuf#protobuf-parent/4.33.6": {
-   "pom": "sha256-jIBUwnp0ZtkWePDh3Q4HtPkznVps45q++Y02bMGhnVk="
+  "com/google/protobuf#protobuf-java/4.36.1": {
+   "jar": "sha256-JkNKk1YaGkS/cVeyYw+nOltNjfIOlN8We8A/zRSr1+Q=",
+   "pom": "sha256-ildRLcf73VSTcFVGHEQJWXMeiPAh0oewrj4Sjpov0vo="
   },
   "com/google/protobuf#protobuf-parent/4.33.6": {
    "pom": "sha256-jIBUwnp0ZtkWePDh3Q4HtPkznVps45q++Y02bMGhnVk="
   },
+  "com/google/protobuf#protobuf-parent/4.36.1": {
+   "pom": "sha256-I0SvLIVEISvlrkyPMDMev+d1vjDWG579IGGSNmZzWNk="
+  },
   "com/google/re2j#re2j/1.8": {
    "jar": "sha256-e1LHIVbdf5izI3pbNcHTT7o4GyEEjIkgiROtgKRd+9c=",
    "pom": "sha256-32JpkzXNRvxGX0wDuMWB09UHeSIS0ntlrbkjtMJ95Oc="
@@ -2121,10 +2046,10 @@
    "jar": "sha256-kLEdxBPaggcO8V/JQygsFAjm/9NPpomYM1/qhgO1/yA=",
    "pom": "sha256-l8LhXNGVJlBTrqdLzyTwul7vytjrWZWhFOe9lrD7UCg="
   },
-  "com/hivemq#hivemq-mqtt-client/1.4.0": {
-   "jar": "sha256-IsthSCVOFKORgYwI9tR2kpSmHef6LET+PiCwMImkvg8=",
-   "module": "sha256-1HX8HqF10Vwpq2EIX/s8CkJSH0lnaYxIQpTW8Mb2nps=",
-   "pom": "sha256-+1eXZWj0Gb3QBAliK/23gF7iYK0+7oZaUSPEFatDLR4="
+  "com/hivemq#hivemq-mqtt-client/1.4.1": {
+   "jar": "sha256-y+OJAPqDIWAjJidEwr5ruJAGc0lOTwvUAnAo1fz50n0=",
+   "module": "sha256-BiJ6vMDD6zUeGEkW1SPxy4LdHmn4+39fssvQw/3bvxA=",
+   "pom": "sha256-2I99YBTyTN74M6b0rmA9oNGjo4USSBsZt93oq4iFblY="
   },
   "com/kohlschutter#kohlschutter-parent-multirelease/1.8.7": {
    "pom": "sha256-EBg+Qnd6zq9EgW9NsgqwrXHIMsPey8EbCv2lw2ChlRc="
@@ -2154,17 +2079,17 @@
    "jar": "sha256-38QcgX+/p2BXr2/+Q3nbympeFrjoffi92iPzcXVsLQk=",
    "pom": "sha256-t2KD6r5Mkx+yr6OcEh9HCsHN6HCP0wVbDijqi652t5c="
   },
-  "com/microsoft/azure#msal4j/1.23.1": {
-   "jar": "sha256-QU1P48Zse7GnQQFPNS5fCoMpFycD5/uwAg0jKoyDhbE=",
-   "pom": "sha256-ogTc1j/EeDpCpWKTg63g1z3pdAKXl4Ji6+b/TVEY+SY="
+  "com/microsoft/azure#msal4j/1.26.0": {
+   "jar": "sha256-JTarToBNebz4ZSnjQT4n7cpUC9/iAw9QHqUqDeExKnA=",
+   "pom": "sha256-aKfBeCYooCeiqkxoTPe1mB8uold6m3dcUm7xGYfkrRM="
   },
-  "com/microsoft/sqlserver#mssql-jdbc/13.6.0.jre11": {
-   "jar": "sha256-TFZuQCLE3PFImutjn+SaD2/649eW/cL1a1uIgtTDv1o=",
-   "pom": "sha256-Br0KXDgs3Ery/pqal7wF6qAyyC3WDT1IGcfy5eO9eS8="
+  "com/microsoft/sqlserver#mssql-jdbc/13.6.1.jre11": {
+   "jar": "sha256-T0cNI9/fGH7OLR+f6zPZ29IjAFG5yWdkVnJ2kqG5fV4=",
+   "pom": "sha256-Sc7WoU9TwWJ058oN/qiO7oBSXxR6qeGF7YejzI0hpys="
   },
-  "com/mysql#mysql-connector-j/26.7.0": {
-   "jar": "sha256-aQhHE1k6SqjQfDg2Gbljknbwi8z4+vHFYheBR9OJseE=",
-   "pom": "sha256-CpobhJPb9acRkJWV0sxUNziX8qHEoYENpxB548pqpUQ="
+  "com/mysql#mysql-connector-j/26.10.0": {
+   "jar": "sha256-zvcMr1MoM8mrj0H3R3POIsCL9QP60hXJwu4enbh+dZ4=",
+   "pom": "sha256-8OI39VXptsMTpNn1oMBw8P0jAdeF+AQzBHfIiEFV+Ig="
   },
   "com/networknt#json-schema-validator/2.0.4": {
    "jar": "sha256-SFZynI84/7oCOAsIlbfpilEfbmih+2QkeC8+ZUnbugc=",
@@ -2190,13 +2115,13 @@
    "jar": "sha256-8cVdgKksjs/j8V+3F4XVsVbzZ0y1ua1V3P03j/7tKWA=",
    "pom": "sha256-jDRlqCORTWd4BEK/+OtBsTc7kbvH5dHmXD1aQYJYsqE="
   },
-  "com/puppycrawl/tools#checkstyle/14.1.0": {
-   "jar": "sha256-6L+lU8Y9TA3cxWohfr2pnOvHXSfdrMKz1LGiAn2uObg=",
-   "pom": "sha256-iJzP2USUZfn5ETkE4nmKmNJ02DglrFCh2hs157+VUHw="
+  "com/puppycrawl/tools#checkstyle/14.4.0": {
+   "jar": "sha256-puc3CSzk4DSxy5uXWvQdfxZjjf+8wZflU7g3qVHMtSw=",
+   "pom": "sha256-NTa1V6aDgAl0BH0N4dZt8zWpg8RKiL+sXxsfatZktDQ="
   },
-  "com/rabbitmq#amqp-client/5.36.0": {
-   "jar": "sha256-Mz/ShLAWbSrrdRn2OGDt/h4MvNyRXaIr9B9GD5rHyHI=",
-   "pom": "sha256-JklT9AXEAsrpdKdpob4Nz1XAW2UjoyubMiMnBOZVbeI="
+  "com/rabbitmq#amqp-client/5.37.0": {
+   "jar": "sha256-snE0ggiQxeVu1X0nzFC3B0L6LDGzam6eKOFKQ/NP+W8=",
+   "pom": "sha256-R+EUh+GNZWhbJnx7atKt0xmKi/pC8hRGbYxJyRwXZO4="
   },
   "com/sun/activation#all/1.2.0": {
    "pom": "sha256-HYUY46x1MqEE5Pe+d97zfJguUwcjxr2z1ncIzOKwwsQ="
@@ -2235,9 +2160,9 @@
    "jar": "sha256-fZOMgXiQKARcCMBl6UvnX8KAUnYg1b1itRnVg4UyNoo=",
    "pom": "sha256-w1zKe2HUZ42VeMvAuQG4cXtTmr+SVEQdp4uP5g3gZNA="
   },
-  "commons-codec#commons-codec/1.22.1": {
-   "jar": "sha256-eKXXMvvXFeLRC9cVDS+AMLrlcmf4qsxciPZCy2wuXT8=",
-   "pom": "sha256-TPxaogES0THGlJ+Aux6K3OOf/qmlqTW0yaN7fJqrHJE="
+  "commons-codec#commons-codec/1.23.0": {
+   "jar": "sha256-R1BKPOcdc6GwrwdnVUa42MWvh/gu8StjgfnrPBfdWls=",
+   "pom": "sha256-jCNDcBCGBv7oZgRPV5USTZQXCP9OcL/nII5rPU0wQDE="
   },
   "commons-collections#commons-collections/3.2.2": {
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
@@ -2344,149 +2269,164 @@
    "jar": "sha256-v5YhqHzNtF3ULDdw3NtCY1pbCgEbMwL2fRfo0egrbt4=",
    "pom": "sha256-yldXW8mIpvDb5Qiz90CYYHYeZPF0nvSTSbAGzgzCrow="
   },
-  "io/modelcontextprotocol/sdk#mcp-core/2.0.1": {
-   "jar": "sha256-EhfCMJfKO9NhIe8U2vFKVf8Hqjd34xtXiJRAe9mKNzU=",
-   "pom": "sha256-e86iub8Qs8mUShlHnQuhJlUb4Uog75TdrC14Ot6D4tw="
+  "io/modelcontextprotocol/sdk#mcp-core/2.1.0": {
+   "jar": "sha256-RQ6yJ4qL2LppQGRmf4TSalLi1oReyB37Qohc1elqf3U=",
+   "pom": "sha256-5YJLNEO6mMucUZtJlugTJRM1cC0QvefPXcYZ0dMQdwA="
+  },
+  "io/modelcontextprotocol/sdk#mcp-json-jackson2/2.1.0": {
+   "jar": "sha256-mv3wLLek1BaO3w4//B4QalmX46Cp6wKd00Zg+5ZcAqM=",
+   "pom": "sha256-unzSmawZOELlWnA62vlIcDAI47000CS3pMMCcFyO1BY="
+  },
+  "io/netty#netty-bom/4.2.18.Final": {
+   "pom": "sha256-EnSGndEVWbhJAJmn5vPtlO3freKCvpFieGPKyPxwVmM="
+  },
+  "io/netty#netty-buffer/4.2.19.Final": {
+   "jar": "sha256-hj8JtGz+fYOHLJSZCGuWgc2YeMMKMZ2fHzpoG7+wsS8=",
+   "pom": "sha256-Y6hhC3DQvIL8oB/iMYRdXEAQ5lljycev75lgMN/FviQ="
+  },
+  "io/netty#netty-codec-base/4.2.19.Final": {
+   "jar": "sha256-VwLICXzIHpOd0S5bOawugfg3N8Mg9vTYhVNXeEL5zrY=",
+   "pom": "sha256-cIdzr5Z+A+DnNk2IZS/bCdL5r4s0Fp3HgIijvTb73S4="
+  },
+  "io/netty#netty-codec-classes-quic/4.2.19.Final": {
+   "jar": "sha256-xvV2WsLLN84jFW/OQGKf8CIbgOU8+mivIbrQje83AJg=",
+   "pom": "sha256-6ZRcP+qL/jALgbs2p1TvPZbAphAuMqbLPrX1dPwg78I="
   },
-  "io/modelcontextprotocol/sdk#mcp-json-jackson2/2.0.1": {
-   "jar": "sha256-MN1402yMWMni0h/PTwOpr8Rko/y/dP0aBrMZPxb2uCg=",
-   "pom": "sha256-EQqITXIPk/heFwhOI0FsTSa/dVbWUQImOQTE4hYK9T0="
+  "io/netty#netty-codec-compression/4.2.19.Final": {
+   "jar": "sha256-iTXFHHIXeArlbReMk4tQ6lcpseCIzzwlaGdOMxZlVUw=",
+   "pom": "sha256-rG9Yik7MEQsGvPzBPNxSmPNfy7yLKTWMOCxbWb5dHOE="
   },
-  "io/netty#netty-bom/4.2.17.Final": {
-   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
+  "io/netty#netty-codec-dns/4.2.19.Final": {
+   "jar": "sha256-2Bd8VfCGSAf2qwLQr3xypriN1r/Ro586F+WVTglC/K0=",
+   "pom": "sha256-OmvfKV/5FOHuZx8IGo/CxCABdQoTy7bbWcYNjRCc5f4="
   },
-  "io/netty#netty-buffer/4.2.18.Final": {
-   "jar": "sha256-/fI20rdqqXEGhEAf2tff+d7FbkPaXTkXLJpVul8Us2A=",
-   "pom": "sha256-3p+oFHAT9N91wou6Aw/cYqSVqDMTFLMX79AnpR6rQ8k="
+  "io/netty#netty-codec-http/4.2.19.Final": {
+   "jar": "sha256-fCiAmk9Sd0b7ziNp9axdX870XP6dohqj3Z0/a98Ay+A=",
+   "pom": "sha256-DKOiZ1EUkxNb2sY03/WlQlwKVAlb3g9MuWSJZgeuzyc="
   },
-  "io/netty#netty-codec-base/4.2.18.Final": {
-   "jar": "sha256-fkYSvq17qIrG95CPpyL5CtaDXqllBcnkCy+TaGwfYfM=",
-   "pom": "sha256-7PI7EwlDASnwU+fgA24ymbasKUeWaytSxkj2BL+lNto="
+  "io/netty#netty-codec-http2/4.2.19.Final": {
+   "jar": "sha256-9FdWsSp1uQfpjNAVjclHMIykY809J7kDXRGgJaT9vE0=",
+   "pom": "sha256-BcxeFQVSYCMFmG9tx0/BZDdBRSo41Da206iNLPqfH0k="
   },
-  "io/netty#netty-codec-compression/4.2.18.Final": {
-   "jar": "sha256-nYpLmmoqFm7FpLvlGni09qcmRXxR2BSVdDx+fMufR2U=",
-   "pom": "sha256-IJcGIpJfWDjjsyyCPdxJXdWvBjyCnB4wQbZ5/aiV6KM="
+  "io/netty#netty-codec-http3/4.2.19.Final": {
+   "jar": "sha256-oTAYQnc1VUQopAnCeuZ5xEYUsx/UAoN8qnUwqf1oiiY=",
+   "pom": "sha256-mhHf4WIw7WUx+HLU6Kn1nhEaf7NGTZCu7g77VC4dmLQ="
   },
-  "io/netty#netty-codec-dns/4.2.18.Final": {
-   "jar": "sha256-b0ttoUg6gqY3gEdAwvthOFyTN6Xnrl41dyDMA7pgtyg=",
-   "pom": "sha256-L5APLQESd5q7b548dVeR4aapGNESWRYWgYhYpLN8Kxs="
+  "io/netty#netty-codec-marshalling/4.2.19.Final": {
+   "jar": "sha256-WySXb9ox/VKoX7f3nypYZ6BBb2j3sDqdbqBispWdUPc=",
+   "pom": "sha256-OdFeetiDrk0+nPyLYuGZA5rmNqj64EGmT8q/0qaZJys="
   },
-  "io/netty#netty-codec-http/4.2.18.Final": {
-   "jar": "sha256-LVB2XrWFkc41FGxUygMqJXgI0hZdiYWoUixw6hRw6Nc=",
-   "pom": "sha256-qNroD18DyIS1yAi6tsb50e/uTHwp2y/K772B6zGvRfM="
+  "io/netty#netty-codec-mqtt/4.2.19.Final": {
+   "jar": "sha256-wI9/zjzq3l23Dbq5eYcr9/h+8A2ttAYHHjUCTqw/kao=",
+   "pom": "sha256-CJFgJDFRepqKA02End2WV/EoIJH482x/yHC+myCCm4I="
   },
-  "io/netty#netty-codec-http2/4.1.137.Final": {
-   "jar": "sha256-V23c+1G3jobxRcmlK2DlALGh1aJXyv7IqlQW/7oES0k=",
-   "pom": "sha256-AtP341IHfjZjvRiL9TqUShQ05BDqWC5XMe2sT5anDVg="
+  "io/netty#netty-codec-native-quic/4.2.19.Final": {
+   "pom": "sha256-/eoQTBVj0MVpWppfFUkfKFY5oESy7eRApkRIjfxSHX8="
   },
-  "io/netty#netty-codec-http2/4.1.138.Final": {
-   "jar": "sha256-x1ISMVNcJSkD2eQk4WL3ibW1WwsHmWKOpGaps9r0na4=",
-   "pom": "sha256-Ld03b8ivdfCXH+gPRMt36KN83HZi+NFzM9K7vYXApFo="
+  "io/netty#netty-codec-native-quic/4.2.19.Final/linux-aarch_64": {
+   "jar": "sha256-vdBEx9bC5ntkfyA+MExVGTVpO7p4nCKhkg5F4Ar8bCs="
   },
-  "io/netty#netty-codec-marshalling/4.2.18.Final": {
-   "jar": "sha256-7M+Dy70TGduHlCTEVZ1GXcQyUf4aj/dZxDILWtvPJrc=",
-   "pom": "sha256-Hg/T2LzJw+Odi2l1xz8ZsoIdNe0eICAiZSOI+sqFrec="
+  "io/netty#netty-codec-native-quic/4.2.19.Final/linux-x86_64": {
+   "jar": "sha256-/Y0H4qZ6DYV00CtpiIjMT2BNGEnPIFRMj5rxnLM1MMY="
   },
-  "io/netty#netty-codec-mqtt/4.2.18.Final": {
-   "jar": "sha256-LEP051vrbvupTubdY6h30hzGEYiOKknwTp3OKLh0v+Q=",
-   "pom": "sha256-byiq/GEhqmBcKd9v0HqffcGnOI6iDI+x7xpl0wAt+f0="
+  "io/netty#netty-codec-native-quic/4.2.19.Final/osx-aarch_64": {
+   "jar": "sha256-FqCpmumjJhye0vJG7mkmpRjc+B1rAg07RKv1EVeSuZg="
   },
-  "io/netty#netty-codec-protobuf/4.2.18.Final": {
-   "jar": "sha256-G8rt0NqU+FeUd/CEjpEMJKztix7Xw+G/8W1W/QIptRY=",
-   "pom": "sha256-yG/UZ8Cc/mxIx5R5zgCaR35stKlqrSym4OtaOwpt7Bw="
+  "io/netty#netty-codec-native-quic/4.2.19.Final/osx-x86_64": {
+   "jar": "sha256-GyZz8i78C7QkDrC3a5WS2A7wBqcdcO3ohMlBMJPNeH0="
   },
-  "io/netty#netty-codec-socks/4.1.137.Final": {
-   "jar": "sha256-SmGQ4ImIwFi/7vK1ll5xlGQ5x3Gr9yHGj0A5tOewI+g=",
-   "pom": "sha256-zfe25Jfc6Y/mw6D+5l59uWl/vl1gleeJyqomyADn+CM="
+  "io/netty#netty-codec-native-quic/4.2.19.Final/windows-x86_64": {
+   "jar": "sha256-iXmiqzSkmKtEfqrXHNIzyjo8UENpXVew8DXxrdd2g28="
   },
-  "io/netty#netty-codec/4.2.18.Final": {
-   "jar": "sha256-Q5ZF61Bh+PUPvyevrM45TkzsxNNz4fejhIN+RmHV9DA=",
-   "pom": "sha256-F8SnaZ/CoTtwpcKbIYYcesA72CaJqChjODzH6MDNDic="
+  "io/netty#netty-codec-protobuf/4.2.19.Final": {
+   "jar": "sha256-9NEMUfkjfUz/54l43uLSRzwOrNsCHwwEoMxPEj4B8V0=",
+   "pom": "sha256-uw+9DrPGMyBcwgJMvszTodchsLdnBlQPZN/jJ2iSPbg="
   },
-  "io/netty#netty-common/4.2.18.Final": {
-   "jar": "sha256-XZfK5WaWhYcjOWmO/hP3T+PNstzNs2ljsjUr2VrPcHA=",
-   "pom": "sha256-2HGU+APhvchLuNWpgqKLV7mdodbnHswXL1LkzQDkaRQ="
+  "io/netty#netty-codec-socks/4.2.19.Final": {
+   "jar": "sha256-uDcETo7b2Xe6/k5kPBOVikXPDK79Ezi35mYOcWp2liQ=",
+   "pom": "sha256-4jiV4KnMQWZr3lTmjZLqeXGJPgoTFP3xyFr22ZIeZ4I="
   },
-  "io/netty#netty-handler-proxy/4.1.137.Final": {
-   "jar": "sha256-hD3hDEzvNMvBpTRAkPG1fbUy++vxQVWYYtpnX2tlbfQ=",
-   "pom": "sha256-CcIhMerpg7/29n8rkmrjJvqjMNGykEnceSzk3tSSVao="
+  "io/netty#netty-codec/4.2.19.Final": {
+   "jar": "sha256-nal4NXUiiV7WFB4UyB93YXMgb2zdcukrY3xg5uYkc1s=",
+   "pom": "sha256-xZFmYEIFlGSu6hz7W41JICNzpY4bqpVAXtizGOpesRA="
   },
-  "io/netty#netty-handler/4.2.18.Final": {
-   "jar": "sha256-bVoI2d1tfQIRIC4i27FimyOmJVAzXH6AiS2h1MsRVUA=",
-   "pom": "sha256-9IDdCtarzopOxk1ZC8fy+mfw+0vKGPgRpU+kkRdvLd0="
+  "io/netty#netty-common/4.2.19.Final": {
+   "jar": "sha256-Ivp0dh9uNcjIiXLzXPZWZFZrki3XPTQkUo6Xw0J4+nk=",
+   "pom": "sha256-Tkt79f+pfy3Z8CVsC4GjcpkCh0qFjbbTqJ4LKfqKZ+k="
   },
-  "io/netty#netty-parent/4.1.135.Final": {
-   "pom": "sha256-V/uiz0XXFR8AGcEtqX5BRRWpso+vpawzKuQp3GwJAD4="
+  "io/netty#netty-handler-proxy/4.2.19.Final": {
+   "jar": "sha256-akb7VxbIsqIn49XkUzq2errMxss6T0Mf8O0IWa6KaZM=",
+   "pom": "sha256-KE2vdvi6FP6NjEe7IreIRebfOr3yXQDf+mCHO1hsLEo="
   },
-  "io/netty#netty-parent/4.1.137.Final": {
-   "pom": "sha256-J+P3RID9xL/2Rpq56Zg/Sh5C+hWJo34TtewpDiqRPms="
+  "io/netty#netty-handler/4.2.19.Final": {
+   "jar": "sha256-i0ac8j3fIbqEKR9N/0cNIneijerJXnCEsP8s6FPlgnY=",
+   "pom": "sha256-6MHIMqUWS3NHAionnlbhtpOa3afpY7kWE+iQTc/BQJg="
   },
   "io/netty#netty-parent/4.1.138.Final": {
    "pom": "sha256-dO4f9S5Qw/0lqbaq0vEyyPP85On61rFQRJBdkRpE1VM="
   },
-  "io/netty#netty-parent/4.2.18.Final": {
-   "pom": "sha256-6rqKAefae5E+rLkVj5UprByCj5LO68W8El3akT2TaFU="
+  "io/netty#netty-parent/4.2.19.Final": {
+   "pom": "sha256-E8zOO3jnHRDxJk1ipjNnahqnF8m9GaAfHbNrC3KqU4I="
   },
-  "io/netty#netty-resolver-dns-classes-macos/4.1.135.Final": {
-   "jar": "sha256-SqtJpQfbvkRq0sanWH/mnFEd76bCc84aVZ40WKM3ils=",
-   "pom": "sha256-0esFvOSx0N/8ckZ3AXkeGXP1P4J3H6vuHabZXPRlXkM="
+  "io/netty#netty-resolver-dns-classes-macos/4.2.19.Final": {
+   "jar": "sha256-Q03ijh4hydHD3S70l+P4/zq7oACpY/zV6x2FlwzkNPA=",
+   "pom": "sha256-qFGPV2bhNFdVSs2bmUR50X/5JDzXgnkezEhEKH6duyk="
   },
-  "io/netty#netty-resolver-dns-native-macos/4.1.135.Final": {
-   "pom": "sha256-qGdhGNiZV00kPeHzT+yVEt0JmvTLKsat7ikWEi6b/wc="
+  "io/netty#netty-resolver-dns-native-macos/4.2.19.Final": {
+   "pom": "sha256-4QNYWJLl7HF6DQ7DPWgGidzmpHyvpzSU/CJ2DUs2kq4="
   },
-  "io/netty#netty-resolver-dns-native-macos/4.1.135.Final/osx-x86_64": {
-   "jar": "sha256-DIb6JzF8QXL/8DoMIChuLGLvnWCtePOJqD7eSKW7VM0="
+  "io/netty#netty-resolver-dns-native-macos/4.2.19.Final/osx-x86_64": {
+   "jar": "sha256-DB7sJtnAqiYpWSCAEGs8det/EM3eSmslHihz8pxDHB4="
   },
-  "io/netty#netty-resolver-dns/4.2.18.Final": {
-   "jar": "sha256-fdPslr7wSryRoPRh+KzBnrwHOMJX6mU66p3QrWezsc4=",
-   "pom": "sha256-EtiE/sn1a5XMen8BQowKLkKjrpXfXqrrdEvV51qTc1s="
+  "io/netty#netty-resolver-dns/4.2.19.Final": {
+   "jar": "sha256-QXqvXPJc0Hhl6pHS4IkWtpdJlcVKqDcwJk/A4G3U6pA=",
+   "pom": "sha256-8M4IbLXVVDYljqHDRoOynM0DkoZbx6jp4l/Gcl2QA1w="
   },
-  "io/netty#netty-resolver/4.2.18.Final": {
-   "jar": "sha256-aDc+xUTPdpuhe/LvRVFm2Y8sJg3/U27fNe9XBnqcFV8=",
-   "pom": "sha256-2HlY2fXiteYiI/jHr3mHC5a5HryPt3uEZDKYn8txr3g="
+  "io/netty#netty-resolver/4.2.19.Final": {
+   "jar": "sha256-Pe1HU2+us8TFRKhIcdgvRhURWJr7KokqGAykJfKBNj4=",
+   "pom": "sha256-q65UqL5HAoGFpz2rK0FReff7NZ158kS7DotryIwxu9c="
   },
-  "io/netty#netty-tcnative-boringssl-static/2.0.81.Final": {
-   "jar": "sha256-0i3+ROEaq2+cw2yDtiHpuSWoMOFfzi+kBIMHnXSCB6k=",
-   "pom": "sha256-hkj7n8+Zg/InpdXSV66tZ576Eega+8ilWzaChBbIrxo="
+  "io/netty#netty-tcnative-boringssl-static/2.0.84.Final": {
+   "jar": "sha256-Ff4RGQbSixB12mNi22t2WQsjLdQA4UAc9K82/E8yGt0=",
+   "pom": "sha256-hvT47Idl2xQmN2TmRzB5Jjoduqj1mFGYE7v1XDFyzi4="
   },
-  "io/netty#netty-tcnative-classes/2.0.81.Final": {
-   "jar": "sha256-sxe/9cQf6losLu/rzCXF7khnJsk+WAIAvEyex/wz4fI=",
-   "pom": "sha256-MqCr9s2xXAAD7CQUF+RWHFTXtpLjfbNL2+z61fQIjBk="
+  "io/netty#netty-tcnative-classes/2.0.84.Final": {
+   "jar": "sha256-ekQ3q/mLDOwFOvREP+MhF30s/M/se8rU59i3VXG77E0=",
+   "pom": "sha256-fT6k91unEXGLKT9sokHdNwTEhyYtw5QV/Km7NEf+Pxc="
   },
-  "io/netty#netty-tcnative-parent/2.0.81.Final": {
-   "pom": "sha256-fPkRD8pzkxA5Ae5c22VBJq+if/S4nH3Qzar4rnnpY4Y="
-  },
-  "io/netty#netty-transport-classes-epoll/4.1.137.Final": {
-   "jar": "sha256-VQSVVLeZ3I5TvyNP/6NuAB97W2XDKZS5vVn8Y1bxxS8=",
-   "pom": "sha256-sQmHkSGgepzvpr6e+bpFxX4jMVMpf23fBijlcSBiyG0="
+  "io/netty#netty-tcnative-parent/2.0.84.Final": {
+   "pom": "sha256-Q3EXg/zUhG6X1zkWvqXZRR9b/EkCuxmNJThFCnJreTA="
   },
   "io/netty#netty-transport-classes-epoll/4.1.138.Final": {
-   "jar": "sha256-o8rxgfOvFmWnzYtdQJ/+QlMI2km/kpdILfOUJBGncHw=",
    "pom": "sha256-DQqa75AeXgZODGw1ylv6CtBjMlF8oTOKf2tKzG25hdA="
   },
-  "io/netty#netty-transport-classes-kqueue/4.1.137.Final": {
-   "jar": "sha256-iNCsIW+ce+aQqdAVd3hXDW9MYfiFhj2h/M7H/K7jVVc=",
-   "pom": "sha256-FsbGLBIfJKRug+A+RD8J9Fx4UZMsSTfmu+5Zegsfdaw="
+  "io/netty#netty-transport-classes-epoll/4.2.19.Final": {
+   "jar": "sha256-TZa6jdmKzpmPaue/5Trp5YG9kq0vfr5b2ZTRokMG234=",
+   "pom": "sha256-+fyN+8JxXy86AoL1ssm9kbjF38K+w/PwsKZZBMcLAh4="
+  },
+  "io/netty#netty-transport-classes-kqueue/4.2.19.Final": {
+   "jar": "sha256-4d7LW/aaRRGN2Lf6esgVRiJ1xQVfdZWbeo1Tgxlrmuk=",
+   "pom": "sha256-Yz/YxWhA1/mgN+5FuwWeIq0I0tseEDiewV0CnbIgLtw="
   },
-  "io/netty#netty-transport-native-epoll/4.1.137.Final": {
-   "pom": "sha256-JyPOzmrxwN4lAPL/A/3V+3JHbUOeOU2050ljLja9fjY="
+  "io/netty#netty-transport-native-epoll/4.2.19.Final": {
+   "pom": "sha256-TVJ1HZhh57A7tncE5yXw/GpTPdMDnzWFHiJrVO6CGhA="
   },
-  "io/netty#netty-transport-native-epoll/4.1.137.Final/linux-x86_64": {
-   "jar": "sha256-GF22BT4OlXPTb6TrZWeyYTmvqk2qe/WgaOZhVoMEVCs="
+  "io/netty#netty-transport-native-epoll/4.2.19.Final/linux-x86_64": {
+   "jar": "sha256-PdAVMvNFQGdsngFT+WpEx4pz8rARjvRssUJH5RLd52s="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.137.Final": {
-   "pom": "sha256-RM6VwxUNvHr/yTQN+XSL7cGiy9XvhbwibG7yarNZZq4="
+  "io/netty#netty-transport-native-kqueue/4.2.19.Final": {
+   "pom": "sha256-F6/U11aYpiFCkPvOVbSEO0+OTh4DEscLNkZsD6ZxLFo="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.137.Final/osx-x86_64": {
-   "jar": "sha256-KfluTzUN+UZ+XPSeg8C+J6CUpqH238G/Dgvpr4QzNyk="
+  "io/netty#netty-transport-native-kqueue/4.2.19.Final/osx-x86_64": {
+   "jar": "sha256-qZlnFcDUPDXZSO4z5gzsl4Pja9oW/tdOAdM9TUCJ9/0="
   },
-  "io/netty#netty-transport-native-unix-common/4.2.18.Final": {
-   "jar": "sha256-ytpwI9CRNq8ShRHKlEIdadyE0PH2TJ4fEnoScbtikyo=",
-   "pom": "sha256-st/wNcZHlfOvG/5PxZ6tJzjge7lLKEOWyMF/CtP7Nd4="
+  "io/netty#netty-transport-native-unix-common/4.2.19.Final": {
+   "jar": "sha256-NB6RuOaea32Sw1PIRf/ZHzTpIbcYYlTBdqZMcImz5yE=",
+   "pom": "sha256-PHFJDrcD2CzDMKXenPy38l1pxtLzI15k0QvBZJyFZgQ="
   },
-  "io/netty#netty-transport/4.2.18.Final": {
-   "jar": "sha256-6sTxIGjbRInmDGUg+tZj5dhy8ENqfGQaqeCNtkmUeGM=",
-   "pom": "sha256-KEn1fDOvTXdWArsWH60nvwL7XLqS43p67bXr3lRIBHA="
+  "io/netty#netty-transport/4.2.19.Final": {
+   "jar": "sha256-2C1OIARWuMXYoWR6NyRgP4Bhbls1ua2m56INBI8XUHU=",
+   "pom": "sha256-SLydtxxJ7Y/qFnnS09vqe6T/Yc0JcuXh6hFZAuu/pKI="
   },
   "io/opencensus#opencensus-api/0.31.1": {
    "jar": "sha256-8UdNR/S2sAFVitJ7lS417aXMcUZ4iHf8UpOMbroks4I=",
@@ -2588,26 +2528,26 @@
    "module": "sha256-n2xOamK43v0UFzrNt9spPQhjU7Ikkj7vYpP1gWGJPMo=",
    "pom": "sha256-IsF1wsGCNmdjDITnMiV2f1lwSS2ObL/7gaZXXbpHLSY="
   },
-  "io/projectreactor#reactor-core/3.7.19": {
-   "jar": "sha256-UDkMFTIMV4eE9g6p1NP3o+/5upDGVn84xszlyfH2n6o=",
-   "module": "sha256-ooFyNXJXP1XnEIWxvNNYiKXUyTuzgg4bFpypT3JYg9c=",
-   "pom": "sha256-bnn1rwwoDX8IQIdhemVKPITmvIhFwkWmx/drASKpPG4="
+  "io/projectreactor#reactor-core/3.8.7": {
+   "jar": "sha256-ml8b/FrQQWpBD/Y76qJ5zDDC2jrpsRGmeMg8mSmKFVE=",
+   "module": "sha256-7kNMYmPvtbf4+NEC6GPPnnH5t2Hzb3TVe3EH7U7diXI=",
+   "pom": "sha256-VBZFtNGWfR7j21NgmEuv6aQzj7MpXjg92jrBNYSZ47o="
   },
-  "io/projectreactor/netty#reactor-netty-core/1.2.18": {
-   "jar": "sha256-LR/1UUcQLUKExvnFnAbUKI46WbGSHaAWR/7ySGnP78M=",
-   "pom": "sha256-c69UZ2D+QaPzvqQapL2IWEpFC0zHOq2tOGVAzun0IQs="
+  "io/projectreactor/netty#reactor-netty-core/1.3.7": {
+   "jar": "sha256-i/Iyy6757nRFrezHFJmaqMzI8CfQDYgaaGzJnBpJUuk=",
+   "pom": "sha256-CQmQ45WZOdycjTJn/MbQVMUYxXOWCWCsEFtk+K6kEM0="
   },
-  "io/projectreactor/netty#reactor-netty-http/1.2.18": {
-   "jar": "sha256-W4QJdB6+f9la5EUZqQEVNS+0v50y8q9XnInacAOw2xA=",
-   "pom": "sha256-/eO8/sE4iy4ntqyD2Y3x0JNU2WqVxt6gpbaQyDDBOgo="
+  "io/projectreactor/netty#reactor-netty-http/1.3.7": {
+   "jar": "sha256-81H/mAIuG3Pdk6pZKDw+ac27EeIbohe+1zLMCn2bg/o=",
+   "pom": "sha256-Hc7rLwSJ4k+YI6pruqi9A+uAy7f92X4tZZehsViZJag="
   },
   "io/reactivex/rxjava2#rxjava/2.2.21": {
    "jar": "sha256-Wd9lQahAAY8PTImark9MH0OD9MFv61JoYV++OE0oUBw=",
    "pom": "sha256-slvs5QSD3po+Hf0lARwthTMCFu+Kgbhvar69vfmw8Sc="
   },
-  "jakarta/activation#jakarta.activation-api/2.1.3": {
-   "jar": "sha256-AbF21xihaSY+eCkGkfxHmXcYa8xrMzSHMlCE1lhvRic=",
-   "pom": "sha256-slSZQMF7aGWjT2E1t3Iu2Mv+9tC2wNs3LDDwNGvIzVg="
+  "jakarta/activation#jakarta.activation-api/2.1.4": {
+   "jar": "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=",
+   "pom": "sha256-dXeXDcCfETGkpCdp4Xce0GLwjSL0DaMEH/PhbVsv3qg="
   },
   "jakarta/annotation#jakarta.annotation-api/3.0.0": {
    "jar": "sha256-sB9VVSKEz7FJQR5k6rynXpQtJtLheGsykUJQ5DMK+qI=",
@@ -2650,9 +2590,9 @@
    "jar": "sha256-UMCnx2DBOubAQqzxgrKPAEdBPblbRjb7iHm8/6tbqHU=",
    "pom": "sha256-X+NJmBwVb7viY4jVmUn9rBa7jXh57mGzTEnHtc4PLyM="
   },
-  "jakarta/validation#jakarta.validation-api/3.1.0": {
-   "jar": "sha256-GhhZPYuptIIVykmT5RpEUcgEqC+J6NDUoxpea4cx1Kc=",
-   "pom": "sha256-sxivh+JwKtsExFPjhWhjzHoJaiXScwtYuewW57D6V/Y="
+  "jakarta/validation#jakarta.validation-api/3.1.1": {
+   "jar": "sha256-Y84AFWOIw2XzrBvnH8+vEUaC/AxFICC1325+wjbhQqs=",
+   "pom": "sha256-qxnpAKv5Awo3+DI+Ws66WNQK+I47UqBYuOA95II1ync="
   },
   "jakarta/websocket#jakarta.websocket-all/2.1.1": {
    "pom": "sha256-J9vJgkpicx4a2/XKfTEkJS+MAjPlVs7aiACjDNGPO7U="
@@ -2672,12 +2612,12 @@
    "jar": "sha256-Y2ixJsvPNOaUu5uluf4+UEC3rOp85iLmNtaYuwhf0qY=",
    "pom": "sha256-L0u+8vmKigFgS9MO9p2UFeOWFDmA3t7NuazlN6p8da8="
   },
-  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.2": {
-   "pom": "sha256-SCzbRtTdL1r33IhMim3nPd/+ba9UnvNqbAd/1uQe7Qg="
+  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.5": {
+   "pom": "sha256-aOeMIak0zTerSMB6lap/jLuYyvz6K7nvktVDmazNvxU="
   },
-  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.2": {
-   "jar": "sha256-DWvP5Hdj6FBHrPfDmDNtyE/4XrytCny287nT6YEkVAY=",
-   "pom": "sha256-q3Jz4mpUgks7czPUlW5uzSbeE6XrPZDuYwIxk6ktcr4="
+  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.5": {
+   "jar": "sha256-XkibbIdMQRngA/8UA9tSPuOolZ7EmfPeKedyRe/M8hY=",
+   "pom": "sha256-WW9lSUZRt561ibL1eaVob6vNXLto8skowc82A0HWjBY="
   },
   "javax/activation#javax.activation-api/1.2.0": {
    "jar": "sha256-Q/3vC1ts6zGwQksgi5MMdKtY+sLO63s/b9OuuLXKQ5M=",
@@ -2734,9 +2674,9 @@
    "jar": "sha256-GuS1YUWK+1QL6OxcbbtPLnFaMZp65khUmYqvkkdw1hs=",
    "pom": "sha256-g/GTz67zNO55oklFMELtXwhNuM2ckWojh7Q26aj7c6c="
   },
-  "net/sf/saxon#Saxon-HE/12.9": {
-   "jar": "sha256-jzqSFqU3NnEyKT6su6nfBi6s6PixahhK9Z4uSDnUzUE=",
-   "pom": "sha256-+IDp0dQAyZwYkvWWTl/JIN0d7wViI1m5sFjzK1tCaXU="
+  "net/sf/saxon#Saxon-HE/13.1": {
+   "jar": "sha256-kZhu6NgMS6/OEN7P/wHmGMAL1jaPAQPaWbK4ixnPddM=",
+   "pom": "sha256-GNXlrhSJtGJbq/CtJFeEkfDsZy5TwQI/UOhyQGV0X8E="
   },
   "org/antlr#antlr4-master/4.13.2": {
    "pom": "sha256-Ct2gJmhYc/ZRNgF4v/xEbO7kgzCBc5466dbo8H6NkCo="
@@ -2800,9 +2740,9 @@
    "jar": "sha256-HBUOPS30tCN7R+KP6iB5+w2jJFeNXMpqX+0uN6Ygguw=",
    "pom": "sha256-W7ihmK21l8MCBLTxwzb9s9KBZTZAPprTNJqyAAMuVEU="
   },
-  "org/apache/commons#commons-jexl3/3.7.0": {
-   "jar": "sha256-p+COwy2EZXHlUnHFR8ELfexqlESH3cKXlnCHkiGmP+U=",
-   "pom": "sha256-A8w8uxyXR33k319cb5ThDrB7aP7iChAHHzWJw30Cd/U="
+  "org/apache/commons#commons-jexl3/3.7.1": {
+   "jar": "sha256-o9SM/NTKGO/4bYX20f4kbMNoHSeUxsfgnOjeq7/AH7g=",
+   "pom": "sha256-LJTAzmnrYQR0WrbHh/jN3phE7KMoQibFoj/lADGcHZc="
   },
   "org/apache/commons#commons-lang3/3.20.0": {
    "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
@@ -2818,6 +2758,9 @@
   "org/apache/commons#commons-parent/103": {
    "pom": "sha256-B0B4FfPBRBoHjhbl3eLer2UqPb378uujtWPVYSEHlL8="
   },
+  "org/apache/commons#commons-parent/105": {
+   "pom": "sha256-MaaNqrtLNhRTeIuQRayHpq6HxwXlePrNmeTZ3bakgek="
+  },
   "org/apache/commons#commons-parent/22": {
    "pom": "sha256-+4xeVeMKet20/yEIWKDo0klO1nV7vhkBLamdUVhsPLs="
   },
@@ -2903,9 +2846,9 @@
    "jar": "sha256-GL+7q7R437Z/Ma6vQow4fzw99lRYLhMJ9wjuHzCGgwo=",
    "pom": "sha256-pIPvmVmcxf4sYQWpHiqnrEbBw1e1Wb63bHBFMm3L09E="
   },
-  "org/apache/kafka#kafka-clients/4.3.1": {
-   "jar": "sha256-UlAbe0dRDGb4mIca2vbSloq3JGVh1EztQ2Q6ilh/CzY=",
-   "pom": "sha256-zDuxoP8ZRxnfk/8pKMjhHZ9GZMkVfwLU0Ien9KWgotI="
+  "org/apache/kafka#kafka-clients/4.4.0": {
+   "jar": "sha256-GrBzF+tmMyQTkkSdMp29xdklHm/8SSaGD0Ldlm6Ivfk=",
+   "pom": "sha256-SYsel5aGYx/d2jurofGTIstZ5PFmTIdcBTQqwW1h0BY="
   },
   "org/apache/logging#logging-parent/5": {
    "pom": "sha256-3HYwz4LLMfTUdiFgVCIa/9UldG7pZUEkD0UvcyNwMCI="
@@ -3002,164 +2945,167 @@
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.1.13": {
-   "jar": "sha256-JqqbNg76iMUJFfb2KRbVUn8k2891mVA4o7DZVTVT5Ac=",
-   "pom": "sha256-YNeC+CJjJEJKKE8oVYxPG0o/vuTyCXTjOXvS+UgXOhg="
+  "org/eclipse/ee4j#project/2.0.5": {
+   "pom": "sha256-HrMP5p/Xv8+dJKgzxBplue4TOX2V59HxQLMpTO5xajc="
   },
-  "org/eclipse/jetty#jetty-alpn/12.1.13": {
-   "pom": "sha256-g5VvXwY15Bw/zgYXoTZqJy1tSTBEemZEiGOLe78ylZ4="
+  "org/eclipse/jetty#jetty-alpn-client/12.1.14": {
+   "jar": "sha256-sZ/GFFAFwpePHYhiZ86hey3CSZr9GqPzw9KfYATzOMU=",
+   "pom": "sha256-sEt5y9iKHDxUoI+Oeb6kq1PigrnUTIw0ek7i85Ralik="
   },
-  "org/eclipse/jetty#jetty-annotations/12.1.13": {
-   "jar": "sha256-OGUk16UhHORU5QQ6mvxVwfbyPezXQ6DZdk7j5W6Gobk=",
-   "pom": "sha256-UOb4MwL4EPDKHk646siQ1yWhHQg3cRBSPCLA5pbLlvg="
+  "org/eclipse/jetty#jetty-alpn/12.1.14": {
+   "pom": "sha256-//qhFC+vKM4csd1Rc1zcdwCm8HVmH41LB0foTTSpkKc="
+  },
+  "org/eclipse/jetty#jetty-annotations/12.1.14": {
+   "jar": "sha256-cHe2p7XwZug2tD8sP4wyqEyC+Fsltmq+5ph0tUmuJ/4=",
+   "pom": "sha256-OOKK6m4Zc1nZq+FJ0/5I9FDKcRwbXpki/9JqeLpCWzc="
   },
   "org/eclipse/jetty#jetty-bom/9.4.45.v20220203": {
    "pom": "sha256-6GaLKkTnymO8Jr36Iyevfj+X9wncvMXnsQnYH+w6VbY="
   },
-  "org/eclipse/jetty#jetty-client/12.1.13": {
-   "jar": "sha256-oIIWzBOI5FTV3apWa9PzxbesawF3c/NrN830YoGfhBU=",
-   "pom": "sha256-BBWw+plwTDs3sOcip23ykUuIwCpWsaY2y1NWYYYTj4Q="
+  "org/eclipse/jetty#jetty-client/12.1.14": {
+   "jar": "sha256-cNsKgQE5CBgCJGbaZBEKol4G14iSzE3Ok1PYZHySwuw=",
+   "pom": "sha256-8K8pF6jpgycgifGQqFS+O9zbI0SRODZ948R68hVlge4="
   },
-  "org/eclipse/jetty#jetty-core/12.1.13": {
-   "pom": "sha256-VYk7PkRngmgkXybodnxH0YHkC5yE3qyfC52ngKG6mc8="
+  "org/eclipse/jetty#jetty-core/12.1.14": {
+   "pom": "sha256-Esdo/NRlScw6xbcTnclZVPG9Hjom6jeux/j2Clo/BL4="
   },
-  "org/eclipse/jetty#jetty-http/12.1.13": {
-   "jar": "sha256-O7hL/dCZJFOYao90Itv1XPd5oKeA/4poBBu2EZ+5l/0=",
-   "pom": "sha256-VUOHJHJyz70q+TN5UcbtSyc8sn2W9lmtNDsakmZViJA="
+  "org/eclipse/jetty#jetty-http/12.1.14": {
+   "jar": "sha256-qJjz2tmcJQVAkEfYScrH9lLs7VhT+drXETlaJs1oHhM=",
+   "pom": "sha256-p8688ejxWCHke/mTUTHLUad3iUxtj33XOuTbKRGbuIM="
   },
-  "org/eclipse/jetty#jetty-io/12.1.13": {
-   "jar": "sha256-lGM4pdtOkGugaY3NrjUDlHNgYs+RW18W6/eHvO5//64=",
-   "pom": "sha256-/VibO1hl/05B42nNt09disWB6d1tsG7PjvGOaBZ1buo="
+  "org/eclipse/jetty#jetty-io/12.1.14": {
+   "jar": "sha256-mkFFLzYvW9luAX8W1rZtGdLWClmB6v03KTZ8HVNetek=",
+   "pom": "sha256-ecSUyrc46e1/SPGxkP7eBV+x2zxxlRyFItIgjCFWBzI="
   },
-  "org/eclipse/jetty#jetty-jndi/12.1.13": {
-   "jar": "sha256-PNOI8Yz32jVR8WSypEUGIpzT8E4OfpN59L7xePHzADw=",
-   "pom": "sha256-KalxrcdQ4HQnQmyBUyIRGvtQLV/jcjEwzcNrQfipoDk="
+  "org/eclipse/jetty#jetty-jndi/12.1.14": {
+   "jar": "sha256-51OxFbGZvHzsUSoQ3GUMlxGMkxF24YeihDUuJCpK3aY=",
+   "pom": "sha256-8tS7kJ9OnBzcXxZ35HG+7toi15DQ8mU9qLExrRWSMVc="
   },
-  "org/eclipse/jetty#jetty-plus/12.1.13": {
-   "jar": "sha256-K445m6gRlRxErKUG3hw133cAIQZztULfwFm3o5N4XL8=",
-   "pom": "sha256-UQV39m7PXemkkRGIrdnxC2EzbBXfgcjoMomum6+SuVI="
+  "org/eclipse/jetty#jetty-plus/12.1.14": {
+   "jar": "sha256-x9OxBW+JITl0fcqEa9uD8628csCE0s6k9B2s9YKsOe4=",
+   "pom": "sha256-6HxLfa6/ZD/IsgMFW68X2jClh8+6/q3l+QozRBYr1/0="
   },
-  "org/eclipse/jetty#jetty-project/12.1.13": {
-   "pom": "sha256-8gnAgRn8EiWExPweN4dfvtv2hFVjljNJ3SoA69JUpoQ="
+  "org/eclipse/jetty#jetty-project/12.1.14": {
+   "pom": "sha256-VQANUfuc8zdvoIUeTM9b+dBAoK/12VYkqz1A1UsR3vU="
   },
-  "org/eclipse/jetty#jetty-security/12.1.13": {
-   "jar": "sha256-ZLFSFBWAl69A2zRaMbtxz+DUpsfBnLWc1MCpckWZnug=",
-   "pom": "sha256-sjUtW626agyz48NGoZ77GQiRvL0OKFmYOIyBNZIOqrE="
+  "org/eclipse/jetty#jetty-security/12.1.14": {
+   "jar": "sha256-YtSiRrl4re5k0IECVUZGagXue1ex3WKT2TlTqAuky+c=",
+   "pom": "sha256-OuQANxWh3Nhnt/lUkyz+qd33Grlom/Rk8r3PUJBUS2o="
   },
-  "org/eclipse/jetty#jetty-server/12.1.13": {
-   "jar": "sha256-l4Jl8axjfFBLU39dVuB9SkfnxLsHUtndZrefW+dUq/o=",
-   "pom": "sha256-0/zt3BS6U1LkbT97VsFUCkx+MmdiLU55SeWxPd0Xnas="
+  "org/eclipse/jetty#jetty-server/12.1.14": {
+   "jar": "sha256-YqLGkeyztgF457GmTUmCYdMbzvdt0ZFHuJ3LLG94TzA=",
+   "pom": "sha256-dQoGe8xPaR7IXRZcktgpRf784FET19xyx5VMf7hNeeI="
   },
-  "org/eclipse/jetty#jetty-session/12.1.13": {
-   "jar": "sha256-MOvV1jiV+XqtDWJqVntAVS1MK9mXit7cRueiO0ZS9ZU=",
-   "pom": "sha256-EA2M/GLkuzHvRRRXFbIm1t7XVz5uX/Gr3yiWsRPy1QA="
+  "org/eclipse/jetty#jetty-session/12.1.14": {
+   "jar": "sha256-WwkeYTK6MKVs6HLgfNwN4mMWPkb4jV3qmTENOm0AiZo=",
+   "pom": "sha256-qGJ1dj+4IMd2abQKWERE//eSzwIfkA/rMfZcFrBSkFc="
   },
-  "org/eclipse/jetty#jetty-util/12.1.13": {
-   "jar": "sha256-PkCOYP5xozeXkAT8Tke/08CKkxzzO0a2pdxNvdCIwv0=",
-   "pom": "sha256-N3uVvzwXLvbqpt8JAoccEKbCRcslNDOWkv3z13ihcLY="
+  "org/eclipse/jetty#jetty-util/12.1.14": {
+   "jar": "sha256-3rKke7llnGkHbaECDQWMDt7bph3NGuvM+D/ORxkWStw=",
+   "pom": "sha256-amQplMjFB6O4BojLoqimYL7Ohi9vO76cYjItVS3V1xQ="
   },
-  "org/eclipse/jetty#jetty-xml/12.1.13": {
-   "jar": "sha256-zPMN3eAya5aRgYo/eXofxEOgYzvxsEmJ7SOHt1dPHgE=",
-   "pom": "sha256-JJnDkCklL6lIQLzeDpWuc5ggtKMJetDIuVghsnHPRHg="
+  "org/eclipse/jetty#jetty-xml/12.1.14": {
+   "jar": "sha256-ER7me70xsYCB1++66RqATo9Uha5dkM1ARF4iKHELD9M=",
+   "pom": "sha256-y+hzxlVUuWa1gqg1Kf6G8KROEwFdESSH2bfS9wlyX90="
   },
-  "org/eclipse/jetty/compression#jetty-compression-common/12.1.13": {
-   "jar": "sha256-kb97c1YZhw/Taa7Z15Ny7Y5s26LktMRBMaKnj6FdRzc=",
-   "pom": "sha256-Sq5gPU5bUMcfnTWbb7NcQDL4JkboLbCQVeEpx4Xs7rY="
+  "org/eclipse/jetty/compression#jetty-compression-common/12.1.14": {
+   "jar": "sha256-Ehooo6rSoDbJ+XBz3cN/Ecs+nz2hNCXywIw4Dq2Tpts=",
+   "pom": "sha256-NiaFP1kAdQH4jlw3M2VBRRpj0LOzf7dEdghjlxcQoGM="
   },
-  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.13": {
-   "jar": "sha256-mHr8o3BqgllVM6tJtgKB932rpoikbyp7KslJjJSEvn0=",
-   "pom": "sha256-8fU30CQqMxoqLEZai5LIKxdoQ6NqzAfEzWB2AmH/Y7g="
+  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.14": {
+   "jar": "sha256-0JlLOoIdKUbB0ciBvks5l+laBdc4EyjXm3wbewQukYY=",
+   "pom": "sha256-FWx/SIhh0SosvsGK+K/a/HIFiR5U1AkxNVNCQO6nu7A="
   },
-  "org/eclipse/jetty/compression#jetty-compression-server/12.1.13": {
-   "jar": "sha256-aeac0e5GE5oqu+FqvS+YNC5uUKyCZR7QhZ3NDFFeOlM=",
-   "pom": "sha256-tWDfPYfiSEasiAgK5h82MrijkWQf7QUQCTXqUQQsI04="
+  "org/eclipse/jetty/compression#jetty-compression-server/12.1.14": {
+   "jar": "sha256-kcYHj+OqRrh3fMqNqSO65CYjzOqjQV+agPfXtqcTIz8=",
+   "pom": "sha256-fqqrL+ylDkZQ3R0Bzs54s7O8Ny7b+QrXPVUrbnGFNfY="
   },
-  "org/eclipse/jetty/compression#jetty-compression/12.1.13": {
-   "pom": "sha256-iPAc25dt2KP6ftl/HeGiISACh7TNBBvMaDw28X++WYc="
+  "org/eclipse/jetty/compression#jetty-compression/12.1.14": {
+   "pom": "sha256-q+QeS9e/d7sYE9fVL5KbvhZNQmLoY3UUXHgK++/5rXc="
   },
-  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.13": {
-   "jar": "sha256-FcgsDs0b4I73dqBr8Tj1NRwlVNhP0CvXKqHQ3IjBCg4=",
-   "pom": "sha256-sWDp7rCl0KIq9CvQc8+/VZaPtrtZ6WliSCjvN2+ykDs="
+  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.14": {
+   "jar": "sha256-0zP7Mvu9GUKayEi0+U6LD2iN2XSKWrWernB2mVVidLM=",
+   "pom": "sha256-Uohlkzy2f62l1Mlvq5OVRs4nJCQF1KJkciKxuFXNEP8="
   },
-  "org/eclipse/jetty/ee#jetty-ee/12.1.13": {
-   "pom": "sha256-gh4rt+ArjoPSVmoEj+4iJt05i6Azkl2wFoAVp8l1CdI="
+  "org/eclipse/jetty/ee#jetty-ee/12.1.14": {
+   "pom": "sha256-3x4V51TjoVPHhVjmQhnnamsW22EsU+x8gGOCikl8MBw="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.1.13": {
-   "jar": "sha256-P8OgRcLy/N6HfKL/UxLIaoXGAyRIXMY7eEVsgJ/2no8=",
-   "pom": "sha256-mky45b6BIc+k7wH4l+O2suCvz+OTKxIoq8x7cvO6eIk="
+  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.1.14": {
+   "jar": "sha256-lwMh8GZfHAKX+hMf1yAUyhLidNRbLvNh8J44MwAdIQg=",
+   "pom": "sha256-/Qm/UBLxzD4TPUlyWQo7msRlvQKz+fps+BlexyYhh2c="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.13": {
-   "jar": "sha256-2R7RpaEgxXIaY8636Wl/tfH2UhRhpX0cKv3oxERx8Wk=",
-   "pom": "sha256-e5aSs4wq+/mTr1ead/Y84cQMfapZVofEKimGCFMoJwA="
+  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.14": {
+   "jar": "sha256-IJwITbB3HkYIzRWSnSGlh/brVeQJwBXVriA+x6uQ4y4=",
+   "pom": "sha256-Smyc+MjdesVQ25TZVdnnPbvK2xKuCCz2VC4Ee5Rt7BU="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-proxy/12.1.13": {
-   "jar": "sha256-y9rPX6gjA32qVZgX9WUrbGQFfjF3wPr0CYZn6fdA+rI=",
-   "pom": "sha256-F3VzubXTMpDumBKMPoeDHRo2oOPf/JAmh90NvpPO75A="
+  "org/eclipse/jetty/ee10#jetty-ee10-proxy/12.1.14": {
+   "jar": "sha256-Pm7Y9hb5aHa2MFq0EBQ3/AwcMAW5rmsEcFVONY4Ar3U=",
+   "pom": "sha256-Lxr8hkT7vox1cedK2Docmxv1RMIeESE1Fj0ERM0xZUQ="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.13": {
-   "jar": "sha256-NhN0w79MyT1FJ1yi6fdKko5l5Tfl9Q2mRREzBqJ9vlM=",
-   "pom": "sha256-ONR65v53AJ4THd9f2xLgrUvNjtfUB/3JCg24NMmhViU="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.14": {
+   "jar": "sha256-z+pvqDG4vxGauXpzJx+2EZSmeMn/ygZhquzv3lM2jto=",
+   "pom": "sha256-Uqsk7eNSwd8ofgksGeJQB3VFthfepxucYqHXSw9BvgM="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.1.13": {
-   "jar": "sha256-OnBWJ2Gsf+PXMYKEm1y+vPX3CbZgnVDnJynXOIG6f5M=",
-   "pom": "sha256-5BIy5RsowCJ9aadVtRnlZ60UXpsbSbfTGs35yK6rZcE="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.1.14": {
+   "jar": "sha256-irF+IFTCdwTWyJSsG9cvn630/u14+J6GF2Yk9g1hWpY=",
+   "pom": "sha256-vyKjrFxYX7qVi8fdPuJ/u6nXSdZ25qsHDElwENteglI="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.1.13": {
-   "jar": "sha256-GNEozMQVWfeuHEH6Wo8Z7lgpv4Zw+mPpzooqvb9aT5o=",
-   "pom": "sha256-p4RZxrtK3GbbXgSoZNGK0t9hZO8u22cONnRxkz5bT5Q="
+  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.1.14": {
+   "jar": "sha256-lQ6sQ0Qqu/mgvf0jAhnNewu3hN5+3q6X35jMwZyXtjE=",
+   "pom": "sha256-FghLM8efyZ9Vqn2WoXLwaONWdJ5jPZpvMwATO+dCmmQ="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.1.13": {
-   "pom": "sha256-7MwfPyuGvspVhKJNb8OwEw0QgO1uKOnYMTqrRsQwTm4="
+  "org/eclipse/jetty/ee10#jetty-ee10/12.1.14": {
+   "pom": "sha256-ayhe7Isq3+zvvJ63PkZ9mSVfKtbrxVlDn3I+HCDbDmo="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.1.13": {
-   "jar": "sha256-Moho8L9lCj+0z4F4yVZXRJgMyKnQyKWIDtGmvt+yYm0=",
-   "pom": "sha256-9rsLEZWPIHu4xwa4+Js0aPDT3OEI50PE7h/gk8b8xGo="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.1.14": {
+   "jar": "sha256-dOQNc9bYBtQHaJ/G1TOJel+bgVtiGsyees5OBXGDjjc=",
+   "pom": "sha256-jgZKTgV/eGzrUNF53pr2m+JF5LC1/1mlMDEQXzqyXT0="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.1.13": {
-   "jar": "sha256-EHUhMZkcB8iVOSw9ROv7eQrf/Z5XXxPfRjYYWGolzSQ=",
-   "pom": "sha256-9+ftrBVzcD++xyOAphLNQ5QkiGicAeXjmQkx1QHTNjs="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.1.14": {
+   "jar": "sha256-6B0KxpG+msqRYET3jNPc/MaoSgB8dQhm0iZZGEwZr64=",
+   "pom": "sha256-30obm6rIyuR4WOyOhfON6VqWLxYexifO4zvnPcMQPhM="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.1.13": {
-   "jar": "sha256-lQE5h4fNPcc8iRKQGDClgdNovDuZeVJ3hXfuBfcw9D8=",
-   "pom": "sha256-McRwyzvOQdJBHJxYhtRg+vcxlsvt4mh9djD13GIio7g="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.1.14": {
+   "jar": "sha256-6jeqfn9n+IdPOYSnRa32M9vsp/12J8N2tO3fY76W8C4=",
+   "pom": "sha256-MPYfIrZJXkRYYwKCL5bu5oP7DewZPsBWsYSV1MDGyGc="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.1.13": {
-   "jar": "sha256-so2F1B1+Ni7rUd2x9uFGVte4EVEJeoEtGCYZn+dtMI0=",
-   "pom": "sha256-uKkUJ9ImkUT/TGaXNKPBtvCmECYKhcHKGJc1Ux9WAPo="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.1.14": {
+   "jar": "sha256-+mVfsHveev3UIuOO9XNbgTpEGmCfFbdFqoh+gk4kYk8=",
+   "pom": "sha256-rvvNj4nYzIZONk4Uf3yBmxLDxB3A0xkE/EAz/IH5qI4="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.1.13": {
-   "jar": "sha256-jZA6b4+aVgyuFsElRX6UuHpmEkNpdnO7fac/DFYOqsY=",
-   "pom": "sha256-2HLFvDziQoQXGfd8YWseQxmKo7yhXgHo1JzYo5sDQAM="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.1.14": {
+   "jar": "sha256-jNFdB/hPJ1nqdn3VmbHZUc9VkiZKNQRS4IIA2QlQ3gY=",
+   "pom": "sha256-fRLDpYpfkaofid8PCS0C4mOxwHYl5WXCQAmPZTwaTDo="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.1.13": {
-   "pom": "sha256-BOmDX3MyxqrllydcX1M4dY2pni5M7b96viKIpPGJC64="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.1.14": {
+   "pom": "sha256-/DnjQkP7dyxcrfeewquEi0AVx5loFZ6rg2nwURyJZp8="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.13": {
-   "jar": "sha256-e21HK0CkTwlFnegWiCoGZnhQyGZP1YUgG2NPpZcJVHk=",
-   "pom": "sha256-qDpAN9zj4J9/cDiZYDFIjf+MR9VM/ICXZX/C8gbCdC0="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.14": {
+   "jar": "sha256-u3PlOUXcHQU2otbbqjQiEjlNP74cbbVOLN8NJLNK2fk=",
+   "pom": "sha256-3gc2tJI34UYj8BJcg8PQ6JMFuJPaDU527sgm5Sc5FD8="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.13": {
-   "jar": "sha256-/NOr8eR0l1H8haeznGFPhf6wfu4Ly+e4yxC5u7FZBNA=",
-   "pom": "sha256-QLPLVrtREWua9X7NziG52zGpoNKADjmaM3/cELOn/6M="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.14": {
+   "jar": "sha256-Jp0a1OPfKcVDLEfLQlzCwZked6qn+asN6UGSde6JS5E=",
+   "pom": "sha256-GFJMHIlPrsx6NxRh69nZdqa6yy6fhm2XX633ALsW/3I="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.13": {
-   "jar": "sha256-2+Ia3r81fycDOyt2u2tArl7KpA/jukudEL9/R5X6k9w=",
-   "pom": "sha256-NDEMVNByvMfJcwpRrNOjOO2hRWzuNwk3htmxyxxXhs0="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.14": {
+   "jar": "sha256-8vQhtkLd3SeJrEGDADHaqyL6YJRprdxkXaf7h8jmraM=",
+   "pom": "sha256-l3FywX4hGESGkPjj4zBER4+EGazyGYMjOg+5f6mYMJk="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.13": {
-   "jar": "sha256-K3HG/VNhkokYjBaa2u32F+0BIT0sj3Bj5MLQqIu/fs4=",
-   "pom": "sha256-WQ3BwQjlpcVGZxUOoQ8Yb9UHsuZ0ld7Hm//1IHRtSSk="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.14": {
+   "jar": "sha256-mXCy1F9pxpNUWcLQwfwxVae0EmIaPg3UyJY4LNj7UAE=",
+   "pom": "sha256-Is0f3kxUwWtV0/SXSJu2guv0MtN9rWR0+piB/G1A97g="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.13": {
-   "jar": "sha256-PR7O0Y0a7nmqgy+pDrAh4e7p9xfEN6oKuBuNha/+NcM=",
-   "pom": "sha256-FiRQYF+jCegl6ujhLpMX2NFAjUEd62wg0Boq444SWp0="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.14": {
+   "jar": "sha256-ugGXPViVfGva7Q/ZDxgN+mT4mqbTSrSd1BxXqf/68Oc=",
+   "pom": "sha256-iFdE6Ko8kWILDbKjdysQcushUoYlDIJswlXOIbANCHw="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.13": {
-   "jar": "sha256-ZD+ygqdbGoUDmQAg21y+9IC+EtyZfTfYqybdLVwZHu8=",
-   "pom": "sha256-a42lCjpsKcNYWzrehat3T0WSmnXSwLYBK5JeMq2udTI="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.14": {
+   "jar": "sha256-Fr9C3PEcGDb1xIXqq/dVBKYjPdm5TbHnbllhnvMhOSA=",
+   "pom": "sha256-gdXMpQgby/FrQdMIdvD6Yf4An13vyh8dV8uY0SwxUoQ="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.1.13": {
-   "pom": "sha256-YH6j0AyaAMKLS2EctgyMAiYN+3KWGgzPv/ThxLmkNz8="
+  "org/eclipse/jetty/websocket#jetty-websocket/12.1.14": {
+   "pom": "sha256-5uPaRcu+h0HACUbTB6vbvxzGdQJtMgTcgZB6Bz3acmA="
   },
   "org/glassfish#jakarta.json/2.0.1": {
    "jar": "sha256-UlObOUmLhsqZELDqzGCKjHjejbOELKqEvIcWk3IgLMA=",
@@ -3168,95 +3114,98 @@
   "org/glassfish#json/2.0.1": {
    "pom": "sha256-cy6ymd7/ZLUy7tLYkMtdoftAFHWWwIPrLXH0Y+DM7XY="
   },
-  "org/glassfish/hk2#external/4.0.0-M3": {
-   "pom": "sha256-h4t5Hl6qPIcE76MFUNGl5XF9yA0xS+a8szPMBWgC3WM="
+  "org/glassfish/hk2#external/4.0.3": {
+   "pom": "sha256-lMDpEZHgfBm5kaMhHU+OzaCdArshw15Z7B/JNB2Y/gQ="
   },
-  "org/glassfish/hk2#guice-bridge/4.0.0-M3": {
-   "jar": "sha256-uYffaAqabCjWwxwwFt4nC+9tJW6grCFaxDUbwLRmqb8=",
-   "pom": "sha256-1JVj7Dmce8FwJ9QYHyR7ftH+TRRIRy/EqPP0OJlK6KU="
+  "org/glassfish/hk2#guice-bridge/4.0.3": {
+   "jar": "sha256-atHV5UmEHYsazK6DOxfF/Kl+r2LSdhvzogpFDmWUNaY=",
+   "pom": "sha256-oySFN6kmwaS4RTYThWuLSJs46+UYbyBcNEoFwuP2FHc="
   },
-  "org/glassfish/hk2#hk2-api/4.0.0-M3": {
-   "jar": "sha256-ZvhZkW5qfeNiKXOs9/ZyqJXJusgWIggN+7laybAhsfg=",
-   "pom": "sha256-2ldYwcrGDJCVjWfLuaP++EZVE7gyTvQ/9si2VeHjJtc="
+  "org/glassfish/hk2#hk2-api/4.0.3": {
+   "jar": "sha256-yT6V4cSFHOeuJOObWqT8eChFe3oB9Ceq5KZyGyiM7ko=",
+   "pom": "sha256-P8fXUpxiLXpYULOXSv4oav7g4FRaq3k6Z2U3hbIvhtk="
   },
   "org/glassfish/hk2#hk2-extra-parent/3.0.0": {
    "pom": "sha256-7QQT8DTUZlo32xhiyiquiq9NjKuJTSrKTna7zN+qgFk="
   },
-  "org/glassfish/hk2#hk2-locator/4.0.0-M3": {
-   "jar": "sha256-KQAnOV2Vv8u19AyZI3am8hx1v2PJyNTfPPwDS6GoXe0=",
-   "pom": "sha256-UPXyftFr6i4tPdqL7CtLQIr6plzyi3ySP/KwK9cQkSY="
+  "org/glassfish/hk2#hk2-locator/4.0.3": {
+   "jar": "sha256-c4xaVxMkC8Ky1K2tHfCgSAphEdwyzML/Gg9fPbiAD0U=",
+   "pom": "sha256-O73E6hum4xu2LGXAn9hzNZxB0HARH1FUQjlgZLT3+ms="
+  },
+  "org/glassfish/hk2#hk2-parent/4.0.3": {
+   "pom": "sha256-92THPLdQ8bZM/zFhoqbLBgK9dUuPc5SPXsZEFgE9SCA="
   },
-  "org/glassfish/hk2#hk2-parent/4.0.0-M3": {
-   "pom": "sha256-r2nz6US27idzz1BnoGR+pbNkKj60iZUTT2lPQFaO4jo="
+  "org/glassfish/hk2#hk2-project/4.0.3": {
+   "pom": "sha256-qhhbnOjfVm/+CB2f5Pan3euqmBWf/jam4vRn4Qz5VT4="
   },
-  "org/glassfish/hk2#hk2-utils/4.0.0-M3": {
-   "jar": "sha256-unCHgn/omvPYJPwmVWyYXOmvoMww+qJOi2UUXKD+/PE=",
-   "pom": "sha256-YJoXFaqpUEu2K0tT6Ndf61iAfGtYdDrV88HYw9S4RIY="
+  "org/glassfish/hk2#hk2-utils/4.0.3": {
+   "jar": "sha256-24qVNjTlwjvMik/RIt3rWsKSgxQqCDV8zrS9y7AoiX0=",
+   "pom": "sha256-PfHZpVuL6fM7Ftxxhq6G5ySrjJzhybo3AWLpiGHA4TI="
   },
   "org/glassfish/hk2#osgi-resource-locator/3.0.0": {
    "jar": "sha256-oYZsz92qKfGNpdOd9mKJSrLdmQKZSlAA52RPbMHjflU=",
    "pom": "sha256-nxPzihfjMzJMF7uo68PDkvZq3rkVZAN3XN5V7HMe7Pw="
   },
-  "org/glassfish/hk2/external#aopalliance-repackaged/4.0.0-M3": {
-   "jar": "sha256-ZcCruUbSqzoSN8YQ8kvxXwRpYVHpyvvhr6bO5S++1e0=",
-   "pom": "sha256-V9aw+yZOT3V7k1nvKC2cmXhG74JSSlA3Kj6GN8WKYe0="
+  "org/glassfish/hk2/external#aopalliance-repackaged/4.0.3": {
+   "jar": "sha256-rrfWeyBzChUzRICD3V1tbIN+V3sQzPHlNM8JUbxXNHA=",
+   "pom": "sha256-bvsISXEXIyIXWwD1cbST2szODGxDQUMuaMIKsk2ooDo="
   },
-  "org/glassfish/jersey#project/4.0.2": {
-   "pom": "sha256-B+gRzkC/ePfHJYgDYvynnpWpg33eVof/w4l3Faxunc0="
+  "org/glassfish/jersey#project/4.0.3": {
+   "pom": "sha256-rnDwvZoZc5/hn8g2ENd4MXJDaVtt63ffsObnP1MM7lM="
   },
-  "org/glassfish/jersey/containers#jersey-container-servlet/4.0.2": {
-   "jar": "sha256-kxe0ycyPhpBv5vZLKuYT17WG1/s5bNE+r2FaLVuxQq4=",
-   "pom": "sha256-6tycCeiC34zEmS8owR+/WEIxwRIgUGLHGdOCeLtxKt4="
+  "org/glassfish/jersey/containers#jersey-container-servlet/4.0.3": {
+   "jar": "sha256-3fBUo95UoevCZTuqfNvZoKVFXb/4JgK8vGSkn7s+eWk=",
+   "pom": "sha256-MVHGMEhf47Q5zeVF9ZWwH2Sq1Gpz8ShHPxxbZDottaQ="
   },
-  "org/glassfish/jersey/containers#project/4.0.2": {
-   "pom": "sha256-pnhynmlvK8EF9ZSaurx/OMOWV5CqdTMtvMoz+a1qRak="
+  "org/glassfish/jersey/containers#project/4.0.3": {
+   "pom": "sha256-RPTERMLM0KTDq2+eWy4KhZWRepSylt4xVMDsfQ6XolU="
   },
-  "org/glassfish/jersey/core#jersey-client/4.0.2": {
-   "jar": "sha256-kf2YbufH+kaLL2Adeizfm/rWzk+g+/XU9+bQwHwSoCM=",
-   "pom": "sha256-1C4C60t/kOfB1Qb/4jn3M1mLOc8xIS/wYk3Onbjtb6M="
+  "org/glassfish/jersey/core#jersey-client/4.0.3": {
+   "jar": "sha256-T+GqJQufD3COX1ZBRo1QzXc3dtI2km8qUdPs4n2Nb/w=",
+   "pom": "sha256-OOJDHuDS2aPRfaI3i7YHyi69spDVhCicrke4lEiDxFs="
   },
-  "org/glassfish/jersey/core#jersey-common/4.0.2": {
-   "jar": "sha256-g0ZoFcRtj4E1CUEZhqItHToqvlcrFbAwePmLwCAVRTg=",
-   "pom": "sha256-w17tpd9dtVkzIjOCNwlS06QcdGHLpAWBOC5o29YNojI="
+  "org/glassfish/jersey/core#jersey-common/4.0.3": {
+   "jar": "sha256-ZICDf6Y+3XEUGqNeTY2NFczUkjQkbODT7z7tuejLHAM=",
+   "pom": "sha256-5nf28bZH8Q2snhb25mrSznC073EtPUYKAylgNLhJ9lg="
   },
-  "org/glassfish/jersey/core#jersey-server/4.0.2": {
-   "jar": "sha256-ySAww21rcs6lNGT5VOIyYO0a01Wcu2UyZEl9g4gqmro=",
-   "pom": "sha256-9D599HF68zkv1jBRCrhfJAZAHjh6yItydQtfcsLO7T4="
+  "org/glassfish/jersey/core#jersey-server/4.0.3": {
+   "jar": "sha256-fmLmqWpK7cfpkFuOQp1HaLmzrESeajWsm4xbEAQ2RDc=",
+   "pom": "sha256-Dn5TXhvPXEgiHl/6fFO8ENA87KuzMQ5dshlM/H3GLTI="
   },
-  "org/glassfish/jersey/ext#jersey-entity-filtering/4.0.2": {
-   "jar": "sha256-Yzr79fPBrlOu/77B9IaoeERvGeyN9CsveVywZiDR25A=",
-   "pom": "sha256-YhJQqmeiWlDVSDUbAAPvkYbN23FUJAVhiPfSEbm33uY="
+  "org/glassfish/jersey/ext#jersey-entity-filtering/4.0.3": {
+   "jar": "sha256-ZFA+4YxR9mDUVuJueObLET4GxjIOSTR7pXInRoYsjxw=",
+   "pom": "sha256-WF+f64s69FlyxwREY/JsY+sqBLAH690I+Vy3rLAv8JI="
   },
-  "org/glassfish/jersey/ext#project/4.0.2": {
-   "pom": "sha256-3fSasEBmXGw/fS91lOhoe+EXyhETFVG9Rl7ucilPDd4="
+  "org/glassfish/jersey/ext#project/4.0.3": {
+   "pom": "sha256-KUG7aXhOFy65zSI9dW+ppMEhAmQMCnVBbcmEdy52QiU="
   },
-  "org/glassfish/jersey/inject#jersey-hk2/4.0.2": {
-   "jar": "sha256-XfdY/FXQ1820MbTJq1D79hOWXOCniY0akj2VfjqT3yw=",
-   "pom": "sha256-WV8RMvMjuGDVjMPXpZ4SfWylhBFmIpenKXLKwyb0CN0="
+  "org/glassfish/jersey/inject#jersey-hk2/4.0.3": {
+   "jar": "sha256-+pMy0Z0mB6Mf4mz1IGX17oanY/GgkWaKTVNRICqEur4=",
+   "pom": "sha256-YVk2CeGFPMn8TaMS61cOL4bb0kSMN5B8s7wlCRLugwA="
   },
-  "org/glassfish/jersey/inject#project/4.0.2": {
-   "pom": "sha256-MGREt4Srk+g+PzflejKAeGEPKY1k6QSLCyKeknnZ4zo="
+  "org/glassfish/jersey/inject#project/4.0.3": {
+   "pom": "sha256-m5XVLebCeqZW9U5lWYgIjU0DRgM6Hjil4JXbLnvYfII="
   },
-  "org/glassfish/jersey/media#jersey-media-json-jackson/4.0.2": {
-   "jar": "sha256-76L9rSbplK3eT4J8EeRKtf0888Pgqk+Z6O79G4NEn6c=",
-   "pom": "sha256-p7O+Bm28suQjltEFA+3BAHYzAIypFdQYKrxGxyXzD2A="
+  "org/glassfish/jersey/media#jersey-media-json-jackson/4.0.3": {
+   "jar": "sha256-zYTyg2JL+vNeNUNTFi1ccBopf7Wap45eKzR9/QnCCGA=",
+   "pom": "sha256-j6xi1pW4ysBBq60HB8dmmGbpgvtq4+kpRuKzkOHtGi0="
   },
-  "org/glassfish/jersey/media#project/4.0.2": {
-   "pom": "sha256-GHqOg3tV41BQZUIh56kT1Zy99gUPssg7tTLvbREmNO8="
+  "org/glassfish/jersey/media#project/4.0.3": {
+   "pom": "sha256-YT1AJhEFWNXkKSDRRtFQ3WUix0ztoQ1jOcnZhaVu960="
   },
   "org/hibernate/search#hibernate-search-bom/8.4.0.Final": {
    "pom": "sha256-XC3/spXiWY2OZ6MBzD73SddpQwKAAM+M57wyErh1qgI="
   },
-  "org/infinispan#infinispan-bom/16.2.2": {
-   "pom": "sha256-P63XorAefCVdMAyrstbFqZZUFPOK1vQHSzmXINtPNYA="
+  "org/infinispan#infinispan-bom/16.2.3": {
+   "pom": "sha256-7dF3o+O9mnR62a/EFj3uksf6/OQptu4O8GhEVtLXcro="
   },
   "org/javassist#javassist/3.28.0-GA": {
    "jar": "sha256-V9Cp6ShvgvTqqFESUYaZf4Eb784OIGD/ChWnf1qd2ac=",
    "pom": "sha256-w2p8E9o6SFKqiBvfnbYLnk0a8UbsKvtTmPltWYP21d0="
   },
-  "org/javassist#javassist/3.30.2-GA": {
-   "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
-   "pom": "sha256-QieFHLcOQ/c6zti//mkt465EEsSmLc3/BV5RPuPYAaM="
+  "org/javassist#javassist/3.33.0-GA": {
+   "jar": "sha256-FiBHitxfTS7M01bllRPCcPFQi+1TznXe/7MQe3tD2yw=",
+   "pom": "sha256-QK6s6bv9PrR9Svfzrpbq3nzd3jXE6gTacg+cwgHkxHc="
   },
   "org/jctools#jctools-core/4.0.7": {
    "jar": "sha256-+rNz5Icz4AvfcRTtvbSfVBFLAjfgiLFhwFmEpnBf7VA=",
@@ -3272,7 +3221,6 @@
    "pom": "sha256-8VBdldBBbisuI50ZwnhCX2z4Uz6JlY6OC0vNfHlol3E="
   },
   "org/jspecify#jspecify/1.0.0": {
-   "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
    "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
    "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
   },
@@ -3329,10 +3277,6 @@
    "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
    "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
   },
-  "org/junit#junit-bom/5.7.0": {
-   "module": "sha256-Jd5FSzrdZ2VNZpG1PedZO1ApZ7X/VJVHsQTXlh8aUr0=",
-   "pom": "sha256-NfsV+NC+4rWQCiKDJ2I2ZVL5o0nFbO1guhI85Hc4/wA="
-  },
   "org/junit#junit-bom/5.9.0": {
    "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
    "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
@@ -3409,14 +3353,14 @@
    "jar": "sha256-Vmz+fuo6lu990vTjA5Tt78pxRUUFUT8JD6VL4hxSkII=",
    "pom": "sha256-EI82z3gKGMMlQx7nqyzks3yb6fLDC/s/KYtnzt2c9dk="
   },
-  "org/mariadb/jdbc#mariadb-java-client/3.5.10": {
-   "jar": "sha256-kZuMHHcdnuNGWBFGLyQslUOrQB4UDGSYjdvx2KvLGLI=",
-   "pom": "sha256-ND91vpaRgutXf3cwyiZW2be4zILWHRnq1jqyMBp0F/I="
+  "org/mariadb/jdbc#mariadb-java-client/4.0.0": {
+   "jar": "sha256-uxIR2sWe9MVLeorUdVqRPTbS6Bs0yh1Muf+p1WM98B8=",
+   "pom": "sha256-TCcoQxhcxT8YlVkYOeNKOkk9u4Xw0RtzHyV50+J5JGc="
   },
-  "org/mnode/ical4j#ical4j/4.3.0": {
-   "jar": "sha256-BaVAG0BKSYO33XEhdPLWGa/wAyAKfs94zdrKCtmfyT4=",
-   "module": "sha256-b9duMvs/rWUiUpsYaKYq/pF/gleZY12lBwnhiNhYpzw=",
-   "pom": "sha256-C63LRtnxledi5gXVSskKasqGFpPxnnM5MFLwblmI1Cs="
+  "org/mnode/ical4j#ical4j/4.4.0": {
+   "jar": "sha256-9MrFxKFtjA8iKK0OMiG5DQaa4O/qc0ArUYiEaOhkBfk=",
+   "module": "sha256-qqOaLFmqKjxYMqwx1ti4jcJhwU8VlMyHjBs0YNuG/MQ=",
+   "pom": "sha256-d5p3e8iaKZJkXbnupc4MkCwIrXOl4eokHhtNi9a2yis="
   },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
@@ -3440,32 +3384,38 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm-analysis/9.10.1": {
-   "jar": "sha256-3t51ohMGtll07Nj4cRT/aXDwn7eUFXpMoJqyXIiMK/w=",
-   "pom": "sha256-U0+7hfZDwjMGkekmUuxA3Ul7Tyee8T2CnYWFiQXTO6M="
+  "org/ow2/asm#asm-analysis/9.11.1": {
+   "jar": "sha256-OpF2kofQoYYzPW44Tl1O7DfkuPcF3Pkg/0rqTMRS+sI=",
+   "pom": "sha256-tWdKamgBi7mbe0HizDnl7Ppmy16rD5IYIeXavm1Ba+E="
   },
   "org/ow2/asm#asm-bom/9.10.1": {
    "pom": "sha256-cJRy1pz3hdS2ee7g5uBXXUsQRHbd81Jl7xEX5zwSnNQ="
   },
   "org/ow2/asm#asm-commons/9.10.1": {
-   "jar": "sha256-bQq++3y/ly6hbts37BSDU3JQUGOkX5dqt+qIntlJeJU=",
    "pom": "sha256-zrLEPzonPbiK+GUtie1jEvPpGhoeD/xveCMWknjPeVw="
   },
-  "org/ow2/asm#asm-tree/9.10.1": {
-   "jar": "sha256-PfsNW2oQbNQLWyUOOZNfvy+Sf0R3VGpTaaOsYJzwUGs=",
-   "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
+  "org/ow2/asm#asm-commons/9.11.1": {
+   "jar": "sha256-alCV7FNyYVaniyzS79RbxOh3dU7KfCNPYSJKU9a/pmE=",
+   "pom": "sha256-JObFFqudpXrRFzacjpFdEGo5ec2wrEEkkBDX1dflWwE="
   },
-  "org/ow2/asm#asm-util/9.10.1": {
-   "jar": "sha256-G7mdCR+6JZfcbVEZPpu88NhEfn7Za9jwGYsYFS8JZVw=",
-   "pom": "sha256-/OorrXho7RiUmi5xxAzybeFRbRZEDmP1hcPgXShcDSs="
+  "org/ow2/asm#asm-tree/9.11.1": {
+   "jar": "sha256-KxXDwbKIqfrTuyzW2Yi6lSFVSRTtHyogKRQfo/SDFUo=",
+   "pom": "sha256-w3JQSGA/fJxokcJSuVpVhTIKqCGh48COwAgmwLl9X/c="
+  },
+  "org/ow2/asm#asm-util/9.11.1": {
+   "jar": "sha256-I/3/rN/Dj0R8vYuA4Fj0YkUfpdRwnkNwZ9Uw+mUTV50=",
+   "pom": "sha256-y+T/bSxIxD9/mnik8JIiZCu/TanYBgpC0pCtBGGCrVA="
   },
   "org/ow2/asm#asm/9.10.1": {
-   "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
    "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
   },
-  "org/postgresql#postgresql/42.7.13": {
-   "jar": "sha256-bg5MwtjK6QIIT4orGHKLBzpv2dH4fJ2L/48pjBgYW5M=",
-   "pom": "sha256-OVdBfsruNCUhthMQ/cIb03/Li7o/dUfs6beP0DzVPyY="
+  "org/ow2/asm#asm/9.11.1": {
+   "jar": "sha256-rk5uENWdChUAMXdkshiBrYg/hVDjPGbmFC9wMsb7Vmw=",
+   "pom": "sha256-EfvD2JWQv4qMdgEtRYiqA6rPVPus++lLHnZad/hsIZo="
+  },
+  "org/postgresql#postgresql/42.7.14": {
+   "jar": "sha256-c5FFJzBaQMzlBLDT2QsjyvVlE2kS1geuiufFiVUSMyw=",
+   "pom": "sha256-t+ZszzCIy6BNaOw3TaTpgWhvr+Qm5Mpp1tJ2QnF13GM="
   },
   "org/reactivestreams#reactive-streams/1.0.4": {
    "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
@@ -3489,9 +3439,6 @@
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
-  "org/slf4j#slf4j-bom/2.0.18": {
-   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
-  },
   "org/slf4j#slf4j-bom/2.0.20": {
    "pom": "sha256-NRo9NPCIaUImjvzykXCMSN+tzn8mQ4N+/bSmlU1ObGI="
   },
@@ -3505,15 +3452,12 @@
   "org/slf4j#slf4j-parent/2.0.17": {
    "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
-  "org/slf4j#slf4j-parent/2.0.18": {
-   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
-  },
   "org/slf4j#slf4j-parent/2.0.20": {
    "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
   },
-  "org/slf4j#slf4j-simple/2.0.18": {
-   "jar": "sha256-gmi9AYpXCbByCeDYymIho3WEuhvBK6mFuDNagsZIvdA=",
-   "pom": "sha256-Pujj8RjAy41D7iyW2Q2CXGnYSSP0muShTVM6AHAkuZk="
+  "org/slf4j#slf4j-simple/2.0.20": {
+   "jar": "sha256-jnAUBHhqT4chnTnUhTyG3+ToaumTdqOXSd9sCOdQIuA=",
+   "pom": "sha256-rh7kQFmIPJIXDCjkVImY+QXCoWmYKAk2ZCzjwpsZYFY="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -3536,167 +3480,160 @@
    "jar": "sha256-THZss/hVQV7nNLI5KUmgtvEqYIeTNKdFGN6vYnDTLjY=",
    "pom": "sha256-UJ2hJ4CKAu1kI4+pegrFvrGHw9emwb+RBZXLUZI/nPQ="
   },
-  "org/xmlresolver#xmlresolver/5.3.3": {
-   "jar": "sha256-H+TVuS9wjc24LbzhKRngFx5rXKYsbcpiIEg2JQmP618=",
-   "module": "sha256-DeilBgQ5G2UDnI/6PxQRiSJ+x5rFMyPhPiunKIy3no4=",
-   "pom": "sha256-JhradtnmZ2AI3Kw3ek1FiXSRZrYGVZ9Z8uRepi2Ldew="
+  "org/xmlresolver#xmlresolver/6.1.0": {
+   "jar": "sha256-v3h6Rpz8WR46iW3I7ziMLIvOEVAMx9N67RYRNyg4IDM=",
+   "pom": "sha256-LG6iTZqqV1XZKXEz6+iFfGq7Bu9FmOGwi+3QVKhTw7E="
   },
-  "org/xmlresolver#xmlresolver/5.3.3/data": {
-   "jar": "sha256-sMSHrS8+VYvo2CnJFtJFjRCspqW6+npNBSS3CEXkilw="
+  "org/xmlresolver#xmlresolver/6.1.0/data": {
+   "jar": "sha256-HW5NuZQBroujw5CrfLTXlKRghOGja9yvrpHiM458Ww0="
   },
-  "org/yaml#snakeyaml/2.4": {
-   "pom": "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY="
+  "org/yaml#snakeyaml/2.5": {
+   "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
   },
   "org/yaml#snakeyaml/2.6": {
    "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
    "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
   },
-  "redis/clients#jedis/8.0.1": {
-   "jar": "sha256-IvS6xerNcIJfjLepgQ8lL05znS5Wey3daGDncYAQlts=",
-   "pom": "sha256-PV0/USDEKRZbqDfQ/PXHRXRX1Azl9Tn7Ymfti6Le344="
+  "redis/clients#jedis/8.0.2": {
+   "jar": "sha256-NPuFxnKR/XDO5OLoYkCwwVXqi5mBdZdeJk2Guq9U/8I=",
+   "pom": "sha256-fM6fZ+36vP/CbPs2i/wbSOGCjT086esTNXYnM3oELVc="
   },
   "redis/clients/authentication#redis-authx-core/0.1.1-beta2": {
    "jar": "sha256-zFbtsIs9+FYs3awQjcphkH0hzErQTeBen10bAQWDkK8=",
    "pom": "sha256-ts6SnYo8uaOsuaueqQioOyDvMVbVTdNYnxkkMir/+yU="
   },
-  "software/amazon/awssdk#annotations/2.55.6": {
-   "jar": "sha256-Z16bTiWZl3lt8fIN+wEan72AUpMrxY7nuD4MOCj9+qg=",
-   "pom": "sha256-g9CHuFOXWN308QCyfDwLc9sH3wkLTRnp7JzZwLrpm9s="
-  },
-  "software/amazon/awssdk#apache5-client/2.55.6": {
-   "jar": "sha256-eakjaHwzG/nm8Qq0Y0vtVDF1xrzm8lhJN+2aR7JTY5Y=",
-   "pom": "sha256-9l6JP2GOZwNjz35txNJ8wKhtkE8nIRck/XsqVny7PoM="
-  },
-  "software/amazon/awssdk#auth/2.55.6": {
-   "jar": "sha256-8+YJQ/4QbNQm9wblI/nS2w5ytz67NWM/odw2lAbQ0dw=",
-   "pom": "sha256-lG7MC33S65OqFleWZ7TnqPkMXznmObMS7tI+KuCBt/I="
+  "software/amazon/awssdk#annotations/2.57.8": {
+   "jar": "sha256-glwYKhSPhzHMEPsjUrArLJWu9PfOAhIWxo+r8bT0lvI=",
+   "pom": "sha256-gx7TIBXKDYKfmXHIM0ctVC3bIHKU5pns2/rjAIPSQ5Q="
   },
-  "software/amazon/awssdk#aws-core/2.55.6": {
-   "jar": "sha256-dZRQy+A4ccyqIZ+C8Bg/JItgCuaJqHJOMjAW9Bw0TYg=",
-   "pom": "sha256-diQPpj7XjyAIcvqr8M7B3Fzgo1KpbpYaUNu08vzZ6lU="
+  "software/amazon/awssdk#apache5-client/2.57.8": {
+   "jar": "sha256-yvCxmHGbPKSNL6AegakG3iCrKCGQqAmZE/KlWV9xros=",
+   "pom": "sha256-kxwlHQzKeExvEwZX831RFg5WaWI0Ywe5qnJ/uxTUdt8="
   },
-  "software/amazon/awssdk#aws-query-protocol/2.55.6": {
-   "jar": "sha256-eyd3f/rTqE87O8dN04gauofIcfo+8OWYq7BaIHkqcyU=",
-   "pom": "sha256-lYbO17zxxuJlR6Mte5w6hWwx/jnKabfzgHAsD0oyVfo="
+  "software/amazon/awssdk#auth/2.57.8": {
+   "jar": "sha256-AH7dM3RXelMpXDQbxxNwr1Pk2n9kaGLDlmnxnvLrP9w=",
+   "pom": "sha256-fwCtL2ou6Ltc/rdWCZOml8UscB03SM6lSoWmjYw4y6M="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.21.1": {
-   "pom": "sha256-CtaQyeHoWC81+y8gPj+2POToxGsLRNxVja1U9Wia/70="
+  "software/amazon/awssdk#aws-core/2.57.8": {
+   "jar": "sha256-Dq7jQu/Hk0GhwCyKKDodR8TF+4XZYv6U3lalzEXpXjE=",
+   "pom": "sha256-WpkczKu1DTdIbfdWvLe2DP3RzpmdY/NPnmpH5yuz/vw="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.55.6": {
-   "pom": "sha256-R6ykAxFl6DxKyef70swteuW09wseJY00xZEGshsZQ2U="
+  "software/amazon/awssdk#aws-query-protocol/2.57.8": {
+   "jar": "sha256-mX9iEucQd/N46Fw0xvbC0jBWyn/7k94ofKsj1aPOV5k=",
+   "pom": "sha256-6qFP6XtIK7hQ/z+sfx3CeG6jmW7zAT9xzaPsHPcJ9VM="
   },
-  "software/amazon/awssdk#bom-internal/2.55.6": {
-   "pom": "sha256-28gBZvqCaX1IJ4GkINUTfObmT5to6VV/XtvE1Q8XquY="
+  "software/amazon/awssdk#aws-sdk-java-pom/2.57.8": {
+   "pom": "sha256-5vYTleJZU+ENmrny1TxYTSzYofPGry/6RvRUbZcG4os="
   },
-  "software/amazon/awssdk#bom/2.21.1": {
-   "pom": "sha256-NeOKrfa2CjN8mPxV2RpXfCtUfvFZNKF8LH+k5LnRIx4="
+  "software/amazon/awssdk#bom-internal/2.57.8": {
+   "pom": "sha256-F65iyIXL6nPx9WKniARiIE+TdZjXNqkXO9A6dGgP9t4="
   },
-  "software/amazon/awssdk#checksums-spi/2.55.6": {
-   "jar": "sha256-qSh6qEEZ7cm+5M6zF0IAM2Jy9faQZKUDUwW4iTZSQaw=",
-   "pom": "sha256-YXKkakU4REFtfbyHawl9vaczUAqo5WALpk9YZTGF/bk="
+  "software/amazon/awssdk#checksums-spi/2.57.8": {
+   "jar": "sha256-0tf4ekgCLI6BnAwpSVsSlsVFSamxEj461b0VSl3iwpg=",
+   "pom": "sha256-Tbt2e/9rq2s27Z1aACG/kI/uw00JQyzFZ4J0qVtj6Y4="
   },
-  "software/amazon/awssdk#checksums/2.55.6": {
-   "jar": "sha256-UD9i6M1SfaIAfJwf5QX9jy+82u41F8NAvIIYGFZzvMM=",
-   "pom": "sha256-nKUOyn2JHl42qfo8FvcYg44r4QOlQ/0eshVxZ4azpSU="
+  "software/amazon/awssdk#checksums/2.57.8": {
+   "jar": "sha256-0/W3rA0FXSaqlWUlekMbxgion1MJhonMtuSaKOtEUi4=",
+   "pom": "sha256-PhfvFley5I2bxofEWimEcX+Bq4lvmr4TpCGbezkrrx8="
   },
-  "software/amazon/awssdk#core/2.55.6": {
-   "pom": "sha256-MN8V5WulEUzOihCJM7nxTK1d8blH//XLnHXTqH1L1U8="
+  "software/amazon/awssdk#core/2.57.8": {
+   "pom": "sha256-xDfaqlqg0sjmTX9dK4opMU0TEg+CwVUeAy1VWDYfWog="
   },
-  "software/amazon/awssdk#endpoints-spi/2.55.6": {
-   "jar": "sha256-Y6jKeXQZzppPLL15//j1nSRWZAYsHPUzut/XXIlJY0M=",
-   "pom": "sha256-UutrtGS1sfks3wdIjhcE7z7I721PF8ZLveaQJZlCjrE="
+  "software/amazon/awssdk#endpoints-spi/2.57.8": {
+   "jar": "sha256-qpmE23hyOeu6THL3YQ8hzCSrjlGwnZ5yOkYMSYHzF8M=",
+   "pom": "sha256-yB9l6og+kdWGu1hFY8dM4V/8L+/zXqdhdYrJ9ehDnZY="
   },
-  "software/amazon/awssdk#http-auth-aws-eventstream/2.55.6": {
-   "jar": "sha256-I6UFoBgMWEA4NetaQfJISHV6CU1JZ5SADMyc8see70o=",
-   "pom": "sha256-gkz40hyE+z0VwX50Q6CD2sYOoo6+w+nFqVb3F3JXiTg="
+  "software/amazon/awssdk#eventstream/2.57.8": {
+   "jar": "sha256-XLajSgBU0DiLX2mY09auVeWfzSMc6jU3QpztZ+U5S7A=",
+   "pom": "sha256-OPvUHe8seMad24Frc2Gv7ajQCYOXa8fF6sxoXo+kDXg="
   },
-  "software/amazon/awssdk#http-auth-aws/2.55.6": {
-   "jar": "sha256-H+VplVRa8quWTwGwkC/yK/7mxZnY/Ggv2pAWS+AEWFs=",
-   "pom": "sha256-DgsoVvtVR1cPyPzGGg+Mhm9pmu0md6BUV2I63rxB0S8="
+  "software/amazon/awssdk#http-auth-aws-eventstream/2.57.8": {
+   "jar": "sha256-UGZy4BLC19v1RIVpf3ELG8NpEeSC39LwM3mtqZHMq6s=",
+   "pom": "sha256-ooZf2HnIcgr2cfjG1pe103i2pXj4nZHQrcrjVQngRYk="
   },
-  "software/amazon/awssdk#http-auth-spi/2.55.6": {
-   "jar": "sha256-WDibiX31gAfP2wzV3WBgmIpglSlb187WMn+4DHl/ZMU=",
-   "pom": "sha256-9QS8rZJYYg8zYnvOB2/xwV3fc2UlRoWzxoNg6sCsr2g="
+  "software/amazon/awssdk#http-auth-aws/2.57.8": {
+   "jar": "sha256-qeKrN22yILPHJwRJbNGUAe/eUp6KSoM8NGK2enWeygA=",
+   "pom": "sha256-8QXMT2J17t0cBEvMpTrDlHYtvfsIWcPvrMonaJaOAJY="
   },
-  "software/amazon/awssdk#http-auth/2.55.6": {
-   "jar": "sha256-v8e1ysw4ag9mPStU4xHZeyAIZ8pwd0FUwm8gxsaK/LM=",
-   "pom": "sha256-BXUWuVZ2TanK4oKNmNppnTsMbqgCGWupFDYjPElv0AM="
+  "software/amazon/awssdk#http-auth-spi/2.57.8": {
+   "jar": "sha256-CeAy2+Uk5y1IqWntNCCBeK7Hfg5c2xViGqaE0Vu/F7A=",
+   "pom": "sha256-r9hNQk7dAPYOqx2mwNrhekjY0Xefl93gHiyqjvcwbQQ="
   },
-  "software/amazon/awssdk#http-client-spi/2.55.6": {
-   "jar": "sha256-/wZg7lRWVnw31eilcIZ2TPFoXE0USQOQzFNyvw+XHbg=",
-   "pom": "sha256-Isqj/8OuO/Mm6LTxbJWlcj1/LUJDAzZqZ2PA3fPcwFo="
+  "software/amazon/awssdk#http-auth/2.57.8": {
+   "jar": "sha256-eLe5zM4vfDUvjnAhfudrfn9wvTbX6jGbfE6ObjkhA4g=",
+   "pom": "sha256-hqUQi+crbi7Xw/GcAoLPG6NSJFk7t6VCEI1S4Ov2grQ="
   },
-  "software/amazon/awssdk#http-clients/2.55.6": {
-   "pom": "sha256-+LVDnuTmFJRvRyo5+gnz2eM0piMngktgqCLHgEK+qFQ="
+  "software/amazon/awssdk#http-client-spi/2.57.8": {
+   "jar": "sha256-h5xsRPQlOSU9asUB5jTazlHe9uTqwgbmosWxLe7HCSo=",
+   "pom": "sha256-WJ9mfGLDcdiqpjcQCNIIF/TBdbDj4Tcesyu9KxpNTX0="
   },
-  "software/amazon/awssdk#identity-spi/2.55.6": {
-   "jar": "sha256-7Sbc2aMd2Z+AGXZ7aGwVSeXqYXDEyVa6WZBr3l+3tfw=",
-   "pom": "sha256-0IerU5snJ3I5A3IPYnkiEWQTl/+KqL71ZUfzCnTOrHg="
+  "software/amazon/awssdk#http-clients/2.57.8": {
+   "pom": "sha256-7RVR/a0T/X3VHCTsk0RmfOC9IhduvCFpGzTIBTzmhPA="
   },
-  "software/amazon/awssdk#json-utils/2.55.6": {
-   "jar": "sha256-1/Pdufh009TDJCWy6hELphPLbTrDDSgWSF9TzTZK154=",
-   "pom": "sha256-uwqi/NRi94P6x2LIgAhQ/sa4VBX6feCtAFu3uRxP1h4="
+  "software/amazon/awssdk#identity-spi/2.57.8": {
+   "jar": "sha256-bNVdm849j8lnKch4bKRRp1ktsi9lVk7kP89Zd+Gw3xI=",
+   "pom": "sha256-SQSfOaxtdFJEoojeOD4H78ncVIawIRxTnoVTLqFWAgo="
   },
-  "software/amazon/awssdk#metrics-spi/2.55.6": {
-   "jar": "sha256-UONqmsTwKFuFcg5OPcLqeMKTXnE2h8vHLQ+N5JA4sV0=",
-   "pom": "sha256-C+s7TLGbqhAe4v2s5hxqlXhcKsoRmal8u/Gp7yTZKfo="
+  "software/amazon/awssdk#json-utils/2.57.8": {
+   "jar": "sha256-VEXPWzdeCGqi8vpzpgggq6qZZAaxKaXWfyAQ/gQI3NI=",
+   "pom": "sha256-gT1Zprjk8MUZHatUHOsDYHN6rqH71yMucjQzipO5RCU="
   },
-  "software/amazon/awssdk#netty-nio-client/2.55.6": {
-   "jar": "sha256-2g7aBqdBQ8rLjszhyHylBctqItHtm3Z42MMCpBUYvJc=",
-   "pom": "sha256-t15inlCGxmOrSgZV9cXs9fDRvRq6b0Rk2F2lvVI6sSI="
+  "software/amazon/awssdk#metrics-spi/2.57.8": {
+   "jar": "sha256-KqDl4b8IWRdfKWkItMIpGQC4owkv90/txrtMZUXuzBk=",
+   "pom": "sha256-xD9m4FwVJ4q8f7LlEuLFyp2e38WJyEw3aJz6aNkFZzM="
   },
-  "software/amazon/awssdk#profiles/2.55.6": {
-   "jar": "sha256-6VDLd/oJdfC8ttL8mleaqbQh468YXpU3VVk9BsP6MU0=",
-   "pom": "sha256-D/yRYQWMb3otfhpX7WkJl3bMNDEuvAfeOy9/rdLVUjI="
+  "software/amazon/awssdk#netty-nio-client/2.57.8": {
+   "jar": "sha256-CgubJKKANNhkArxCKh8Na/b+Tsva1MjRmvP6LnuVzZI=",
+   "pom": "sha256-rCpkGrTnfag4X60fp/ORb+SqgSMHa90m56AAZumLzNg="
   },
-  "software/amazon/awssdk#protocol-core/2.55.6": {
-   "jar": "sha256-7+Qz9/dz+WFU0i0UP7Y1GNk7fLNLM3YdEqbV4HF0cis=",
-   "pom": "sha256-ytDX2xhV+JvXHbi+/EyOGy6NW202GUbuU/t8AMunMno="
+  "software/amazon/awssdk#profiles/2.57.8": {
+   "jar": "sha256-pWnZIyCIahT477jCbMiXxLD4MMHd3/OfF8dQY2Xsfvs=",
+   "pom": "sha256-lT0C3r9zwiqVUDHJBWmFGCVgiL99ueogrW3qfzOCoA4="
   },
-  "software/amazon/awssdk#protocols/2.55.6": {
-   "pom": "sha256-+Bq+v3DxqecarLHvzrRLsVCyEDtA7N7U+Z/jaBJJlbI="
+  "software/amazon/awssdk#protocol-core/2.57.8": {
+   "jar": "sha256-YMhK4qsErhHzBILhoW7emN2YynxndYMoLSHLMUPoxN4=",
+   "pom": "sha256-95NGoFDefT7sXEyc37AUJTsPV0ZqH42Emv5bM+zTQwk="
   },
-  "software/amazon/awssdk#regions/2.55.6": {
-   "jar": "sha256-IA8M9pXfzb0WkGERls7FX+6AdxrgdSztBVHva3DZ27A=",
-   "pom": "sha256-3km6Dj9atkuq6kP2j56RoVTM1Uvl95+HTY97bJocm+0="
+  "software/amazon/awssdk#protocols/2.57.8": {
+   "pom": "sha256-a8OSqlYIUSXc8zQHoHiX2DPLV7+RXDBo24VwY+E62U0="
   },
-  "software/amazon/awssdk#retries-spi/2.55.6": {
-   "jar": "sha256-L45sW+nCqRynb09R9I0xbGSP1TB3q9c9dQiVKOA5fIk=",
-   "pom": "sha256-qkhWqSJCZb+fWb08cgFy697CqN5B5vTFvsv4hCYU5dQ="
+  "software/amazon/awssdk#regions/2.57.8": {
+   "jar": "sha256-m3gSUlFVSSQ6iZgp/5oOJr6E2+edhS+9T9yMmIIZGDk=",
+   "pom": "sha256-dfUh7Omjz0Xh78sDuHCzqHKUy2gHo8pPmmZn98RDo/g="
   },
-  "software/amazon/awssdk#retries/2.55.6": {
-   "jar": "sha256-+XVcwgs3rwBiUgrZni642SxFZSlhjFjxrKhKgH1ixno=",
-   "pom": "sha256-bgBWyQoA5pEyEt6j5YrScms4D4/mHVafQKY21UYbqqk="
+  "software/amazon/awssdk#retries-spi/2.57.8": {
+   "jar": "sha256-BIkiXBTleVFcx5iLhCmJAayg+ZPiMF9sImG+7R2DSpM=",
+   "pom": "sha256-JHAAxZyNeC37s/1Ql7uhfArdVdN1BIqLUBMX216M9TM="
   },
-  "software/amazon/awssdk#sdk-core/2.55.6": {
-   "jar": "sha256-Jryd7aQIIhKtcWQZpcSc+PWxxOQ8nAWEEjY+cTGwquQ=",
-   "pom": "sha256-ssmXM8/dTjErMDYKbcduFpOo+UHRRa+rbsdnDm/Rh8U="
+  "software/amazon/awssdk#retries/2.57.8": {
+   "jar": "sha256-QfB9HPMBWEEOnLHe2NuSMpczwjRfD7nW7YXziH4bHgo=",
+   "pom": "sha256-RJA/NHzjpqJ/tBuWSq34dwlWA4mKM2GfsVE3HkTiFe8="
   },
-  "software/amazon/awssdk#services/2.55.6": {
-   "pom": "sha256-zaYXQbpVGB8apIs3WKP9+7s8dJ0osUaS+a8pDFZ6UFE="
+  "software/amazon/awssdk#sdk-core/2.57.8": {
+   "jar": "sha256-xROFyZVAc+cYK/eMKMpdIAeWN8BpNoGoNQgd9SK05zc=",
+   "pom": "sha256-uh9o0hJXqKnREa1zQV7K0EraGXsrT9t/Adn6uJpX3cQ="
   },
-  "software/amazon/awssdk#sns/2.55.6": {
-   "jar": "sha256-UUjSUOmP3ZjiU8mNmSxm1ef3qUet80DZd9crlgLgMQs=",
-   "pom": "sha256-4rkmNLdAFfq4NiUCcsiImfdKn/+HBK3ZYyAQECeRGJ4="
+  "software/amazon/awssdk#services/2.57.8": {
+   "pom": "sha256-3USHDY0ZvKiSvp5s2yWhKBWGlCqJ9cZNzDGSTX9VBZ8="
   },
-  "software/amazon/awssdk#third-party-jackson-core/2.55.6": {
-   "jar": "sha256-4LYFsY6MSkJMhV9uh3VOifeP7CrLu+jrwc5LS7634g4=",
-   "pom": "sha256-AaIlmxjpMXQqalXzAMRatGdd20bdD+Dbg/38touB750="
+  "software/amazon/awssdk#sns/2.57.8": {
+   "jar": "sha256-0w0n7l0ZTZXLhGhQhyU89BHbth/2FCIaAWRgWjxaxGQ=",
+   "pom": "sha256-CL/X9ye00vL+LJkbfQNnryQTIpmWYDyIyHE7m7J5xg8="
   },
-  "software/amazon/awssdk#third-party/2.55.6": {
-   "pom": "sha256-4LSrspxlJg8WFk3FzrCSQ+MlWc7xeJeX/YiKQUwE0B0="
+  "software/amazon/awssdk#third-party-jackson-core/2.57.8": {
+   "jar": "sha256-riOt9bCOXoqEcFMglNLUPupi3NKrD8LAN9rXcRgEHRc=",
+   "pom": "sha256-ZpJxgIutd7cq6xAeQR5ab4j4sH0mMxmuCTgibWqIviw="
   },
-  "software/amazon/awssdk#utils-lite/2.55.6": {
-   "jar": "sha256-znEIUcdsTxNg8QKt24TCqjdJRT//v8MzWZPnAy6CG/4=",
-   "pom": "sha256-wIikO9jCOHZcZSwM0JXdUlTaqsIxIbUFtQKNshyb7VQ="
+  "software/amazon/awssdk#third-party/2.57.8": {
+   "pom": "sha256-6I++QvieW1AmpTxtY1CcLjh4V/zVTtHY9FwHr/h0nDg="
   },
-  "software/amazon/awssdk#utils/2.55.6": {
-   "jar": "sha256-OxlEDJ4B20kOw4NMsZ1mi96VC50+H569hxHURodWfrU=",
-   "pom": "sha256-wKFQotePRQhnSP9l3reuHTdLpFrVlNL5de3dWJ3FLJQ="
+  "software/amazon/awssdk#utils-lite/2.57.8": {
+   "jar": "sha256-jSbVu/AccOK+3b4eV20DTYIi5ig9E09+fOC7qo+qR+I=",
+   "pom": "sha256-xi5j0ylys85gWGx1J0TKFuLOAyCLPp3i+ipSEgf0iXI="
   },
-  "software/amazon/eventstream#eventstream/1.0.1": {
-   "jar": "sha256-DDfY5pYRfwLDAhkbgRCw0Osg+kEvzjTDomnsc8Fs6CI=",
-   "pom": "sha256-+UYMt5Sgp69oJ377V2lWno5mUVJQJ2w35ip+i9SyV8w="
+  "software/amazon/awssdk#utils/2.57.8": {
+   "jar": "sha256-XMxSRkl4uLhmUQGUWHeQ7zW8UJckdT5PZo7BYEcJ17A=",
+   "pom": "sha256-/qLJFFmaelAoRQgACaPYxtlPrw0v45k//UY+hwxyEjQ="
   }
  }
 }
diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
index 08544947cdd6..995c5d62d5a8 100644
--- a/pkgs/by-name/tr/traccar/package.nix
+++ b/pkgs/by-name/tr/traccar/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "traccar";
-  version = "6.16.0";
+  version = "6.17.0";
 
   src = fetchFromGitHub {
     owner = "traccar";
     repo = "traccar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AXTy4/LOVj5991Oij0cA5BJG3W1zmBXMS8eSza+sYaI=";
+    hash = "sha256-HaBBsjHHtIPqnYl8UVunM5rAnwNDdonilqX8aP8pOv4=";
     fetchSubmodules = true;
   };
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/traccar-web";
-    hash = "sha256-MFONdpqcb77XeZUtb49JmgufN7jpBjgqOQyzvruVm8g=";
+    hash = "sha256-3nLUXqeR7005CzSPCwaU+MYbqrO4nuVkgw5+uhijeY8=";
   };
 
   preBuild = ''
