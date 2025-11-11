From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jabref: 5.13 -> 5.15
Date: Tue, 11 Nov 2025 11:16:08 +0000
Message-ID: <460635.patch.af4b47597094@nixpkgs.nixlore.dev>
In-Reply-To: <460635@nixpkgs.nixlore.dev>
References: <460635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460635/commits/af4b4759709441ff4a25fa7d6255b22b978b1f4a
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jabref/deps.json   | 1179 +++++++++++++++-------------
 pkgs/by-name/ja/jabref/package.nix |   40 +-
 2 files changed, 639 insertions(+), 580 deletions(-)

diff --git a/pkgs/by-name/ja/jabref/deps.json b/pkgs/by-name/ja/jabref/deps.json
index 6b510245eb29..30b49b68987f 100644
--- a/pkgs/by-name/ja/jabref/deps.json
+++ b/pkgs/by-name/ja/jabref/deps.json
@@ -1,28 +1,33 @@
 {
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
- "https://jitpack.io/com/github/sialcasa": {
-  "mvvmFX#mvvmfx-parent/f195849ca9": {
+ "https://jitpack.io/com/github": {
+  "andygoossens#gradle-modernizer-plugin/1.9.2": {
+   "jar": "sha256-oMJWJyePSDLlXtP1ZRia/135Smdo01sdPbFMl1Ka+5s=",
+   "pom": "sha256-mfQ1HpXyfFFCv62CktceCZVgyXKiK+GwShEkHRvaTAs="
+  },
+  "andygoossens/gradle-modernizer-plugin#gradle-modernizer-plugin/1.9.2": {
+   "jar": "sha256-ABhKBvopn6V4xUhEtbk4cN2r3cSMEEFTYeQHsBDYFPk=",
+   "module": "sha256-5km99H4epf7JMV4Ef14p6TSNZOV5FPwn51Sz+SZhS0U=",
+   "pom": "sha256-0NwzzrQX0VO8IvWKtATY+GpDZKpW2GwJl7Why0UtpC8="
+  },
+  "koppor#gradle-modules-plugin/33f60fd812": {
+   "jar": "sha256-Lo4iwFhxD3Zj96Fr/W+C8ynktB4a+QHw2f8riZPjxg4=",
+   "pom": "sha256-Pg11X+DNlLgWow/BawVVNXFQqLEugJEe0Ovdaa4N3es="
+  },
+  "koppor/gradle-modules-plugin#gradle-modules-plugin/33f60fd812": {
+   "jar": "sha256-YIUOZ+IDeqTfRPUapPcv86dzwNdGFRlDcoRE+0YolwM=",
+   "module": "sha256-EyVXLMBJoXW4CmikVUVSrmoCO4L7UlXLBkozUkXPeWE=",
+   "pom": "sha256-6QdN14gXlR6vX4J2y5HrdDUFOxN92w4u4bLNukq3hJ8="
+  },
+  "sialcasa/mvvmFX#mvvmfx-parent/f195849ca9": {
    "pom": "sha256-5nTE66pGjgRswUpwK3guGpZb5iI4/2kmYy+wtGIsSz0="
   },
-  "mvvmFX#mvvmfx-validation/f195849ca9": {
+  "sialcasa/mvvmFX#mvvmfx-validation/f195849ca9": {
    "jar": "sha256-Q3dcLohYshPQP3jWb0/Wh6IENg4CGn9Tl8tVvRHVhO0=",
    "pom": "sha256-MplYnkdrZQ8ptd0PuUqUcWe6SwKaoM4VdOOV1KMAPvs="
   }
  },
- "https://oss.sonatype.org/content/groups/public/com": {
-  "tobiasdiez#easybind/2.2.1-20230117.075740-16/SNAPSHOT": {
-   "jar": "sha256-eubEgC/aixBe3Ho3QWBsJltPkWwmSRFGdlpx/0dl158=",
-   "module": "sha256-tgPZPbaK5Hy7JDPg3Yo5dh/zn+av+bgvbmklypPYZqc=",
-   "pom": "sha256-NudbADyHMI49AKmZi2KOYbTzRW/uuPdiYDDJcwEEPhA="
-  },
-  "tobiasdiez/easybind/2.2.1-SNAPSHOT/maven-metadata": {
-   "xml": {
-    "groupId": "com.tobiasdiez",
-    "lastUpdated": "20230117075740"
-   }
-  }
- },
  "https://plugins.gradle.org/m2": {
   "com/adarshr#gradle-test-logger-plugin/4.0.0": {
    "jar": "sha256-5nhoOjPSvINWcb3U5YcQAErR2TFqqfmlTP4iQZpPbvk=",
@@ -32,11 +37,6 @@
   "com/adarshr/test-logger#com.adarshr.test-logger.gradle.plugin/4.0.0": {
    "pom": "sha256-sobTcqzS2uG4vHsg/ouoT49kiXMdiBpB83NqYCCFotc="
   },
-  "com/github/andygoossens#gradle-modernizer-plugin/1.9.2": {
-   "jar": "sha256-PTzh7ej2aFWPPQCOs+nbNiAcYgbDlZDmciyr1XlHnBk=",
-   "module": "sha256-fpPjWPi71bCrOGIfkBU2QZfSguUT85C+oWjfvKqfbss=",
-   "pom": "sha256-/jLkdoa/L/1ARpoP52+JmSmawj38yVpzyzDGf/hsKr4="
-  },
   "com/github/andygoossens/modernizer#com.github.andygoossens.modernizer.gradle.plugin/1.9.2": {
    "pom": "sha256-d45Z81rXBHHqcW+H8U+oFW1SuaUyJ4MlEFG6DnrRSy0="
   },
@@ -104,14 +104,6 @@
   "org/gradle/toolchains/foojay-resolver-convention#org.gradle.toolchains.foojay-resolver-convention.gradle.plugin/0.8.0": {
    "pom": "sha256-O2ciN72cwejoyobvWnkgpnj2nQTS9L+9DFouedRcXLU="
   },
-  "org/javamodularity#moduleplugin/1.8.15": {
-   "jar": "sha256-TtYKjxlMndPuoesswP//5xo9gr+lr6YYszce8WDEdGI=",
-   "module": "sha256-rVmC0YlFvQQqTzjgQ+m2X90tdaek+LtlZ8ivt57NSPo=",
-   "pom": "sha256-BH+RV4mcE+kqwL9wlgswRdu77RoUOL6Y34YGIcjgk3A="
-  },
-  "org/javamodularity/moduleplugin#org.javamodularity.moduleplugin.gradle.plugin/1.8.15": {
-   "pom": "sha256-FL6DuFvFUx4otorZSr54f4wPPdBGThV0XPJc9Nbjc1k="
-  },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
@@ -147,16 +139,16 @@
   "org/openjfx/javafxplugin#org.openjfx.javafxplugin.gradle.plugin/0.1.0": {
    "pom": "sha256-1tASf/Q2PQAXPDV6mByec+/wPDCl0Ohq2CtgVPrvqEE="
   },
-  "org/openrewrite#plugin/6.11.2": {
-   "jar": "sha256-dAt66QGZroKUlK4Jfib2q09UNzq0d3eC9yAUMyfL9fs=",
-   "module": "sha256-iA8IW7839ZimMSQz43weQHNo+4bEU9yqx6kC8n6u6n0=",
-   "pom": "sha256-RimWO6LSfL3l71E84EzahIQGwql6NevGzjV13W2fCYM="
+  "org/openrewrite#plugin/6.16.3": {
+   "jar": "sha256-Cp4sgzO4Ft5U0f2lCr33bPhPbLk1KqmNi+f2VEskVpw=",
+   "module": "sha256-aYDheU2Sg3HluKHWhdbEcBuYlxP7UN44OjxwY8Ezr1U=",
+   "pom": "sha256-pk2zRnC3+fh6QmIAQnNjRoJNkKn34HobUit3hJdnkJo="
   },
-  "org/openrewrite#rewrite-bom/8.23.1": {
-   "pom": "sha256-8u0Wv2wmF542ps1nOlVp7peJ4Mrqlf0LCiEtVKJcTyI="
+  "org/openrewrite#rewrite-bom/8.29.0": {
+   "pom": "sha256-tUzhDz3sD5/H4PFiUhR0DkYjgyQl10TzXe4l3EPhO9k="
   },
-  "org/openrewrite/rewrite#org.openrewrite.rewrite.gradle.plugin/6.11.2": {
-   "pom": "sha256-bWFob6WyvE+GbjsVgCm5iv3ZYtn6iw3k5xG+e10m4H4="
+  "org/openrewrite/rewrite#org.openrewrite.rewrite.gradle.plugin/6.16.3": {
+   "pom": "sha256-/2AysLs9kK/5i+rG/jt5gC9S8uIAE9/qPKfpZFM9ST4="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -170,22 +162,28 @@
    "jar": "sha256-gexMVudA1EC8lCb6YAyu5Ku26fTO/1dunOznw4F8WgY=",
    "pom": "sha256-HCRX381QzRlXEdO38sd7YLFf+8YukrOvxTujzKawfHg="
   },
+  "com/dlsc#dlsc-maven-parent/1.0.0": {
+   "pom": "sha256-6aQJT1Kt8lihN2bcHAh0Xk3D0hkL60SvIMalCLeg28w="
+  },
   "com/dlsc#dlsc-maven-parent/1.2.0": {
    "pom": "sha256-p8CBi7FQmIk6zmfeQXEziZyrn6ANUKNxDMQFmdaoQyA="
   },
-  "com/dlsc/gemsfx#gemsfx/2.6.0": {
-   "jar": "sha256-aquYe1ejruKNQJPgtvxrm9RSicErcfs6qiYL//9zk24=",
-   "pom": "sha256-edvfx3x1xd6lOE8D6aJDizzq1e5ZJBCtls2Q2TzmZ8M="
+  "com/dlsc#dlsc-maven-parent/1.5.0": {
+   "pom": "sha256-usRSj50jejQdF/ZCBAolrh1JBeKz5GyHh22wQnLU2WM="
+  },
+  "com/dlsc/gemsfx#gemsfx/2.32.0": {
+   "jar": "sha256-ZIL7ziNFhhTe0Bgllru37McSllVdTu83siHK2177d2A=",
+   "pom": "sha256-5M/xRvTkvhUeO1QmEiJVUMizjlM7JSf4N5umv/uPnXM="
   },
-  "com/dlsc/gemsfx#parent/2.6.0": {
-   "pom": "sha256-nSHYQq+N0GgUmQ06p5Vtnsu+3BAua3y5Rser3CqNOZ8="
+  "com/dlsc/gemsfx#parent/2.32.0": {
+   "pom": "sha256-4us2FGT+00V+Mk2yGER9kKIp11mvuc+QPqag/u8DZG8="
   },
-  "com/dlsc/pickerfx#parent/1.2.0": {
-   "pom": "sha256-4lUHLdlg6zdXzIFKUCAi2JZ6qsn/65YQVIi1nVn6Bz4="
+  "com/dlsc/pickerfx#parent/1.3.1": {
+   "pom": "sha256-aUrDFyy6O9PUh4XN3UBHsi++Qk9Kd3G+bK9RwP2/3Wc="
   },
-  "com/dlsc/pickerfx#pickerfx/1.2.0": {
-   "jar": "sha256-Bb9i2x4nDgVrgCvnEgA2USFljBvuotFqgTGE8H9ZLSU=",
-   "pom": "sha256-9+Gvj6sKVXhyzq9XmHKtd4E3hsvr15iqGS8QD0BV6VQ="
+  "com/dlsc/pickerfx#pickerfx/1.3.1": {
+   "jar": "sha256-k78SQolR/hr/wtnM9HMYih+XJ6uAmOYYKGI0dsoyEbU=",
+   "pom": "sha256-HBcpDgSuzWPNIcjIs7YRN/90+i/e2A6wLFiXr9JjsGo="
   },
   "com/dlsc/unitfx#unitfx-parent/1.0.10": {
    "pom": "sha256-z1bPD/5QLEIs94RW+7gVoiZHEnArhkw4YuLNaubj5wo="
@@ -194,12 +192,9 @@
    "jar": "sha256-Sxhrmeu47j3uesKeevLS+/dkeQQ8cj+q1Zaad+WhnBg=",
    "pom": "sha256-6v50YYv2uOH3NAVfC75ayZ7hfLkWxfW8AJppE0uCOb8="
   },
-  "com/fasterxml#aalto-xml/1.3.2": {
-   "jar": "sha256-3PLV9FMFbDzoSMr/QXkCG/uDte+zo9d5Qzxb1wl2Bos=",
-   "pom": "sha256-5G98AijEtoWJ2njFJgySfvR5nydr9g5sGqxDOpjK9hw="
-  },
-  "com/fasterxml#oss-parent/35": {
-   "pom": "sha256-r8Be0hBk6srI3jACUwyxkiCL0RTrJIQX2tGIbL9UBW4="
+  "com/fasterxml#aalto-xml/1.3.3": {
+   "jar": "sha256-KIKe67NoY7BYEI+hubi1z7lMGHE0bkpPc+aeH+Cl8PY=",
+   "pom": "sha256-lXWPfdZUKR9D0cEJvBwm4lQYe61NyAAuhje/fiMUr9c="
   },
   "com/fasterxml#oss-parent/38": {
    "pom": "sha256-yD+PRd/cqNC2s2YcYLP4R4D2cbEuBvka1dHBodH5Zug="
@@ -207,12 +202,12 @@
   "com/fasterxml#oss-parent/43": {
    "pom": "sha256-5VhcwcNwebLjgXqJl5RXNvFYgxhE1Z0OTTpFsnYR+SY="
   },
-  "com/fasterxml#oss-parent/44": {
-   "pom": "sha256-PplVTpaDtHlO11OM10Rsk4wZtswb8F+dFIBzkGuQ/iI="
-  },
   "com/fasterxml#oss-parent/50": {
    "pom": "sha256-9dpV3XuI+xcMRoAdF3dKZS+y9FgftbHQpfyGqhgrhXc="
   },
+  "com/fasterxml#oss-parent/55": {
+   "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
+  },
   "com/fasterxml#oss-parent/56": {
    "pom": "sha256-/UkfeIV0JBBtLj1gW815m1PTGlZc3IaEY8p+h120WlA="
   },
@@ -222,8 +217,8 @@
   "com/fasterxml/jackson#jackson-base/2.16.1": {
    "pom": "sha256-jiOFFhGXyf4S3JlltMi1fz0QMhdRIgW1tgudxnW86o0="
   },
-  "com/fasterxml/jackson#jackson-base/2.17.0": {
-   "pom": "sha256-w9lEq1Kiy2/0VJ3O6wTUIajeYyo8yl3UVPq8f1KsMeI="
+  "com/fasterxml/jackson#jackson-base/2.17.2": {
+   "pom": "sha256-fPnFn70UyQVnRxN7kNcKleh3YN/huCRWufAjF9W1b68="
   },
   "com/fasterxml/jackson#jackson-bom/2.13.4.20221013": {
    "pom": "sha256-y2P4/5jHzL5THjdkviyR0nW4/P4pcs1nqn8KeBojmjY="
@@ -231,8 +226,8 @@
   "com/fasterxml/jackson#jackson-bom/2.16.1": {
    "pom": "sha256-adi/myp9QsnPHXCtgr5C9qxv14iRim4ddXkuzcwRegs="
   },
-  "com/fasterxml/jackson#jackson-bom/2.17.0": {
-   "pom": "sha256-SWSsYtWw5Ne/Vuz4sscC+pkUGCpfwtLnZvTPdoZP0qU="
+  "com/fasterxml/jackson#jackson-bom/2.17.2": {
+   "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
   },
   "com/fasterxml/jackson#jackson-parent/2.13": {
    "pom": "sha256-K7qJl4Fyrx7/y00UPQmSGj8wgspNzxIrHe2Yv1WyrVc="
@@ -248,30 +243,30 @@
    "module": "sha256-oBBBBbhXmkrFKxTH+2qLPxPfU9iPT8lCoZrJy/6E9Zo=",
    "pom": "sha256-xt/2p4sBSYkppprzZObLeK73LSpFJUuS1klbKhmOwSk="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.17.0": {
-   "jar": "sha256-hWJWmgAdRuhOojgCJX4zyPaLJOtHweDv0TOgNyxRKVk=",
-   "module": "sha256-RkPjPFKL6kG0/F7A4vivbBzVlQAr4voTzE+pF2JXf7w=",
-   "pom": "sha256-yHz4sMhDRDpM7E5pp4kTM10OR7FqGdI8IcI4JuCS+Mk="
+  "com/fasterxml/jackson/core#jackson-annotations/2.17.2": {
+   "jar": "sha256-hzpgbiNQeWn5u76pOdXhknSoh3XqWhabp+LXlapRVuE=",
+   "module": "sha256-KMxD6Y54gYA+HoKFIeOKt67S+XejbCVR3ReQ9DDz688=",
+   "pom": "sha256-Q3gYTWCK3Nu7BKd4vGRmhj8HpFUqcgREZckQQD+ewLs="
   },
   "com/fasterxml/jackson/core#jackson-core/2.16.1": {
    "jar": "sha256-9fjvkGCeZP7ILrkI5JfcfYGy65g/5Qm4cCkqGTzeTfs=",
    "module": "sha256-S6CAt7eaIxoJv7AoTCyURJ7OumQzJlWRwe2CDWBzpuI=",
    "pom": "sha256-Hu0WEE2ArswTfEH+FuSj/1q5or+ossScV3L+Sl/S5s4="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.17.0": {
-   "jar": "sha256-Vb4TD2poA4CIomGFbE44POeZV6D8GinsshOp79bvQ4k=",
-   "module": "sha256-PSDo4ew+imyoB/J3vL2UM//DSs27X9PcJIWs8lKXlIc=",
-   "pom": "sha256-lR2zV/nEmlyId8CJYMSoroa9jJqohwYmZL0E96/+6pU="
+  "com/fasterxml/jackson/core#jackson-core/2.17.2": {
+   "jar": "sha256-choYkkHasFJdnoWOXLYE0+zA7eCB4t531vNPpXeaW0Y=",
+   "module": "sha256-OCgvt1xzPSOV3TTcC1nsy7Q6p8wxohomFrqqivy38jY=",
+   "pom": "sha256-F4IeGYjoMnB6tHGvGjBvSl7lATTyLY0nF7WNqFnrNbs="
   },
   "com/fasterxml/jackson/core#jackson-databind/2.16.1": {
    "jar": "sha256-uvio6+6PRe9ozdXi3Tkjs+KWwJN7luwLSAaqOjG8zR0=",
    "module": "sha256-tDy1vynzVFuW6QV0jyU5FpXGIHEwMnxFGT/R3DdI2f8=",
    "pom": "sha256-fIprQo6kaI0BIGlWzMr7I6ySj8adcXp2vdd0M0jSjbg="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.17.0": {
-   "jar": "sha256-0O1bVMsbC7sIKOJM51KkOgBtwYizTjpK4yOKzHtjdBg=",
-   "module": "sha256-fHs6Ikpqvls4uhoi/kVMCyVh80uyfnI8FwkluK0Akhs=",
-   "pom": "sha256-itZM7RCQyt5O90sVYbmWOkUeM/Sc8/oCp4y7LaCvzxc="
+  "com/fasterxml/jackson/core#jackson-databind/2.17.2": {
+   "jar": "sha256-wEmT8zwPhFNCZTeE8U84Nz0AUoDmNZ21+AhwHPrnPAw=",
+   "module": "sha256-9HC96JRNV9axUMqov1O7mCqZ6x1lkecxr8uXKrPddx8=",
+   "pom": "sha256-0kUGmLrpC+M48rmfrtppTNRQrbUhJCE+elO0Ehm1QGI="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-csv/2.16.1": {
    "jar": "sha256-7aBbHqTiDzaafnPVGbA8SFSX7HzJJDYiaPBvvXr3ob0=",
@@ -288,10 +283,10 @@
    "module": "sha256-1w5SJRr2K5qfp47uA3tqJu4ZmTAphVNh8+EQKN5aR68=",
    "pom": "sha256-khKEVzDdd22UE76t2JQRSQ9UG4/a7wMdIL380dRH0uA="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.17.0": {
-   "jar": "sha256-RrZazgNrAXQ3ELz8nn8EHt7S/IK6DT2D4ZsyyBjBi0w=",
-   "module": "sha256-IT9a3fdRMt9CITThwUAswirxt0EiJfk/f1TuDlrt0Jc=",
-   "pom": "sha256-eGjm/vOpdpC6N9WO4lfw5PejOaU1BHPwhI5scuRh2Mk="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.17.2": {
+   "jar": "sha256-lBvNixOBuzsNcm+rQWJPqOzg7nts8oYK2V6BV85nM3Y=",
+   "module": "sha256-snbSUVf4i+6mnT9ENGWFZLcfMazeHUsaFPiYS+lTw0M=",
+   "pom": "sha256-7eVVk8YoXTmdlgc6GQy5v/QlZ5WqjWO5AXcrsxI+SDs="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.16.1": {
    "pom": "sha256-2o7LvtR1bqPGKjNOR734F+omCJ8l2otbxdxcKZ6YCSs="
@@ -299,8 +294,8 @@
   "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.16.1": {
    "pom": "sha256-1DusfWR8CD8XI4P8YinkAOSJY6TuCfTqD2LZAySVvJQ="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.17.0": {
-   "pom": "sha256-xjxXKeuXzo1Qwi/kmg09d/89qYr4WHk4qeES3dGthQI="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.17.2": {
+   "pom": "sha256-5pgyMzCpqCySDlqJtlsPciXI5zPBIqGPeWoEpuMfpcs="
   },
   "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.16.1": {
    "jar": "sha256-qapcgPjdp3rY8DUApcAhq/cgrNYKrk4pOp6MKIXW3Cs=",
@@ -312,10 +307,10 @@
    "module": "sha256-kUcpUsDym3P6oCNeMXzrabXy+we+thRESrukR2sK+Yw=",
    "pom": "sha256-yd4rhj3RPkYjfRhcHmYEmE9uY0cYWeoNot/E6fLwj/E="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.17.0": {
-   "jar": "sha256-lOovIk42YywC2x5mgSfDAYysuFmvwV3fb0xYWRepM5Y=",
-   "module": "sha256-DXg7+bYOzm6sjx8tuukW4HsxVYQX9y/OPkqrL4yW1MM=",
-   "pom": "sha256-amzpD+KlIb5thcfoIh9k0eP4jxwaDwl67LZXRLFdypk="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.17.2": {
+   "jar": "sha256-m4ACSpgi5wsH9rsTgkx2wTfBBkobXrUYN0qxQYcP28w=",
+   "module": "sha256-hQ6bLt+rFU0bQVAbAZc1GtZ6K69+SCmmVmISIAJSpo0=",
+   "pom": "sha256-P1yG5fexCv31YydS8TV769ngDLNQmiB04NfnUqU04eg="
   },
   "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.16.1": {
    "jar": "sha256-YJYSSYlrXkm+pFZex7hgEA/zhyruHY5Bat4vgS8/yjY=",
@@ -333,8 +328,8 @@
   "com/fasterxml/jackson/module#jackson-modules-java8/2.16.1": {
    "pom": "sha256-GIciU1hZ78rlq3XDBi3DLg3ejh6qbBgh9ZBSxCA8RKU="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.17.0": {
-   "pom": "sha256-3AfGDsVkRInNBomkZKm5ap3V9qP7WePRyjPUbR2iv08="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.17.2": {
+   "pom": "sha256-PznFUQn1GiKIF7SxheQ1G57wUBwJ/B4aMHWulUfMLQM="
   },
   "com/fasterxml/woodstox#woodstox-core/6.5.1": {
    "jar": "sha256-ySjWBmXGQV+xw5d1z5XPxE9/RYDPWrAbHDgOv/12iH8=",
@@ -394,12 +389,12 @@
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.10": {
-   "pom": "sha256-+1OsCwbBkRbKYaw0S03+inwpzE+Bs1POiJSTpQOQBPs="
+  "com/google/code/gson#gson-parent/2.10.1": {
+   "pom": "sha256-QkjgiCQmxhUYI4XWCGw+8yYudplXGJ4pMGKAuFSCuDM="
   },
-  "com/google/code/gson#gson/2.10": {
-   "jar": "sha256-DN0WPONZiiD8BO7nGxQLJPbyo7NfCkmdu92YUug/v68=",
-   "pom": "sha256-rGnZ8lQmDK6rOZjqrWDzVVmcJRIeGVFWv9/8ijVfxr0="
+  "com/google/code/gson#gson/2.10.1": {
+   "jar": "sha256-QkHBSncnw0/uplB+yAExij1KkPBw5FJWgQefuU7kxZM=",
+   "pom": "sha256-0rEVY09cCF20ucn/wmWOieIx/b++IkISGhzZXU2Ujdc="
   },
   "com/google/errorprone#error_prone_annotations/2.10.0": {
    "jar": "sha256-oknU0l37htQebIL8M131gBifDJ/uq9xTIz/B5QYHJKE=",
@@ -425,11 +420,19 @@
   "com/google/guava#guava-parent/33.1.0-jre": {
    "pom": "sha256-D73wcsyo4Fa6MVQrt18MFJCRRABYbUukIuz8fR38ecY="
   },
+  "com/google/guava#guava-parent/33.2.0-jre": {
+   "pom": "sha256-Ng5j7DRbu9j6pK3YluMlAt//9U6DQJhFyzPB+tN7WYU="
+  },
   "com/google/guava#guava/33.1.0-jre": {
    "jar": "sha256-NGrsDrjImHNgyKJk5w/xDC+6dgRG6yfoqwfnjnh6df4=",
    "module": "sha256-6qUNmCgORsANUYq/FUgp3pm1lm0bb+KLffHVvZB+dKg=",
    "pom": "sha256-VXQa0W+Yzubm3Ard3UOAacxeP/KaJuMXXU/qKHaSVLc="
   },
+  "com/google/guava#guava/33.2.0-jre": {
+   "jar": "sha256-mfSR6GJizjjROzWB1A93rNtGlqlQVEfDFUR0wxkpCN0=",
+   "module": "sha256-eSlFEwC6UJb1M6LiPOqpManfGBIy21emmK1+PB4TD/g=",
+   "pom": "sha256-7YMRSBtY5QTb/BtfR3C/B13BL2yshV3X1/NqUNTEGRA="
+  },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
@@ -438,6 +441,10 @@
    "jar": "sha256-iCQVc0Z93KRP/U10qgTCu/0Rv3wX4MNCyUyd56cKfGQ=",
    "pom": "sha256-I7PQOeForYndEUaY5t1744P0osV3uId9gsc6ZRXnShc="
   },
+  "com/googlecode/javaewah#JavaEWAH/1.1.13": {
+   "jar": "sha256-TA/aKx0xd1DX6jJONscLK8SDEMCqrme5jfCRXWltcRE=",
+   "pom": "sha256-lyWx/pxoENl3dQu4RBXqEILEtIjUqDn5cEu09ej8F/Q="
+  },
   "com/googlecode/javaewah#JavaEWAH/1.2.3": {
    "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
    "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
@@ -454,12 +461,40 @@
    "jar": "sha256-PfVyskCmjRO1zXeK0jk+iF0mQRQ0zY8JisWYfqLmTOM=",
    "pom": "sha256-Pe8rKa9KGa2AXLFTBWklqJqQP5L77hre4S7S/BTETug="
   },
-  "com/konghq#unirest-java-parent/3.14.5": {
-   "pom": "sha256-LMc4Plsi7+Umtd0r7KhgCYl2G4jebQffDBf+a7UPJ8A="
+  "com/kohlschutter#kohlschutter-parent-multirelease/1.7.0": {
+   "pom": "sha256-70XH2g8LwB6DX6sQfhWUjG1wRBkBGUPxSmfnTFQwobI="
+  },
+  "com/kohlschutter#kohlschutter-parent/1.7.0": {
+   "pom": "sha256-y5mrXrzWPFddROtA2LnQtE+udH98f+JFdJ2IW+HtA+k="
+  },
+  "com/kohlschutter/junixsocket#junixsocket-common/2.9.1": {
+   "jar": "sha256-OWElddGuxiRTvrKrvNWxENpDQ2L1QCZFyNDY4E2w06o=",
+   "pom": "sha256-4Eb8NM/zzx4uxc/cfvjCFkBqVBosBWxRrhG9T66trbg="
+  },
+  "com/kohlschutter/junixsocket#junixsocket-core/2.9.1": {
+   "pom": "sha256-LBQFoLZE8DmP4qItQU2z2kWeLf0LGzQSkhFyrh2kn3s="
+  },
+  "com/kohlschutter/junixsocket#junixsocket-mysql/2.9.1": {
+   "jar": "sha256-jJSzrS9XKbHMZoA14JKNla9eGyvgu2p2Du+5DtOcOFU=",
+   "pom": "sha256-x1lwQ2T/EcV5nCb1rFVajN3eseluygJvMmpMSHmASBE="
+  },
+  "com/kohlschutter/junixsocket#junixsocket-native-common/2.9.1": {
+   "jar": "sha256-gifX79L07Qcw3S83jKEDVsPicvoCt1XFc4B6YKrckEk=",
+   "pom": "sha256-KTGSIn8boRMzLqFShl+MdMEm9PzqUHuU89g1+rd0V6U="
+  },
+  "com/kohlschutter/junixsocket#junixsocket/2.9.1": {
+   "pom": "sha256-fMarkZ2f7h+I1o8RvhmaqtGDkd2mJS9BPfaCVERpva4="
+  },
+  "com/konghq#unirest-java-core/4.4.0": {
+   "jar": "sha256-yaYftzjCI2VWV7L1UtPexGpItCeEN/NmxrtuW4aQCpM=",
+   "pom": "sha256-4x/enD57X0bDRFMI8Q+wjfbwEGDconsjXZU7N4U+kO8="
+  },
+  "com/konghq#unirest-java-parent/4.4.0": {
+   "pom": "sha256-6ulaAOaSY0KjcGLp4E7GdlcAiyAlCvImO7OUlyfshhg="
   },
-  "com/konghq#unirest-java/3.14.5": {
-   "jar": "sha256-8MwzkiHp51loG9FDX1kY9GC+rexHRcJ6hxmvbaJtReU=",
-   "pom": "sha256-qIJBno0orj+m1wqfldT6jQH4IicdBcI1egKu6r6v6pE="
+  "com/konghq#unirest-modules-gson/4.4.0": {
+   "jar": "sha256-6T688lcwqtCK6rMbSodRbbJ9ZJg2Hw+tUlzuClx5TFU=",
+   "pom": "sha256-9iFZv5mKtd6tAYV66FWvPlljL27WSLBMtaZT7X+8aGo="
   },
   "com/oracle/ojdbc#ojdbc10/19.3.0.0": {
    "jar": "sha256-+iJonNP7sDf07IZBJevngyXzgR/FDPGUxr1w/n5RRWg=",
@@ -485,9 +520,9 @@
    "jar": "sha256-I9jevkCnZN901e2n6MHOmywZCjT3OcpNdR6qlBFNMcw=",
    "pom": "sha256-+SvQTVeVmp5ZlqjFSYluZRJ5ucW5VAE2EMpjN1zbItU="
   },
-  "com/puppycrawl/tools#checkstyle/10.15.0": {
-   "jar": "sha256-RI7oAzg3HwsbSuEhPw7bJI0rYEJnpb75l+ARDVxP8aE=",
-   "pom": "sha256-UMoBscqFa2DqEzp9dA2RLUYqIhTpjpCzkBU5hf14K1A="
+  "com/puppycrawl/tools#checkstyle/10.17.0": {
+   "jar": "sha256-tuYSu+7q5j+GSyuw9iOiG+upAvbjh4spJMHjc6cluno=",
+   "pom": "sha256-WP1rcB3HlACP/t6v59XWVRTCc7nMrdaRhr4NvGHfG/E="
   },
   "com/salesforce/maven#MavenBase/1.0.19": {
    "pom": "sha256-K6DjALx2Etaz4MDWYiw7Jv0M1s2s2JmuRWsyaw6F8c8="
@@ -495,27 +530,6 @@
   "com/salesforce/maven#MavenParent/1.0.19": {
    "pom": "sha256-3OlrnKlw7dinNuI9yiDal9CakdYh1mzNzGylQAdehoU="
   },
-  "com/squareup/okhttp3#okhttp/3.12.0": {
-   "jar": "sha256-cXh/LFmeBEHHpEE5g7/dk9QLVuG63F4EE9akxIW6PzU=",
-   "pom": "sha256-mklEjyDeMUc8RtcixQDFXhIPp4mCm7Sv3Aa7syzOqag="
-  },
-  "com/squareup/okhttp3#parent/3.12.0": {
-   "pom": "sha256-hkeC3bfMW1sPSzZ04ChLv+jVVbXVlozkN+epQvLpDKc="
-  },
-  "com/squareup/okio#okio-parent/1.15.0": {
-   "pom": "sha256-NOCaPqKqzXId85lHDQWkeuza2AEmmiEhlf+/nSEFbbI="
-  },
-  "com/squareup/okio#okio/1.15.0": {
-   "jar": "sha256-aT+jGafohDMAYCsgQCO3Z08Qbry1d/LdWAchK2YRi9I=",
-   "pom": "sha256-8cELFIDRq3X7BRoHsnPjfNolJel+Fgfug+aDO3Dhv84="
-  },
-  "com/squareup/retrofit2#parent/2.6.1": {
-   "pom": "sha256-hrrYjK2fQEK3mI3+nR5e8t6Uh4FK8sPDB6ilhdSmAp4="
-  },
-  "com/squareup/retrofit2#retrofit/2.6.1": {
-   "jar": "sha256-b+36izjQWs9OUt3ku9dK7W2+A0h8XSZ/4Ehteih+lxI=",
-   "pom": "sha256-6rtyWWf0U2/HGFSh5UW2EBKnbbnxSM/S/rTBLH6a3Xg="
-  },
   "com/sun/activation#all/1.2.2": {
    "pom": "sha256-GXPUmcwsEmSv8tbQUqHHFq5hPQGK4cL2EN1qTRwkV44="
   },
@@ -586,21 +600,21 @@
    "jar": "sha256-pM1q3c7ULi+HDcyhcW9FnaUfBvL+SUMNLRKPFHyOkp0=",
    "pom": "sha256-sKYTLhmm4ALSU5VPat87YaJjVvz3f16PzEOpz9senUA="
   },
-  "com/tngtech/archunit#archunit-junit5-api/1.2.1": {
-   "jar": "sha256-zAxo/vGa3fpBwaGDYIsQdd6+/iueLzzcAfQJYZT2u0g=",
-   "pom": "sha256-jpvGRO2Ygl/Jv1w/+Shsg2OMODLXAs+TcsZkhhQO3IU="
+  "com/tngtech/archunit#archunit-junit5-api/1.3.0": {
+   "jar": "sha256-yPUExwnFIOBGF7Mgp8gZKUvo2RZM/cq2J2ThH4YH6BU=",
+   "pom": "sha256-Qj38WZu4X9NviY61GLTxlDhgHHOIdvRf0CfhUQXDOyc="
   },
-  "com/tngtech/archunit#archunit-junit5-engine-api/1.2.1": {
-   "jar": "sha256-60XLhCUj2ne8DlDQRPvWftuwaEwAjsApGJGzTBSCqPc=",
-   "pom": "sha256-fBFqW8OgjDIiAIYwBl6aFQH/5GMMYXx53Ljmtp4ySWI="
+  "com/tngtech/archunit#archunit-junit5-engine-api/1.3.0": {
+   "jar": "sha256-DIPk4nR/sfBulXU5VOFrgMEL3zeOm5i9AMAGf2/rlVE=",
+   "pom": "sha256-PFJAzdAFgJJCksww/JE8hmc6rBLeMrq/kaFF2R3r3DA="
   },
-  "com/tngtech/archunit#archunit-junit5-engine/1.2.1": {
-   "jar": "sha256-bGwGyDAtt5rkq9xKpWEPqZURFfaTgbNCy2O3qBmgefQ=",
-   "pom": "sha256-LW4u2WZKQaaZxS5vbhjZpcojmXAOUjR6f6nAS3IMwDg="
+  "com/tngtech/archunit#archunit-junit5-engine/1.3.0": {
+   "jar": "sha256-D5Z0KPL2+lL7rs++RtuLemlMSsJ6Hr2W3AU6umRPCv4=",
+   "pom": "sha256-DBSVJ23yKI97w0geJTr5ZDWeopTrjZwFuabkaDlsNfE="
   },
-  "com/tngtech/archunit#archunit/1.2.1": {
-   "jar": "sha256-eLPLD4NQmPImSlnnkdiF+AitgNJCXvKY3Cz+0DPGueg=",
-   "pom": "sha256-GA8sOPoquiEKfyUHxdC1B1FghhfbFK/mvS8iqm/lDbU="
+  "com/tngtech/archunit#archunit/1.3.0": {
+   "jar": "sha256-U2JATLWVsxvZKk0PrvQK3MS9Jz2gyIEavvf8yHnnyyY=",
+   "pom": "sha256-8xM35B4lX6BfWBsMtjpdmq6E6Udg4Qa5k7FcinF4fQo="
   },
   "com/vladsch/flexmark#flexmark-ext-emoji/0.64.8": {
    "jar": "sha256-AS0ttRRjr9hHAmJ+ST/tzkLrfesbrjCd3O/RgasoPL4=",
@@ -693,22 +707,21 @@
    "jar": "sha256-fZOMgXiQKARcCMBl6UvnX8KAUnYg1b1itRnVg4UyNoo=",
    "pom": "sha256-w1zKe2HUZ42VeMvAuQG4cXtTmr+SVEQdp4uP5g3gZNA="
   },
-  "commons-cli#commons-cli/1.6.0": {
-   "jar": "sha256-aeEjcFms1W8PhlTc3gnYoUEu7oKRi+9VZNUfj7J1cRs=",
-   "pom": "sha256-x3AmC5U07xOUD6CHpbAZasVKZNDc1IXermbErapsF1g="
+  "commons-cli#commons-cli/1.8.0": {
+   "jar": "sha256-+UyYu8+hwdrGlW1sP0lOxAJlxnv1Td78ld9P/dc65tU=",
+   "pom": "sha256-PufcBh65En2wwwIglz5aqDVBME/6g9fqsjUNHIhfgZk="
   },
   "commons-codec#commons-codec/1.15": {
    "jar": "sha256-s+n21jp5AQm/DQVmEfvtHPaQVYJt7+uYlKcTadJG7WM=",
    "pom": "sha256-yG7hmKNaNxVIeGD0Gcv2Qufk2ehxR3eUfb5qTjogq1g="
   },
-  "commons-codec#commons-codec/1.16.0": {
-   "jar": "sha256-VllfsgsLhbyR0NUD2tULt/G5r8Du1d/6bLslkpAASE0=",
-   "pom": "sha256-bLWVeBnfOTlW/TEaOgw/XuwevEm6Wy0J8/ROYWf6PnQ="
-  },
   "commons-codec#commons-codec/1.16.1": {
-   "jar": "sha256-7Ie/tV8iy9GyHiGQ7toosrMS7SpDHuSfvcwBgS0EpeQ=",
    "pom": "sha256-uCbd2S+dfMZDcaAvoIMMFU1nyYNw6lSi0ZbnLrWQrSg="
   },
+  "commons-codec#commons-codec/1.17.0": {
+   "jar": "sha256-9wDegKwnDQNE/ep0aCAdi5yAXlxkgzHDYZ8u4GfM/Fk=",
+   "pom": "sha256-wBxM2l5Aj0HtHYPkoKFwz1OAG2M4q6SfD5BHhrwSFPw="
+  },
   "commons-collections#commons-collections/3.2.2": {
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
    "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
@@ -717,17 +730,17 @@
    "jar": "sha256-4LK5gKhPxlM8XOKR8ZF7MsUH9ivK1kGY//RDaMIZaj0=",
    "pom": "sha256-FaWcDnV8bAfD0baJ1zXI46nsVpXWzrapQdQGKrIpAbc="
   },
-  "commons-io#commons-io/2.15.1": {
-   "jar": "sha256-pYrxLuG2jP0uuwwnyu8WTwhDgaAOyBpIzCdf1+pU4VQ=",
-   "pom": "sha256-Fxoa+CtnWetXQLO4gJrKgBE96vEVMDby9ERZAd/T+R0="
+  "commons-io#commons-io/2.16.1": {
+   "jar": "sha256-9B97qs1xaJZEes6XWGIfYsHGsKkdiazuSI2ib8R3yE8=",
+   "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
   },
-  "commons-logging#commons-logging/1.2": {
-   "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
-   "pom": "sha256-yRq1qlcNhvb9B8wVjsa8LFAIBAKXLukXn+JBAHOfuyA="
+  "commons-logging#commons-logging/1.3.2": {
+   "jar": "sha256-a4WEJPUYAV8yv80Rg6Nz9Kgn1y0Ca2Ax2gyRzw6PNIk=",
+   "pom": "sha256-ZMFGqsSRjMPiHhMij1/kF4VZM7GBN0zML4me8eFWsm0="
   },
-  "commons-validator#commons-validator/1.7": {
-   "jar": "sha256-TXT0zk+2iyYX7a0Ibfbe/fkzhGfSN30sYuaQOOHE8C8=",
-   "pom": "sha256-UztBf2dHU/bHn6v7/vlqRj6pw8yj16g/8Ot9dmgpP8k="
+  "commons-validator#commons-validator/1.8.0": {
+   "jar": "sha256-EpLkvZVpNkYaYJawlEAPXCqUYmfC4gMkUSrHUywMbrM=",
+   "pom": "sha256-rQh4fwxzi1BNdoDgb6acXRp0uWPbmADEjl8jJMH13h8="
   },
   "de/rototor/jeuclid#jeuclid-core/3.1.11": {
    "jar": "sha256-YQbzzUZZnxpEzHn2z937hwY8CpX4z2+Z3g4uUIO/Opk=",
@@ -762,10 +775,10 @@
    "jar": "sha256-A7ouzaiq01ipF9I23oVP10b25szZp0ti98UkdzMwo0Y=",
    "pom": "sha256-29pS9ELRHsCI5GAHXeBCgn0JEB93W8IoQoAZAtM3z+Y="
   },
-  "de/undercouch#citeproc-java/3.0.0": {
-   "jar": "sha256-ah2CFCjGIXZiGS9pLR3sgs25vWTFz7O+R5V+Luo/EPk=",
-   "module": "sha256-0WU5hgCyIOsiGiDXydX+yX3ZBOO7p5hBVuhfWOv4mbo=",
-   "pom": "sha256-0LpxAQH7jCteBQxlLPYr+KmZT+6PBv+jzi2BLdkABMk="
+  "de/undercouch#citeproc-java/3.1.0": {
+   "jar": "sha256-bt4zdtGVqW1n7tOCT7TwkHYNQ/LfGK7wa6DJop6sYmI=",
+   "module": "sha256-1/h4ywCvh7by5ssusV1PNmGPuT8H+E9gY/FUIri+A1c=",
+   "pom": "sha256-UQWl7oaidqtJ1kExF6obWUgqwqRlKqM8aH0uiq/VWWg="
   },
   "dev/failsafe#failsafe-parent/3.3.2": {
    "pom": "sha256-52onlGrLqFePJthfAjPMDzlGiw58KYXcbXxs4BBVLYQ="
@@ -782,16 +795,16 @@
    "jar": "sha256-h2dZheY30jG1eD0f6gvZR+cSZ79VetyTzj2uyKUZvSI=",
    "pom": "sha256-dgQpbIuuApGPJvekSKGwnzjluw2W1XhuTi3yF2B+9No="
   },
-  "info/picocli#picocli/4.7.5": {
-   "jar": "sha256-6DqQb7mbVwkdHWisEffD0lGL16ganHGyWeLADRVkyOg=",
-   "pom": "sha256-fk6LD0t8pgdSCyDS8eWN9Pk0ymNsseuoKJz/LylWv9g="
+  "info/picocli#picocli/4.7.6": {
+   "jar": "sha256-7UQRg/MJuT8QTKngceMUpAYqiTGE4Yo8etcuycuhK6A=",
+   "pom": "sha256-LSJIzM9IetnOII3sdRdF3xXNHhkkpMw9NoQbXxmQxvs="
   },
   "io/fabric8#kubernetes-client-bom/5.12.4": {
    "pom": "sha256-0jI5KonD79yFqymcWpToud01vALzQM6ERv9lmqFZE6A="
   },
-  "io/github/classgraph#classgraph/4.8.168": {
-   "jar": "sha256-IjPyDp2MY0qa8oQkYQAEHGdnDdb+OzWroXKHWACWWmg=",
-   "pom": "sha256-98UQqlWYvLu+nMT8dqy/mnD0Z3rQkaJy46weuS31zvw="
+  "io/github/classgraph#classgraph/4.8.174": {
+   "jar": "sha256-NZS9tf8rQg33Mwt+GSIh6qaWDF8eCIkMORy1YQnjxLk=",
+   "pom": "sha256-Uw0PWbPr0g8dWupq+DQeqdg5/FojlmX33ukJlYW1S0Q="
   },
   "io/github/fastfilter#fastfilter/1.0.2": {
    "jar": "sha256-OPiCTQfIyTL6UMwBdfMsD/8vr7ORPNL5VxrDScljEUk=",
@@ -848,12 +861,12 @@
    "jar": "sha256-KRwl5pEMxqfr2W1Ma66/bXw3Z2xUgsLZYUbpAbYsH8k=",
    "pom": "sha256-CnucYyeWiv4NgvfPT6y9p+FXloxYCNaby4AZhjspjcQ="
   },
-  "jakarta/ws/rs#all/3.1.0": {
-   "pom": "sha256-1P3UF4DgZarNWsCZzQSQFxk3zFEi3CyO8biKh7PJQkw="
+  "jakarta/ws/rs#all/4.0.0": {
+   "pom": "sha256-7B9Q3ekvC3vd2CpbZdwj3xHhWicr4fOs45WHiW/Ofps="
   },
-  "jakarta/ws/rs#jakarta.ws.rs-api/3.1.0": {
-   "jar": "sha256-azs2KLi0rt2g0kwzVDNemFSX2O88UQuPMCjpINW4Zj0=",
-   "pom": "sha256-xpejA+n/wxlj6xwnW793pYOn1IKWWsTxuybckeWV/78="
+  "jakarta/ws/rs#jakarta.ws.rs-api/4.0.0": {
+   "jar": "sha256-Y2ixJsvPNOaUu5uluf4+UEC3rOp85iLmNtaYuwhf0qY=",
+   "pom": "sha256-L0u+8vmKigFgS9MO9p2UFeOWFDmA3t7NuazlN6p8da8="
   },
   "jakarta/xml/bind#jakarta.xml.bind-api-parent/2.3.3": {
    "pom": "sha256-KA2lMXYBZtRBI2jQ3Yme9K6/0KfYK/IzUC4phWgGrak="
@@ -876,31 +889,24 @@
    "jar": "sha256-DWvP5Hdj6FBHrPfDmDNtyE/4XrytCny287nT6YEkVAY=",
    "pom": "sha256-q3Jz4mpUgks7czPUlW5uzSbeE6XrPZDuYwIxk6ktcr4="
   },
-  "javax/measure#unit-api/2.1.2": {
-   "jar": "sha256-XZ8donteeopyNap7V0jbSjSa0D0poaIAKaiFqYni9jo=",
-   "pom": "sha256-Iwbk9m8ncc0FSEyu2lnyfIWPbl3kHVuFCOlzo2mBUHY="
+  "javax/measure#unit-api/2.2": {
+   "jar": "sha256-ZnSH4e5XKYzcdniF8AuGyJmy/n5y3AC2Vgpqpk8rycQ=",
+   "pom": "sha256-cOAnvDT3AWWQGd1Z9W9vmE+Rom7fdajLkJZicLYZIoI="
   },
   "junit#junit/4.13.2": {
    "jar": "sha256-jklbY0Rp1k+4rPo0laBly6zIoP/1XOHjEAe+TBbcV9M=",
    "pom": "sha256-Vptpd+5GA8llwcRsMFj6bpaSkbAWDraWTdCSzYnq3ZQ="
   },
-  "net/bytebuddy#byte-buddy-agent/1.14.12": {
-   "jar": "sha256-KzCakwAJLgtpb3xHH9UdmWkAHfeEyKufB5l0N9dXrW0=",
-   "pom": "sha256-ZpifcNNV1gD9TZJtiDXke30b7/Z47r7FnRljY7XNTCw="
+  "net/bytebuddy#byte-buddy-agent/1.14.15": {
+   "jar": "sha256-PvbscXWAE2EXAGfMaQKWn5ZtN8cr+TU9nNKCJjsYQGQ=",
+   "pom": "sha256-bSndpffrUMo7o7ChKu9RjMVtgjSjNEKl+pgrS0SAJl4="
   },
-  "net/bytebuddy#byte-buddy-parent/1.14.12": {
-   "pom": "sha256-m3/SvyklMayw6XTZVeSjbKQTMt0Nr+icJNj+Q5uuV7A="
+  "net/bytebuddy#byte-buddy-parent/1.14.15": {
+   "pom": "sha256-JurvCGUf+li6KQCSzjKBeC4pwGKKG3n6WjeE+Qi0GKw="
   },
-  "net/bytebuddy#byte-buddy-parent/1.14.9": {
-   "pom": "sha256-Zrg0IlHTXyBj5pMW9juvywVjQv516SHA9GXC2WWTU14="
-  },
-  "net/bytebuddy#byte-buddy/1.14.12": {
-   "jar": "sha256-lwY2E01hwYOxn49Y+mMeMNLyq8o0SzeEijk8rHhj3XA=",
-   "pom": "sha256-XamVxw3nt/SoSKhUN8fd7oA9GrfKwtfY33GUw9XicU0="
-  },
-  "net/bytebuddy#byte-buddy/1.14.9": {
-   "jar": "sha256-N3NS4lMoK/hvcxrJDtiDSOj0CmPOAzwAqFmC3n55Dm8=",
-   "pom": "sha256-LWdykQ0WFpvUySKeijZc9U4ZK8Ygy8+n+EJx9dEV6BU="
+  "net/bytebuddy#byte-buddy/1.14.15": {
+   "jar": "sha256-dHLjlhmSwSqf1PbWfCHeQoCr4Y8pJwTdSdczgon4rPU=",
+   "pom": "sha256-1WOfj+J86tM+akx4n62OZfMo9iu3na0r3XrmzJO5RUw="
   },
   "net/harawata#appdirs/1.2.2": {
    "jar": "sha256-wf0q5mJLk4+7/Cr4fTdlb6lTYRNW4lKOhN0EYor4B68=",
@@ -991,8 +997,8 @@
   "org/apache#apache/23": {
    "pom": "sha256-vBBiTgYj82V3+sVjnKKTbTJA7RUvttjVM6tNJwVDSRw="
   },
-  "org/apache#apache/29": {
-   "pom": "sha256-PkkDcXSCC70N9jQgqXclWIY5iVTCoGKR+mH3J6w1s3c="
+  "org/apache#apache/27": {
+   "pom": "sha256-srD8aeIqZQw4kvHDZtdwdvKVdcZzjfTHpwpEhESEzfk="
   },
   "org/apache#apache/30": {
    "pom": "sha256-Y91KOTqcDfyzFO/oOHGkHSQ7yNIAy8fy0ZfzDaeCOdg="
@@ -1000,6 +1006,9 @@
   "org/apache#apache/31": {
    "pom": "sha256-VV0MnqppwEKv+SSSe5OB6PgXQTbTVe6tRFIkRS5ikcw="
   },
+  "org/apache#apache/32": {
+   "pom": "sha256-z9hywOwn9Trmj0PbwP7N7YrddzB5pTr705DkB7Qs5y8="
+  },
   "org/apache#apache/6": {
    "pom": "sha256-Eu21CW4T9Aw2LQvUCQJYn6lYZQUSP6Jnmc5QsRb6W7M="
   },
@@ -1009,13 +1018,13 @@
   "org/apache/commons#commons-compress/1.24.0": {
    "pom": "sha256-g1qmZTLHql7G6F+FKJ2NP6raDGmLmLmxpBC4pUmcMMU="
   },
-  "org/apache/commons#commons-compress/1.26.1": {
-   "jar": "sha256-J7tdQPN8O7cgW0oFQCR98FdxXp9su9l9Ymq4tQMYuwQ=",
-   "pom": "sha256-X0SKAh2IyW84QN/mGRKNYuXPticSzW5m3KincElFsG4="
+  "org/apache/commons#commons-compress/1.26.2": {
+   "jar": "sha256-kWigMUHY/H7aIaI2DYPMBBK8ux1iBNmSvUjCVzyzxrg=",
+   "pom": "sha256-FChxmJXNCpE67jPiQkuagEsQ8Rl+XTWpzpnPKhF0yw4="
   },
-  "org/apache/commons#commons-csv/1.10.0": {
-   "jar": "sha256-LQbmoHpja693etjmWSVvIRkQnd4jVRybgMVCLUJLgIw=",
-   "pom": "sha256-JDVBrVAeQ+8Jus96hsh/fD7QGNNKgj/19U5ajFgRCU8="
+  "org/apache/commons#commons-csv/1.11.0": {
+   "jar": "sha256-tpf+P5TPxPfiqHvd940VzRDYyGy+Vq6RlqYtbtv2t20=",
+   "pom": "sha256-8IHEKpozNw/UxuoGQMBbrwjurHHPVw+a6/Nan2HWRHk="
   },
   "org/apache/commons#commons-lang3/3.14.0": {
    "jar": "sha256-e5a/PuaJSau1vEZVWawnDgVRWW+jRSP934kOxBjd4Tw=",
@@ -1035,9 +1044,6 @@
   "org/apache/commons#commons-parent/28": {
    "pom": "sha256-FHM6aOixILad5gzZbSIhRtzzLwPBxsxqdQsSabr+hsc="
   },
-  "org/apache/commons#commons-parent/34": {
-   "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
-  },
   "org/apache/commons#commons-parent/39": {
    "pom": "sha256-h80n4aAqXD622FBZzphpa7G0TCuLZQ8FZ8ht9g+mHac="
   },
@@ -1047,18 +1053,9 @@
   "org/apache/commons#commons-parent/47": {
    "pom": "sha256-io7LVwVTv58f+uIRqNTKnuYwwXr+WSkzaPunvZtC/Lc="
   },
-  "org/apache/commons#commons-parent/51": {
-   "pom": "sha256-m3edGLItjeVZYFVY57sKCjGz8Awqu5yHgRfDmKrKvso="
-  },
   "org/apache/commons#commons-parent/52": {
    "pom": "sha256-ddvo806Y5MP/QtquSi+etMvNO18QR9VEYKzpBtu0UC4="
   },
-  "org/apache/commons#commons-parent/56": {
-   "pom": "sha256-VgxwUd3HaOE3LkCHlwdk5MATkDxdxutSwph3Nw2uJpQ="
-  },
-  "org/apache/commons#commons-parent/58": {
-   "pom": "sha256-LUsS4YiZBjq9fHUni1+pejcp2Ah4zuy2pA2UbpwNVZA="
-  },
   "org/apache/commons#commons-parent/61": {
    "pom": "sha256-0+wtNYSB/lEmDBNbtg+lIRwvXhhaFOp/eNA6Fr2QmNc="
   },
@@ -1071,9 +1068,15 @@
   "org/apache/commons#commons-parent/66": {
    "pom": "sha256-SP1tyEblax9AhmDRY+dTAPnjhLtjvkgqgIKiHXKo25w="
   },
-  "org/apache/commons#commons-text/1.11.0": {
-   "jar": "sha256-Ks8woHCxkWPVpIDq5BGigTQehwAg41NMbV1MhHJznjA=",
-   "pom": "sha256-O0AZecBkEoXYUM8Ri04Y8EmsIj3Hherk0LNXKPxTTRE="
+  "org/apache/commons#commons-parent/69": {
+   "pom": "sha256-1Q2pw5vcqCPWGNG0oDtz8ZZJf8uGFv0NpyfIYjWSqbs="
+  },
+  "org/apache/commons#commons-parent/70": {
+   "pom": "sha256-YDNaNOkfSc5QcjsAfXwSUU/Vdm2hff/7ZzLhEx5YzRs="
+  },
+  "org/apache/commons#commons-text/1.12.0": {
+   "jar": "sha256-3gIyV/8WYESla9GqkSToQ80F2sWAbMcFqTEfNVbVoV8=",
+   "pom": "sha256-stQ0HJIZgcs11VcPT8lzKgijSxUo3uhMBQfH8nGaM08="
   },
   "org/apache/commons#commons-text/1.3": {
    "jar": "sha256-gYWzpTEQktg+0fGEwtCTsxBdcmu9doZ8MrNRFUK7mag=",
@@ -1088,23 +1091,17 @@
   "org/apache/geronimo/genesis#genesis/2.0": {
    "pom": "sha256-ue0vndQ0YxFY13MI7lZIYiwinM7OFyLF43ekKWkj2uY="
   },
-  "org/apache/httpcomponents#httpasyncclient/4.1.5": {
-   "jar": "sha256-DBh3SJqdG6T6UPbPyrEdESNhiFjLMdVq+qta/dUGTZk=",
-   "pom": "sha256-beSudsiSFXUj62TD2bFNvHSnWGNrQO5MxkVqwRmYKXU="
+  "org/apache/groovy#groovy-bom/4.0.18": {
+   "module": "sha256-a0+3O1GC9TMQVmfYE0b4AY3KmZBxGoZnhoqYL6vxug4=",
+   "pom": "sha256-T9hr3EacyHWrNS0DtdgYwBBdd0C10+UmqRnyQf6YTYw="
   },
   "org/apache/httpcomponents#httpclient/4.5.13": {
    "jar": "sha256-b+kCalZsalABYIzz/DIZZkH2weXhmG0QN8zb1fMe90M=",
    "pom": "sha256-eOua2nSSn81j0HrcT0kjaEGkXMKdX4F79FgB9RP9fmw="
   },
-  "org/apache/httpcomponents#httpcomponents-asyncclient/4.1.5": {
-   "pom": "sha256-6QGB4oDAJx/zE3QTQ+bwVAX66IJwL0WkzibewBbNnJ8="
-  },
   "org/apache/httpcomponents#httpcomponents-client/4.5.13": {
    "pom": "sha256-nLpZTAjbcnHQwg6YRdYiuznmlYORC0Xn1d+C9gWNTdk="
   },
-  "org/apache/httpcomponents#httpcomponents-core/4.4.13": {
-   "pom": "sha256-xVTnAI5FF8fvVOAFzIt09Mh6VKDqLG9Xvl0Fad9Rk2s="
-  },
   "org/apache/httpcomponents#httpcomponents-core/4.4.14": {
    "pom": "sha256-IJ7ZMctXmYJS3+AnyqnAOtpiBhNkIylnkTEWX4scutE="
   },
@@ -1114,40 +1111,49 @@
   "org/apache/httpcomponents#httpcomponents-parent/12": {
    "pom": "sha256-QgnwlZMhKYfCnWgBkXMJ3V5vcbU7Kx0ODw77mErRH6E="
   },
-  "org/apache/httpcomponents#httpcore-nio/4.4.13": {
-   "jar": "sha256-cfz76GkALEhWPMWXn8c0VxyNDRZ8zOQpcMky8zeYHxk=",
-   "pom": "sha256-8yDynYbZgAPg8NxA1UNj3vuLpGJr5RoNMVhbyXYqFsw="
-  },
-  "org/apache/httpcomponents#httpcore/4.4.13": {
-   "jar": "sha256-4G6J1AlDJF/Po57FN82/zjdirs3o+cWXeA0rAMK0NCQ=",
-   "pom": "sha256-j4Etn6e3Kj1Kp/glJ4kypd80S0Km2DmJBYeUMaG/mpc="
+  "org/apache/httpcomponents#httpcomponents-parent/13": {
+   "pom": "sha256-5Ch4ZwNYVsc3QgNo3VhuXlfnAgmBNYQM89c+nINj17M="
   },
   "org/apache/httpcomponents#httpcore/4.4.14": {
    "jar": "sha256-+VYgnkUMsdDFF3bfvSPlPp3Y25oSmO1itwvwlEumOyg=",
    "pom": "sha256-VXFjmKl48QID+eJciu/AWA2vfwkHxu0K6tgexftrf9g="
   },
-  "org/apache/httpcomponents#httpmime/4.5.13": {
-   "jar": "sha256-BudU2ZJFuY3MKGDctD0g5zfWUNor8gd6EF9orMvVxcw=",
-   "pom": "sha256-k0GN8hCu7VBQJUjbzysXwPHZFEMDDnL+++7RZSscKN0="
-  },
   "org/apache/httpcomponents/client5#httpclient5-parent/5.1.3": {
    "pom": "sha256-onsUE67OkqOqR3SRX3WJ4MYXnXKNKsailddY7k+iTMU="
   },
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.3.1": {
+   "pom": "sha256-NoiUNOqs3KRwF0BreUEgOze895YkeN74+UiSlCQt7uQ="
+  },
   "org/apache/httpcomponents/client5#httpclient5/5.1.3": {
    "jar": "sha256-KMdZJU9ONTGeB4u2/+p1Z2YI3BLLJDsk+zyHMlIpd/4=",
    "pom": "sha256-GYirPRva4PUfIsg9yXuI+gdWGttiRGedi49xRs3ROq8="
   },
+  "org/apache/httpcomponents/client5#httpclient5/5.3.1": {
+   "jar": "sha256-CDRqdXxhf27MZq+fCZJgrd4fOhNR+oHLIvwXSCsx+CM=",
+   "pom": "sha256-fuGd8eK2dpxAzXkwLISRYJXhz67EoxDAbVjkFQuIHyA="
+  },
   "org/apache/httpcomponents/core5#httpcore5-h2/5.1.3": {
    "jar": "sha256-0OeLoVqo6+d5grZgrEsJqV1uA129vqdiV33ByOKTWAc=",
    "pom": "sha256-K8AxehSO3Jrv6j7BU1OU787T0TfWL3/1ZW0LA/lMB4Y="
   },
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.2.4": {
+   "jar": "sha256-3BqV5z6wTbk0UVM9OQzgLFOzAaENw0PQjIYvKTSz0w4=",
+   "pom": "sha256-TRZ2hcCpo5jMJEpzqQhuKs9jUWCAGgpOuM/T4ycc+dM="
+  },
   "org/apache/httpcomponents/core5#httpcore5-parent/5.1.3": {
    "pom": "sha256-pnU4hlrg83RLIekcpH1GEFRzfFUtH/KdpxTIYMmS1bs="
   },
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.2.4": {
+   "pom": "sha256-g/3u2xolBJtf5+AK/NNXQ/eon5kED7mjpRNfuSaaWko="
+  },
   "org/apache/httpcomponents/core5#httpcore5/5.1.3": {
    "jar": "sha256-8r8vLHdyFpyeMGmXGWZ60w+bRsTp14QZB96y0S2ZI/4=",
    "pom": "sha256-f8K4BFgJ8/J6ydTZ6ZudNGIbY3HPk8cxPs2Epa8Om64="
   },
+  "org/apache/httpcomponents/core5#httpcore5/5.2.4": {
+   "jar": "sha256-p/YklhE/ZvnifCa4TET1zkVVxicAg83y1F8lUzbNUq8=",
+   "pom": "sha256-Abq2p2771NJoSf1FDqrofK75ocHAzF9g/k87kY8HcWQ="
+  },
   "org/apache/logging#logging-parent/10.6.0": {
    "pom": "sha256-+CdHWECmQIO1heyNu/cJO2/QJiQpPOw31W7fn8NUEJ4="
   },
@@ -1155,9 +1161,24 @@
    "jar": "sha256-kuwf02qzvAneYZjS18CRRoXA9xJ+qTGswy/S7N2C6ok=",
    "pom": "sha256-tnzD0JgJJwSaO+sA1Qbs4oh0ZzKw3sgSJFxZ9FP7HKE="
   },
+  "org/apache/logging/log4j#log4j-api/3.0.0-beta2": {
+   "jar": "sha256-fN3Pg3r04lFUHHsZba39FJLlTnghetpFSWtinfQkScU=",
+   "pom": "sha256-mEzsO/NNcIWxEl3RxUHHbZPoEmIROf9E7chrRd/7PG0="
+  },
   "org/apache/logging/log4j#log4j-bom/2.23.1": {
    "pom": "sha256-NyOW4EWNTNMsCWytq+DMkzDsEPT1f6O+LnT3m14XijU="
   },
+  "org/apache/logging/log4j#log4j-bom/3.0.0-beta2": {
+   "pom": "sha256-U/C5SQ4wI/BPW5qXgX4m07fHrR0dl0iXcWO2XXqozDk="
+  },
+  "org/apache/logging/log4j#log4j-core/3.0.0-beta2": {
+   "jar": "sha256-HUsTlyxdd1eP1W7pqwP0zSrO1YJCMQrGYybxtcWsaQs=",
+   "pom": "sha256-wbw0/N3gUfTPGCm9aNw2kMaddBp0/bcj2siY+Kz6Vwg="
+  },
+  "org/apache/logging/log4j#log4j-plugins/3.0.0-beta2": {
+   "jar": "sha256-KYT1jEyipMH3HsNyMje0DiAmRLLy/fwUgSKZijfgJHA=",
+   "pom": "sha256-LkijnGc9uJk0bWFxljLu/GKyhbqBjsnwkpI0ti8PRd8="
+  },
   "org/apache/logging/log4j#log4j-to-slf4j/2.23.1": {
    "jar": "sha256-eTeoQFUVaRAjTjtCho9V5o/0t77Ltv/RAUb3L1v1TdU=",
    "pom": "sha256-BVZJuX0nP8asOjx61a/Y3tPA/OAEeyur7RKZ3Bpzk4I="
@@ -1165,33 +1186,36 @@
   "org/apache/logging/log4j#log4j/2.23.1": {
    "pom": "sha256-bOFUBFU2S1PqIqGDQssSamOBYz9lPwlUZ/KqGYURps4="
   },
-  "org/apache/lucene#lucene-analysis-common/9.10.0": {
-   "jar": "sha256-vOhhPw3pPYblt1Z+ulUb5K+Ac3ObC9mpvXpCJc/cQk0=",
-   "pom": "sha256-Srvab0oxxV8FIKvqyytdhZ9wBJzavpC6fkFeEpFtMS4="
+  "org/apache/logging/log4j#log4j/3.0.0-beta2": {
+   "pom": "sha256-GMQnOOYKnHf7qUtSsbZK47gM2RErL5wuW/CaZgu8YnM="
   },
-  "org/apache/lucene#lucene-core/9.10.0": {
-   "jar": "sha256-r8GtQCslhKfBx86SjYu0bLuAD1xmzuiqhrdIGrF/sLU=",
-   "pom": "sha256-PJXUTXgwFjqAngE5GonrCS0gQUnZ0k4t3JsatJsKBHQ="
+  "org/apache/lucene#lucene-analysis-common/9.11.1": {
+   "jar": "sha256-jf2jTnW8U5BqYRuuG1hws4/Vqjd5o5BWXaQKpx6Y1dk=",
+   "pom": "sha256-AAdd5+J1+FR61vBi2oHnpY8sCZ+GT4Cz86TYwgXei38="
   },
-  "org/apache/lucene#lucene-highlighter/9.10.0": {
-   "jar": "sha256-7ybMHN8UOfqqIE6Vy522/GnBet2umIRyJtWINNKn8Do=",
-   "pom": "sha256-2dp1xDusYvIVdF1tMe07XAw4Zs+crm0HfEHBxrbbs+Y="
+  "org/apache/lucene#lucene-core/9.11.1": {
+   "jar": "sha256-y3qbEhvOTOBUq2kKtDrBPuEa5RbWzvZ2UBMAZr7ufJs=",
+   "pom": "sha256-TGqKCJumwbH5mQRdyIR3+fcqhSpZyMEdlFGLavyGrvU="
   },
-  "org/apache/lucene#lucene-memory/9.10.0": {
-   "jar": "sha256-OKPssbAQnWHOet9MFp3TZIXhqZP/2bMXiPjG9wTZQbk=",
-   "pom": "sha256-PXwz38GDkdhWHYDEGhKbYd2dJw5OAbQL593wtjsuvvM="
+  "org/apache/lucene#lucene-highlighter/9.11.1": {
+   "jar": "sha256-r5HZpEplGeYoPsAEz3UdvUKQGK6AiB3VBzs4Yv39QE0=",
+   "pom": "sha256-K9lqK1FZ6qCFlqgqS8XavaTAiF18p+5DUiVPOglKWUE="
   },
-  "org/apache/lucene#lucene-queries/9.10.0": {
-   "jar": "sha256-BkR8kzqupa4toz6JPM/RpBy0GgACueUi48UTO8E/nBE=",
-   "pom": "sha256-9KRvTeo+5jnkr/uWw+ptSlC9IF7T94+I7b0mjF4jNAk="
+  "org/apache/lucene#lucene-memory/9.11.1": {
+   "jar": "sha256-PtA0M4OuBaJ626h6hBhWp8T/Iwrm08OI0h5J4DwFJN4=",
+   "pom": "sha256-1P+IbtRnfN/DMAno2WYawdSKqNL3WhjJ6UuzHsg/CQE="
   },
-  "org/apache/lucene#lucene-queryparser/9.10.0": {
-   "jar": "sha256-4vDlFZm22vZcQrhQ7xs5thfXlLYXasgdP/hZchHL7Ig=",
-   "pom": "sha256-EB74pcAiq+IzQtQCU+nVmjfacjBTydGi4GO5AELX2b8="
+  "org/apache/lucene#lucene-queries/9.11.1": {
+   "jar": "sha256-s3h9Jvyt82LzvneqTaQq1B4c9b9J8EDu5zHqldKKzVo=",
+   "pom": "sha256-M/ztTMAvkTsFoyrvuHwssFOOlELeujNbO93xII9Wry4="
   },
-  "org/apache/lucene#lucene-sandbox/9.10.0": {
-   "jar": "sha256-/VdPTmheCtOC7wdUYNLg4hFp8fr/gVeaMqWf3IIxl5U=",
-   "pom": "sha256-0hLxwbL4qXWtYp8nvFg61n3mBTTT6d8zyCAg9ep88ok="
+  "org/apache/lucene#lucene-queryparser/9.11.1": {
+   "jar": "sha256-Y+P30M16CJddDLox0omN5/oA3J82d+N4IPRBOCRTiJg=",
+   "pom": "sha256-RnV4iZ7reNJ2xHWSDUK7oYO7y0QOKdqKZ0I+wwAHgm4="
+  },
+  "org/apache/lucene#lucene-sandbox/9.11.1": {
+   "jar": "sha256-oakRhwnVzFLKFg9DnDIoDzulTsO6bjoNsMGnOj15D9s=",
+   "pom": "sha256-DuILu1XZEVgjbuj2UQ0msZ4UjRfWRK1M3QavSghrHG8="
   },
   "org/apache/maven#maven-parent/34": {
    "pom": "sha256-Go+vemorhIrLJqlZlU7hFcDXnb51piBvs7jHwvRaI38="
@@ -1256,9 +1280,9 @@
   "org/assertj#assertj-parent-pom/2.2.5": {
    "pom": "sha256-TeW1pTWrd9GKtRYTfuTfTKVQlYCSpb+VqkefdSIEBkY="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.77": {
-   "jar": "sha256-2ruYwk1yybn1hWM9HfnFzVjZrTc9DNaBNn5qYDpJXVg=",
-   "pom": "sha256-rROCz80DvN2L4TkTwC9E/UadCnalPPLK71vhgK3DayM="
+  "org/bouncycastle#bcprov-jdk18on/1.78.1": {
+   "jar": "sha256-rdWRXmrPxqtYNuH9il4hxkiFNqjB8h84bus78oC3Atc=",
+   "pom": "sha256-KJEtE5+e7RQcOUNx++W6b//5HnjxycuDSPlEok0gTtI="
   },
   "org/checkerframework#checker-qual/3.19.0": {
    "jar": "sha256-qCfEkYPzpjInfSegpGc2hss0FQdEe51XAmEJS9dIqmg=",
@@ -1270,12 +1294,17 @@
    "module": "sha256-4PpiK33mPq4RBH726RtMKtDx8OE8uQP/UggKR/V6V0Y=",
    "pom": "sha256-v1/KqycvVMvPG753w72WPIIcmrrSBYcIvwvtPIdUlMo="
   },
+  "org/checkerframework#checker-qual/3.43.0": {
+   "jar": "sha256-P7wumPBYVMPfFt+auqlVuRsVs+ysM2IyCO1kJGQO8PY=",
+   "module": "sha256-+BYzJyRauGJVMpSMcqkwVIzZfzTWw/6GD6auxaNNebQ=",
+   "pom": "sha256-kxO/U7Pv2KrKJm7qi5bjB5drZcCxZRDMbwIxn7rr7UM="
+  },
   "org/codehaus/groovy#groovy-bom/3.0.21": {
    "pom": "sha256-ksw2r/0g9Wi1CSwLlOz1hd3rCigbbIunJWVwuxhdZTQ="
   },
-  "org/codehaus/groovy#groovy/3.0.21": {
-   "jar": "sha256-XPNzDAwsFcKT93UN1xFO0npnH8lAFlu64DeKKB9bLV4=",
-   "pom": "sha256-uOnopeJGLS/MFGzkHalgebiTHnDbPqudWdaJhj0Jaxc="
+  "org/codehaus/groovy#groovy/3.0.22": {
+   "jar": "sha256-ySySxLmxg/mYG6c5nzZZLl461vTNrHEBtaIswXmY0T8=",
+   "pom": "sha256-Ubcx5c/xIe/W0yD0qAHNYWhpxb7U6cDjU7KQYLHSNV8="
   },
   "org/codehaus/plexus#plexus-classworlds/2.6.0": {
    "jar": "sha256-Uvd8XsSfeHycQX6+1dbv2ZIvRKIC8hc3bk+UwNdPNUk=",
@@ -1299,14 +1328,14 @@
   "org/codehaus/plexus#plexus/5.1": {
    "pom": "sha256-o0PkT/V5au0OpgvhFFTJNc4gqxxfFkrMjaV0SC3Lx+k="
   },
-  "org/codehaus/woodstox#stax2-api/4.2": {
-   "jar": "sha256-ut9ggaC7Um/SwBlR3++tkbaEa23Q6wBIWH4w0d0zTmg=",
-   "pom": "sha256-YhW0dL03FPG5z0216ig39LqvO42vkSEOh+qM6mWlCXw="
-  },
   "org/codehaus/woodstox#stax2-api/4.2.1": {
    "jar": "sha256-Z4Vn5ItRpCxlxpnyZlOa09Z21LGlsK19iezoudV3JXk=",
    "pom": "sha256-edpBDIwPRqP46K2zDWwkzNYGW272v96HvZfpiB6gouc="
   },
+  "org/codehaus/woodstox#stax2-api/4.2.2": {
+   "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
+   "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
+  },
   "org/controlsfx#controlsfx/11.2.1": {
    "jar": "sha256-63VY0JTDa4Yw6oqab40k+K9F0ak6N14R4gbXbAgiFDA=",
    "pom": "sha256-veC6xL8EPqp19uTOEbpXfHneak+5Mfd1e93Y36MwKTc="
@@ -1336,26 +1365,26 @@
   "org/eclipse/jetty#jetty-bom/9.4.54.v20240208": {
    "pom": "sha256-00QQSm7mGdplmEA8JdA6qqrw9U6WRv01EkWN9Xyarrg="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/6.9.0.202403050737-r": {
-   "pom": "sha256-RLRxOI58JtkpSnpPJNmX7DTzaSFvMjVInkAbKlUdS1U="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/6.10.0.202406032230-r": {
+   "pom": "sha256-8tNTmgp5Iv15RwgsGQHSCQ2uB0mGsi2r2XO0OYzR6i4="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/6.9.0.202403050737-r": {
-   "jar": "sha256-YgmsZpG+KgYyDwIADYm+1z7fBfRdZe+aFVFHURq3fzw=",
-   "pom": "sha256-d5jTR1SE+88OZAOlETeAHPEey2CRi2+vtyIRUiU5Ews="
+  "org/eclipse/jgit#org.eclipse.jgit/6.10.0.202406032230-r": {
+   "jar": "sha256-Q/kvOttoGl8wBrl56NNBwSqM/YAp8ofEK88KgDd1Za4=",
+   "pom": "sha256-BVlUQr62ogYQi2c6qcZpLIPkHfGDF33GcROxzD9Sgd0="
   },
   "org/functionaljava#functionaljava/5.0": {
    "jar": "sha256-N3rRQOfSa6BPrfIZsJ1+HHS8AjL6QBCyDBx52xH5Zw4=",
    "pom": "sha256-R9OA2YVT2vdCc5tRC/3ElIp0GHftyypTlvwpGZaJzgk="
   },
-  "org/fxmisc/flowless#flowless/0.7.2": {
-   "jar": "sha256-VsrfwuST8d5gGZhYCx7WJW/BWO+MWjN55KRdwGckzw8=",
-   "module": "sha256-l0+zKTCi9FClhhTqRgzUDE/UV25NKK6Ca8YTk6hMZjE=",
-   "pom": "sha256-CouO13pqSfjRGZIu1DGJ+Uh3swjL1fQf5GIh3ucsi7Y="
+  "org/fxmisc/flowless#flowless/0.7.3": {
+   "jar": "sha256-OXhFz7wjjQRFVZrcBAuhW9iLaQU7CPNm9ZvrGHcDXGs=",
+   "module": "sha256-4E1U5y6YNOjIcvItYSEK7ubRMr8ScylD2mM/3IIlQaY=",
+   "pom": "sha256-sc3XE7qc0Yhmu8c+8YiBinYWMqPRDj8h674eg9dGPrI="
   },
-  "org/fxmisc/richtext#richtextfx/0.11.2": {
-   "jar": "sha256-jeYtdfz5uFsvvp6ONe/GZAjIxdC1n6bcB/uLSBsoJCE=",
-   "module": "sha256-V2XP/R3VuYQkk0Xpet9SwCiRewJwzji40UE77kLOz6A=",
-   "pom": "sha256-Vahb2I6AB9CPU/POrDa9wNxLJPruAmqXwraXmfklEzw="
+  "org/fxmisc/richtext#richtextfx/0.11.3": {
+   "jar": "sha256-BeSRWVPMvGaXWzJEbt9qPMFEu0wm/ZKRLOTgaQpybYs=",
+   "module": "sha256-ponZu8fqS0y4lpJWxam63kCxcs2X8CqB7auGdwAnm6w=",
+   "pom": "sha256-jEOmH5Lbt4y6vsfHiLerGBc66NRzE7Ipff8SYqtBsf8="
   },
   "org/fxmisc/undo#undofx/2.1.1": {
    "jar": "sha256-25cIxYqOLbRX+9Z/BRXkqVlVygsLj06no9y7/L0Z0tc=",
@@ -1376,56 +1405,56 @@
    "jar": "sha256-QcjLKxfxDnw79Q50lq1L/nMEp/3ZFERxhWChsr5EZPc=",
    "pom": "sha256-RjjOCZYGJo+Joi0e4qgp3FOg/Z9NtiYBjca5EKDSO+k="
   },
-  "org/glassfish/grizzly#grizzly-bom/4.0.1": {
-   "pom": "sha256-mm2yNlYQGV49O4GXFx4OVMM5gUNX5vmaJPW8QGP9uwQ="
+  "org/glassfish/grizzly#grizzly-bom/4.0.2": {
+   "pom": "sha256-y6e10IfY7/ejLCI01iZCHLlIMCbaCGuAviofcNO1ZZs="
   },
-  "org/glassfish/grizzly#grizzly-framework/4.0.1": {
-   "jar": "sha256-9vSRqXbwNZL2hsao4PxPIFRgXR0wF/t9j/Sd6aL7dp0=",
-   "pom": "sha256-2dwKWG7j+v93SUXK9+wVK8QXzBxUD4w5mPLESqMNCaE="
+  "org/glassfish/grizzly#grizzly-framework/4.0.2": {
+   "jar": "sha256-zBIeeJplzVQu1FGtvWmxvxYyM/8OVfumYwGJb+0wyBY=",
+   "pom": "sha256-6t9D2crgPzQMavmLc9fEerafd+k9OP2W1toEr3MnwoM="
   },
-  "org/glassfish/grizzly#grizzly-http-server/4.0.1": {
-   "jar": "sha256-gLG79NRUkndw789LIfoy0y2M2ugJKMK5b+gkCwttFcQ=",
-   "pom": "sha256-m6yXc7fb67qrxiRBjoloRX5SEdwBTGbhjMsN4y7+P0Y="
+  "org/glassfish/grizzly#grizzly-http-server/4.0.2": {
+   "jar": "sha256-tAfmdFsJgfH25wsS9z4He62MWHypOfFWegxmR57Bohw=",
+   "pom": "sha256-5o1kXUXO91e5efhO+z/BMupcwMrGjITyoLu7E2SDfQk="
   },
-  "org/glassfish/grizzly#grizzly-http-servlet/4.0.1": {
-   "jar": "sha256-1ZEIjRLmYpUNHCul35Hi2t0/k/HCPdkCJkEvwlBY8Xw=",
-   "pom": "sha256-fqD4CtPGql+VUxdrv5GLN76A4CHMeqo9LkuV2ySvXmk="
+  "org/glassfish/grizzly#grizzly-http-servlet/4.0.2": {
+   "jar": "sha256-OCI5UYe3scXFk6WM7MrI6DG//zEnqefH13GY+DZ5NrE=",
+   "pom": "sha256-uRIINv8LSwQN83kziX5780xw4vcBqdVGYvos4izeo2w="
   },
-  "org/glassfish/grizzly#grizzly-http/4.0.1": {
-   "jar": "sha256-SPcpFdeqWmqaaIMJPCnS/poMGz0MwJkJQtGV4ZiDqA8=",
-   "pom": "sha256-2lhHmLixD4gckYv9UsHWb2U1hN4xEcNzNshf3sGheGc="
+  "org/glassfish/grizzly#grizzly-http/4.0.2": {
+   "jar": "sha256-g77A9sPPZWQr1g+S9pmZyOX5YsMajDGSH5ND3TRRxpE=",
+   "pom": "sha256-ZDbRIggX+t7NiF131QvKMYbewLM0Sco4+dHkAifb/Fk="
   },
-  "org/glassfish/grizzly#grizzly-project/4.0.1": {
-   "pom": "sha256-1bwcO6NciLv/9nlRP8YlLya9crqSrzzSseLvq7kbjGg="
+  "org/glassfish/grizzly#grizzly-project/4.0.2": {
+   "pom": "sha256-bG830vIHNtdEKV63WevYhxjr0VuEoT2mFE3gzIyIlhc="
   },
-  "org/glassfish/hk2#external/3.1.0": {
-   "pom": "sha256-oh3tpD6bZO1uigyuzMX6dGyOcLU2bkRx+McV2r7j/Zw="
+  "org/glassfish/hk2#external/3.1.1": {
+   "pom": "sha256-Q1ET1J40IK3AYKMJqt75EHphOYgdgpRHhj7WWYygF48="
   },
-  "org/glassfish/hk2#hk2-api/3.1.0": {
-   "jar": "sha256-kgJ30r2mEOLMU6BKT1s4+0hLAwzenI6MXAoS8SbW/5k=",
-   "pom": "sha256-I+ad5ZlFefvsnR1FOKI12knh2rfMwXPcTZymGcRs+Jo="
+  "org/glassfish/hk2#hk2-api/3.1.1": {
+   "jar": "sha256-rBTZKRCsU5UFtMDHKrbF91eqEqQ7yI0TpbyfI7GHBis=",
+   "pom": "sha256-cZcycKIuCVh3fXK8+0SqW7wcpsoiIHm9XxfLlyEfbpg="
   },
-  "org/glassfish/hk2#hk2-locator/3.0.5": {
-   "jar": "sha256-sFInfb3K74EPG0KxDpQWwj58z6DBlbClNE2AzBeGMew=",
-   "pom": "sha256-fbjs2dCxJgwgfvn0l6mzoGnYJSMxN6BAThJFWeH7PQw="
+  "org/glassfish/hk2#hk2-locator/3.0.6": {
+   "jar": "sha256-4mZNIbAXw6oVGLkTJkYCvqYE7cVNNWEDwQr7qZq9BPw=",
+   "pom": "sha256-JxO73h0Aikt6Z2PzNSTH8AccY/qCzAaR5M4yPpicpis="
   },
-  "org/glassfish/hk2#hk2-parent/3.0.5": {
-   "pom": "sha256-4wc+GDpLY13Hl4Q2wq1v9Xl+CK+8nB+jLTMpHMqcVuk="
+  "org/glassfish/hk2#hk2-parent/3.0.6": {
+   "pom": "sha256-AL2rCNWOtMDpdwVCBWS2mzoGNMhYP1jATawyY/O9K2U="
   },
-  "org/glassfish/hk2#hk2-parent/3.1.0": {
-   "pom": "sha256-yOhpECjfgN2wyP5MGb7QmL/XVRF5VQemBeN/uEVr7e4="
+  "org/glassfish/hk2#hk2-parent/3.1.1": {
+   "pom": "sha256-u/kqbG0phpvXT9TOo8g0bgvQORe6kf8Rc6M4E9tdSRQ="
   },
-  "org/glassfish/hk2#hk2-utils/3.1.0": {
-   "jar": "sha256-17fKc3GmdocxY+B/e1CMFzKkA2unAep/6CNJ+EnvuOc=",
-   "pom": "sha256-KC/8KZjCw5ScuWuRABq1WMXQg8vf6eS9HG8s8elYKC4="
+  "org/glassfish/hk2#hk2-utils/3.1.1": {
+   "jar": "sha256-b16l/vUHVbog+7iTeCssY/mupGPBg9Y6V9zJ+msRcTk=",
+   "pom": "sha256-9jp0ovDWaukmsU7dbk9W28NvctqQxZo/D/YCvNP3neU="
   },
   "org/glassfish/hk2#osgi-resource-locator/1.0.3": {
    "jar": "sha256-qrXXhJ98/Nosx8VBuhvTZRUdQidvFRyCU4ckXf3j3XQ=",
    "pom": "sha256-i2Yi64HlVymfvZqoVLxax20wf3rl53BYZImli7Uziyo="
   },
-  "org/glassfish/hk2/external#aopalliance-repackaged/3.1.0": {
-   "jar": "sha256-RMv2jdXiSe/CJK18RWwdiYtx0ISvvC0hfoQ2RLlrp5s=",
-   "pom": "sha256-I+QCQveDcaQIPtCaMpEUPM21vRwbpVP9iEDlEMjPBwA="
+  "org/glassfish/hk2/external#aopalliance-repackaged/3.1.1": {
+   "jar": "sha256-5AxkMBbUDdmsqjhCqYC5O3ltlFYh+CD8vYKyXJaWj6s=",
+   "pom": "sha256-WEztva7OI/utMabFsHInu1xPx+NU0/fbGmBxJdZxcZo="
   },
   "org/glassfish/jaxb#codemodel/3.0.2": {
    "jar": "sha256-aTwDgiR2QDufy2V4z2sHsgx/nQ02otJ8zPDAjcWH7ic=",
@@ -1469,67 +1498,67 @@
    "jar": "sha256-RXBjIzVKYGMj/xEwy1deRMbU16rEQ5VkF018ys5syQo=",
    "pom": "sha256-4WK6+AKxr6D6VE2rOuYoVvK7AvnoWVvAwYjrfaatfoM="
   },
-  "org/glassfish/jersey#project/3.1.5": {
-   "pom": "sha256-qG4HZUqPTqHoQgJUPobD7SafpkgyqXLO2C08p5JkCek="
+  "org/glassfish/jersey#project/3.1.7": {
+   "pom": "sha256-zs7lUgjRPgAIc0Zmh/73sA603VfKDHWIfxZPxppnVGE="
   },
-  "org/glassfish/jersey/containers#jersey-container-grizzly2-http/3.1.5": {
-   "jar": "sha256-CRUFmLl8UkVc5WpQbdEL5TbM6uEgrbYKUZFBVhkbSvE=",
-   "pom": "sha256-YO+rDTz6F6XsD7Tq2FkbRjhM1KgJhwuIkpWKsJ7IziM="
+  "org/glassfish/jersey/containers#jersey-container-grizzly2-http/3.1.7": {
+   "jar": "sha256-1TJvhQZDkx8j9MtAvHLpQld626EJ8k6V6Lrr00AxO/U=",
+   "pom": "sha256-ewFIRqaTmEt4z1tQeA0lb3Dj/4tM18DqE5AI2jBHe8w="
   },
-  "org/glassfish/jersey/containers#jersey-container-grizzly2-servlet/3.1.5": {
-   "jar": "sha256-NmJ3F780m9H9NbOSPFvUBEyRNQL9UPE/vw6dnqTBvDQ=",
-   "pom": "sha256-PN56Lc1NRb9jJmpPSMAtHP23D8eOUAa/MKaNOJhSeOo="
+  "org/glassfish/jersey/containers#jersey-container-grizzly2-servlet/3.1.7": {
+   "jar": "sha256-g/vn5s7z5sexVKMkPjix2heZYcFQdR2+VdsI+qwNmsk=",
+   "pom": "sha256-StZrfjKSojP7gnUXSnt3JJvi5IviiyQ/81fled0BxNs="
   },
-  "org/glassfish/jersey/containers#jersey-container-servlet-core/3.1.5": {
-   "jar": "sha256-0HhdH6ximojUY358LM52rhvfhWnT6MFWJaDCsn+r53k=",
-   "pom": "sha256-S8Rp8T3VEcgew+RO5FmhKSNSf993i62d7GU1cYNWiSc="
+  "org/glassfish/jersey/containers#jersey-container-servlet-core/3.1.7": {
+   "jar": "sha256-hUayVu0kzpjN0d6YeaWQs0e1cmBLTD54KWTlfPeVmQs=",
+   "pom": "sha256-h+hxWjk2ssm3UNgafN00VYT0XOWBHioxC8DKuFFQKFI="
   },
-  "org/glassfish/jersey/containers#jersey-container-servlet/3.1.5": {
-   "jar": "sha256-GDEXWGACsiKhBXGo3twMaIlWXGboQmH8nktnPXCv7OQ=",
-   "pom": "sha256-bYYCMI286FDIaQVca8hy56G75XJ+cpkPDZitrkAh5cI="
+  "org/glassfish/jersey/containers#jersey-container-servlet/3.1.7": {
+   "jar": "sha256-T1z6tlZjK3UvZkxZkpQRl9h5UW00YUdGknGUw2nuaq4=",
+   "pom": "sha256-B6fjWYN43JH2s1PYKAL2BZTaRVJ45jOkGbF8267Qbik="
   },
-  "org/glassfish/jersey/containers#project/3.1.5": {
-   "pom": "sha256-w0lqpSIlKKZlfbQpB8W21Xic+vEgpLAM8vMj7AiynZg="
+  "org/glassfish/jersey/containers#project/3.1.7": {
+   "pom": "sha256-m5lHrm9LrP1tsu/jRnwspRIeH11qHVRPeZwhFCJS7HA="
   },
-  "org/glassfish/jersey/core#jersey-client/3.1.5": {
-   "jar": "sha256-4muCTOuB4MpLc8eBBEj7VWbvDBeshxrdk6ksKR5QUkM=",
-   "pom": "sha256-5Ij1g6kL9sbEMHOPxl2vcu6tzDLiKtP7e8lKYv0C3Ew="
+  "org/glassfish/jersey/core#jersey-client/3.1.7": {
+   "jar": "sha256-bUz0vRks+SpUlV91AMckAISu7Zwo24WjMH55qhg67JQ=",
+   "pom": "sha256-EBKxZMSM4dFLEvfixHZqgZIKB/ExC1XpXN/cBi5OFdc="
   },
-  "org/glassfish/jersey/core#jersey-common/3.1.5": {
-   "jar": "sha256-xyWPN0Qz31g+ULvlWD/W1mlDk6MikVAk9xnSGiGNwBI=",
-   "pom": "sha256-/knk2CpaOF6H9YzdvJKUG+MWpOhfnorIlUORB9yuyho="
+  "org/glassfish/jersey/core#jersey-common/3.1.7": {
+   "jar": "sha256-I/Sji8cE0YOexW8HMUXy1PRgnWHdO7OerSIjtaOwWmg=",
+   "pom": "sha256-pmj2XXcKZFSv9yOnpNDXDR4ouWVK3hcLIscS5KM0nLg="
   },
-  "org/glassfish/jersey/core#jersey-server/3.1.5": {
-   "jar": "sha256-qbleTsxoqwZCycSmUEgmMO3smVvRp0DWIjYWooKwXnY=",
-   "pom": "sha256-M24ILdVc0GTsiV42nLKSbawHHDwrva37cQCGCHuY4aI="
+  "org/glassfish/jersey/core#jersey-server/3.1.7": {
+   "jar": "sha256-rAEy94NYWrJh+RGEx2r4g5gC+NXEMMX23GmCC2j3D+E=",
+   "pom": "sha256-Sjhtp7HM6DoDAoEIgZLEnKW4bHse2oHw6fafB+Z2Zmw="
   },
-  "org/glassfish/jersey/inject#jersey-hk2/3.1.5": {
-   "jar": "sha256-DJSWz8a0+bIjxEyDtN8+3qeSTOTVK/+1XPGA6exLTus=",
-   "pom": "sha256-3jrHm4cU7g1lUp0Cp62C5duJ52Runw7sq+2tNenvad4="
+  "org/glassfish/jersey/inject#jersey-hk2/3.1.7": {
+   "jar": "sha256-YGnQWcyi7sB6qJtzCRJCTJi1eCKTBmX3VF13zgCAbD0=",
+   "pom": "sha256-9AqAPYSJdPF+eVRKBQRHYF9X63rK+JUwPfrnz8rX+Bc="
   },
-  "org/glassfish/jersey/inject#project/3.1.5": {
-   "pom": "sha256-aRrGuMI0wACq6GFyQwpKF6sLZlzSHGijpf+13gg0SEU="
+  "org/glassfish/jersey/inject#project/3.1.7": {
+   "pom": "sha256-e2FPL/sLPN0VV2iWt38uUYEy7PD+OThXpiVzGTShcc0="
   },
-  "org/glassfish/jersey/media#jersey-media-jaxb/3.1.5": {
-   "jar": "sha256-2Iuyf13SKPAPBh76KOkQvK5V7SdqPWhGSntF34Rj9s0=",
-   "pom": "sha256-jWmzTdb7VDDtvUIP3/3tU/n7fBCm4tloba213xBqtfw="
+  "org/glassfish/jersey/media#jersey-media-jaxb/3.1.7": {
+   "jar": "sha256-kQ3RYUXo+L2E2f2QFYDA3XE45gpijshhXdMjcbcz4vo=",
+   "pom": "sha256-/DYBXzgxTM7FpzuyJIWZ7w1r7D5EdjQuN4mHuxsMssk="
   },
-  "org/glassfish/jersey/media#project/3.1.5": {
-   "pom": "sha256-B3StBF40WyM4BI1aabYx1qBEkSWqO3EIFTCny6WY5x8="
+  "org/glassfish/jersey/media#project/3.1.7": {
+   "pom": "sha256-0RQP9a9YR107WSFLx5kpWgjNIua6bJGMribrn7XWtLw="
   },
-  "org/glassfish/jersey/test-framework#jersey-test-framework-core/3.1.5": {
-   "jar": "sha256-GmwP8JuRO4+DFQjA3d8k+pg+2XVFdYEXWBf3DLGGCTs=",
-   "pom": "sha256-RL34Nhr024shPxcP1pRA+UVp4PxlbFrEDJJGU2HT/PQ="
+  "org/glassfish/jersey/test-framework#jersey-test-framework-core/3.1.7": {
+   "jar": "sha256-80dksCIIt+lcW1yNkrVe/CzKJt6Fjk8oVdj/BYqKgF0=",
+   "pom": "sha256-HuWGa6FS4Q61wpkcZ/MeFYhfTefqvmHdU0gxUWajHuA="
   },
-  "org/glassfish/jersey/test-framework#project/3.1.5": {
-   "pom": "sha256-tR7CLcyzmCwMtbZPWIi7XRZBpRex1ukrHs0GlrXWiAM="
+  "org/glassfish/jersey/test-framework#project/3.1.7": {
+   "pom": "sha256-xKr7qE4JcgKQvWQGzdtrhgkZPff4hw5mWhwSI9cI8C8="
   },
-  "org/glassfish/jersey/test-framework/providers#jersey-test-framework-provider-grizzly2/3.1.5": {
-   "jar": "sha256-BFgys+mtbHeTEeUEW0WOWOFoNesKi2k+sT9jeDx7xL4=",
-   "pom": "sha256-vSgHhW2X3Ybj7N5tOAyKuFtmbvhfxLQ9SpakI9DQT6g="
+  "org/glassfish/jersey/test-framework/providers#jersey-test-framework-provider-grizzly2/3.1.7": {
+   "jar": "sha256-oSme6qY5CLcFqv+0uBgGSOTGR6oWjuvvGxPXXgGHkEs=",
+   "pom": "sha256-6A48+4MtDArs2hlwOQkyHJmUY0ulA8BD8yvhosZ97mk="
   },
-  "org/glassfish/jersey/test-framework/providers#project/3.1.5": {
-   "pom": "sha256-+wR6Cq8ol1omU6F9ut6avXmwygNpXG0eNONob5qdnHg="
+  "org/glassfish/jersey/test-framework/providers#project/3.1.7": {
+   "pom": "sha256-NivjoWE5/GXDlDIfY5mbcHfxvOQ8RPaGFVEbuOnc6ww="
   },
   "org/hamcrest#hamcrest-core/1.3": {
    "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
@@ -1559,6 +1588,11 @@
    "module": "sha256-j0p3hue1SGir/mBWqjTFp/vJ7uk9vWg8B07GwyBIjm0=",
    "pom": "sha256-b1tEN8KM1NC5yV5HQ6wNwU9fQPQzpbHCqMJNxvnDH14="
   },
+  "org/jabref#easybind/2.3.0": {
+   "jar": "sha256-7AyKWkXqO8wY9FV7KciLoAZH3f7BGjXO4Mw9KbXvZhE=",
+   "module": "sha256-KloBvXyA4NEvJC2FEh2EC18xRhQt4arScWyrGOLXQC0=",
+   "pom": "sha256-Qftey0hZ/X0Q2iAZ3MlNV8w0pzWVvmnG4A/s3zhaU0g="
+  },
   "org/jacoco#org.jacoco.agent/0.8.10": {
    "jar": "sha256-MtYiEcCjI/UIIqdQpkfBIrKxtVn2NTPqLjJMAyQ4E3A=",
    "pom": "sha256-8Dj11h4Ka6MZsFBzsoShXIa7d0fko0lrJ/N6cRgLHNc="
@@ -1582,9 +1616,9 @@
    "jar": "sha256-V9Cp6ShvgvTqqFESUYaZf4Eb784OIGD/ChWnf1qd2ac=",
    "pom": "sha256-w2p8E9o6SFKqiBvfnbYLnk0a8UbsKvtTmPltWYP21d0="
   },
-  "org/javassist#javassist/3.29.2-GA": {
-   "jar": "sha256-qQ3bJRNd+eV+qb1OIk4hlVSSl1j5uumWXyn4HWCjKT8=",
-   "pom": "sha256-Ehu5fA3qc0LXSJInrCe/8J2hJ6TkS14Vy09YyeccbIk="
+  "org/javassist#javassist/3.30.2-GA": {
+   "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
+   "pom": "sha256-QieFHLcOQ/c6zti//mkt465EEsSmLc3/BV5RPuPYAaM="
   },
   "org/jbibtex#jbibtex/1.0.20": {
    "jar": "sha256-sOqDZn2darH89q2EieF6pRsA18CGRUrsNQFuL7Ucm7U=",
@@ -1661,13 +1695,17 @@
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
   },
+  "org/junit#junit-bom/5.10.3": {
+   "module": "sha256-qnlAydaDEuOdiaZShaqa9F8U2PQ02FDujZPbalbRZ7s=",
+   "pom": "sha256-EJN9RMQlmEy4c5Il00cS4aMUVkHKk6w/fvGG+iX2urw="
+  },
+  "org/junit#junit-bom/5.11.0-M1": {
+   "module": "sha256-j2MviWXptvQGnj1YueomuaW8dqmOibQyM3d6zm2tsjc=",
+   "pom": "sha256-tQl19cuoYgSr2j3Nbwl6+Rn+IuIe9pR43WuRn2x0DYU="
+  },
   "org/junit#junit-bom/5.5.1": {
    "pom": "sha256-eHThBkE5sx4sWkZrPcEClwk2IWK98B8PSqq3OKuTLTM="
   },
-  "org/junit#junit-bom/5.9.1": {
-   "module": "sha256-kCbBZWaQ+hRa117Og2dCEaoSrYkwqRsQfC9c3s4vGxw=",
-   "pom": "sha256-sWPBz8j8H9WLRXoA1YbATEbphtdZBOnKVMA6l9ZbSWw="
-  },
   "org/junit#junit-bom/5.9.2": {
    "module": "sha256-qxN7pajjLJsGa/kSahx23VYUtyS6XAsCVJdyten0zx8=",
    "pom": "sha256-LtB9ZYRRMfUzaoZHbJpAVrWdC1i5gVqzZ5uw82819wU="
@@ -1676,47 +1714,47 @@
    "module": "sha256-tAH9JZAeWCpSSqU0PEs54ovFbiSWHBBpvytLv87ka5M=",
    "pom": "sha256-TQMpzZ5y8kIOXKFXJMv+b/puX9KIg2FRYnEZD9w0Ltc="
   },
-  "org/junit/jupiter#junit-jupiter-api/5.10.2": {
-   "jar": "sha256-r/93wYbNMXJ1gDhy+lEzqoAf1qxAvZHHimz4AJtLF8w=",
-   "module": "sha256-QRtKlsKm2wmY1uWOiZNn8NElQWPzBBydmOeu38o3RBk=",
-   "pom": "sha256-u12jBgImsbPOtUCEldxptZRlv1DX6+Y+75TyWQnPGQA="
-  },
-  "org/junit/jupiter#junit-jupiter-engine/5.10.2": {
-   "jar": "sha256-tt812nUKVGrpMjdvEbPA34QfDJDHyylEzTmttDKIbks=",
-   "module": "sha256-FD7yda5mlRGdeCEqkyRazrv5I1tTdbn0wdSvcy87Uwo=",
-   "pom": "sha256-q+csj7+anI+e55usKbpkedMrDf+quICApQKRHSTTlGM="
-  },
-  "org/junit/jupiter#junit-jupiter-params/5.10.2": {
-   "jar": "sha256-7bHkP/C4BnYm/7VeXp7sodmrJHgUGnx/JT0RWynMfPI=",
-   "module": "sha256-IMLmXVKjnIVJbo4XDgjG7Sk1x/NeZRAT2WTcG7dcgns=",
-   "pom": "sha256-8n19CW20igXW56/YQalUVEJOVcUj167RZoF4szpjy9c="
-  },
-  "org/junit/jupiter#junit-jupiter/5.10.2": {
-   "jar": "sha256-Jj5DRH9LQPEmrWsdy9ffN5RIQTve244NJAxby7p8ek8=",
-   "module": "sha256-cjF2bPGyuJLGehQsljkU5rc/u1BhpschROt/jnJ3DsE=",
-   "pom": "sha256-1bcMXC10Ui2mEM04d28iW6wDSsJZGEO+6Xl6urOIDqs="
-  },
-  "org/junit/platform#junit-platform-commons/1.10.2": {
-   "jar": "sha256-tWpewACked9Jc7GLuiTJj+Dbj6oUyJB9PvRR2Mcf2K4=",
-   "module": "sha256-HoFCGmL4cryk0gIgs56hniexNfNre3gXBPkvrVQxlhg=",
-   "pom": "sha256-8/glx8o72JcU1IlEfHfHbifqOPAoX195ahAAoX/KS+c="
-  },
-  "org/junit/platform#junit-platform-engine/1.10.2": {
-   "jar": "sha256-kFy6m0mYzMKdEjkIWn+x/g4oAk11JhUjVtgQ7ewKSaM=",
-   "module": "sha256-4dG63P7cJyRFQeC+XV6EtyoicNevYWhrJvEc/Edw2kI=",
-   "pom": "sha256-EqqGyhwNZIoiXU58aWBUwfx26IeCxcOft983muI7728="
-  },
-  "org/junit/platform#junit-platform-launcher/1.10.2": {
-   "jar": "sha256-rtT0L7kK2ps0fCMfE2VvwJEhuiDattxkamvZ1Nox5Ko=",
-   "module": "sha256-/1YhIQJQJSv9rbYiu+LqZuzsMahnc2zqSz1K3yGcp/8=",
-   "pom": "sha256-WjEXCOeQa7l0YpwayHC8EWV0ZbmJ2koHfkVBa9mHJeQ="
+  "org/junit/jupiter#junit-jupiter-api/5.10.3": {
+   "jar": "sha256-bv5uAcof95t79Mbx7tCykpLhZsJ+r3sArJgaFNTeYao=",
+   "module": "sha256-HH5GU3/EOyd29N5BmpCEpkAREQn6QLSHiUCynOI4vh4=",
+   "pom": "sha256-c0ocaMNMWt870vW8pL9JjLtPScSJ18JNgM8OIQK+bxQ="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/5.10.3": {
+   "jar": "sha256-u9POjcEemSUHHvlpHWivGrbnEvqmhR98UnW8iq/IhnM=",
+   "module": "sha256-t34vIrhuzSrvh/C3LGoHDwsOdqNKvaqKd1ECweDRYSE=",
+   "pom": "sha256-g+8P1otgv2vHmnj+sRiCxiXEgu9p1iv+LRFwQKZEgUQ="
+  },
+  "org/junit/jupiter#junit-jupiter-params/5.10.3": {
+   "jar": "sha256-fD7YzvsSSWt2xTw9qYbqjwvz9CZ4GGlHVVGuOlBsGtg=",
+   "module": "sha256-TnM9YVyqFuDs17mum/6I+YqUAgkpMzx+4rT6CaegTZE=",
+   "pom": "sha256-bNnfkGpi/mTMMBw9YAeX9iTb1CJff6UFpajtsx/5iQY="
+  },
+  "org/junit/jupiter#junit-jupiter/5.10.3": {
+   "jar": "sha256-5vwJ+IHrqLjYp2YKbH9NWC+niB8wYTav4tgpZKLnwi8=",
+   "module": "sha256-hrCGx1WStDQ9pPdL6V4mhSxMqqWzToLVaqg/MYBLyBA=",
+   "pom": "sha256-Jd7AgvAkZ81iKQ7xOJv0smhu9QVKGo7d+xtbfVTeGZE="
+  },
+  "org/junit/platform#junit-platform-commons/1.10.3": {
+   "jar": "sha256-l4fwTUnbWTl83XVV1CGlvS0URWZpl9MnuU+F44vtV/E=",
+   "module": "sha256-n9gMr9DRm5pTrhnq4Eq94bIwVfQXXXbI52ibzkRImCs=",
+   "pom": "sha256-dZdXLFnxl1Ji+Nj8+I7GeDN2hUvwjOipPZnb3InuQ/k="
+  },
+  "org/junit/platform#junit-platform-engine/1.10.3": {
+   "jar": "sha256-33wyv3XPR8TI3dGUIJECeUen12XTC3Mf4AgwEV+voTM=",
+   "module": "sha256-D7CUb/Z+Q9A2K71CwjRNUUc4nkMVKCN3EW/rZOJrgNE=",
+   "pom": "sha256-b5uZvKDBfdwZ9RvAN+OxfKsPx+bx2nA4ejCrTgUgcig="
+  },
+  "org/junit/platform#junit-platform-launcher/1.10.3": {
+   "jar": "sha256-3q7t4vAR6vlPW8aB4E7uL0oPbWl3Hhp5qpUNiYtAXY0=",
+   "module": "sha256-t8tPKSY20uTbEbgazAMRJsfOvhLotss9JF6t5/3Qg0M=",
+   "pom": "sha256-cBNMufwHJ1YgZdX+faWPEF5KHHh36JnUkUm10/j9bRc="
   },
   "org/kohsuke#pom/21": {
    "pom": "sha256-C8qSPq0O1GSp1AglUITbhghxsjIMrdDduczkbkwFvi4="
   },
-  "org/kohsuke#wordnet-random-name/1.5": {
-   "jar": "sha256-AgxW1yGfqdgrfi/Puj0kyX8HYYsqaVfZMIetcHK5khA=",
-   "pom": "sha256-RG4Gql8gAlAWNo2W9yX5sXUss+w6sp4WzLydoyMZpwA="
+  "org/kohsuke#wordnet-random-name/1.6": {
+   "jar": "sha256-ZEy6CvyhSFaD+1/BMbgJSTWhuaxxH+fIvgMklSxhOOY=",
+   "pom": "sha256-uMDxr079IkcZwIdayJ/O2meu9d0X7QQKXPJp5UB+Y+o="
   },
   "org/kordamp/ikonli#ikonli-bootstrapicons-pack/12.3.1": {
    "jar": "sha256-OgLyfRuGyubrnLgLOarbBmxaD9H+ppi5ce3nK9BdMe4=",
@@ -1746,13 +1784,13 @@
    "jar": "sha256-oyqf+gay9OAcU2D4+d97xdlFSl03PNjzYTR/paVxZew=",
    "pom": "sha256-jwwBU3kLhK9sCTFtVpvRBu4PAIuTk+gLpHj1v2Vziig="
   },
-  "org/libreoffice#libreoffice/7.6.4": {
-   "jar": "sha256-mTOuf6lh4qeFo1Iat1cVdyuuNUA2zeigI5mnc4OeGDY=",
-   "pom": "sha256-fNpYEKQpmEYPgNrKCZ6YAJtcY0bqKgVJLsE7NPQZQbU="
+  "org/libreoffice#libreoffice/24.2.3": {
+   "jar": "sha256-geKFRjFNZYXIssssj7WiHhVB5dz/tPyxIhcHLLz7yOQ=",
+   "pom": "sha256-U94acR+0t/rurOVXbb022pDVwvBynLoM9/u8Z5rHNjk="
   },
-  "org/libreoffice#unoloader/7.6.4": {
-   "jar": "sha256-1j+kVLLB04iy9GZeJhEpHZ8/YxWzy1QPA1sBzzUMbXQ=",
-   "pom": "sha256-0Agwh7BhqHsyN8Q+dMWdNDgv5EoioiCbf/mmdfLX55s="
+  "org/libreoffice#unoloader/24.2.3": {
+   "jar": "sha256-0i9FP4viZ2H2n0UtHNWgbIsC6a7GM50MXwyM/ckvP0c=",
+   "pom": "sha256-uakN2gXDKtaxvQj9aC7V5IzX/vu1eqcpfXhdbajptcM="
   },
   "org/mariadb/jdbc#mariadb-java-client/2.7.9": {
    "jar": "sha256-8siZYGTKh2mS9ZDXjqJfbE+siK0pdt/0cp2BbrrNbsU=",
@@ -1761,9 +1799,12 @@
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
-  "org/mockito#mockito-core/5.11.0": {
-   "jar": "sha256-8HbJax9JuNm8QuRrCWmq9WhMQMi1tnnUAOXYgAc6DgA=",
-   "pom": "sha256-ugsbXXA1CUlPmo5EWCIjh54zSKTElmfwx35odG5IHHg="
+  "org/mockito#mockito-bom/5.10.0": {
+   "pom": "sha256-HBz8KNM1vFpcg3FuR18QvNWT5qv4Ubqm5Z9+GKig1qc="
+  },
+  "org/mockito#mockito-core/5.12.0": {
+   "jar": "sha256-Si6ykjcFDadJ6QpG+Ui85+JuwitnHkH1mxrG9LZAgik=",
+   "pom": "sha256-bccvwKe1NHdVVfgzB0hiqcUwE6ZzOD4hMStYHKI7dhI="
   },
   "org/objenesis#objenesis-parent/3.3": {
    "pom": "sha256-MFw4SqLx4cf+U6ltpBw+w1JDuX1CjSSo93mBjMEL5P8="
@@ -1791,173 +1832,179 @@
   "org/openjdk/jmh#jmh-parent/1.36": {
    "pom": "sha256-O2PObo/vrLMgN24F6fuzuuhqiJI5AIdZGJoLDVylxdY="
   },
-  "org/openjfx#javafx-base/19": {
-   "pom": "sha256-Aey9z45qdPR7FVUFTzHW8Vsh7yUi+IC47nVoMCG4e5U="
+  "org/openjfx#javafx-base/25": {
+   "pom": "sha256-XFYpcqK673qkB7J9Wc4XOl6lCht7dRgEO3/I92/v5Tc="
   },
-  "org/openjfx#javafx-base/22": {
-   "pom": "sha256-XPr4AKyei29O5+mOaRZvN0PAo+xyLhx8idLaEzmgQIE="
+  "org/openjfx#javafx-base/25/linux": {
+   "jar": "sha256-MkJZRruLjbBxfPovsuAOIc1InzW5ZitvrKGLYVpKlmk="
   },
-  "org/openjfx#javafx-base/22/linux": {
-   "jar": "sha256-guS1JYZGAz4MvYzoYKBZWGDIwNeOrfXKWQ9FNps7PQ8="
+  "org/openjfx#javafx-base/25/linux-aarch64": {
+   "jar": "sha256-+tcffekmgK1InesyvcUengH/i6GQFQi+rigeq4ACeB4="
   },
-  "org/openjfx#javafx-base/22/linux-aarch64": {
-   "jar": "sha256-V/RTupEwEyrt1pOsAzUdsTU/869RxG/7lUUnp71Jygk="
+  "org/openjfx#javafx-controls/25": {
+   "pom": "sha256-74cad6gX7nuDrKWKKe6yv5h2AvRseKHRXEYAgzpq1uM="
   },
-  "org/openjfx#javafx-controls/22": {
-   "pom": "sha256-8AZSRCn/IPdz+tfjwXq9/qkkzMeqGamSoeQZPl/kCA8="
+  "org/openjfx#javafx-controls/25/linux": {
+   "jar": "sha256-NzVeTZHGfoj9mBX2AeasW1Xd3p9em5P8j0qgRXfmkdM="
   },
-  "org/openjfx#javafx-controls/22/linux": {
-   "jar": "sha256-4E5POGe18PR56yKJsDgwPOn7TR3vImvJHCkYlpvzW2s="
+  "org/openjfx#javafx-controls/25/linux-aarch64": {
+   "jar": "sha256-qf7BaA5iNV06PBuz+9L7VCnlNL+vWLV3jcp3atKOvNg="
   },
-  "org/openjfx#javafx-controls/22/linux-aarch64": {
-   "jar": "sha256-lrubCX8JhvuuwvMnReQ2C5s81ACnFGtJYwpoQtrks3E="
+  "org/openjfx#javafx-fxml/25": {
+   "pom": "sha256-RopsFNQeVHnwNK4v4FPwyJEpfqJoo8dtf/047zyrsio="
   },
-  "org/openjfx#javafx-fxml/22": {
-   "pom": "sha256-N2R+Lpsq+3hcJKu2GjjD5p02av/TUyv6J+jIrm92tPI="
+  "org/openjfx#javafx-fxml/25/linux": {
+   "jar": "sha256-OUrjL2TBIsFPvRDvSb3efbsFVpt6uOf58XDIGSS5Wis="
   },
-  "org/openjfx#javafx-fxml/22/linux": {
-   "jar": "sha256-K5X/HQ+4GUIrIU2Xs423Bc2alyMK41P0kr3UiJujqdY="
+  "org/openjfx#javafx-fxml/25/linux-aarch64": {
+   "jar": "sha256-j5EZS3m7lkQwWntcgLeVJWJMW19jex40xwdw42mG0Ps="
   },
-  "org/openjfx#javafx-fxml/22/linux-aarch64": {
-   "jar": "sha256-6O1DY40U+OTRIkabO7E4SP8WJpgQ+HzeAgwEQstngZc="
+  "org/openjfx#javafx-graphics/25": {
+   "pom": "sha256-zB2jY7Id7uvymRWBk9qmIB+USw+Setv13DhL62qDOfQ="
   },
-  "org/openjfx#javafx-graphics/22": {
-   "pom": "sha256-snXDI9Pbr1/anOegMkG/JEvfeJ5GFON+pMPjww4P858="
+  "org/openjfx#javafx-graphics/25/linux": {
+   "jar": "sha256-PlGLwX7lWFWaKsWKX3/UUmFRCNnVCI9lsTvuk5nDcis="
   },
-  "org/openjfx#javafx-graphics/22/linux": {
-   "jar": "sha256-ACrpnQ8ML2Clh72fkRaP7lvZ2AJ4H0eXV1lWz0icJLs="
+  "org/openjfx#javafx-graphics/25/linux-aarch64": {
+   "jar": "sha256-47ksuy6Lr4aSgL0PpjYH+lHRIwX9thKBNMESH9bfhes="
   },
-  "org/openjfx#javafx-graphics/22/linux-aarch64": {
-   "jar": "sha256-+9uVZeikBGWUwCjtAHX/UIU2XW8K5a855qOlV+InMWo="
+  "org/openjfx#javafx-media/25": {
+   "pom": "sha256-6LoeVYbvBNCsSAT0laILg6pLtf+8T2nZepMh+k8Fio8="
   },
-  "org/openjfx#javafx-media/22": {
-   "pom": "sha256-vEijYpt55oTHD6hTfzwpQh5HX2+r0TObedWHcpMN5XA="
+  "org/openjfx#javafx-media/25/linux": {
+   "jar": "sha256-DOc/0jq6WqJAh3FkDpFuMuJe0cJNuh4D5D5lQBa0uVI="
   },
-  "org/openjfx#javafx-media/22/linux": {
-   "jar": "sha256-kVG0rkkTRjBQ2WvTTIQOov6iPaJ471BRyvDn8ldkTRo="
+  "org/openjfx#javafx-media/25/linux-aarch64": {
+   "jar": "sha256-MUmR9itpXVGUFP0p8VDInOfnmKRXFmv6d2NQ4eYmT1k="
   },
-  "org/openjfx#javafx-media/22/linux-aarch64": {
-   "jar": "sha256-ijZAJ9fOc6n4rfSkkxf86PNqTndJGJPmaYmpZt2PHjY="
+  "org/openjfx#javafx-swing/25": {
+   "pom": "sha256-HQneZI8OUtH6XxfTLyUsyq5flQ4ZvKyFM2cuZu0doFs="
   },
-  "org/openjfx#javafx-swing/22": {
-   "pom": "sha256-wPQryYkBk3076g85BuQT1HvgXNsaWu7FbRw5JD2DM5w="
+  "org/openjfx#javafx-swing/25/linux": {
+   "jar": "sha256-J4oen7siqGHW7TEC1POw6+XTUbIZ/fnc1ULcHzptKHY="
   },
-  "org/openjfx#javafx-swing/22/linux": {
-   "jar": "sha256-JTdrxDkPNwbv3wlfQLGAZt9DWkNlufS99GGOWFZexZA="
+  "org/openjfx#javafx-swing/25/linux-aarch64": {
+   "jar": "sha256-ZhvE/EfVoB7196gTOTmoOZeZFk/cBlC68ZV/Ws0Zvno="
   },
-  "org/openjfx#javafx-swing/22/linux-aarch64": {
-   "jar": "sha256-4VmmNrLKX0uia0YqDEg/5OUXHIrp8HYcHk1Nml9ZhbQ="
+  "org/openjfx#javafx-web/25": {
+   "pom": "sha256-3dl0V4SMDAAeEbziGPEULt3pYMi0gZ4PhvZXOzhJirc="
   },
-  "org/openjfx#javafx-web/22": {
-   "pom": "sha256-iart37SyLvVtJt/pOmmrx1NXNSxi1Y+1EkMPWM/q0BU="
+  "org/openjfx#javafx-web/25/linux": {
+   "jar": "sha256-n29ToYl6RVEfQKbWXRtevFoGrP6exUr5yxSdGYedT3s="
   },
-  "org/openjfx#javafx-web/22/linux": {
-   "jar": "sha256-aodN6LOSTA7EKlLTUfIxBgAmwAjLKG8vCqy4PHc/KBk="
+  "org/openjfx#javafx-web/25/linux-aarch64": {
+   "jar": "sha256-tyB8COf8qwV6uys4fnq8k+UUd5Xg+YO3zeWps6FQy/w="
   },
-  "org/openjfx#javafx-web/22/linux-aarch64": {
-   "jar": "sha256-kZ35kB0DE4sbhHFpQl4JkHO/1HKexPGy1GKdecJtSqc="
+  "org/openjfx#javafx/25": {
+   "pom": "sha256-55IzCPyt1/LGiwcgQfR9jnNVIj2EZVnutceA3EuivxM="
   },
-  "org/openjfx#javafx/19": {
-   "pom": "sha256-3uMYnD1+670gSRMKUACQBOKE7GIJ5pDv/UhQAgcDMVs="
+  "org/openjfx#jdk-jsobject/25": {
+   "jar": "sha256-Kd+35zjcXhVXyRCf7S1Pptt9iakBzmWyjlmKg5CX+/o=",
+   "pom": "sha256-WlYGqMqOhFdn+FbszOdE2XPL5oc6pqOxAenrZXbtQt8="
   },
-  "org/openjfx#javafx/22": {
-   "pom": "sha256-ZO+kxQXukz+S0/4hqQ7RVKKs1Dhif6hKHYG7jRZWN58="
+  "org/openrewrite#rewrite-bom/8.29.0": {
+   "pom": "sha256-tUzhDz3sD5/H4PFiUhR0DkYjgyQl10TzXe4l3EPhO9k="
   },
-  "org/openrewrite#rewrite-bom/8.21.0": {
-   "pom": "sha256-Azkt40r0B5flheYgsf23SFMWWIlmazmzaDVw1FLuew8="
+  "org/openrewrite#rewrite-core/8.29.0": {
+   "jar": "sha256-jDe7yx6D0OkY2JsgVIVCD+B8j8junyAMZgwHnzAqTYM=",
+   "pom": "sha256-EG2I2bcbSdY1dMSs489wEb9xX1bK1jrlFjhEuqAdGUU="
   },
-  "org/openrewrite#rewrite-core/8.21.0": {
-   "jar": "sha256-6GSDE7y3VWH6HJz3LwkdsFniahLoImye+8+nuRsI76k=",
-   "pom": "sha256-A/ew4svumksQ5JEhZ0b7LuijjcUa/JkjlA+d/kcSJBo="
+  "org/openrewrite#rewrite-gradle/8.29.0": {
+   "jar": "sha256-he6x8mUwDYf/mNT3R7nrTiC5iuySEoi1Kyp0MQTh24E=",
+   "pom": "sha256-9AQdoQosR62RC0rip21ll8kwDaSeS1aUNzgoFbkK/bU="
   },
-  "org/openrewrite#rewrite-gradle/8.21.0": {
-   "jar": "sha256-XTHPQ9DTaKc4TnQiagPCyBFQTaLfCXOH2z5i9qObeXc=",
-   "pom": "sha256-Y1eifRHVGfN6a6H/zd4RkoBc+U4sF10ozzespNEpJvs="
+  "org/openrewrite#rewrite-groovy/8.29.0": {
+   "jar": "sha256-NYTvbjT8mu05wet5IzgLHii17HnPrkZ44fjdHTijJOc=",
+   "pom": "sha256-8+b+UykcO+d/tBlRo1latf2+++Ooi9aFaGsbhO1jA34="
   },
-  "org/openrewrite#rewrite-groovy/8.21.0": {
-   "jar": "sha256-DdOshMdDc28F8L33l/WcSHOJGD2HMTE7uaK2/L/b5NQ=",
-   "pom": "sha256-i/8dIEtMZ/b13X/xrzg1tWYevCpsEq6MteAQTpQE7VU="
+  "org/openrewrite#rewrite-java-11/8.29.0": {
+   "jar": "sha256-AnoWhzD+Zrmz7Qof9oRRavmmrjKDaOyWwQjxhk6a+ts=",
+   "pom": "sha256-f4VlZZOkqMTTXQ/qXKBrg64UAjgwiSiv59UjQfYO838="
   },
-  "org/openrewrite#rewrite-java-11/8.21.0": {
-   "jar": "sha256-63noiYXGCPXvh5C63ZFgE+X0DvI0ep2R0N28MNOrrcs=",
-   "pom": "sha256-qux8ai9mgiRqmpAAVg71TGZtbwJyownpOglc9dOfIv0="
+  "org/openrewrite#rewrite-java-17/8.29.0": {
+   "jar": "sha256-O4eH3o7Pc9vR7q2YDohcHNczk6XBH0nxqzspYanhPBQ=",
+   "pom": "sha256-4s8vJWfEy7l3YEEDwoYsiTVW5NIFt1y/kBLV11gGy3w="
   },
-  "org/openrewrite#rewrite-java-17/8.21.0": {
-   "jar": "sha256-YYmKR/DtaGPZwkVE2FgoBpuQ3t3BXVgrjYBnYL6hWaw=",
-   "pom": "sha256-yDjkf7A+AjW8nEw6Iib2ItX9tNbHhhz6XY8qqDov21g="
+  "org/openrewrite#rewrite-java-21/8.29.0": {
+   "jar": "sha256-DRccbZXEUCZ3a4GubnDGcqw/+jhKc12VQBaPLxDp6tU=",
+   "pom": "sha256-NcTgCkh6UNhCE+B3U49u4Qim4zPgW4VDxl8iXuu/7Go="
   },
-  "org/openrewrite#rewrite-java-21/8.21.0": {
-   "jar": "sha256-vzeB1BuAq69JMnA14hGapmmRpFSczMH0nlnoCTRy9ow=",
-   "pom": "sha256-r6aBMHJ1c+5ylW0IOBqOMDfsa/32V4ZwpVrAWcuWHKY="
+  "org/openrewrite#rewrite-java-8/8.29.0": {
+   "jar": "sha256-kJNPI/L4jbJB0vzMHSsM7f7LMJhMHEgCorIPHG06eqE=",
+   "pom": "sha256-V30Z7buCdB6SbwnlE1RFyA6FXxwWDSAHXFyQb7Q3LLE="
   },
-  "org/openrewrite#rewrite-java-8/8.21.0": {
-   "jar": "sha256-z6Of1uCO1N/o3P067MMmN4XJ8pg+Z2DA30eSUs3LF7U=",
-   "pom": "sha256-7IQKBZa1bUslZiP/yByco2SfqixQoQVq12orrFHPDqk="
+  "org/openrewrite#rewrite-java/8.29.0": {
+   "jar": "sha256-E5rQfITe3Z+/Ymx0jTLZCQHJTtxrvD5/WoduR6P6zGw=",
+   "pom": "sha256-QJXMQIcgrYheqPmY/H4mCuKIIv5LxsjSc7e0Ot08p48="
   },
-  "org/openrewrite#rewrite-java/8.21.0": {
-   "jar": "sha256-4zpbtRptMY7tffzefDhMW8tFv16SnZz0o+EGgMeWoZE=",
-   "pom": "sha256-uylbeYK6uPlJwhN+EOrJbqvT0EorJmX+tg6kFfmHyv8="
+  "org/openrewrite#rewrite-kotlin/1.18.2": {
+   "jar": "sha256-bIwLF41z+LMlIsgX5hDXB/xuyxrHe/Io+MoFizl2w0I=",
+   "pom": "sha256-++GQKkNqZLpMWVZFqNyV71lGHneWCFPUBFKP9TGpyks="
   },
-  "org/openrewrite#rewrite-kotlin/1.13.0": {
-   "jar": "sha256-RaOAjSzUP0bDYILxlv3vM3WMWDO0+LXIHoFwIRvGGJU=",
-   "pom": "sha256-n3bzjLFeL0EgpMIyWKbm15pLtd8yLbrc6VhZszsRJOQ="
+  "org/openrewrite#rewrite-maven/8.29.0": {
+   "jar": "sha256-rl4BUXIpw/vfBNc0Y+dqQXjeoNbEQXIx84q9otizWCw=",
+   "pom": "sha256-Cm7Hld+GjS+V9vmSj6c/1xBwfp42TB/aBcRCZLLmBak="
   },
-  "org/openrewrite#rewrite-maven/8.21.0": {
-   "jar": "sha256-8SfV+EbDpE4Fd3OygACuHm4g4YRosHMdtBuoZkbNl3Q=",
-   "pom": "sha256-kBLtw6s/7iHpVsBeu+CNjzQhSZgCz35bGQqJ8nLjbf4="
+  "org/openrewrite#rewrite-properties/8.29.0": {
+   "jar": "sha256-ma1TQEp8qlRMOlH7d6v2sgPHL6UNt7qLvrRX/irmpZE=",
+   "pom": "sha256-puCVRrsBJQTXrEpdC0LKi+A1SAVrIC8r0WMrto0phjs="
   },
-  "org/openrewrite#rewrite-properties/8.21.0": {
-   "jar": "sha256-xKVI0BqeyFYGiZHDg5V2PAk56idauyEPmvcqmfmEqTU=",
-   "pom": "sha256-Q+MMeQxF+rOUx/urik29d7MVO5n3DTifk1WDaxg+4bM="
+  "org/openrewrite#rewrite-templating/1.11.2": {
+   "jar": "sha256-ySGElhzy1PyOuWrFQjoVJLh2nx7gV16fQfxmRTQblao=",
+   "module": "sha256-fBFGpvvr8YcQHJJVRzk4uoOA3I+iFkAWsjHBkoU1yN4=",
+   "pom": "sha256-IJV/xgNEl6iXfWWoedgTP7pRorOtFnCvpce3rXyCZxA="
   },
-  "org/openrewrite#rewrite-templating/1.6.3": {
-   "jar": "sha256-gUQATASLXMbZTtHoGAAxH5A+zHydEcZSubaIgMgRHE4=",
-   "module": "sha256-srYqszmlwMhSsBOwQgXg2tLxanpkleLg+L5JTItfyQ8=",
-   "pom": "sha256-JlYrXvlmF1b3jE5wQlhMPXqo3UCazWYIF2DfVsPA69Y="
+  "org/openrewrite#rewrite-xml/8.29.0": {
+   "jar": "sha256-KpQhgJ9hvIyhpB3IRZfYqdGsJlJvPlOVNVFuW817G0A=",
+   "pom": "sha256-5v3NiaVTBPTlvnHWzKmGKD6TqpqJH0uAFXfDxMva6HI="
   },
-  "org/openrewrite#rewrite-xml/8.21.0": {
-   "jar": "sha256-vyVYEE7bPfGbrUZ5Tb6zBRDUqKsyQjsWCvcn/cxW+w4=",
-   "pom": "sha256-Ed1qEe2ACbkIwi76pitZNljilzTTq2JAMLZBRQdBVPs="
+  "org/openrewrite#rewrite-yaml/8.29.0": {
+   "jar": "sha256-RAxwI0HoWxhFJuSKGQQwkhhSx+XUVnQXVvjbaiRzOCU=",
+   "pom": "sha256-BoutJWvhu+NIbRqZtVSJ1sakYFzZSQyX23lPRNVFt8s="
   },
-  "org/openrewrite#rewrite-yaml/8.21.0": {
-   "jar": "sha256-C8j00wnD4IHxPpPz8m+ckOtKS+o4jn+GcQcfCDbSBa4=",
-   "pom": "sha256-l/ku9K9CAgKXwrB/7npvHsSZ3yBQoYK34GP0LIxtUQE="
+  "org/openrewrite/meta#rewrite-analysis/2.9.2": {
+   "jar": "sha256-76hC5CoE9Epyf3q+NXJ2i5b2umBlD8atDx8rE5lyUZg=",
+   "pom": "sha256-oiX47ACITpFdoN95uX/x6lOeMb2wHQjiJFD/KN515ZA="
   },
-  "org/openrewrite/meta#rewrite-analysis/2.5.0": {
-   "jar": "sha256-/wYl8HtENRIN5D1Qnej6SKJrMHGC6O0qAqO9+PIKEXA=",
-   "pom": "sha256-KJ/UbupGTtq8FE3q3ao/J4pM04i3t3PFlsBMj5s0EUA="
+  "org/openrewrite/recipe#rewrite-github-actions/2.6.2": {
+   "jar": "sha256-Obdy3hqfKSulgMSjGh6XYRcOuD+INeBVjp55c3JxvGA=",
+   "pom": "sha256-VVZOs0/yLGAcW+8bD6z0CG8y1L1t1xhYMfhbhlrQiJg="
   },
-  "org/openrewrite/recipe#rewrite-github-actions/2.1.7": {
-   "jar": "sha256-+U58BXTuyk4b3glUSQNpazuJLDVWgVfgpx5imSpByQY=",
-   "pom": "sha256-9tN8nQx7IKgMwlNmh0Qhu6dFQBAqmOXW2HuG9y/+3cQ="
+  "org/openrewrite/recipe#rewrite-java-dependencies/1.12.0": {
+   "jar": "sha256-InBWOrvwpfZOYdrBElveKUEdcjnAXHzHZQob+O5oLLQ=",
+   "pom": "sha256-lS5gulxML7ZanjxjRQbtrjWf+5Va9Ir1wvTGqgi4vRs="
   },
-  "org/openrewrite/recipe#rewrite-java-dependencies/1.6.0": {
-   "jar": "sha256-xEXEsREh7neaM4sehHO5FP2AmadbLdoVhDpBWe4dJMw=",
-   "pom": "sha256-ju9CTQl7Uu6MX3zAlr8QGXcDPfJpjCteGMNflvPun6s="
+  "org/openrewrite/recipe#rewrite-jenkins/0.8.2": {
+   "jar": "sha256-XuAx29mo4Sjq9vY1xbe4WuxduJ+wiLPBGDVbOikOdrI=",
+   "pom": "sha256-8lIYkRzA/VW3ayh0RXeYxA32WELoGRkn04JjK6D4I+Y="
   },
-  "org/openrewrite/recipe#rewrite-logging-frameworks/2.5.0": {
-   "jar": "sha256-XkUkAscaFk1HfLoxBS6KoVDPXW2XnkO84pc401lkPPw=",
-   "pom": "sha256-Fr1EBxgNTmopE+Yv9mBXXkLPgwi+3b48TYTCBlhXljU="
+  "org/openrewrite/recipe#rewrite-logging-frameworks/2.10.0": {
+   "jar": "sha256-S7hlln9WAZe3oAff+3VkIahH1NKH0s1F5GJ6AEuv3a4=",
+   "pom": "sha256-DqEzkQYa85aHbNdrsyMuE91cBntxskzaG4kWX3DXlSY="
   },
-  "org/openrewrite/recipe#rewrite-migrate-java/2.11.0": {
-   "jar": "sha256-G7KiDLRYWfiH61uT1KFByn5tSgoX7Lili3G1vtnGmtQ=",
-   "pom": "sha256-1AUeb7KAgDV/Ny3jgzw3F8aGVlg4pS5GJ3JrGtwwzao="
+  "org/openrewrite/recipe#rewrite-migrate-java/2.19.0": {
+   "jar": "sha256-zYQOdZGs1UNYBiOLx9rwbbYDSCyh3sEryyCnhRa5k0s=",
+   "pom": "sha256-EHMd5/0XuUYeyDjXTHGx6kmKWVKMh5o+G3lOLEwC9sI="
   },
-  "org/openrewrite/recipe#rewrite-recipe-bom/2.8.1": {
-   "pom": "sha256-UhsIRURzoOk+BXcbmOqz/WgEB8mPtt4x6KVvnvUpnGg="
+  "org/openrewrite/recipe#rewrite-recipe-bom/2.14.0": {
+   "pom": "sha256-7RYqIY03wsl3sO7clivw8tt/r043NklSw2F7eFqcjIo="
   },
-  "org/openrewrite/recipe#rewrite-static-analysis/1.4.2": {
-   "jar": "sha256-jQ+HQhy5s65fr8DJVx9zBwelxwc7NENwgkxYbEnP3WY=",
-   "pom": "sha256-JWhucQZ6NSPReV1ZAjkjBbyTEL6hZhHJpRY/JN4mMBo="
+  "org/openrewrite/recipe#rewrite-static-analysis/1.11.0": {
+   "jar": "sha256-6FQHjapKTJXF0TujBF1uLsQREBpCulu+iHW+dY7nfkY=",
+   "pom": "sha256-t7Guq0IH1AThn0AN90ilVJoGyn5F43u5UJtFiYJyO/s="
   },
-  "org/openrewrite/recipe#rewrite-testing-frameworks/2.6.0": {
-   "jar": "sha256-yZeGKnv0lO04nA2wYX2RDbXQHdJ4FKOVtjz1azcPLdA=",
-   "pom": "sha256-PTCTctbxw43Bf4rNg5LD0Etp2oCT/T64CA80/bpZo/I="
+  "org/openrewrite/recipe#rewrite-testing-frameworks/2.13.0": {
+   "jar": "sha256-zd7FNwhsJr5FyT7aAZhFJUjuw407xuV3fpYrGE0rRFI=",
+   "pom": "sha256-8YPVBDTv51qjGXODiWUNS8Hs3k7t5711var8k104GKM="
   },
   "org/openrewrite/tools#java-object-diff/1.0.1": {
    "jar": "sha256-jc8DgdMGxSI86kwKy4Sv1WkexutB4Lajbdooigx+xNw=",
    "pom": "sha256-WB1ijMi/jOggPdk0mFEiFkhqZeiG6KM7lLgZgdWrEe4="
   },
+  "org/openrewrite/tools#jgit/1.2.0": {
+   "jar": "sha256-iouNu32T7tu/kFE7LAiZbWIefeqGwHMUEgpSbPz3Q30=",
+   "pom": "sha256-wdoVtdztMEAZWm/eAe4Jbrcbq/+KPs0Rw51NmChNHQA="
+  },
   "org/opentest4j#opentest4j/1.3.0": {
    "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
    "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
@@ -1969,9 +2016,9 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm-analysis/9.6": {
-   "jar": "sha256-2Sgy18N+3AfGDiVZrGEYsx1kLjN6ZnHty3up+uaO27s=",
-   "pom": "sha256-+j+ZUCHP9PQTkwbmz/7uoHU5EGRA0psZzAanpjahOFA="
+  "org/ow2/asm#asm-analysis/9.7": {
+   "jar": "sha256-e8a8vCE3mUigyMRn+w+GQgbluBj2vAtUaHL1yflBVW8=",
+   "pom": "sha256-nDMIDry2Ma5Pd+ti7We/xAy4cujP0Fishj5EXB3Zc98="
   },
   "org/ow2/asm#asm-bom/9.5": {
    "pom": "sha256-cXVrNd2DfbY4gG8A9Ad+i7Nf6NgL1nToFBowfIEWNb8="
@@ -1984,13 +2031,13 @@
    "jar": "sha256-PDOmSBkQea6urrfBmkmxU5UvnkD+hvusUgVVTd2azZQ=",
    "pom": "sha256-pyqq+N0FGJn6CJ54PsfUgnrE19GHYgHG3uy6qUoNyVY="
   },
-  "org/ow2/asm#asm-tree/9.6": {
-   "jar": "sha256-xD7PF7U5x3fhXae1uGVTs3fi05poPeYoVWfVKDiI5+8=",
-   "pom": "sha256-G8tIHX/Ba5VbtgygfIz6JCS87ni9xAW7oxx9b13C0RM="
+  "org/ow2/asm#asm-tree/9.7": {
+   "jar": "sha256-YvSzvENgRcGstcO6LY7FVuwzaQk9f10Gx0frBLVtUrE=",
+   "pom": "sha256-o06h4+QSjAEDjbQ8aXbojHec9a+EsFBdombf5pZWaOw="
   },
-  "org/ow2/asm#asm-util/9.6": {
-   "jar": "sha256-xjWnQC9Kqb9msvQjDOpiAloP4c1j6HKa3vybGZT6xMM=",
-   "pom": "sha256-UsXB01dAR3nRqZtJqFv506CFAluFFstz2+93yK40AF4="
+  "org/ow2/asm#asm-util/9.7": {
+   "jar": "sha256-N6ZBTTZkGXPxrxBJN8ldbZIbLdtNYSxmxanysT/BQhE=",
+   "pom": "sha256-XQFNjIcNSHGCW9LdtVZ7Ie9trI7Ei7uNu0ZbCzor9FI="
   },
   "org/ow2/asm#asm/9.0": {
    "jar": "sha256-Dfl1dJFK7pL9NJ0MtOAPM0XUWywjngu1DwqQ6tR4iOA=",
@@ -2001,9 +2048,9 @@
    "jar": "sha256-ti6EtZgHKXUbBFjFNM8TZvcnVCu40VhiEzVoKkYPA1M=",
    "pom": "sha256-LJzOuVHMZYbejZoWxnKtPkwwucMjAo16PDNmVg1WJ7E="
   },
-  "org/ow2/asm#asm/9.6": {
-   "jar": "sha256-PG+sJCTbPUqFO2afTj0dnDxVIjXhmjGWc/iHCDwjA6E=",
-   "pom": "sha256-ku7iS8PIQ+SIHUbB3WUFRx7jFC+s+0ZrQoz+paVsa2A="
+  "org/ow2/asm#asm/9.7": {
+   "jar": "sha256-rfRtXjSUC98Ujs3Sap7o7qlElqcgNP9xQQZrPupcTp0=",
+   "pom": "sha256-3gARXx2E86Cy7jpLb2GS0Gb4bRhdZ7nRUi8sgP6sXwA="
   },
   "org/postgresql#postgresql/42.7.3": {
    "jar": "sha256-omRMv7obqhRf9+jI71gqbu16fsTKeS9/BUEivex1Ymg=",
@@ -2025,26 +2072,29 @@
    "jar": "sha256-oIgrglFBkMK6x9GkWYcqdfAF/A8+iLK8A5A2cUbjXbc=",
    "pom": "sha256-SucLPLDCFdaa6sKMkhLmgR+euXiVZ4I0BgiTNCCIDVI="
   },
-  "org/slf4j#jul-to-slf4j/2.0.12": {
-   "jar": "sha256-hPAoZMq4Zv+xlu0gIrG42mgupvs9ShYQaUKeg5HuKXk=",
-   "pom": "sha256-cSxGGjt/ZQhXk27ruv6k8afSqsHlVheuJM4+vjkorEg="
+  "org/slf4j#jul-to-slf4j/2.0.13": {
+   "jar": "sha256-+l7Y8j3yFY0NTVyC+FyuKJ02zDzXt0l97/Wjewt9eHg=",
+   "pom": "sha256-/fhn5qka/IR0hVPTl0qbplH19MRaUZ9rfR6iwjjpMK8="
   },
-  "org/slf4j#slf4j-api/1.7.36": {
-   "jar": "sha256-0+9XXj5JeWeNwBvx3M5RAhSTtNEft/G+itmCh3wWocA=",
-   "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
+  "org/slf4j#slf4j-api/2.0.13": {
+   "jar": "sha256-58KkjoUVuh9J+mN9V7Ti9ZCz9b2XQHrGmcOqXvsSBKk=",
+   "pom": "sha256-UYBc/agMoqyCBBuQbZhl056YI+NYoO62I3nf7UdcFXE="
   },
-  "org/slf4j#slf4j-api/2.0.12": {
-   "jar": "sha256-p5UCuKvfvXIoRqJ2kSJqQIhoLW01ZU+bgOKpzKz37Uc=",
-   "pom": "sha256-Udh5pZmPWCJ0Dc9VIsDtaXGtXEpeowtw9bVGCT5rQmM="
+  "org/slf4j#slf4j-api/2.1.0-alpha1": {
+   "jar": "sha256-mrf/pkYgK0mdBZlaPsgvMbzLelA0XBUU2MtC7IzOo1M=",
+   "pom": "sha256-QirqW+u6gwWzxhT6Zo7SKePJYQkw7PQvhzOO4F4minU="
   },
-  "org/slf4j#slf4j-bom/2.0.12": {
-   "pom": "sha256-SH70mE1wFY9Yw3zodmkxukx+VzdYZYhLdWORv9bQDDk="
+  "org/slf4j#slf4j-bom/2.0.13": {
+   "pom": "sha256-evJy16c44rmHY3kf/diWBA6L6ymKiP1gYhRAeXbNMQo="
   },
-  "org/slf4j#slf4j-parent/1.7.36": {
-   "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
+  "org/slf4j#slf4j-bom/2.1.0-alpha1": {
+   "pom": "sha256-qOgTiZePRAcJJBuYPTHvp4cRO+EbgYwsa82e0wlv1IU="
   },
-  "org/slf4j#slf4j-parent/2.0.12": {
-   "pom": "sha256-fGvEdX5NSZJN3w/sX1zkAvg6bGzz4QUtGVsSgqeFVd4="
+  "org/slf4j#slf4j-parent/2.0.13": {
+   "pom": "sha256-Z/rP1R8Gk1zqhWFaBHddcNgL/QOtDzdnA1H5IO0LtYo="
+  },
+  "org/slf4j#slf4j-parent/2.1.0-alpha1": {
+   "pom": "sha256-zkc1sfnIId4Lkrjb5AsHHG6jIHMuWTVZxupt+WX4c48="
   },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
@@ -2059,9 +2109,9 @@
    "module": "sha256-R6cJH2l8pjEYXtQY8Morhu7wyCqhbRdx3exLLDu3s70=",
    "pom": "sha256-glr3ES49kupDa7DfeMGVFIhfXAFtD8YMiyTUdjoBWhA="
   },
-  "org/testcontainers#testcontainers/1.19.7": {
-   "jar": "sha256-xjfgJnjOvRKjAZqw/QWu9actBCkfC3OPGASZciMSgGw=",
-   "pom": "sha256-cKoV/o9xafOk76fPgfcIpIHMucsuCUe2Qh9ZKwjTDkU="
+  "org/testcontainers#testcontainers/1.19.8": {
+   "jar": "sha256-kYbARUmj3Ks+csxOSx5Yrv19TB8ibcVReL6yMI/oRkU=",
+   "pom": "sha256-F5DDfx3kes2VSHcEDcBMBAcTL1hCND6cyzfaXdDVGco="
   },
   "org/testfx#testfx-core/4.0.16-alpha": {
    "jar": "sha256-d0OENQCPIFYHClNrpQE9YxtPjBJv/1tTpJgh0Ml6dVE=",
@@ -2095,16 +2145,16 @@
   "org/xmlresolver#xmlresolver/5.2.2/data": {
    "jar": "sha256-FzkEvb14O6D6ySxbzAXaXQnwzn7tJDRmZuoKI5Rh+bQ="
   },
-  "org/xmlunit#xmlunit-core/2.9.1": {
-   "jar": "sha256-fnDyPU914F8O558Pa54Tts9R0082xfw6a4OUKd3h7+8=",
-   "pom": "sha256-0n5OKjEqIVR+82BcgS5+YMiuyWTn+WDlDU3Dy2azkBI="
+  "org/xmlunit#xmlunit-core/2.10.0": {
+   "jar": "sha256-P4mwpinT2cymbhX43eXglHhS+kQXK8d+om7fluPk/Pg=",
+   "pom": "sha256-dm2pvAtCrYEk6vJw6zEgRBdaZWCSkc8coSxXg3iemA0="
   },
-  "org/xmlunit#xmlunit-matchers/2.9.1": {
-   "jar": "sha256-uAyzm0wip1yGgQbGJoG/K64aWB9D82s1x74qz52d1GY=",
-   "pom": "sha256-EuxNwYrSDy5ojDCKgHWYl4ZE8T2bsTrqkDKlUEvQIK0="
+  "org/xmlunit#xmlunit-matchers/2.10.0": {
+   "jar": "sha256-Nzmh/rNW64iGq+RdMGn8DZ5zBBfsEq4ycbmPIs7oteA=",
+   "pom": "sha256-V1t1RXnrcuq51SVniddqK8poItTSBy7JmBNkM7XePP0="
   },
-  "org/xmlunit#xmlunit-parent/2.9.1": {
-   "pom": "sha256-1+RY+9XGRFBIeOX7zglLHTB402mn/uF93ezj0Zn9qsA="
+  "org/xmlunit#xmlunit-parent/2.10.0": {
+   "pom": "sha256-XOnCkW1QdlQJ78IKgQf5jvF3BAzr4LG4VwSI4h0JYcc="
   },
   "org/yaml#snakeyaml/2.2": {
    "jar": "sha256-FGeTFEiggXaWrigFt7iyC/sIJlK/nE767VKJMNxJOJs=",
@@ -2115,22 +2165,19 @@
    "module": "sha256-jMj9dmUna3xQ+fSqQtV4t40JKzy8ts0F/TKffE36A40=",
    "pom": "sha256-McjawxJZPkNy5BS90l5/ggozTuwD/itb0p4daocwRKg="
   },
-  "tech/units#indriya/2.1.2": {
-   "jar": "sha256-KGUPPEehW1AM1XkXaZKqWfbcQwqEKQqd7Svhly0r/eA=",
-   "pom": "sha256-ydZchn1fU9Z4XogcMASiwBCmk9EcCT8y03eiwHWxz9c="
-  },
-  "tech/uom#uom-parent/2.1": {
-   "pom": "sha256-iIrWpNud30ZNQcX1Jf0E95C5yTmoEPEWskVBw6ndFpM="
+  "tech/units#indriya/2.2": {
+   "jar": "sha256-W2Hq/WP9I1iY3qDl5hTpY2ydd4NwWgyfF5TdB+OoSzU=",
+   "pom": "sha256-L0bY3lgl6rPDvJhMRUc3nlvOYGYabWMvjw7PFRwa9R4="
   },
-  "tech/uom#uom-parent/2.1.1": {
-   "pom": "sha256-rNe3raemg444OLgoG3V4Hoo+mKSZm79kjwsNiBHXSe0="
+  "tech/uom#uom-parent/2.2": {
+   "pom": "sha256-r+BsBrxk+tTcsiqyq2pyyLRnH5abuU90KyRqxP9Vmjo="
   },
-  "tech/uom/lib#uom-lib-common/2.1": {
-   "jar": "sha256-YYJfVNYd2pvalSU7QHZTvhz5/ZuUHaNGLJSjsW8rHIg=",
-   "pom": "sha256-ZyShzOK9EVWuZmGJ5j6Hzyu2tScCqxqLZsgY18dufvg="
+  "tech/uom/lib#uom-lib-common/2.2": {
+   "jar": "sha256-oB7OHCNrexWkMbA4O93fBtxteoUpDppitjkE4eTg3A0=",
+   "pom": "sha256-ndT8yLY75Zvu29WHZwLYLUQ5ySpxgU9TrkL0p/SohNA="
   },
-  "tech/uom/lib#uom-lib/2.1": {
-   "pom": "sha256-x71alqfCcTCj8zlti6X9PO7yPTE9k8wAexFAKlJzjbY="
+  "tech/uom/lib#uom-lib/2.2": {
+   "pom": "sha256-EUCfWa/BJ74iyO5VCUNHZPSB5mX3FMBz5HGciB0oM8k="
   }
  },
  "https://sandec.jfrog.io": {
diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
index e35decacd0e8..5c4184b330a4 100644
--- a/pkgs/by-name/ja/jabref/package.nix
+++ b/pkgs/by-name/ja/jabref/package.nix
@@ -8,28 +8,25 @@
   unzip,
   xdg-utils,
   gtk3,
-  jdk21,
+  jdk25,
   openjfx25,
-  gradle_8,
+  gradle_9,
   python3,
 }:
 let
-  jdk = jdk21.override {
-    enableJavaFX = true;
-    openjfx_jdk = openjfx25;
-  };
-  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
-  gradle = gradle_8;
+  jdk = jdk25;
+  openjfx = openjfx25;
+  gradle = gradle_9;
 in
 stdenv.mkDerivation rec {
-  version = "5.13";
+  version = "5.15";
   pname = "jabref";
 
   src = fetchFromGitHub {
     owner = "JabRef";
     repo = "jabref";
     rev = "v${version}";
-    hash = "sha256-inE2FXAaEEiq7343KwtjEiTEHLtn01AzP0foTpsLoAw=";
+    hash = "sha256-tM9o68ah1Nvjcul6A5bVzGecrymql19ynX2fuFqzhk0=";
     fetchSubmodules = true;
   };
 
@@ -55,12 +52,21 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # Disable update check
     substituteInPlace src/main/java/org/jabref/preferences/JabRefPreferences.java \
-      --replace 'VERSION_CHECK_ENABLED, Boolean.TRUE' \
+      --replace-fail 'VERSION_CHECK_ENABLED, Boolean.TRUE' \
         'VERSION_CHECK_ENABLED, Boolean.FALSE'
 
     # Find OpenOffice/LibreOffice binary
     substituteInPlace src/main/java/org/jabref/logic/openoffice/OpenOfficePreferences.java \
-      --replace '/usr' '/run/current-system/sw'
+      --replace-fail '/usr' '/run/current-system/sw'
+
+    substituteInPlace build.gradle settings.gradle \
+      --replace-fail 'jitpack-SNAPSHOT' '33f60fd812'
+    substituteInPlace build.gradle \
+      --replace-fail 'baseDir' 'baseDirectory' \
+      --replace-fail 'com.tobiasdiez:easybind:2.2.1-SNAPSHOT' 'org.jabref:easybind:2.3.0' \
+      --replace-fail '22.0.1' '25' \
+      --replace-fail 'VERSION_21' 'VERSION_25' \
+      --replace-fail 'JavaLanguageVersion.of(21)' 'JavaLanguageVersion.of(25)'
   '';
 
   nativeBuildInputs = [
@@ -114,13 +120,19 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
+    DEFAULT_JVM_OPTS=$(sed -n -E "s/^DEFAULT_JVM_OPTS='(.*)'$/\1/p" $out/bin/JabRef | sed -e 's/"//g' -e "s|\$APP_HOME|$out|g")
     rm $out/bin/*
 
     # put this in postFixup because some gappsWrapperArgs are generated in gappsWrapperArgsHook in preFixup
     makeWrapper ${jdk}/bin/java $out/bin/JabRef \
       "''${gappsWrapperArgs[@]}" \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
-      --add-flags "-Djava.library.path=$out/lib/ --patch-module org.jabref=$out/share/java/jabref/resources/main" \
+      --add-flags "-Djava.library.path=${openjfx}/modules_libs/javafx.graphics:${openjfx}/modules_libs/javafx.media:$out/lib/ \
+        --patch-module org.jabref=$out/share/java/jabref/resources/main" \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          xdg-utils
+        ]
+      } \
       --add-flags "$DEFAULT_JVM_OPTS"
 
     # lowercase alias (for convenience and required for browser extensions)
