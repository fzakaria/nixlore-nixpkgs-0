From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaiasky: 3.7.1 -> 3.8.0
Date: Sat, 26 Sep 2026 03:42:05 +0000
Message-ID: <567048.patch.9572df7e1201@nixpkgs.nixlore.dev>
In-Reply-To: <567048@nixpkgs.nixlore.dev>
References: <567048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567048/commits/9572df7e1201af4aeea4395b4ec83debba74a4e9
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/gaiasky/gaiasky/src/tag/3.8.0/CHANGELOG.md
---
 pkgs/by-name/ga/gaiasky/deps.json   | 275 ++++++++++++++++------------
 pkgs/by-name/ga/gaiasky/package.nix |  10 +-
 2 files changed, 159 insertions(+), 126 deletions(-)

diff --git a/pkgs/by-name/ga/gaiasky/deps.json b/pkgs/by-name/ga/gaiasky/deps.json
index 12093fac0c09..b83834856b3d 100644
--- a/pkgs/by-name/ga/gaiasky/deps.json
+++ b/pkgs/by-name/ga/gaiasky/deps.json
@@ -39,59 +39,67 @@
    "jar": "sha256-rWYs2Phggwg9JTFUz2s8iqbVwyZqAdtzC7wVPzgd7AY=",
    "pom": "sha256-CFY3K/mrzzG5nEJyvdKVSk/VNREmZoEjU2BXypnIbrk="
   },
-  "com/badlogicgames/gdx#gdx-backend-headless/1.14.0": {
-   "jar": "sha256-SGB+tPWO6Qv71k7R7pVEFdSjpBgeztGBJ8hvzEctReA=",
-   "module": "sha256-SEk2JSR0I+p4QeM8k+ErfA431tSNtp2IakKWtV4CoRU=",
-   "pom": "sha256-yr3W7B8wZORINnp0/fSnHeBlEUxXYZjPYNJyPU9adZY="
-  },
-  "com/badlogicgames/gdx#gdx-backend-lwjgl/1.14.0": {
-   "jar": "sha256-/nw64TfZPXE/wc8ANpufAr6L8UUDZsA5o72xRGHIhw0=",
-   "module": "sha256-xo30ns0TsOBARrW6qDU7PVUpn4Fplr7ibZzYIs4Levc=",
-   "pom": "sha256-SW7lWkTcwyR/IN2al9JrUj1R2OukznTGmD4TYc26qcs="
-  },
-  "com/badlogicgames/gdx#gdx-backend-lwjgl3/1.14.0": {
-   "jar": "sha256-3pV68nyhyv+3eO2hqNMbmDXcc/AEcB0WduyjOWMHICA=",
-   "module": "sha256-GJYW7PSrxbXLJMt1Xwc+IsogkUv4ojCdFdJ/fnpoyOU=",
-   "pom": "sha256-S+xaAWtXxkg0Rruzr4XV0V9f4gedhSpnTcVLMOWd9pY="
-  },
-  "com/badlogicgames/gdx#gdx-freetype/1.14.0": {
-   "jar": "sha256-Pr/nUymeEYNLyIzzxMDCzIucJDWsA+VgsKh2QlZYK7Q=",
-   "module": "sha256-fUf8X7lgc5I5ddUqrgMuACcJ144JKU/wOK6K3R7W44A=",
-   "pom": "sha256-Rtq9qlQ6ZRDgUGOMNmphRdkGkbIaBiEf+rSbICMyQiw="
+  "com/badlogicgames/gdx#gdx-backend-headless/1.14.2": {
+   "jar": "sha256-DlA/mSrY0QxK0Z/jNq8DuEk6iXO6e6kEj4dfY4dkzB4=",
+   "module": "sha256-n+MAJxV+Cqsfoc3QRq/WWY46HoAgt+3m+9cow/H3WoM=",
+   "pom": "sha256-Z1MOAGqiApXR4ND/x07hGiQAnOuuzY2lYKHs8FmHyII="
+  },
+  "com/badlogicgames/gdx#gdx-backend-lwjgl/1.14.2": {
+   "jar": "sha256-4hIDVhP9zXX3NSSWiLQrYaps3A6Nly60xm5QyX/VHBc=",
+   "module": "sha256-nnn0Ic06QA1QJ3x958VgInPTEuKccq23dMCokQIjqNE=",
+   "pom": "sha256-+uKgdI6fFMssKzIK/pzPmfee1ytp0REgbt5YiidfxVI="
+  },
+  "com/badlogicgames/gdx#gdx-backend-lwjgl3/1.14.2": {
+   "jar": "sha256-hqBGZVIXiCNyOBsoVyjhSxfiAgq7xjvwGYR7brIc9Wo=",
+   "module": "sha256-c+xsjgrYLh70G+4iGK0FRfYlxVYw8DEZ/TMulL7ZvUA=",
+   "pom": "sha256-ixiNa2dIqx0g9Mmn7fKK9xnSsOUGi9KdHj2hphiWJjo="
+  },
+  "com/badlogicgames/gdx#gdx-freetype-platform/1.14.2": {
+   "pom": "sha256-0EPtX4YpJmFOFUTk+U3YdQbC0dy7kluIInKNDh+ALR8="
+  },
+  "com/badlogicgames/gdx#gdx-freetype-platform/1.14.2/natives-desktop": {
+   "jar": "sha256-kxY9sCpBY4tJsOJ8G+a87/xLtB0b/X8aUDg5ngE6/sg="
+  },
+  "com/badlogicgames/gdx#gdx-freetype/1.14.2": {
+   "jar": "sha256-sEb6WcriUnwY8LMIsxfV8ehVY6kYMt+2lGKhErAVbRE=",
+   "module": "sha256-+ExYrUao3nXhED8+lH2ob1uJeAhcSs7ObzICLlF0Tac=",
+   "pom": "sha256-fwT4kszhUsO2FrR680s7wXaZvZS6QCNd7O3vRnkamjw="
   },
   "com/badlogicgames/gdx#gdx-jnigen-loader/2.5.2": {
    "jar": "sha256-34HyPP1nhcUtNeEI7qo5MPVZ1NJ3CmEC51ynv6b58no=",
    "module": "sha256-jwtii5G9Ez24XxUuFZMprPf0tmeDvR32AcNZfcJRIiQ=",
    "pom": "sha256-i0dgu2bbPz+ZuEBj7z6ZDWOhzZx81XSlatf07kvRdoc="
   },
-  "com/badlogicgames/gdx#gdx-platform/1.14.0": {
-   "pom": "sha256-2Ps74A82eRr6thqFkeVCr7qkkQEHoFdUnMlwBu2NoRs="
+  "com/badlogicgames/gdx#gdx-platform/1.14.2": {
+   "pom": "sha256-BDXFm8ZMLEABFX7vQG2mv8uoQRVcC4dUnGZZWZWdbGs="
   },
-  "com/badlogicgames/gdx#gdx-platform/1.14.0/natives-desktop": {
-   "jar": "sha256-qKjJzM9endUYJWs8315raJpdaWoU4EYK9bDLxR218vE="
+  "com/badlogicgames/gdx#gdx-platform/1.14.2/natives-desktop": {
+   "jar": "sha256-9IR5gdJ8ZSSjD1ZlA27IwR9IyO2nYQu2P3Qt6V/+GXA="
   },
-  "com/badlogicgames/gdx#gdx-tools/1.14.0": {
-   "jar": "sha256-mFojYX283g1etx+inPrqxhIyKNuO3d7a1dtbrj7zCdk=",
-   "module": "sha256-WaTmiYUVjiaNYnc1UGg1uUHGArjMjss2qOsTAh3D+kI=",
-   "pom": "sha256-ekR09L0ek+WK/Dm4QDs8ZptSItbq3E88ZrD1Q8TmG8Q="
+  "com/badlogicgames/gdx#gdx-tools/1.14.2": {
+   "jar": "sha256-tHWTpaUynX23ucIY/EX3RMvLei0lbbo2LEBUbTuZBa8=",
+   "module": "sha256-wdviNojxt5clXfsO7LrtqHw6ttjNgAXdocitfxhb2no=",
+   "pom": "sha256-13bh2GKo7GU4U3H4ZN88rzNpNT5CwnZlVD6FrWQa6kE="
   },
-  "com/badlogicgames/gdx#gdx/1.14.0": {
-   "jar": "sha256-owWJXpFfxfWUg95dOZokoMpi/hFQFf/oIQw249ZPgSY=",
-   "module": "sha256-xJCoyufsdrraEiLaEyJl5fqyyyzc3q51IXrIhkmUWyU=",
-   "pom": "sha256-CiUFNinRwfRgZMN7orOC0MRmQstKTssVF3jbNXEKmgw="
+  "com/badlogicgames/gdx#gdx/1.14.2": {
+   "jar": "sha256-qDVxC7E1wsaHcjuUdNViD4FYr5CpbgfOSS9hadfu6Mw=",
+   "module": "sha256-7ZKQkmWEPQejYNAiX6K2RTPbP+iNAdo9C79BW3wg5rs=",
+   "pom": "sha256-wJxlxFGjaAsE24B1lEY2U1scy0wxiUHoIzhmsoKvFfA="
   },
-  "com/badlogicgames/gdx-controllers#gdx-controllers-core/2.2.3": {
-   "jar": "sha256-mONKsUmJoPsqyIG6IaxNEqbOTeQoPzmypPFlumEqOlA=",
-   "pom": "sha256-UFwJ02ifZMr31qLz/PeKizwEFLIuRH4BlTHJDBCqmGU="
+  "com/badlogicgames/gdx-controllers#gdx-controllers-core/2.2.4": {
+   "jar": "sha256-BNpnYnsaNkbvjyFMkdKWdCp8BVl9vCFnqqsJy9zHdHA=",
+   "module": "sha256-dxOP5TsOdeRf4dOROsublicWFxCuVPJUR0sizmp6pIA=",
+   "pom": "sha256-k7HO3nAet8GNZfFei7eds5zzGk6u5pMceIl84NgOMlQ="
   },
-  "com/badlogicgames/gdx-controllers#gdx-controllers-desktop/2.2.3": {
-   "jar": "sha256-UkirjqKl+0SixFdVEQLsNAP/JYm6hKImCti8cv6X6oM=",
-   "pom": "sha256-yc9KDEo6Bu+vBLORaza3fL3F71YdCpy6GhdiPxH8Tt8="
+  "com/badlogicgames/gdx-controllers#gdx-controllers-desktop/2.2.4": {
+   "jar": "sha256-jjkOWcYhHtI+Cm/UAYzvo3+LmGXe5pmVaZBTSWuAHWw=",
+   "module": "sha256-zhrDRlPnkWGq8Nycm+vdDb1zQW0pHSz8ljavonod9mU=",
+   "pom": "sha256-2pO01ZTa8EMd+Q7bPPEOHjpGnCgCDHZb5P+fYKD6bTY="
   },
-  "com/badlogicgames/jamepad#jamepad/2.0.20.0": {
-   "jar": "sha256-6fFqB9SpRCSs0DiOw6P+TsZLfhiWxlgUwv9rRisTs2Y=",
-   "module": "sha256-vXFX36GUJsdj2VgYbnHR3+lKnBRgBeEI9pwUameDrmY=",
-   "pom": "sha256-+gwaoDndosNqw/VslH3vLEOptLnkbCPhrqddHQaZ3eQ="
+  "com/badlogicgames/jamepad#jamepad/2.26.5.0": {
+   "jar": "sha256-sO+RC6Uxyt/gQYSWow2Hy6xGAhsGJUf1tZR+A1Q1cRo=",
+   "module": "sha256-KGmFPVwJdU2vuY9u6veZLc2Q6K3uFxL/bgjmUgBKflA=",
+   "pom": "sha256-Up7mQ8lbw+6SfuSnRqwFaOQSnbb5dscD82IjN9/6Inc="
   },
   "com/badlogicgames/jlayer#jlayer/1.0.1-gdx": {
    "jar": "sha256-qrze3C4/pBxOE4hwUj10MzfxiZMQgGMLoaIoVTjNAPs=",
@@ -136,8 +144,8 @@
   "com/fasterxml/jackson/core/jackson-databind/maven-metadata": {
    "xml": {
     "groupId": "com.fasterxml.jackson.core",
-    "lastUpdated": "20260320165217",
-    "release": "2.21.2"
+    "lastUpdated": "20260921210639",
+    "release": "2.22.3"
    }
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.20.2": {
@@ -151,8 +159,8 @@
   "com/fasterxml/jackson/dataformat/jackson-dataformat-yaml/maven-metadata": {
    "xml": {
     "groupId": "com.fasterxml.jackson.dataformat",
-    "lastUpdated": "20260320170529",
-    "release": "2.21.2"
+    "lastUpdated": "20260921215819",
+    "release": "2.22.3"
    }
   },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.20.2": {
@@ -163,8 +171,8 @@
   "com/fasterxml/jackson/datatype/jackson-datatype-jsr310/maven-metadata": {
    "xml": {
     "groupId": "com.fasterxml.jackson.datatype",
-    "lastUpdated": "20260320172128",
-    "release": "2.21.2"
+    "lastUpdated": "20260921215818",
+    "release": "2.22.3"
    }
   },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.20.2": {
@@ -180,8 +188,8 @@
   "com/github/oshi/oshi-core-java11/maven-metadata": {
    "xml": {
     "groupId": "com.github.oshi",
-    "lastUpdated": "20260222224520",
-    "release": "6.10.0"
+    "lastUpdated": "20260430201935",
+    "release": "7.0.0"
    }
   },
   "com/sparkjava#spark-core/2.9.4": {
@@ -195,15 +203,15 @@
     "release": "2.9.4"
    }
   },
-  "commons-io#commons-io/2.21.0": {
-   "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
-   "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
+  "commons-io#commons-io/2.22.0": {
+   "jar": "sha256-K5p7H3JvuGIW29LIMh6r4CIdvVsb6BwY4ctTgRsQR1g=",
+   "pom": "sha256-ZCXOwOp2ADXvp3J33oX4n6bb7RR6s92VuNLLxVNArM8="
   },
   "commons-io/commons-io/maven-metadata": {
    "xml": {
     "groupId": "commons-io",
-    "lastUpdated": "20251112172346",
-    "release": "2.21.0"
+    "lastUpdated": "20260423102244",
+    "release": "2.22.0"
    }
   },
   "javax/servlet#javax.servlet-api/3.1.0": {
@@ -265,11 +273,11 @@
   "org/apache#apache/3": {
    "pom": "sha256-OTxQr7S3qm61flN3pVoaBhCxn3W1Ls4BMI2wShGHog4="
   },
-  "org/apache#apache/35": {
-   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
+  "org/apache#apache/37": {
+   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
-  "org/apache/commons#commons-parent/91": {
-   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
+  "org/apache/commons#commons-parent/98": {
+   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
   },
   "org/apache/xmlrpc#xmlrpc/3.0": {
    "pom": "sha256-3wCwRZNDpADXSXtc0zlwDrMpm5Ct90iXLOex7mgPxeo="
@@ -388,6 +396,18 @@
    "jar": "sha256-4GfymjcBQmtn7ZcwNpScbljKW7U+73JAsuceKG0lKp4=",
    "pom": "sha256-GN47DZMq+Zgy202DL2g1B/vdWgsMJN1oDoTOb1cYLiQ="
   },
+  "org/jetbrains#annotations/26.1.0": {
+   "jar": "sha256-68euwlLtDH0tBMA51/AOafe4ax9JPHQdZ7PvMbmGsFQ=",
+   "module": "sha256-W07rjbph51OBYVPgxz9WKyDgF+OTk5UtTeTdMbdyYLs=",
+   "pom": "sha256-+NxQzzqsS87HQKkJVfKADkElHpxANjC3W3UtO271vuI="
+  },
+  "org/jetbrains/annotations/maven-metadata": {
+   "xml": {
+    "groupId": "org.jetbrains",
+    "lastUpdated": "20260218142720",
+    "release": "26.1.0"
+   }
+  },
   "org/json#json/20231013": {
    "jar": "sha256-DxgZLfKJEU4XqhoNCn+DcsyfXH5Pfjmtz4kG/nFPp9M=",
    "pom": "sha256-xQBAI9OfVGNbNbvrQOIaKtVR/KDy41Cxzje9DnyypGY="
@@ -400,34 +420,38 @@
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
-  "org/junit#junit-bom/5.14.3": {
-   "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
-   "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
+  "org/junit#junit-bom/5.14.2": {
+   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
+   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
+  },
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
   },
   "org/junit#junit-bom/5.8.2": {
    "module": "sha256-QM+tmT+nDs3yr3TQxW2hSE7iIJZL6Pkyz+YyvponM/o=",
    "pom": "sha256-g2Bpyp6O48VuSDdiItopEmPxN70/0W2E/dR+/MPyhuI="
   },
-  "org/junit/platform#junit-platform-commons/1.14.3": {
-   "jar": "sha256-nrUkMrrvx96X2931GTlFa5wnLGvcuPtTXgQFxnD5aug=",
-   "module": "sha256-jSmgMoScAVIwjhniozdHwT2rXzEv/y+IqUI+tHfOPew=",
-   "pom": "sha256-OwPQael9K60RG+KcAMxakxM1TbZEnSSV6IftDGCay7Q="
+  "org/junit/platform#junit-platform-commons/1.14.4": {
+   "jar": "sha256-VcigwGmsG8Th+Luya16ulcvRDk/xsjJIRBq2GmBzgeE=",
+   "module": "sha256-sZqAeYwHWJr03/IA+F0JHqgtTHyRjgFEf6BeVZfXojs=",
+   "pom": "sha256-13voFwjPmDbbegmQjm2eTZTFJ+CQvVlMxK8GcRudhT0="
   },
-  "org/junit/platform#junit-platform-engine/1.14.3": {
-   "jar": "sha256-Fru/f1wvUxuXxIscbzUdc4pB2ICcc7ETZFfq132lEBk=",
-   "module": "sha256-fB2knsr3aLbtt3Hpdwz2BuZrYH0laWAIsC/qZNvHmw0=",
-   "pom": "sha256-DILRT45B5FV9HoyD4xIZv/Q9RPgqYWH92CiyjyGXt6w="
+  "org/junit/platform#junit-platform-engine/1.14.4": {
+   "jar": "sha256-PH8/hKZ0eu8Ntr1f3Spsj+NxMuZTyTm9Zzhzd69m2Rw=",
+   "module": "sha256-9UQm5AbZfpqapokboWJ+Jb6gxUhZNV9U0ai0SKyq2vE=",
+   "pom": "sha256-GArxVHKsackZAvu9IQVm54qC/W005j0/utpof1FhTmQ="
   },
-  "org/junit/platform#junit-platform-launcher/1.14.3": {
-   "jar": "sha256-mysktqj5wR1cuWdoQ9o4JCccjhfIVXtcWHBA5ZiYlxk=",
-   "module": "sha256-HmYSmOheYI5fnH1m5x7u2vZVBgvOtjmgV/Blo+Bb8ko=",
-   "pom": "sha256-nEiAqHeA2ru2Bb/JXCdJSgq0UPHVo2wdkKDrI2gRQy0="
+  "org/junit/platform#junit-platform-launcher/1.14.4": {
+   "jar": "sha256-do1i8bKlI3E7cC21NgnCMK9iu9ZF/CwHp9eU302jIig=",
+   "module": "sha256-mXF3mHBCsgZm+3oBxyduShBoIPLeF5/6CdlWM46LBZ8=",
+   "pom": "sha256-EZenSsK01xFy9Wy5xLCeVMAB5q6J9Gp4c7OMbmtgi9U="
   },
   "org/junit/platform/junit-platform-launcher/maven-metadata": {
    "xml": {
     "groupId": "org.junit.platform",
-    "lastUpdated": "20260215134929",
-    "release": "6.1.0-M1"
+    "lastUpdated": "20260807124339",
+    "release": "6.1.3"
    }
   },
   "org/kamranzafar#jtar/2.3": {
@@ -441,30 +465,30 @@
     "release": "2.3"
    }
   },
-  "org/lwjgl#lwjgl-glfw/3.3.3": {
-   "jar": "sha256-vtx1f9KxslUUbbJrdLnL0fz1ZEuJtHsQT6chx0FgQlk=",
-   "pom": "sha256-fJuPWGrEz36esvNnrphUzK7i2Nf2LiOHxJ0sGvrtirM="
+  "org/lwjgl#lwjgl-glfw/3.3.4": {
+   "jar": "sha256-AL75dtyD3U/bLLjc5ON8eRJnFpjkyXZVEfy+OoIwca8=",
+   "pom": "sha256-M/kKLUNgzSBdRyEHaknYqzUblpb2Z64AjlZtlgCNwCE="
   },
-  "org/lwjgl#lwjgl-glfw/3.3.3/natives-linux": {
-   "jar": "sha256-uDBgYrF3QfNCaQiHUUIfGsIaWXv7vQxsYSJjAc3nRLg="
+  "org/lwjgl#lwjgl-glfw/3.3.4/natives-linux": {
+   "jar": "sha256-ECuYpxnIJqyc8Xjj168s3sv4oBzfFo00gaDjHEJ8Qwo="
   },
-  "org/lwjgl#lwjgl-glfw/3.3.3/natives-linux-arm32": {
-   "jar": "sha256-3Z1NZxT8k1nUfdoNR8HYyLvkmQG393wj/Kepyb/CmFg="
+  "org/lwjgl#lwjgl-glfw/3.3.4/natives-linux-arm32": {
+   "jar": "sha256-CX9CjnPalvU7eLFSGu5n8Iu9MUojVZECoMS+SqvMMdg="
   },
-  "org/lwjgl#lwjgl-glfw/3.3.3/natives-linux-arm64": {
-   "jar": "sha256-zGE5yD95nQ4UhOpMIByM5tV8jHokSlIXEWqAax60F5s="
+  "org/lwjgl#lwjgl-glfw/3.3.4/natives-linux-arm64": {
+   "jar": "sha256-n3uUuBNXYBUJ0vIwPAo0ewEGVxkalI98lQOpZw8sIxU="
   },
-  "org/lwjgl#lwjgl-glfw/3.3.3/natives-macos": {
-   "jar": "sha256-qJtVNirsnlo7vRNkYBu4WxR9trrmiJHKmiMtbPstVew="
+  "org/lwjgl#lwjgl-glfw/3.3.4/natives-macos": {
+   "jar": "sha256-hxJRTzlRboIvrXRkIq0GpFovbjvjlAFnU99kAiKV2YA="
   },
-  "org/lwjgl#lwjgl-glfw/3.3.3/natives-macos-arm64": {
-   "jar": "sha256-uUUdZ7wXyQb7goKlUi8liwIvMFaeC2LaAB1ZChe0Xhk="
+  "org/lwjgl#lwjgl-glfw/3.3.4/natives-macos-arm64": {
+   "jar": "sha256-rvTjN7vmcFHlrL4BrwC7+7cVmuVz8x5g1hZ8b/9x2uI="
   },
-  "org/lwjgl#lwjgl-glfw/3.3.3/natives-windows": {
-   "jar": "sha256-mBVbRR38b1hQid7HehL5wFeJxNzrjaRy+dMIFgEBpw0="
+  "org/lwjgl#lwjgl-glfw/3.3.4/natives-windows": {
+   "jar": "sha256-hTSNloexKDf53qd94ryFTT2Twx/LbTCoTcVMyc6snF0="
   },
-  "org/lwjgl#lwjgl-glfw/3.3.3/natives-windows-x86": {
-   "jar": "sha256-lkZVXUBfDSo6lXa1BvV8FjKvZPaaiuWMsESK4EqceCQ="
+  "org/lwjgl#lwjgl-glfw/3.3.4/natives-windows-x86": {
+   "jar": "sha256-OOB3de/pMUhKbLnsDNdV15yeKzTuV+XpL6VsWgobLtw="
   },
   "org/lwjgl#lwjgl-jemalloc/3.3.3": {
    "jar": "sha256-6Z4xJp5meKS/xi7yTFCkgcAcvdAEhh7Omlm6EnaMZRY=",
@@ -541,15 +565,15 @@
   "org/lwjgl#lwjgl-opengl/3.3.3/natives-windows-x86": {
    "jar": "sha256-nZnSA95OMShsrnU6HfuYE2fJNzTxlEZEunG+Uhs68sw="
   },
-  "org/lwjgl#lwjgl-openxr/3.3.3": {
-   "jar": "sha256-E+969MnOTjdYsM5ByI4VLhTEh0vl4tGsppYavczRg9E=",
-   "pom": "sha256-SkwDiJ3wZ82m8tTNsH4q1iNQjXZWOa1t11anDgjVO5U="
+  "org/lwjgl#lwjgl-openxr/3.3.4": {
+   "jar": "sha256-pPdA/GWJhCvrTnxK2ulMxoQKVNubhUNKlNR1bWLwA+Y=",
+   "pom": "sha256-PQSQF9OQLZzbE+XnRKB4VGDB+QgRGTmHRvOx7wbxu0I="
   },
-  "org/lwjgl#lwjgl-openxr/3.3.3/natives-linux": {
-   "jar": "sha256-rDXKthXnXV6cUIK//LePHUkRJSgbZcRgSW37MPPOTQE="
+  "org/lwjgl#lwjgl-openxr/3.3.4/natives-linux": {
+   "jar": "sha256-Tp0aeS2qb9O/KLtHKHX9QU30rXlviW/BKrqrouZGyLI="
   },
-  "org/lwjgl#lwjgl-openxr/3.3.3/natives-windows": {
-   "jar": "sha256-IiK8TfaQIYjIF/p32/cKve/ILmmhaAryKSiuc+vDJGs="
+  "org/lwjgl#lwjgl-openxr/3.3.4/natives-windows": {
+   "jar": "sha256-pO7KjaxR4qrD/Klc/YDLlg2+2QY1HFWvbqHMiHG3JkI="
   },
   "org/lwjgl#lwjgl-stb/3.3.3": {
    "jar": "sha256-DP96pG6p1w/MIIVwFSk+qA+/Ia3Kw0YAyE2puBpEypM=",
@@ -576,30 +600,30 @@
   "org/lwjgl#lwjgl-stb/3.3.3/natives-windows-x86": {
    "jar": "sha256-RkJORUWXM7JsSnsN0mlSCctpONr6OpASxqVoLJSixA4="
   },
-  "org/lwjgl#lwjgl/3.3.3": {
-   "jar": "sha256-3Jx7LUjoOW1oiV+JAv+gHkYlPeRN/pJ1M/8JRX6/7sQ=",
-   "pom": "sha256-gx1Gb8AWKUUrRhNzEeFYI8CWx9b66VKYxke5+/XWgfQ="
+  "org/lwjgl#lwjgl/3.3.4": {
+   "jar": "sha256-aET/WRpPpBdRNkFusdk+3jNiJP4+ICb/KZk6k6AAsWk=",
+   "pom": "sha256-N9qWQLFkDgqnTf510ArZk8hgRufhI31ysnXg113P2eE="
   },
-  "org/lwjgl#lwjgl/3.3.3/natives-linux": {
-   "jar": "sha256-5mNzjFGaBvbWWYgvqOTgmvfxDpIZKe5cxUp1h/Yu1Mk="
+  "org/lwjgl#lwjgl/3.3.4/natives-linux": {
+   "jar": "sha256-i7SszkUW/manBgMlhlHrpWhB5l8sq9B8qOuPteMO5/k="
   },
-  "org/lwjgl#lwjgl/3.3.3/natives-linux-arm32": {
-   "jar": "sha256-cNP3SNRawTWDKplV6lGcpv7Tqn0dR+tnR8uHk2hGyUE="
+  "org/lwjgl#lwjgl/3.3.4/natives-linux-arm32": {
+   "jar": "sha256-0u2x9CAYUP44ftjh0/VawyDvRLwBDVwH9Ugh7VmdNAU="
   },
-  "org/lwjgl#lwjgl/3.3.3/natives-linux-arm64": {
-   "jar": "sha256-OXp5pdiQcobUAY0CbLw3NYxTu7aqvDoVNPGf8jt/hVg="
+  "org/lwjgl#lwjgl/3.3.4/natives-linux-arm64": {
+   "jar": "sha256-eRt6cVP7KSdI9jN1jW4hhQltkKgs5Z8nZK9dAGeakUQ="
   },
-  "org/lwjgl#lwjgl/3.3.3/natives-macos": {
-   "jar": "sha256-ApTuTi3X72vvr/r8C7maKom3YHC1zYMC89dWJLZ4bQM="
+  "org/lwjgl#lwjgl/3.3.4/natives-macos": {
+   "jar": "sha256-ue6Q/QPzWotl48A4gzRC4aWiPGyLuYy2e9c2KCxiSc0="
   },
-  "org/lwjgl#lwjgl/3.3.3/natives-macos-arm64": {
-   "jar": "sha256-UKycoJ5Z8FHcrPTcCyFF6ekW5qsUYzt1aUIxv+WTFKg="
+  "org/lwjgl#lwjgl/3.3.4/natives-macos-arm64": {
+   "jar": "sha256-nFJNdgqCQQMGqm8RI02bP1IERK5iWnqYQ0ObndMqCAE="
   },
-  "org/lwjgl#lwjgl/3.3.3/natives-windows": {
-   "jar": "sha256-XuY6GRh+/lu4dH/ST3sTJX2zSN9a1kEROjaV5D8hOVk="
+  "org/lwjgl#lwjgl/3.3.4/natives-windows": {
+   "jar": "sha256-uZ0HMHzKtguh7FVy0cznppNsX9ZkzHDrVAkWAsMiRw0="
   },
-  "org/lwjgl#lwjgl/3.3.3/natives-windows-x86": {
-   "jar": "sha256-IqIjOCYlVOteEzyEQd7u2shNoILrO6yE0DLaT682l0k="
+  "org/lwjgl#lwjgl/3.3.4/natives-windows-x86": {
+   "jar": "sha256-9Ei4QMTu0pkXsSdbcHD51/z0m43IsvGgjukMC8GYXYg="
   },
   "org/lwjgl/lwjgl#lwjgl-platform/2.9.3": {
    "pom": "sha256-nDHMj8YNGCqTE3mllKRBsr3Y3it+I3dVgGO6CRfSH0Q="
@@ -632,23 +656,32 @@
    "pom": "sha256-jIZR874EOzV43SihXAFhhhsV6wObf1JHZ5wMwNvwd4c="
   },
   "org/slf4j#slf4j-api/2.0.17": {
-   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
    "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
   },
+  "org/slf4j#slf4j-api/2.0.20": {
+   "jar": "sha256-fhRGSZs1lnXYqr5q8t6GuF5yrooqkywLQNDlulcJdDk=",
+   "pom": "sha256-LmJcP1U83dSfhVTOqZJsv3BnOz1oM0ZPDFoC9NkTBZQ="
+  },
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
-  "org/slf4j#slf4j-nop/2.0.17": {
-   "jar": "sha256-Nxb4NknsZhYaLt79T0nfNNHdHFHNz5QZlsaYcmDwqCk=",
-   "pom": "sha256-5eVI3OjByXkTin6WyjVFEPoM4QPwpt9TofWyXpKYubI="
+  "org/slf4j#slf4j-bom/2.0.20": {
+   "pom": "sha256-NRo9NPCIaUImjvzykXCMSN+tzn8mQ4N+/bSmlU1ObGI="
+  },
+  "org/slf4j#slf4j-nop/2.0.20": {
+   "jar": "sha256-ZSIIA5b7M56ZuuQNMpoG0Y0xkNyGQCCsTKlDUZ0P2Fs=",
+   "pom": "sha256-PO5jlDUhkLoc3ee/NwRTJDTVVj1TQ+TzAWyXes0BYu4="
   },
   "org/slf4j#slf4j-parent/2.0.17": {
    "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
+  "org/slf4j#slf4j-parent/2.0.20": {
+   "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
+  },
   "org/slf4j/slf4j-nop/maven-metadata": {
    "xml": {
     "groupId": "org.slf4j",
-    "lastUpdated": "20250225165034",
+    "lastUpdated": "20260922145702",
     "release": "2.1.0-alpha1"
    }
   },
diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
index c1ce0289aace..18bc210583c7 100644
--- a/pkgs/by-name/ga/gaiasky/package.nix
+++ b/pkgs/by-name/ga/gaiasky/package.nix
@@ -29,12 +29,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gaiasky";
-  version = "3.7.1";
+  version = "3.8.0";
   src = fetchFromCodeberg {
     owner = "gaiasky";
     repo = "gaiasky";
     tag = finalAttrs.version;
-    hash = "sha256-UAVuivkeF234hoUyfCv7depspr3dyoyzYJDD0mKGAr4=";
+    hash = "sha256-ElVtKGa4qc+Xa1zNb63CP6N0Vf64DczIL9dPB9fHL3s=";
   };
 
   nativeBuildInputs = [
@@ -68,9 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   # The build output is stored in releases/gaiasky-version-version instead of releases/gaiasky-.
   postPatch = ''
-    substituteInPlace build.gradle \
-      --replace-fail "def cmd = \"git describe --abbrev=0 --tags HEAD\"" "def cmd = \"echo ${finalAttrs.version}\"" \
-      --replace-fail "cmd = \"git rev-parse --short HEAD\"" "cmd = \"echo ${finalAttrs.version}\""
+    substituteInPlace build.gradle.kts \
+      --replace-fail 'val gitTag = fetchGitInfo(listOf("git", "describe", "--abbrev=0", "--tags", "HEAD")) ?: "unknown"' 'val gitTag = "${finalAttrs.version}"' \
+      --replace-fail 'val gitRev = fetchGitInfo(listOf("git", "rev-parse", "--short", "HEAD")) ?: "???"' 'val gitRev = "${finalAttrs.version}"'
   '';
 
   postBuild = ''
