From: "Peter J. Jones" <peter@jonesbunch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: 26.04.6 -> 26.10.0
Date: Thu, 15 Oct 2026 13:37:04 +0000
Message-ID: <574461.patch.68bcd446fe46@nixpkgs.nixlore.dev>
In-Reply-To: <574461@nixpkgs.nixlore.dev>
References: <574461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574461/commits/68bcd446fe469b72ae02433d2ac65f586ab7ce9d
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextflow/deps.json   | 1430 +++++++++++++-------------
 pkgs/by-name/ne/nextflow/package.nix |   24 +-
 2 files changed, 743 insertions(+), 711 deletions(-)

diff --git a/pkgs/by-name/ne/nextflow/deps.json b/pkgs/by-name/ne/nextflow/deps.json
index 5f43bf2edd3f..fb3e2425178b 100644
--- a/pkgs/by-name/ne/nextflow/deps.json
+++ b/pkgs/by-name/ne/nextflow/deps.json
@@ -5,37 +5,37 @@
   "com/fasterxml#oss-parent/55": {
    "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
   },
-  "com/fasterxml#oss-parent/61": {
-   "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
-  },
   "com/fasterxml#oss-parent/68": {
    "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.1": {
-   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  "com/fasterxml#oss-parent/69": {
+   "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19.2": {
-   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
+  "com/fasterxml/jackson#jackson-bom/2.19.2": {
+   "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
-  "com/fasterxml/woodstox#woodstox-core/7.1.0": {
-   "jar": "sha256-gSZpIKHNxHMGqKK0cmyZ7Imz+/McJHDk9eR32dhXyp8=",
-   "pom": "sha256-+ZXFCx0gl18KjW8OUyK8jRPHiuPcGCcXdoQUlypmzIU="
+  "com/fasterxml/jackson#jackson-parent/2.19.3": {
+   "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
-  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.3.1": {
-   "pom": "sha256-yIQ/agfj0unj0+swNOFVvW/ctWE5kEyShO/95R16X6Q="
+  "com/fasterxml/woodstox#woodstox-core/7.1.1": {
+   "jar": "sha256-ArnQIunUdwT/inqFmg2/07KIKoMR63/x4YD3YMzaJxI=",
+   "pom": "sha256-r7XLRdQcH542dZCd5P7yQr3BzqRHagY0riD016VEM/8="
+  },
+  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.6.1": {
+   "pom": "sha256-Pj4PpBJMMdsPCox1AspldKvAncODpaxcWCBA1TJE0RI="
   },
-  "com/gradleup/shadow#shadow-gradle-plugin/9.3.1": {
-   "jar": "sha256-lGB42YbsVs6P+NAWN9kPcJ8zPVg6tSCq3Y5EnTcE2Gc=",
-   "module": "sha256-IuNwRjPPGSGbTVGUqNKJDPfPTbctRA5g6BIlcS+na2w=",
-   "pom": "sha256-nLrNpEyjh3wt54LMo5iIGUYCimh4H/kOypnamAgO/JE="
+  "com/gradleup/shadow#shadow-gradle-plugin/9.6.1": {
+   "jar": "sha256-cFO8Q2bPgHmPIF439PZJzeUWCB5eZTo8SepnALIEexE=",
+   "module": "sha256-2r7oRq2BjQEs6wAtYfrDT7STf3Tu60yWRRkxiiomDSU=",
+   "pom": "sha256-TyBfM3n3wluZqUwe6OgKqiEdORMFKYBbWLId9N7y0Qc="
   },
-  "commons-codec#commons-codec/1.20.0": {
-   "jar": "sha256-avZllfn2p7tYzmZRjWiI1AtUfDZtImLwZnbu4ZUo/2Y=",
-   "pom": "sha256-r/ZFxYzUGsUYTZds6O443laU2Zq4dk1u5/FPcOrV+Ys="
+  "commons-codec#commons-codec/1.22.0": {
+   "jar": "sha256-0WT+efJiwy2bGKC1stMX0cJ2U9Xpj9K5mMJL+QHHLOQ=",
+   "pom": "sha256-2aVl2Xj6pp0rEZX7HsJ+YPKef+sJr7ha2sePKABo+P4="
   },
-  "commons-io#commons-io/2.21.0": {
-   "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
-   "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
+  "commons-io#commons-io/2.22.0": {
+   "jar": "sha256-K5p7H3JvuGIW29LIMh6r4CIdvVsb6BwY4ctTgRsQR1g=",
+   "pom": "sha256-ZCXOwOp2ADXvp3J33oX4n6bb7RR6s92VuNLLxVNArM8="
   },
   "io/nextflow#nextflow-plugin-gradle/1.0.0-beta.14": {
    "jar": "sha256-sJQ738v+xxka8xYwIC/ahbyjZiMiuIY4W+bDqTxwbdE=",
@@ -54,62 +54,77 @@
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
-  "org/apache/ant#ant-launcher/1.10.15": {
-   "jar": "sha256-XIVRmQMHoDIzbZjdrtVJo5ponwfU1Ma5UGAb8is9ahs=",
-   "pom": "sha256-ea+EKil53F/gAivAc8SYgQ7q2DvGKD7t803E3+MNrJU="
+  "org/apache#apache/37": {
+   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
-  "org/apache/ant#ant-parent/1.10.15": {
-   "pom": "sha256-SYhPGHPFEHzCN/QoXER3R5uwgEvwc3OUgBsI114rvrA="
+  "org/apache/ant#ant-launcher/1.10.17": {
+   "jar": "sha256-9uPeBtwOo5ZjgATxoAP1X9vSDD58z7m3pST0n9CuhWg=",
+   "pom": "sha256-9AC2o10TvZ5x6sSDWfHZH799QMhtnHduwxZ/cQh5Xs0="
   },
-  "org/apache/ant#ant/1.10.15": {
-   "jar": "sha256-djrNpKaViMnqiBepUoUf8ML8S/+h0IHCVl3EB/KdV5Q=",
-   "pom": "sha256-R4DmHoeBbu4fIdGE7Jl7Zfk9tfS5BCwXitsp4j50JdY="
+  "org/apache/ant#ant-parent/1.10.17": {
+   "pom": "sha256-mp73BzK+4Ro0oIZDqmlGPRwlhlhAHXJ5pU9zrQoVqeQ="
+  },
+  "org/apache/ant#ant/1.10.17": {
+   "jar": "sha256-i+aS4Cg39BpHo9Ic3mZVeSFC/fQv4jvLFtcSnK2bIoQ=",
+   "pom": "sha256-Y6briOLg/NdpZ6rn5vWBGwLz+cUtltt2a2tJBXaPxis="
   },
-  "org/apache/commons#commons-parent/91": {
-   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
+  "org/apache/commons#commons-parent/98": {
+   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
   },
   "org/apache/groovy#groovy-bom/4.0.27": {
    "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
    "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
   },
-  "org/apache/logging/log4j#log4j-api/2.25.3": {
-   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
-   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
-   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
+  "org/apache/logging/log4j#log4j-api/2.26.1": {
+   "jar": "sha256-8YEKRwTMzgGdArugKdwCpPKsDJl/ZHtGXn1AnBkn+CI=",
+   "module": "sha256-Xtk/b7UzS/fuUpQ9GmVLw6Hz8Qdlri/Uu9OHMzvmZ4o=",
+   "pom": "sha256-yKuGj5xTIjO9EvMRzqkKP23mXqB6eqRww+K7+Dtcefs="
+  },
+  "org/apache/logging/log4j#log4j-bom/2.26.1": {
+   "pom": "sha256-RBWtGJ3QTbVJWKQ+I7N8w5eh7e6eiIIUuL1H++gZBy4="
+  },
+  "org/apache/logging/log4j#log4j-core/2.26.1": {
+   "jar": "sha256-LsjDv1ptfIm+hiARai/Jc/fdoa0CYa05PE1HJu39Pcs=",
+   "module": "sha256-A7/Yrb4wasRgAeyd5mj45dJPZlnyEvxk5iobZypaL2o=",
+   "pom": "sha256-Gj/ZpEZ8OrmxJ+cUG+8Sm2JCj+Ey9/klw69/Uk3XqLU="
+  },
+  "org/apache/logging/log4j#log4j/2.26.1": {
+   "pom": "sha256-6kcFcl/ZS/XevikR1Op68giYYD9oNU5kskYaDySeRF0="
   },
-  "org/apache/logging/log4j#log4j-bom/2.25.3": {
-   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
+  "org/apache/maven#maven-api-annotations/4.0.0-rc-5": {
+   "jar": "sha256-H3MlwBoKxaUgbK/wn6OIUgxlBdq4UBePRS0saq09PIM=",
+   "pom": "sha256-KUsXWzHbZT0YahLB+cEqvDDOJNhP0I7Y7nrNP/z/c1I="
   },
-  "org/apache/logging/log4j#log4j-core/2.25.3": {
-   "jar": "sha256-Nit/y2W3OqRsxLxTq/TrIW9ESoO10aA3y2/f/wrp8Pk=",
-   "module": "sha256-ChRnoKtPxLJSc7VVHGCL15UguZ/SgRGgM9M4jwJVYwA=",
-   "pom": "sha256-ysGDRqDJErAmrVF/SE78POgyZ/LPambKhGmRL/GYaw0="
+  "org/apache/maven#maven-api-xml/4.0.0-rc-5": {
+   "jar": "sha256-NYhRqH7dDd1WakN0cOoCG6hRoEh+xNFIJf8E2wP/WHc=",
+   "pom": "sha256-ipJVq+4mRj+acwxara70LVkUk1mAUJvRZ3f4hfJzLRs="
   },
-  "org/apache/logging/log4j#log4j/2.25.3": {
-   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
+  "org/apache/maven#maven-api/4.0.0-rc-5": {
+   "pom": "sha256-YQwETwFZpuFcV57QV5QDJw+/ngDoPtsnaSaxz3f1rKk="
   },
-  "org/apache/maven#maven-api-annotations/4.0.0-rc-3": {
-   "jar": "sha256-XTSQ9yrTp+gr6IsnYp83xZ/SUxuuURw7E4ZkINXYYr0=",
-   "pom": "sha256-83HUqkRgxMwP4x0W20WC2+eGHvzS5nqvGEPimR8Xx0I="
+  "org/apache/maven#maven-impl-modules/4.0.0-rc-5": {
+   "pom": "sha256-lzSkwzOHhsbmqv59tDdsrQufTt6mPZ78yOnybyBiXzU="
   },
-  "org/apache/maven#maven-api-xml/4.0.0-rc-3": {
-   "jar": "sha256-8+OzZCNzxp1MdEHUDroHZeHXROmStiGURS9epUUd/bo=",
-   "pom": "sha256-XxSOOelo08K3a4426hN3mJ8KeetDpqWa5yPZElzLXGE="
+  "org/apache/maven#maven-parent/45": {
+   "pom": "sha256-lP6Gnrm0zp/OOZXQXqhrFoyF2Sf50XvrgUoZYMdtfm8="
   },
-  "org/apache/maven#maven-xml/4.0.0-rc-3": {
-   "jar": "sha256-BjxCTLR/dRZBJdXuolFnuTHdaU40Jo1QJHN050IR3Rk=",
-   "pom": "sha256-nZZekiyqwDYkl9J7v6UaRI+UydcTYjZnnGhSNwb3KYI="
+  "org/apache/maven#maven-xml/4.0.0-rc-5": {
+   "jar": "sha256-pLetPjQQ4P62Q467YjHI4CRJzQL89kUbrtggAIoQNWQ=",
+   "pom": "sha256-pQMKSVjqpDsGfONgwpcxkL14uknuzOXq828ZaFPvyS8="
   },
-  "org/codehaus/plexus#plexus-utils/4.0.2": {
-   "jar": "sha256-iVcnTnX+LCeLFCjdFqDa7uHdOBUstu/4Fhd6wo/Mtpc=",
-   "pom": "sha256-UVHBO918w6VWlYOn9CZzkvAT/9MRXquNtfht5CCjZq8="
+  "org/apache/maven#maven/4.0.0-rc-5": {
+   "pom": "sha256-hRSh6zmY8SItJFgJCcRXbVzw31PUBp27tMptNDE4AvU="
   },
-  "org/codehaus/plexus#plexus-xml/4.1.0": {
-   "jar": "sha256-huan8HSE6LH3r2bZfTujyz1pKlRhtLHQordnDPV0jok=",
-   "pom": "sha256-uKO6h7WsMXVJUEngIXiIDKJczJ6rGkR9OKGbU3xXgk4="
+  "org/codehaus/plexus#plexus-utils/4.0.3": {
+   "jar": "sha256-Qh/27RRsU6nU6q3o9im1KxKvcYcQHxvQbCxk6QQBnzw=",
+   "pom": "sha256-NXNmWPP+Hvo5UIbJHfJZJmT6+iTD8mCP2roRNtF/02A="
   },
-  "org/codehaus/plexus#plexus/20": {
-   "pom": "sha256-p7WUsAL8eRczyOlEcNCQRfT9aak61cN1dS8gV/hGM7Q="
+  "org/codehaus/plexus#plexus-xml/4.1.1": {
+   "jar": "sha256-4JsfzEbadEoOTavnA/KHzhM7Yx6pXG4aioLrrSsaKBU=",
+   "pom": "sha256-z4hxHMW/kIkzRxDnJ2FglUB88EuWg3Vnfg3aqYqlfg0="
+  },
+  "org/codehaus/plexus#plexus/25": {
+   "pom": "sha256-+qeUfCAglnrQySslnun6Nh0F6QzQNtF8NwmLse2uo6M="
   },
   "org/codehaus/woodstox#stax2-api/4.2.2": {
    "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
@@ -118,14 +133,6 @@
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
-  "org/gradle/toolchains#foojay-resolver/1.0.0": {
-   "jar": "sha256-eLhqR9/fdpfJvRXaeJg/2A2nJH1uAvwQa98H4DiLYKg=",
-   "module": "sha256-YZDPDkLmZMEeGsCnhWmasCtUnOo0OSxnnzbYosVQ/Lk=",
-   "pom": "sha256-m8SLSeQi2e2rw5asGNiwQd/CIhLX+ujjVmfShdSBApo="
-  },
-  "org/gradle/toolchains/foojay-resolver-convention#org.gradle.toolchains.foojay-resolver-convention.gradle.plugin/1.0.0": {
-   "pom": "sha256-8TMkmhh1Suah0nAdANhJsa+6ewaD3bX8GxinAHHOwvo="
-  },
   "org/jdom#jdom2/2.0.6.1": {
    "jar": "sha256-CyD0XjoP2PDRLNxTFrBndukCsTZdsAEYh2+RdcYPMCw=",
    "pom": "sha256-VXleEBi4rmR7k3lnz4EKmbCFgsI3TnhzwShzTIyRS/M="
@@ -134,37 +141,44 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.0": {
-   "jar": "sha256-DGQgOZHQIy2YnNXjZtYCjSexsIckCBgXi9UMJo7qtW8=",
-   "pom": "sha256-N51JdplIjLxv11nTN2QrRWLD2lI4g8NMH201PgZZvJc="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.3.0": {
-   "jar": "sha256-iHWHyRcTJQrVL+FK2RZtBCwzg1BJiQ6UN/NV/8WhlbE=",
-   "module": "sha256-CRCoo7aWD8eSxFxWqR18Oj8mKG8DKVVUtRnP83h1baI=",
-   "pom": "sha256-TVJW0+SETmVrDKQF9jUNbyF5XCQ3WzRSUmxUZ92ZtaI="
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.4.10": {
+   "jar": "sha256-IzqqhMomjibW06mc4wQB5twRGnrhDgoLR5TOY1HXrcQ=",
+   "pom": "sha256-aUkVuGhi29YGDGkjlpBZTx9S3yVDuxEKARZmJCpBBgs="
   },
-  "org/junit#junit-bom/5.11.4": {
-   "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
-   "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.10": {
+   "jar": "sha256-TsApO8N1FCOyA/HYSTJRxXxC5z62N3prhWDQl0/wpt8=",
+   "module": "sha256-HASpjxIAyHBdAV3wiXchFYnuy8h88cTG0oqSaC/oRG4=",
+   "pom": "sha256-n4HyXpa5GRUzkt7VO9MyFudmJJCc/QgKPtsnjUT8NPA="
   },
-  "org/junit#junit-bom/5.13.2": {
-   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
-   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
+  "org/junit#junit-bom/5.13.1": {
+   "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
+   "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
   },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
+  "org/junit#junit-bom/5.14.1": {
+   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
+   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
+  },
+  "org/junit#junit-bom/5.14.2": {
+   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
+   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
+  },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
+  "org/mockito#mockito-bom/5.20.0": {
+   "pom": "sha256-YmvA9584nSxBVD0W2NnbC1OtCEjMN6bgtM53Gk/gvEk="
+  },
   "org/springframework#spring-framework-bom/5.3.39": {
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/vafer#jdependency/2.14": {
-   "jar": "sha256-HT3hIYOiqJada8b/Wtdx3l1W0ISXxdk+FopctxDiy/E=",
-   "pom": "sha256-yGRf/88P5qu8IVS8i/0Jysbgd2M4Kz6cGLXbmR7IFjk="
+  "org/vafer#jdependency/2.16": {
+   "jar": "sha256-hpgdL1CrFe6+GpD4Q6GV8o8L0e5SJV12pz7AtLfsec0=",
+   "pom": "sha256-+jUpmw0MRzE9cDZKddILmsOoh0Q8Yyx+z1C6ffiHG+U="
   }
  },
  "https://repo.maven.apache.org/maven2": {
@@ -172,16 +186,16 @@
    "jar": "sha256-vwYoa7L8DR9sh0S4+Dz85Y13U2jMHoeathgL55v2fYE=",
    "pom": "sha256-Um5mRoK4WHXHqiRhXGVf7oEhLp8g0gyj3FafXhDTBvU="
   },
-  "ch/qos/logback#logback-classic/1.5.32": {
-   "jar": "sha256-LUz1ktt4vi3k1hQENML+wXDcsWoJ6Mi3sgfb9eMbhIo=",
-   "pom": "sha256-0jsnLnBXYPg1cRB2RB5qipsS7QkA4bphigzWvPehYmo="
+  "ch/qos/logback#logback-classic/1.5.38": {
+   "jar": "sha256-r7Q5xh+ih8nhklUjsTuqsDYX5yRAajidSLYcLD5GtwA=",
+   "pom": "sha256-YzE/hDtmnGAlXmbyxSqcHTrzeHAJ2fOJFZ41ppG2OFc="
   },
-  "ch/qos/logback#logback-core/1.5.32": {
-   "jar": "sha256-apBNV3jQ42GpaS+cvmixsGIK4PPtouwu0JECdVvwNsQ=",
-   "pom": "sha256-Hzk8RBRFhWm1O1LrMpe/6GGwAGb1nW0rq/In62XaP7g="
+  "ch/qos/logback#logback-core/1.5.38": {
+   "jar": "sha256-qFWg/Jex0G9O+xw7ul69DrUI2LWOaOieS7wjqFE1yIM=",
+   "pom": "sha256-26FwfwJSAv40QFIWPDQZoPA9BWd3rFw0YXXlUjyTfWA="
   },
-  "ch/qos/logback#logback-parent/1.5.32": {
-   "pom": "sha256-Cyy+YG4Jm4sADCr14AeTb7OVXQzl5rsIbamyPUjFa6w="
+  "ch/qos/logback#logback-parent/1.5.38": {
+   "pom": "sha256-K846YaZEmtuaByLhwMHjkVM4gLoCkW09+DIImZrqbGY="
   },
   "com/amazonaws#aws-java-sdk-bom/1.12.787": {
    "pom": "sha256-H2b6NXnEIhZ2U+i0RlfzmF2c7q7EYHkF5ZFj11xuNCA="
@@ -192,27 +206,27 @@
   "com/azure#azure-client-sdk-parent/1.7.0": {
    "pom": "sha256-wefnVlRCMD/1TD6GNXTreh9pIR2EX6Q1/thCgxNL0Uo="
   },
-  "com/azure#azure-compute-batch/1.0.0-beta.3": {
-   "jar": "sha256-VyCELrS/QS+UkURzaqLGl0BLbLqrspl0ZEMO6ltCm1k=",
-   "pom": "sha256-JaE0ZZmVdwt+G5ACniUCL6+uUADtefolwaEbAlaIqLk="
+  "com/azure#azure-compute-batch/1.0.0-beta.6": {
+   "jar": "sha256-3nSmUCbnyiUdrFVh5Kqb0C+gmcchazEqKPSpjOXYdws=",
+   "pom": "sha256-gNJQXZPZC/FeQkBofgUfSeRDPjVTIu7d0DlM03usWq0="
   },
-  "com/azure#azure-core-http-netty/1.16.5": {
-   "jar": "sha256-YQkbpWNOcR45ZyHt/MpcZ4K+HB6G8uz4VutXqiAmDAw=",
-   "pom": "sha256-dsdL+1DPDY42LsYowHt8Mgn181ugX7fJBGnd73eqaGU="
+  "com/azure#azure-core-http-netty/1.16.4": {
+   "pom": "sha256-WYj86ccbxaFgh4duGHDyyib9wgMjbL60I8vOSyqW++0="
+  },
+  "com/azure#azure-core-http-netty/1.16.7": {
+   "jar": "sha256-EabxfVue/vqrpI8FHBvurRI2ay3RwqXPAJK0LCQGrrQ=",
+   "pom": "sha256-Bo4UYE8WrzW/W8Z3Mm41F+9pcnr3Kv7Jg0dXjqvdgF0="
   },
   "com/azure#azure-core/1.58.0": {
    "pom": "sha256-IysAv3tYZEKT+6RaAmzhhT4PQHEXe9fgEVswZgZGsS0="
   },
-  "com/azure#azure-core/1.58.1": {
-   "jar": "sha256-ezORJukq95sH/Plv4W+luiooVLuM5+A6xHdrlHT+ffU=",
-   "pom": "sha256-0a5HoB6JyM8SOJxfJLxAfGX+grgQQGwjaPhm9I8ydfQ="
-  },
-  "com/azure#azure-identity/1.18.3": {
-   "jar": "sha256-iKWBuYzXwMfv0jqXfpuswcoZTNtFhnrrBjNyhEnlqJg=",
-   "pom": "sha256-5neuUtD0ly2XM0Jw1rw8JyUfzChOU50nG68hiUFG9gw="
+  "com/azure#azure-core/1.59.1": {
+   "jar": "sha256-2LGyHusKYOfR+Y1DVVMnjxqJhL7BNz1yKokLuqf/+6U=",
+   "pom": "sha256-7kmq6Vl1JvXE+qGDTmvB9EN00xfuZT94MnZDOv49jw8="
   },
-  "com/azure#azure-json/1.3.0": {
-   "pom": "sha256-HQXnSpIOfgU1neYJ1fx8aPUFoJjDdk56Tz3Sihc+8TY="
+  "com/azure#azure-identity/1.18.6": {
+   "jar": "sha256-8V/XJfNlOSj3/2R66kulGlFW9/o0zmQ5pclR02C90WQ=",
+   "pom": "sha256-dWPev831mp2TlQMwE5nFFue8DSB4zlJB5C4i7ZVvaG4="
   },
   "com/azure#azure-json/1.5.1": {
    "jar": "sha256-utIdXrMG2CuFlRtYodnlAamwmXDkUr7m1NRF/VqRxRk=",
@@ -248,9 +262,9 @@
    "jar": "sha256-flazLGNQWPmqKCD4iRmrcC0CnLzRUoXamZLjbMCuUvI=",
    "pom": "sha256-H3LlOjNreSBg0D/fl9vK4POWOn0PgsFQe6uLOc+HsBk="
   },
-  "com/ethlo/time#itu/1.10.3": {
-   "jar": "sha256-I9O6hAldSJpZUkD4kEUIXqUGb7b8HcCRJY1XffnXSrw=",
-   "pom": "sha256-shihqWmXfQEerG6Ttzo6uwuIQGMK0aHxbr//JOWIbXQ="
+  "com/ethlo/time#itu/1.14.0": {
+   "jar": "sha256-XPQKsMx3goqyuHWx8+zXHIKV13IZM0dqvC4I/dzqFko=",
+   "pom": "sha256-DVrgvsCUlVKcY8yKbBMlOHBoaDKk47IGwTgWUDWuS8U="
   },
   "com/fasterxml#oss-parent/55": {
    "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
@@ -267,38 +281,38 @@
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.1": {
-   "pom": "sha256-m612py37mq3jx6MzQ3dUk4bbqlTCFeRYOiUEyIp81K8="
+  "com/fasterxml/jackson#jackson-base/2.18.11": {
+   "pom": "sha256-8Ns5BgSxVTXkK5VA3CpOdJEqTKc8Sy3+iLjmskrxi/s="
   },
   "com/fasterxml/jackson#jackson-base/2.18.2": {
    "pom": "sha256-71dLcvW0iUgET2g3a4dMiK4JoCncjgX2Shwwvftt4Uo="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.6": {
-   "pom": "sha256-Ydhu8jX8pS5r0Rrx3iUblesGnnFv3EYApfGCCR/JFio="
+  "com/fasterxml/jackson#jackson-base/2.18.3": {
+   "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.7": {
-   "pom": "sha256-PeOJ4j2tSOiAR8Ad08n+379Wm40emFt0ywx6j2rYXdM="
+  "com/fasterxml/jackson#jackson-base/2.18.9": {
+   "pom": "sha256-WFlgyN+6+wEIjVlhYhhgIhkHgagTgKvCBM8oBKagoSA="
   },
   "com/fasterxml/jackson#jackson-base/2.19.2": {
    "pom": "sha256-/779Z5U5lKd12QJsscFvkrqB0cHBMX7oorma4AnSYUM="
   },
-  "com/fasterxml/jackson#jackson-base/2.21.1": {
-   "pom": "sha256-YNTrZqAAoz+jfny1HiVQ2r50Z6C4rGCAbX07qXKMzWQ="
+  "com/fasterxml/jackson#jackson-base/2.21.5": {
+   "pom": "sha256-T04r6gD/5XX17AVMB6T7w0wZVdhjXAGj6IATvyxx3v8="
   },
-  "com/fasterxml/jackson#jackson-base/2.21.4": {
-   "pom": "sha256-kenJXgztc1a/puKCl/LB4qza5nMGcT+pRapSRcDQ/vU="
+  "com/fasterxml/jackson#jackson-base/2.21.7": {
+   "pom": "sha256-rPEmWiQNJ/WPs4/YtrKlf1A2v2+EdOCNoutibyk2f0w="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.1": {
-   "pom": "sha256-84SrzK8Mb712GDdi9yVv1nkBLtgdt/KiZofouWWgFKc="
+  "com/fasterxml/jackson#jackson-bom/2.18.11": {
+   "pom": "sha256-PZKWQ7hSxGMJCjWXxj0E/LiNm8DyLFoMeBrmJLSd60A="
   },
   "com/fasterxml/jackson#jackson-bom/2.18.2": {
    "pom": "sha256-UkfNwwFyXT9n9+8EkDconVr3CdaXK89LFwluRUjSlWs="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.6": {
-   "pom": "sha256-fbs7lCF81wHcG++7BXJKJ2+RdyHaVy6n6fPnmFcnyKs="
+  "com/fasterxml/jackson#jackson-bom/2.18.3": {
+   "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.7": {
-   "pom": "sha256-biUBqcGRVSkvUc0t9Yignpe+Cmompq315hAZyGa7130="
+  "com/fasterxml/jackson#jackson-bom/2.18.9": {
+   "pom": "sha256-7x+R2C7Rihw1Z8MohDKi1vULa766GOvtksIfyxDyitQ="
   },
   "com/fasterxml/jackson#jackson-bom/2.19.1": {
    "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
@@ -306,11 +320,11 @@
   "com/fasterxml/jackson#jackson-bom/2.19.2": {
    "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.1": {
-   "pom": "sha256-jXx43eEPTQjnKWzvCEzzC3etzqejbiPRUgeT/exj/yg="
+  "com/fasterxml/jackson#jackson-bom/2.21.5": {
+   "pom": "sha256-V/4i3sZZ3gZVNX+tBYLvfIsv5aiQam8f8by70eRVSEY="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.4": {
-   "pom": "sha256-UqUOaWhqvUSJyWLbTBXzDuXMdzKEneYwGEXkZg2xoLc="
+  "com/fasterxml/jackson#jackson-bom/2.21.7": {
+   "pom": "sha256-7PZF55OQvq5hTo+D5CvT6RoWaDHDej54PzfmfkGTlJU="
   },
   "com/fasterxml/jackson#jackson-parent/2.18.1": {
    "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
@@ -327,19 +341,10 @@
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.18.2": {
-   "module": "sha256-4Ruvm1NubflNqmNaEBPsPgabhmuOES3cKqBEahVQUNw=",
-   "pom": "sha256-CyvWlOqJJn7qSBJqilskplI0xkM4dULSRGnRlb+6HPg="
-  },
-  "com/fasterxml/jackson/core#jackson-annotations/2.18.6": {
-   "jar": "sha256-+s5cN77h8HaPXxmNB3/CnRY77MqV3p4PE5YshNEEdmI=",
-   "module": "sha256-rGGYvSiw/d8dZMp79PfExCD/X3PHUzBHUccvTFIZNDM=",
-   "pom": "sha256-dqAQH+z5n889CSDmksHSY+8y49rQFNw7qfLHaeVT2FI="
-  },
-  "com/fasterxml/jackson/core#jackson-annotations/2.18.7": {
-   "jar": "sha256-TJkuzvNWnnPxnNazvgJxCPtzE5u2fVXRIYrHLpIhnrw=",
-   "module": "sha256-zzwRWBnQ4snpYXISBFrcMIGiP+hNhR9p6qre0ro7RsI=",
-   "pom": "sha256-9x9eS6aKmgcms6gjWHiiGUWG0lPNgoHt18/dtLKjJ7g="
+  "com/fasterxml/jackson/core#jackson-annotations/2.18.11": {
+   "jar": "sha256-nqsNNtqYFkU5JCfu3LCH4TvlQkiON/k1cj3AvlDRilM=",
+   "module": "sha256-o9Y7ODmc5xY3MYhs4xXyoJKepuMOXKC3E1UBwe5amFY=",
+   "pom": "sha256-blizY96OpyGM6YDO0Boe8fcLA67iHA21ygLZ0SsMby0="
   },
   "com/fasterxml/jackson/core#jackson-annotations/2.19.2": {
    "module": "sha256-MZtf0wd2wFk8yNxajX4ITkuQcJpDUGQYQqu9WfyByBU=",
@@ -350,126 +355,96 @@
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
+  "com/fasterxml/jackson/core#jackson-core/2.18.11": {
+   "jar": "sha256-gl+nLfueL4pkIyLxOQ26wiww0V69bcazdyFYgh7hJOs=",
+   "module": "sha256-kyBm/WB6m6QLeTCYZrHhq7KpiIdHKoY4lCyX2AW+SA0=",
+   "pom": "sha256-OXjGkJMV3t87PyRaPeWMCZsQ26cjkbQWvcYnxofdRcE="
+  },
   "com/fasterxml/jackson/core#jackson-core/2.18.2": {
    "module": "sha256-ynjGBDZ2f8w2zhRrd05PUKnLn2MtExcsRLrojgwDz6I=",
    "pom": "sha256-4GWwA50h9N/ORr1DEEx9dtWFa9cy4qqGDMWkonDtct4="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.18.6": {
-   "jar": "sha256-5+G/pQ8Keds35qo32xEc8Drr9KSEs1nSESerQ6sjmMY=",
-   "module": "sha256-KntINUtRJRB3lV5nqOoB+QSeYOFT252KjjSMRczVrMI=",
-   "pom": "sha256-WCMs2nfJ1v9m0XOqJh/nF+Wf9Z0kHeqROtyqvcw8mwU="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.18.7": {
-   "jar": "sha256-4cV403T1Gaqap0y9wlHGcF/6CKx4+upfo2utIT3jDcg=",
-   "module": "sha256-HwXTDpW71Vz9Z6EOEdEN21zzWZFnSVD/rnzK8cDMuzI=",
-   "pom": "sha256-uneHhvS6kpykIcG6nNDy9NGsKlU6PlBCCJvg767XuwQ="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.19.2": {
-   "module": "sha256-Ua8uZ3g6XXJETeajB8jj7ZMAklbNJ+ghkVVZohZcCUI=",
-   "pom": "sha256-gfatIwlG88U9gYwZ/l7hEcH6MxuRXEvajQGC5rT/1lA="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.21.1": {
-   "jar": "sha256-Ht1fLkncpfjkUZlXwkt7MFC9HH7og5INozz/Ax/x98A=",
-   "module": "sha256-hP6s5gpMeONzf505lQh56H3rfrhw7P6UmjJFC5V3gv0=",
-   "pom": "sha256-Dz+1656JcESawMuY4vjntRPS1OxbGk8C4id45Pe6uNc="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.21.4": {
-   "jar": "sha256-S0CgY5byOfjeLaV0Ga3ebpTl7cGKIXHUceoF7u1OXC0=",
-   "module": "sha256-fH/dUsdwqHfiBgIa6WW0zisbK8I2YX+AhGe51lNWcrc=",
-   "pom": "sha256-50rI70rp1eUEq3+9pfYaOWRbej5mIkbV0JCpwLIuf98="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.18.1": {
-   "module": "sha256-xlQvXTA+kaQo5pElXhDIGcSyGvnsQ+a+Vnq8MSRNIWc=",
-   "pom": "sha256-09m5HHTeS7LD9bNRhqq1FHFtqh1yEny2DQ0+Uk8xHyI="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.18.2": {
-   "module": "sha256-jH2sL3J4GNiEeoKqTqxrAXTXnPBN+Q3iJGBy5t005wA=",
-   "pom": "sha256-STo9tkR7eo7Ls3JCNMbOZ31y20sE9roAjw6+rqe+Wp0="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.18.6": {
-   "jar": "sha256-RdEkc26incN0Fx/BqKmVjg9EQHweCq4Cl9ju4mf7WS4=",
-   "module": "sha256-l8kL4++imzCrtqJ4F+7hZyi9NBMnUkLKgcbXE2pcsLo=",
-   "pom": "sha256-4xMXatI4KEmb6K0SFBxy/xM33KR2siCabC7v/5bVn/0="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.18.7": {
-   "jar": "sha256-qjwDRTT86Wa229cGsfRmuKFcJmEn5aFfllIgkQk9vZs=",
-   "module": "sha256-m9jqfcF6RZhj7auMIyMjHTV6MbU7I98+kEwujjR1cg8=",
-   "pom": "sha256-MFCAjiF3Nm02tDTZsWiNBPqUZTE5RxfC4zdt3z3XzUs="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.2": {
-   "module": "sha256-xgFVg0SRj0CDS7bVg4EepsiDvwaigXmkx04voYswbGg=",
-   "pom": "sha256-2KebdQK2m/JQaEwZCpiCOJImaG1dlikGdW2BzVskO4I="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.1": {
-   "jar": "sha256-sBHrUgLZ7IieJ/HcvfbGPwanbnoWwKGzDGBI1VbJoo4=",
-   "module": "sha256-N6LHDjuXdNyGqlnQamQn5d51nuOA5m2VK+NLIse5tbM=",
-   "pom": "sha256-vUgX0LkXlK/29LEWtXa/7ckne+LWxlHJVm9VIiLGpVA="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.4": {
-   "jar": "sha256-OIjp5pq2b7rKrMmuoOn/vxU2gojkrKRosCTboRwJ+/k=",
-   "module": "sha256-mDoxWn3cUzCa6BhejCP9IbB54COq3vIoB6trA0tP6EE=",
-   "pom": "sha256-WMnIfD1G7I+1fYVfxnUYXgEUfzqaQVqSouRkpcArnOw="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.18.1": {
-   "module": "sha256-UrS+gVk28LCxFemEH2fzVKHfdc9cVstYdv1F4di9wY8=",
-   "pom": "sha256-La86jkWx2FZGBtvi5uypyNyPBpaDZYFVuHp9+m4UNcA="
+  "com/fasterxml/jackson/core#jackson-core/2.21.5": {
+   "module": "sha256-3hE/RTHe9Q/rEr4E5wdKj3b18+8pDPiGuQCGpOJ0Uw8=",
+   "pom": "sha256-N2IPWbeJFti+VjAcczhNFdVFwOIXQxvG0Seo2IDfQH0="
+  },
+  "com/fasterxml/jackson/core#jackson-core/2.21.7": {
+   "jar": "sha256-jFYjuY8y1ffhKH/2HtUOCKt7ETgemR//iTJ/qrukImE=",
+   "module": "sha256-FYTi1Gs9V0VKM13HxgFigoNuXh9YuPoU8oewmON8WW0=",
+   "pom": "sha256-cCM8V6B2+tsvOvHKJWR9xlEW2ME132w8t5yVolYOr84="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.18.11": {
+   "jar": "sha256-B1rZSnbD7fg+GXLcJvR2Nh62udDiYNk/wREFUJvHnKs=",
+   "module": "sha256-jq89hctbWS1jgoJItdB1L0hb0j8TByMOSVph7NR9tX8=",
+   "pom": "sha256-K6k/VP7f8IXCJmLKkZSd2KeBAy394tFHjf5C+4Ejwcg="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.21.5": {
+   "module": "sha256-kg4qAhGjH1TS5+Tv/cWA0Cw0Eqb+/bYyqAVOYMR1g4E=",
+   "pom": "sha256-cu7sNq3UbNfRhf7YkmXNuXp/wFzzQTzipZRA7+GCOhI="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.21.7": {
+   "jar": "sha256-EpDCeV6T6KaGGmxNn/DYRNMvXqF4Niyych7fVWHoKLE=",
+   "module": "sha256-Wx2H6ZTT7lqFMhsdnLRPf/oyr0AGJgvRLSMoWVOdocQ=",
+   "pom": "sha256-MZETCjy3vi8fBdTmh2XiOhiA23GaI+42ihSosEd/e7U="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.18.3": {
+   "module": "sha256-v2AjrStgVyCsbaJ6K16Y7bGjJs0L9jfDpAtiH+jgk80=",
+   "pom": "sha256-a056nStXQq6hOMFcDJ3gRjLxotjebnYe3vizYJK0hko="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.19.2": {
    "module": "sha256-bpyu0tDwqryZNnVPNzN+Dxc2MdahWxjE2QRpVtZ1U24=",
    "pom": "sha256-1UeZ1Ba/pn91wvGU3IgKE1dPvVXmQCqH45NImPebgM4="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.1": {
-   "jar": "sha256-XJT6VdS5O9Tqmsbyz0ko/1CCLRxD5SHnFdOr8jAxoG0=",
-   "module": "sha256-bNi1yDkDQ3xcbsxUInLMK/FZU518pwTxMUEzFhRyiFk=",
-   "pom": "sha256-6tuelFBSKzAEqh14/1aYG9Ds/QV2hq1hLR4oH0145nA="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.7": {
+   "jar": "sha256-3ys+ahlBgdwGe3IR11CSa0rp5PPIkqAAW4IZqbWb5oE=",
+   "module": "sha256-7VFkyoK50q1Ih1U3nTiQ48ftOWPuNnHT4508lJfshKE=",
+   "pom": "sha256-+On54KwuOsEp0jyPRaATuq4dOkkIMhQIapSHCBcBG4Q="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.18.1": {
-   "pom": "sha256-Y+VP232q/IFacikHs5wV/RBMZqgWU2idGGUON3Jok4o="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.18.3": {
+   "pom": "sha256-VnParMboVZdt7O3rRtxjOVprGsmkg+Zy8IMc9G/gbiU="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.19.2": {
    "pom": "sha256-F5LLcfGWGg/nXi21/CckZovisBQX8LzHOee1AOIoFAE="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.1": {
-   "pom": "sha256-/Evp2+ObbeFuOX8OT27t3OgZYwU4ls/q1cXGbhvx/w0="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.7": {
+   "pom": "sha256-9eLUVXNrc0k3j9ssl7mZuCOPpIIvWS/H6oVFNG7oFns="
+  },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.11": {
+   "jar": "sha256-srqz4sNPewt/g7203kyGnIhEZvdW127WYas9LZ810dM=",
+   "module": "sha256-JS6Sm7m0tyMhu1y0g5rqHhend/UVlJ9NT1ewLOTvaus=",
+   "pom": "sha256-S35JWWotePvkE1uURYkuwmeMEZg7YHby6IFanFBBiBw="
   },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.2": {
    "module": "sha256-Jd8o9WC1kI6hAYUATV/Bkyk0hHBj5mcpJID2dbOx7eQ=",
    "pom": "sha256-FivnrZea9eDHOc1+0BiJ+Br0ggDJ+RJ5lqElrFGzSkc="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.6": {
-   "jar": "sha256-1gCCHpCwg1NCXT+jHWpeCPOLGQvpPtKECX5vpmysG7Q=",
-   "module": "sha256-mUAr1k5eYqxK6gnU6K60JHk4wOfg/z8u1MViGa5Uq64=",
-   "pom": "sha256-rEWZKUsadWhUvM+1YixOsMz6E7dJTWaj1J+lPDVOQN4="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.9": {
+   "module": "sha256-AAemwVKvUr6QaoNaIExgM5joDE0E1sEBBoLyR+QZsBA=",
+   "pom": "sha256-II+vKoDrsSpengWgVZmd3xVvKtTmpV1nm+qZkg5O8MI="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.7": {
-   "jar": "sha256-Kbjx+OBVZTKXsHw4RKBWVBvb9cgZlRdZjZ+m7b78yC4=",
-   "module": "sha256-Ctt8BfgGbwCg6eqYP54LzVXAEFW1FfhCxjq8dPoX7pg=",
-   "pom": "sha256-rhZShVwG2f0S/2teBzwE4n4INZQsSkL46LvM7oK0lqo="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.5": {
+   "module": "sha256-sHkfYRkFFK8zZmAKR0DEmpI6w8fiPchZC9w11wwV5Kw=",
+   "pom": "sha256-jFvmbIvyBblO0PRTTZKlmG/oig/TrtEhJmVXMBAN/xo="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.1": {
-   "jar": "sha256-TWM3iwprU3M/CG69MBAjuiEbk4fkF71YSlQAMgzQi40=",
-   "module": "sha256-gl9IVd1UnY/LbS6pPZd6kdBfjF+70xV/P0P9Iyi7dh4=",
-   "pom": "sha256-dMXOjKDqCO8xnVps5iQk39nLk9rcAe+YF4c/t/Zpm64="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.7": {
+   "jar": "sha256-WYm5N/CqW2QH56BhB3yb/KwFkNwKMuVLL6xqPi1J6BI=",
+   "module": "sha256-aPIaDbOk86pso58hn171Bo8Rh/cwmXS2ChCqJgG1xp0=",
+   "pom": "sha256-xnxo6F4PG1WD2Y0BH2vFQmMkURV/RXRsDxZgPr7OUOA="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.4": {
-   "jar": "sha256-0axLmLcDBOVkSEI1if3l53WxAIiWQ60erWLMeBFjNoQ=",
-   "module": "sha256-QR9qF8XKEUt2LKE5Ernyj7p/Xhb026PrIWtDemHTDzA=",
-   "pom": "sha256-KsSN7+NQGgd6HZ3FUV3cOaZ5HKD1u0OYO6gUUkiBwow="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.11": {
+   "pom": "sha256-9zFyY1fdCGw7EFax/8QoqDCwanKbGQxwrpSJswEiZHs="
   },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.18.2": {
    "pom": "sha256-s6z7kQ0CPpOkGZr8zeH/nsX6sMVQ3E+WilBXEXrLCzY="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.6": {
-   "pom": "sha256-Dp+70l39bUJnqT4o0lF9uGv3hN4Hz86zFM/89dXRXpA="
-  },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.7": {
-   "pom": "sha256-9U/17FcRkLaTrz0VPH8PIXYy3KmuXECyQpWDgcR80oA="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.9": {
+   "pom": "sha256-I9A17sv0z0Ivwxs0VSQ6juYY9R1tJTHvafpTHFFYEeE="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.1": {
-   "pom": "sha256-gN/cby92+kwGXhHcdFMaAkRyRfFBWzoScCgf/NjJK1o="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.5": {
+   "pom": "sha256-OBg4tfHp+pnIJ1ar68DM0gvH2TdQEXzp0WxKdQ4eZsU="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.4": {
-   "pom": "sha256-n/EdPH2m13P2DTrddB5fTvK4tnVg1/cppYhamWCXU/s="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.7": {
+   "pom": "sha256-OwXo7nIG9LnBC6VjVOTWvy+IZtbb46K2fw3p15CKDk0="
   },
   "com/fasterxml/woodstox#woodstox-core/7.1.1": {
    "jar": "sha256-ArnQIunUdwT/inqFmg2/07KIKoMR63/x4YD3YMzaJxI=",
@@ -1297,6 +1272,9 @@
   "com/google/code/gson#gson-parent/2.10.1": {
    "pom": "sha256-QkjgiCQmxhUYI4XWCGw+8yYudplXGJ4pMGKAuFSCuDM="
   },
+  "com/google/code/gson#gson-parent/2.11.0": {
+   "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
+  },
   "com/google/code/gson#gson-parent/2.12.1": {
    "pom": "sha256-yeewt+Mb574iaEl5wGgAHGUssRPE5u2JTjm2Q97gf8E="
   },
@@ -1307,6 +1285,10 @@
    "jar": "sha256-QkHBSncnw0/uplB+yAExij1KkPBw5FJWgQefuU7kxZM=",
    "pom": "sha256-0rEVY09cCF20ucn/wmWOieIx/b++IkISGhzZXU2Ujdc="
   },
+  "com/google/code/gson#gson/2.11.0": {
+   "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
+   "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
+  },
   "com/google/code/gson#gson/2.12.1": {
    "jar": "sha256-6+4T1ft0d81/HMAQ4MNW34yoBwlxUkjal/eeNcy0++w=",
    "pom": "sha256-C1c17IX0UoLx4sdpd5gAQnsVCoFj9AUJOpKAtxyrGXg="
@@ -1318,6 +1300,10 @@
   "com/google/errorprone#error_prone_annotations/2.23.0": {
    "pom": "sha256-1auxfyMbY78Ak1j6ZAKBt0SBDLlYflmUl3g0lZwH29g="
   },
+  "com/google/errorprone#error_prone_annotations/2.30.0": {
+   "jar": "sha256-FE86771uJ9rsVdN1OyxrE8Gv2vDPBIFs21ZFiO2S8b0=",
+   "pom": "sha256-9xOEnCOzSVPoVFZdzoqnlcrgwUFmEbcgwhRhMix5X4Y="
+  },
   "com/google/errorprone#error_prone_annotations/2.38.0": {
    "jar": "sha256-ZmHVM1CQpfxh3YadIJW8bB4hVuOqR6bkq6vfZMmaeIk=",
    "pom": "sha256-MAe++K/zro6hLYHD/qy08Vl5ss9cPjj8kYmpjeoUEWc="
@@ -1325,6 +1311,9 @@
   "com/google/errorprone#error_prone_parent/2.23.0": {
    "pom": "sha256-9UcKSzEE/jCfvpSoDRbDxU0g90j0xd5PaKQoaI8wy9Q="
   },
+  "com/google/errorprone#error_prone_parent/2.30.0": {
+   "pom": "sha256-Xog0zMDl7Qxy8wbCULUY5q0Q0HWpt7kQz2lcuh7gKi0="
+  },
   "com/google/errorprone#error_prone_parent/2.38.0": {
    "pom": "sha256-5iRYpqPmMIG8fFezwPrJ8E92zjL2BlMttp/is9R7k0w="
   },
@@ -1348,6 +1337,9 @@
   "com/google/guava#guava-parent/33.0.0-jre": {
    "pom": "sha256-BAzIjGgLQT1wup/INxs2CTAhsQmWqjWYYh3nZ9QYIpo="
   },
+  "com/google/guava#guava-parent/33.3.1-android": {
+   "pom": "sha256-bhGYbqclC1H4RxV+Lck38yowaATfzgAHpegd25uVxXk="
+  },
   "com/google/guava#guava-parent/33.4.0-android": {
    "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
   },
@@ -1362,6 +1354,13 @@
    "module": "sha256-WaLb0FXRuqdi548aW6Orlz7dE/wn3MGHEQXi95f2gtM=",
    "pom": "sha256-/XCxTEQZhsIubSLO0ldnh3Vr5JGLFFqKvSI+OoC24y0="
   },
+  "com/google/guava#guava/33.3.1-android": {
+   "module": "sha256-aXFhTd7uAD5U0racawyUzopbXrqYDRZFXIHfkImnrLc=",
+   "pom": "sha256-xyjbbycFyj6mo88s8SYNvv86RSQkmhsbkA7c/p1yFC8="
+  },
+  "com/google/guava#guava/33.3.1-jre": {
+   "jar": "sha256-S/Dixa+ORSXJbo/eF6T3MH+X+EePEcTI41oOMpiuTpA="
+  },
   "com/google/guava#guava/33.4.0-android": {
    "module": "sha256-T1fpmXE67O0x+j3jwJSyCTuU9p7+Lcne48VlWKRyZNU=",
    "pom": "sha256-6Zh7Tm0QAgNaBekAqosGuEvGpCxoEC6R80cVybIZgO0="
@@ -1473,6 +1472,11 @@
    "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
    "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
   },
+  "com/knuddels#jtokkit/1.1.0": {
+   "jar": "sha256-FQHOAlmriXxnRsz6+h0gis1AT7F+GsYuFXFy8meLEYM=",
+   "module": "sha256-QxxAPs80ROw72ZNJIvNpOf1vCClXmpolySdBmSzVjC8=",
+   "pom": "sha256-cfjoMOMzqx9I5NAy7FSiu4J6Zk+crtGlo8h815W+8eA="
+  },
   "com/microsoft/azure#msal4j-persistence-extension/1.3.0": {
    "jar": "sha256-38QcgX+/p2BXr2/+Q3nbympeFrjoffi92iPzcXVsLQk=",
    "pom": "sha256-t2KD6r5Mkx+yr6OcEh9HCsHN6HCP0wVbDijqi652t5c="
@@ -1481,13 +1485,9 @@
    "jar": "sha256-QU1P48Zse7GnQQFPNS5fCoMpFycD5/uwAg0jKoyDhbE=",
    "pom": "sha256-ogTc1j/EeDpCpWKTg63g1z3pdAKXl4Ji6+b/TVEY+SY="
   },
-  "com/networknt#json-schema-validator/1.5.6": {
-   "jar": "sha256-VTFDa5ffqQ00uyrLvmXgVKCiTe0VdgMraE7heXKPhtQ=",
-   "pom": "sha256-e/wlpTWWxa1g1qLRQ+BPC1weA9u2IGjnpl9q3YiCl5w="
-  },
-  "com/networknt#json-schema-validator/1.5.7": {
-   "jar": "sha256-LHHpcNwbZ0mbme+vZZgmlumM7QAoVI1Dv066Bu3Yg08=",
-   "pom": "sha256-qQU6VxFYaUiNK879i+139s2czA5HL7gDlUXCpFv1VTQ="
+  "com/networknt#json-schema-validator/1.5.9": {
+   "jar": "sha256-4Li663j9G6AnRU7jl02KAvVER+qlENMFKCCn0hYNmuQ=",
+   "pom": "sha256-E+TTJ9RfM5jr+A9HfiRw62rCY/Qj0okCO7sq1eacJ4w="
   },
   "com/oracle/coherence/ce#coherence-bom/25.03.1": {
    "pom": "sha256-8d0wn5MxlwuKd3MVGt5Lx8sesT1fn5OmPtSNTFLZL6I="
@@ -1557,15 +1557,41 @@
    "jar": "sha256-LF3Ieabax+o6eynXleJ71JuOeQiwXC8+VgU8GdeYUPU=",
    "pom": "sha256-elPaR8MAdPlyXIyfzWg8a/gTZ9QnO9+653PzPDR8aCs="
   },
+  "dev/langchain4j#langchain4j-core/1.17.0": {
+   "jar": "sha256-QJhnP9gPAHXlqnYRRrKzYukZ4TOJMv42CoOXpYhB1cw=",
+   "pom": "sha256-yhhPX83PFM2Efs+7ZXb2GFSYILYo7k3oPwW7IHXP/Wo="
+  },
+  "dev/langchain4j#langchain4j-http-client-jdk/1.17.0": {
+   "jar": "sha256-aKiJ8Z4bqeT7xDQZTMOdtAW1k/7K+iPValAERCplR0c=",
+   "pom": "sha256-dnUbB+71zyXwPfkbK5HMyWEKug/+bJU9e7y5A7YSGRM="
+  },
+  "dev/langchain4j#langchain4j-http-client/1.17.0": {
+   "jar": "sha256-DDfYx6VAHiPfMHK6L1iJcozoqU6qYuLTQAI7dzgBBD8=",
+   "pom": "sha256-MrQkywiryYpFcsMsi+/sZMYG9BFvYHv6uQThTeyfSV4="
+  },
+  "dev/langchain4j#langchain4j-open-ai/1.17.0": {
+   "jar": "sha256-LerXA0yZwUh5ZBhmTQdPMr2uv9H2ZmK0iOpE1XIE6nw=",
+   "pom": "sha256-SWxf9C2PByb03+KgisyXZqFYARvAscl5f7uVsQySAJo="
+  },
+  "dev/langchain4j#langchain4j-skills/1.17.0-beta27": {
+   "jar": "sha256-Cqeep7g5ZXp6jYdNd78PIiGcblsLfpjTfxLXJnKsuBU=",
+   "pom": "sha256-QCuZZS+u00wtDwcUDmOat63W/VAVkBw8jraSM81w5B0="
+  },
+  "dev/langchain4j#langchain4j/1.17.0": {
+   "jar": "sha256-DphEluzMleOwsBIUr2aqgqUQHxMyTBw2UYyhly7G/eE=",
+   "pom": "sha256-G2uDVEi6UUU5HMjiDlkJU30v1FrmJJYxnndOp8sugno="
+  },
   "io/airlift#airbase/77": {
    "pom": "sha256-ZXcwMrJ5toeFOqstKYhS2A+hoMdZu1A+ZpDFBWRJR0k="
   },
   "io/grpc#grpc-alts/1.71.0": {
-   "jar": "sha256-wGcUAavIfPa9bNtYoLrPKa/w63INTQ8yNzwSggjL6P0=",
    "pom": "sha256-oF5uGjJbgp5sF6k+dja18KPj7gjFCX8aDMZhVHmwi3U="
   },
+  "io/grpc#grpc-alts/1.75.0": {
+   "jar": "sha256-YaBTbZzB/ai5ipu+qyuzwzQ48RhDN2Zv2JQOm7PhOr4=",
+   "pom": "sha256-xVtxRkrCtli9rh9csBYbJF1q8rHX0cTSbh1S2rB3tOQ="
+  },
   "io/grpc#grpc-api/1.71.0": {
-   "jar": "sha256-SXcbrSRN4SLwV4DBLz50upowG+El0JQaheZJIS9KigE=",
    "pom": "sha256-y2yodovZXx5ncoOO8UGRZ6MY7crTlhWEtb9uj57BF2k="
   },
   "io/grpc#grpc-api/1.75.0": {
@@ -1573,9 +1599,12 @@
    "pom": "sha256-XHcZeqVh6nLhEEmy2RzpEniJCcL3BOAcr3dYiEXCWu8="
   },
   "io/grpc#grpc-auth/1.71.0": {
-   "jar": "sha256-GWiIX2A0B1/MSe9mrmzSTX7mpEJDd5sVgt1xWj6E8cQ=",
    "pom": "sha256-X35qu+zHZZVGScoV4BLHSgn3rqb55mbDi0rf0zEyfKk="
   },
+  "io/grpc#grpc-auth/1.75.0": {
+   "jar": "sha256-IW5VG+eLTAgO3W7UOu9jryEBmivZKoHzwx1MrbQYVSA=",
+   "pom": "sha256-bYm3pvuMiltNkDHtR12rrUxBfKGc/kQiWa4cikrlZck="
+  },
   "io/grpc#grpc-bom/1.68.0": {
    "pom": "sha256-iPNHhiU9KQztR34yUmVYpVaHMjb/2SsNRpTypFqIYD8="
   },
@@ -1585,8 +1614,10 @@
   "io/grpc#grpc-bom/1.73.0": {
    "pom": "sha256-Zti3CCOQrOmWyf4FN1V0R4kIrDg8eRRop/h5wMQvOb8="
   },
+  "io/grpc#grpc-bom/1.75.0": {
+   "pom": "sha256-xGVd7XVD9XLyohuzuFmvmmEflXLISjWpSSTOMNDLHWA="
+  },
   "io/grpc#grpc-context/1.71.0": {
-   "jar": "sha256-3QSErF0Lr37oEDMVBNxiAse0JryI3OJBAOd/V2kE3VI=",
    "pom": "sha256-P1BGN6pujHEFzdGa0rOueRCRW+XbZc3tRlm1KAcLTCk="
   },
   "io/grpc#grpc-context/1.75.0": {
@@ -1594,7 +1625,6 @@
    "pom": "sha256-IxAk0c8YIS4MXR2JJG1vJ7DSbOCCJQigNybXgI7wGIE="
   },
   "io/grpc#grpc-core/1.71.0": {
-   "jar": "sha256-AwmUlMYMuf6lgC67qNdn5EaXBi7AXlIHta6Jfgm9OOk=",
    "pom": "sha256-D69QLQW6FQd9FEI2VZJz1C3q3MMT1eaURUpUx1G6qDE="
   },
   "io/grpc#grpc-core/1.75.0": {
@@ -1602,19 +1632,27 @@
    "pom": "sha256-RZmWbBDGo21dFOCn4LWdqjCZEUv0SsoTsf/OOW4RSxc="
   },
   "io/grpc#grpc-googleapis/1.71.0": {
-   "jar": "sha256-RCd8zGydO8nNPx4XaJyDFopysTLAD1b5On1uG5mE7l0=",
    "pom": "sha256-tUffiT0kx/y+2XGdLlYwvr1htk9lffocL2Yi7FoOx10="
   },
+  "io/grpc#grpc-googleapis/1.75.0": {
+   "jar": "sha256-5cUjetI/mJxhxBDbenF7acOttdeJYcgU5bHTKNji74A=",
+   "pom": "sha256-oQl1Yr+iVJkQKeJ09ymGtkxTcJKqFowGCvmff1kAx1w="
+  },
   "io/grpc#grpc-grpclb/1.71.0": {
-   "jar": "sha256-V4Z6RJZ2aeoqAk7JfzxJepzcfHPQbO4PDhkYXviKOP4=",
    "pom": "sha256-YtanuhO8T8QzWBaMHRpia53rOHhy+wq9cPqT1pIRgrY="
   },
+  "io/grpc#grpc-grpclb/1.75.0": {
+   "jar": "sha256-9r7TIqlRKtXDgCITdE/DHjw4Oa1vIGklpPEIULNMvpg=",
+   "pom": "sha256-4H+AiCqcZTCSuZn8LzJ+wwBtf0l8Ov/ZuFdJU71YeO8="
+  },
   "io/grpc#grpc-inprocess/1.71.0": {
-   "jar": "sha256-hsfebjjNPqQLNyCgN/WAacZfGl0pGuo3AmHu6/4FV68=",
    "pom": "sha256-EPC15IGKnxw6hr7RYUUVbDAP9jlp+kmOiWpR1ulDW2o="
   },
+  "io/grpc#grpc-inprocess/1.75.0": {
+   "jar": "sha256-0pUxZaW/bSNrvYTF+car00TMcirQzxPeJMgog0d+mD4=",
+   "pom": "sha256-kZEHRcGNajY9focjsz7DiGKZgEw+PNkKAkNSy0gxPYk="
+  },
   "io/grpc#grpc-netty-shaded/1.71.0": {
-   "jar": "sha256-7jdeU0wNY70eklZ2VhAxm5zps5lYjsQI3PHH6nw/Je8=",
    "pom": "sha256-bFfV2USot3T9RxfaEXZ+Uz/7bojAgFTxWLVl08Q6THA="
   },
   "io/grpc#grpc-netty-shaded/1.75.0": {
@@ -1622,29 +1660,47 @@
    "pom": "sha256-827bYOpjDc1hIJuoHiWbIJYpMzdhUD5mHHXLkJ1CqYY="
   },
   "io/grpc#grpc-opentelemetry/1.71.0": {
-   "jar": "sha256-BX7xAeMDT3lc3O9V9qlXr/zO0YYyfthg5vynqSGMHBU=",
    "pom": "sha256-gCSt7On7R+xMLcG6VOdUxhKazWd+64VDkAlqw6+/87w="
   },
+  "io/grpc#grpc-opentelemetry/1.75.0": {
+   "jar": "sha256-S1nYFNxMLxVPHYTqbQn6WoLZaB861MTlG3a1oNDYFOs=",
+   "pom": "sha256-qvc6d0P8f7xLc7iFVOn/BPwgs5X/PnCQNdCYgi5tKp4="
+  },
   "io/grpc#grpc-protobuf-lite/1.71.0": {
-   "jar": "sha256-/62XdAC0lkn6LVQEq6rfymbH5ZVpdPGSQR6JRqEuX1M=",
    "pom": "sha256-0OfP9fJMHv9eMTFe17/ADHGLkm+oDJZ/NMMgLUkq1sY="
   },
+  "io/grpc#grpc-protobuf-lite/1.75.0": {
+   "jar": "sha256-YPr8YnqgS8qzKNzJIG8OeqcdlfG2EndKGCct/n3CTPE=",
+   "pom": "sha256-xbBBIOhyHpzeG5mXlWAIAHBDXlLjeW0tX/cb1a7aEog="
+  },
   "io/grpc#grpc-protobuf/1.71.0": {
-   "jar": "sha256-froGJfuo4XbA/BuAYQ/CxSwDbZWAX/3T9phaUclo3pQ=",
    "pom": "sha256-PBUS4FKMvlRZWySJpqjEODxTlI/pz0BJoFahimLBU80="
   },
+  "io/grpc#grpc-protobuf/1.75.0": {
+   "jar": "sha256-9StTw0mwd2gV5Ddjbf89OETpsQy7Jb5Bmnhr89byAmk=",
+   "pom": "sha256-khEg2OeiWaMMGploBxLW1ZGAUDRpAVVKMaXjKop2JW8="
+  },
   "io/grpc#grpc-rls/1.71.0": {
-   "jar": "sha256-Akgj01PijYcK/xjIieksrz/1U/MLFxRCXrIfIGHziHY=",
    "pom": "sha256-SkvWS5JEDHkk1m/LIEr+hq5REozvWo/llD0QAxXt2QQ="
   },
+  "io/grpc#grpc-rls/1.75.0": {
+   "jar": "sha256-CgVhnaVuoyVImRzLtTHAjJPOrMOSGlO08HDNPu41xc0=",
+   "pom": "sha256-KgJ2GM9KyICGX5YbdD7rOcBeiN0eJi0GPJ+O9EVC6uA="
+  },
   "io/grpc#grpc-services/1.71.0": {
-   "jar": "sha256-6Wa6Bitnkwg6sWPDgQPU/Lxx7Z+R20vYGzD8uXWgqEU=",
    "pom": "sha256-LzlFrpxLwu47tP+KCQ0EwjDrLJOAgJMSsV3KoGB7glI="
   },
+  "io/grpc#grpc-services/1.75.0": {
+   "jar": "sha256-trPbb+zxQiDbF9CF6yFD98aIefYHLyFZaSwkxgfpOR8=",
+   "pom": "sha256-pfH9WZDeEelv0oCXjfsTdylPZTEmBe9XDuryQS56wq0="
+  },
   "io/grpc#grpc-stub/1.71.0": {
-   "jar": "sha256-UZEuYSso22XuwDMqi+SUs8VNNH7NLF9qf90suZT6s2A=",
    "pom": "sha256-p8mYNe+hiI/3haY5dXizx+Jc0FSPI/Le/HfexnBfN2s="
   },
+  "io/grpc#grpc-stub/1.75.0": {
+   "jar": "sha256-3Jj+GGVCBpSGZuZlfhP+MBrQdUdR8oxsEJYeHmxFeZc=",
+   "pom": "sha256-acRDSOljsnxLvtGnKXDd8R1Ab7qbz+c4GEt7u2NEbhw="
+  },
   "io/grpc#grpc-util/1.71.0": {
    "pom": "sha256-ECKf99G40+UKClCMiM6V2Vv08LvIu5fT2I/v1yWNJ1M="
   },
@@ -1653,9 +1709,12 @@
    "pom": "sha256-vIY0RvlEF2d8tqwij7kb3D2Cr43SyOpGQ7W1LXVQ/XM="
   },
   "io/grpc#grpc-xds/1.71.0": {
-   "jar": "sha256-tXC4CAlTFBD5ZcwE4pRm2hwzjaQ021/KopuCLUD+gLU=",
    "pom": "sha256-V6N5dNpK5bld8fY5OF5K2mWOEVebED8pP5ENtlgVu2I="
   },
+  "io/grpc#grpc-xds/1.75.0": {
+   "jar": "sha256-i0sB115/UsPHgYCxTkUAIUK/xxVrjZBpUO9Lo7T9oOY=",
+   "pom": "sha256-ouGgjCN+4S2b+9SqtdpP3g7e0qGVa7N7AJFIMfH4Ack="
+  },
   "io/kotest#kotest-bom/5.9.1": {
    "module": "sha256-iV5B8T59Noy4DdSWcxm80aL4SrRdUC2BXhUBw1u2S/Q=",
    "pom": "sha256-QUH5XOXBgNuI8BKSsMALFrJf+M40oqmp4j5uOR0o/BY="
@@ -1667,9 +1726,8 @@
   "io/micrometer#micrometer-bom/1.15.0": {
    "pom": "sha256-H+qJzHE6YZj3tiIgvwnpgU5On5PkH+0+HFjs1L3BwYk="
   },
-  "io/micronaut#micronaut-core-bom/4.9.11": {
-   "module": "sha256-7ujJfWwUEGwNnAzuy8vw+u1I9QRR3YIMNWpsLO+2YCA=",
-   "pom": "sha256-IOmElkusQUFOPwDDDNAm95ze2K9JmamnZiTrm3K6srE="
+  "io/micrometer#micrometer-bom/1.15.12": {
+   "pom": "sha256-X9XYquGf5sLqxLYqlmuDeXbcaBTvvhJueqWvrbMuUrE="
   },
   "io/micronaut#micronaut-core-bom/4.9.7": {
    "module": "sha256-DJzJ8I/CAZ0TRU2dEIFAP882PCJ0qMaazT7rE5Pm3mE=",
@@ -1679,21 +1737,11 @@
    "module": "sha256-Xe0arTP4Ta0NyBZmdCwc1HdOPYV0azZN7hrxaiIC2Uw=",
    "pom": "sha256-dDvmBGSqMNaw8OGFudQDf5Yxqr5GYNCcaG2tJD6D4a8="
   },
-  "io/micronaut#micronaut-core/4.9.11": {
-   "jar": "sha256-rm3ReiDBhETQknmJpVaU7q0lDjwt92hGb3Drnse7pFA=",
-   "module": "sha256-ovFE165r0Im8Hk5g3jxMLh2mbcy3RfOMR+QqalX1vpM=",
-   "pom": "sha256-z+umEJGwgN97cqFRmmlMW10yapl9rskaoX1iy8VIsDs="
-  },
   "io/micronaut#micronaut-core/4.9.7": {
    "jar": "sha256-hKIDQBXBA2CMwRkc1gjWUOA/WnS7NHQE9deWzJsHcn4=",
    "module": "sha256-Y/qZaZIphV2FDoQxx14I0dhfrD0Vq/kqBwVXqKjErZE=",
    "pom": "sha256-2nsUgiEqOJrS1hbgL+nsW7FAsxDkS36VcOlC/ZH2r3M="
   },
-  "io/micronaut#micronaut-inject/4.9.11": {
-   "jar": "sha256-fYYUTxD13ieVGD7uVPj9GHYLATBDI4ZO5FHxdwK6kSo=",
-   "module": "sha256-fPjBQkjp6dDkz3d1zmBASxD9g45ClHOeGbbA1Bc92eQ=",
-   "pom": "sha256-n5IUtQgvNaBD0gmOcnjdEOJhf1DIEQI3q2UsTjzzK+E="
-  },
   "io/micronaut#micronaut-inject/4.9.7": {
    "jar": "sha256-yTIrAlJR+OKpuKeKNjDyxF01sAPZi15a2rh/aNsX68w=",
    "module": "sha256-NHGf0PZLEMe7rac3m0MCScfDxDQJQZWV64VVq76+Ah8=",
@@ -1927,11 +1975,6 @@
    "module": "sha256-015UcjZZayj7+EoZ0E+Vm3sLC75D/VBrxHSKWzvyy3o=",
    "pom": "sha256-I0icIO/H1oENvcsh/nLA8T9N56frGYJojPuJ7SB5tx8="
   },
-  "io/micronaut/serde#micronaut-serde-api/2.16.2": {
-   "jar": "sha256-MRWwZe1UyXfMlDvSmLMFstETsZngSBcx3QU8tNaTtWg=",
-   "module": "sha256-BGlcqeyCbh383Jj+yL6+zdGH8MZrfA9Jn1G789pyYJk=",
-   "pom": "sha256-Z31BeaKSEdYYyWftA0mox/Gqlkd/QF25awoJCb6Bpu4="
-  },
   "io/micronaut/serde#micronaut-serde-bom/2.15.0": {
    "module": "sha256-Wfwf9QM945oKqyFLGvfdRyweJZvslwMHplCM5p1ul8s=",
    "pom": "sha256-B/6XphYDttL3TdLbjrDsW+NhtmguqQfytPOWdxMwOus="
@@ -1984,107 +2027,110 @@
    "module": "sha256-F40S1+lUK9whwph7dFsrG8oLjczH0pCZj5FsC6nZARE=",
    "pom": "sha256-6lSRTkphZk1NL95TtiYMF35V/4zS2gb4o+OJjzL8Xuo="
   },
+  "io/netty#netty-bom/4.1.137.Final": {
+   "pom": "sha256-UNuPlVn2dKXZxm8n8xVBRZKLVwxFtMoRkzjTPPD07QQ="
+  },
+  "io/netty#netty-bom/4.2.17.Final": {
+   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
+  },
   "io/netty#netty-bom/4.2.2.Final": {
    "pom": "sha256-Lu86Ht/SGuvTZ9lgvSNBhx7on3Bsksoa37lmT1QFJzs="
   },
-  "io/netty#netty-bom/4.2.5.Final": {
-   "pom": "sha256-REwntKr6HKFh1jlklLmDHOijXygLGk6Ta4kFy1Ck9ko="
+  "io/netty#netty-buffer/4.1.137.Final": {
+   "jar": "sha256-9HSxTHc08V4FQDlMtvOdZ3d7dYGkKRnkrInSU9Tv2Sk=",
+   "pom": "sha256-XqMCJykoMxo3dDww8Wa/u+bB8n4mjSyLPnPB4GcCq/M="
   },
-  "io/netty#netty-buffer/4.1.135.Final": {
-   "jar": "sha256-KhlPmfyT0HxNRC0ErHG9LcVtMYjNDkJwzcKpU9GVa/k=",
-   "pom": "sha256-Po4IRLteQzMLL/EoMkLHHNMIDU+nW8cnWPYK6bBKiyA="
+  "io/netty#netty-codec-dns/4.1.137.Final": {
+   "jar": "sha256-LZozzkG9n29gfflQOeQlGKH8oW+Dybv+cr61ffbiSJ8=",
+   "pom": "sha256-QnIXQ/eAfxT71e6Om1pZ+ijvNtGN9LBVYPnozrLOqog="
   },
-  "io/netty#netty-codec-dns/4.1.135.Final": {
-   "jar": "sha256-XpltesdZfzaKsRT7uR0WeIkYx+W/FmNFxR5W21TVD9E=",
-   "pom": "sha256-1eqQayecwttORBHlQS3ziBeJCnImOQSvK0ienaH+VAw="
+  "io/netty#netty-codec-http/4.1.137.Final": {
+   "jar": "sha256-BTW7WnNkcr71yUjRXrJzxKufeWZW/Hxda5gq2SvdvUk=",
+   "pom": "sha256-iyDZ6aS1nvi1gTbmptk2KZFolg5G1moA8tYBI/YwdEc="
   },
-  "io/netty#netty-codec-http/4.1.135.Final": {
-   "jar": "sha256-QBhSnT1q7PQES5jHXZqQyRg53fSceqSExayByQoV2gI=",
-   "pom": "sha256-hOlZqAfGtFbRqWumsKvLWnU+YurAaz7HBRyVlJzvXlo="
+  "io/netty#netty-codec-http2/4.1.137.Final": {
+   "jar": "sha256-V23c+1G3jobxRcmlK2DlALGh1aJXyv7IqlQW/7oES0k=",
+   "pom": "sha256-AtP341IHfjZjvRiL9TqUShQ05BDqWC5XMe2sT5anDVg="
   },
-  "io/netty#netty-codec-http2/4.1.135.Final": {
-   "jar": "sha256-qk6Bq1+jt7JD6z6BSqWCqybAc9MbCr/9u1juFQ+knBY=",
-   "pom": "sha256-4sxOas+0UcZDuiccGI4efeWOS5y8hfxVc0cCVXY2T6c="
+  "io/netty#netty-codec-socks/4.1.137.Final": {
+   "jar": "sha256-SmGQ4ImIwFi/7vK1ll5xlGQ5x3Gr9yHGj0A5tOewI+g=",
+   "pom": "sha256-zfe25Jfc6Y/mw6D+5l59uWl/vl1gleeJyqomyADn+CM="
   },
-  "io/netty#netty-codec-socks/4.1.135.Final": {
-   "jar": "sha256-7Ho56NfX4iMBQRWgISc/ARw8sej7GHy/uQp0521owlw=",
-   "pom": "sha256-sMQVsEzcrx3WpHh1+9rVzw/IOwWvCPKxB7FjGqFFhZ0="
+  "io/netty#netty-codec/4.1.137.Final": {
+   "jar": "sha256-mYe2pmCwprHw15FIXa4zGAs9HGNofABv5tP9Al6eN5g=",
+   "pom": "sha256-bTicq4aDRN/nKZ9aok+C/AosrA5D/SB90XizNMJ2Adg="
   },
-  "io/netty#netty-codec/4.1.135.Final": {
-   "jar": "sha256-clIXEmTbtbuO0453+JZDsx48q8lhROwntogkNdcYph4=",
-   "pom": "sha256-x/uq9/1cQl4MqmAq3EoVS3GJUGKCXWnXl2a75Rp8o70="
+  "io/netty#netty-common/4.1.137.Final": {
+   "jar": "sha256-0xkmsBrcwHr4b14nuBttbBFd8X02boNdH8P1oZJOflI=",
+   "pom": "sha256-FDsYZE+y5TO2YflxE9WOGBDcWv+FSfhn+FZD8mfpZMw="
   },
-  "io/netty#netty-common/4.1.135.Final": {
-   "jar": "sha256-JndcqVggcRQDzwZfouwBNKCgT/VBfGiMAjeu5otVg40=",
-   "pom": "sha256-APj/eo9ZfTQW2BCvLvDOuJvSplN4B4oKFsvZwsYfO+Q="
+  "io/netty#netty-handler-proxy/4.1.137.Final": {
+   "jar": "sha256-hD3hDEzvNMvBpTRAkPG1fbUy++vxQVWYYtpnX2tlbfQ=",
+   "pom": "sha256-CcIhMerpg7/29n8rkmrjJvqjMNGykEnceSzk3tSSVao="
   },
-  "io/netty#netty-handler-proxy/4.1.135.Final": {
-   "jar": "sha256-dWYQEGMKREaPDoXX7Yvnd5wMsTaf6F0weZztxS6e07c=",
-   "pom": "sha256-M+J5g74rs1p99adBH2G6vdsCscNQr4gSxiIwM/ooD8k="
+  "io/netty#netty-handler/4.1.137.Final": {
+   "jar": "sha256-0OTG7kd59Z9qsvtdOI5PVxR8gicBZLN5RXZLub2pakQ=",
+   "pom": "sha256-SvaMELI73FduyDYVswBKVDPD3//s5YkYhuBr3IS8rkg="
   },
-  "io/netty#netty-handler/4.1.135.Final": {
-   "jar": "sha256-JF504EtvTo75iFMVJBLjvxSZzm/PFTKbeYyM42w1N+I=",
-   "pom": "sha256-t0zG6uHhsCQbYtH8WYxYO75QWDrLsEISqana7sAknnI="
+  "io/netty#netty-parent/4.1.137.Final": {
+   "pom": "sha256-J+P3RID9xL/2Rpq56Zg/Sh5C+hWJo34TtewpDiqRPms="
   },
-  "io/netty#netty-parent/4.1.135.Final": {
-   "pom": "sha256-V/uiz0XXFR8AGcEtqX5BRRWpso+vpawzKuQp3GwJAD4="
+  "io/netty#netty-resolver-dns-classes-macos/4.1.137.Final": {
+   "jar": "sha256-ktClQpVEdfVj6lgiHYZIhLpnU8UMHxeYWxBF6ZC/CUw=",
+   "pom": "sha256-I97kiQTS0IJry0q4wIWl+bPIGwD5mh+jS2jieso6mOk="
   },
-  "io/netty#netty-resolver-dns-classes-macos/4.1.135.Final": {
-   "jar": "sha256-SqtJpQfbvkRq0sanWH/mnFEd76bCc84aVZ40WKM3ils=",
-   "pom": "sha256-0esFvOSx0N/8ckZ3AXkeGXP1P4J3H6vuHabZXPRlXkM="
+  "io/netty#netty-resolver-dns-native-macos/4.1.137.Final": {
+   "pom": "sha256-alciAIjBT+VFydGeDFTaUKC1ol0ulLsJezPu24Vt7jI="
   },
-  "io/netty#netty-resolver-dns-native-macos/4.1.135.Final": {
-   "pom": "sha256-qGdhGNiZV00kPeHzT+yVEt0JmvTLKsat7ikWEi6b/wc="
+  "io/netty#netty-resolver-dns-native-macos/4.1.137.Final/osx-x86_64": {
+   "jar": "sha256-vIpWFqsz8OZAvGF07qdwzPyo7Q6Ykf87s65jglW8AG4="
   },
-  "io/netty#netty-resolver-dns-native-macos/4.1.135.Final/osx-x86_64": {
-   "jar": "sha256-DIb6JzF8QXL/8DoMIChuLGLvnWCtePOJqD7eSKW7VM0="
+  "io/netty#netty-resolver-dns/4.1.137.Final": {
+   "jar": "sha256-iY1jymLtaP9GVDxTRPlpQktBfx6NCC/iuwGBuhAUQZQ=",
+   "pom": "sha256-xJAYqvV/xRGHPR85cu8v1guRsliZ5GtWg1+KND0+w+Y="
   },
-  "io/netty#netty-resolver-dns/4.1.135.Final": {
-   "jar": "sha256-yiVYHkzr1VeX7ztNCVO3XfMsGvd/53G5a/qp5wHNt8M=",
-   "pom": "sha256-jHMY8ZHal4t94Ew9NcnPCbwyy6M9mzUB1zKX4BmRCMI="
+  "io/netty#netty-resolver/4.1.137.Final": {
+   "jar": "sha256-tM8q7t2fx8jEObv+V09jz+W4M5Loi7wHyg6EJLfP+VU=",
+   "pom": "sha256-xTRVRmu/yui4aUAgrf/pvPPIBSLEiKNaUY4KiXHB8qo="
   },
-  "io/netty#netty-resolver/4.1.135.Final": {
-   "jar": "sha256-d90DhllltsErnlIb3eyC8DXK6zMVbgnBWCicUJQxhIE=",
-   "pom": "sha256-RMZCOXM1fpFJek9r2jdSQgaKQDud74N6waCT+GbhXPc="
+  "io/netty#netty-tcnative-boringssl-static/2.0.81.Final": {
+   "jar": "sha256-0i3+ROEaq2+cw2yDtiHpuSWoMOFfzi+kBIMHnXSCB6k=",
+   "pom": "sha256-hkj7n8+Zg/InpdXSV66tZ576Eega+8ilWzaChBbIrxo="
   },
-  "io/netty#netty-tcnative-boringssl-static/2.0.78.Final": {
-   "jar": "sha256-DiHt4y3nNjr/wq4bxBLtYShTlXxwgdh8pTICgds/ML8=",
-   "pom": "sha256-JChcO639IBPMDV4LBzbfosc4uHwuqSJeeijDB69x3sU="
+  "io/netty#netty-tcnative-classes/2.0.81.Final": {
+   "jar": "sha256-sxe/9cQf6losLu/rzCXF7khnJsk+WAIAvEyex/wz4fI=",
+   "pom": "sha256-MqCr9s2xXAAD7CQUF+RWHFTXtpLjfbNL2+z61fQIjBk="
   },
-  "io/netty#netty-tcnative-classes/2.0.78.Final": {
-   "jar": "sha256-PKZtjGwPADJC+VTMGCKjJEUQmsJbhYKEC6PY48kvCj4=",
-   "pom": "sha256-BwzvHgp6NJbcwd6Mf8ABtTWt20rBMyFNB6EwT0twL5A="
+  "io/netty#netty-tcnative-parent/2.0.81.Final": {
+   "pom": "sha256-fPkRD8pzkxA5Ae5c22VBJq+if/S4nH3Qzar4rnnpY4Y="
   },
-  "io/netty#netty-tcnative-parent/2.0.78.Final": {
-   "pom": "sha256-Qij4fHnqP0q2f2iQtuhXNL7DwAlxDZvn66uZpkSFkcQ="
+  "io/netty#netty-transport-classes-epoll/4.1.137.Final": {
+   "jar": "sha256-VQSVVLeZ3I5TvyNP/6NuAB97W2XDKZS5vVn8Y1bxxS8=",
+   "pom": "sha256-sQmHkSGgepzvpr6e+bpFxX4jMVMpf23fBijlcSBiyG0="
   },
-  "io/netty#netty-transport-classes-epoll/4.1.135.Final": {
-   "jar": "sha256-nZU3q54VFkyfDcB0iITBSIFKGNeKxt+mXPSz0GBozgE=",
-   "pom": "sha256-+qQk8SHmoJqjbDtYBfpl/h33nW1L6Zvxt8pDLbCUJa0="
+  "io/netty#netty-transport-classes-kqueue/4.1.137.Final": {
+   "jar": "sha256-iNCsIW+ce+aQqdAVd3hXDW9MYfiFhj2h/M7H/K7jVVc=",
+   "pom": "sha256-FsbGLBIfJKRug+A+RD8J9Fx4UZMsSTfmu+5Zegsfdaw="
   },
-  "io/netty#netty-transport-classes-kqueue/4.1.135.Final": {
-   "jar": "sha256-sfLDnZv3r07NHrQLa7ksV0FGBiOqvzUd4Wa+7L0Ggn0=",
-   "pom": "sha256-KUZg1qX9dKFo+TAhn7eZOkBm08K0V3ZyGH/pS5MAG6o="
+  "io/netty#netty-transport-native-epoll/4.1.137.Final": {
+   "pom": "sha256-JyPOzmrxwN4lAPL/A/3V+3JHbUOeOU2050ljLja9fjY="
   },
-  "io/netty#netty-transport-native-epoll/4.1.135.Final": {
-   "pom": "sha256-V3BbVkiiykTCTf8Z7UgkJlVV8Tfn+4+2q4lbNI7LGb8="
+  "io/netty#netty-transport-native-epoll/4.1.137.Final/linux-x86_64": {
+   "jar": "sha256-GF22BT4OlXPTb6TrZWeyYTmvqk2qe/WgaOZhVoMEVCs="
   },
-  "io/netty#netty-transport-native-epoll/4.1.135.Final/linux-x86_64": {
-   "jar": "sha256-GKQAY9ozZM//+BxsIJf7bry0XGImTavM5Fqt5P2sMSU="
+  "io/netty#netty-transport-native-kqueue/4.1.137.Final": {
+   "pom": "sha256-RM6VwxUNvHr/yTQN+XSL7cGiy9XvhbwibG7yarNZZq4="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.135.Final": {
-   "pom": "sha256-u+AVZTiA3AOIHb4/PXMelhfqn4Ac5UIz7xNTFwYYxTM="
+  "io/netty#netty-transport-native-kqueue/4.1.137.Final/osx-x86_64": {
+   "jar": "sha256-KfluTzUN+UZ+XPSeg8C+J6CUpqH238G/Dgvpr4QzNyk="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.135.Final/osx-x86_64": {
-   "jar": "sha256-QS4Q2u9apGR5hDl/pnKKz4jf/Q1MU62R9IbqZJL48I8="
+  "io/netty#netty-transport-native-unix-common/4.1.137.Final": {
+   "jar": "sha256-gFbnY3+ZSPlTMUiUz5latmRxG2bHPEzVtZOuhPCxBIw=",
+   "pom": "sha256-fAuGa/CMGgDHudungQNE+KqiTlSK808ikmgeCky8q/k="
   },
-  "io/netty#netty-transport-native-unix-common/4.1.135.Final": {
-   "jar": "sha256-p4lQdfESYR0WQKWWwmeKKKq5LVaBwcFHVbEJuJmPmV4=",
-   "pom": "sha256-b6Ovt4OL+/mLfSCErih4Zc2HDez2eSnVjHk1fROwbQ4="
-  },
-  "io/netty#netty-transport/4.1.135.Final": {
-   "jar": "sha256-a95zTR7AcxQu7TGx5ozV1o+/JB4GCzfwehZOXssVYxw=",
-   "pom": "sha256-uXVK9JgypuamxkfcTZwOjHeVSg1c3zoVHuEjM/ikkHE="
+  "io/netty#netty-transport/4.1.137.Final": {
+   "jar": "sha256-YlGtwqKSFXI4JzKi2xiNT08iUf1uu0nF1Eu/M9a/sac=",
+   "pom": "sha256-143rzcTl3jRvjqbMrkk8b8CpVgi5ArCiDQ9YYNhkzBw="
   },
   "io/opencensus#opencensus-api/0.31.1": {
    "jar": "sha256-8UdNR/S2sAFVitJ7lS417aXMcUZ4iHf8UpOMbroks4I=",
@@ -2197,10 +2243,6 @@
    "module": "sha256-P2pER1DcqmSrs23UesbzyW6c1A9ioP38l95c4AEzrLw=",
    "pom": "sha256-EjnKotXk2wuTByGlj8nLzRPlKKsz79IpkV8jvqHR0mY="
   },
-  "io/projectreactor#reactor-core/3.7.18": {
-   "module": "sha256-E3tvhkfsp/fi9wBZzAfcnrHwR6y/pkPrlav1EmsJzeE=",
-   "pom": "sha256-H2nFxSACJLIHSH31oWSlX7vplu5eSeEBHUA+UaeWgxA="
-  },
   "io/projectreactor#reactor-core/3.7.19": {
    "jar": "sha256-UDkMFTIMV4eE9g6p1NP3o+/5upDGVn84xszlyfH2n6o=",
    "module": "sha256-ooFyNXJXP1XnEIWxvNNYiKXUyTuzgg4bFpypT3JYg9c=",
@@ -2277,24 +2319,20 @@
    "jar": "sha256-GUPYSuoegm2nJOofMGNj4CaR2xzwQWXTOdl7/I/dENs=",
    "pom": "sha256-sSn5BHWQUlcnTVgojGe7hlxCmbRIng0S3aehOWSexl0="
   },
-  "junit#junit/4.13.2": {
-   "jar": "sha256-jklbY0Rp1k+4rPo0laBly6zIoP/1XOHjEAe+TBbcV9M=",
-   "pom": "sha256-Vptpd+5GA8llwcRsMFj6bpaSkbAWDraWTdCSzYnq3ZQ="
+  "me/sunlan#antlr4-annotations/4.13.2.16": {
+   "jar": "sha256-bBvrrQYJFE8nY8g0PSZjQa/Las8RXhKWCJkBc/3sc04=",
+   "pom": "sha256-LxLEGcPixjQlR24SDYhU/K4sIFh6TfTVzgzh9fanXJ0="
   },
-  "me/sunlan#antlr4-annotations/4.13.2.6": {
-   "jar": "sha256-/A+BWKC2sp3vqygIty7QNFGRE+hUHTSmKcVjSdhv9w8=",
-   "pom": "sha256-vYjzUQoU6z1dq2KxCAhse8V2PmgWTnFsHa2UqEJBwGQ="
+  "me/sunlan#antlr4-master/4.13.2.16": {
+   "pom": "sha256-agStR07yVC7e9brwIFb4AbtUA+2aLXCdbO6b1gU+oOM="
   },
-  "me/sunlan#antlr4-master/4.13.2.6": {
-   "pom": "sha256-i/eMtBUsNfE/iguUKAEaPk+eqdL1nryxufsdQ1sodVY="
+  "me/sunlan#antlr4-runtime/4.13.2.16": {
+   "jar": "sha256-AELCtTHbhEJLIUu9qg+xs48qDkePrUp6z3oF+Cd2OEI=",
+   "pom": "sha256-GCD/zKW/QWIHJEwhlONR68768wOD6sQ9KVKfhoVNZUE="
   },
-  "me/sunlan#antlr4-runtime/4.13.2.6": {
-   "jar": "sha256-HJsTQ4TUoSJsG4odK1uNzbZiOzX3VTNItw+tEii+KqE=",
-   "pom": "sha256-0lJo9t4PkULqUiGbaqVsazQUA+LCJA/6Nb8Oo2TwrLE="
-  },
-  "me/sunlan#antlr4/4.13.2.6": {
-   "jar": "sha256-DdxJNw3hXG9h/Wt5R370tjooZM8s0Uw49jP4OZjzmoI=",
-   "pom": "sha256-G6BKTajloqzwrG7s5N+CKAvNapH0Rwe7C0ucjXP42jI="
+  "me/sunlan#antlr4/4.13.2.16": {
+   "jar": "sha256-R6GlOPcuR/i+CgDwoKKn0vBEeb9pZZB71aWblhFU728=",
+   "pom": "sha256-Y+SNQOieAe4YSrggow8aIX3UKEtvuY35058/j1tu99Q="
   },
   "net/java#jvnet-parent/1": {
    "pom": "sha256-KBRAgRJo5l2eJms8yJgpfiFOBPCXQNA4bO60qJI9Y78="
@@ -2361,8 +2399,8 @@
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
-  "org/apache#apache/7": {
-   "pom": "sha256-E5fOHbQzrcnyI9vwdJbRM2gUSHUfSuKeWPaOePtLbCU="
+  "org/apache#apache/37": {
+   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
   "org/apache/ant#ant-antlr/1.10.15": {
    "jar": "sha256-YZ42FgnURv5qtn0dRbhlbmhkTL18RbvtXCyIFkCNjdU=",
@@ -2430,15 +2468,15 @@
   "org/apache/commons#commons-parent/85": {
    "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
-  "org/apache/groovy#groovy-ant/4.0.31": {
-   "jar": "sha256-kDmVfzPIU1VX6TTNhQahO1VC5ZMsNHCqMwCGWdF/oz0=",
-   "module": "sha256-NxkNUYM4XWqXbR8qWiYTM7wTj+6pYe6HDQXN6Cx3G8E=",
-   "pom": "sha256-LvzgmtS6OYjNIkmeOOgEaJCgxiS7o7YQz9I6/hce1Rw="
+  "org/apache/groovy#groovy-ant/4.0.33": {
+   "jar": "sha256-RFgwc5yWWluZEJOIWcvZ4S1sgNLoFmJ4kyawzyn5Sy8=",
+   "module": "sha256-xJiqEU+1EKf2hByU+XP7FtRYA1fBcKuXj9WuKo5PtXo=",
+   "pom": "sha256-5kMZ8yaZKH4dOcH42jWKandAyKjcVRanxD1gaw+hYpg="
   },
-  "org/apache/groovy#groovy-astbuilder/4.0.31": {
-   "jar": "sha256-UZxWPwwq1K/enUkIVrPLxcT1xlgwFStBN5xGf0j13FA=",
-   "module": "sha256-o8Fmq7zmqjdtsnnV2qBL5EWWVLE5MAnn2Zhp8lD1MME=",
-   "pom": "sha256-Zt5k+P+ucA8l7we+6cM2eg/VSuxM8ciNW003hPOCLQ0="
+  "org/apache/groovy#groovy-astbuilder/4.0.33": {
+   "jar": "sha256-d0VLRfqpq/T8gbxiGUWU4i9xMjLtnB6LCb9KnIMw/Co=",
+   "module": "sha256-ZVwbWUmcflkNvD1kOpSF8tUS40FF8XNf1He8sD487XM=",
+   "pom": "sha256-/iW2CBOQu7nPMvyc9bNz+jkcs4VL/e3N6BojjqiK1ow="
   },
   "org/apache/groovy#groovy-bom/4.0.18": {
    "module": "sha256-a0+3O1GC9TMQVmfYE0b4AY3KmZBxGoZnhoqYL6vxug4=",
@@ -2448,79 +2486,69 @@
    "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
    "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
   },
-  "org/apache/groovy#groovy-bom/4.0.31": {
-   "module": "sha256-tTtEY1VohufF/ixU8mw1vqG0hmUJhIDetVfr0fH/XHM=",
-   "pom": "sha256-1M/IWQeCE841jaj0W5wABASzG2a/atcGXDdi8Bj+fiA="
-  },
-  "org/apache/groovy#groovy-console/4.0.31": {
-   "jar": "sha256-5Hh4lzN1tlelGF53Tzc7EDs+znRHVO/z39t330VlFUY=",
-   "module": "sha256-2sDc54WSxTTFchf9Q/1v668fJhmXgCH9e8yR+eaSBdw=",
-   "pom": "sha256-GmD44Dsp2Wma/yLs3dZ9zLVntm21hWflHIdFBSwYlx8="
-  },
-  "org/apache/groovy#groovy-datetime/4.0.31": {
-   "jar": "sha256-csvDJM1BpIGtOzUnOHBe/Z7hYJPqy3te6x7kSO8GLEE=",
-   "module": "sha256-w6lx26gYafvVcq1cYS+YFvttaGUUK4JdlTdCO4ziHLM=",
-   "pom": "sha256-j67fp6aL5UK81Nc8R2tbR2M2VjKC1rVpMRF7cb4t5Cg="
-  },
-  "org/apache/groovy#groovy-dateutil/4.0.31": {
-   "jar": "sha256-5fDpDSfqVA/tVyFdbPmBmAx/1ZAtU4ECwoCugPIpQJk=",
-   "module": "sha256-+QwitO/O8KdNObQajkvnPm3YrUiffpAnV81TObiM04Y=",
-   "pom": "sha256-C/I4Tc+LKwiTCCl7wyWEhb5xxLtO+9W+aHoc0+x7EUs="
-  },
-  "org/apache/groovy#groovy-docgenerator/4.0.31": {
-   "jar": "sha256-Ymq1CM0giAk/fWPThVlD2FxTnbvvEIcXmLQk4us8wv0=",
-   "module": "sha256-rmvvimT4iGZXuW98dVfjpBCh0VwwPH2WcqYxzqzCmmk=",
-   "pom": "sha256-4vrpeGDJ9c5P6FJWls9cFh/2hnNcrSBpy0VSI6bSVq0="
-  },
-  "org/apache/groovy#groovy-groovydoc/4.0.31": {
-   "jar": "sha256-zRqN8+nK9zaqYeGC6W45uvOw+3m7cNrVj08Hmeo+Bpw=",
-   "module": "sha256-L3N4syQsim2UJY2i0Re3nGQv9JONKbaZwLIGwAhlPMw=",
-   "pom": "sha256-0jbzgHOQvR4vD35gnOm2aZ57xiZgpHVaCqVywRMIOwU="
-  },
-  "org/apache/groovy#groovy-json/4.0.31": {
-   "jar": "sha256-YgCtKCIOYaMhTV8PNW0JLWIIeu0K5lC0E9vIN/g2VTM=",
-   "module": "sha256-j/gmL/r7lFaozxPzeXNTnFI0rahsjgadYh0Hsw9ZwJs=",
-   "pom": "sha256-zcp4pvq7TtEcwZfQRcysk61Tp99xjlzW65sSRt8RYic="
-  },
-  "org/apache/groovy#groovy-nio/4.0.31": {
-   "jar": "sha256-YJxdF0eETbYaZutO5Zuxza9kyonvbtQOL5yi0KkavtY=",
-   "module": "sha256-43FOdVdK7NX1ynK5E2fMJket5qQOWlWiMfZEvHcdgtY=",
-   "pom": "sha256-2vsPd38d8yCaCACQBNZXVi8//Nzn2Xu50Wouyl+wrSo="
-  },
-  "org/apache/groovy#groovy-sql/4.0.31": {
-   "jar": "sha256-yu+Ev7ncjP+PPEH2+kDpBexqZ11oHO3/n45VqBiToSo=",
-   "module": "sha256-KFvc+uZ64t2/nefA1ZSozkxun58nmib4A/VpNg2H0F0=",
-   "pom": "sha256-S3NAmJwNlNMbPqmA8uxldPpP/7a9ttW7wMdp9qXzR1A="
-  },
-  "org/apache/groovy#groovy-swing/4.0.31": {
-   "jar": "sha256-IXhB2mkbOowbAEnNOv2S1wrT8zoLaYADcQ770gcxD/k=",
-   "module": "sha256-gc2+TXIZEx8Uk4n/5f1o2hL2x5XiKA/VnGKSAXsTZkk=",
-   "pom": "sha256-vrOC4vDAD/5BkJZcUItCx9h6IhkpDPZREu1ctRZXKIo="
-  },
-  "org/apache/groovy#groovy-templates/4.0.31": {
-   "jar": "sha256-9gnPLs5IvLsmzYj2cOKtujTgJXP2AXT5cG1lhVy0FEI=",
-   "module": "sha256-jyg/bTm6+fMc+6Qox04H2r40tnHJOAtsBcaSN28vtbg=",
-   "pom": "sha256-f9N8p3zZiJ0cnhaesHJKnTp30XpWMGLsP8f8dv9nVhc="
-  },
-  "org/apache/groovy#groovy-test/4.0.31": {
-   "jar": "sha256-81hS0sXdCqjlG8pG95vBc9Fa0h9CFTXQGnJvM3K4oUs=",
-   "module": "sha256-mr49ojVfBYAg6M6e1bu3zMvZJd5WDB39r9yMBPwSmaA=",
-   "pom": "sha256-+YdxYP3JJpkpnOuVt6FUfGvEDuNqAx5rPIvVZRyq/0U="
-  },
-  "org/apache/groovy#groovy-xml/4.0.31": {
-   "jar": "sha256-xzGckHfjfn987b5nidoHK1rWaYrTioIkK63JB/G/joA=",
-   "module": "sha256-XwPQ+/MG2tPNeuRo9iP224HVhedAJMq8Y2xvHfHybFk=",
-   "pom": "sha256-FdHMnSSRf9/Iawc45fptTpPjgl+d6Yo5wgpFtJkP4qw="
-  },
-  "org/apache/groovy#groovy-yaml/4.0.31": {
-   "jar": "sha256-LZe1c4JCxWNFPLltIRJHGbBMhQxOpUOdiFOG3STPs6g=",
-   "module": "sha256-hap3VAs9GnbWuM/hbwcPa67HiCFPfJSLRmekaUqRQtQ=",
-   "pom": "sha256-tweqOdD8MdRd+JCLTcE0o0n0I63IVwlS/Ik3o0Ermkk="
-  },
-  "org/apache/groovy#groovy/4.0.31": {
-   "jar": "sha256-5amX66Ihh0nmhvP+0nnn7d988bt9pHknAvmvrVf0iXg=",
-   "module": "sha256-JZ14uUikCwHQfbEKodOhonwaGY2po0JdQNY0b2h2voE=",
-   "pom": "sha256-73/I5prussHU7U3xvNtf2C7PrPn9dXS+4PibmYTXS9o="
+  "org/apache/groovy#groovy-bom/4.0.33": {
+   "module": "sha256-qH5EEM5pdk9T4Q/zmbpO2IdbxZhFt2YYHpyC6d38X3U=",
+   "pom": "sha256-wwzDuRhCUb4EPouY7J9vF8ObCSUYPpHHhW6oKxjZ9c4="
+  },
+  "org/apache/groovy#groovy-console/4.0.33": {
+   "jar": "sha256-AoqucUrLP6SDcn46DtNe1CzzEMreJGQ8ygstFccixUk=",
+   "module": "sha256-I1jl0I7qS7Or+E4uHsUht1rnAq6a3JnUUUJCmogGhPw=",
+   "pom": "sha256-sClHsLhHGZJKrrpniQsCsW80pWZpLIB7TFxmEKbkafg="
+  },
+  "org/apache/groovy#groovy-datetime/4.0.33": {
+   "jar": "sha256-7fgPSoSa6n2KWzTV6S/SKL7S+9ClLopYhi+ZX9QusCU=",
+   "module": "sha256-lxmcAK0TRFnIw8UkTxbw2ePwjWGosqexrWboJ/An0Q4=",
+   "pom": "sha256-aR8usHuaYPaZJmRJAhA/srSuY3CkFU60qsdl0HP8nh0="
+  },
+  "org/apache/groovy#groovy-dateutil/4.0.33": {
+   "jar": "sha256-el+tPMCeyobzfmNrDdzu3qEJbFwo5qRyRlgo0t+dbpg=",
+   "module": "sha256-t4SKnPEVm3lsEQl9OAqfHLPCxg/bn+tWDciMW7W0Qb0=",
+   "pom": "sha256-x7qzcb+fhmbWxzi88mhnG0XrwwUWDS0XBSARBSfuEGs="
+  },
+  "org/apache/groovy#groovy-docgenerator/4.0.33": {
+   "jar": "sha256-j2/UExB+B3LiH/k4lm8jhlBS5s/UAmQPN4nLewZIqWA=",
+   "module": "sha256-WUIn+lHZMJL3C+LReskME1iWATGnzNnpxYm4K8o7ZA8=",
+   "pom": "sha256-z9HUf1Z9LYwQR8n6aeWshz0lxXCIdnIExafLiI2VEE4="
+  },
+  "org/apache/groovy#groovy-groovydoc/4.0.33": {
+   "jar": "sha256-6dqeYsPnV+NZTfHc+8+/ncxMBULrv6+bf4n2Hw4x+y0=",
+   "module": "sha256-cM+dYWxHV+u+IG4dt35PIiW54jjp15Y0pi3cLMRfcGw=",
+   "pom": "sha256-3lvsQFpqJY3EiCDNE2vS0pIBQqa8YgkhoFJxFXvmKUU="
+  },
+  "org/apache/groovy#groovy-json/4.0.33": {
+   "jar": "sha256-jOLVB06TDKFsouCvlu/4fkBsydGg/jEH8Bk+1OemlYI=",
+   "module": "sha256-WR3EU2UbCGpDAZhLZMGGebX4+3D8bdTyqyUmPUEZ37Q=",
+   "pom": "sha256-2SqPohD2+3d3ofDxI/6W8min0l0ABmbxiE01IFNbKQA="
+  },
+  "org/apache/groovy#groovy-nio/4.0.33": {
+   "jar": "sha256-hjKo3IOVJH6Z1H6vM+Yi4O5shDLVQnT1sBCIkJNpi+4=",
+   "module": "sha256-Cj0ouzw2TS3YPngScQD6zS3kp75JH49kpY94Ur4p1xY=",
+   "pom": "sha256-BEv+WmHc5ToyAxwe43PvrJZIw+snJypk8sBeDu1NHsU="
+  },
+  "org/apache/groovy#groovy-swing/4.0.33": {
+   "jar": "sha256-odPu2oydyOSYAKkLHRcjVip2WkhVglRLqXLrfQaoSvk=",
+   "module": "sha256-IwtIXDFxdA5gES4kLOaITT2HFZzQQ8/ar6IfNS1QH8Y=",
+   "pom": "sha256-rgIPL+bP7PSwReGtUP7Cshe2m8pUMUcUgBVNEKEdjbU="
+  },
+  "org/apache/groovy#groovy-templates/4.0.33": {
+   "jar": "sha256-/jT0jlJobv/PMP66FY4b+r3khDA6BR+tJZ9mFruo/zE=",
+   "module": "sha256-jq6DNxXgDF1WqvoNO7bdfvy7YkXNPp6l9ndt5Mbp7vE=",
+   "pom": "sha256-WBn230wFNrzXbSiusETlcOaK/z4lRhGMZxWmFUYOkr8="
+  },
+  "org/apache/groovy#groovy-xml/4.0.33": {
+   "jar": "sha256-1ETSKHiGfsaPtpslplcJd2y3uW+ENXJEbnP4/Z2ev6w=",
+   "module": "sha256-vTJuBc+eY9pOUJ7rA2iYib6GlgXrSsVFmXCt71ujIgI=",
+   "pom": "sha256-AesulkI++kclQkA2tXjd+VZHl5Q486kqAX8u0XbOWr0="
+  },
+  "org/apache/groovy#groovy-yaml/4.0.33": {
+   "jar": "sha256-GJLOsiXVeZMR2iG0B/0HRo6xlTb0pgNmzGkmo7hoGCA=",
+   "module": "sha256-LIBmN/+fhaggW16E+Ii3mMh69ApuNymDWhvesCIbjTA=",
+   "pom": "sha256-f9IfQZN3joiwEcYGDNKNDTZuLxlAS4Mp6TWak4yFI0k="
+  },
+  "org/apache/groovy#groovy/4.0.33": {
+   "jar": "sha256-UkCpFRKJEV5NRH1rbUy5rIqfxjdOB5cU3+7/2kIyO+g=",
+   "module": "sha256-tR8KW47PulNNR2EqSapRsnns2scuf3kKjtMTAHDYDcU=",
+   "pom": "sha256-Sgd8yFnLD6urVfhjfneIn+A7JIlpLJ0dolPkNxXCjPg="
   },
   "org/apache/httpcomponents#httpclient/4.5.13": {
    "jar": "sha256-b+kCalZsalABYIzz/DIZZkH2weXhmG0QN8zb1fMe90M=",
@@ -2549,30 +2577,23 @@
    "jar": "sha256-bJs90UKgncRo4jrTmq1vdaDyuFElEERp8CblKkdORk8=",
    "pom": "sha256-PLrYSbNdrP5s7DGtraLGI8AmwyYRQbDSbux+OZxs1/o="
   },
-  "org/apache/httpcomponents/client5#httpclient5-parent/5.6.1": {
-   "pom": "sha256-iwYOagVFpBhk+yYODDi1pYJhz5EdkSnnxuj2EFgR/UQ="
-  },
-  "org/apache/httpcomponents/client5#httpclient5/5.6.1": {
-   "jar": "sha256-Hj2ERMPCd3LkudQqeQ8GszRajs5P0W0AmB8vJGDh53I=",
-   "pom": "sha256-ZNprKVCwkMApt79AOlzQ2cRzBM6Xo8yQurkcYdDYbLw="
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.6.4": {
+   "pom": "sha256-BTBVl+ggj9/MgmkY252tNqQsex3cs2YAjC8Jde0tcZI="
   },
-  "org/apache/httpcomponents/core5#httpcore5-h2/5.4": {
-   "jar": "sha256-Lg9KzhXbLRYJwrBuymAS51gq/kqZrY0VBz9i3Y7bNGA=",
-   "pom": "sha256-GNM9GMNl0Oe/IlndT+uxN3dcBAhm9KQFcUNRuQNii6o="
+  "org/apache/httpcomponents/client5#httpclient5/5.6.4": {
+   "jar": "sha256-ve9fiEEUXNdsTGBf8wG8hA7qDVKSMyt7iSqTMWwNjuE=",
+   "pom": "sha256-28CEQEONXopgAEGpth4knwx9nYa5mOcqmgOQC0xkqkQ="
   },
-  "org/apache/httpcomponents/core5#httpcore5-parent/5.4": {
-   "pom": "sha256-rjcqE/yM3kQTXmHtjdMLf6i30zy8QJQkZ6eUYz+6owY="
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.4.3": {
+   "jar": "sha256-x9twJrji3qORMrBKYGn2Zx4oWDCbIKFG7Fx91u1zoLY=",
+   "pom": "sha256-BagbqwxpX/eaOB5KHfCm9YK6VWstjWC+hMTcipyfUCc="
   },
-  "org/apache/httpcomponents/core5#httpcore5-parent/5.4.2": {
-   "pom": "sha256-2O8EAAVlr/rAGbelXeW7fMgqsEAylShe9J9sjCdFr+s="
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.4.3": {
+   "pom": "sha256-KqDD9ps3nUm2lsxZePvhV3PsyQp7ORBteBDlVNBUd4s="
   },
-  "org/apache/httpcomponents/core5#httpcore5/5.4.2": {
-   "jar": "sha256-fDSiVQbnIHtnSM756RFj7QMIG+6AXO+TDYLh2HYdYvE=",
-   "pom": "sha256-uXBfphsRBQ4ek1YXTm8JMa8m46qeEFLdPJZbzPW5SaU="
-  },
-  "org/apache/ivy#ivy/2.5.3": {
-   "jar": "sha256-lQKqWqvwsUhJJKE+9LXSTxIff5GqtnaPEcydCQbAgDs=",
-   "pom": "sha256-uwX5Ztsh4F0Rq52AFoUB8Tf0SWsx4PwggFQ0E4q2W1M="
+  "org/apache/httpcomponents/core5#httpcore5/5.4.3": {
+   "jar": "sha256-GL+7q7R437Z/Ma6vQow4fzw99lRYLhMJ9wjuHzCGgwo=",
+   "pom": "sha256-pIPvmVmcxf4sYQWpHiqnrEbBw1e1Wb63bHBFMm3L09E="
   },
   "org/apache/logging#logging-parent/11.3.0": {
    "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
@@ -2580,29 +2601,35 @@
   "org/apache/logging/log4j#log4j-bom/2.24.3": {
    "pom": "sha256-sXq38yj0WGt+cfjJT8NaXaK86AcFpdYwBAIsGSiDNVg="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.84": {
-   "jar": "sha256-yH8W7Z5exhvJQVHp82RqxE5QzUSBIc6ENn+kt+x+wbs=",
-   "pom": "sha256-wSge1er48+QFVX56UgXLbzzfdT+E3psagVx16965mSo="
+  "org/apache/opennlp#opennlp-tools/2.5.9": {
+   "jar": "sha256-vC0oCCYHshH98xhcFJbqjhMPof4b6thWItOEh5IAF+I=",
+   "pom": "sha256-OKXHph0FEu3X4KpdVmWW0W9P0KlSY54ghTz9cSCBCc8="
   },
-  "org/bouncycastle#bcprov-ext-jdk18on/1.78.1": {
-   "pom": "sha256-sSNVJiXCmwp9cnoufesfuCWHyJ8hPPCi9ISliDV45e0="
+  "org/apache/opennlp#opennlp/2.5.9": {
+   "pom": "sha256-oF0+On5Vu9MrWUcZpz7jyagYG6FzwptaxuUur2sFVaI="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.78.1": {
-   "pom": "sha256-KJEtE5+e7RQcOUNx++W6b//5HnjxycuDSPlEok0gTtI="
+  "org/bouncycastle#bcpkix-jdk18on/1.85": {
+   "jar": "sha256-yfgrLU6ZxLvfzPaE5SzAbqBqC1Z7/Q0I+cWj9BcFWZY=",
+   "pom": "sha256-mwUrDLhct9i7CVavzHTzHIFPHGfgNJjhynT4/oYR2Vc="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.84": {
-   "jar": "sha256-ZNbFphIfzZJxUt0YLL7Tmv4P2mQalw2bzAycsYWLJzE=",
-   "pom": "sha256-znq7SpG6XSpz/fF6PfR2LjYFoDksx5g+8vGuFs04TMM="
+  "org/bouncycastle#bcprov-jdk18on/1.85": {
+   "jar": "sha256-IK8mv2Bgu4AFzCOJkWgSweDpmNxI0s7XExuJRhtUz/c=",
+   "pom": "sha256-pI6XjWskwYPEgy9cSdccH4QVa5nG+ppBCq+zc6JUvnw="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.84": {
-   "jar": "sha256-s3ThaWNCH7nPsBzCDXrY/S+LgYjj7vDsColl4kX3YZo=",
-   "pom": "sha256-Cwy4GmXuFzfVEoY1Cp5WSJM2uPmQgZj+vQSUJD7qKXg="
+  "org/bouncycastle#bcutil-jdk18on/1.85": {
+   "jar": "sha256-WQ9V7V1oUpI5iYpKXE9zC2439F0c+j++UfhIWr4yxC0=",
+   "pom": "sha256-nxx5oSp8A9eIYOBXUNzEToVeICBcevfP+/KaaUSNheo="
   },
   "org/checkerframework#checker-qual/3.41.0": {
    "jar": "sha256-L58kW/aOQlnWEIlPJAbcH2Nj3GOTAr1WboJy5PRUEXI=",
    "module": "sha256-s4ZywX9FUnayEO00Av+S3OZmdwsajGEMfMNK1UxTLSA=",
    "pom": "sha256-XHOwdwVAhCzwagHSZLu4muXiSGadydqA6GHoIz3UZ1s="
   },
+  "org/checkerframework#checker-qual/3.43.0": {
+   "jar": "sha256-P7wumPBYVMPfFt+auqlVuRsVs+ysM2IyCO1kJGQO8PY=",
+   "module": "sha256-+BYzJyRauGJVMpSMcqkwVIzZfzTWw/6GD6auxaNNebQ=",
+   "pom": "sha256-kxO/U7Pv2KrKJm7qi5bjB5drZcCxZRDMbwIxn7rr7UM="
+  },
   "org/checkerframework#checker-qual/3.49.0": {
    "jar": "sha256-i52aNuqvfA/CZQPIPNl9jJwPnikTzCpukqwmxzXU3L4=",
    "module": "sha256-YA0Z+9XjfemEh8OYBF4UCmUc9brRx5xcl88MyYRMQuQ=",
@@ -2633,6 +2660,17 @@
    "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
    "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
   },
+  "org/commonmark#commonmark-ext-yaml-front-matter/0.28.0": {
+   "jar": "sha256-DDhKMLw+mQxPtlufFTz8pm//SfL82uXATBe2XlKpLy4=",
+   "pom": "sha256-HkPInBBOlQnN2HjqfKHoKjHSeaPvLm3mjxFv1T2vJrc="
+  },
+  "org/commonmark#commonmark-parent/0.28.0": {
+   "pom": "sha256-gjD+W9sdCbZ/Ee2f0SK5uL7VmvgQMeT4Ne+fhpsyebw="
+  },
+  "org/commonmark#commonmark/0.28.0": {
+   "jar": "sha256-+LKOAPl8VoMp7hskls/sXD74ZktWXqCc+JiIlBg7lW0=",
+   "pom": "sha256-laUUYzb0grM/stcwozQMJv54B5wjmPnV/fmy+sX1Se0="
+  },
   "org/conscrypt#conscrypt-openjdk-uber/2.5.2": {
    "jar": "sha256-6vU32Y4DPQ8EUc0bjMdOAte1XsiC2mPIgGDYBrqJw0g=",
    "pom": "sha256-tf1UhzL5MlRdd3iQ65lSIr/oZiMjUb6QgTfjnDxnLYs="
@@ -2659,13 +2697,6 @@
    "jar": "sha256-GE1FHjbh9MtQCezVcHaop7S4bZ7bUJAzxz73zLlvwzo=",
    "pom": "sha256-7QPmQbCTT0tC1ipIvYphoRdR+uoaYC3vxAGH51L5Twc="
   },
-  "org/hamcrest#hamcrest-core/1.3": {
-   "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
-   "pom": "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM="
-  },
-  "org/hamcrest#hamcrest-parent/1.3": {
-   "pom": "sha256-bVNflO+2Y722gsnyelAzU5RogAlkK6epZ3UEvBvkEps="
-  },
   "org/iq80/leveldb#leveldb-api/0.12": {
    "jar": "sha256-OvfzUKuBy6mjXL+HTmTJCG/bxUZGQ/2sAKkIu/b1v+0=",
    "pom": "sha256-u3YgQdQp1fGrIo2Vdueo9KMJOXPYlp9J9Z60Pt4nEnw="
@@ -2702,13 +2733,9 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.1": {
    "pom": "sha256-Vj5Kop+o/gmm4XRtCltRMI98fe3EaNxaDKgQpIWHcDA="
   },
-  "org/jsoup#jsoup/1.15.4": {
-   "jar": "sha256-AGgw0Hl3EECN5VicGNhkNDwO8aOgxgPJyxOMlDtn2aQ=",
-   "pom": "sha256-chKJC3LAuGDgIlhWvnQT5469Ps0+y4Vn3eaqxic9+4k="
-  },
-  "org/jsoup#jsoup/1.21.1": {
-   "jar": "sha256-Q2rfcf6fMm4E/hNM0nhbJh8PS5tgh2rdod47aRlGM5Q=",
-   "pom": "sha256-bfLYvC7Pvb7O3oW2A4ndn3wfyIQbFjHjXJyEcBjFQ7g="
+  "org/jsoup#jsoup/1.23.2": {
+   "jar": "sha256-6djIVoVmgEJ/CW0VbwKkFCiZhckwmY/LUZzlvjm0IAM=",
+   "pom": "sha256-P/KL6v1ITpw0XgdJ1pfSqjHyms5UtdTaToN15tj+GAI="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -2780,25 +2807,6 @@
    "jar": "sha256-x0MwzGuAbIBP0350SHtP5dfCdQxeFfvG76E73uG974A=",
    "pom": "sha256-QFTxhhN+O4SafCPJ6EbNV9ii/jLBfUxivUIFEtdMPT8="
   },
-  "org/ow2#ow2/1.5.1": {
-   "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
-  },
-  "org/ow2/asm#asm-analysis/9.9.1": {
-   "jar": "sha256-YmC//I7ACN0bcTcCx5lOLJTRiKPaW++ehyeKFt9qdSI=",
-   "pom": "sha256-NiF+gtimATTPIQ+A63bdrllVkcYIXKuBa1qhDOmfy6A="
-  },
-  "org/ow2/asm#asm-tree/9.9.1": {
-   "jar": "sha256-DzVVCWtyC4ILusqwtRVYm+4CAL7gmb2hTFYXOK6De6E=",
-   "pom": "sha256-Z/7kRrpRKHEwBzjw+Vb2GlAKhS9oYf9w8KPHvwwPpAU="
-  },
-  "org/ow2/asm#asm-util/9.9.1": {
-   "jar": "sha256-xeu76vaBJq8JS0L6SAD1m8RBOr0C2Vua761yLNJX4gc=",
-   "pom": "sha256-Unlp0IpNdfm9r5y/ODfphpaimJC8AX2V/Kb/gQ8NcEw="
-  },
-  "org/ow2/asm#asm/9.9.1": {
-   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
-   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
-  },
   "org/pf4j#pf4j-parent/3.14.1": {
    "pom": "sha256-fg1Zji5UxChrSIdPivbz4HcxU7vsbuyJoIgNBn9JEmM="
   },
@@ -2814,22 +2822,26 @@
    "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
    "pom": "sha256-VLoj2HotQ4VAyZ74eUoIVvxXOiVrSYZ4KDw8Z+8Yrag="
   },
-  "org/slf4j#jcl-over-slf4j/2.0.17": {
-   "jar": "sha256-r/0GdxWJ6/5FS7ETFaT0ZuyqE1uV8+eTlTTPHS/XBkw=",
-   "pom": "sha256-YaRGiqPB8zyfeSURHybiM5LZ9atx7gy8KHGD/BtSr8U="
+  "org/slf4j#jcl-over-slf4j/2.0.20": {
+   "jar": "sha256-MvlWKKS6pg6opbBSyMtuUdB7D+4+YJJBQHCHT2na9xA=",
+   "pom": "sha256-2EOrLYhxcrKYNJDZk5qJSSMg9mVSdWONap69cbX+9Og="
   },
-  "org/slf4j#jul-to-slf4j/2.0.17": {
-   "jar": "sha256-p6/NI7nP0UdeVclPlDuAjFkiA15+LCpcZaSHpBBrxTg=",
-   "pom": "sha256-OMMwoKtfCT5WK1L7Ya7GMK4cH5FAbjz1R3UEXlzPbAM="
+  "org/slf4j#jul-to-slf4j/2.0.20": {
+   "jar": "sha256-BiJJ0Gd6DggDkSCiKSqNsGTGnQQoK/Viry5UxT/waXY=",
+   "pom": "sha256-m9GBSbWDA7TYQwWdWxNbO1b6DdHCep24iY1GCc0ziic="
   },
-  "org/slf4j#log4j-over-slf4j/2.0.17": {
-   "jar": "sha256-y/MOr5U1ere6v5vhI9qcxwLw/oOyM5K3piWJ1gtYYtE=",
-   "pom": "sha256-35an+cEk2UwP2EfYccg6PgdGpP+4JxphJ2zPBCrhO6I="
+  "org/slf4j#log4j-over-slf4j/2.0.20": {
+   "jar": "sha256-C3Hl3eIKjtMxnhKYkucniiUQjzjUJXiNNF8GDQ6IQrs=",
+   "pom": "sha256-zfdBcW9fRYV1ACAjbDw7A4HoDBqPQ4oxPUMhsZdNgkY="
   },
   "org/slf4j#slf4j-api/2.0.17": {
    "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
    "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
   },
+  "org/slf4j#slf4j-api/2.0.20": {
+   "jar": "sha256-fhRGSZs1lnXYqr5q8t6GuF5yrooqkywLQNDlulcJdDk=",
+   "pom": "sha256-LmJcP1U83dSfhVTOqZJsv3BnOz1oM0ZPDFoC9NkTBZQ="
+  },
   "org/slf4j#slf4j-api/2.0.6": {
    "jar": "sha256-LyqS1BCyaBOdfWO3XtJeIZlc/kEAwZvyNXfP28gHe9o=",
    "pom": "sha256-i06GxT0ng2CPGuohPZBsW6xcBDPgCxkjm7FnZLn6NzY="
@@ -2840,6 +2852,9 @@
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
+  "org/slf4j#slf4j-bom/2.0.20": {
+   "pom": "sha256-NRo9NPCIaUImjvzykXCMSN+tzn8mQ4N+/bSmlU1ObGI="
+  },
   "org/slf4j#slf4j-jdk-platform-logging/2.0.16": {
    "jar": "sha256-u4I0hmamlSWNanqkfxZHBDVfNFKkJmzv3QBuyq36qkU=",
    "pom": "sha256-sRuGhP3f0kiJrWScdnyngwYbFrttg6FcOWRQt+qszXY="
@@ -2850,6 +2865,9 @@
   "org/slf4j#slf4j-parent/2.0.17": {
    "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
+  "org/slf4j#slf4j-parent/2.0.20": {
+   "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
+  },
   "org/slf4j#slf4j-parent/2.0.6": {
    "pom": "sha256-FIJlDL4x5AjB3IkCHLrh0wRK1KAb+PYro2C2qBOhMSQ="
   },
@@ -2883,6 +2901,9 @@
    "jar": "sha256-FGeTFEiggXaWrigFt7iyC/sIJlK/nE767VKJMNxJOJs=",
    "pom": "sha256-6YLq3HiMac8uTeUKn2MrGCwx26UGEoMNNI/EtLqN19Y="
   },
+  "org/yaml#snakeyaml/2.3": {
+   "pom": "sha256-D1omWgYzGwBJ41K+MsoyLeGLF/PU27cGNdQNppLjWC8="
+  },
   "org/yaml#snakeyaml/2.4": {
    "pom": "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY="
   },
@@ -2890,212 +2911,212 @@
    "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
    "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
   },
-  "software/amazon/awssdk#annotations/2.46.8": {
-   "jar": "sha256-JbIQu2qULihWjPH/6+SkEHlbJvG1T9J7hHlJ0Dj5vU4=",
-   "pom": "sha256-F5w3qGxWIyV7HrTcBHK20H9GiUipwOSA2h4km00I24Q="
+  "software/amazon/awssdk#annotations/2.53.1": {
+   "jar": "sha256-6m43rUmijFKN1wxkenF6ivpmKiecvLeZFwhVnaMA+wQ=",
+   "pom": "sha256-uucpt/jV7pWIDvQSgVdBEgzL4hXpmGz08EtN7hVcheQ="
   },
-  "software/amazon/awssdk#apache-client/2.46.8": {
-   "jar": "sha256-FwhWuOCHovA0JYF4/1KyfyJQ3ncc/R2mQzK7nr+KAGI=",
-   "pom": "sha256-Nok2VDeir1cQZl0vM/gu2JAEvzXRZqa7Nw3gIzOuH9k="
+  "software/amazon/awssdk#apache-client/2.53.1": {
+   "jar": "sha256-p81ulvrshAE1VKC22Wu1qTGu8jbv5/ZDA+2kvZmGwDo=",
+   "pom": "sha256-BIJF4FfaZ4MPPzp8uJJyUZT0XwPJKbkFvfzHwV/EnYA="
   },
-  "software/amazon/awssdk#apache5-client/2.46.8": {
-   "jar": "sha256-1MozjH/hWoPv4Rm8gJimlcbK1+JZaVtBX4xNWIS/0SQ=",
-   "pom": "sha256-Q4u13ImxuDx2ImMEsvRldxy7Qz5qpEdJL0NwJekV0Lk="
+  "software/amazon/awssdk#apache5-client/2.53.1": {
+   "jar": "sha256-cTpa+3str4gxQwAPGgtUtHsKHLmkcudOdf5bKYxC0mo=",
+   "pom": "sha256-GR0H+tVBogvbenSJzK9Wkf4+XEwPbU8TOTOcoAIpq4U="
   },
-  "software/amazon/awssdk#arns/2.46.8": {
-   "jar": "sha256-nvg7J7ry39VT0luEhrJ1+79a7IxZoLZd7roCgY1agI0=",
-   "pom": "sha256-dNTOmAZBcFNGCK/8Lgmcvh+nDtvNEoxaJnIVCF7EOaY="
+  "software/amazon/awssdk#arns/2.53.1": {
+   "jar": "sha256-rPoB5dyEsgdrD2jK41cR9NmU/3q3dgFfTlyYG3C7MHU=",
+   "pom": "sha256-tUbjxkb7b3USdWNeFLOgEbBgAlwxNy4qk4x6z392WyM="
   },
-  "software/amazon/awssdk#auth/2.46.8": {
-   "jar": "sha256-zo5ZqyyrNk2GQFSoX+QaE5F0RQbRD3U8E8UawyDhc1s=",
-   "pom": "sha256-/rnv2lJuFDYyhMqbkslOCMeegZpCQvmxHZxLWHi3pWU="
+  "software/amazon/awssdk#auth/2.53.1": {
+   "jar": "sha256-l/BpIj+d2nhn8BnTtlCH8G1yPfFWxF/izyLskhfBG/c=",
+   "pom": "sha256-v+h6ydmXzmFrh++SVF0GUkANkEBafcVRH46uI35jQas="
   },
-  "software/amazon/awssdk#aws-core/2.46.8": {
-   "jar": "sha256-BrSW6EQfxUwCHKOKCsO5imnILr/W2Jpsu5WX81jVV/A=",
-   "pom": "sha256-Vbdp5BWWFYzaiN/drZDj4val+WREt6Lu8Gn3ow8fkn4="
+  "software/amazon/awssdk#aws-core/2.53.1": {
+   "jar": "sha256-lhlBCq4fpJzT1FuKwOT8YEHYuA+oS2yXRODaWpamARA=",
+   "pom": "sha256-JUSyG34501CzMrvWtXY3Yn2SSFaMoPZJJ7IcGEvFoTg="
   },
-  "software/amazon/awssdk#aws-crt-client/2.46.8": {
-   "jar": "sha256-07PYF+OT91QTy2PCDnABf7Sr6bCW9dR3Tys9FOGCj5Q=",
-   "pom": "sha256-fHtHFQprzSiJ9tQhOvri7l7c6fJDGHvUqDjntRcDS3I="
+  "software/amazon/awssdk#aws-crt-client/2.53.1": {
+   "jar": "sha256-IvpBEMvGD16yJfoNwCPw6FtcOYCAP46oXC9upwukhk4=",
+   "pom": "sha256-hvtlRCg6MFAimFsY5z5MBqZOvmLEaU6ZKYzN3qr7Jm8="
   },
-  "software/amazon/awssdk#aws-json-protocol/2.46.8": {
-   "jar": "sha256-cKYQTaTnFo2oGdYPzRJZsYJ30DxsQQ2bJAUHvX00u3E=",
-   "pom": "sha256-GikOqD32YVC1zM1Mlaj7G8/vp3BWbh73nXm8FsmDrgA="
+  "software/amazon/awssdk#aws-json-protocol/2.53.1": {
+   "jar": "sha256-InKE3ABunJEvwnGGxbz0qWvXLLhnfLa4LX9yw3F0VQg=",
+   "pom": "sha256-+TZ04muM11byx4siNK2HyN/xw1mmjcmBjDejzdqgNBg="
   },
-  "software/amazon/awssdk#aws-query-protocol/2.46.8": {
-   "jar": "sha256-cSC/1jKvA+gxQQ4VluC+sAuQSzJzTP5t2zuyWrtH5/Q=",
-   "pom": "sha256-jaafXSlhAknXDHgBYjZb9B843uOBQ5h0pQKlIeIzCtM="
+  "software/amazon/awssdk#aws-query-protocol/2.53.1": {
+   "jar": "sha256-+Ix7rA1gXcE6hd6Tze46ESYV/e4gzvhRrva7fxRyXZA=",
+   "pom": "sha256-4STcQrvThV+a3922OPEgjOS+dIGClsLzerMbtRI2MRU="
   },
   "software/amazon/awssdk#aws-sdk-java-pom/2.31.66": {
    "pom": "sha256-lnhpoZRGpSTZNm16fq456whvbgNaLHV7pN8msAGLFpY="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.46.8": {
-   "pom": "sha256-xr/MpgdjOrXMeGKlEKj57I9Ur38UDm095mnn76sVnyE="
+  "software/amazon/awssdk#aws-sdk-java-pom/2.53.1": {
+   "pom": "sha256-IA5RzLDrT0XrhGkbTij6o0NGR3O/ka/1bANAirfO8LY="
   },
-  "software/amazon/awssdk#aws-xml-protocol/2.46.8": {
-   "jar": "sha256-HPimbF9/QUPgxmG/obVqDzYKu2x0sDNi/LAgCjo2FXA=",
-   "pom": "sha256-T47oCdoo5+MQpO1TwN9MzUaZdpmecSMY4NRy97V8V5A="
+  "software/amazon/awssdk#aws-xml-protocol/2.53.1": {
+   "jar": "sha256-bVRk/zHMVplZDjz/L/uDg5R+GwCtcjTBU9H7f9u+Fg4=",
+   "pom": "sha256-YckIJFMOHf8mVkhHVXWJBuvUuNJdec0jU8nJw4jhq7c="
   },
-  "software/amazon/awssdk#batch/2.46.8": {
-   "jar": "sha256-jW7OPaifdCHknTAsa63xpkRACeRwb9JdbNTPZBIVZUQ=",
-   "pom": "sha256-Rb+IirhgiPN/S1Lvk+TDwFj014MRijvOy4R3Jce2jWg="
+  "software/amazon/awssdk#batch/2.53.1": {
+   "jar": "sha256-9Qy8mu2pdXQ7693kKPR6yajWsub3bl+SMXJc7ATgxFc=",
+   "pom": "sha256-ddJTYxTTTOCMwyd1jfhI5Pgp0xCGl9x+zooA3BnQWZc="
   },
-  "software/amazon/awssdk#bom-internal/2.46.8": {
-   "pom": "sha256-Beaa7UMKxbBoq/qXw9Vl9LlMFqHCrDFRlF4vPTbCeW4="
+  "software/amazon/awssdk#bom-internal/2.53.1": {
+   "pom": "sha256-yzE4qzY49yNpr7IarfhAD4lU+2n9tU8jA3Vnnx7KiZo="
   },
   "software/amazon/awssdk#bom/2.31.66": {
    "pom": "sha256-C+RbP47w4sUWz4KWoUpSY/7PSkLWkpbLhK+maJnzIHA="
   },
-  "software/amazon/awssdk#checksums-spi/2.46.8": {
-   "jar": "sha256-fAMsFrslPs6hFg2l9dPc8BOyJIeNndQP+7tQNLsmD/Y=",
-   "pom": "sha256-NWq47rXzMXNGZXno/G1aKyrw8c/K4S96u7WKrp/xrCs="
+  "software/amazon/awssdk#checksums-spi/2.53.1": {
+   "jar": "sha256-ipPfLcY0ux918VPOXVaoxt3iPa5iV8/vBkjpyT7k4QQ=",
+   "pom": "sha256-H6kohR0cvEtu2K0zWHiWQrO/7gFFzN8Ecpre0x/o/Ms="
   },
-  "software/amazon/awssdk#checksums/2.46.8": {
-   "jar": "sha256-ZKojVY26z6uNhpZqUMD146InvcVfD/4OKHcBu/3zj1Y=",
-   "pom": "sha256-sB3m2xfpxkJG/MOYSnRUko8qzu9Vb/HN2gi21265iq4="
+  "software/amazon/awssdk#checksums/2.53.1": {
+   "jar": "sha256-JTrS6mEU2fTUrqYXCv0GUED+6x3J4T5i6NpgOW6DgCs=",
+   "pom": "sha256-D6jIo0LsTh53T/0O9qAUNf+0PxN802JhMGdfPBn+/kE="
   },
-  "software/amazon/awssdk#cloudwatchlogs/2.46.8": {
-   "jar": "sha256-HD6T+HHL9ecJpkuMEyoI1qMvG9vsOqqYDpLdLMxGw24=",
-   "pom": "sha256-nb61YEL6kyuccKv4jQIxAPx0h3yiB00F2oany8m4Zag="
+  "software/amazon/awssdk#cloudwatchlogs/2.53.1": {
+   "jar": "sha256-kDkk1e3aTB3Hmm1xiWtDC/k6I6mc2eTgjZfXfz4FeY0=",
+   "pom": "sha256-0PbGP1XilSJ4Jqh1PtR2dPwyZYSgXL3uJJoCA1D3+Qo="
   },
-  "software/amazon/awssdk#codecommit/2.46.8": {
-   "jar": "sha256-ct0+NYWyBUOvqNtrRm3HyJ5E1AqYdOXKgCSktbKZ5Nk=",
-   "pom": "sha256-By6nMKLO2JAAgCDhQ0W/jZiTa6uo+MRSCLDLgd7qr5Q="
+  "software/amazon/awssdk#codecommit/2.53.1": {
+   "jar": "sha256-4qoYUF9sQ+7Ga7WIgTahnIES+qAgf9LNRXAeywAPQz4=",
+   "pom": "sha256-1hjVncb+ZtWBMn67mDif3HP8VRbWgxWzssbLzQYvcMo="
   },
-  "software/amazon/awssdk#core/2.46.8": {
-   "pom": "sha256-X7Txn2dzEW9c9Ef5e6DPsDuKn0yCgSI9/LyjBkOCCMw="
+  "software/amazon/awssdk#core/2.53.1": {
+   "pom": "sha256-GFc4tlWqWyUa7fnyqcWfEbIEsD3xMnwH03bmpiqJ0O0="
   },
-  "software/amazon/awssdk#crt-core/2.46.8": {
-   "jar": "sha256-jenz/N3XR5HZqPXmbmn10YZSA6bePsFQQ8Nycz0Zv9w=",
-   "pom": "sha256-ASVFN0pKbesTgc01F0geCdN5F89q5patO1VZkhZ5LdE="
+  "software/amazon/awssdk#crt-core/2.53.1": {
+   "jar": "sha256-L8Ur9TbLoznPUCrspVADIj+am8tqyNfk40v/cw/TLkc=",
+   "pom": "sha256-wI48VI6X62PaJx11aivR+RRY5ahNGQyB30m9RMs9fqs="
   },
-  "software/amazon/awssdk#ec2/2.46.8": {
-   "jar": "sha256-ksYBwJs2LynTlOnRsiXl1awAmP6R/RCbmwDD5wb0ipA=",
-   "pom": "sha256-x2XyDstj4M5zf0iuC2GLemETDOFVrSjYLwWvV4DID84="
+  "software/amazon/awssdk#ec2/2.53.1": {
+   "jar": "sha256-gN+3M0mOYR7WzKv2yM5qeJKIotTlwnaxHsvxHjM2uVQ=",
+   "pom": "sha256-qA1ArKXyuI8SQsS73uJ/hFOm+WO6QLbws0k4iBA4Wp4="
   },
-  "software/amazon/awssdk#ecs/2.46.8": {
-   "jar": "sha256-0CBBB08X3HGnsqZ+RUAYyenaRyoyZbZsfWl71PEeriQ=",
-   "pom": "sha256-Y0OPd/Octasf1VLyLBRWFJkiXvJeaR8JdVawAob2HAE="
+  "software/amazon/awssdk#ecs/2.53.1": {
+   "jar": "sha256-xmXh2/7MlOvLkO2nI8XlGC4ev0d/JpKLfDCUMiNAI/w=",
+   "pom": "sha256-3+gQhg8lFh/6cKZFGG9+zc8PHjovmNAi2xZhlEgzq/Y="
   },
-  "software/amazon/awssdk#endpoints-spi/2.46.8": {
-   "jar": "sha256-i4CJg8QCsGn+nz6RvGFzfo/AHxcVo7g1qlzqeUQZ/AY=",
-   "pom": "sha256-sfQwuZjE6+qSEwCpgRp0LHY59TPzL+qUnioFLns+HOE="
+  "software/amazon/awssdk#endpoints-spi/2.53.1": {
+   "jar": "sha256-QVYNm+Bt2mXcutELz55yjmLq/Z9CmfX5q0PduBHDpCQ=",
+   "pom": "sha256-j5ckyRCMxE3eRnEHapouwPqzGeBR4KOpna4onzC93Io="
   },
-  "software/amazon/awssdk#http-auth-aws-eventstream/2.46.8": {
-   "jar": "sha256-GIw6lNQFj7W0NSNKj36Fyx9LKMqKzg1yQEEkWjQNaDg=",
-   "pom": "sha256-Jg4QxbN57l4oaJJAIccebv6HC3Mz4LvHDssX9SxYZWc="
+  "software/amazon/awssdk#http-auth-aws-eventstream/2.53.1": {
+   "jar": "sha256-Whpq1UE6Y8UFN6DPoClZSVrY+PlIYyDwzQEdssAIho0=",
+   "pom": "sha256-dAYhJvZPZhMAP6H8GF5dTsp3Fg1HKNqa1axPsRTSuv0="
   },
-  "software/amazon/awssdk#http-auth-aws/2.46.8": {
-   "jar": "sha256-7BT6WGRyPskbEoLjdHi0o1dZ0/vRvcYJg4/3xN8gfWQ=",
-   "pom": "sha256-xhDxo4tPQVMStYwAos38sp9Yq8D2J+AODmUgtY0jQ1A="
+  "software/amazon/awssdk#http-auth-aws/2.53.1": {
+   "jar": "sha256-MZn63ZAw7KSt2rJcKUDRPT9XXVjt7BG5Hz9Sk8vNY2M=",
+   "pom": "sha256-E85T9bj4HoF6YLcKEnqrzZMELmKXMHBRgGhSIGD2dKw="
   },
-  "software/amazon/awssdk#http-auth-spi/2.46.8": {
-   "jar": "sha256-iizqovzQ61zWXB200KqkuA0dWIplTLOlvseFLU+ijOg=",
-   "pom": "sha256-SFrFEQap/QDzzTV0IDt62e3MTZSP1V5fOHMuvV1/A7Y="
+  "software/amazon/awssdk#http-auth-spi/2.53.1": {
+   "jar": "sha256-BoHgsQKOkYECoFyz720mhSHr4CuSXvo5QDpIApMFyLQ=",
+   "pom": "sha256-bxSVyMyZe/Fu92tcl4HN9AGzpbsag16jjhWwLdua9ts="
   },
-  "software/amazon/awssdk#http-auth/2.46.8": {
-   "jar": "sha256-LHn27iUOzSL7fTzAzTtV6mCFXHqZ0nDqEoueWmytb1Q=",
-   "pom": "sha256-b7K6FPauzGBRZLUwEC3xJQEgjBN7SRou9g2IL5jtyTg="
+  "software/amazon/awssdk#http-auth/2.53.1": {
+   "jar": "sha256-lNliPwl7A0mvDK0Br1Zr3qsSxF4eLAFSwM7iY7Ld+7M=",
+   "pom": "sha256-zmkcrD38Y3WiqKARtd2ZG4D85I4tcGF/U9UWnxrXicU="
   },
-  "software/amazon/awssdk#http-client-spi/2.46.8": {
-   "jar": "sha256-5CVvFkwQQjT7b2aFaMyKuVHJgwNIDEBmjMgrCEArDs0=",
-   "pom": "sha256-kM+PCMTv9xzpU+cqKK7enJdco7ide1pkm1K1L2ru3no="
+  "software/amazon/awssdk#http-client-spi/2.53.1": {
+   "jar": "sha256-ZxJ6EnPGFJcS8JT6f/A2cFRexxqU23bF0lZgUK+oTPI=",
+   "pom": "sha256-i+jDYVI3L2jQQM6V40435ifq4CKB6Sg5/Af3g8o1tyM="
   },
-  "software/amazon/awssdk#http-clients/2.46.8": {
-   "pom": "sha256-mrtZn+3M+neKUxCSfkTSPnohQk1A27HA1KpQ2F0PIZ4="
+  "software/amazon/awssdk#http-clients/2.53.1": {
+   "pom": "sha256-Nfidnzv98gnhTnq1A8m1b1S/o7z1/x7e1OiXcQwLeYI="
   },
-  "software/amazon/awssdk#iam/2.46.8": {
-   "jar": "sha256-OyZenYt/8m5YZ/JU144dKJPwbv0jI0qLkcboBa8LW1U=",
-   "pom": "sha256-rp7cCaDpDWZTgNuOF9CYlkLhdW2GJRHtaiHDHcJeqQ4="
+  "software/amazon/awssdk#iam/2.53.1": {
+   "jar": "sha256-sVYFiFmEZ7m8Kf3fD0XXcSdbSmkX6Bby7HI4fTyvfoU=",
+   "pom": "sha256-s09Mg+4UBi3d8vp8jzzy9RCQE+7VNCEkHhYoqmngHCU="
   },
-  "software/amazon/awssdk#identity-spi/2.46.8": {
-   "jar": "sha256-M0mfPnOVGTCYAbEvtxSQd8RkCtqraNbB/rQqtmxY14A=",
-   "pom": "sha256-9c+iRvcD595ILgzvqJJbBLChUmKBkTjAdEj9BaM5rX4="
+  "software/amazon/awssdk#identity-spi/2.53.1": {
+   "jar": "sha256-aRA5VFP4/dFxHXyv3bhijqqD3TNKtsEil9e/fkJn56Q=",
+   "pom": "sha256-bp4vGAviwwYOG7xyRGyoOheAinMwvfi5CH3+XW1WlQI="
   },
-  "software/amazon/awssdk#json-utils/2.46.8": {
-   "jar": "sha256-Wby21L6vp0whKUvZ2UPfSRAkPPhgvRn5iSdR5A2VCcY=",
-   "pom": "sha256-K/bTEvSd28pvwTjnPp9t6WUTUdcpto7IsYeemxPZP2A="
+  "software/amazon/awssdk#json-utils/2.53.1": {
+   "jar": "sha256-QGMLE2E/ORREvNIyZVLed2ZxYF7u7C5Pom6pAZmneLo=",
+   "pom": "sha256-PSf0hGAM3vBpI8QTQHTkMMvVtb/ZDKJX15osK2KOVQ8="
   },
-  "software/amazon/awssdk#metrics-spi/2.46.8": {
-   "jar": "sha256-pJLTZz0BJczJrB/G7NZQ67SHFhcM6ndE7SP9tYjQ5nI=",
-   "pom": "sha256-t77CvXuAOBPoJccTSSiH4eCHGHXd8efePx01wg2fjT4="
+  "software/amazon/awssdk#metrics-spi/2.53.1": {
+   "jar": "sha256-C734dJBo02oKB21j/X3IJSmZjIDabUI0Wm7yvPDd2Sg=",
+   "pom": "sha256-xT+NTY97yoO2Hc/oxqpIG4dH7B2Xg+vxWjGny9mNlDI="
   },
-  "software/amazon/awssdk#netty-nio-client/2.46.8": {
-   "jar": "sha256-cGXz3RbxKRR/r+VHLofVTLzYlGsP9Kh9crjx6t3Qh5E=",
-   "pom": "sha256-1ZB0PTfAGgpPssSD1fi6FfiH1lVBqccREQTHX2zGiWI="
+  "software/amazon/awssdk#netty-nio-client/2.53.1": {
+   "jar": "sha256-Ohm/KUqEREcEZgdd1WNn/52lGdn3hdT6AE0sgIgdES4=",
+   "pom": "sha256-MqQEnB7DN7DsihL2PdLrBk/cNUbCbEiF0CA6DB5EbVk="
   },
-  "software/amazon/awssdk#profiles/2.46.8": {
-   "jar": "sha256-vagHhPxHJiyk/TyGPs9OXMgwYwZhaZ4kgjZ9va/SCbk=",
-   "pom": "sha256-kRhzQcHctaFmtN/qTRCR9BjWx1LehPXrlX850tuQweM="
+  "software/amazon/awssdk#profiles/2.53.1": {
+   "jar": "sha256-V0njl9QH8IEw5jFxx/LMoUIgqjs0Ilt4V8USHJiHf9k=",
+   "pom": "sha256-MjEBh9daiyxjowM7PJLtz/xXvDF1UG7tynC22nCaGsw="
   },
-  "software/amazon/awssdk#protocol-core/2.46.8": {
-   "jar": "sha256-A/G3vk2CrfkCCa+6tpWe39udRhROgNNd+EqyRg9wEu4=",
-   "pom": "sha256-HDjXGeN3ecnf+pwPXl266/Vhqbrcf2ZwVcPpUAWWuDg="
+  "software/amazon/awssdk#protocol-core/2.53.1": {
+   "jar": "sha256-6ZwbBkk+P/PZlV6vEieP5psYPIy/TBSm8RsvdjPSE4Q=",
+   "pom": "sha256-R9pFBeWdZS1lnRLXxWFZ+VuOenI44JHb8x8OYh5hihA="
   },
-  "software/amazon/awssdk#protocols/2.46.8": {
-   "pom": "sha256-KU+fPQxr02Xg2Zlrx7m+fPJd0drH/wp/GcZY3vjbYmw="
+  "software/amazon/awssdk#protocols/2.53.1": {
+   "pom": "sha256-76zgCqnlnMjAxZOgmVF3RmrdWImH7saVr63BfdhdB9M="
   },
-  "software/amazon/awssdk#regions/2.46.8": {
-   "jar": "sha256-fV808iOtD3PMKcRxq4dL/tLNGkPFgiRR/6gemMR8Mek=",
-   "pom": "sha256-n009dGB7NIVOqK9kjJ8QT3u18CCU8ryUZoToDMRV/Po="
+  "software/amazon/awssdk#regions/2.53.1": {
+   "jar": "sha256-M8grmKQ+WGvJceOkPWWWTrziLobiblcNvFm0QwaK4mM=",
+   "pom": "sha256-Dei94A07Ir40/PxcGzRi+A0ckgncsnn+vpgtFhbQxgM="
   },
-  "software/amazon/awssdk#retries-spi/2.46.8": {
-   "jar": "sha256-uJchNxHjnulsiWBkg45i3Aa0mmI+dhJfFb1JbRbab8w=",
-   "pom": "sha256-6cVkJr60GW72LQfIeelnbFPkv2sAgW1B+fiTi5kxdNs="
+  "software/amazon/awssdk#retries-spi/2.53.1": {
+   "jar": "sha256-e8uq5ZLfOyFFMMcswkA2GTeb27CaHymHKWGJFWNFLCk=",
+   "pom": "sha256-SNXQgvNwGbhN8qv7te1eQtUMaBwUN8d/FaD6xwP7AHA="
   },
-  "software/amazon/awssdk#retries/2.46.8": {
-   "jar": "sha256-Jz4WnxGZJHk8PBhFJj25A7GoZsrY5q0EeylEzVdUs2U=",
-   "pom": "sha256-DQQsglSeTAh6BUMRftA51hBWBamN4gonD7SD2E0cm3M="
+  "software/amazon/awssdk#retries/2.53.1": {
+   "jar": "sha256-Q2ykGBi0bEQqjquyrEtNkRR6F+CQf+0x1lsTBnLhu0M=",
+   "pom": "sha256-4sgMZ8feMWJJUWoTyIAyQ0aF5Lf0hMAqCPz/8tbcOyM="
   },
-  "software/amazon/awssdk#s3-transfer-manager/2.46.8": {
-   "jar": "sha256-sM1MI7NanyTelJQGw4fxq8g4te+r2qXpr7vve/WF+zE=",
-   "pom": "sha256-VVecC5U8SWNggNiRO3fG7pxI8zieJ4P6jTQ5/powvvw="
+  "software/amazon/awssdk#s3-transfer-manager/2.53.1": {
+   "jar": "sha256-eo3lPMd64AzM7HJ55cG7v+wIP8ksWE+kCcon4DrfMuI=",
+   "pom": "sha256-M37ksyxOHCBoHX6AR5v+G+vu/m+pZpoxjZtumgiS4AY="
   },
-  "software/amazon/awssdk#s3/2.46.8": {
-   "jar": "sha256-YpJc18yoiibCY/8MmubCbX+iIeAru4jLCa8H0qilWe4=",
-   "pom": "sha256-/y8MS3NL6jnkQT1ybAam7YpaGCWurZ3vvuApmkLt/ns="
+  "software/amazon/awssdk#s3/2.53.1": {
+   "jar": "sha256-Uq465iII5VF2/0sz+FopA2Yp9c4p5Z6rAC+H3mI29ow=",
+   "pom": "sha256-hIlsP2x4HVDF77/PC75uHcORs4N0SdJtj+uYbaEP6zo="
   },
-  "software/amazon/awssdk#sdk-core/2.46.8": {
-   "jar": "sha256-YHcjR11emmaESCglhChnkoGX27frdQ9YA3s4WbGfyk8=",
-   "pom": "sha256-4w2lmPVn2slrEwrGqcD/Bi1vyTkO6vPdFS64/sSjXh8="
+  "software/amazon/awssdk#sdk-core/2.53.1": {
+   "jar": "sha256-X9sRX0y++iljAUmr7ZoHbFU6lOhgXUex3B+83VFNMcQ=",
+   "pom": "sha256-O6+jqnEJWvZhowJjM2dh+CV77xOgfSibylAVvMPoX/w="
   },
-  "software/amazon/awssdk#services/2.46.8": {
-   "pom": "sha256-Egc9YtsXua8x3Q15UUEXdpOyV71k9Mg8fnc5pPBQH4I="
+  "software/amazon/awssdk#services/2.53.1": {
+   "pom": "sha256-aWFCdpo7Abwpl1jzdjBy9wTIrxd/8m8Nir1pK3hWugc="
   },
-  "software/amazon/awssdk#ses/2.46.8": {
-   "jar": "sha256-lOqd2T4oxRuHuhrODQx2V92oFYvaqQGGJCAY84NN7Rw=",
-   "pom": "sha256-2Jm0KqqjlR2oxV+XSMXaVAseL0HPRsPkOQFBuy2oU6Y="
+  "software/amazon/awssdk#ses/2.53.1": {
+   "jar": "sha256-ofJjns0i61y04TEKAbntbwk9PqmmolubR7OhTku17NE=",
+   "pom": "sha256-dM8QPccr8xi5KZLXaJ1yQNcbZBtRVFg9ZqAS3uY6z2Q="
   },
-  "software/amazon/awssdk#sso/2.46.8": {
-   "jar": "sha256-SiQeaSL9h1e7LtJ0yqdxeyuXizh7uJ+k2/Q77mOPFo4=",
-   "pom": "sha256-4v7S5RTgXbM/LNy5zEoFENTo5j8DpZv2NPN04m97vz8="
+  "software/amazon/awssdk#sso/2.53.1": {
+   "jar": "sha256-CYHI8RocEgELdfNVErlGbbKrDbdG++5SfBP4a4NkpAQ=",
+   "pom": "sha256-v+fgn+/wZ92yDu2/t2ljc9fJg+b69WLNu91aLwv4YHc="
   },
-  "software/amazon/awssdk#ssooidc/2.46.8": {
-   "jar": "sha256-SG+OtfmGNkRusmOvaDqQ3BvInWZM6Xmi0Gvir+V6jfg=",
-   "pom": "sha256-6QuwvhxxQPTunjU9Xn4NwBzykMBvdmJh+kUXmcVodHs="
+  "software/amazon/awssdk#ssooidc/2.53.1": {
+   "jar": "sha256-EyFcQJy6cJwmdDXHEukbVge4WPyMLjDHaDfbfnUK1NQ=",
+   "pom": "sha256-4WxmagAydrDA7WLIV5NGJHaPYrXNtBh+Z6sRfYj+3oI="
   },
-  "software/amazon/awssdk#sts/2.46.8": {
-   "jar": "sha256-ap7cF+YaUsMgEx2yJ1ivhbx4VucRfOmXiaKhI6vsU/w=",
-   "pom": "sha256-N1R7wNX1X1w4zBgABo2/f71hJ2fxaUO+76tX4ke5E78="
+  "software/amazon/awssdk#sts/2.53.1": {
+   "jar": "sha256-OIwtiXG2o9oStrZ3dI5JoB4DVlwgSsH/pVgl++JjDIc=",
+   "pom": "sha256-ZFRf/nWJGwqVCSjf+dETkxJDaTvZ43+oqz4OZle03B8="
   },
-  "software/amazon/awssdk#third-party-jackson-core/2.46.8": {
-   "jar": "sha256-i7a0jp1HUvnoRjLtZUFP1aJUMXyHIt1Knb7vssaruYY=",
-   "pom": "sha256-qTOkOf+K2GC1WBPUUBkqiYbLkJf0rjoBdBjtNrqPfVw="
+  "software/amazon/awssdk#third-party-jackson-core/2.53.1": {
+   "jar": "sha256-fd/zYNyzM5ZNUySOiPLNjNv1prxfqT5a/Pfl2eNguH8=",
+   "pom": "sha256-Gt/+tlKNinMfzuqlQNqI7D3FbceLo4aWezuDQ9lLI4k="
   },
-  "software/amazon/awssdk#third-party/2.46.8": {
-   "pom": "sha256-epuZQf/R0lf/gPrVioj0vdfyE5xN8Wpoz+JNrySE/sA="
+  "software/amazon/awssdk#third-party/2.53.1": {
+   "pom": "sha256-X42GgAKgQ3vSZtT9xXlnTy7k3vhB/P2MyQCox5Ifgyg="
   },
-  "software/amazon/awssdk#utils-lite/2.46.8": {
-   "jar": "sha256-7/WakCSV29rteN/UVKiqEKsJQT8WoSWdfRiy/MnBv74=",
-   "pom": "sha256-P9KtktqN4//BdzaxlhsYPI74oWKBSa0aDrAz1wTuWWM="
+  "software/amazon/awssdk#utils-lite/2.53.1": {
+   "jar": "sha256-oPR7XOz3r9wqpxlAcLhSd8pzPhfZHgxO0WpsVp6OtBc=",
+   "pom": "sha256-QmSRgEcDs34x9cCW4ySHuzFLZ9Cy2dhsgyrk+5grxmU="
   },
-  "software/amazon/awssdk#utils/2.46.8": {
-   "jar": "sha256-xbS2kCn4x7vODZ7ZA48KZAe3sLqwowpiY3n3tTlu9kM=",
-   "pom": "sha256-Ctg0eFtYzQgLIkZ8aXZzzdr4VIB34FVrpj5CMtmmU3M="
+  "software/amazon/awssdk#utils/2.53.1": {
+   "jar": "sha256-gYylme7MnIP4JKHxYZtpByCftw8CkqiMzpISFUR+iQw=",
+   "pom": "sha256-lHbebAm3vRo6APQ4spmx7MZC7jzKt1u5ZurIoaRELsE="
   },
-  "software/amazon/awssdk/crt#aws-crt/0.46.1": {
-   "jar": "sha256-zucqb6YfLDjHs0G5ABjtPQsqn6FHKGUXbfGH2sdUepM=",
-   "pom": "sha256-XKGphaAy8NFOKt+oj0C1A/iL7kYkmcr9rW2r52Z/WIY="
+  "software/amazon/awssdk/crt#aws-crt/0.48.4": {
+   "jar": "sha256-H0gns3Q9BkYBIiuqjJJUk9gqGeOOV+WVkS8wzaNvYgA=",
+   "pom": "sha256-r7DJnYkz9vy/4GGQPTDIa3Yc84ppNd3QX/AuM6clejM="
   },
   "software/amazon/eventstream#eventstream/1.0.1": {
    "jar": "sha256-DDfY5pYRfwLDAhkbgRCw0Osg+kEvzjTDomnsc8Fs6CI=",
@@ -3108,10 +3129,10 @@
    "module": "sha256-G1cmvYT3TjYoefFBOG9aRgDrvkW8FcXbRMG0EBJv5kM=",
    "pom": "sha256-y8UAkK5QaeHPDN1D81n7peWgdJnL9jJ7i8VBL8IqVrM="
   },
-  "releases/io/seqera#lib-httpx/2.3.0": {
-   "jar": "sha256-gGUxgn1m/xXFAKDbpPgEQU/E9GdECkGk3AOIC0QN/2s=",
-   "module": "sha256-UfONWzVJ5O9/wzDuDC5lG5e0hlMWSyNSKKKvWGmhA1c=",
-   "pom": "sha256-kp3zQNQB75G9XTfJ4YM82HfhUbiOnbBgp/FtHldCYY0="
+  "releases/io/seqera#lib-httpx/2.7.1": {
+   "jar": "sha256-pxjIfJwZmve/Vi+dO+x9LpCp1uWGDpODRj0HkJrq3f0=",
+   "module": "sha256-P0N3rzpaUJgORgG63SrXITAf2J2Uy4MQ4liv32NwXyE=",
+   "pom": "sha256-JSjtdzaSTyfY9FDKkM+dcJ7aAlL3kwwOfQXsh8lVOgA="
   },
   "releases/io/seqera#lib-lang/1.1.0": {
    "jar": "sha256-16lgFS7/libAHnSDvvKYupGuDxKZPy125YIWCY9BEdI=",
@@ -3128,10 +3149,6 @@
    "module": "sha256-cXaxHvvucS5I7WFbGBOrAaXz2FHcr9ujtxzkSd7B4gM=",
    "pom": "sha256-AeBHRPLZbSSx2z8jHKQ1jQRMgPjLYwnFAAgycBICo3E="
   },
-  "releases/io/seqera#lib-retry/2.0.0": {
-   "module": "sha256-/CBYeLHQ3g2HEvvw0qQrLPxNsGwgBOjkHeqPU3nYAoc=",
-   "pom": "sha256-oWpIkVDCR8ropmv6N6DTZVvnLCXba5Jvrj6NC5xFdr0="
-  },
   "releases/io/seqera#lib-retry/2.1.0": {
    "jar": "sha256-rKFkzYa8s64zp1Yaw8yY7Nn6AgTgzBKu3scwk7CLIeo=",
    "module": "sha256-yaQ7TyfZ/egklUC3GldS0dDzSEQDa3iVZgOFmboDRXk=",
@@ -3162,30 +3179,35 @@
    "module": "sha256-1UOM6CrRnBUS9TBNzvOF6BN0CNQxTLwrz0UlCHh4qSg=",
    "pom": "sha256-cuYyaQgZKNkfT205ooyAHiqOy10G3o1yK4LrUwFUnDA="
   },
+  "releases/io/seqera#lib-util-net/0.2.0": {
+   "jar": "sha256-qTWorw3U4fxxnOb7kTSRuvM8fF4UldmakGImhRMFJik=",
+   "module": "sha256-oPPu6fBJVQsg11HPQtYme9Qm/wPsAGFioS6IW7//Wko=",
+   "pom": "sha256-aO0jZMkx0p1L+MIQCrnKOwu5fYZE+BkGZ7djN3ChzTI="
+  },
   "releases/io/seqera#lib-util-string/1.0.0": {
    "jar": "sha256-UK/DZsoZ7YbbF/YJguYtNYifadrCe7ZYuN0oM/IeloE=",
    "module": "sha256-aouYn9PCK4QV+7oanJ8nxcliMPCYAHyLwq+Yn3f8RoM=",
    "pom": "sha256-R5TYAccEmlmHc8scxqJMEkjAE4yDpK4WmrFduWzIFkw="
   },
-  "releases/io/seqera#npr-api/0.22.0": {
-   "jar": "sha256-LW3ujH54DcaW43KrQxGCAJTThEyyYkEALrDiRU5B/2g=",
-   "module": "sha256-lD6L88lWJcSmlDGPt8GnHWHosnwW7u/8+wGHnMEorXo=",
-   "pom": "sha256-p3NTwIh8HlAjdaN3pCuMWNWOJyFmMFpONJk7FqYktQQ="
-  },
-  "releases/io/seqera#npr-client/0.22.0": {
-   "jar": "sha256-coicDV/9qgliIsDZCDlVQIgDfy3luIcNqGVjtpATQEU=",
-   "module": "sha256-UgLbXzhFstvAYn+6w3tMGRTQRFpsqqMNLAXtRnF82wk=",
-   "pom": "sha256-8R6f7E5oyteLG5YFAuMuwlOqJOsrT58LNbllrFwpkPE="
-  },
-  "releases/io/seqera#sched-api/0.71.0": {
-   "jar": "sha256-ax1LYsllZk1ZvlmDLxjzGgWZU4qnCzdH49TGh6iO8uI=",
-   "module": "sha256-rniekJ3AyE2K5NAQ3Fa6tEZMw8I6ngkOTs4r+YOcR0g=",
-   "pom": "sha256-hrhNw1lw1UDYbXgvtxEMw1LkG/RO8A80OZcZjeKFFZc="
-  },
-  "releases/io/seqera#sched-client/0.71.0": {
-   "jar": "sha256-0m0pJHQ48L/NluuVJ72FvnsvqrWPFupSTPTNCoWnIcw=",
-   "module": "sha256-i0FgnHqHDaXSieUwy05jM8w3M+yygNFf/TeXOQc82bU=",
-   "pom": "sha256-7il6yA9sE7EzvxhooRtrxbyRwsxndO62E94p6xHkVIY="
+  "releases/io/seqera#npr-api/0.27.0": {
+   "jar": "sha256-6luw9Haj90RhPu1LX8s1VJ/XpVSu9EAsRL8XcNCYrv4=",
+   "module": "sha256-IptfoLsYRRCNB+xb5DQXQ8lnN/xmMUQR6a8tRUx95c0=",
+   "pom": "sha256-5Y3ECQnzYEF/hQvaDA2MKtHcKZ8P4+WRWYYFib7AwRI="
+  },
+  "releases/io/seqera#npr-client/0.27.0": {
+   "jar": "sha256-oQagqWaNmZb8PqQoOjcGsn1+az3c8NUfowCe7Xg5czE=",
+   "module": "sha256-iSinUqWuCfBOppWJd8oF4nmsZHA3DMWSJGyCyOsN8jU=",
+   "pom": "sha256-1sjYiyj0qDCM033YKg0gdi86EIXEtCD5h22UpDL6eCs="
+  },
+  "releases/io/seqera#sched-api/0.100.0": {
+   "jar": "sha256-P1kLDP1okCx8VKvpVlaktapDdKB0Lcgn2aOf9atOvUs=",
+   "module": "sha256-pj1lxUjePUSRbG2/Qr1W6ZOMFUwokRG5VKzQIdKyvjM=",
+   "pom": "sha256-LQu0H6XizaUewQb3v7uozqKosUlTBaYIfPQjjAPHSCA="
+  },
+  "releases/io/seqera#sched-client/0.100.0": {
+   "jar": "sha256-BlBWetQUxtQlkLs1lrlPUJXjr7GaFDdG3bRtCm3kyiI=",
+   "module": "sha256-wcW+/o2pMHMkMuvng/6ybrhS8GOR/X3LWuryFhkADpU=",
+   "pom": "sha256-oy7RqPl/gCa8a14WqcAMMkXuLL6BVaFDf7+AhcVw8+U="
   },
   "releases/io/seqera#wave-api/1.31.1": {
    "jar": "sha256-zzozc4pUXpNNCLMHUsbtqVSehp6lBrlo6EJXyACeQ/A=",
diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index 8c3cda8bc329..71a5372ec37f 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   openjdk,
-  gradle_8,
+  gradle_9,
   wget,
   which,
   gnused,
@@ -15,12 +15,11 @@
   nixosTests,
 }:
 let
-  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
-  gradle = gradle_8;
+  gradle = gradle_9;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextflow";
-  version = "26.04.6";
+  version = "26.10.0";
 
   __structuredAttrs = true;
 
@@ -31,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextflow-io";
     repo = "nextflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lBlTQb6/6+C5EyEXAUKaR+RieBZe3RKAeG15AEg5Tyg=";
+    hash = "sha256-llpZJ2XsSuGjEeVW0M/dZBqGkEI4tQT0wDAJWwJrfss=";
   };
 
   buildInputs = [
@@ -63,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
                 launcher = launcher.replaceFirst(\"/nix/store/.*/bin/bash\", \"/bin/bash\")" \
       --replace-fail "binding.trace_cmd = getTraceCommand(interpreter)" \
         "binding.trace_cmd = containerBuilder != null ? getTraceCommand(interpreter).replaceFirst(\"/nix/store/.*/bin/bash\", \"/bin/bash\") : getTraceCommand(interpreter)"
+
+    # Also need to prevent foojay from trying to download OpenJDK:
+    substituteInPlace settings.gradle \
+      --replace-fail 'id("org.gradle.toolchains.foojay-resolver-convention") version "1.0.0"' ""
   '';
 
   mitmCache = gradle.fetchDeps {
@@ -76,8 +79,15 @@ stdenv.mkDerivation (finalAttrs: {
   # one.
   # See https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1747749061
   gradleUpdateTask = "pack";
-  # The installer attempts to copy a final JAR to $HOME/.nextflow/...
-  gradleFlags = [ "-Duser.home=\$TMPDIR" ];
+
+  gradleFlags = [
+    # The installer attempts to copy a final JAR to $HOME/.nextflow/...
+    "-Duser.home=\$TMPDIR"
+
+    # nf-* dependencies will fail to compile unless they can find OpenJDK:
+    "-Dorg.gradle.java.home=${openjdk}"
+  ];
+
   preBuild = ''
     # See Makefile (`make pack`)
     export BUILD_PACK=1
