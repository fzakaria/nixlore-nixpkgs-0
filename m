From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stirling-pdf: 2.8.0 -> 2.10.1
Date: Fri, 29 May 2026 19:10:17 +0000
Message-ID: <525682.patch.75f22aaeaaac@nixpkgs.nixlore.dev>
In-Reply-To: <525682@nixpkgs.nixlore.dev>
References: <525682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525682/commits/75f22aaeaaac451020cbdd966d14a56c16bfa57c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8f218eef6a6b11f9a1830bbffc0d4a2b13123478)
---
 pkgs/by-name/st/stirling-pdf/deps.json        | 2409 ++++++++++-------
 .../st/stirling-pdf/fix-cargo-lock.patch      |   33 +
 .../st/stirling-pdf/fix-desktop-file.patch    |   22 -
 pkgs/by-name/st/stirling-pdf/package.nix      |   67 +-
 4 files changed, 1544 insertions(+), 987 deletions(-)
 create mode 100644 pkgs/by-name/st/stirling-pdf/fix-cargo-lock.patch
 delete mode 100644 pkgs/by-name/st/stirling-pdf/fix-desktop-file.patch

diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
index faa87456b6de..047791732301 100644
--- a/pkgs/by-name/st/stirling-pdf/deps.json
+++ b/pkgs/by-name/st/stirling-pdf/deps.json
@@ -113,45 +113,45 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.1.0": {
-   "pom": "sha256-WLC07UmzsZBytVxxEcCZGgf5ttIHCa+KpHDHFBFK+/s="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.4.0": {
+   "pom": "sha256-qJGqi+ZCZ2IVBb6uY6jeAqGACX3PO/wnBZ38b510pEA="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.1.0": {
-   "jar": "sha256-89LYSdUlL9w2kqm55VXg7SxLb2ISBEu/iFonhHpS+h0=",
-   "module": "sha256-Z7AlfzG54dXdmkFpIp+Zl6mccsH5QM+o5TwHK7jrzP0=",
-   "pom": "sha256-CKFyPQwSnRRNZKeUG3eck1qzHVqOC9diYKlfiWF6Kz8="
+  "com/diffplug/spotless#spotless-lib-extra/4.5.0": {
+   "jar": "sha256-dU+ATAnfouuNU5YzEdK+aPG0pWIQEdy1UNcC6tKGUdk=",
+   "module": "sha256-Bf7t0gVQynxXCeUc7zgpPFADpcx/qrdU6dusW3Vd4KU=",
+   "pom": "sha256-UPJN+KOGtZ48rS2ylhjHOYgEgZAQYENCsX5jxubdPGU="
   },
-  "com/diffplug/spotless#spotless-lib/4.1.0": {
-   "jar": "sha256-2dXlznJKQHHDttlkM3RPO2mifGbg8tftNyt6HfYSwKE=",
-   "module": "sha256-TLc9TXvNjHtrvzCPcp1Mt5zM3MbX03zJN5rJiHB+GtM=",
-   "pom": "sha256-84OKz/iMtyW1zZAQrp6Dr2ulEd/7ryTJ2UegxaGfcos="
+  "com/diffplug/spotless#spotless-lib/4.5.0": {
+   "jar": "sha256-mM2f5ktjmNp6kPL9kG7wq8Gg5tZvUZ/mrwilhde7bak=",
+   "module": "sha256-AlNtIagrdaWmOaPNQWCgg5oanDXy3EwP9FJBtHafXTU=",
+   "pom": "sha256-SvSliKd1rChPrVC/EUkkZwAE9rgKCSkT9QSOb9Gj2fI="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.1.0": {
-   "jar": "sha256-50Jhlu33nAm6ijVLoVdIogqUo63nzFH/hy4rqDxZWME=",
-   "module": "sha256-iSv7fB4a8yrjtFj9qVOJ9WQYay1MzWIJcEb8aQzUmmg=",
-   "pom": "sha256-NTKvUMPFnvvGcJGqfAyDROj4u3wEqg8Yrd2rzQWR7qA="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.4.0": {
+   "jar": "sha256-oHy1L8S4IhcWeW63AyMQakSjMZ7Itk5ugFb+gn+UOLo=",
+   "module": "sha256-lQhXXODePA1p+l+xrTWo2/iQKuoQVe/E0328FjyHMmc=",
+   "pom": "sha256-d0glMskp8EZGF/iXUT/CJNeuMlFeNIKaPO3F5WlH59s="
   },
-  "com/fasterxml#oss-parent/70": {
-   "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
+  "com/fasterxml#oss-parent/75": {
+   "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
-  "com/fasterxml#oss-parent/73": {
-   "pom": "sha256-SG2NomL0LJwA8+fP/xRxRzNHz8ae3X8GT8lxlN4p1m4="
+  "com/fasterxml#oss-parent/79": {
+   "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-parent/2.20": {
-   "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
+  "com/fasterxml/jackson#jackson-parent/2.21": {
+   "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.20": {
-   "jar": "sha256-lZov+y1ZFDb1Hxg8alIfyJNHkS9xG/DK4AjN8EXZUxk=",
-   "module": "sha256-wHDxTsg1jQlcAurootZcsAzLoOXFqnOwASlDM/5GiXE=",
-   "pom": "sha256-TXQMRHjdCNCJ7NxtBjIopVoRp+jkl9pDOPhy+BFXlKQ="
+  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
+   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
+   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
+   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/github/jk1#gradle-license-report/3.0.1": {
-   "jar": "sha256-EV7wwu5CsShScbtbJA3hH5gKf6ECG1rhyfnPvkh1aqo=",
-   "module": "sha256-eCU2OnEOtLJ6EXhHHmvDHLaQPAmSmVAdaqV2FAkEGM0=",
-   "pom": "sha256-pgJglYTpLkGbQbB/8g13lwne95nGPBdduKFlLZtSKTY="
+  "com/github/jk1#gradle-license-report/3.1.2": {
+   "jar": "sha256-usYblgjaDRDRS+dHknUJ1xkjxQXLFunIBatR53gv2jg=",
+   "module": "sha256-g/wB/sH7gX2Zk3PDolzmr7HVCDGY28D9LOJwgdF6rBM=",
+   "pom": "sha256-PdcOs3qnhw3Lu3FhPsrJsQCf0gu5bZ6qnYbyyiUCGvc="
   },
-  "com/github/jk1/dependency-license-report#com.github.jk1.dependency-license-report.gradle.plugin/3.0.1": {
-   "pom": "sha256-KtyjUQ4ziZELZTZTPXXBpROgyE/hKV/KWLVlBrTh9OY="
+  "com/github/jk1/dependency-license-report#com.github.jk1.dependency-license-report.gradle.plugin/3.1.2": {
+   "pom": "sha256-DtyZC8qthXD2Ek0T89Mzmyc8EUdsl9r0kiBNEKh9WMA="
   },
   "com/github/psxpaul#gradle-execfork-plugin/0.2.0": {
    "jar": "sha256-609z3xPuJPsZUuCpBUxWGO8H8NYjhr+tGgSZDfDLOmU=",
@@ -207,9 +207,9 @@
   "commons-codec#commons-codec/1.17.1": {
    "pom": "sha256-f6DbTYFQ2vkylYuK6onuJKu00Y4jFqXeU1J4/BMVEqA="
   },
-  "commons-codec#commons-codec/1.19.0": {
-   "jar": "sha256-XDiB5PVWhV6cUykn7gyd/elMxmdg1YBcAxpZiHBwr18=",
-   "pom": "sha256-4PMmn6I94MgxMMVln1+VFMxUIsC830Xy6uAEp4ufyjQ="
+  "commons-codec#commons-codec/1.20.0": {
+   "jar": "sha256-avZllfn2p7tYzmZRjWiI1AtUfDZtImLwZnbu4ZUo/2Y=",
+   "pom": "sha256-r/ZFxYzUGsUYTZds6O443laU2Zq4dk1u5/FPcOrV+Ys="
   },
   "commons-io#commons-io/2.16.1": {
    "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
@@ -325,6 +325,9 @@
   "org/apache/commons#commons-parent/85": {
    "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
+  "org/apache/commons#commons-parent/91": {
+   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
+  },
   "org/apache/commons#commons-parent/92": {
    "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
@@ -367,16 +370,16 @@
    "jar": "sha256-gs86Kvdmw7yHT202ufIKi5mo8Jdi3HduiiJ6Rdjaqvs=",
    "pom": "sha256-yHzwb1qsRlY4Dx1EGyRZ++Bm7IErKUab0LP8uLsgV0o="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.4.0.202509020913-r": {
-   "pom": "sha256-1TcU7SZJuBcyiPZUBeVPvvdRZWuRSAxUWfTcAZIAJHI="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.5.0.202512021534-r": {
+   "pom": "sha256-fjiAaoU2kaSdsW6sg2/mtiYnaUOxCLZ3VKPVx0D7vA4="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.4.0.202509020913-r": {
-   "jar": "sha256-m8fPLQQAoTDjQF5K6ceHddm9sQNwmNALLY6nlDbzp/M=",
-   "pom": "sha256-XwwOLNvW14gwL6hLKNDFOKBjNLoIEvxkJSBQkHIi0ws="
+  "org/eclipse/jgit#org.eclipse.jgit/7.5.0.202512021534-r": {
+   "jar": "sha256-FZe8eKjYwBFpdtRqlIcqLMKGVnDrpNsLn1GBGzSTbXI=",
+   "pom": "sha256-bJVN/BDxwwG9uiXT1jCfd0eYBDY891VuUei7NxRVXGQ="
   },
-  "org/eclipse/platform#org.eclipse.osgi/3.23.200": {
-   "jar": "sha256-jZQFjq0/RlGQAWaSSmd8O+tumW8HL6vzhf/dcFELxJM=",
-   "pom": "sha256-py2jWv3kgc2hDp2UsxpUwbkKe2hQqt5MmtnpVtdIWtA="
+  "org/eclipse/platform#org.eclipse.osgi/3.24.100": {
+   "jar": "sha256-0g+JIDBZb7wsJdoArNvSdQ93zv1oE2wzo+J5uJSYZ6g=",
+   "pom": "sha256-+U4i9QNmKcxz7AM41+C5wFx2g70TZ4wWa8p/fIfm+oE="
   },
   "org/gradle/toolchains#foojay-resolver/1.0.0": {
    "jar": "sha256-eLhqR9/fdpfJvRXaeJg/2A2nJH1uAvwQa98H4DiLYKg=",
@@ -475,23 +478,30 @@
    "module": "sha256-tAH9JZAeWCpSSqU0PEs54ovFbiSWHBBpvytLv87ka5M=",
    "pom": "sha256-TQMpzZ5y8kIOXKFXJMv+b/puX9KIg2FRYnEZD9w0Ltc="
   },
-  "org/slf4j#slf4j-api/1.7.36": {
-   "jar": "sha256-0+9XXj5JeWeNwBvx3M5RAhSTtNEft/G+itmCh3wWocA=",
-   "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
+  "org/junit#junit-bom/6.0.3": {
+   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
+   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
+  },
+  "org/slf4j#slf4j-api/2.0.17": {
+   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
+   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
+  },
+  "org/slf4j#slf4j-bom/2.0.17": {
+   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
-  "org/slf4j#slf4j-parent/1.7.36": {
-   "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
+  "org/slf4j#slf4j-parent/2.0.17": {
+   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
-  "org/sonarqube#org.sonarqube.gradle.plugin/7.2.2.6593": {
-   "pom": "sha256-0aZoW5g6MbZWs9Ztbn+zdjx7fpVotMZGBtzOkkUjRvo="
+  "org/sonarqube#org.sonarqube.gradle.plugin/7.2.3.7755": {
+   "pom": "sha256-e5or+2t5KfeJ3SxylWm6fLpfyFcr2OmnLGQnnaKZ8Og="
   },
   "org/sonarsource/parent#parent/86.0.0.3040": {
    "pom": "sha256-bDSnDP5S0eF/PCLHVeLkXtegI6hR7rOqxtjMMDdC5Dw="
   },
-  "org/sonarsource/scanner/gradle#sonarqube-gradle-plugin/7.2.2.6593": {
-   "jar": "sha256-bk27tTw2E0R8XOR+Hdfm34pdBuTlzpaQYIO2Z5EzY8I=",
-   "module": "sha256-JXmpX+lAVj8sIFXZTy5i0z2DFP4E8nof9eZaUZpjSp0=",
-   "pom": "sha256-gT0yfWWWrbo/kR5Bcn4+2DEMEwflwbNhy2UWrlaHsPo="
+  "org/sonarsource/scanner/gradle#sonarqube-gradle-plugin/7.2.3.7755": {
+   "jar": "sha256-YkSwjtyfhrP6+l84OhL9KV3uA8o/rRPERT3Wkiuv1FI=",
+   "module": "sha256-PwCR5vkaMyBzWze6F6xtY8NlRRwHC/Mou6L4EU92fs8=",
+   "pom": "sha256-xSf5JouQ/1Y5YkvOAwnbMiU6fEzHHRdCL0vLxuM5szo="
   },
   "org/sonarsource/scanner/lib#sonar-scanner-download-cache/4.0.1.1587": {
    "jar": "sha256-1kzCzuRsSP/6yJ7mipvjyTSEsAsBxyHRHLcJqlmgHAE=",
@@ -525,28 +535,28 @@
   "org/springdoc/openapi-gradle-plugin#org.springdoc.openapi-gradle-plugin.gradle.plugin/1.9.0": {
    "pom": "sha256-tl5WbBE1MB1a3ZBIt2+eSkYygpKKJ27CMFDL64QIWd0="
   },
-  "org/springframework#spring-core/7.0.5": {
-   "jar": "sha256-dox6MzPdozICiyCtklwv3TyJ7616Haq2XrK+t2LjvD4=",
-   "module": "sha256-Vzycajt6Jtj3RkV5S3vMUjtZgshwbEZAVvyKQpb869k=",
-   "pom": "sha256-sZvCFRrUzT1q+cO+vRdTnrfJGZavgVRZhEYcvXPKKkY="
+  "org/springframework#spring-core/7.0.7": {
+   "jar": "sha256-nhwT7W1pACqufrxLfS0dB+MJATovu2OrJmvqhgEil4U=",
+   "module": "sha256-kGfzR6oMhumLbEslGecUGTbBfWAplzHukM43Rsu+Xcw=",
+   "pom": "sha256-QQ754R/UyLt8a0dUd/Pv4nWIVg0Ye9yHVuYDxGDeuUY="
   },
-  "org/springframework/boot#org.springframework.boot.gradle.plugin/4.0.3": {
-   "pom": "sha256-H6v3HtC/bsNnHNQl5cyQgfcg+ScusWbhDZ5CAs6k7v0="
+  "org/springframework/boot#org.springframework.boot.gradle.plugin/4.0.6": {
+   "pom": "sha256-4+sOFkMkNrOV1dQwWs8xfpOPdAfwauPHxBkPWArC8gY="
   },
-  "org/springframework/boot#spring-boot-buildpack-platform/4.0.3": {
-   "jar": "sha256-jnVZC2vCtxuuED6XdVm++u8lrhPQvMrzDqhCncqpqGw=",
-   "module": "sha256-e3OcJfSZwJRSEb7HSEyzAhqXDCQB0iKiaL/SgprX1Fg=",
-   "pom": "sha256-PMuhnQjJok0kv3hVZcqGxaURLkk2OqTVhkiSFobPnx8="
+  "org/springframework/boot#spring-boot-buildpack-platform/4.0.6": {
+   "jar": "sha256-j/N2kGNO4DXr36p2WPuG8WUkW/377ifBVJ7WkI1LYm4=",
+   "module": "sha256-7+V2Nib4OP50aZ9Zkc8/22iVuvCI+g83NYjHUJnofEo=",
+   "pom": "sha256-fxwjdeGy+ulXqVZuEx0TJNTHQ0hu1Z1mN95e/6aCVg4="
   },
-  "org/springframework/boot#spring-boot-gradle-plugin/4.0.3": {
-   "jar": "sha256-PoVg7C64vtyorBUflxqfYotkxDPxpMG51isw/DkqYCE=",
-   "module": "sha256-rrZ9yzFKh4y5xvnpZ9+xUzOJsOSfIUIV1YJ2l+G6lgE=",
-   "pom": "sha256-7U1j+l9MlZIly9M0gFVHDetu86skUYcJ4uMvGvRJ3c4="
+  "org/springframework/boot#spring-boot-gradle-plugin/4.0.6": {
+   "jar": "sha256-J2O/GJdVwmCdF+sjLN+FXy/7AH4s5jbDxJ9BvEDPCAI=",
+   "module": "sha256-qXQ8xyJsvvxPpH2eLMD8xC1KYq0T/mETl5nX99vUamc=",
+   "pom": "sha256-FOE5jnVqmQ48zs6bZhmJWK6m/SLnOcrOzUEhOg2ljE4="
   },
-  "org/springframework/boot#spring-boot-loader-tools/4.0.3": {
-   "jar": "sha256-61KawYnCEytn8jNhkawCg+s5Yhv9wBQkU+d5XuJX99M=",
-   "module": "sha256-DO+MfzMmLzVdA+KSagbwT9ssOzMX54J1sdZ7pgb47cs=",
-   "pom": "sha256-j9ZZ0ef7gbreM0tNZhYCxS0YfPcdaMNcBcOtto0wScY="
+  "org/springframework/boot#spring-boot-loader-tools/4.0.6": {
+   "jar": "sha256-dstUuX82mde8Zm1lsH2EhH4TPAgO2cRk02VJLOArMNA=",
+   "module": "sha256-GIC2E43VKUlfSdZURrVErUJfRgjLMDIjU0oNBk0vVf8=",
+   "pom": "sha256-8nDiGPt5lR3IXDWd1p2WV7WcVDn+ySKT99cFiGySNT4="
   },
   "org/tomlj#tomlj/1.0.0": {
    "jar": "sha256-Mml8dWeykhxHNnioILE/xkcAqoe7FFdu60jQ7VhHz9Q=",
@@ -556,21 +566,21 @@
    "jar": "sha256-IRswbPxE+Plt86Cj3a91uoxSie7XfWDXL4ibuFX1NeU=",
    "pom": "sha256-CTvhsDMxvOKTLWglw36YJy12Ieap6fuTKJoAJRi43Vo="
   },
-  "tools/jackson#jackson-base/3.0.4": {
-   "pom": "sha256-bLWTmjOUsy9wEeFSFY9uAql5xmE46if/j01qLcnQYAU="
+  "tools/jackson#jackson-base/3.1.2": {
+   "pom": "sha256-cLeSujP055WEWZ0gJt89RjdNbDcOFVWE4g3bqYLsKrk="
   },
-  "tools/jackson#jackson-bom/3.0.4": {
-   "pom": "sha256-Jr5k2Yj1MyYLcR7jp9t1nJ5EAq6K48UMIx+QnvIkP6M="
+  "tools/jackson#jackson-bom/3.1.2": {
+   "pom": "sha256-vg5eRYB/TeVRTR55M/rPc4gSGz3ZvzGjqz+HogBlCqI="
   },
-  "tools/jackson/core#jackson-core/3.0.4": {
-   "jar": "sha256-4HQo3zxgj5CjnwMNFHVc6lFLlE6BSLL5XJUh4ILGlZs=",
-   "module": "sha256-guPo6QKYSMao5XtBrV5evKq613X2T0egol/guJZY9gI=",
-   "pom": "sha256-921CDkXcjyHDNx+wkMBSHR382c49Nt1rMC38xFZmAtk="
+  "tools/jackson/core#jackson-core/3.1.2": {
+   "jar": "sha256-u7AHY/WZjwOibyHkftUA8lPH/FwVj6PopB2/l6p0Fv0=",
+   "module": "sha256-nTb0dEnZ6TnNEHcOTaPYVc6h9KbSfVBJX3YQTp07n24=",
+   "pom": "sha256-PHY46PnAnIkkT3coVSEJNvC5rmAHlUl9as3tpyOn6rk="
   },
-  "tools/jackson/core#jackson-databind/3.0.4": {
-   "jar": "sha256-vSFZk5tBNlFBW7nE4I8UqsdXSACK+buVhVkYo72SR00=",
-   "module": "sha256-BS3OOXvRtl+SOxP81wjZ/u7R2oLM6BbznhAv7EXJHk4=",
-   "pom": "sha256-R/2nj2mX5wSLCl5HOKHKQ3lEPqV7P94wmpHACyLwTYM="
+  "tools/jackson/core#jackson-databind/3.1.2": {
+   "jar": "sha256-CjZrHC9jIeRmwpcIR7ElGl3HIBtoDzIFlCMLd7/I3bI=",
+   "module": "sha256-6JInXdaRVAn7PJRIAyB5rZZfTtQtVb9wqCLcV9UtcpY=",
+   "pom": "sha256-GxCSzDO5UFxRbaSGyP93X283q/tpiqIec7QWocqA8lQ="
   }
  },
  "https://repo.maven.apache.org/maven2": {
@@ -593,17 +603,17 @@
    "jar": "sha256-j3AzxXm5n6DZ1t3LlEiHW15LV3w1AAInjORpl9Z4tzc=",
    "pom": "sha256-cZEYGCECwlM+kqL2fANRAmTmFgVxpzishj51cSQXMj0="
   },
-  "com/bucket4j#bucket4j_jdk17-core/8.16.1": {
-   "jar": "sha256-02+TX59P1X+q/Y8/un4Ja0TXpSvpNrSCBXq1Kp0wzYs=",
-   "pom": "sha256-FaruBy3wO24iz1qZQRu4k+ucbIuMO5Gnis30+YbBN2g="
+  "com/bucket4j#bucket4j_jdk17-core/8.18.0": {
+   "jar": "sha256-DOjQqUKkmM6iYAb3Sub9G+1pUnJg3TuJeN8Z/haia4U=",
+   "pom": "sha256-ZIEK/GLmDET5YYHtnXSjAVA0QMX+y9WWtBfd+U16nUE="
   },
   "com/coveo#saml-client/5.0.0": {
    "jar": "sha256-cgI4UPOCtJ2FbfvKbBKym87l6gmJQEQleG4UbkuUXIo=",
    "pom": "sha256-rGVzfL3JyqjoTXZ4A1TVHUPAsV6oF7HOXAlr/4wMR7Q="
   },
-  "com/drewnoakes#metadata-extractor/2.19.0": {
-   "jar": "sha256-5Ru0VO0I6iv8w60UfQiK0apzqZngByVj+K5QAhovyts=",
-   "pom": "sha256-fqXDxPtl2ERBve2oMsDprgToozurEcr4J6tOWXtjsu0="
+  "com/drewnoakes#metadata-extractor/2.20.0": {
+   "jar": "sha256-eUgywoxmmTaSz4Pj6swoBDAImkzW5gDU4UnM1iopHJE=",
+   "pom": "sha256-BRA8bPq+qfXiXFG75aUKaWt5d2LZaL+9T6YARddihJM="
   },
   "com/fasterxml#classmate/1.7.3": {
    "jar": "sha256-dfvaRUVvEj+24gKKYYlELY0HMLNXrc5MCm1+eJ9wZps=",
@@ -612,72 +622,66 @@
   "com/fasterxml#oss-parent/68": {
    "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
-  "com/fasterxml#oss-parent/70": {
-   "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
-  },
-  "com/fasterxml#oss-parent/73": {
-   "pom": "sha256-SG2NomL0LJwA8+fP/xRxRzNHz8ae3X8GT8lxlN4p1m4="
-  },
   "com/fasterxml#oss-parent/74": {
    "pom": "sha256-FB448HLnvYdAaGPHRGN6Y9Jf5jqYwQPTm4NedPzBbp0="
   },
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
-  "com/fasterxml/jackson#jackson-base/2.20.2": {
-   "pom": "sha256-2h3M8cF7Sx/XPEiKaRH93ekBcrRvgbbdbUchrAgzDfQ="
+  "com/fasterxml#oss-parent/76": {
+   "pom": "sha256-EJ5sUm6y29o6GyFwD+xL4t2rJABaufH4Cqk0WRodi+s="
+  },
+  "com/fasterxml#oss-parent/79": {
+   "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
+  },
+  "com/fasterxml/jackson#jackson-base/2.21.2": {
+   "pom": "sha256-OMeJjHY7iZH/+9dpRZly4Bdr8MUFxzlRjHD3xX0W7tc="
   },
   "com/fasterxml/jackson#jackson-bom/2.19.1": {
    "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
   },
-  "com/fasterxml/jackson#jackson-bom/2.20.1": {
-   "pom": "sha256-DGRn7UyMc5JSTOcDymzj7YhZbuw5DxOwwmTy+WEwilQ="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.20.2": {
-   "pom": "sha256-izQ6yh3LT3KLlMxzgxmYMOPTorDQdzQ3h+7iIAkYtB4="
+  "com/fasterxml/jackson#jackson-bom/2.21.1": {
+   "pom": "sha256-jXx43eEPTQjnKWzvCEzzC3etzqejbiPRUgeT/exj/yg="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.0": {
-   "pom": "sha256-KLBsTl9RMwxPztKzvWGUGIz9I3Bo6hflkhORZFN3If8="
+  "com/fasterxml/jackson#jackson-bom/2.21.2": {
+   "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
   },
   "com/fasterxml/jackson#jackson-parent/2.19.2": {
    "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
   },
-  "com/fasterxml/jackson#jackson-parent/2.20": {
-   "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
-  },
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.20": {
-   "jar": "sha256-lZov+y1ZFDb1Hxg8alIfyJNHkS9xG/DK4AjN8EXZUxk=",
-   "module": "sha256-wHDxTsg1jQlcAurootZcsAzLoOXFqnOwASlDM/5GiXE=",
-   "pom": "sha256-TXQMRHjdCNCJ7NxtBjIopVoRp+jkl9pDOPhy+BFXlKQ="
+  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
+   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
+   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
+   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.20.2": {
-   "jar": "sha256-YbhaQbvDM+bbO3ck1an/UBHsX56xzuQeYiQgvG4OQTE=",
-   "module": "sha256-sYxSWUiGF4L+YKs7Z7fAYj8BCGZdSHPoXKCVwZBMRC4=",
-   "pom": "sha256-Hvbw4LWflUdfUMcGuUPw9AKZM8KUd1bfV2MVIIJ8n0k="
+  "com/fasterxml/jackson/core#jackson-core/2.21.2": {
+   "jar": "sha256-EuhlWxACZ7RNDxTQGx9QgqUQXmFhdNxDB74adh6SQHs=",
+   "module": "sha256-mO7k69IcgrUmtDiIjgOta245Zvxucizk433UWQ0+Sic=",
+   "pom": "sha256-urDlWZZJzLWrIanPnS5XGS3h5I5tI1JNwlPWL8c8ljQ="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.20.2": {
-   "jar": "sha256-EZVz/GzrJbJrsDK7WIjn/YpOkzmHloo4glOgF9rLXlQ=",
-   "module": "sha256-AZgSiK3esDDuVzZeueuGxmW3QCStl/EhvgaSFV7s6Fw=",
-   "pom": "sha256-lENiw258gC/9Y7MgVi3skwEMhobnqzRddIGgxBJDdb4="
+  "com/fasterxml/jackson/core#jackson-databind/2.21.2": {
+   "jar": "sha256-jJgvAfFI2AXwqqwjOQESRHV+DffG/4lR8vo/QzuO2Ek=",
+   "module": "sha256-qODdfyv9PgmoyLc0nGEFb96cuGL4ZOvG8jGT5fYIXzg=",
+   "pom": "sha256-z44OzcNfAtoG4n9BV2ALqddknFJy5Na3le8qQvBwomI="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.20.2": {
-   "jar": "sha256-pitcqgneC5fkMtAMdZuLJBeRJEvqDoLWSxRra0kPd58=",
-   "module": "sha256-ms2p4hxHgeHIYpjkEpfZvxX7kjJ1qQ+CPux4pcThxzI=",
-   "pom": "sha256-Sd0bFAMmAn3uHCRqWwjwGZEdaxPCPQC9H/H8cQP6XYI="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.2": {
+   "jar": "sha256-0lVRgS+gwU83yrqpQB5j6tzqQs42MRGDr1Yi1byKG8c=",
+   "module": "sha256-Nbv6GN5I02+t9tOAcCICiJ27gVOEFFHTiTs/tZhUkCQ=",
+   "pom": "sha256-sUrUxGmsJiW4G4TTD/2hSKF0QiUI+DfHIbgIDfqfkYI="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.20.2": {
-   "pom": "sha256-uJ9hJjw2ipUFbIeWVWuZAbupKiZ/fZ2WhL5nJOo4GUI="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.2": {
+   "pom": "sha256-Z6nrQDTygtv09Ht5iBKUG+OJxgFLCdz02MJMp42fPpU="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.20.2": {
-   "jar": "sha256-/1laPPAJolZwyS0vaTnj/+1M2zfLoNBPYZ5+1Dzouhs=",
-   "module": "sha256-xE++kmmtbMtw3gmf9fq2d6Te/LtiW7zhQCgFnRS0CHY=",
-   "pom": "sha256-eW8zaKlRawvRBQ6CiZm3JzhD0FrBOEmATFxDSGlYMEg="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.2": {
+   "jar": "sha256-oIPVfNHEoo/vzGvQcXQHeet/wcIqPBtARRtUd8RD8C8=",
+   "module": "sha256-OWVxUJp9tlv6x3emWatjRdujgYbax/yrWuizVVOYy94=",
+   "pom": "sha256-0Fd4iCjfgV6Y4BjJsAQBoR4boyctNNmEdqc2rG2X734="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.20.2": {
-   "pom": "sha256-0TLemnPo0XcwvbbLj1DBJAs4781JX+REDBN6TUmLWPY="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.2": {
+   "pom": "sha256-T0KMISebw0vUTVHCeWdB53r9f523/0qTGkPHsBocRZU="
   },
   "com/fathzer#javaluator-parent-pom/1.0.1": {
    "pom": "sha256-YRV0qFwGU9vwoDS7iJ9LrCZr0oZz6EZ2w2o6TNqWLfg="
@@ -719,10 +723,10 @@
    "jar": "sha256-B/tuOjBAEiuEbF5SUgAzF1wyUeLsiDDfgvh8sh84i7E=",
    "pom": "sha256-jQd0KBAHliclrx93swfN6BbP1+4loQxTI3nW41ZMvh4="
   },
-  "com/github/junrar#junrar/7.5.8": {
-   "jar": "sha256-fUVIfG+D8uXk6vA7mrcA30aNWyeCMM6gZCvdC1+ZXmE=",
-   "module": "sha256-lPE9wOm4jI63ApyEYyFpu2G9XJeHGm7iJQz/LDDM2qI=",
-   "pom": "sha256-RDOLCMgqucSfAVGkg7FEWMGpH7M/TuZdoQ4WcCp4YdY="
+  "com/github/junrar#junrar/7.5.10": {
+   "jar": "sha256-0MfIN0JH0rYQxKJUQFxiJy0mm7ZB4jNIKTjk8JhXDno=",
+   "module": "sha256-8+Y/sM4Qq+LBU1ul0lUUgu/k/myGBbjd50HaabOIXCs=",
+   "pom": "sha256-TKworHfPiQXwNCFzPbH/vegmINkD/0Zp7Fh379qU+fY="
   },
   "com/github/stephenc/jcip#jcip-annotations/1.0-1": {
    "jar": "sha256-T8z/g4Kq/FiZYsTtsmL2qlleNPHhHmEFfRxqluj8cyM=",
@@ -743,36 +747,18 @@
    "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
    "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
   },
-  "com/google/errorprone#error_prone_annotations/2.36.0": {
-   "jar": "sha256-d0QOJwsLyaJJkDxaB2w2pyLEiGyk9CZ18pA6HFPtYaU=",
-   "pom": "sha256-15z9N8hfdta3VMdQHuHchEe3smQsI4LXeCUhZr0zHpw="
-  },
-  "com/google/errorprone#error_prone_annotations/2.38.0": {
-   "jar": "sha256-ZmHVM1CQpfxh3YadIJW8bB4hVuOqR6bkq6vfZMmaeIk=",
-   "pom": "sha256-MAe++K/zro6hLYHD/qy08Vl5ss9cPjj8kYmpjeoUEWc="
-  },
   "com/google/errorprone#error_prone_annotations/2.41.0": {
    "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
   },
-  "com/google/errorprone#error_prone_annotations/2.43.0": {
-   "jar": "sha256-SCcudcFuH3vce9GVKcys1e4XBARwHX9aI0QbtYR5V/U=",
-   "pom": "sha256-T2uIia+o3r2+Hj/ipfjmbiIWygtWPya05UE4cw7s3IA="
-  },
-  "com/google/errorprone#error_prone_parent/2.36.0": {
-   "pom": "sha256-Okz8imvtYetI6Wl5b8MeoNJwtj5nBZmUamGIOttwlNw="
-  },
-  "com/google/errorprone#error_prone_parent/2.38.0": {
-   "pom": "sha256-5iRYpqPmMIG8fFezwPrJ8E92zjL2BlMttp/is9R7k0w="
+  "com/google/errorprone#error_prone_annotations/2.47.0": {
+   "jar": "sha256-U2S8byLnLpgZXkBqWNO6HAn/oR3qBylZLLhw3C3kBW0=",
+   "pom": "sha256-2AyImkpvcR9pRfvueeBewkexeKVn6dWr9Y6ybr8KB1I="
   },
   "com/google/errorprone#error_prone_parent/2.41.0": {
    "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
   },
-  "com/google/errorprone#error_prone_parent/2.43.0": {
-   "pom": "sha256-u5LEWE0CEb1ZvspPsnYXD13FD+NGFG6TV40tqyYDPhA="
-  },
-  "com/google/guava#failureaccess/1.0.2": {
-   "jar": "sha256-io+Bz5s1nj9t+mkaHndphcBh7y8iPJssgHU+G0WOgGQ=",
-   "pom": "sha256-GevG9L207bs9B7bumU+Ea1TvKVWCqbVjRxn/qfMdA7I="
+  "com/google/errorprone#error_prone_parent/2.47.0": {
+   "pom": "sha256-I2ipkMemMJXh0NREWdWkCS8Osx+FYr0SzfDhyHe2poU="
   },
   "com/google/guava#failureaccess/1.0.3": {
    "jar": "sha256-y/w5BrGbj1XdfP1t/gqkUy6DQlDX8IC9jSEaPiRrWcs=",
@@ -781,36 +767,24 @@
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
   },
-  "com/google/guava#guava-parent/33.0.0-jre": {
-   "pom": "sha256-BAzIjGgLQT1wup/INxs2CTAhsQmWqjWYYh3nZ9QYIpo="
-  },
   "com/google/guava#guava-parent/33.4.0-android": {
    "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
   },
-  "com/google/guava#guava-parent/33.4.8-jre": {
-   "pom": "sha256-oDxRmaG+FEQ99/1AuoZzscaq4E3u9miM59Vz6kieOiA="
+  "com/google/guava#guava-parent/33.6.0-jre": {
+   "pom": "sha256-N0vTH2Gxz2Er7pqy5NcLvfd92FpJtDH4CdT73JAfLdQ="
   },
-  "com/google/guava#guava/33.0.0-jre": {
-   "jar": "sha256-9NhcPk1BFpQzfLhzq+oJskK2ZLsBMyC+YQUyfEWZFTc=",
-   "module": "sha256-WaLb0FXRuqdi548aW6Orlz7dE/wn3MGHEQXi95f2gtM=",
-   "pom": "sha256-/XCxTEQZhsIubSLO0ldnh3Vr5JGLFFqKvSI+OoC24y0="
-  },
-  "com/google/guava#guava/33.4.8-jre": {
-   "jar": "sha256-89f1f2f9Yi9NRo391pKzpeOQkkbCgBesMmNAXw/mF+0=",
-   "module": "sha256-WKM1cwMGmiGTDnuf6bhk3ov7i9RgdDPb5IJjRZYgz/w=",
-   "pom": "sha256-BDZdS27yLIz5NJ/mKAafw+gaLIODUUAu9OlfnnV77rw="
+  "com/google/guava#guava/33.6.0-jre": {
+   "jar": "sha256-3Fc+H8pP1UVPSl/T19ot8DACh2pBdbr8FKlZgN13E7M=",
+   "module": "sha256-K69zzoOa5I5LngCD4law5Y/Dv4/Hj8P755e7yJARIW4=",
+   "pom": "sha256-tFt4lEKABUMRxT2pJwgJ+0Dcq8QIzmbOVXMAmbT1fTI="
   },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
   },
-  "com/google/j2objc#j2objc-annotations/2.8": {
-   "jar": "sha256-8CqV+hpele2z7YWf0Pt99wnRIaNSkO/4t03OKrf01u0=",
-   "pom": "sha256-N/h3mLGDhRE8kYv6nhJ2/lBzXvj6hJtYAMUZ1U2/Efg="
-  },
-  "com/google/j2objc#j2objc-annotations/3.0.0": {
-   "jar": "sha256-iCQVc0Z93KRP/U10qgTCu/0Rv3wX4MNCyUyd56cKfGQ=",
-   "pom": "sha256-I7PQOeForYndEUaY5t1744P0osV3uId9gsc6ZRXnShc="
+  "com/google/j2objc#j2objc-annotations/3.1": {
+   "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
+   "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
   },
   "com/google/zxing#core/3.5.4": {
    "jar": "sha256-cd5diTQbX89d2J2n9E6E2CXQ4ITN8+x3yaviaw8M6xM=",
@@ -819,20 +793,20 @@
   "com/google/zxing#zxing-parent/3.5.4": {
    "pom": "sha256-kTPzIthhAcXEeMCOo9ZzTcN2Qjk33asaoqBqriT8hck="
   },
-  "com/googlecode/owasp-java-html-sanitizer#java10-shim/20260102.1": {
-   "jar": "sha256-uB2tOe0zIi3Tj0IY9YkWaSMxM9WIBsJ7vSHe+S9pXJo=",
-   "pom": "sha256-0D7IVer8P3lEo9QWlgycULysCrsnEeNMvEOqEpZ76Tc="
+  "com/googlecode/owasp-java-html-sanitizer#java10-shim/20260313.1": {
+   "jar": "sha256-g/4ELthSEb7OG18vCcd4gC9RyqMDYXfClwUzLyGhCes=",
+   "pom": "sha256-3VrKPAE4GJzn0NiVipIDLqsaQzV1q9Fc5m54JSPcJu8="
   },
-  "com/googlecode/owasp-java-html-sanitizer#java8-shim/20260102.1": {
-   "jar": "sha256-bg0rPkO3njgM5yMobtV9T9t4epreLR0yDs2tIceVp9o=",
-   "pom": "sha256-QXJ1jFUA14gTg7jnQ8FEDoU7eT3P+PRMcbWZ95S+P/E="
+  "com/googlecode/owasp-java-html-sanitizer#java8-shim/20260313.1": {
+   "jar": "sha256-lopOpttTlboBGYAxx8QzHz2S4Cl3lJUIL5IGRgMzd9s=",
+   "pom": "sha256-qfMnhpXnv92mQUJKTOMVogx9zk0GyJYkegAfbBtD7Os="
   },
-  "com/googlecode/owasp-java-html-sanitizer#owasp-java-html-sanitizer/20260102.1": {
-   "jar": "sha256-sqfLR9Z078ITbc/bpwjl0jtKlZEE/mzvU9aUfWbQJcw=",
-   "pom": "sha256-DthUMLJYalkYNMau9lpaha5dKsU3sf0MsggL17bk6S4="
+  "com/googlecode/owasp-java-html-sanitizer#owasp-java-html-sanitizer/20260313.1": {
+   "jar": "sha256-R4ALLb5Bn3rOJSV31SR/CWnT/vP1BDkE+ndbKJRhoQo=",
+   "pom": "sha256-TXSg0CuAtbxUzz9mSFfIms0BXdTBE0aOYx387ihX/aI="
   },
-  "com/googlecode/owasp-java-html-sanitizer#parent/20260102.1": {
-   "pom": "sha256-7vm8y1aHlqOB1h/fnz4LJz3Q/AKF/S3EYAUVe7TnJko="
+  "com/googlecode/owasp-java-html-sanitizer#parent/20260313.1": {
+   "pom": "sha256-Lx5FHq7B8rCVPKpVQo2Tw5/odERUdQ0M/cfBQH5kYmY="
   },
   "com/h2database#h2/2.3.232": {
    "jar": "sha256-ja5i0i24mCw9yzgm7bnHJ8XTAgY6Z+731j2C3kAfB9M=",
@@ -941,6 +915,10 @@
    "jar": "sha256-IrfpPp4lzxJk/UNuD/qlS7BaqLB2rL7hpTJThsuPgLg=",
    "pom": "sha256-JsWDoDxWvFvuz2JTC+xhVNjCJ6+IUFaDp7LYQ6tl19Q="
   },
+  "com/sun/xml/bind#jaxb-core/4.0.7": {
+   "jar": "sha256-Mtka2kR2UkElBR/kGrm+FisemjP/UTBz2ZY6LGYpIR0=",
+   "pom": "sha256-X4b/eGieHtdlRCtAwg8EVdbVzzttFBzDTqX7aAPjfSA="
+  },
   "com/sun/xml/bind#jaxb-impl/2.3.9": {
    "jar": "sha256-O6QuH+ZwvJ0EQJ8kk/VILclsrCHKoRrbJ7iX5XOG/vY=",
    "pom": "sha256-WZx8WWdz9eMs3NnhfWQfGwRTyGiJwdv8HaYWcZKZ8XM="
@@ -1146,9 +1124,9 @@
    "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
    "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
   },
-  "commons-logging#commons-logging/1.3.5": {
-   "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
-   "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
+  "commons-logging#commons-logging/1.3.6": {
+   "jar": "sha256-+OrYlDQBCB3qCqgktbG6QKDk7Sl6VyoPAiWBUKC2I1c=",
+   "pom": "sha256-SfwYUTm90MbErfRAch4yectTQpBrzQGnqJOZzuqnjoU="
   },
   "de/rototor/pdfbox#graphics2d/3.0.5": {
    "jar": "sha256-IYxv17XIwBB2LXvITt7vVc9e59mx+W/lMui/yhGbvl4=",
@@ -1197,47 +1175,63 @@
   "io/jsonwebtoken#jjwt-root/0.13.0": {
    "pom": "sha256-1RQ/LH01XhRXBmg0cgHHGj4f7m0dqRFfhr0RfdfWSWo="
   },
-  "io/micrometer#micrometer-bom/1.16.1": {
-   "pom": "sha256-Dn3lsNyQkfGy60rmv1HvdW05/PMhPbz9LIl3nXS3mvs="
+  "io/micrometer#micrometer-bom/1.16.4": {
+   "pom": "sha256-MzctnkRE2kislUebqJKUK21O/ftHKZNcPV11MjfJfck="
+  },
+  "io/micrometer#micrometer-bom/1.16.5": {
+   "pom": "sha256-PmDAwxRRYkpywnRzAZIrk4dCr5WCa9P2W/MySYjQJjw="
+  },
+  "io/micrometer#micrometer-commons/1.16.4": {
+   "jar": "sha256-0TMHhAqAeKvtxZeRaMC+eHfS26TH22wBZlvkV1cSE8Q=",
+   "pom": "sha256-EnHQPB8vu6En0qwu1oAu7iH3WaQAIfdijTcu8RAZ+KI="
+  },
+  "io/micrometer#micrometer-commons/1.16.5": {
+   "jar": "sha256-sMyMYgRT73HiLWxOxcSWzBEvlktOgmufhxgvyXUSyPk=",
+   "pom": "sha256-8LaEiLA1apDXrD48txBQGGez+mPrEtV41VdxhkifQpA="
   },
-  "io/micrometer#micrometer-bom/1.16.3": {
-   "pom": "sha256-KKXyPBy5eCU6KbvRzma27K0zv1sOIOVJXSuhY7FaFcA="
+  "io/micrometer#micrometer-core/1.16.4": {
+   "jar": "sha256-x+YAjw/IcLlBKKEhyg5Sd84krJtBZB6KOrtMJTmZSZU=",
+   "pom": "sha256-dMTyHtgq/dvWhPa7hi3E5pS8Xwyo1dJac0J/NnIfGUs="
   },
-  "io/micrometer#micrometer-commons/1.16.3": {
-   "jar": "sha256-mC8IHNHB1k/q699BXeK6nf7xyogrG4ajCFKOeOW9xTE=",
-   "pom": "sha256-3tMgIw9+U/jnAqfWKRIql9Jv1pH8zgXu38pGq8PoEIQ="
+  "io/micrometer#micrometer-core/1.16.5": {
+   "jar": "sha256-KQgiLS7tlBHQ0qejclAmzW2Kj3o/6rcAl0YAmBAkgWQ=",
+   "pom": "sha256-CI1/TDLQIbD4Pma/bfeo3wGVMrqllMicTuGsnH3uxzM="
   },
-  "io/micrometer#micrometer-core/1.16.2": {
-   "jar": "sha256-Q0U8QSyvJbMYAm33PTg0K2Y5NRYT/eWnPrJuVbvLo4w=",
-   "pom": "sha256-XVnwnitiRJDt87FOu30RfSh3eAUPgtALQx3/+2EBzNw="
+  "io/micrometer#micrometer-jakarta9/1.16.4": {
+   "jar": "sha256-nqCbWaYiepO0NzazO+FAipA4BR4PPkFXTc+WsDQT30A=",
+   "pom": "sha256-OR76IHoYTylbx0VAK9jyA8PR+fcNPQSAlSqP1uxotqI="
   },
-  "io/micrometer#micrometer-core/1.16.3": {
-   "jar": "sha256-rpInyUijmwBb4cSkbF/hIitVbGObICKdT+ZajJ0yvO0=",
-   "pom": "sha256-N602tz4d8byhVONHiyVPo487S9PQub6I1yjYbCx1pBQ="
+  "io/micrometer#micrometer-jakarta9/1.16.5": {
+   "jar": "sha256-9A4H3qEPSQXPMhvZ5xmoeyiEk8uxDAwKG65xlLWZatQ=",
+   "pom": "sha256-+cHTYpRF9jjEvepkK1Vx1qQ3tiSXpU0LOfndO+pqZ3s="
   },
-  "io/micrometer#micrometer-jakarta9/1.16.3": {
-   "jar": "sha256-U4oSWXFIdVbFSrJ9FmWmUhBpSG0KgCRWMDdIJa1POEw=",
-   "pom": "sha256-5NtjTdcqYF633FA/XTcuBoQUfK+S0Pxt8Vp5U89Owio="
+  "io/micrometer#micrometer-observation/1.16.4": {
+   "jar": "sha256-3UEMakIlcxo0ZuVrgf8JfRTNCS28m5c4T9lv7sHMNq8=",
+   "pom": "sha256-sEWLWEDBsj9FI8doywyEmcZ5puTWxo5ah/TFbDjadi4="
   },
-  "io/micrometer#micrometer-observation/1.16.3": {
-   "jar": "sha256-LYg938jTaFsO0yiLGm/agBnLd2bRfvwUdcc1lLARx24=",
-   "pom": "sha256-UXf/s8heLtJj1G01FCYMmfCPP2nt8bI5oMn3PL4eOuU="
+  "io/micrometer#micrometer-observation/1.16.5": {
+   "jar": "sha256-RAbzNTUYX/iWN16agaS4aU4ovyDBCJsk3gMl2H9j3+c=",
+   "pom": "sha256-aB5lE9G41sIiflUsDq3tI+JLo8dn0BBQRfc3KStVrjM="
   },
-  "io/micrometer#micrometer-registry-prometheus/1.16.3": {
-   "jar": "sha256-XamXPVlTfcGFgH8/gpg1qDuLKUA9r6hxH5ZcNgQxWkg=",
-   "pom": "sha256-efTPqL4GwH8chL+bHJy1uW3/EEWyARWKnmq2PK+Y9rI="
+  "io/micrometer#micrometer-registry-prometheus/1.16.4": {
+   "jar": "sha256-tzOQ+wkH8Rwqg3ptWOrfmv5F5nubxsxBPomkNlnclhM=",
+   "pom": "sha256-nb//Clgkuz19CA+6vuMm9XGfgsyIVay/kgvZ4/0zdkA="
   },
-  "io/micrometer#micrometer-tracing-bom/1.6.1": {
-   "pom": "sha256-c8SLylL+PktTT1F3uDFx1NUF2m/cJ85gmcTkUHUgLl8="
+  "io/micrometer#micrometer-registry-prometheus/1.16.5": {
+   "jar": "sha256-yO5mJ7qhRYpiXu46rwAFVctK83k10LjDax7AzD3TG6s=",
+   "pom": "sha256-TMfbwdnZRmh9XZRGj01uqvPnwGybGufnhdMzS8CInpY="
   },
-  "io/micrometer#micrometer-tracing-bom/1.6.3": {
-   "pom": "sha256-NYBSXoWMiyQ+LLFp2CbrVTBU4zS/1KCcqtJxESf0kjo="
+  "io/micrometer#micrometer-tracing-bom/1.6.4": {
+   "pom": "sha256-Iw5SQasDKgT3VvOK60TBb3cmflg/2VfCZcqq7Zrv+WM="
+  },
+  "io/micrometer#micrometer-tracing-bom/1.6.5": {
+   "pom": "sha256-DN4vpHYDj89HUT15Td58p3dHgazFcXdHJcxe5m8cDXE="
   },
   "io/netty#netty-bom/4.2.10.Final": {
    "pom": "sha256-m53avElJ8n+DSPTKo0SwOATPfwuyhnStDjff84rrHF8="
   },
-  "io/netty#netty-bom/4.2.9.Final": {
-   "pom": "sha256-I7XO5ij5iNTbLeReAj8aAQs5vHGkhtDEqZ8hMY9N+oE="
+  "io/netty#netty-bom/4.2.12.Final": {
+   "pom": "sha256-Sx6sh5HJMaM9ni+4wINDJVLPh0adtBm30kNBeONPBww="
   },
   "io/opentelemetry#opentelemetry-bom-alpha/1.50.0-alpha": {
    "module": "sha256-motyKjX+LhSR/JEgCdMdXZ0XyRe/gYq2eumOKXyfxmg=",
@@ -1259,13 +1253,13 @@
    "module": "sha256-2+z7AbAY8c98jV0i6F2OQ7P2M4z1CtUCUzk830Bxr1g=",
    "pom": "sha256-kBWbjAVIrFa3HxGhlIFuENkhVwfTFSJFmCZJej0mqjo="
   },
-  "io/projectreactor#reactor-bom/2025.0.1": {
-   "module": "sha256-ICjhdrHVM04smM/YgxMNTglRRfA99D4Ixvs3MvNCkOY=",
-   "pom": "sha256-WAi3BSRrHw6yRX1bNJOxvJQMPWTZ6u8cUETi93VoK+Q="
+  "io/projectreactor#reactor-bom/2025.0.4": {
+   "module": "sha256-2MirWYt8mqqRXnIoXeI7LMzD+QVdbca/TPaIdS7EMlI=",
+   "pom": "sha256-lglSINQsckFPfE9c1r26OuZdFhcdg48g0zZrFE7GsSA="
   },
-  "io/projectreactor#reactor-bom/2025.0.3": {
-   "module": "sha256-FIpi3uaRRvXDgK9U4NE5vbLoujxrvIb7zbp5ZtLTflc=",
-   "pom": "sha256-EfBps8OiCMnVgktgTW5bvF+N6pUa/gUL7VUc2oUts44="
+  "io/projectreactor#reactor-bom/2025.0.5": {
+   "module": "sha256-cDXYCyd4P8iFB6PNi52z5dVwHdy5Gyne2oPemSe5vXY=",
+   "pom": "sha256-c6XvkM/Nrys9ke0mX+my222OHRaa8jqnxe6Yy6pdpns="
   },
   "io/prometheus#client_java/1.4.3": {
    "pom": "sha256-dmdgOlsaUgKU2Lnb9yRlgAlrENWQ2JcFboXMrDWVDQE="
@@ -1312,41 +1306,41 @@
   "io/rsocket#rsocket-bom/1.1.5": {
    "pom": "sha256-Ck4TdcyMFOz+MSIZQGgXmO+Ke4r26JaONj8VwO1HjD8="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.41": {
-   "jar": "sha256-cU30uU6JVqht6alfroXV2evN/Qv52E42NLwWtg4wqU4=",
-   "pom": "sha256-5oMAQom2udRfBVNVPuCwTQi6xj07gUxoeywoFUL4/ms="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.46": {
+   "jar": "sha256-MsyTaIklZtznw5mGuS0Jf3yw636MI0pldwtULDhvCzI=",
+   "pom": "sha256-+qCJWJb+nGkDTshHfrIAzWsTc1rQ0yxsz2meoLdM05o="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.43": {
-   "jar": "sha256-xFo5MU0NPSc8kFFfpR2uvWMn+wNNm96btPc/H1qWh84=",
-   "pom": "sha256-tdgw3A99LQ3GrgGNlQRHR8bgBUh02YqxewK3o+2EjkM="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.47": {
+   "jar": "sha256-mzCzGfHDGZPmEo0i4SZSvppohYnjDGeBnthOlbluf4g=",
+   "pom": "sha256-yDP6F7AXZgp/p2/Lp+GmHLBrs9B3GeepeEb0CRjYWF0="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.41": {
-   "jar": "sha256-1TGaBLTextvcNZU2474IC9zzkSgd/O2v/wugjrAubwM=",
-   "pom": "sha256-6pOREpZADrsdLOcm1x263vPGOjMqHhglmLOa09J8/q0="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.46": {
+   "jar": "sha256-nlnw6xL8IqKQzLjsLL2dr6GrGXHuJneOApGKgt9JnGk=",
+   "pom": "sha256-XIUaXeHZf7eseqoOpmZ9nfOY5FS12RVtrAw2UdTdlac="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.43": {
-   "jar": "sha256-eRnGd61N9XpUPG4FMYF0NdeIZc3/1pG+CLhb5S9OQi0=",
-   "pom": "sha256-JkGDGN2b0vB0EGWq1wWUj50fb1LmkSj0fOkcAc0JbEo="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.47": {
+   "jar": "sha256-5jt4weWwSeZnDKm7Q8PzXPNi7MCKxZp4OZSmpzKn1+s=",
+   "pom": "sha256-f+M3jWjP8wydRqTFmzXYp2H0yIkMziwmSLgDUc1BO1o="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.41": {
-   "jar": "sha256-KHFEw6/PeYB2nSue5s+8/kKfPLOEcPV4vB/ZxbA96X4=",
-   "pom": "sha256-hEMpObHPJE+28yzqqS2vbAUuYpVgPXTOgEAEbW/5SLA="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.46": {
+   "jar": "sha256-05g+Ifs4Q341u4lVdna6cjTeQyVxtyWWIShvf/lm9iM=",
+   "pom": "sha256-BnCgYzwqzVcgpW8yH43mLYs4AFG2S0/eBdrxvHeNIFI="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.43": {
-   "jar": "sha256-HNY4OD4bVTAwoP2GMBBQD03m2XrVs3VxCAmN9z8MfoY=",
-   "pom": "sha256-EZ5oK3Ihy2VPe69ojrI04tGm7EcTGqGvLyPGaZe5k1Y="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.47": {
+   "jar": "sha256-FdEPT36sHgKo/5QLQwxjT8nf4INopU3/oyFswtyBGqI=",
+   "pom": "sha256-BqphK2Z1hOJ4BzxY0I8pxiasxAggvBXrPajxpEK+0IQ="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.41": {
-   "pom": "sha256-AwTpUEa0DAPbAe3LlmBM7wZqzmHmOep4nku3ih7ClDY="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.46": {
+   "pom": "sha256-DR2ZPxTY8pXNJrxQUiSVFPzi7/kyH66fw6EihpMYpfA="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.43": {
-   "pom": "sha256-PLYViR/O/i0l1kRL+5pAPpCiPGSCUPRgOQfviedhang="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.47": {
+   "pom": "sha256-UL3qH4opQXOIilE0IajxXHkoXGVqhSKdkcOrDs9INew="
   },
-  "io/zipkin/brave#brave-bom/6.3.0": {
-   "pom": "sha256-jonvcW3ucph8M7pJub7dVhSRiR5ZrqM6kEz2pPB6t+A="
+  "io/zipkin/brave#brave-bom/6.3.1": {
+   "pom": "sha256-oCazbb3O4sOt6dNa7x9kTZdHcGX6xUMz8jhn2wusbmc="
   },
-  "io/zipkin/reporter2#zipkin-reporter-bom/3.5.1": {
-   "pom": "sha256-j5/3aCMobH1es/BhsFO+pf2CnSVc3dqEm4MfQRZqfZA="
+  "io/zipkin/reporter2#zipkin-reporter-bom/3.5.3": {
+   "pom": "sha256-ne0Jdzub/e1RF8LZK32zNWs/icAXOUjgK727nQp+Dck="
   },
   "jakarta/activation#jakarta.activation-api/2.1.4": {
    "jar": "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=",
@@ -1589,6 +1583,9 @@
   "org/apache/commons#commons-parent/92": {
    "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
+  "org/apache/commons#commons-parent/97": {
+   "pom": "sha256-FDZty+9nppuyqP6cpyicIVOBxcJQk1QqSZ+dUjosrXs="
+  },
   "org/apache/commons#commons-text/1.10.0": {
    "jar": "sha256-dwzZA/p7YE0ffve6F/hBCGZylLK0eL6O0a87/7SuABg=",
    "pom": "sha256-OI3VI0i6GEKqOK64l8kdJwsUZh64daIP2YAxU1qydWc="
@@ -1601,14 +1598,14 @@
    "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
    "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
   },
-  "org/apache/groovy#groovy-bom/5.0.3": {
-   "module": "sha256-87KmYWKEWQrRLU255fdFiLa/93dbFzAcyWeyJtRLZ4A=",
-   "pom": "sha256-g1ekbuAYmpj+Y6/MSiTjbm63tsMcx+8CJz4A2a7eUPs="
-  },
   "org/apache/groovy#groovy-bom/5.0.4": {
    "module": "sha256-HslyzxmAv/g2b6bW0VPimiE7b2Vs6DHIZtKu0kZzcrQ=",
    "pom": "sha256-9OFcmq8LR4OcfogcpOo/MFWk1Am/9CFx0C/IMRD9zts="
   },
+  "org/apache/groovy#groovy-bom/5.0.5": {
+   "module": "sha256-IcH7KJaH1hb9GKUNgd8L8bewa4zP1Ghh1CuqXfXQJX8=",
+   "pom": "sha256-CP5CqV2uwLpAU03pQ0cAC03bghw1ZP5WDFjI1vV3jgM="
+  },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
    "pom": "sha256-8YNVr0z4CopO8E69dCpH6Qp+rwgMclsgldvE/F2977c="
@@ -1666,6 +1663,11 @@
    "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
    "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
   },
+  "org/apache/logging/log4j#log4j-api/2.25.4": {
+   "jar": "sha256-xLZCp/BHJ1IV3hF+DjhH6yx3EdhKCqdDPns8CW2vNB0=",
+   "module": "sha256-vtG2eRoxTiT5fbBjv2vQXTp/12wUUNbHtF/bvXpPWP8=",
+   "pom": "sha256-lDpD2hQw2+tQGr0Ily8oPqifOx2/xCUuwwWVQ7Tga1U="
+  },
   "org/apache/logging/log4j#log4j-bom/2.24.2": {
    "pom": "sha256-NQKIlCeybxfvStgWgCxJtJQ/DJOXJoYdEmPlenKiMEY="
   },
@@ -1675,18 +1677,33 @@
   "org/apache/logging/log4j#log4j-bom/2.25.3": {
    "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
   },
+  "org/apache/logging/log4j#log4j-bom/2.25.4": {
+   "pom": "sha256-cxPTOftjKoYQ4RQLMpD8JNY3Q7mqYl4qC9Wd7UCjrlQ="
+  },
   "org/apache/logging/log4j#log4j-to-slf4j/2.25.3": {
    "jar": "sha256-kKCSgDkMVKKKwVFN7XxSk/P+YvREi/NxtOJBUnLmej0=",
    "module": "sha256-oXaPj8XLbB42RED1g9HFQGoUqZO9A+4de1dYXrrXUJg=",
    "pom": "sha256-JnzbczCa9mht2FbfmpGEfHQE1zWHDaLhILLZzEfCbzY="
   },
+  "org/apache/logging/log4j#log4j-to-slf4j/2.25.4": {
+   "jar": "sha256-17ePwKqqXoraOIsp1xiwqxh+USllvtCyWbtKspnxPbI=",
+   "module": "sha256-g5iFkez2alL4vYyBlzsMaI1aCER5J6eAZA6yZwApWfA=",
+   "pom": "sha256-tPPdJ8bmJiPdGiV0UvRLvUnhxhEMDHeFzeqtfbDhQ8M="
+  },
   "org/apache/logging/log4j#log4j/2.25.3": {
    "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
   },
+  "org/apache/logging/log4j#log4j/2.25.4": {
+   "pom": "sha256-+K6JBKKONPoEw103QGGdroNjJAG6HjE7r9fM9aMADew="
+  },
   "org/apache/pdfbox#fontbox/3.0.7": {
    "jar": "sha256-gUnZiXq1BPej83l9VSzYkl71gUm03j+0cOtG10fmj4Y=",
    "pom": "sha256-o/xYnFZLQbybtLty0XPM5fjCM10uZtY0SJtqiwS/63o="
   },
+  "org/apache/pdfbox#jbig2-imageio/3.0.3": {
+   "jar": "sha256-yAEQ/aVxKFY9PQZWv/eNqL81qTTPVO36EOi3b8Y4mSk=",
+   "pom": "sha256-MduwqxoP3ZxORUUQEI6DFg+rJIezp+DfmUwmTPpUqLY="
+  },
   "org/apache/pdfbox#jbig2-imageio/3.0.4": {
    "jar": "sha256-KcspUWIvEKz2H9BlbE5vpVYhlKkJX3odJqpCbi9rF+s=",
    "pom": "sha256-KOp8SskuCYX3lqi8aJCnvviSZwetrf0eLIVsmwvho4s="
@@ -1730,22 +1747,26 @@
    "jar": "sha256-bFLodsp1d1oRtW5LNqdUH2goJ/VkBnJfzYdWC3ku49g=",
    "pom": "sha256-ndI0iKPuzSzAg3p16elrvf7OhZHOEyKlalO3yZcoMmM="
   },
-  "org/apache/pulsar#pulsar-bom/4.1.2": {
-   "pom": "sha256-yECy1EWKfp6+ankK4aIo5SLxqx65Kf0d609e/B16oXE="
+  "org/apache/pulsar#pulsar-bom/4.1.3": {
+   "pom": "sha256-7MraWhEnN/p0yuE9aB8eOiER3KGHC/5eSUlWBBaPomI="
   },
   "org/apache/santuario#xmlsec/3.0.5": {
    "jar": "sha256-rTnIQiwKkNVDd9U+EgDVloeedECriNsLHhX7BBCUDxE=",
    "pom": "sha256-sl1DnUt0EN2yOG5aBct6IMsvqZgLgJzBxuf0nOC8WyY="
   },
-  "org/apache/tomcat/embed#tomcat-embed-core/11.0.18": {
-   "pom": "sha256-PkgVTNr00opo9iS1SoMS/rItG4MvzQZTln3KFvUns88="
+  "org/apache/tomcat/embed#tomcat-embed-core/11.0.20": {
+   "pom": "sha256-YSs4OFnBY6JeL2fJYcBi4bEmycRQCibi8TLZctcW10k="
+  },
+  "org/apache/tomcat/embed#tomcat-embed-el/11.0.20": {
+   "jar": "sha256-YYpbaSFvSbT2RtT9SlDm6RBIJwIuZnDZOwpWL2mgnHA=",
+   "pom": "sha256-HnWlVFNyho0oRhiLLLq5GBoDhVm42XHy+YahYDQMrZw="
   },
-  "org/apache/tomcat/embed#tomcat-embed-el/11.0.18": {
-   "jar": "sha256-Gk37GfsKOEnv5FvvCyeBFVOM/mb6C88nKlcjQG9mNrY=",
-   "pom": "sha256-2e5RHwuxn6eFVGbuwhFbxvHaPSsB3gqbxzovbWpNx4A="
+  "org/apache/tomcat/embed#tomcat-embed-el/11.0.21": {
+   "jar": "sha256-N0XLdo9O10wvSvj8JFOZIUOZcBlxj3HJFdRUX9vvH7M=",
+   "pom": "sha256-y6omxPCgRM12hrO3iUYvKFb3xQWzBnwhTuDOazcWdNU="
   },
-  "org/apache/tomcat/embed#tomcat-embed-websocket/11.0.18": {
-   "pom": "sha256-JR8/H4V1XdQ9iEmAX39hPBTctdTUt+bTT5oIuhvHaxo="
+  "org/apache/tomcat/embed#tomcat-embed-websocket/11.0.20": {
+   "pom": "sha256-IYnFCq14YIeoURFx/M8zBui7Isp+CEluxhl0gsuy+f0="
   },
   "org/apache/velocity#velocity-engine-core/2.3": {
    "jar": "sha256-sIbO6P2Bg+JAtK/PVP447DPdjrDaQUY25b96pNmFZik=",
@@ -1845,9 +1866,6 @@
    "jar": "sha256-T+hv3Bj66lcfKRKccOqtXRITY1BKBteQe+iPbGC6MRY=",
    "pom": "sha256-JhAZ0sh9189JyAi0YSTZw9HF6siIbJxhc0th+I/aqk8="
   },
-  "org/assertj#assertj-bom/3.27.6": {
-   "pom": "sha256-Irh92pqrg/odDz6kCbUk56RJIc+PX4eZnPWQRvD+C8M="
-  },
   "org/assertj#assertj-bom/3.27.7": {
    "pom": "sha256-HAn2wEyQXh5c2yLV36XxGkluGeiB3ghQtSPtU6BRn1s="
   },
@@ -1889,26 +1907,21 @@
    "jar": "sha256-7n0OtOdN5wpzX3+za2BN1catNXINULkUYE2wQhFKAYU=",
    "pom": "sha256-NQafSI8HXgWdVe3jqKgsi+FmOWqR2T56Fve4XT9ESiI="
   },
-  "org/checkerframework#checker-qual/3.41.0": {
-   "jar": "sha256-L58kW/aOQlnWEIlPJAbcH2Nj3GOTAr1WboJy5PRUEXI=",
-   "module": "sha256-s4ZywX9FUnayEO00Av+S3OZmdwsajGEMfMNK1UxTLSA=",
-   "pom": "sha256-XHOwdwVAhCzwagHSZLu4muXiSGadydqA6GHoIz3UZ1s="
-  },
   "org/checkerframework#checker-qual/3.52.0": {
    "jar": "sha256-C1uxpL3E5LEhdIL+WY78qrTh+6ezf5QSY5F4/IEW/AU=",
    "module": "sha256-jf8ytk0eoRGkV9QR4CxKvHJGH9q6rIzll2bb1+fSpsg=",
    "pom": "sha256-CWX2sKmMP6+NvCpu9x2GAWyeJKGQVwp3Gb2kq2CHkmU="
   },
-  "org/commonmark#commonmark-ext-gfm-tables/0.27.1": {
-   "jar": "sha256-SaqeohZH0xBoTVmcP8uhAL5OfdTzXyrgAds87LNuDyM=",
-   "pom": "sha256-m/hX/0aI0aOGARJ/Hf8DP72Ue13of66omSVtPMUscwo="
+  "org/commonmark#commonmark-ext-gfm-tables/0.28.0": {
+   "jar": "sha256-gEOcfEgJ2qbDXMsmD0j4txzaMOjMkj29aLs74Ek1nss=",
+   "pom": "sha256-1Pn/X400ZsAjlfELlhiPut/DQb/d/qzHYIYE9k1OXuE="
   },
-  "org/commonmark#commonmark-parent/0.27.1": {
-   "pom": "sha256-aiLIl7izDKEmMlNwQ+JVSjQyq/jKQdvDviwzG2Xnxtg="
+  "org/commonmark#commonmark-parent/0.28.0": {
+   "pom": "sha256-gjD+W9sdCbZ/Ee2f0SK5uL7VmvgQMeT4Ne+fhpsyebw="
   },
-  "org/commonmark#commonmark/0.27.1": {
-   "jar": "sha256-Iq7G7sO44tB43RrCBSkb8OxYFoxo/Plf3zn+LUhlCo8=",
-   "pom": "sha256-slCRU0Ryu/+iMErGhE2NN5FAKP2NoceGPC5/EC6MZsE="
+  "org/commonmark#commonmark/0.28.0": {
+   "jar": "sha256-+LKOAPl8VoMp7hskls/sXD74ZktWXqCc+JiIlBg7lW0=",
+   "pom": "sha256-laUUYzb0grM/stcwozQMJv54B5wjmPnV/fmy+sX1Se0="
   },
   "org/cryptacular#cryptacular/1.2.6": {
    "jar": "sha256-epAVhYNPRTPxJ8ZDZgQ1rsmpaa9yBhPckSblVb57GgE=",
@@ -1947,184 +1960,357 @@
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.1.6": {
-   "jar": "sha256-yapavVT8sAe5qGzQFbAJn3exa3cXe1+avml2viimDvE=",
-   "pom": "sha256-4CZlykSVoHBTBsdWADSIfq768JEIEbkQnmnRa3eZLr4="
+  "org/eclipse/ee4j#project/2.0.0-M1": {
+   "pom": "sha256-GGpzaiANE3/mHNM2ANNEUBqsCzVspfHOR3PlhsDJRwc="
+  },
+  "org/eclipse/jetty#jetty-alpn-client/12.1.7": {
+   "jar": "sha256-DXRQWLudupVKL+ErAGzem3pzz/O2MKiB/vC5t1tWTLQ=",
+   "pom": "sha256-ZF6GiH+1RqZ7E8BxbSV0AJvcF2gzlhGc+Zkhz5RfJTg="
+  },
+  "org/eclipse/jetty#jetty-alpn-client/12.1.8": {
+   "jar": "sha256-kZU/SgNFkOfaxFiQOP4O90AOBM0uHlTAAn2IugxUXxg=",
+   "pom": "sha256-4nR9Cjdo1r46kyH5x2161xMyEfhi1OhJTlORHSbvOB4="
+  },
+  "org/eclipse/jetty#jetty-alpn-java-server/12.1.7": {
+   "jar": "sha256-TLsbt/2ovP8JTBro2cQp81z0g7zbEq9N4GVkbN7IujE=",
+   "pom": "sha256-4pkuyyJmc8IGjtXyuGZ4+e9aWE0F+aCUErnS/TMXlcM="
+  },
+  "org/eclipse/jetty#jetty-alpn-java-server/12.1.8": {
+   "jar": "sha256-Ns+W9eJUeS/weM5WJC/8Woyy3NG6+4Nk+NjbDyhgBNs=",
+   "pom": "sha256-CYzzN/SZq5yFxy6ZCnyVO5hgj7OPrKGQfsxkHmlkBNY="
+  },
+  "org/eclipse/jetty#jetty-alpn-server/12.1.7": {
+   "jar": "sha256-AQpKo4jt0sbZlW+dR1XACjlSrDJGFNf8MlpCXRsAbUQ=",
+   "pom": "sha256-DXwlAgGVJVrwCKyoBbfw7C+rYSdwwxw+4SoC2NKGuyc="
+  },
+  "org/eclipse/jetty#jetty-alpn-server/12.1.8": {
+   "jar": "sha256-fzUgTgg3FU9DSOgdzITRUYcFX8zAqSLMDHUd2ydT6N0=",
+   "pom": "sha256-mxgNxhe8Zf7vyjqZU4E1jLOuGOUZu/0LLLf192Q6bgE="
+  },
+  "org/eclipse/jetty#jetty-alpn/12.1.7": {
+   "pom": "sha256-m2K3A8wVn4eGAaA93OWTIxmoHXmLRc1ktK97/mswSzc="
+  },
+  "org/eclipse/jetty#jetty-alpn/12.1.8": {
+   "pom": "sha256-LfJfUa7gtRUl1+dCWLRHWZeu3LKnTHO52kQ5NvYqHEM="
+  },
+  "org/eclipse/jetty#jetty-annotations/12.1.7": {
+   "jar": "sha256-kSOPL/LAcUqNJRHWmxvBxACnDXXLVsCbzW9qBl0tAmo=",
+   "pom": "sha256-ART7eSNiDOtRXSXpm9YNIpic++CG32mREUGDaEnhEQs="
+  },
+  "org/eclipse/jetty#jetty-annotations/12.1.8": {
+   "jar": "sha256-fO+ye0R4xOMNM3yishWEC7AJqsPixsaaML9B7R3okrM=",
+   "pom": "sha256-CZ4yGnGGQXYSW127btcx20rguNY2pJJTCpTyYQLrC4k="
+  },
+  "org/eclipse/jetty#jetty-bom/12.1.7": {
+   "pom": "sha256-cbLfwlLVyGBtrkpBKEUfXBNHwibA9Kc7+BS7yVOqLIU="
+  },
+  "org/eclipse/jetty#jetty-bom/12.1.8": {
+   "pom": "sha256-bJqdYfWY6aVLTV8cO/sAvqF4fST1XLTUEfboZtbJiGc="
+  },
+  "org/eclipse/jetty#jetty-client/12.1.7": {
+   "jar": "sha256-+Mro/SRwb07HUuUKqu4BZoKmPhTas8Vff5zQ4Zz8zdE=",
+   "pom": "sha256-3aI60PrNZ2cbqReJIWsCIVv8EBEqH4yNcXYtAvwjbKA="
+  },
+  "org/eclipse/jetty#jetty-client/12.1.8": {
+   "jar": "sha256-Rg1NdMlaWRv2wWvmOIGGQnt3PAEQYFs9MplV96RCEiw=",
+   "pom": "sha256-26jhtwCIjJ+oxVCks5BQsT4W/duhyj0BHh7YxVLHuhY="
+  },
+  "org/eclipse/jetty#jetty-core/12.1.7": {
+   "pom": "sha256-v0tmU9wW+meLGply0/uFMmKOongO+4gB1dc1S9bbYQA="
+  },
+  "org/eclipse/jetty#jetty-core/12.1.8": {
+   "pom": "sha256-iUrAFn9p/BOSFP5qRu81Vuoxu67IrgWPY3uc8x4m0io="
+  },
+  "org/eclipse/jetty#jetty-http/12.1.7": {
+   "jar": "sha256-jw7R2OwYnLyqFtly/D4Slrl/+d/isoDv9ypbsKNfyn0=",
+   "pom": "sha256-I9cy16XsMhXY9eXlhArR2G9j6y4zPavneuY4CzzOc9k="
+  },
+  "org/eclipse/jetty#jetty-http/12.1.8": {
+   "jar": "sha256-MsNRmE/XTn25sxIPeqQ8A0qdf+KQOGdH/zGPTEIh2Us=",
+   "pom": "sha256-DCi4i54+S05kI8zWJjcd5ykHaYNLOhw1YHMtXiaOhDQ="
+  },
+  "org/eclipse/jetty#jetty-io/12.1.7": {
+   "jar": "sha256-oJ+7ZbRrluxC1iENq2UKbQSHnLozWqkhBr9d/50Kpuk=",
+   "pom": "sha256-kfELV/nTp/3jWDy3cVOO0sGjUD5atacfEg0yPV0YHEQ="
+  },
+  "org/eclipse/jetty#jetty-io/12.1.8": {
+   "jar": "sha256-xFpozu01JvXKCXR2jKph9mg8PVWRqBn7zzwEgKZKskU=",
+   "pom": "sha256-dVmajLMrSwvAKolDr10y0QeSztMpVZRenwzn+VvWcjo="
   },
-  "org/eclipse/jetty#jetty-alpn-java-server/12.1.6": {
-   "jar": "sha256-Zr4ClInUDovFDUByE4pquqfgddAJJlZMHTgJeXCzHbM=",
-   "pom": "sha256-PyDyA0iYT3NuOd/7dxFVKIkhcLBedYILEJrc11CQ/rQ="
+  "org/eclipse/jetty#jetty-plus/12.1.7": {
+   "jar": "sha256-AR4+9WhdMta714wnqXrkR4Ftw5eJlo+qZzU6SToy2b0=",
+   "pom": "sha256-Hmw/dpV83tuJarQPZD1H0BaB1FvO06f1IwH/f6jCwyI="
   },
-  "org/eclipse/jetty#jetty-alpn-server/12.1.6": {
-   "jar": "sha256-PZvd0KYyqiwEPSeynnSFJGBNq3fe3K8Dy5sjeDzB+BU=",
-   "pom": "sha256-24Ry0sYvaXkHJ2VVXPgPUOQrMmmV7sLlO5rS2m9nSXs="
+  "org/eclipse/jetty#jetty-plus/12.1.8": {
+   "jar": "sha256-kSo8QjxaiRH7B0UZAW1pm0Ih5yJTauZjFafC21ld9fk=",
+   "pom": "sha256-DHPveS8RiyTsT58bk+dZCQYHrT2qBg1vYCcDm1X05T8="
   },
-  "org/eclipse/jetty#jetty-alpn/12.1.6": {
-   "pom": "sha256-ZZEfoMuIGgKzV9b6cexbd4HD6rZ/OqnNdo7glI0Lyaw="
+  "org/eclipse/jetty#jetty-project/12.1.7": {
+   "pom": "sha256-eIO4Ip1M14TjnurehD0oaZ8Bsn1e69MZPBK6y7KHr4k="
   },
-  "org/eclipse/jetty#jetty-annotations/12.1.6": {
-   "jar": "sha256-Ttv3cHiE0+h4SqDSzI+qE4wrDC4UcBFokrl4+EMg1x8=",
-   "pom": "sha256-MjlysZc8sy3rXrrrGuuZ2jUqzQdzYDFMYsoMlBfKFZM="
+  "org/eclipse/jetty#jetty-project/12.1.8": {
+   "pom": "sha256-hZ8clGmMGVBcFDzh4h9D8pQhcBZlvDNU38LXBao6gpI="
   },
-  "org/eclipse/jetty#jetty-bom/12.1.5": {
-   "pom": "sha256-2AB0m0P5yq4Tk8kK89MBK0vwP4pYp1Kj388ouKCk9dQ="
+  "org/eclipse/jetty#jetty-security/12.1.7": {
+   "jar": "sha256-WGrDYM47Qy1kceAEBlHbV2SR3UKb1PIIbyplzMrLv7k=",
+   "pom": "sha256-Jvsgn9Y/4oy2Ud6XZrIZ1eJxVh4Epzx5hRPCjBBFQvM="
   },
-  "org/eclipse/jetty#jetty-bom/12.1.6": {
-   "pom": "sha256-V5iKRxUBPDvpLg+QSwHOo6okuGzl9Nuc6NWi9WgeSZ8="
+  "org/eclipse/jetty#jetty-security/12.1.8": {
+   "jar": "sha256-RK3Z7pW5Vdlpecx04y7HUeqAfrwPUTnrE63PwjcSxY8=",
+   "pom": "sha256-OLElGts7MltXZLOH6jxQH0r9k41uphOuLJicgphCZ8w="
   },
-  "org/eclipse/jetty#jetty-client/12.1.6": {
-   "jar": "sha256-8yelKsjxYl2pttV2hevAO0jZY86BcfJ7UYNTHJW7F34=",
-   "pom": "sha256-vRlkSC63PT2Z+mJEw2WZviu6mCYGMNW/k1j7MFLTkw4="
+  "org/eclipse/jetty#jetty-server/12.1.7": {
+   "jar": "sha256-wKT03rsjfMGD2CqUgYTv4YKaWqHNbvI6N9Vjm/M/qfM=",
+   "pom": "sha256-mH25Scs+iAhQNiuXlKrStun8DvRsSBETrfk6Ccb91Hc="
   },
-  "org/eclipse/jetty#jetty-core/12.1.6": {
-   "pom": "sha256-OW70fHALTD1EjqnrMXUoGAnIzTxIMum0ejFdOPnGN6U="
+  "org/eclipse/jetty#jetty-server/12.1.8": {
+   "jar": "sha256-cbiGKnIwWuu2WQm4ufPJoMeQ7zJFxgVuVrSBF67COP4=",
+   "pom": "sha256-w2I8/+mzl3IWwg10shibqFxpvDDv2Yy/jcFxGnweBRU="
   },
-  "org/eclipse/jetty#jetty-http/12.1.6": {
-   "jar": "sha256-ldopK8a9wPGEZwMXyQ7fo+2t/TTaImnvzmPho8I+7us=",
-   "pom": "sha256-Yn4y8AtV+tUtkIg7SWxZ/VqS1Ei4J3QmnkiqSL/jO3o="
+  "org/eclipse/jetty#jetty-session/12.1.7": {
+   "jar": "sha256-ZmRjoKv+1fuVbom97/+fCGbPYvWN88rxrS8CfX2b9gU=",
+   "pom": "sha256-GzS6uAiEWlX9SVqsJqlwXR8xz19Z0ImiUxiZp0W2k6k="
   },
-  "org/eclipse/jetty#jetty-io/12.1.6": {
-   "jar": "sha256-o/8Bd9CUzO2map+nDaP+amiZv43wnUTohaTF8giO4dA=",
-   "pom": "sha256-MNOLr+32n5KZoCc/d02ARdb0qI7PwqZNnwcAUaIyfYA="
+  "org/eclipse/jetty#jetty-session/12.1.8": {
+   "jar": "sha256-6+hN1BlC163aX30TBAldJ055FZmUUdhI6IfL1An5R+o=",
+   "pom": "sha256-Lgkr5cJPlt57w+0YU3VQLFzF4hASyNoOViovqZUxKaQ="
   },
-  "org/eclipse/jetty#jetty-plus/12.1.6": {
-   "jar": "sha256-N0pQCWeLjhN1j9rr481BWaOYpc/JHXs/SsRuvpXVgOw=",
-   "pom": "sha256-GWt/BY3YqKDi7HQX5PSKk06W708bqzg+b0f6e2onypQ="
+  "org/eclipse/jetty#jetty-util/12.1.7": {
+   "jar": "sha256-jLhdgOScmp3yEa5PdQ++tc/2slmqXklaNsYvLseXDHA=",
+   "pom": "sha256-mtstfYegkvH37j1UZLrZ8iyMAF1LDbZGWAN9gySmmQ4="
   },
-  "org/eclipse/jetty#jetty-project/12.1.6": {
-   "pom": "sha256-OwyMqg7FWOLnJ+HFGevnbyCNHv8eKBP69pv5WmCCIkU="
+  "org/eclipse/jetty#jetty-util/12.1.8": {
+   "jar": "sha256-AEMnFfIMPdyNT+OwGXQlOndy8YMPdxLaca8wNIsByCI=",
+   "pom": "sha256-2ttvRP4IoAh3i2Lz/46UQxAsQGqWXXer1OFmlGKKIg0="
   },
-  "org/eclipse/jetty#jetty-security/12.1.6": {
-   "jar": "sha256-MSlzHjIgve1lHKCl+7xUmi2et7NzmavQLhUcE7H6WU8=",
-   "pom": "sha256-yuCI7dquCAnmQgjRYzI851FyWPHLawjeKVzyH7Gci7U="
+  "org/eclipse/jetty#jetty-xml/12.1.7": {
+   "jar": "sha256-saZnxiRzhIBcmi24IkQvdLHe0v7FaVu2YYP9gZOwkF4=",
+   "pom": "sha256-6Gj7PtRtBsylV1MO4pf7ueaYNu9wlDeWFOy0WQmjSdU="
   },
-  "org/eclipse/jetty#jetty-server/12.1.6": {
-   "jar": "sha256-SPTOJlaIRNFT7vNRIzfnKo67v3vqR3FalEJxO7oOMJc=",
-   "pom": "sha256-/yPQ3gaPxkmSalsqNpVesSe0fs19di9RoqPZuttMREs="
+  "org/eclipse/jetty#jetty-xml/12.1.8": {
+   "jar": "sha256-DY7vM11L0ZYeOIYdzpEo4NZbo6IdPnce9Pp4BF/rNRY=",
+   "pom": "sha256-YEa0MzFhclZhrI2K2JAFVW4S5A9SWMK86nKweayrOA8="
   },
-  "org/eclipse/jetty#jetty-session/12.1.6": {
-   "jar": "sha256-6WGq7kNTIIcHT/JyFrR1bEy/Oi1FQPpJS/Ml79BYHaE=",
-   "pom": "sha256-ODxt5OcOMVk3fa+gjajz6HbpC0AzJhZ3T+ngM+tHO6A="
+  "org/eclipse/jetty/compression#jetty-compression-common/12.1.7": {
+   "jar": "sha256-D5QYNojsVFyeXhKU7crFS38ON8m3xquEQ3DL5Q2LqGs=",
+   "pom": "sha256-ET57e9N9EeOiLIn1PpLjowW7IKNiSem99ajRJOS+nX4="
   },
-  "org/eclipse/jetty#jetty-util/12.1.6": {
-   "jar": "sha256-znZIxEwN/w78Bm+omZN0ITZnhMwyBCqUQ+9nux0F6lk=",
-   "pom": "sha256-xAPpyTDe5QJIT6FEWQQvww9Xl5A154WHMROt9PGpJ8E="
+  "org/eclipse/jetty/compression#jetty-compression-common/12.1.8": {
+   "jar": "sha256-RvEtNIEV8xATDH325zYBfG59wDLxm5ag3CZY9W7EO/E=",
+   "pom": "sha256-1ROIqrZYpyJaeAVRHQA+ZfaLZ0S6eIq/W+QwsezC3+Q="
   },
-  "org/eclipse/jetty#jetty-xml/12.1.6": {
-   "jar": "sha256-kzA/ZgKc2FvjZpkhdckHrMsB2oEgFk3clcMyvxPBZTA=",
-   "pom": "sha256-NcNPBeEtrNpAF6yxeRtn17v03dCZiiN3dMTI3hZ0VxE="
+  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.7": {
+   "jar": "sha256-2L1d1ldBkyh9QzyLBZp8MgvTv59ab2Kxjv/QP2hLwrM=",
+   "pom": "sha256-3BdvR1smPKtp3oiEXfg8W5+Ft/Wgz4f7+sd1htCMcIU="
   },
-  "org/eclipse/jetty/compression#jetty-compression-common/12.1.6": {
-   "jar": "sha256-LeLQy3Lscfy7Uo/Kz89VFXf5Tq7bki8ZAbv2xBUIgI4=",
-   "pom": "sha256-zeesPKXlLqX7fgn5KsWyD9RTNFRJ1WIPxUU3MeTxqeU="
+  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.8": {
+   "jar": "sha256-SCRVwuSyQ5EzVN/VLPKmi+z7mnR5wd6zhQGfl5JfCuA=",
+   "pom": "sha256-dl52ndpDk2/Qe0//VqwoSESLrhoc4NyG8X+83krbZOA="
   },
-  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.6": {
-   "jar": "sha256-j3/Us2UGESzJkmkl1JC79y0AAXtgn0avzbC6KNo6aqQ=",
-   "pom": "sha256-ZyfqumV31hxdNPiQVQk75yH9Y3O7iqep2TTqNSOaxng="
+  "org/eclipse/jetty/compression#jetty-compression-server/12.1.7": {
+   "jar": "sha256-spHtfU9qu2MS0/q34bQ2+0AvCfiJw2LSuvZ8/kMJHCk=",
+   "pom": "sha256-w2jdSGcNbNYgIrefMJsJWG5YnnpzdGJsaPgZrGBxu9o="
   },
-  "org/eclipse/jetty/compression#jetty-compression-server/12.1.6": {
-   "jar": "sha256-Q/pvNPv6a8T0TbJIcJ/rbDVya/qwoWBiqKnI61Uuvio=",
-   "pom": "sha256-EL98bxTkkjJ+yhpRRXSQh2Qlf9dAoqJDw/HHXpFtu7E="
+  "org/eclipse/jetty/compression#jetty-compression-server/12.1.8": {
+   "jar": "sha256-+reU31YJu+l+f/BNjV/zRGBI3Hr3ymTOUrvhnTHEIKU=",
+   "pom": "sha256-RNKA32YwEJFdpAgYyi6QFLxID7VD+XnZeoq5Ka5uUpg="
   },
-  "org/eclipse/jetty/compression#jetty-compression/12.1.6": {
-   "pom": "sha256-WKZbMonrOt8et54quj75/5ynpRQqqMZqVtIeCxjCGXA="
+  "org/eclipse/jetty/compression#jetty-compression/12.1.7": {
+   "pom": "sha256-4cftq/rThgd7EbLYmtl67z36ExI6gvQ0YlEQjkhFhHk="
   },
-  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.6": {
-   "jar": "sha256-iQqmTPw2FwwPPmrhcSzY1IFHeBJ6vas0TpFN/MWnryQ=",
-   "pom": "sha256-O/TI01t+tU2M9xsun7COb+GyhTGJlDTjMx3nuuQ7Tw8="
+  "org/eclipse/jetty/compression#jetty-compression/12.1.8": {
+   "pom": "sha256-qV8RxaYrRTdzk+73vbH4BaTxIWb/5++jyc+sTpXof6I="
   },
-  "org/eclipse/jetty/ee#jetty-ee/12.1.6": {
-   "pom": "sha256-7/Po8cbpPglpMJOlTV0n3Yi5gMNsKYvunvatHXH/U3U="
+  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.7": {
+   "jar": "sha256-CTZtQObbo/I1pFksulMWb0uJuq2vI/YtB6gr2eXa3TQ=",
+   "pom": "sha256-/6Ph6KgzGnSH6hmLGyR5HAPuPtL8TC4mXteM/qxdqcg="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-annotations/12.1.6": {
-   "jar": "sha256-EMoQafHZzuwsAqqYHnuIJQYo9NxJCrGXfwTZoKHlBkE=",
-   "pom": "sha256-okWxg4LnBQXagS/IDy/cYDpA3BAGwm6WZHs6XX3LdGM="
+  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.8": {
+   "jar": "sha256-6f7E2SuLC1tq3hgmiUTeKHEN+P6DQXwtVnDLQlQLCkU=",
+   "pom": "sha256-9z3zxNRBbdI0rpEJF8Yk7lC3Dbfi06l1sD2s3Gp+VF8="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.5": {
-   "pom": "sha256-nFC/sM5r0SaP6HzzrRabIDLrPLaP/LkEeah5MjUUOZ4="
+  "org/eclipse/jetty/ee#jetty-ee/12.1.7": {
+   "pom": "sha256-id72+SXP0VjuCeWcm8dy57knMjVLgVz+smaaAB4hqdY="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.6": {
-   "pom": "sha256-CE9w8g9vUT3GSmiz5ciwk2AilFa5e5mB0pZ7KkKOVxs="
+  "org/eclipse/jetty/ee#jetty-ee/12.1.8": {
+   "pom": "sha256-2JMFMmNMUhu/i6wOTmv93LSJELUCqR1JqKz+XXH6FsM="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-plus/12.1.6": {
-   "jar": "sha256-loQ8x98/HM2zLoVICR5opI9zwQw9LKEjdKmN0MWVEB4=",
-   "pom": "sha256-aA/BO2yI1DE5uzsO3ff8RTvUxQcbSindiOTNHFr+LHY="
+  "org/eclipse/jetty/ee11#jetty-ee11-annotations/12.1.7": {
+   "jar": "sha256-Jv593ID18+aOcXfv+ydxKhBq5hM4TwQWhD8stmXi7qo=",
+   "pom": "sha256-NqShKK0P7e1Ubu/Y8nGXl9DNFOHEJezBPXY7PY9E/8A="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-servlet/12.1.6": {
-   "jar": "sha256-A05ULSAKq3VF+2G2WWqGMTH01yQSn9KZtnEigSOJGao=",
-   "pom": "sha256-jGCh5Ov1s8XG/K7WTbwEKQ5dlsvW1XIq2oe8aa8yN94="
+  "org/eclipse/jetty/ee11#jetty-ee11-annotations/12.1.8": {
+   "jar": "sha256-tVef6z/GfcoPnwvQAHVmwkGOJs4TXgM7mVnSy2Id55A=",
+   "pom": "sha256-B9hIhYsjgKUzBow5fYFaa5iBJK2zSrSEO4UZ/G2NGds="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-webapp/12.1.6": {
-   "jar": "sha256-CrG6ofDz+PF/VDZ6yUW9/BtNoktK8vQk0Q4R0vCLN0U=",
-   "pom": "sha256-Zs0RdrJl9iwO35ZXEC9HpfI5vXucmDJSpCagJKgQRHc="
+  "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.7": {
+   "pom": "sha256-qm/97eqMRilMwMBd520VYOe8G8iHh1JwsmUOmJ/ho6s="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11/12.1.6": {
-   "pom": "sha256-4aAE317LGw5YDwImBS6UObcMI8+DzZEBmc+rcR//CJk="
+  "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.8": {
+   "pom": "sha256-fdsX1uYjp3oCE0SHbFMhqFHhx5IopS+njTCDHt8Pync="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-client/12.1.6": {
-   "jar": "sha256-0kzgZyMfvr3Jmd46bCW8aqsO+fshovqat0tcnqQ8tg4=",
-   "pom": "sha256-kJB9D0VxN7gc8QtGY9M4PikFwQUiIlpdTTeGPGaxGSc="
+  "org/eclipse/jetty/ee11#jetty-ee11-plus/12.1.7": {
+   "jar": "sha256-/R01qbImNqnswI1tP20NLNlraAkEGvH+YpbNgL9Z+EA=",
+   "pom": "sha256-cxBws2RgSvhhpDW32iHQmqnNfnX+2mlRt++7KHXrRjo="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-common/12.1.6": {
-   "jar": "sha256-fvKbTHOpJEgc0ZkjsVVQyskijxaM6/+nTWSOo5ut6MI=",
-   "pom": "sha256-ORe5OPI0FadRyGyEby4I4WOUfuHNU+346LSf91Cm9BE="
+  "org/eclipse/jetty/ee11#jetty-ee11-plus/12.1.8": {
+   "jar": "sha256-hb2ZyW5QrCzN1Djpcd59gsXda6GuI4lV2GD3bLGxcN8=",
+   "pom": "sha256-rPQmWnPOWhD7joTNspqT5xzwLhR1zN02HgyYo/aiZHg="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-server/12.1.6": {
-   "jar": "sha256-W0f3y6Ym/Qwc2EKSl8TNAELrF86Ok8b8OsPJE3OgPJs=",
-   "pom": "sha256-6mUGAZp2SrF/CGN+XEGo5n+MHwX8VUZs6dI2OgAibRY="
+  "org/eclipse/jetty/ee11#jetty-ee11-servlet/12.1.7": {
+   "jar": "sha256-igdfYbMWzTHl0apivK8mNYlhsA5NOL+LJp9xM89zTwI=",
+   "pom": "sha256-nTz2lvip6M0VpdR5EluEXx6ipkynio+Nq+L/Sn+5Iak="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jetty-server/12.1.6": {
-   "jar": "sha256-vPBuQMLy1XD/pWOrqB2DS/g+/e5MrjobJCPKeoJyPQs=",
-   "pom": "sha256-aQRMqWZk6lUzJ/aLRIdQKCObUbTjWeqdlmg15Jmm4uw="
+  "org/eclipse/jetty/ee11#jetty-ee11-servlet/12.1.8": {
+   "jar": "sha256-whIPn+Y5pc7PUlEmEsVa7CpTuy6JPGJ2dj/8nMER7PQ=",
+   "pom": "sha256-HUaZZ/oaqJqBJMwFZoM51yMB1BIObLbAtw20qRZIXvQ="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-servlet/12.1.6": {
-   "jar": "sha256-SiY7QtbRScteCFvYSkQYf1zkX7UDYThq7eqGQLZIrz0=",
-   "pom": "sha256-R/HVNN/k5DWLgV60qkk2c5VhTZ/Zor3UVlNmln8E/9E="
+  "org/eclipse/jetty/ee11#jetty-ee11-webapp/12.1.7": {
+   "jar": "sha256-IVMUQBYZkL7FnsCQxdbgkLf/UkyBh5LKaFFSNzsgej0=",
+   "pom": "sha256-M1bUfa7Id9C7GuzbP5nvqk+2hJVAPkNk3VfOi9o8u60="
   },
-  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket/12.1.6": {
-   "pom": "sha256-kCcToS1uLDYF4F1XBzAdyjyA6HYZkqmZWJXlUxQ4pck="
+  "org/eclipse/jetty/ee11#jetty-ee11-webapp/12.1.8": {
+   "jar": "sha256-k6v4f8DNLUR1UvKy9NJ3sCQ+W95rTn9rrN1D5ysYT9c=",
+   "pom": "sha256-RJ8ZPfeCM0imLxln5s6VLeh0ciVNiti9Yq47Yi64OeM="
   },
-  "org/eclipse/jetty/http2#jetty-http2-common/12.1.6": {
-   "jar": "sha256-cTgJu+Ciujbyzez9K1NiUGUppBROXFwIMEwEdIqcVCY=",
-   "pom": "sha256-9w8xC9uHXwJhrkpKx+8CZNrHfvwSXaSK4U0B2j1Kwfc="
+  "org/eclipse/jetty/ee11#jetty-ee11/12.1.7": {
+   "pom": "sha256-2T79EmehHQ9i4xSb+5Fv7VWpqYE4Kj9GfWjvuPShklw="
   },
-  "org/eclipse/jetty/http2#jetty-http2-hpack/12.1.6": {
-   "jar": "sha256-Wa12EwxcPGl6RoDwD1yEeh6or0QUmnS85s98761Cnms=",
-   "pom": "sha256-Xsr3wJ3NiSWfLIaVlIOqnD3YhtQ0cYFxrjng4Zb0lbo="
+  "org/eclipse/jetty/ee11#jetty-ee11/12.1.8": {
+   "pom": "sha256-Gorww6gwNMZ3Ppx06XWrzcezwuS9+qiVLGkd6j/mTPY="
   },
-  "org/eclipse/jetty/http2#jetty-http2-server/12.1.6": {
-   "jar": "sha256-4N5EvLCNgqa6Uuv3++UxymwCtZE60sVdiGvXoVvk61E=",
-   "pom": "sha256-OVkxBkL/w1Bhju3aR+HNn6UFPV4ZkedcuakPrl5DDjI="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-client/12.1.7": {
+   "jar": "sha256-UF/Qkx0fx9mK76FNj5e5OnnLu2CDZPqzz02Br09Jdk4=",
+   "pom": "sha256-VeKoUrCWufNV1jJb1s2pmVIUxGJ8enbgCMoCmaxOIU4="
   },
-  "org/eclipse/jetty/http2#jetty-http2/12.1.6": {
-   "pom": "sha256-aDLfF7dlHEnDE8qEZTMxMbsSkEXCphDisR5IGdE31z0="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-client/12.1.8": {
+   "jar": "sha256-TUeIztLlE/fIc/ITZSVautXY+P8A3Hb8aJ2CFTXudgg=",
+   "pom": "sha256-mT3F9JQXY4OBzNfMb1aBrE5G3Y680jSVShHK31e+oyg="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.6": {
-   "jar": "sha256-qHVHLoC6H+EsjuNpgiPK70LfL82QtUVUS+Mv9ooL2jg=",
-   "pom": "sha256-Zthq47lzXx+rnGe+WJkFrdFhqA+YGZghd1IU1AJ699k="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-common/12.1.7": {
+   "jar": "sha256-e65Fsb0u0s5V6+tjs1JcUVS0LAYSM1EiHJ3qVswAV7E=",
+   "pom": "sha256-bODSqiUgHy4iHKIoqY1guyglrqT4wl+BypmL19xW120="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.6": {
-   "jar": "sha256-1tSUzK4aOQRLY8HwI0HCZH2FbAPz7trrjFQsimhPV74=",
-   "pom": "sha256-m48osYjoKbIlCkzX99VNpCMvKO9FEGQl0wSV+8fBCe4="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-common/12.1.8": {
+   "jar": "sha256-MQKO+u1MakVz1/Jgg+Tsj35gGeSxUemzz/uzNXpie7k=",
+   "pom": "sha256-KY15KaP/43+ZZv1BX1Y66WE4jbfl63hL4LmWb33VE3M="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.6": {
-   "jar": "sha256-KOlp2T8NjiYw++GptaH/V0QEAzDPXJp8tzRInnFpNXU=",
-   "pom": "sha256-Xx1GI8hjpJKRu/b/jP5AYuJECAq/PPZmsHB9SCArTqE="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-server/12.1.7": {
+   "jar": "sha256-9HEsMVLuB3vsP47fIghI65PLHELG/UywYWLa9vicpkc=",
+   "pom": "sha256-0l/Wkc6T7B9xecC/bA2CW4aU11sLSYqKvGkCBcxrXWM="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.6": {
-   "jar": "sha256-Gza9j9q/6mft7nXS3XjQY+0n9erT7CURpBL2APzbFYY=",
-   "pom": "sha256-L178uai71kxdg0U/Oku6/mD2mf4p6ZOmqCYz/+Lc5Zk="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-server/12.1.8": {
+   "jar": "sha256-vSZ0FZTzmnxnzH3PF5dCKKYM4dDSW8P1EbzmDq3uL8I=",
+   "pom": "sha256-gzAdXKFu/tiR9g2vofwDbbDKuzLC4uM7hVJ3uMOIIHQ="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.6": {
-   "jar": "sha256-e4jUb1mhG7TZt44neILGUz2mbiDXh5zoEy7PooRgpdY=",
-   "pom": "sha256-UZVz6xvTkvkh68fazxQI9gY4/RBMGW4hGJTy4n8Erbw="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jetty-server/12.1.7": {
+   "jar": "sha256-2zAympvjcsyWJDR0/lzeeh3zsx2VjAYd0kfXhvAKhIk=",
+   "pom": "sha256-NPK2VVbrFr9PrIWzGuwBOOYJ0nMVpuF/E4eOx4Jlvwc="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.6": {
-   "jar": "sha256-qg73XPDTzo2l8vAiah3DDRhbvtjU7yJb1L+NZ6bfR+0=",
-   "pom": "sha256-eo2M6ROYN0SApjsCP/GFNdd/pPp++YAHtrm5tuhqUNU="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jetty-server/12.1.8": {
+   "jar": "sha256-P9n9ct5ZVVZpwni3lg2R9u82OaGd47S258gCFJViTOo=",
+   "pom": "sha256-1VamuHGQoQ9bBH7QBxSZ+aejTrwazPDaMufy0LPd0rc="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.1.6": {
-   "pom": "sha256-V2VfJBBVWAj79ZCa6mywVtg/toEA/GrYwmIjXRgN5qo="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-servlet/12.1.7": {
+   "jar": "sha256-EZwnQmWXvtS7WTTOc8RcxexIwq2ByU9RuNSs2zlMTRM=",
+   "pom": "sha256-FFxA7EB5wlGL00xEONsQ4fwRk187oAu7G07c6YMl0Zs="
+  },
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-servlet/12.1.8": {
+   "jar": "sha256-bkTVEouNRUwnxle9mT1HVNUCF+LtrSMhh7hTYCOhxJo=",
+   "pom": "sha256-DuzqHNZ/h44fd7cPs4FMQALz2LD0tty1vd/uBZz3Iz0="
+  },
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket/12.1.7": {
+   "pom": "sha256-7MDQuVi1oaDh/Z+1Y5TnWQ4hD7ixxQYjJRXXjLhjtAU="
+  },
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket/12.1.8": {
+   "pom": "sha256-H5z/IYoEa7cMrgt8+fuBG9BldW9RiEG43GdJlxNw9R4="
+  },
+  "org/eclipse/jetty/http2#jetty-http2-common/12.1.7": {
+   "jar": "sha256-NdAYu/mJzbFJO77P5537TrAfFe1/G6GPZphReni7SO4=",
+   "pom": "sha256-uwaS//2N38+0GwadzJFUqeQUin2IoYKyktEWmxgApFY="
+  },
+  "org/eclipse/jetty/http2#jetty-http2-common/12.1.8": {
+   "jar": "sha256-+6Y4pTq9OYXQy1aO01Fwy3CNvdo2SqbAh6TlSkrYUMs=",
+   "pom": "sha256-E/Vb3/5e1m8bDl/7CCFGMm7vvvhsd3okT2h+a7N5kc8="
+  },
+  "org/eclipse/jetty/http2#jetty-http2-hpack/12.1.7": {
+   "jar": "sha256-QSH9F9r9Iw3N5KUxx8DexKKoSH3GoEofY76TRQ2mC7Q=",
+   "pom": "sha256-9xnq8L2RCrfQav12dJIw/W6pvYVGCdgHGFizzCaPlwA="
+  },
+  "org/eclipse/jetty/http2#jetty-http2-hpack/12.1.8": {
+   "jar": "sha256-frf8PRQg/MjATffN2ONfbpapJ/WkzEVXNNEIr3B5qJg=",
+   "pom": "sha256-NH2Y8/knqJUCF5WUJGV+fyMlMbEik5y3Gwfr8Kkmj3o="
+  },
+  "org/eclipse/jetty/http2#jetty-http2-server/12.1.7": {
+   "jar": "sha256-o4xHxSLHm/BALD5gtmItr+pjjmIeoSKg+rFMrt7B3so=",
+   "pom": "sha256-0QMb2I+urtmcESyInjAz4ow+TCKKXuISB7qtefmfvd8="
+  },
+  "org/eclipse/jetty/http2#jetty-http2-server/12.1.8": {
+   "jar": "sha256-5cmei33DhvbmGmYUWBKODApqQL4p3xMzcVMo4PX+soQ=",
+   "pom": "sha256-lW5INFPqEllBlU3D10znENnmzXZEDMyS91c3tauMJEg="
+  },
+  "org/eclipse/jetty/http2#jetty-http2/12.1.7": {
+   "pom": "sha256-SSYDrziC+6VSJ0DoBUZGtR4T58AIEseqkTc9fKRZ82A="
+  },
+  "org/eclipse/jetty/http2#jetty-http2/12.1.8": {
+   "pom": "sha256-gKR2mP3cZPExvQHzGC9JM2vyiwl9Vow00GJ2vtJU1/8="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.7": {
+   "jar": "sha256-ZoSkWSxk7e3+fWOmN7GiWn5baKp0YlTgJoNcHWzdLIE=",
+   "pom": "sha256-o3Op0dH5vuuN3DK7KLXEvAGtauttr7ZrYqG7HED1l54="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.8": {
+   "jar": "sha256-fi2zeW52Cyf/uViAQ7O58gUUn9xX438VUjtzBlpQFtE=",
+   "pom": "sha256-jDihyDQJyWTaZze+Je2oEjoxNdKDk3dZpLLNHjadUec="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.7": {
+   "jar": "sha256-py3EGZMiF5sulZh2mi7A5O+iWgc7hCyQHy1OGMOg/aA=",
+   "pom": "sha256-lmikq1rbcBpPOhbn90hI6/l0EGjlZombxx4RrgspJ8I="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.8": {
+   "jar": "sha256-HVo2LjDvERVsgcKysS1mXlQB+K48R7XH9u5vt63OMOQ=",
+   "pom": "sha256-qvPpFC43j0QsJ+r5PxRaWcMzjj2VyMBNVDwQN+Dzdog="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.7": {
+   "jar": "sha256-qsNyTU8pZ6AyUUl5PW8TvzkGGomBMINJtySR3MAwn2Y=",
+   "pom": "sha256-Kt4ivBQ3BrBjSwxkrZ533b2uVGjoFLATTyaIQxXlj98="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.8": {
+   "jar": "sha256-2hqkRw6T0Y3H2Is61w4lm2xilxkrxwM2izw7dZrKr4U=",
+   "pom": "sha256-gq+fYGbU5XikMXrdZQI44J9hNHO7pQisI+1Cb/4HsDA="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.7": {
+   "jar": "sha256-Bfh78PC8/vckB/WO32iHTCnq41MLsnbCRcDBYPCYN/4=",
+   "pom": "sha256-tnnl4Al6rJMx05iXaBLlcyqJtHANbY3sLA3AztEi0eg="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.8": {
+   "jar": "sha256-MO+WkBgyV+Ww5WgzYnNZNB0VL5/1HGSuUrXijEC89IQ=",
+   "pom": "sha256-crMtSCp7KvG/bfFV3Chv2DCtOndBUVzYhuJE5nffwpc="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.7": {
+   "jar": "sha256-gd/fbJN7IK0x6qqFgo2TkqBr7e7+S23WcI/xAnQY5ps=",
+   "pom": "sha256-LZl7IKqN2xcbN0U22ZUQPcltqObgzXqk3KJnDqaGYHk="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.8": {
+   "jar": "sha256-mBdJ6axfSa6ccaw34dhk1gAPQ8J7o2uUfRC3fx1Pylc=",
+   "pom": "sha256-Sh1Uq1JT258Z0Yg7iKBqlP0GsjgeaCGbmOCkrCpejdk="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.7": {
+   "jar": "sha256-MSsSSANbkuw23Y0NB/3oHbwIPHCMVUsNLX2DuoHLf8c=",
+   "pom": "sha256-UHh+g0V5ZobMgMZ9F6wKbKli+hNjMNXRj66D6UaHTUg="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.8": {
+   "jar": "sha256-wWQG09MPYhbW4iolwDar+2gVIbrR5TNDg4htY2i+Yhs=",
+   "pom": "sha256-fZMw27S4hK11rk/2UJ+3va6zKkcwegegYvWgrN991ZY="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket/12.1.7": {
+   "pom": "sha256-7ik5Wx/oz2r/Ipqryj/5KuSfNitTT+C8TvskGq+ktPg="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket/12.1.8": {
+   "pom": "sha256-q/OEPucjRgV6n5gzrnRYOykvCIUzluOf3wvdlCOkldM="
+  },
+  "org/glassfish/jaxb#jaxb-bom-ext/4.0.7": {
+   "pom": "sha256-WjlgZhzu99sPfohDSu5y90HJ7JCzYbz7NH3WOqKAjWM="
   },
   "org/glassfish/jaxb#jaxb-bom/2.3.9": {
    "pom": "sha256-9jCaWUu7NBuuVtF0bTfOiq0fbOIi3bYCxoDHSJmtQ04="
@@ -2132,10 +2318,19 @@
   "org/glassfish/jaxb#jaxb-bom/4.0.6": {
    "pom": "sha256-frfNg7krfC/QqK5mvLNQY1TxZqE/gtKmbB2WJZcy0qU="
   },
+  "org/glassfish/jaxb#jaxb-bom/4.0.7": {
+   "pom": "sha256-97VFomqCDe1lZWKEf+rTMd9+DM8okww4JIGgcMn25b4="
+  },
+  "org/glassfish/jaxb#jaxb-bundles/4.0.7": {
+   "pom": "sha256-On/tJcnzJVjtkiXfYuAV89fbXxt99LTZ+OSOyu9dKW4="
+  },
   "org/glassfish/jaxb#jaxb-core/4.0.6": {
    "jar": "sha256-670nQge0hg0NxuLUTW29tZRc7eASItLlBmHUX11GwPc=",
    "pom": "sha256-5QE5dojXYwFJGmZA/I5PmoW+EkwaGc0+9Aa/BXv4ELc="
   },
+  "org/glassfish/jaxb#jaxb-parent/4.0.7": {
+   "pom": "sha256-S74O8mgwHn9LGOIJfdUrHQLeB/DJ1osJsc6SegYxtyA="
+  },
   "org/glassfish/jaxb#jaxb-runtime/4.0.6": {
    "jar": "sha256-HA1X+MJflgXVovetCodYGJN3ashbALEBsmUSWO2qkRg=",
    "pom": "sha256-XBFy9Czz+rcUb6M4ITeWxkhD/fMipZPiRT3M8pgGYTE="
@@ -2147,9 +2342,6 @@
   "org/glassfish/jersey#jersey-bom/2.41": {
    "pom": "sha256-MZBsZuDom596ThJ6En17IkPoQAyUsxBtM+BHKNgOYUU="
   },
-  "org/glassfish/jersey#jersey-bom/4.0.0": {
-   "pom": "sha256-xUcMOr8/QtNyHQo137qtS6NkMJy36M8vyBBX+R1LFhs="
-  },
   "org/glassfish/jersey#jersey-bom/4.0.2": {
    "pom": "sha256-EjPg0OV9fSCzEd5GNk9hF4LQlqMkpPtKzEDFUVehguc="
   },
@@ -2172,12 +2364,19 @@
    "module": "sha256-Swox9GWZkeZnjEwHd0hB6mIjndHnmCaJDkYHzXIWEzs=",
    "pom": "sha256-fWTxAcu7T7Xs5YjGWGzAJqCYfx8a53Yp5vBSxySROiU="
   },
-  "org/hibernate/orm#hibernate-core/7.2.4.Final": {
-   "jar": "sha256-WL7tASWDUxLMR5wkak5E7hDhZdE/TbMmPN+rIf/m2uc=",
-   "pom": "sha256-dmVH4c/fyd8i5wJEvj6r2VyR8bOj4xBJUpGnsCrkX5A="
+  "org/hibernate/orm#hibernate-core/7.2.12.Final": {
+   "jar": "sha256-5x89QI82qJY0u7mEIgRR/BnLrRbYuzoL3B6JIAAh7fA=",
+   "pom": "sha256-Dr+JZYMYoE9CkpL7RHFr4p8nq9+KBHfu7oXyCrGBrR4="
+  },
+  "org/hibernate/orm#hibernate-core/7.2.7.Final": {
+   "jar": "sha256-fETYrudTxMmLIZD4v42WXXiYd5pwqZy+mXZ7qeFpARU=",
+   "pom": "sha256-ebzzbk5RTWTpIlpcvcuQM1bEebBsRKey695YAcantT4="
   },
-  "org/hibernate/search#hibernate-search-bom/8.2.1.Final": {
-   "pom": "sha256-5LMzN/rzYhKaIgdlh2/phjylEkWOmTDJ+ULf+FBSDKY="
+  "org/hibernate/search#hibernate-search-bom/8.2.2.Final": {
+   "pom": "sha256-yEQk4HUV3LTnbNE+w9up1WgyL2nh782aoByocdkv24A="
+  },
+  "org/hibernate/search#hibernate-search-bom/8.3.0.Final": {
+   "pom": "sha256-rTA228LCnKccrDyAWDr4NCKYNkfYqA9LmJmd7n00RZQ="
   },
   "org/hibernate/validator#hibernate-validator/9.0.1.Final": {
    "jar": "sha256-JfQBGPpMUPhSLQkNJdUtWjiVOwzNElCDXwUue9MWTOA=",
@@ -2189,6 +2388,9 @@
   "org/infinispan#infinispan-bom/16.1.0.Dev02": {
    "pom": "sha256-HQiV4DQDjxc4+WwKwKxRKF1TXvFqiX+RUoIQN3obbkE="
   },
+  "org/infinispan#infinispan-bom/16.1.3": {
+   "pom": "sha256-/eUzwbp3B2nw2ogRH5xgKBDYYOsWHFqIdFcMM/s1pqw="
+  },
   "org/infinispan#infinispan-build-configuration-parent/15.2.6.Final": {
    "pom": "sha256-Om9mkHTwu24ztx17FOLxh3jFB0X2QNcCfQOA1smMSQs="
   },
@@ -2211,12 +2413,12 @@
    "jar": "sha256-gTMoCgqkQ1i+nRNrUjcDQvRVzLlEquB0OCIKd2YleKI=",
    "pom": "sha256-EBBlOpAAx+qoVqJx+E0HH/Rt6nojdbhKitmiOz5lPOg="
   },
-  "org/jboss#jboss-parent/51": {
-   "pom": "sha256-Lh91oQ4VgfMvj/1mKRQU5ZkMfJZruwedu1IVGEmpzM4="
+  "org/jboss#jboss-parent/52": {
+   "pom": "sha256-BhW0KeOiGg1r2SXQnt4pN4kgNCcrTNBLuathfVfnK0I="
   },
-  "org/jboss/logging#jboss-logging/3.6.2.Final": {
-   "jar": "sha256-9CPge//Oc78rbMhy8wmBwG/pz9WoagtPX73RHP4BSOA=",
-   "pom": "sha256-N3C1wQ/QiQBVVTq+mzf8niXgrn9VaxNEKbNCR7oaJAk="
+  "org/jboss/logging#jboss-logging/3.6.3.Final": {
+   "jar": "sha256-fBLuV1UI+B4isduTNLlp0OxU7w/R3Lok7qsaRCNfw2Y=",
+   "pom": "sha256-5nNJBoOzUreehcIt8Ts5bks55fJc/vnBueg17RI8DKQ="
   },
   "org/jetbrains#annotations/13.0": {
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
@@ -2242,11 +2444,14 @@
   "org/jmolecules#jmolecules-bom/2025.0.0": {
    "pom": "sha256-MiFyJtFVyacdi+kJiDx3TF/9n7iuqpUkD1mQfA4275Q="
   },
-  "org/jooq#jooq-bom/3.19.29": {
-   "pom": "sha256-9gHsJC7uvOCjeYRDrnRxzksqDxf7xA1bEMROGCOAeeU="
+  "org/jmolecules#jmolecules-bom/2025.0.2": {
+   "pom": "sha256-19pW5hKtkYCw5/uv75E+mZaUIYMykkdbzCTZt79K2HI="
   },
-  "org/jooq#jooq-bom/3.19.30": {
-   "pom": "sha256-Fw69xRa9A1PlJDv6eMsJ6uRCEW2E42nXWi9kUnus+q8="
+  "org/jooq#jooq-bom/3.19.31": {
+   "pom": "sha256-6D1z3h5xwvBQ0Q/cK6WX+NpP1TaaaA7kaB7w1xl55GU="
+  },
+  "org/jooq#jooq-bom/3.19.32": {
+   "pom": "sha256-9s3AmRli2WcmYkygyX3TBzsY9WvZtwun/CSN8hN3C84="
   },
   "org/jsoup#jsoup/1.15.4": {
    "jar": "sha256-AGgw0Hl3EECN5VicGNhkNDwO8aOgxgPJyxOMlDtn2aQ=",
@@ -2289,6 +2494,14 @@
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
   "org/junit#junit-bom/5.9.0": {
    "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
    "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
@@ -2305,10 +2518,6 @@
    "module": "sha256-xI2Y9e3P2cVeefrLugEB98G6CIY0ib6EqRYrmaGG0cI=",
    "pom": "sha256-4xXFzLsIchbc4ErnDDK/F2K+KguKQ++B47p4MXpM1cg="
   },
-  "org/junit#junit-bom/6.0.2": {
-   "module": "sha256-CXdtx1DgfltFk690n/aPkYB/nFTDMHUcn0tPHqZScdY=",
-   "pom": "sha256-w1iXvlPvCDmGw/CRGt53SctCrrQAyZH7ruUeRjn3uak="
-  },
   "org/junit#junit-bom/6.0.3": {
    "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
    "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
@@ -2343,11 +2552,6 @@
    "module": "sha256-U1qGeP2rxB2/DEHMW3Vh7xINdWUMPcOTAqfWCTdmE5M=",
    "pom": "sha256-eofYxqCn2wJgsAzjAxgPb0HQQFYoldaARhnV227iMr4="
   },
-  "org/junit/platform#junit-platform-launcher/1.12.2": {
-   "jar": "sha256-3M8sH6Cpd8U60JSthZv93dUk2XWUt2MHrXh95xmFdX8=",
-   "module": "sha256-UKBqBDdOMA57hhWIxdwNAhQh4Z8ToL2ymwYX/y/ehdE=",
-   "pom": "sha256-YZFFzSFdMiJTcr5iW7ooaD10FC/uGl39scZLUv6cC1E="
-  },
   "org/junit/platform#junit-platform-launcher/6.0.3": {
    "jar": "sha256-MVYINy5NxEvKDMs66KB+zCBrM2cDP6BXSKA8zVY/EwE=",
    "module": "sha256-glZnrWqEsMW6dTdSvpqZ4wFL/lKRQ7xmtGdNkbA/pbg=",
@@ -2385,22 +2589,28 @@
    "jar": "sha256-/WxwPCsAuRTzrbwnsYB3pwjz1pkvGSQsRE5zfGzOAk4=",
    "pom": "sha256-gaVJ/8nISoefwe5k1jAHqwClOk75avtTaQ8oRWker5g="
   },
-  "org/mongodb#mongodb-driver-bom/5.6.2": {
-   "pom": "sha256-J6xTaeZs5XbBW+DeW+TU37Cm/xW8NNuL1/atPtSyAHM="
+  "org/mongodb#mongodb-driver-bom/5.6.4": {
+   "pom": "sha256-1c92liX+WdxT9biqOwTnR33SfZFN/pc59ToB7vM1BKo="
   },
-  "org/mongodb#mongodb-driver-bom/5.6.3": {
-   "pom": "sha256-oKvUhe1Ba//JvOYZ6iRVFEADrU8atg4iNtASm2yymq0="
+  "org/mongodb#mongodb-driver-bom/5.6.5": {
+   "pom": "sha256-JL0tifFAIOonRYQymYaqO/26sen4oH0JEyKBmtsq8qE="
   },
   "org/mozilla#rhino/1.9.1": {
    "jar": "sha256-EtuyJM6hJKXTKWhyLo6xYclnvxXzyaeV0bBVkrEUeXU=",
    "module": "sha256-oqbODe2NGjalKCgkcu5sCGfhWryXO6or2qdeJXxRnok=",
    "pom": "sha256-vz1hfZ7cOj6y/vcQhspAhsqCCbE9TTWY9k8C5QxGgUg="
   },
-  "org/neo4j/bolt#neo4j-bolt-connection-bom/10.1.0": {
-   "pom": "sha256-FJWkzLHYEFuoxIRykL+LQVI6e32ewm+enE6rzsl37ZI="
+  "org/neo4j/bolt#neo4j-bolt-connection-bom/10.1.1": {
+   "pom": "sha256-mtbY3RtF9CJVqKNBrylVrpMpF3uNfL9c3cNCwDOdpVA="
+  },
+  "org/neo4j/bolt#neo4j-bolt-connection-bom/11.0.1": {
+   "pom": "sha256-Im1oFKMG2C1L1VmoQt04RArsy22uOOIptT0lNgu1HeE="
   },
-  "org/neo4j/driver#neo4j-java-driver-bom/6.0.2": {
-   "pom": "sha256-sq8h6KbJwzrldPjglnGW5R8JVAqZzmWJ+3J5jMLyXxY="
+  "org/neo4j/driver#neo4j-java-driver-bom/6.0.3": {
+   "pom": "sha256-BzvNiIjefK0mqHGpJfDGLbrIySuLDb2EWh6coHHw4z4="
+  },
+  "org/neo4j/driver#neo4j-java-driver-bom/6.0.5": {
+   "pom": "sha256-IxjHweN6qYwozJguyNayeohkHkS1ytMV+Vosr7rc7/g="
   },
   "org/objenesis#objenesis-parent/3.3": {
    "pom": "sha256-MFw4SqLx4cf+U6ltpBw+w1JDuX1CjSSo93mBjMEL5P8="
@@ -2471,9 +2681,9 @@
    "jar": "sha256-yrHNZ8+iXCXeQ0jlMimAKCiKh3ugHHfRYZ/kVBYZM4c=",
    "pom": "sha256-KTQ79/n1Jz41ElfEm8EDoHXwsf9SS5tivYSUKZVmsb8="
   },
-  "org/projectlombok#lombok/1.18.42": {
-   "jar": "sha256-NIik6ZlMJllrqs7r7ljK02pQ472uxb5ytYNNPDtWAwY=",
-   "pom": "sha256-ptIdhmGC3OpTRZNsTCOjLrTjfHO7au+oYH7hERU0Bf0="
+  "org/projectlombok#lombok/1.18.44": {
+   "jar": "sha256-xukb/cNYux77Je4YXpWq+bYABD5fgdA712rvwBA1v4Y=",
+   "pom": "sha256-OVHse72PKj1jcndGuCxzpU0+xEqe4l/8L2PGmW6eUGo="
   },
   "org/seleniumhq/selenium#selenium-bom/4.37.0": {
    "pom": "sha256-RPEDRxkvwDC27s5Y8NEPWKpTvCgwVyvb8QD6H3G6vB4="
@@ -2525,55 +2735,90 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springdoc#springdoc-openapi-starter-common/3.0.1": {
-   "jar": "sha256-7ifM8yENojWArzMR8/VXoLuJjtrdxe9co0CH44NyjNA=",
-   "pom": "sha256-+V5it0fhw52pmflWN2+DomQ/yEz1hCXyfbb4cMlCJc0="
-  },
-  "org/springdoc#springdoc-openapi-starter-webmvc-api/3.0.1": {
-   "jar": "sha256-g0jO7EirQzxjHiX7JbSpboOqLmkNyiLTd0deEA+KDiA=",
-   "pom": "sha256-DnoJ2Si2lELy7RQNNxKpD24+Z19chly3EKzfNG4MO6U="
-  },
-  "org/springdoc#springdoc-openapi-starter-webmvc-ui/3.0.1": {
-   "jar": "sha256-Jn8W0OWcqHskFl9SGhypI6uyZ6K+8cH6y5JxXL2kkUQ=",
-   "pom": "sha256-Q/9HCXxUiKywKMz52Y2J3BQ/yeLkbT0hX02gLnRt9XM="
-  },
-  "org/springdoc#springdoc-openapi/3.0.1": {
-   "pom": "sha256-7gUsDEpyfmWiO36M6BfyPfmxVMYsom8/DJkSJPlVqmk="
-  },
-  "org/springframework#spring-aop/7.0.5": {
-   "jar": "sha256-7KGkNdqXHgsmVXE16sVW0ba4bbehpeylHWHwJLvdYNs=",
-   "module": "sha256-xBMql06Mz0i1XZOIJR5FtmMwjiBWKQlZRCTu5F5cktQ=",
-   "pom": "sha256-+7l0nyzIi/KzJ1jjSwAYUWFsNBm8yWiHa+p7Vm0eJqk="
-  },
-  "org/springframework#spring-aspects/7.0.5": {
-   "jar": "sha256-5Ur+wQ0pcVueBzTwxkoy+VCvWSNR+wnCttCjvrbwfDE=",
-   "module": "sha256-jR9I91cbSXIYhPMyqY6f/DNO5ur7ue5IQWCcoN3FgI0=",
-   "pom": "sha256-+ej2p06eVcGgY0HNimm4NCt+eocXNnmVjLS25EA1LDE="
-  },
-  "org/springframework#spring-beans/7.0.5": {
-   "jar": "sha256-YXnWFdJDVN23v6Ra+G5pR4U/3mLibCGYU5696g/zkgs=",
-   "module": "sha256-wYglqJSuGDYkpCJleFoKNo7JdjbfI50ZicsqnL3w+54=",
-   "pom": "sha256-GXG2D8rUMKyTlbbz1pSeBenIWD/Y6ePINLhKrmzKSTg="
-  },
-  "org/springframework#spring-context-support/7.0.5": {
-   "jar": "sha256-gd0cf4UqgIlq+rwP/72oYoy+cI9lLTcCojxTgyBWCe8=",
-   "module": "sha256-VFKWsivkstqBo+YyCtEHc9FsEhnTIwt2gaUrwFlHUq8=",
-   "pom": "sha256-h7He4Q5zsFp/6TkO7dBw0Hzz0/d7s8jlDDiZ3udE09A="
-  },
-  "org/springframework#spring-context/7.0.5": {
-   "jar": "sha256-QM2XpQhAG3kd1t0PXwpBVNVlDtelIFi/PcwcPfVcMqQ=",
-   "module": "sha256-ul5AKlEE9x9Fbg0DQMI3fVOkPOi/paDD8zwg+57BoGE=",
-   "pom": "sha256-eO2aOu0veNnDSNjDMTWYqnEdzIWAOjpBuXjMydWtfn0="
-  },
-  "org/springframework#spring-core/7.0.5": {
-   "jar": "sha256-dox6MzPdozICiyCtklwv3TyJ7616Haq2XrK+t2LjvD4=",
-   "module": "sha256-Vzycajt6Jtj3RkV5S3vMUjtZgshwbEZAVvyKQpb869k=",
-   "pom": "sha256-sZvCFRrUzT1q+cO+vRdTnrfJGZavgVRZhEYcvXPKKkY="
-  },
-  "org/springframework#spring-expression/7.0.5": {
-   "jar": "sha256-eD5klcLkzUULdN8sRcL4aOROIe+C+Tq9kWDs7EIOkRw=",
-   "module": "sha256-R4Y48orrhLeA4xI0/EZ3R4J8OsG3h4RYc0XeDPwS7+M=",
-   "pom": "sha256-EUOD9g5nmEHYNUZrbyn6/10d0VwBFKZnzxgZBjg9OTs="
+  "org/springdoc#springdoc-openapi-starter-common/3.0.3": {
+   "jar": "sha256-oLWmpThLSjZxj9emnvvUgxH9X0BMls4oamwoXF0AOOY=",
+   "pom": "sha256-t4lv/I0CcQ/Stupm2EspshS5r3v2qDtFdgdYwj3QHHY="
+  },
+  "org/springdoc#springdoc-openapi-starter-webmvc-api/3.0.3": {
+   "jar": "sha256-x+AiF5ckADfq8gyDTy0D+r7D8mBRvXBSvovxafLAKHY=",
+   "pom": "sha256-+LR+h8alsFIsfFmlomxRHgqDGfVW+/FGse/1bIbBIR0="
+  },
+  "org/springdoc#springdoc-openapi-starter-webmvc-ui/3.0.3": {
+   "jar": "sha256-zbMKkDtfmOt1H1lhTzj4B0GPHvumOfbt4LBt41RJuNI=",
+   "pom": "sha256-pnWzfEB+miL8d2oUAm0vI34TeVZAmmCvU6rymQlstkM="
+  },
+  "org/springdoc#springdoc-openapi/3.0.3": {
+   "pom": "sha256-Xy6nRNQfujUohddAT7/Avgl4e2aMYC+iNEmPOgueCc4="
+  },
+  "org/springframework#spring-aop/7.0.6": {
+   "jar": "sha256-0CqeHjCpuFsCxeVLDoZ0WmVwEbHdEkAoubw4fun0OmU=",
+   "module": "sha256-im8Xa0K7hiMpWN5huhcDsFE3afsQcAbWaxpmoXXlnTk=",
+   "pom": "sha256-OmoQ6FzjfxaWCVdWOYXMDkx1Vf9NGCFFwJIPoFOd0nk="
+  },
+  "org/springframework#spring-aop/7.0.7": {
+   "jar": "sha256-wFA7fzGDaPN/DQ4FV/ZeVyzr32HPnDGKfLyteCSw8oQ=",
+   "module": "sha256-89AvInYK4yXmmFU3wvcAsvObVKV9P5gW4++QHn7Z/Eg=",
+   "pom": "sha256-5Lk8y4EMmn3hIZ37F8Try0aHVk4NG5OmmQu8OpgLve4="
+  },
+  "org/springframework#spring-aspects/7.0.6": {
+   "jar": "sha256-oaamr2rj8Ki8wduUAlVCIz9D/Js9rsiiGwGuT+AByFA=",
+   "module": "sha256-juAhRDtqEnjWDkbAudZDRJdG+rUK1iCLsO35pCyKBdc=",
+   "pom": "sha256-ofanZeP7XYixo2K33MPD1OyeIN9ehelUx6GbkrqvD08="
+  },
+  "org/springframework#spring-aspects/7.0.7": {
+   "jar": "sha256-qkoiKfTKmF3Zyj+2YMf7dD4lhiUIepl0bTutTBuH8bs=",
+   "module": "sha256-MacJLAmKtzKbXAGalvJvskKAI8qzKHEMa/IkZzautKA=",
+   "pom": "sha256-s5bd9oyXC2SXtsZZ/td1LUpjjO+b6IvfGqDeciHW7OY="
+  },
+  "org/springframework#spring-beans/7.0.6": {
+   "jar": "sha256-Xnic8+fI7nSMJs5q3NdvUMTx32tN7tcFSDx6Ow9tmR8=",
+   "module": "sha256-ahcFzEVHFy/eAq8zRVQmnQu2GcvVRlnHGjeV2obKQ2w=",
+   "pom": "sha256-/Mk5mcn+7Q62o91kJ7Jp3k0b/Nq2rwZb9Kf50dtRld8="
+  },
+  "org/springframework#spring-beans/7.0.7": {
+   "jar": "sha256-E3db5CaabMguvO5hmp/vFUXJCuVMb7qEoNjG15/2h3o=",
+   "module": "sha256-WpbuprqJtLZ37rR3qUCMeM9qKElbzTQNpOfL8OThsGk=",
+   "pom": "sha256-iwdvUSMA17GyzxsYWo7MhoRVKfCj4R4vgFWAM4JFWUs="
+  },
+  "org/springframework#spring-context-support/7.0.6": {
+   "jar": "sha256-9IgZ2xBhW0FZCHvENVcDaaHvsfOS3fsNzXPsx9bEKzs=",
+   "module": "sha256-O2nrsw1EgEK/xmz1+Minnf9OcI9CvdLUpDMvtiZqJDo=",
+   "pom": "sha256-c1lBO7QFHpHABZE3U8qyTcA9F2F72FOviIMemWe0Uys="
+  },
+  "org/springframework#spring-context-support/7.0.7": {
+   "jar": "sha256-wqUM7NNCrmvffHCugVDKBVajyoQ1rdY27sOmmcCKShY=",
+   "module": "sha256-gKSlvLHRUuSCiaoAs0GTIW/WdsWArB0swJVd1lHQ7WA=",
+   "pom": "sha256-C7cTfyhfNu6je8V9WxxqFUogCr5b0GwGy3lzt6T4dOw="
+  },
+  "org/springframework#spring-context/7.0.6": {
+   "jar": "sha256-uikg1p2WaDQlwObMNxdxXY7BIlmI3LGmAXgVtwzynWY=",
+   "module": "sha256-s06MP6khFf1yLZF5RKzoFbP0Ees4v5xIRieQ8eu83V0=",
+   "pom": "sha256-MpgB2uZOLWPw5p4H59wzwAxEcAB+r+BkBnc0NnYS/eQ="
+  },
+  "org/springframework#spring-context/7.0.7": {
+   "jar": "sha256-SiUgUP2FlcWSLE15Vyj4quSV5BFxs6lYsM7jSbXjWGs=",
+   "module": "sha256-4tPsjUJvGGWoYOClaCFzM4FG2X6NVFnH0BwcWydKkBc=",
+   "pom": "sha256-eRIlh5u6tHmSqBChPvQNbx74EZ2zk7kMOirbv9cREg4="
+  },
+  "org/springframework#spring-core/7.0.6": {
+   "jar": "sha256-z7eoJVdIyGxZtzYRzKFo50dts42GIcmSy28cxV81fo4=",
+   "module": "sha256-pYMAlwbW27NyvPAfosNcJIOdqAAQy9Atqz6lK7lpp9k=",
+   "pom": "sha256-FC2hGRhzB/0SAlqQJtYulQt0QhTJt8/Qgl5q6I0wftU="
+  },
+  "org/springframework#spring-core/7.0.7": {
+   "jar": "sha256-nhwT7W1pACqufrxLfS0dB+MJATovu2OrJmvqhgEil4U=",
+   "module": "sha256-kGfzR6oMhumLbEslGecUGTbBfWAplzHukM43Rsu+Xcw=",
+   "pom": "sha256-QQ754R/UyLt8a0dUd/Pv4nWIVg0Ye9yHVuYDxGDeuUY="
+  },
+  "org/springframework#spring-expression/7.0.6": {
+   "jar": "sha256-FLEaKUjO4TZ+9mG1bXU9xwURm2u1O6v3BKIiHTfu1Cc=",
+   "module": "sha256-S18VYL1hGQdQ1D0/E9Zx6bpwqOjie7X9f1hbNvv79sc=",
+   "pom": "sha256-Aliqm0fCtHyFOWMiaFq4S0bW99ezuV2tQ8wsyBTTt+w="
+  },
+  "org/springframework#spring-expression/7.0.7": {
+   "jar": "sha256-PCPX62K7P73cCtHX+UvpTRUYQk8cmhtN5rG2kG6NDFQ=",
+   "module": "sha256-ByhHw73//Mvv0aQPVU6omdVOSylgzN37C8nXeYQcKSY=",
+   "pom": "sha256-59Kn8wrvZ/m654LSrjVPgmAcCqkThIZ9HhlNjQY/Itw="
   },
   "org/springframework#spring-framework-bom/5.3.25": {
    "module": "sha256-bPPIDzsrxVO0LptyC/9x/bBxUmy4kMVwkz2deAd2JQ4=",
@@ -2587,327 +2832,573 @@
    "module": "sha256-c1FObtnw4rZ83ukm8QT93yc0vPtI5eZEPo1qwbs3UFc=",
    "pom": "sha256-NUCFKBQ8D99ynzuC00PuBaAReU3+E4oMrer86pOsh08="
   },
-  "org/springframework#spring-framework-bom/7.0.2": {
-   "module": "sha256-+3+nBI3qzmuFDm8sqWoIn2C8tKtNKhsZOaG/PrgOHKw=",
-   "pom": "sha256-00mTsqATTgb6NDmD6zdMojzd+LNNcaRsr0sjXuCHwGc="
-  },
-  "org/springframework#spring-framework-bom/7.0.3": {
-   "module": "sha256-zkzSdijO42aONZqQKx8PVcU0hKiukBaSmPFBJUbFmXk=",
-   "pom": "sha256-uu3mVDJ6wgRFMkqoSgBmvEKjDWEJRx5j7utdH4uc2qY="
-  },
-  "org/springframework#spring-framework-bom/7.0.5": {
-   "module": "sha256-pvhsrU/TqrHaDKwt9QebQtutOfxIGkR/CMXxkDz1eBU=",
-   "pom": "sha256-02dGSAsal22dP4GlC33Ne/CQHm2U5EG3p9aDEzemNHw="
-  },
-  "org/springframework#spring-jdbc/7.0.5": {
-   "jar": "sha256-ZNHVOlADrc2Rw5Z44NIac/KaEBBGOwv5M91Nd9NlfiU=",
-   "module": "sha256-VOEDbd/l25X+UAH1cEL2J6uFJD6zmhvi2NtR83muKwU=",
-   "pom": "sha256-zQJ+v7IJ5jWQEJwz1fFz+ALHuR+Boc7AWgkaRBZeNnU="
-  },
-  "org/springframework#spring-orm/7.0.5": {
-   "jar": "sha256-I2Ergf77UEXKDObJABqrnNoNcH/dTroDqAGZovdmThY=",
-   "module": "sha256-tPa4Wh27f29LyVeGL0zw11RVqqUyQxTqtdQuXRQh73Q=",
-   "pom": "sha256-Ba8akzSICv46npkc6umzz0My9+QblLWLD4KmD7+dTJY="
-  },
-  "org/springframework#spring-test/7.0.5": {
-   "jar": "sha256-I17tMVtEyStUTznbAnFnRelqtfRUoYB6eoYU3u5j50k=",
-   "module": "sha256-yFvLmAfPRuzA9uMu0MvmY7f9uqXUdNzHTJoycLdeNBg=",
-   "pom": "sha256-uRNS35yavFLJAaAjE67SXL1fwtjakpYfwCT4JRpQqoE="
-  },
-  "org/springframework#spring-tx/7.0.5": {
-   "jar": "sha256-rP2kBy1La15oQliZUi6aGXsdr6BbrCc1s2yf0zo03go=",
-   "module": "sha256-7EiLwyj62ciSeOLh/Gerf54jeQy/v/mKwMu+Er+H+CU=",
-   "pom": "sha256-K4/ubEw/xg/9H54BvU/ffj++AELVuBU9Us8yK4M9Wws="
-  },
-  "org/springframework#spring-web/7.0.5": {
-   "jar": "sha256-cnkAvbtFj/I5WAG9R9GD3HUkpvmi/LzfWaLgT5rHjfM=",
-   "module": "sha256-JZ948gdHC088fJVq6EadbJtXPUypUWzY9/O6qTfb4Fw=",
-   "pom": "sha256-IpD9i+ZWTPTlfueNNetFRmXfdDbxP0j6Ii/hUtUBSCo="
-  },
-  "org/springframework#spring-webmvc/7.0.5": {
-   "jar": "sha256-asRvpACrF72QDp3j1MWyS0HAiIWyFsbyIvX997nEeY0=",
-   "module": "sha256-XlcGDiMMRrLllOEgZFBvJlTodijtqFn82CpUbE7R+y4=",
-   "pom": "sha256-d2sCxB11K43sKt3uHYytjxko++sFd0KopPIPMDeUKDw="
-  },
-  "org/springframework/amqp#spring-amqp-bom/4.0.1": {
-   "module": "sha256-UqTojr3Jnj8mqfLlv4CMAZuaelBej4WfhpffzhaPuak=",
-   "pom": "sha256-3bCdOwZ/niMMK1E5diE3hhajEMqd8OP5dOclmh2fDdM="
+  "org/springframework#spring-framework-bom/7.0.6": {
+   "module": "sha256-BWbzrij/gW5oNkc2w5s4RxXqE3tyIXwRJOzv4qPDdiQ=",
+   "pom": "sha256-AVb6cRO+cu6/NI3E8orgclxeKnDz1E4juMDrdn8Cp2k="
+  },
+  "org/springframework#spring-framework-bom/7.0.7": {
+   "module": "sha256-6apmYMEqVIBrM6sgp+h1Zd5Aq30HXHceyV2v6FAuNJU=",
+   "pom": "sha256-eXzUb/4oYGqLqEW0jslgo3irKX3BpFBmgedJ5yLsybA="
+  },
+  "org/springframework#spring-jdbc/7.0.6": {
+   "jar": "sha256-c4os6s76074eSNBw5yPe9Hd4tqCdhEYeivjmOeAyPEA=",
+   "module": "sha256-FqtXyCpc/T4HNApA4yUMSdCT0hzkB/QGts7fZDgjUao=",
+   "pom": "sha256-BWMGqNaPzukXRIMWH6tgO0T7TVPnUpw3cVPLZyzpSYM="
+  },
+  "org/springframework#spring-jdbc/7.0.7": {
+   "jar": "sha256-e/h2DryhRFcGgSXdzvLKGxezFH4B0WGqwjRjYmzRI6U=",
+   "module": "sha256-/2Vl0ASWw5H8YB+KLf4qmLVN0k5qwNmfW+GJfpV+U8g=",
+   "pom": "sha256-8SmDhJKYsDjdFceJJPh2dO610Wj2QcD+6ykVOpZ2JaU="
+  },
+  "org/springframework#spring-orm/7.0.6": {
+   "jar": "sha256-RXxIg34bYH6Iq6a0BW892imBV87FhOKuba8kBR4Hx6g=",
+   "module": "sha256-+N0oGOl1OjfjzRjxNeiCOEIEUveu8rTtviD1OoLAK2c=",
+   "pom": "sha256-t3ludc77ZwyAA/U+P31JfICErwZx/z82Zo9tRITOlEo="
+  },
+  "org/springframework#spring-orm/7.0.7": {
+   "jar": "sha256-5JuLjuSvDMMizz3y1y7gPaTw72/EsQVxfjLJXlEQVpk=",
+   "module": "sha256-9ClPUcJGeeaCFtp53MkxU/KkN0VZ1vUoMlSJChbYWFE=",
+   "pom": "sha256-dx+38Q9fpC2+C6+CszkTPtd76FF4vdXltUWWj+9Muy0="
+  },
+  "org/springframework#spring-test/7.0.6": {
+   "jar": "sha256-qgmctmbUMLZl1SolRt3wQKjZai+gZVH09FqFHZb7bjc=",
+   "module": "sha256-TQjmIVrfZ+9+0It/ddS3mOzSseK3K0Cj7NaasRucHAk=",
+   "pom": "sha256-CgCscSJxWXL3K8d4h6vbYUyMnaGTM7DA9BTHtJYnCSg="
+  },
+  "org/springframework#spring-test/7.0.7": {
+   "jar": "sha256-ntX9plILefH1NxSy8weJGhnF/BgYEWn+gdUnLv1zqTQ=",
+   "module": "sha256-dKDBLmSAGUqmDOAgab/h9CiCBF9xLq+JcNNtnD/kOdc=",
+   "pom": "sha256-H3HYJS5rJ81hg/X+kQ7JWxHJmh14vI/z+S+uAJV42dU="
+  },
+  "org/springframework#spring-tx/7.0.6": {
+   "jar": "sha256-ungklrvIeDHgKuUCsAiN4YHLoalRjKiw8v/q39LLgJI=",
+   "module": "sha256-QI7LgWNLJL553bNzLmkJCGiGJdhrAH1GpraHeFKisWU=",
+   "pom": "sha256-FbXCD1y2Ceuc27ATT3I5p67+C2gpE0/2aYwo9erCQUs="
+  },
+  "org/springframework#spring-tx/7.0.7": {
+   "jar": "sha256-1lF6AWS74fdSWtbxrWIZE7OpzolGDnVYATAxavAir/0=",
+   "module": "sha256-DA3dEXu/8StdFk+6/+8HiB7zV5tUg8GZobHd72jnq3w=",
+   "pom": "sha256-vLJrAsrnNNQiS13/Ox8d0aUQLxOVSUvN2efnaW6dkyE="
+  },
+  "org/springframework#spring-web/7.0.6": {
+   "jar": "sha256-amP/t7dE8+SK0ElXb2NpfWNcMIn1UTeTaOBqItLQRsk=",
+   "module": "sha256-7KTmUDcvJOnZWrpbDk767zqCe3e6HRgBaIWp97QESZw=",
+   "pom": "sha256-HdUgoxjJ7E34QeNjm0kkacchba/NISKT6hmzV8AUjQ8="
+  },
+  "org/springframework#spring-web/7.0.7": {
+   "jar": "sha256-28kpjYOEn7AlV5H7hrgOmWz8SCgBzkh5SBrXM9IlxRg=",
+   "module": "sha256-pr9Z7LzcVY91ZKHvZFaXoI+I1CKQ4/p6I+o7A/qO3D4=",
+   "pom": "sha256-MOx1cnJ5tml46fGwel3oSvyzCGm9ba578DeU+/aPlNI="
+  },
+  "org/springframework#spring-webmvc/7.0.6": {
+   "jar": "sha256-/I3s681dAvM922+QDns0JBxqD6qCyUWFnFqNVsouDjA=",
+   "module": "sha256-qh5ri6yE7AzFzE3VtsiqSmfK1sKBnjdNavs4C+GWHfk=",
+   "pom": "sha256-Mp9wHqlQGxRy29rJjtL6EExidpHIRSle2cMfHJU1LRw="
+  },
+  "org/springframework#spring-webmvc/7.0.7": {
+   "jar": "sha256-QcDG7SJEzbzYSplVtLJxfoRm4g6CM1sEPqnOdo3DjZw=",
+   "module": "sha256-w09Ehim8rcWcQzrNE2xEK3lnSPqEWHpXwMr5AYmTSgk=",
+   "pom": "sha256-nSnROqb63s2j65xgeZmQEwWa202Y4eivMbo7zVaoIys="
+  },
+  "org/springframework/ai#spring-ai-bom/1.1.2": {
+   "pom": "sha256-GZjwxGKOmYb5z9YPJMI60RdxCvhm2f/dwLi5oTB5/ow="
   },
   "org/springframework/amqp#spring-amqp-bom/4.0.2": {
    "module": "sha256-qILrQSZgX5VC1v4+/kTIhI/Jd8ABPoY0pMBu7DHbSTM=",
    "pom": "sha256-sl2YBY3+d0ANNEyIW/CvEUaJ9d6XJHfqUtxdoynMxLY="
   },
-  "org/springframework/batch#spring-batch-bom/6.0.1": {
-   "pom": "sha256-T+tChvru9Wl6mUBMisPuKyt2Pm/3ON4djwRAH7kiLFw="
-  },
-  "org/springframework/batch#spring-batch-bom/6.0.2": {
-   "pom": "sha256-AMbn8lpqQU/gHXMUeqPQVdvseZ4fdn+j2gKwoJ0xIOY="
-  },
-  "org/springframework/boot#spring-boot-actuator-autoconfigure/4.0.3": {
-   "jar": "sha256-bT95LG2jdYzOpnYhE5Ok+G1un6Fw3/Pb8kFZnQ+r0uo=",
-   "module": "sha256-Rq5qEcxzXT2Fq9lI5/ZksGRx4IYCZ6d8Q2gKeEKZdos=",
-   "pom": "sha256-gRcatjQm2lUqh+eUHzX4Puos4ecUgThCNM25HJ7BtEY="
-  },
-  "org/springframework/boot#spring-boot-actuator/4.0.3": {
-   "jar": "sha256-5fzaaXKd9M2LUqULdtz733X0/jH5STisJtR0EeV+T40=",
-   "module": "sha256-sfZFuNI0v8xae9zwtA9O+B80Dy5BJ2QXAFvSjk7bRMY=",
-   "pom": "sha256-LazcMlISgDyWNNFtoCI4shwWJVzE5S6yfWsWUdzU5ik="
-  },
-  "org/springframework/boot#spring-boot-autoconfigure/4.0.3": {
-   "jar": "sha256-DRkc5+Td+8TuU5jcz1QODQVSz7Yt6nc14Bo5W4XzDig=",
-   "module": "sha256-MkmK4Usfz0khs8mxqckINwIFK/IedPvvPbQ99/pHh0M=",
-   "pom": "sha256-XhhkvOpD8mNVAe8dgSyjxRb317d2eCHpJvQLtp5fs5I="
-  },
-  "org/springframework/boot#spring-boot-cache/4.0.3": {
-   "jar": "sha256-Sk4r08ps/enPW6loWAgO6COH7Hq4Xzd/cn/VNvrGWkE=",
-   "module": "sha256-YlDVOPZMZJgoWWnJkFqq/vsGy6sKnAZG+9rmKjwc0vM=",
-   "pom": "sha256-6U+Aid9H0gwysC32y29Gxmhfx4lXaRLFpmEb61kHJhI="
-  },
-  "org/springframework/boot#spring-boot-data-commons/4.0.3": {
-   "jar": "sha256-NRSf3Ci/2C5dlZiMKFEptZ1MV7xYuIk7ENsxuuk/2O4=",
-   "module": "sha256-ZjN2xZhS+hGP+NlyGL7WBIBDv8/MtgpKz08RpGPTpqA=",
-   "pom": "sha256-fsEBq6KEGn4zbiQOUYu93WpkB09UwqcjeDcQNTG7TCc="
-  },
-  "org/springframework/boot#spring-boot-data-jpa/4.0.3": {
-   "jar": "sha256-+qIsloB3Z6tp16kO+pBxWTZfsT+UKb+a3XVjNsWj3so=",
-   "module": "sha256-Wn8aOPGm+1glqO4FO1EgCI9yH5OKufcLwNXfg0pCbF8=",
-   "pom": "sha256-D25reTU7DZW9TGjM9Nh8eGRTe/UWsIEfJqM0rNm2YXI="
-  },
-  "org/springframework/boot#spring-boot-dependencies/4.0.1": {
-   "pom": "sha256-c6jXJTbJ3BFrcqqDYpk6/VduvR2ve8je90jVXWtpOxw="
-  },
-  "org/springframework/boot#spring-boot-dependencies/4.0.3": {
-   "pom": "sha256-mkv0ibO2xxq43lEmG7ZLlG/CvKxoDT/3T4eBiy1yAfQ="
-  },
-  "org/springframework/boot#spring-boot-devtools/4.0.3": {
-   "jar": "sha256-4rDBQuIYWqhtoxEbfw8fVoLlZDq2UWSgs9jsIleBsx8=",
-   "module": "sha256-KmXc6po8/RPXNnaGDFuHYhJGx4Zj5tp/bUMneX9Y7ZA=",
-   "pom": "sha256-TFuzY+25q9XgHcLlvqnTju6FJL2DMF/JgDwcp9mDszQ="
-  },
-  "org/springframework/boot#spring-boot-health/4.0.3": {
-   "jar": "sha256-pHl+b8GLocM4bSB9/sds7QWnggY4AHb9D/7s47j8Uiw=",
-   "module": "sha256-DCjOV+raH63kznn07iPF4UI5d5HYbXcu0udvNdblIOY=",
-   "pom": "sha256-QIAud/OzYJ0A3CiZRFJBFsafqpuswXxl+DcM+Ruz5Co="
-  },
-  "org/springframework/boot#spring-boot-hibernate/4.0.3": {
-   "jar": "sha256-NueW5OSKVDUDTnYcda/rHD1XZY/B0NnP8fX+Yx2NRV4=",
-   "module": "sha256-5FlSMWbPFY1wFxgxG2ChDFJmgof+57uW7wKwTs8e5tg=",
-   "pom": "sha256-6dtwk+KyqfPyj0BolYUj5ddYRE4uipDc0fBo2xTKM6U="
-  },
-  "org/springframework/boot#spring-boot-http-converter/4.0.3": {
-   "jar": "sha256-qfOgFgW1QyogpbsKlZxcowl/0YUuSU1axoWACoGEb+0=",
-   "module": "sha256-UWWPbYMwU4wxAN4+3r8mOgc+ne9TGPh6Fmb+oUcUJfs=",
-   "pom": "sha256-V48eiAnUQpNPSlnzlxWo7EVeBpegwWggiy1pEYc9Oak="
-  },
-  "org/springframework/boot#spring-boot-jackson/4.0.3": {
-   "jar": "sha256-bz39DNKcOhQqvokuXQP5S+W/fSo5hmUPMKm1uUFa+Mo=",
-   "module": "sha256-QILJNfJ036no8Vc/t3tMpNSPquAuiqIaJHlPERbuOL4=",
-   "pom": "sha256-jWkFC4MHpRx3pS5OwaZzCTMceDuY7vmTAM0xHWwUlus="
-  },
-  "org/springframework/boot#spring-boot-jdbc/4.0.3": {
-   "jar": "sha256-V2GmAaIeVmmerNmWMo8xjTPuvFjFXJT6+C/6KglPWN8=",
-   "module": "sha256-GZ9E/PNI1rJGqWxjVuHEPpeYYm70HqQdoPJnPVdavf0=",
-   "pom": "sha256-gl3lFB3wCFX2uli5K2KJuDzi8LQmreEkrsAav5gcYcs="
-  },
-  "org/springframework/boot#spring-boot-jetty/4.0.3": {
-   "jar": "sha256-T5KrhQBLwcfl0zE73rGOwrjyfgnpIiBu/TWPt3akPZA=",
-   "module": "sha256-w0rNMsTh7VO+Zs9WQBFbLZ7/9XDYiJtnjcnoGEhGO10=",
-   "pom": "sha256-7L3LT6egrku2Y/nceXlpdZDXFUrgC5tQ4cGodbYt7iM="
-  },
-  "org/springframework/boot#spring-boot-jpa/4.0.3": {
-   "jar": "sha256-8zu81DQpOetyqFnaliBxmH8dKLXOX+CoLCloLM69PfI=",
-   "module": "sha256-uMenOQtKXqWk/vt6hwRgB+O616ICCtmqv4MYMV2Dv44=",
-   "pom": "sha256-zm8vnk+c227gra2yJ24mNSYID+kZ8MNyQGNB1tHM2dI="
-  },
-  "org/springframework/boot#spring-boot-mail/4.0.3": {
-   "jar": "sha256-hLi9S4fLegCT218xc707K1f6GpGFO+6Dq0veKyABXtQ=",
-   "module": "sha256-g/0qefJq+q59ZzRtkDSd8Q1umdQJLSYq+tXc3ABO2Ok=",
-   "pom": "sha256-pztQnkG0mPpo8UxfnoJk775+mm0HmrdOehy/VeNAWK0="
-  },
-  "org/springframework/boot#spring-boot-micrometer-metrics/4.0.3": {
-   "jar": "sha256-3iYBPG4jJ+d5N7HLcd4H8gQEjY0W4xhPJBtRMznHotY=",
-   "module": "sha256-Dn+m3DpwhIgfzQ9i5wvV4PIzzG69quU8hQpZ+vMjgIQ=",
-   "pom": "sha256-VRJ5yQP8ETjLel3XcpweqNVhvkxow7lz8edsFMwJgTo="
-  },
-  "org/springframework/boot#spring-boot-micrometer-observation/4.0.3": {
-   "jar": "sha256-WHRUfysj0u4y78DETKPSkcED1Mcv6HQddGt+0ZnivYY=",
-   "module": "sha256-ZcrQOSAOfV7kIMQwpQM8z4RHsyNo6kEg5LlQC30Q1dY=",
-   "pom": "sha256-5XjuvIvbW7PoayRlzYmLIs4XeW0pXFdEOWZA/dly1GE="
-  },
-  "org/springframework/boot#spring-boot-persistence/4.0.3": {
-   "jar": "sha256-K4hUPkR16hjsOQNDn9FQ+/4oGSkDhS0HjGUyM+WMKlc=",
-   "module": "sha256-3nXNq/E2+cEtJ5QXc2AMIaILKHtTL/xEPcdaQ/SIk/Y=",
-   "pom": "sha256-GsqY/yz1gLt4lVoriU/kDiZiUPtKEx8kHmvFa8iZrhM="
-  },
-  "org/springframework/boot#spring-boot-resttestclient/4.0.3": {
-   "jar": "sha256-w8aVr4tMEgSFhNa6xB0ArWyOCNVKa4L9CL9B252Ll2M=",
-   "module": "sha256-iTwY8GdL8kN0zBzAkhTy7m3J2A1v6C7YQmIsn1oCIKs=",
-   "pom": "sha256-q9Oknk/qA2+FKd8xOnwGJhfzJja2nkzDYnIt13n61vI="
-  },
-  "org/springframework/boot#spring-boot-security-oauth2-client/4.0.3": {
-   "jar": "sha256-F10vRHtjQNiTcZV4bD7w21Fxh/Ep7XMVCcBVoSqphuQ=",
-   "module": "sha256-Mn64VUSLF2P9TuYq+u4WgfOj66YEYFYSR4ztq4Xpnfk=",
-   "pom": "sha256-duvqp/l49zNyN1FK/a38wFR2yUGKguMdn6xKHFzlARA="
-  },
-  "org/springframework/boot#spring-boot-security/4.0.3": {
-   "jar": "sha256-6wbg+TZdktU2L0pDJ6+phgKUWP/yA8d24dRf2sKmbp8=",
-   "module": "sha256-bnMowDoqKPNOGtfKXA83po06mmUormES4/y9fG5sUDU=",
-   "pom": "sha256-bQ7CJs5nIBmjD8cTVMZ4ekV3Nze2eFt6r+qzxRJ3JKU="
-  },
-  "org/springframework/boot#spring-boot-servlet/4.0.3": {
-   "jar": "sha256-xPt4FnLPCkcvPVpbVQxBsGrBvkNxYHYHSKoHY+OHr2k=",
-   "module": "sha256-Ak7XMUKMNmsUHhilrEJtqVjvR1i/b6Nc9NMwwiDIMH4=",
-   "pom": "sha256-r6C2f4BkeJulG0NU+GT+EtPaKN78htL9s52KHRg4XdY="
-  },
-  "org/springframework/boot#spring-boot-sql/4.0.3": {
-   "jar": "sha256-eKRmVvNLPm1Es2lqsmhPiVY77+LwLBpNRf4lxXQEic4=",
-   "module": "sha256-gvGV3gpmo0AvkeRvu2qw+OXp9n3RNBgJfXGWcscKx2Q=",
-   "pom": "sha256-gU2h+wEJhufPLHcA9RObreWx/3WXU8bZ9gYBEihBYrc="
-  },
-  "org/springframework/boot#spring-boot-starter-actuator/4.0.3": {
-   "jar": "sha256-pPcn5X9iw8wJPBx4uCYcEJAna1JGdzKgEzwtySecAqA=",
-   "module": "sha256-alEIOltRE+cr2SDGuhMFshSX6xO+t2FWn8OMk0Elceg=",
-   "pom": "sha256-xeHgmY+Bv95COQWoJZ4N0eOPDFEA7xnghPE7LopaVbM="
-  },
-  "org/springframework/boot#spring-boot-starter-aspectj/4.0.3": {
-   "jar": "sha256-I3Hf/yuraDFn2dYqtkqCSQesBxs6H1Hdl5l94wpHmFE=",
-   "module": "sha256-XTusjmY0pvRLbJ+UbRKJM8nlJfyYhBSf5hsk2Alw1cE=",
-   "pom": "sha256-OiE0RdnXeQlYz7tPR1bDKl6I+WtBH19Z4xvzoQ8vwfs="
-  },
-  "org/springframework/boot#spring-boot-starter-cache/4.0.3": {
-   "jar": "sha256-e1ZBFNwWWv6xmassmYDHxHHOZrUlT8mmlG0kXxATuKE=",
-   "module": "sha256-1nHvUkEUWgg1GPfC9PebMfLApmWDF1FXiZeb0M4/bXc=",
-   "pom": "sha256-EKITIf2N2TEbF2mKLLIcu3iaI5LyGUxkpcP9ynEUKyQ="
-  },
-  "org/springframework/boot#spring-boot-starter-data-jpa/4.0.3": {
-   "jar": "sha256-VD8Q1nuKMMlo06j3yq+druTDEaQWLqz0oI0wOtN2vvg=",
-   "module": "sha256-f83BUBv8IN79p6VbgnziSHJuqG7nKrHInQan1DzHTRs=",
-   "pom": "sha256-un6cKDnh7ZKCqGI+5u4GZBoif2G2wn5ssDdNf5pjqZs="
-  },
-  "org/springframework/boot#spring-boot-starter-jackson-test/4.0.3": {
-   "jar": "sha256-abNmqOgTWFhyOxxkrB7otA6ovs4dszjObdzNpD7w+04=",
-   "module": "sha256-ZXL/Ut6rdihCRnAyIC9MerCmBVmJhgL/Mj1bUBW1U6E=",
-   "pom": "sha256-JOiH0JOCz49PUXmQH7rv6775wU14WG6oSO+NSx2as7s="
-  },
-  "org/springframework/boot#spring-boot-starter-jackson/4.0.3": {
-   "jar": "sha256-hgzFh1TCy+aKLfFF1mT0UzSiGVprV0jPSR33gmlut3w=",
-   "module": "sha256-1Y/J1D8+NxQ/jc3fdH179XRpWC6SjMBrih3cr6hunkA=",
-   "pom": "sha256-CyR6c8q9+5gXLbbzzjqZ0W0Wr1DbGoSv05YWHNIc0oc="
-  },
-  "org/springframework/boot#spring-boot-starter-jdbc/4.0.3": {
-   "jar": "sha256-hxtEJ1+6clQ5en2AH5zk17umFQ619ZJm3d9Soxtl4xg=",
-   "module": "sha256-cpiFx8hg89firHiqMCUj4KsvXB22MNA8mh25Trh4nQI=",
-   "pom": "sha256-83vpqrQfNygMl5ukCbVp9KTy524et1xirsGl7UBEnY8="
-  },
-  "org/springframework/boot#spring-boot-starter-jetty-runtime/4.0.3": {
-   "jar": "sha256-CFAY/DOpiXmvijnMUG74ruNcjjQ4BCdUDwEG8xOeBlg=",
-   "module": "sha256-osgWN2dif8Sb4KLkIXZQTPSFyz98hKKv68GbIvRoMQE=",
-   "pom": "sha256-M3o+52iuenLjyVhVPCeo9iRcss+k0rWDtw2sPZ70JIM="
-  },
-  "org/springframework/boot#spring-boot-starter-jetty/4.0.3": {
-   "jar": "sha256-7BeE/vt81857NqXxSVTxOBfg5cadiDuTqRuULoYilS0=",
-   "module": "sha256-8mW0bRQVExcVF0eXu5Su/SShXBJ3hJXwVMS1KMOLIVg=",
-   "pom": "sha256-7eKp0UlvuqHL5o18vNN9qrvPtW2jRFqNb/Z7ZFSV9Rs="
-  },
-  "org/springframework/boot#spring-boot-starter-logging/4.0.3": {
-   "jar": "sha256-Vj3fRpIalL9PleRO1Up2DBT06GZxPqV5QCska2Ot2gI=",
-   "module": "sha256-7B0Z64ddomDg6uJIoaortaoruIc6drIWHqjIph29kxA=",
-   "pom": "sha256-yyupGdab8cR6ziTTLa8MJVUPHSIMBzfdu31OVFZbZuM="
-  },
-  "org/springframework/boot#spring-boot-starter-mail/4.0.3": {
-   "jar": "sha256-rY27KnR0rMAjFW8Pz63tzu+yRHGnS5ObuPGYuUAVpBY=",
-   "module": "sha256-ZBe0OsnnahJ6E8KMEsIMZARs5raAV6SYHYfZ/Jm9Ffk=",
-   "pom": "sha256-n/MCVevI6OCs6nc65RikD0tqPJycWxZaOpUkhQXJ5U4="
-  },
-  "org/springframework/boot#spring-boot-starter-micrometer-metrics/4.0.3": {
-   "jar": "sha256-G6eb340WXT5X5SgPc/ktWpsG4lSYjvGR4lgiyC7mATw=",
-   "module": "sha256-i70ZsjHQIcOvZX8a9aDv4DGm3BLQ6n++nPay3zg1nxU=",
-   "pom": "sha256-hWtc/ATIHDGCMCAR72z64ZycA9BHuoAE7qphZShhgIM="
-  },
-  "org/springframework/boot#spring-boot-starter-parent/4.0.1": {
-   "pom": "sha256-8LLF9/tCkwjIDzrcv+v3NU8q83avAJvqa/Vqf37K3i4="
-  },
-  "org/springframework/boot#spring-boot-starter-security-oauth2-client/4.0.3": {
-   "jar": "sha256-7a5+JjNc54gNkO4TkBGIhmXI+rmJRLDkSkgVdl3FtDk=",
-   "module": "sha256-pqTX+qYPviIGyypn6IHjmHVVYwGhRKOoZZKj5HJo27U=",
-   "pom": "sha256-S+tbie4AXrHBDbrsOm3oN4TIPn0mPOwljtrrinuMhC4="
-  },
-  "org/springframework/boot#spring-boot-starter-security/4.0.3": {
-   "jar": "sha256-Kwck/N+g1mBVH9TU8ojMmpY5BXTSx4bAMVdQdqTZM1A=",
-   "module": "sha256-hYMGEVLop4SsWA7AeYK7QWDUYFO/C1MT7XJIp62Nf30=",
-   "pom": "sha256-dzOZ4fUOb5BFbYz2dIjRnyGCQINf3kPR9WK7ACDekuI="
-  },
-  "org/springframework/boot#spring-boot-starter-test/4.0.3": {
-   "jar": "sha256-GACDO6Fx/TX7mrAkTuVx9/MYnnB/oIZM6cdTr2dD/N4=",
-   "module": "sha256-WOQwsaLtpSTTiJUPxr/iwJ/dLk1lIuK2/6xU3Uml/g0=",
-   "pom": "sha256-VdF9f+fWlWVBFuhAZEsjizsuFEKGq4IWQ/RIUBRImUw="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat-runtime/4.0.3": {
-   "module": "sha256-a8HqU48pqBriuly9xLcJncZT1NXkA07KUA8Enx2l1oQ=",
-   "pom": "sha256-UHSZMQ5JWcYzksvk9BXOCVz067opgF8CoI7hMbDhwLs="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat/4.0.3": {
-   "module": "sha256-eQZk//stDTmOsIvlbG80a7NSCHzs61XgAxAEviis0Zw=",
-   "pom": "sha256-BtVgRd3t+nMJ5Uz/EBE7fX6SEZNGmD9eDaOd7lutXxg="
-  },
-  "org/springframework/boot#spring-boot-starter-webmvc-test/4.0.3": {
-   "jar": "sha256-DMha2zm78Cw+L1bK8KQne3o4IiFdrMxe4SDrNK3fTRg=",
-   "module": "sha256-rwVJyXuPQ4299qK5zZKg/Gg5Jm/xUwfinfPnK44Ew5k=",
-   "pom": "sha256-VytslKE21Fk2WX7FZtIyPd0yjYat2ofAtEuRvzl7UIY="
-  },
-  "org/springframework/boot#spring-boot-starter-webmvc/4.0.3": {
-   "jar": "sha256-1CCyTptc5LFYGO75+AK81EkpK1XDgb7JQqyQvZSuacc=",
-   "module": "sha256-rP8SJqZqmN/enwOXDRadizROT/Bns3nJ90iYi0eFGvg=",
-   "pom": "sha256-jJPcD61HkdYIn/FYL2e8GW1LFLpqOk8Q6XluWDhV064="
-  },
-  "org/springframework/boot#spring-boot-starter/4.0.3": {
-   "jar": "sha256-uKs2oVGDoXQo/uPk9ipk2plBMZjkMk5KxwjMdmnPvFI=",
-   "module": "sha256-X7CkaU9vSSiFwODHl6IzqMICFtD6orATvDvD6excCfg=",
-   "pom": "sha256-YUplYV858phMsxncaRRIHt68cjOS3TO9J37BF8wO3+4="
-  },
-  "org/springframework/boot#spring-boot-test-autoconfigure/4.0.3": {
-   "jar": "sha256-W/X1w51mzZ4JuOCOdow6GXtsCEJlJUQvUJE8St6lcxc=",
-   "module": "sha256-Xxe8QiGUgD3jclfyySU4ZrXGO5iLKdiX+uHBC4Etul4=",
-   "pom": "sha256-ZR4pT8J18uZRGaPiGaRTi7EBlP96aEAXuhgtlz8Pmug="
-  },
-  "org/springframework/boot#spring-boot-test/4.0.3": {
-   "jar": "sha256-pRBe8QCq4vNHKIwX6HlHHT4fP8Q3JviIje1r2WD672Y=",
-   "module": "sha256-8waJK7gU3vj5ayZUL3wkAMradeLs2svqzH7ESSeOW0g=",
-   "pom": "sha256-rKZ5zW6KkTFugCMJOMt4Wy3m2FwK1fz35tKzHqk5Ano="
-  },
-  "org/springframework/boot#spring-boot-tomcat/4.0.3": {
-   "module": "sha256-vtXrIDLvLsXCpYzlbL91CTnWN7J2i2rCba169ZmpIOU=",
-   "pom": "sha256-dtN5WB7OXUTTB6sZaLGmMojnSQDAVU95nY2xvPMaFZA="
-  },
-  "org/springframework/boot#spring-boot-transaction/4.0.3": {
-   "jar": "sha256-FDN/jo8DdgpzoRhbwHj9Y0MUidUI3EzMBzEyQ6VE3o4=",
-   "module": "sha256-0lkIgvOW9JxltLAEQ3EykeUnSEz9wmxEr+4Znh95o2E=",
-   "pom": "sha256-8PrhqqG/Hqe2AJSOb884agd6AB5RuHhjk7OhIk4E+0U="
-  },
-  "org/springframework/boot#spring-boot-validation/4.0.3": {
-   "jar": "sha256-6jAbtDgyjE0Uqf9LFkA+efkH7R6OqBDsZFtHyXKYgDg=",
-   "module": "sha256-9KrpVK5zm/gnX+pGEpKRMKDsA9CnkmQUTj+EC3Wauh0=",
-   "pom": "sha256-S4LqO5ypg0UsmMuxDNJVxQ58866Ho96FojGpBB6hC+Y="
-  },
-  "org/springframework/boot#spring-boot-web-server/4.0.3": {
-   "jar": "sha256-7AhsZhEtJVoCiYjBJfWn7zFUe39ZSxEakguG9MYrRc8=",
-   "module": "sha256-x6M7/fH8GcSLasxzEGHsNNrIKlseAb7DTFgTP31tWMI=",
-   "pom": "sha256-/jWw3hloFmSImGNjhWbsibSF3zxlJvCo1gTo5rrVRbI="
-  },
-  "org/springframework/boot#spring-boot-webmvc-test/4.0.3": {
-   "jar": "sha256-Q7fkUjEAkPfF2piPY2okmj4yNUY7nLbXRUDkdKVKawk=",
-   "module": "sha256-dpaZ3NBIrfP2oV9dJPJ7QXOFYfLp1+LhzEPeIIUDC+0=",
-   "pom": "sha256-Clvgiz4h796E3GO0mlaT1wgjg7vB4heJdimuC/BfJj8="
-  },
-  "org/springframework/boot#spring-boot-webmvc/4.0.3": {
-   "jar": "sha256-HZyXvMNAZ1Csw8CkzNWs6eIuC9PzPmfHMlAUEWhlEw0=",
-   "module": "sha256-F3yiHg7pjivKsfEE/jn4oJyV6HF4panlOrNW6gMtC20=",
-   "pom": "sha256-cz+PE4+dQiUXXc6PXB/HdgJgNVNZhY9HR6uY9y4Pge4="
-  },
-  "org/springframework/boot#spring-boot/4.0.3": {
-   "jar": "sha256-ocr6YatmD0IoblxpDaX7UbILPNi8CKXxz3ywfbHT4qE=",
-   "module": "sha256-pmgozRTyOwKKUiIYnY2qeDoqb+C3pZu34tAYIaOwLNo=",
-   "pom": "sha256-ilAQFBN2vr2Ac4Lu3J2LYtyVvhv+om/RN8r36vz/kGg="
+  "org/springframework/amqp#spring-amqp-bom/4.0.3": {
+   "module": "sha256-GAOxorr8yMWb1x4UV4Mxzru5MZqoafpdEDQmKRLKZRk=",
+   "pom": "sha256-G6iAj5vHYUyN9sWUf/KXbKbHrnRR1xx/kqT+so5g3SQ="
+  },
+  "org/springframework/batch#spring-batch-bom/6.0.3": {
+   "pom": "sha256-gM/L8eVFdL7J8FGjCk32HQ4o4N3/FqjJyMJ7t2007VM="
+  },
+  "org/springframework/boot#spring-boot-actuator-autoconfigure/4.0.5": {
+   "jar": "sha256-YpG7UMOBSldOgn5Vb2LVqmZfdvnXIW2BjxOdbyC5M7g=",
+   "module": "sha256-nD4kwFhyedE3IRt3FECJdDukj0anR5QjL+923fpAmx8=",
+   "pom": "sha256-RAfvAWVnbCDba/ziqg1y9g1VdG/CxJHXqNjV5GHSbus="
+  },
+  "org/springframework/boot#spring-boot-actuator-autoconfigure/4.0.6": {
+   "jar": "sha256-0reY0C0x++IN+hKPVh5528lqRgpn4LaartHgeCZzjAI=",
+   "module": "sha256-5+DeZLqYXJ6rS3H0cBL+k3TSLKQjCQZLrkblz7gbALQ=",
+   "pom": "sha256-PVnqNT16smOar38Px1uGP6/K/+558iZiHrZWDagHWXA="
+  },
+  "org/springframework/boot#spring-boot-actuator/4.0.5": {
+   "jar": "sha256-WzbDZWHAxi8jvoJDiDXjLbxXa4cdlWMzylslipUT/Lg=",
+   "module": "sha256-aKdDBoI+pTl613aTgemm4cRYkQJrsdLYOICP6LBC/JI=",
+   "pom": "sha256-JtNJpPSVXKpw8ZlX6GPe0ZZfy/b4xt4MQjJKzqNiBYc="
+  },
+  "org/springframework/boot#spring-boot-actuator/4.0.6": {
+   "jar": "sha256-xbSQIFPGGSPYHm+umGTzlt1a2pI+FFvDOAV7Or8PHtQ=",
+   "module": "sha256-zz8RWMQReGk5ILL/XFYV8V9sgGxoWf1xXW51Ib9rPLo=",
+   "pom": "sha256-20ZBUJcRF8Yxz6Fx3e7AvJme5Wz8AzNe4CdKuANp21Q="
+  },
+  "org/springframework/boot#spring-boot-autoconfigure/4.0.5": {
+   "jar": "sha256-9ApuYF4R6vIbt8BCdmARDdLMzFd+mTRxKmBOVmtEBMA=",
+   "module": "sha256-u3eXKQzRJ7d+ovSWbkncwH1+FYq7JVZwTVBn1VWZkIE=",
+   "pom": "sha256-UQ+7zBylZcsA9wvVZE6WQsDMwnK37Nt+S1PBjxDcO7Q="
+  },
+  "org/springframework/boot#spring-boot-autoconfigure/4.0.6": {
+   "jar": "sha256-poqaVvGXarnWaecyiJ3p3nPxJi74hU0O/3CAbM+NxoQ=",
+   "module": "sha256-6YXllDRI/nOHMoIM7T4wld0j0FA8O0ddoDkIYPNGah0=",
+   "pom": "sha256-+MgVd0bpF9d6gx74BPRO+jkrCzd+xFCFblqPOOiVh0w="
+  },
+  "org/springframework/boot#spring-boot-cache/4.0.5": {
+   "jar": "sha256-UTkp2yNxLkkGoj5v4vV+lAMpb+7ied9IZ9ZuJ/B+5qA=",
+   "module": "sha256-OBRq2bkMmknocUcfc5dVkd4X/izJpa/n/QeKUFnpB2Q=",
+   "pom": "sha256-zPXlCGGX6zQdvSB2cBPdM8uY0qq4UxuAXKUKbsRr3K0="
+  },
+  "org/springframework/boot#spring-boot-cache/4.0.6": {
+   "jar": "sha256-Xvw7z9JyvCNZx5ZrCwIzpTOFVti2bnDQn1+J921pkQ8=",
+   "module": "sha256-cwmGWzoN9LBShbzdcr/avfJr9DouRA/GjWUvbNY/U1c=",
+   "pom": "sha256-Df05Q1FXrCG1IkJGU+MqeRn07OrcaWsI92gCI15l4c4="
+  },
+  "org/springframework/boot#spring-boot-data-commons/4.0.5": {
+   "jar": "sha256-b3AI72jF14aH0aHLrse8fE3ba8aVsechiKsopksfgKU=",
+   "module": "sha256-I4i/QSayRxHwuk+qmkJI09wN9OFeUpjAZVxVC1Btb1A=",
+   "pom": "sha256-19Gb6xvrr9lRfB2Pma+HDtaIamxVCenKXV7dvBaPhaQ="
+  },
+  "org/springframework/boot#spring-boot-data-commons/4.0.6": {
+   "jar": "sha256-x1yZA0AJ1n5D/H9owuC9t4U5KVORexG748dIIf2AKCo=",
+   "module": "sha256-FpqETkmT1L/iIqmFhboRwY5MDj5QNjFeHeQnw6wHekU=",
+   "pom": "sha256-cIkmnGJ8OlJDK7QazZbFJXViyNJtrlEr9SqwMqNtqfg="
+  },
+  "org/springframework/boot#spring-boot-data-jpa/4.0.5": {
+   "jar": "sha256-Z/o3Zp7EjJlrrhDOzThA9QeL7yvx+FSNinIrVIgAm1c=",
+   "module": "sha256-z72IkDFY0z4EZnFxBx4EoDw4aXwpjeuRLr5c89fYFy0=",
+   "pom": "sha256-sxmkEkkEK6x2X0/AaFvripB6+RAGRCjdl9VWnKf1fo4="
+  },
+  "org/springframework/boot#spring-boot-data-jpa/4.0.6": {
+   "jar": "sha256-9b+aO2Zkd0y1D5xvOhUSBLV2rSdiY4KnR3qEKzI+g9k=",
+   "module": "sha256-NzJCn6SaIcI2aoPSHAUoi6lY1E8Fdw9kustG+Br4vV0=",
+   "pom": "sha256-ZB3HRzOoigD6+Jky39nbEgdjUEUiBJ++tU6TMhALk3g="
+  },
+  "org/springframework/boot#spring-boot-dependencies/4.0.5": {
+   "pom": "sha256-bvJiVf9HiNx7c4S7p/oUc2V18TqXZwCgBdrqNHjS1F4="
+  },
+  "org/springframework/boot#spring-boot-dependencies/4.0.6": {
+   "pom": "sha256-jBGAcWlNyHndpnyC1E4VKEUSgypSrpZV06639wabORI="
+  },
+  "org/springframework/boot#spring-boot-devtools/4.0.5": {
+   "jar": "sha256-tQYbWOL7OaKBFtGc91Lqt+TOUeOONRP3vZJjrfSPx/E=",
+   "module": "sha256-aeYQQzX4BRZj9LvTx0meP8c12P5dFBziHRGdG+9Bpxg=",
+   "pom": "sha256-RHOVrVPoNT86LISNbJuIfg5eDxkU1iCOHzUxz0Lv2X8="
+  },
+  "org/springframework/boot#spring-boot-health/4.0.5": {
+   "jar": "sha256-/zt+ZaXK37r3pCKsOwFHFm3nHwqe1gs6fwwWwdDqprA=",
+   "module": "sha256-8HyymAgHonBEPdtSAp8TXK0nPo9TVu/bo5DEfGOJ3rk=",
+   "pom": "sha256-FIY96eTwy9G7GkwV3T9fCDl16QtOtHOWf9q9QMX8dmw="
+  },
+  "org/springframework/boot#spring-boot-health/4.0.6": {
+   "jar": "sha256-B9/U9WmVWI+mx33Dr8sm81Wf+zTuudvHKarXD+VR8Lw=",
+   "module": "sha256-fcXG5PabW1ohpYf8Sx5aPXNjykAAzPFrPn37TH9TQ5o=",
+   "pom": "sha256-JIK8Q6pTrKDHORU7ihx3yLcC0cFuuxcZiMKNyyaxiIw="
+  },
+  "org/springframework/boot#spring-boot-hibernate/4.0.5": {
+   "jar": "sha256-UBmF05RpvQgZsTG8Pg7say6yLDtEXbX/lzCMh7ZiR0o=",
+   "module": "sha256-1vY/X4frq8JDuNM+dihSTk6K5MMGGAjt6YJfTq2Euts=",
+   "pom": "sha256-5Zg7v7v4nBlIcxkkY4MVMF7oDAugFY0h1L540OyH8S0="
+  },
+  "org/springframework/boot#spring-boot-hibernate/4.0.6": {
+   "jar": "sha256-K9+QwcOyx7VhnsmhgbEErcY0DTzcHNkmkZi3Gde0kqw=",
+   "module": "sha256-DlNiEUAIwii9EORDV/Z474azp65r3zGiouwd2mMpiV8=",
+   "pom": "sha256-39+NxbrRBTVxjx/3uskqE2756dkWcXXQkCBTZHVXYOA="
+  },
+  "org/springframework/boot#spring-boot-http-converter/4.0.5": {
+   "jar": "sha256-5bCS1RcoxrBkuRCLPHSa/ahqo1SQDBZKriIvIQUXcVY=",
+   "module": "sha256-yndK/vQEj/neY/rRRjXX+7sCM3FAvjZ8ce84RqdD25w=",
+   "pom": "sha256-gUzFgFCB32eTI9xG5CXyGjMMvVTx2cFrKnobaW7nGn4="
+  },
+  "org/springframework/boot#spring-boot-http-converter/4.0.6": {
+   "jar": "sha256-0Bg3tfxz+qaXz6wHkSN45/JPkld0phZm2abXHSD3OUs=",
+   "module": "sha256-9T3gk3ktn9oabkugq0TNTrBq+S0aVaDoQWTmfjTLvNg=",
+   "pom": "sha256-eeyFYxHVWrO57jjppR+YUBSj29bKEmTX+3xrMUIq0mI="
+  },
+  "org/springframework/boot#spring-boot-jackson/4.0.5": {
+   "jar": "sha256-g3dug1XGC/Us+lxvgnEpG1Q5TIqeJxmxgZNlxNUVxto=",
+   "module": "sha256-zvePGdQKHWlKZkVDZYNx09PzhI8FceISEHdlaJYMjj8=",
+   "pom": "sha256-2108yipeTl1W8lqyVVClrAuk4N/uVZP17hb/LjpoWkw="
+  },
+  "org/springframework/boot#spring-boot-jackson/4.0.6": {
+   "jar": "sha256-gvuCj0wPPkaPBVPy4CVQetIHYdsCUDfOA7Xxf+WZicg=",
+   "module": "sha256-h586dKitkvu73X14VSGmRm3W/27UQEP+BK8LBQB9BlQ=",
+   "pom": "sha256-+VjMcoMltBsesNMMr9nkOjM1vVeAAr4oGZPcdhdfoP4="
+  },
+  "org/springframework/boot#spring-boot-jdbc/4.0.5": {
+   "jar": "sha256-b5/haXopkMN9/1fVEQjOZ5x0i/J0SJtab2tVIAS477w=",
+   "module": "sha256-3HT8p10HNFo3YqVGktFg5zp61eRlXK73z8ZdD9TtGCA=",
+   "pom": "sha256-x51if1ovOQZXxVRlh6qFiIdywHRXgapEuLvJUzO+xuI="
+  },
+  "org/springframework/boot#spring-boot-jdbc/4.0.6": {
+   "jar": "sha256-oYrz2ByWF1ss5D4nb875vfhCoaAmSza9mzHJVxwDGpI=",
+   "module": "sha256-biBCobuiR9as5o31o/Gu15kcUIp5n3VTW3/USdUbFM4=",
+   "pom": "sha256-/CLiqJ6jOLoO8a9nKB7yNWqoR/ouh4gszoy3A5Kus9g="
+  },
+  "org/springframework/boot#spring-boot-jetty/4.0.5": {
+   "jar": "sha256-4EXPVbdZsl1e9fZeE0miUXKEJZfj2qQ1XHCzhxRXyUs=",
+   "module": "sha256-8OT223quhVkhiZPflyuOEUqjbfz2+J7StvQwOk8tFLU=",
+   "pom": "sha256-N9LXfeapOmK6tfiRaR7mlCTme9KrysMc6pqIR2b0QWA="
+  },
+  "org/springframework/boot#spring-boot-jetty/4.0.6": {
+   "jar": "sha256-UnTzgSw6oDzFfhLyfMFdwoeG9neHkcPAyCqdrpCK7dw=",
+   "module": "sha256-4mWDFed1PPH2RyCqEK5AffWeSSjkJ5LE+LIKlifj/78=",
+   "pom": "sha256-Q+gJ3i0cI65mjlXtUVwGiZmN0I1FT1yayCE6cAn4kv0="
+  },
+  "org/springframework/boot#spring-boot-jpa/4.0.5": {
+   "jar": "sha256-tlWuBmtQETuiftGuyihAl4Waza1jmrmV8zms4NF9QJ0=",
+   "module": "sha256-0fSvI+ZSm7CAP+G3AmTfGPvafz3EYphBGiYksT7HZ30=",
+   "pom": "sha256-Ley9UptOQBMnFmGXly4ynXO/DylW909sOR8ZYgYVPBg="
+  },
+  "org/springframework/boot#spring-boot-jpa/4.0.6": {
+   "jar": "sha256-mUAc2uMd6T/+qxoQBgpvMmR35CxElHviWnTx0CPxMfY=",
+   "module": "sha256-y8RmUGoAJUVvblfwGIbBDQoAi1HXksCqx9qIo9R0AkI=",
+   "pom": "sha256-NVZtuu86oUErjwb/N6R6TM5037KX9C/OFwyK94xxIcw="
+  },
+  "org/springframework/boot#spring-boot-mail/4.0.5": {
+   "jar": "sha256-lPlQSIptdVo26BMUYkQQlHL3Ql2UPA0NyOKnkYnItPc=",
+   "module": "sha256-SlP7plJtf+Rp41jRh3ooOS6bOPHyn79uJso5x+k89ZU=",
+   "pom": "sha256-pb3SmgF8seTZ3hZ8oC0NYCW+tkzDAIX2dcdSiPI6Cgw="
+  },
+  "org/springframework/boot#spring-boot-mail/4.0.6": {
+   "jar": "sha256-Wj7WNsIoDNhZTeaK96Qb6OBeCEgaWHJSWnLvPqXeSIQ=",
+   "module": "sha256-heajTkW1sZaRP+cAmE3kt3gN84fC8nWXt2SKh032Zrk=",
+   "pom": "sha256-NRw/lTOtuVTuR/9GtDSbdq4cx2yytjeKyJED14o2dOs="
+  },
+  "org/springframework/boot#spring-boot-micrometer-metrics/4.0.5": {
+   "jar": "sha256-TLeoyiGxejG11rbKHlV8RmsPnO2AvV8DWbWq05DbAAQ=",
+   "module": "sha256-DObr/E+fYc/RB2jVtdZqMYC4JRf5Rco27JUSUVVMvRs=",
+   "pom": "sha256-xWVr+W0ZhlCFJUFzGDMsSuj/M50WaMvqA0nmXH3U+RU="
+  },
+  "org/springframework/boot#spring-boot-micrometer-metrics/4.0.6": {
+   "jar": "sha256-oh4eQVwearMlKzdFEQ8HF+YCy2sf+lnS8qKbw6tFvbA=",
+   "module": "sha256-9o864VKvFihqLn4/f3QwPUbuMZRFTGM1YwE3k5yBmcE=",
+   "pom": "sha256-IrB33aHDIz1IK7pfRKwud2FJdH74FE8tZhgh2Of1s6M="
+  },
+  "org/springframework/boot#spring-boot-micrometer-observation/4.0.5": {
+   "jar": "sha256-WenzbuLzSSr+DtIaD4H18uATG4mq8AHqAkStPpyTmz4=",
+   "module": "sha256-w02uiCU/liaS1AskA2xNYgvKXroAhcNI5HF0Tl9+Zmg=",
+   "pom": "sha256-ADoa4NDZhDw/fdzTpe8Tn8VhUj3F42R5h29iPhSNKIE="
+  },
+  "org/springframework/boot#spring-boot-micrometer-observation/4.0.6": {
+   "jar": "sha256-NoS0eVWrgLp5aRigdhC3lX9KZjZsO2e1G/jrTNxt9/Y=",
+   "module": "sha256-CLCuExDKJBvfun588BlRbR5mE+RAFVCaK7DRN52DD78=",
+   "pom": "sha256-RV+LN9C1vU8LGZSpY/WQ0Zb9zmk3Aj+3krV/g/bOuKI="
+  },
+  "org/springframework/boot#spring-boot-persistence/4.0.5": {
+   "jar": "sha256-rdkhkxIbbZKidVckrX5ZYXt3K1QdS876+W5VLuR4psc=",
+   "module": "sha256-esde4n/ycSJyU5KNa5HLVP3nGAAZ8jtgOMtdBPBiBGU=",
+   "pom": "sha256-beGbItPt8/pnTlBpt9ODuw0LOQ4uPDMMRybw4csLSx0="
+  },
+  "org/springframework/boot#spring-boot-persistence/4.0.6": {
+   "jar": "sha256-DHCLoZUBJizwdTl6fAihGsj5PnRb+dvjfiCaEvRkuDQ=",
+   "module": "sha256-r9QtbAOphazN+IkW6wp1rPc5cGkzTSuHuKXfIozoXSw=",
+   "pom": "sha256-FTNxPSkRQCL8v6IrB6BIwvEcgjPuuM8Uoz1qF3ANUps="
+  },
+  "org/springframework/boot#spring-boot-resttestclient/4.0.5": {
+   "jar": "sha256-0Nu4LxKzGj6rF7CO3bUy4NSNqqaUuJ33Xv0dC2HB9z0=",
+   "module": "sha256-mFd1PKMGaf9AZKha5SRgVzwR1A/8AY/J4AiuRsOU72w=",
+   "pom": "sha256-qn4ig5RA8OUfl83bTGbebeHCJgte/zLpad0Bkh9EUjg="
+  },
+  "org/springframework/boot#spring-boot-security-oauth2-client/4.0.5": {
+   "jar": "sha256-GCHgkdKqFXskn7vaKJSFSxSbp+tSpN3/vZIamZU2fyE=",
+   "module": "sha256-tw+3vfVHv48dShvuLKEreO3LwgY9yGutmwRiP9Shw/Q=",
+   "pom": "sha256-p1vXO0fdpfljbFpsP8YJ2214D+G1YYVullYkIHESkw4="
+  },
+  "org/springframework/boot#spring-boot-security-oauth2-client/4.0.6": {
+   "jar": "sha256-1DU0Gl2vnwi49F8cYM26ffL7wmuzJh4r/gnVH0QkmRk=",
+   "module": "sha256-0Qbr8cRHZTcmlLGfYKfS9WiRD0lTdUY2JBWF5rDajvE=",
+   "pom": "sha256-c8oEN6nDPlAjoVZpSGBO3zi7ujxHDQp2UyAZnyKHExA="
+  },
+  "org/springframework/boot#spring-boot-security/4.0.5": {
+   "jar": "sha256-KvkFbACKn/Ue9PvxVk9IxVAkjgpyscHOUiDOmJ0lrws=",
+   "module": "sha256-/a84dupJHYtK0r1DOnxwUVE9VlgVRtxwpAsgL0m4j7w=",
+   "pom": "sha256-V+KXmVxKafeSk/VfLSTlSbKUMatlO1AI19t2PYUgvzU="
+  },
+  "org/springframework/boot#spring-boot-security/4.0.6": {
+   "jar": "sha256-8Z53UqUaxUA1r0MjGxNoPtOG/u2AcDtGcE3XrTH1TdA=",
+   "module": "sha256-dPnj2lsPJDGqh8saZVzZCBFkYsjHnLKs1ijXLpuobVM=",
+   "pom": "sha256-Fj/H9vboSvt+UvAW1E7obk9Uue7o7Hzrsh634AeWp9o="
+  },
+  "org/springframework/boot#spring-boot-servlet/4.0.5": {
+   "jar": "sha256-L+eFWHEQoPKAigBNv7MdkJ2mqS/vCrsUvrHwhbgNvnY=",
+   "module": "sha256-gl9Ko191aYUSHpADKTqrKJJozGbQHeF5k/U/A7qHZuU=",
+   "pom": "sha256-ZCf/UvRQu5uvWt/Xt0FHVIbepzn7OIYV51wSOMLbaAs="
+  },
+  "org/springframework/boot#spring-boot-servlet/4.0.6": {
+   "jar": "sha256-8vdeveKW4Q4Bu4jrcBXerfNu+InlUmcXYzhmRU0SULQ=",
+   "module": "sha256-mYK+6u+nXQEZrI2Ba7udMr71G/6L1lcoPwpQ1buCK4M=",
+   "pom": "sha256-P9khjiKxsyjAmb+ZXWiXTHLaUHn1SqEaZIefC8r9n1M="
+  },
+  "org/springframework/boot#spring-boot-sql/4.0.5": {
+   "jar": "sha256-NTOGxbO811TqLsNUmQjxuAMYbm3gHNYkiUf8nQAwZH4=",
+   "module": "sha256-33V7RQ0ngNaEr49Z1jw/M0aymCVo1cLRDOjHdNeyILk=",
+   "pom": "sha256-FStk+cNuyPr1+UgWzp2jSwxlFEl1PRU5rCLqdIoN3jc="
+  },
+  "org/springframework/boot#spring-boot-sql/4.0.6": {
+   "jar": "sha256-qpjLpqAZXOCmzEjgdfN/SxFYfZHxAEs7N7R6WYl95hU=",
+   "module": "sha256-fgsylQzf5YZIGManC72BIFObjEQETkfR6Tb6YgIo/1E=",
+   "pom": "sha256-7iq2bArFrXm45V30YHZSMEQwxlmkvXfXu3+CI2ZLkhI="
+  },
+  "org/springframework/boot#spring-boot-starter-actuator/4.0.5": {
+   "jar": "sha256-+0rWxCv4xgrSOKDWSmMHAwfVwMWRVwaraeyrazV3z24=",
+   "module": "sha256-hf1AvazZv/quR+usGbUwgZzSZnRQmoJkwtyAbTZZ7TM=",
+   "pom": "sha256-SIelRt+2bSyuc1xCXIaR1N5RKcpaTP7PU2NkhhYr0Ng="
+  },
+  "org/springframework/boot#spring-boot-starter-actuator/4.0.6": {
+   "jar": "sha256-4dx5kjvCgVrMTciMmFcVU0kQr1Z99wf3W5bMou1pKoU=",
+   "module": "sha256-MIgnCjjAnUJvVQswzpKY5FkZZveDDyf8d0t5WPmYcII=",
+   "pom": "sha256-bRD9MM4RRxr0n5hu03wGjoFN5Slp4ev7yTgYkMI87vA="
+  },
+  "org/springframework/boot#spring-boot-starter-aspectj/4.0.5": {
+   "jar": "sha256-gk8CJ1Js+VTLZMuuk/8wC4r5x/iSLDAEJgFpHFJUOVY=",
+   "module": "sha256-ovzeS2pTjsEN/vUfKXnqxfYKTQxbchAbkGUFeKeBLwA=",
+   "pom": "sha256-89+92CbsVCWjSMmUsEHh9RhA4hiTHRYho5XtO6Lrd6o="
+  },
+  "org/springframework/boot#spring-boot-starter-aspectj/4.0.6": {
+   "jar": "sha256-kyPUz7mV5BF6upePeJXPc1jo1fS7xPKecIUUmvUmuF8=",
+   "module": "sha256-3WEyUXxut0b5SAjQMbh48D+wDF92M8JN3dy1utfnCqw=",
+   "pom": "sha256-j974hJTwcl6d8Ef/u7QcHpJUIcgW7SM71Vkzjc1RSjM="
+  },
+  "org/springframework/boot#spring-boot-starter-cache/4.0.5": {
+   "jar": "sha256-xPD6MdHyQPE308OGL96myYzck/tIZVIvZG6w49eaXrU=",
+   "module": "sha256-ShKk9X/zMRA7Ld7UbGsHJ4AAg93Fju8AUUwCIHJDKUU=",
+   "pom": "sha256-YTBcFxFd9tcpd0xYyElpOfIQW6Mz4ui21Xjl+9/Lo5M="
+  },
+  "org/springframework/boot#spring-boot-starter-cache/4.0.6": {
+   "jar": "sha256-TwC//0/eZTD+8TsjRbLDIdi62dZr36mz49Ly2YQ0UlM=",
+   "module": "sha256-f9S3UUkQ91vN4+CAMTIwgLPnKeZH4zAlMO0hxzgwrno=",
+   "pom": "sha256-33ZRZAhRhLAsXFMZfYGM945W5C43hAxNSOTdJJ5Pqoc="
+  },
+  "org/springframework/boot#spring-boot-starter-data-jpa/4.0.5": {
+   "jar": "sha256-QYaJ0aqNPr4feqd+Ccg7hO5x8DBESNSSodwQPmivoBs=",
+   "module": "sha256-qg6B3Wopo8RRI79rUkMmzVuJIeMLmZYSzfgyQAGOYsA=",
+   "pom": "sha256-zL+BziYDNKDNvLOtZ77w55JKacyEHcjXYzDInQKydCE="
+  },
+  "org/springframework/boot#spring-boot-starter-data-jpa/4.0.6": {
+   "jar": "sha256-pKIkkzH6LSZ8GddIQTLLgYvvVqSHT2mIQ5ZOCzTdzEg=",
+   "module": "sha256-OJQByWPujiZbIopCKERVMqGHy44XqQlop7VFCBFKRcY=",
+   "pom": "sha256-HQKBg5nWlrjMGCHv9zYpSMpbVL0nsiOzoY9pM13Sblw="
+  },
+  "org/springframework/boot#spring-boot-starter-jackson-test/4.0.5": {
+   "jar": "sha256-PnrYCe4q3Vc2/IjzEZ4e2Ep/5abNRtCuXGCNYxCtT7s=",
+   "module": "sha256-/tk4IvR65XA/mkvbvXiTfUyjuDYHUc8NY8hSpLmYogI=",
+   "pom": "sha256-OCy+laUiq/+7XO6HLP6uMN+LYd1cG4jAAwDPWB1gqKw="
+  },
+  "org/springframework/boot#spring-boot-starter-jackson/4.0.5": {
+   "jar": "sha256-KVJ2HW0xLuzSDRmZD36q5uYQ13Q9QFN+7OrWWmhaRtA=",
+   "module": "sha256-imXCQ/OKu+ytQ99qRmoKUc3U7kQERKo8knhaNoLXRiw=",
+   "pom": "sha256-vugxymtllOJzEf5bOKsu+mv0O5WSUZnt93zxeLyg+U0="
+  },
+  "org/springframework/boot#spring-boot-starter-jackson/4.0.6": {
+   "jar": "sha256-eKP7zjLkG5GFo+oyJ19JRSms6ZV48+wQWy+gPfIEPoM=",
+   "module": "sha256-iYpsGqtA/1hnzJBsrTj9pWUqzQV2Rs5atUyjFgjluks=",
+   "pom": "sha256-GHxcIdzMFNqR/lNhK4RDBzbOeJV7UbAcFy6B9t8PfxA="
+  },
+  "org/springframework/boot#spring-boot-starter-jdbc/4.0.5": {
+   "jar": "sha256-Bxv0TFLnBvVD1BEQ01XIJ8lv4F4KE+fojfupJRBNP10=",
+   "module": "sha256-lF308Q9IeJ4KetOwdBbjFdFPWK9/QJl/JZVE3NJhy4A=",
+   "pom": "sha256-mJap4X+uZcTdBLaEJT0RGnxze3etHbC+HL9JmzpK+O0="
+  },
+  "org/springframework/boot#spring-boot-starter-jdbc/4.0.6": {
+   "jar": "sha256-DNlKZR0b4gnHAb5OzFm0cVounFPzs1BpAMd12vqaa/E=",
+   "module": "sha256-aZ3F+EsxRaWJ12xZiEgIRf4o6w+fFYjIL4h18cO7sGY=",
+   "pom": "sha256-Ef2sEl0pz2eloQX6OAqjvUylAixU4zyerEA9DrI+AbQ="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty-runtime/4.0.5": {
+   "jar": "sha256-bLBlBmQKkPKmkmLaOsLQKYNGurS6YiK2EZMbnSBmfyo=",
+   "module": "sha256-Xa655ERP1PZevI2OntCmSQeEZYdmRs5wcljanb8rN2s=",
+   "pom": "sha256-IfJ/WWiX3fc67l4qIItrmLsd6XaHTRRzUQE/Hp+DYHs="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty-runtime/4.0.6": {
+   "jar": "sha256-pfitfR1NOxbyVlmuMNSZ34yATzC9lOMu0IbZhD81HGc=",
+   "module": "sha256-0aQHWfR9NDMkJcU6pqA0lnue0VXzAx78vgM4hc5x84c=",
+   "pom": "sha256-JgxqrAv6fTQxbSVaAjyj8cm0cTChf98KWQdBbnrODV4="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty/4.0.5": {
+   "jar": "sha256-NTtm3yyjsAA9Xbwhl6uN5COli2tys2VdS8x+HMR0DNU=",
+   "module": "sha256-5ZSShdDVpyTc3k1xtuYDFTGg3EGmlHy0PWqXQxbranU=",
+   "pom": "sha256-EtgMkBECuQVndyMJuce68k8wxAnAwNoeukEmbEv0Ipo="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty/4.0.6": {
+   "jar": "sha256-vfIUPr20MUqUyOU8Sy3nkzrQDfAE57zbxjzl6GPrp2I=",
+   "module": "sha256-Cc8ESGjMBSr1HWYYXEFOD/eljBl/7we+SeJfQ55f5LA=",
+   "pom": "sha256-was6gstwWLVvRaepZJfCJsE2IjhSYtN/h9QjSB439b8="
+  },
+  "org/springframework/boot#spring-boot-starter-logging/4.0.5": {
+   "jar": "sha256-rGR0l5i6NafPdz9hVFrP/i/qQobsJHPNKORCBoMYcnQ=",
+   "module": "sha256-y8zFLWMIyRZ0CuMwxrYGeHKKWP5gYD5iXwBdXk5LDuo=",
+   "pom": "sha256-Y6siluSj+HD8EzHBALzy7PHuCs7gYzGAenQm6XaQEe8="
+  },
+  "org/springframework/boot#spring-boot-starter-logging/4.0.6": {
+   "jar": "sha256-q9HaQq9a/E9gZUlP07UNGkeMdiHOoLAMM+8OmcCYu5E=",
+   "module": "sha256-+y74WT19aUD72/et5Y5ejpu55SdfcYU1tRoJz8Nr72M=",
+   "pom": "sha256-zCPEfsM/R5YiF9KqqFfnZ7K2CeR0r0xHQaCA8J0U5RU="
+  },
+  "org/springframework/boot#spring-boot-starter-mail/4.0.5": {
+   "jar": "sha256-6LKDVzYDW5x46nD87AI/UNZob3r3GyHl4Lxki2S68/Q=",
+   "module": "sha256-04ei6aSWY9vNzLORZnp1kxh7k9PZ4kTupqG6dKSwdCM=",
+   "pom": "sha256-Cl/vxOVFnqbJ7rcJCD6gbpOvtlsVIlnTi0ledQxS4ek="
+  },
+  "org/springframework/boot#spring-boot-starter-mail/4.0.6": {
+   "jar": "sha256-UElncCl254XSvsgXFVRqxlQNqhljKANqSsmq33M+cvE=",
+   "module": "sha256-KBeHvJSNqwJDvYZCoAUxHiQDQpB8xvNNsZUmWboS/Ps=",
+   "pom": "sha256-ZVB4iprq0S3MakZgz2ygOW12FbTJ9Ownzo8k+z4lAaM="
+  },
+  "org/springframework/boot#spring-boot-starter-micrometer-metrics/4.0.5": {
+   "jar": "sha256-eKN6qHjDuJmSn9F9MfPVybltiCp9msuwt/YtFU0PS6w=",
+   "module": "sha256-J1bzBNduhB0ey85UapIN/l2+Q2OzTDJjh+QqufGAWD4=",
+   "pom": "sha256-yv4T4PHHSYyzcs7oGG5FW5ycIRd4C+cjjtEheudyJQU="
+  },
+  "org/springframework/boot#spring-boot-starter-micrometer-metrics/4.0.6": {
+   "jar": "sha256-fj2hqdra1U4Ii9dk1L/GrwYRrVLuBZMmb71JppRtIAg=",
+   "module": "sha256-HsT6zkwuSdWl2ECYVp0bfEqL+ggpXN3+jn3VyVFJSVE=",
+   "pom": "sha256-y8Y/eRvvv14lLxxkmDVIbzoLjbb5IdRxH3mYPWFEoj8="
+  },
+  "org/springframework/boot#spring-boot-starter-parent/4.0.5": {
+   "pom": "sha256-lEUWG1cN/NEp8jR+nVQORBScsLzjaDfGaMiujY2SuhI="
+  },
+  "org/springframework/boot#spring-boot-starter-security-oauth2-client/4.0.5": {
+   "jar": "sha256-2npZ4Ptw/v1Q7H82F+wN0/q3DLYEq+MbitSzz52Yqgc=",
+   "module": "sha256-HR2Lldu9A1foZGgf5P5KBvwLo3VRu7ViUbZHBtr5bHA=",
+   "pom": "sha256-xSWdpZI/pr9Ex3+eBbKreU9/M1U3ULrH8XiYY30hn0Y="
+  },
+  "org/springframework/boot#spring-boot-starter-security-oauth2-client/4.0.6": {
+   "jar": "sha256-dWVPTnIYDw2V9KD4W1KDZbnz48eYZQCC9HeXbWynPs0=",
+   "module": "sha256-Kul7nFqZa8lpJiMLblGvJ4y6fKsjdXftXZxZn64PeYw=",
+   "pom": "sha256-TArxVjJpNf6f3lxL1EVgHD3+hctjEWBK3LpRpWBGWqA="
+  },
+  "org/springframework/boot#spring-boot-starter-security/4.0.5": {
+   "jar": "sha256-vVLfph8wHNtcj7JFrsN+IatQX4Bh7HlaswAUXET5GC8=",
+   "module": "sha256-7ljECSWgZkK7bk8kJeDGhpb/7QptzC9bWxsXlABj3dg=",
+   "pom": "sha256-B3VApe/+gB1wawC+6vHz2LDJdrU+vxlVT7DYJpeeFxI="
+  },
+  "org/springframework/boot#spring-boot-starter-security/4.0.6": {
+   "jar": "sha256-lN8pM8M4hkfyPWT44f19FdO3UthoTpH3xYJy06DbcOo=",
+   "module": "sha256-vS+pb96/b1KWYsesmeARgXnUkOgsuG/6tQftvIdVpQM=",
+   "pom": "sha256-FpMnWMU/l8cV7EtV4E/xJMlZ/qTFzwiqHqR9jUEsWME="
+  },
+  "org/springframework/boot#spring-boot-starter-test/4.0.5": {
+   "jar": "sha256-4b73IrDoAEqbCzXrS5RTD0FfTANANxJ9xwhArwfKDX4=",
+   "module": "sha256-aU97P8FaIUjnqW0tpyNl7SKNgLQsLhK/LDup0SoTRB0=",
+   "pom": "sha256-TfgEU07Kd/mcTqi6FlLimeLUGmJMvXkPN6vpJpGPFo8="
+  },
+  "org/springframework/boot#spring-boot-starter-test/4.0.6": {
+   "jar": "sha256-cGjmKaC3nIOO1FT+o3yUyxpqxwW3wUjJAueOj8ZjS5k=",
+   "module": "sha256-x7Ao3P6DtaPqEqhD0yIUFv8vrjM3nzBZn7FnO99Rpjc=",
+   "pom": "sha256-6xRUlKzBKtHJf0K6XVIfg6lfxvzj7moEz79u0beEJfk="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat-runtime/4.0.5": {
+   "module": "sha256-oQdzmpqroO2E8jpexs2mQm6zthG5YmigrXSAQMvM8B8=",
+   "pom": "sha256-LkSkuryKUzWvsMfcUyhY536Mgld7AVEOrq8GCYVN0gI="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat/4.0.5": {
+   "module": "sha256-chY21Ng49AyQj6gDKtuNGcr5w5dk5+hg0ocqvjah4yM=",
+   "pom": "sha256-J112yINLJWrc5LimpemRYxude6PvJdfpdx7eOiMnOU4="
+  },
+  "org/springframework/boot#spring-boot-starter-webmvc-test/4.0.5": {
+   "jar": "sha256-CK1cjli/E5euhiWX8zx+uQVQypRK69PK8V5/lOTk0xs=",
+   "module": "sha256-LaLAC42sWh+YAGVgy2D1Clro1WMMUtlbMlwvUyuk9T8=",
+   "pom": "sha256-o8QNXANbKHzbT3fuxi5rcaAB1bi4X14IFLuuFAIm3Xo="
+  },
+  "org/springframework/boot#spring-boot-starter-webmvc/4.0.5": {
+   "jar": "sha256-pZ7SgV5VMZV3JmIKX2yA0uRvjD7yuLNchJxmHnO3ygY=",
+   "module": "sha256-SAft3PkbsLnzWyEJsRL9LYY6U/FVAzzO1DmvUFe/AJY=",
+   "pom": "sha256-+Cux750W09j47YTjggpANO6pP/ecml0yxmnJvSVhrQ8="
+  },
+  "org/springframework/boot#spring-boot-starter-webmvc/4.0.6": {
+   "jar": "sha256-oyO7HXLWgKnkkr3PE3Ma6f9EO5bM5oByrCsT/h/o/4I=",
+   "module": "sha256-nC/rKLUgABlp+uQu8ETXzOnpyuBrrcrzGfbSrKq/ZEg=",
+   "pom": "sha256-1Ekm9hJiITwpCk8UjN4RWQ2OpFg7Dsac6eoOWmSYnCg="
+  },
+  "org/springframework/boot#spring-boot-starter/4.0.5": {
+   "jar": "sha256-pmr03CZ+d99I+RHs4B3IJbbJB1pm0ZlLBn2D5E4vKoE=",
+   "module": "sha256-CkG9g+QE0GVpH0dgGdBaRGVolQAW9JAgolh1ccORJnQ=",
+   "pom": "sha256-7ldQxBwxDpMvIrbURdLv5RCfoxk9FMeE0yM2JxDg128="
+  },
+  "org/springframework/boot#spring-boot-starter/4.0.6": {
+   "jar": "sha256-TLDtHPJTqpO26Ao51p5opI/0oB1gw8EnUzEytGvbeQo=",
+   "module": "sha256-tlAmA3gkjwJ/U2cH7ZsA/GV90073q8UT7Rf9HcDfhrM=",
+   "pom": "sha256-VYOks8/DVqVFmqNlgclxOzKgX3X+H8euWa/EiNvpteY="
+  },
+  "org/springframework/boot#spring-boot-test-autoconfigure/4.0.5": {
+   "jar": "sha256-BfbPymp/EEutZGqzE66l7yI0ecZVK7/MPNBN7iavpjo=",
+   "module": "sha256-ANhn06SD6UEja5UKr9LAel7cr8r4kEy5L3vgPkUHZE4=",
+   "pom": "sha256-TQHqcZysbCQMKNGGdm5VIeM9G3vqOW1Pi+o8XRGjKbc="
+  },
+  "org/springframework/boot#spring-boot-test-autoconfigure/4.0.6": {
+   "jar": "sha256-3rGkq/6r7RTvb1AbWMEhXwoki6JP+e+IZR4Wd0oy7ok=",
+   "module": "sha256-yEWv+wC4cVp0UzmT0kMfy+wEFB4itJNSgusjs2U+VB8=",
+   "pom": "sha256-8lgs03ToHn+SCFUjtazHKCsTuv+11nz2MIw/FQfuNwg="
+  },
+  "org/springframework/boot#spring-boot-test/4.0.5": {
+   "jar": "sha256-0PPe126cMTLTpI1zTSn3HznkMlIDbnW3CQeEBR+Y6Gk=",
+   "module": "sha256-9ZoSksLAwzebEHalBdl52Eiu0ZJAM5mbf2+HZU03WXs=",
+   "pom": "sha256-0R9Exfc8O7YtEuLQbhrnGVUozg3VyP6N3SuxnsPslfA="
+  },
+  "org/springframework/boot#spring-boot-test/4.0.6": {
+   "jar": "sha256-M3VwbfoLAhOOXO9CCL1vJY1FuQ2X+vz4Wa7yXuImdFU=",
+   "module": "sha256-WIapyoStv+wkGfj0Qc/lnEs7HIGMgZ0bS+q3DsSejCA=",
+   "pom": "sha256-FcjmJwNI75St23jDa0M+lFUSQc3iaFDmE/pTrh/rZbU="
+  },
+  "org/springframework/boot#spring-boot-tomcat/4.0.5": {
+   "module": "sha256-u/9+4v8k8rj7pyZVOv6CZSxmFZtY+4HpxsPp7VlIp1U=",
+   "pom": "sha256-C4oUPDVfdW3kR87TW7KLUpIwVSBKz+VhvLwBBBhZYfo="
+  },
+  "org/springframework/boot#spring-boot-transaction/4.0.5": {
+   "jar": "sha256-ZP69yrJ8TBy3TMUl5XbwSWodG2tXtxhZzJ2h6omMdTc=",
+   "module": "sha256-zMYGoJzy5mD2I2d5fXvHzrvFacSXFnKPxD/l1louDsA=",
+   "pom": "sha256-CWRUdz0PoFA9F/Y+WKuXfFU0spSsB4QekvM4zTQbOCg="
+  },
+  "org/springframework/boot#spring-boot-transaction/4.0.6": {
+   "jar": "sha256-euVoXLftyeDXiLqqbAytTvY8nWgmRG8gWA9vCDn8qpA=",
+   "module": "sha256-N1yXLk2qzeHZeiYt9rIkgryRpHekzLMfOonzXkYXKIg=",
+   "pom": "sha256-yWP9XRLyMjIYPYFg0TxDqWNtyS3WAuAiCiSQArRKf2I="
+  },
+  "org/springframework/boot#spring-boot-validation/4.0.5": {
+   "jar": "sha256-uOkSZCLvtxZBYM9rjIaZ3dWJTnrpXnKg2TW5nC0X+PQ=",
+   "module": "sha256-l8a48NDpNzEo6mGSEiUL5dKnHEGZOQMD7sYb4nD+/Pw=",
+   "pom": "sha256-+DfORx5rzvLTysH99N+x7Dy2n+s3O6g0t35OwFhWg8A="
+  },
+  "org/springframework/boot#spring-boot-validation/4.0.6": {
+   "jar": "sha256-YJQKdr0ZxsW+4pZZR3JNZyJSodH0DKd36cvQnbTE45U=",
+   "module": "sha256-PW/rw1OerubQmyEBo6KLIuiAMsjstZd567gYPr5U6Vo=",
+   "pom": "sha256-WDirBaoRrkZ5AcpF8nVJXaFx8SGIOJm3jZovqPyR11o="
+  },
+  "org/springframework/boot#spring-boot-web-server/4.0.5": {
+   "jar": "sha256-IhNGF23diNbAdzvbPTeUitm8iDJlhix8k2XdmhY9rC8=",
+   "module": "sha256-ThZ750hM82Wvlp5gEo8h/cZVC8Ll0uiIhRfc99UY0sg=",
+   "pom": "sha256-AzYb+NRqQPePMCbt0j+kS4n5OKlqa6ghqRd0IvlhweQ="
+  },
+  "org/springframework/boot#spring-boot-web-server/4.0.6": {
+   "jar": "sha256-113MRd17Ca6YFtdKrnctwirH/ubKaejglPK2kyKdxVY=",
+   "module": "sha256-f0Ko/l8l5NaRjRme/JlKi70MbmJ7PIPRSsqfdlIeTvI=",
+   "pom": "sha256-cDeuiAq1wCpBbIJmunlHCt6HceAdSGTMQIaywEWJwGE="
+  },
+  "org/springframework/boot#spring-boot-webmvc-test/4.0.5": {
+   "jar": "sha256-R538t/BlE0oY0eUzu5GgPZtJBGZuzv/R4bwm8WdyeqI=",
+   "module": "sha256-YsVEOXv0J10ANDlv03Sg3X2/hGEBpJ8RiXdVURTKp+c=",
+   "pom": "sha256-cBGtc5BoOOUOpiTg/cgIAL+IdC9p7TVNeF7I6BzduI0="
+  },
+  "org/springframework/boot#spring-boot-webmvc/4.0.5": {
+   "jar": "sha256-NgX2/4unZaV9oih6Lu2rnM3lR3cIZJe9ij5eOBn+hwc=",
+   "module": "sha256-mB8l1qXAUxe8AIjIYtVy5sQX0v0fB7LKb9ZXXFdMwAw=",
+   "pom": "sha256-9eYQJ0LP0OMIHb+dyBkNbgiUAmUcRFao+92hvKsfIXA="
+  },
+  "org/springframework/boot#spring-boot-webmvc/4.0.6": {
+   "jar": "sha256-YaH+gYlEIC8nXGO87dA0nUMzDh9wDsZ0RbPFtbHL3/I=",
+   "module": "sha256-O4c3vqlQQf7sAEio1x2DvJj591PQ7j3DIP19DDnXP/g=",
+   "pom": "sha256-xKzJ6ix3mvrP/fem+NlldIsIofUGDplbdWolwGleYOc="
+  },
+  "org/springframework/boot#spring-boot/4.0.5": {
+   "jar": "sha256-CRcVjECloS9ciip5Os4uVWr00Es2MqOpMhDuai3n7ss=",
+   "module": "sha256-sjTRpuGTghi0OJKaUo4Q925pAMXAkE86ZX+mBlh/BaA=",
+   "pom": "sha256-wqg6Q1ufyW7N9WvYOy6nEyxWNDrnSU+D3x95CfP6MDY="
+  },
+  "org/springframework/boot#spring-boot/4.0.6": {
+   "jar": "sha256-Fj0Md8x+i2otUj5dDrw6/oONM9yJFixhOnWmO8GXueY=",
+   "module": "sha256-LvumSxeZAULgBmh7hCmniMzvx96PZLGygsmFz0gnLNM=",
+   "pom": "sha256-3KkDpQOaqVinwjQZVcztDOM0NN6Re0c1yzDkoQRFIjI="
   },
   "org/springframework/cloud#spring-cloud-dependencies-parent/5.0.0-M1": {
    "pom": "sha256-Lf2aaDW5iJ7XybLcWdIAEQCD0j6E0IzaMVJ2Jyt75Qc="
@@ -2915,121 +3406,169 @@
   "org/springframework/cloud#spring-cloud-function-dependencies/5.0.0-M1": {
    "pom": "sha256-gt5B2VMyoF5jrzBFMiNZFYmxYgQQLWiEJ51W0SLNrm8="
   },
-  "org/springframework/data#spring-data-bom/2025.1.1": {
-   "pom": "sha256-7qO0YpfAx6ZbWZneKHRqOiC1m8sGyLkgXtpW8u2RiV8="
+  "org/springframework/data#spring-data-bom/2025.1.4": {
+   "pom": "sha256-d/QM/SSZmBJyRoe/zOJMWNGtCf8BiwpprL8Og7jC6VA="
+  },
+  "org/springframework/data#spring-data-bom/2025.1.5": {
+   "pom": "sha256-0nf8VDBSUR7WZe6wWu9zpph8sC6UW3LwcCjcLfJbUiw="
+  },
+  "org/springframework/data#spring-data-commons/4.0.4": {
+   "jar": "sha256-zLxgnB2KwPrsQ+HyoZYIr4jlyrjr4FIq5/DRYHUYK7o=",
+   "pom": "sha256-az3p1O8l9lLg2Ef7Z+pv9VIqaiRXghJHDvG3utdnBkA="
+  },
+  "org/springframework/data#spring-data-commons/4.0.5": {
+   "jar": "sha256-t1yVe3mEl0NbkWjJZ3+uPFysWDHRutzygLK7TFexLk8=",
+   "pom": "sha256-wBu0IJebS/Xkaz1jDzrU+SWnz5bJPpO/I99UZm+8Oh8="
   },
-  "org/springframework/data#spring-data-bom/2025.1.3": {
-   "pom": "sha256-c825hUazE7U9FV5hg0agIF985asgFCqtPhr8sGEs8Yw="
+  "org/springframework/data#spring-data-jpa-parent/4.0.4": {
+   "pom": "sha256-rqEMXjN7ztapeHn2TDGg6jxywqReCWC7fHxmo6qRfdw="
   },
-  "org/springframework/data#spring-data-commons/4.0.3": {
-   "jar": "sha256-DP0GHwjl/63i5ZXTr7sFokIrWJMhFeNDKM6zxtiZq74=",
-   "pom": "sha256-v9OWGuAxeneLdTspyOujwi7tNdXCseXwW4wYYqivj34="
+  "org/springframework/data#spring-data-jpa-parent/4.0.5": {
+   "pom": "sha256-TuMhqrXLxzj0EhephMgfEm3Abcqu708jjQLm8PJdQLw="
   },
-  "org/springframework/data#spring-data-jpa-parent/4.0.3": {
-   "pom": "sha256-TX4LVMuZ0lwtsoV/CFrpw1EGtlevZmQx4nKEaSgeaVg="
+  "org/springframework/data#spring-data-jpa/4.0.4": {
+   "jar": "sha256-u9SFwrjtxn6B37gQe6Iy2O3pAOeLDpj6GyNn15xdPd8=",
+   "pom": "sha256-7JHsTDEJlp91YRxKfhevu97Cx5zBKJaBsmJMZylA/uE="
   },
-  "org/springframework/data#spring-data-jpa/4.0.3": {
-   "jar": "sha256-cVs50y34R3gGkhgfOTBjHiODBq6dVqq2vAdDjR5b7Q0=",
-   "pom": "sha256-WjkLZ7alpH1bGd8D7LNBShPoJHUIdcKFnXwEfRorDT4="
+  "org/springframework/data#spring-data-jpa/4.0.5": {
+   "jar": "sha256-r2Ddw59w3er5fh3ZiVzTV8iEqC9+hj7ALolHrabWBRI=",
+   "pom": "sha256-Mt73to2AFkbOABPG7VYnsMNDYESG/qPgzxdngWjRkfU="
   },
-  "org/springframework/data/build#spring-data-build/4.0.3": {
-   "pom": "sha256-fQUgm7LwPToPCv+0cezPzbEhOqEbm2KJz+lWanZ7QNA="
+  "org/springframework/data/build#spring-data-build/4.0.4": {
+   "pom": "sha256-C9+knC7YaPlEpNiY8fdsG73JOnvk5lUZBzjZPoCn9oE="
   },
-  "org/springframework/data/build#spring-data-parent/4.0.3": {
-   "pom": "sha256-RPOska3EW+E8vaEtK9KCXCg2RlC75in+hLZAUyUXvS4="
+  "org/springframework/data/build#spring-data-build/4.0.5": {
+   "pom": "sha256-ev1THh08uRqgSMNaLTqQsHRHD2A3A4T4KtUQz6D+DaY="
   },
-  "org/springframework/integration#spring-integration-bom/7.0.1": {
-   "module": "sha256-4df5d9HJuov27Q5IGN9pEsyOHRskhKBaCD4xCOyMCDY=",
-   "pom": "sha256-KxOZTDgcVWdtXUYB5Ws1A+89TXh0X/VvEBYZcss+PgY="
+  "org/springframework/data/build#spring-data-parent/4.0.4": {
+   "pom": "sha256-oLXdlevaSEKt//NWw4kIrwBTXJg7QhJCG2hj7US1zeE="
   },
-  "org/springframework/integration#spring-integration-bom/7.0.3": {
-   "module": "sha256-7zlUWmTG7Ub7esgqVi6PD9xvfeiOJtm9GqThHn561O4=",
-   "pom": "sha256-/UfXQoVQ008KzMrrqF6HKaSKeUv7Ao3KIX5Lk9nh0mU="
+  "org/springframework/data/build#spring-data-parent/4.0.5": {
+   "pom": "sha256-Mvp9lqiOeaG8q32Jxl1Iq7677UZUmMNAIHU/8r/nxGY="
   },
-  "org/springframework/pulsar#spring-pulsar-bom/2.0.1": {
-   "module": "sha256-f2rTZvFd7NwcPiPPPXe5x93Mprt4413D0Kb5xA8KasA=",
-   "pom": "sha256-OdgXoLIlwGR+UT5+sLKuuOzfLNtGl+H7gzETEm6r6cw="
+  "org/springframework/integration#spring-integration-bom/7.0.4": {
+   "module": "sha256-VA5J6C4Jx9QuBhLWz/mWkYuMOZUax4eQQcAqCy/cD5I=",
+   "pom": "sha256-0uUbT/h731STzSj1yzFtHJsYMyN++xV1dWyAcDqJbEE="
   },
-  "org/springframework/pulsar#spring-pulsar-bom/2.0.3": {
-   "module": "sha256-EzDhFh95g1PJjRY+byys6c7PRLdQ6TRpUX0GA06pw2E=",
-   "pom": "sha256-UUQbub2Yk80WSd3bnnVu3nQSBZ0OPRq5kam1HDhLHJo="
+  "org/springframework/pulsar#spring-pulsar-bom/2.0.4": {
+   "module": "sha256-t83nr25wP0E4RcpY4Rk89hB2lqUdVBovyuyOLyDB510=",
+   "pom": "sha256-xiJHryMO47xRmiD7uZGXUC9UTcCEjhUFzglAsMFcgz0="
+  },
+  "org/springframework/pulsar#spring-pulsar-bom/2.0.5": {
+   "module": "sha256-KfMu8pZuxxcBOUslk409TeOTrqe/XO5ywqv2ArGMdhQ=",
+   "pom": "sha256-3lQOSzL1G4w63w8LCOAOmKtG4e7dpRZs4+HUNutQnOE="
   },
   "org/springframework/restdocs#spring-restdocs-bom/4.0.0": {
    "pom": "sha256-EH2AOkSUKX9B+umiOryUgO5s/7suNvMwNgow1tZweiA="
   },
-  "org/springframework/security#spring-security-bom/7.0.2": {
-   "module": "sha256-+3kx5Muv0dR3FtBkvMkDAAigz2iCQDBJ5YB1D+ULC/I=",
-   "pom": "sha256-sxqFOFfStOReOcCIl7vgvHz3PyuaZfqBY+e9UACQFZ0="
-  },
-  "org/springframework/security#spring-security-bom/7.0.3": {
-   "module": "sha256-UWMk5g3/jgKCtSK2PMZjhBeQnfPxLiQ0MzpvurLb/5Q=",
-   "pom": "sha256-5bPqpY538MstaTqSsLJURXYCqZ3t1xKZRp+iBSwIZUQ="
-  },
-  "org/springframework/security#spring-security-config/7.0.3": {
-   "jar": "sha256-ggEBSOhFqqNGsUI7sDfTRETekLUWYKNTh+wnGkVpIpU=",
-   "module": "sha256-8Nrde6kLjAtFSzxVxGFNnnaUWD6rPWXH3CPirzJeuCA=",
-   "pom": "sha256-zAbEvaa7+z8jMWYQ/nLc9YCnawnbRcSUXgl1Lzi8yPw="
-  },
-  "org/springframework/security#spring-security-core/7.0.2": {
-   "jar": "sha256-dxrfbeDnYcml8+1OUGgirROood5pl5nfX+mjSCR0i8M=",
-   "module": "sha256-Mv1THPsoY7EXMAOSZMo5RES1gql8TI61hVm2ajCfscE=",
-   "pom": "sha256-rVljkE5Fz1yxxnRTQPg244R1JiQJCXBPP41EebWzIDo="
-  },
-  "org/springframework/security#spring-security-core/7.0.3": {
-   "jar": "sha256-S9WI7svnKM9NH1kgJI/54ZOtiKAMbjFUI6tz5StDo6k=",
-   "module": "sha256-ncHWiCEUWFYsw59flfn5tH/432jVYKL57yCAx0zuwsE=",
-   "pom": "sha256-pL2mOBcBB1Je+DXzGM7VtsAIVUpW/jTK5S9Nq9qOgfY="
-  },
-  "org/springframework/security#spring-security-crypto/7.0.3": {
-   "jar": "sha256-Ep5dM8dSedQPFwEB9yzg6ZF0vFAHlhXr/M0I8m+RsAw=",
-   "module": "sha256-KTil3/JjKFA0m5+SmIcyjyMNH36vFrRml/dL1uRgiDQ=",
-   "pom": "sha256-rQLrLih41N/i3jseWE+FAcbTn7KwI9PIDLnPxAZY0bg="
-  },
-  "org/springframework/security#spring-security-oauth2-client/7.0.3": {
-   "jar": "sha256-Kk8jWxp3doSpLBH9ksisqJa06NO7eQmk2bF9byoz4p8=",
-   "module": "sha256-c9EJFAMXCoPKDe1dXa+q5Ge6grzftLYJ/pWHEiPelfs=",
-   "pom": "sha256-6Af4Poi+CuR7XLX79HytK61oX5rWPqAWaMkOg2y/gag="
-  },
-  "org/springframework/security#spring-security-oauth2-core/7.0.3": {
-   "jar": "sha256-n4jW+k/atjF3VgtAozv1zNLSuOXUcZV1nAqtyp9zgGo=",
-   "module": "sha256-MWNpcZlypFGj2/Ef2G98EHvZD3zMEAHK98X+qrXyOQQ=",
-   "pom": "sha256-Ldg/htr1q+wjjlrCzRMTCSA2sReO4xIk8LC4OEaB2I4="
-  },
-  "org/springframework/security#spring-security-oauth2-jose/7.0.3": {
-   "jar": "sha256-/o8egRgdD0MUOT5+xRCqiX+8LiMFoQbbj4VM0OSDB4I=",
-   "module": "sha256-gnCtG0fXzARb+jXhQ+hmxu72ZUkgfwlnCKYTcvs+dlY=",
-   "pom": "sha256-m8ARjSGTN7FicdAFuPoB0d/FZaKJ+/WFlOT1yoi1bNU="
-  },
-  "org/springframework/security#spring-security-saml2-service-provider/7.0.2": {
-   "jar": "sha256-h0d08yEI3N5hNCFc+cH8ZZ+rtdnIKXCLfy1En5c5QH4=",
-   "module": "sha256-nrgIIIZcKXPYLkbRV709tk4HMagYwvfQOuVUEBZ42vQ=",
-   "pom": "sha256-GG8vC+2IBzumsjZT7ahZbmHQTNZNYiSjtQv/q8IRR+M="
-  },
-  "org/springframework/security#spring-security-saml2-service-provider/7.0.3": {
-   "jar": "sha256-7F0XbT5UeY3J1rL/3oE9ZEyM3xqNu9vf0qrjG5GGrMA=",
-   "module": "sha256-hls3+ws+6DYy6RUYXffaEmt80jNNUqDCvjRRfkSM+D0=",
-   "pom": "sha256-kHb7xA7EOyBMcw9EmpvUvEIBklxN5EPnrOZlIv7KZhg="
-  },
-  "org/springframework/security#spring-security-web/7.0.3": {
-   "jar": "sha256-dvrdV30KPPKvaYZQO1NJxlHAF5NlkTI+92FnOwJ0API=",
-   "module": "sha256-DtPr1z12dbPnr13xLv1a9YIitew6gXXWT7tI32dQV14=",
-   "pom": "sha256-h8aiN7P5xDBjEeoBj09Fg/wn6j8CKp8TSb3yK4u/eEA="
-  },
-  "org/springframework/session#spring-session-bom/4.0.1": {
-   "module": "sha256-utSQFot5ReeykgULS1i4On3YA7kXoyesYm/D1AO/KIs=",
-   "pom": "sha256-XMETdN2RaiOCAZcxHp4N6Kwfgr2etHAjygGoiauMapw="
+  "org/springframework/security#spring-security-bom/7.0.4": {
+   "module": "sha256-IGHRbZIcWfeguZwYX8SS4sPr2xJdmxUKmOZ3Cj2j8Fk=",
+   "pom": "sha256-BlSaYT3cB0LHi3NyVnFlU+3Ae1QVDJdFFAn/ksxSF70="
+  },
+  "org/springframework/security#spring-security-bom/7.0.5": {
+   "module": "sha256-x9gJrWe019T3wGUAEMGcjOQnsJQ7RMBVl8tCKiMlcM0=",
+   "pom": "sha256-7brA3IB3Yq46m7M7EtQDVo83pDYYjchBh6CT4iF9jeA="
+  },
+  "org/springframework/security#spring-security-config/7.0.4": {
+   "jar": "sha256-hjHqfVEx/9GOco5VzMBukU2gVCMI6o8BZpbf8hT9OYQ=",
+   "module": "sha256-5Bbkdf1ZPeC7lI0ReD81ENfziYc2FhKWlD2dffJkx14=",
+   "pom": "sha256-BIC1XOe4g38svsXUB7VMF+ZMTU/uIvq3EhoVWaD4P2U="
+  },
+  "org/springframework/security#spring-security-config/7.0.5": {
+   "jar": "sha256-NoIoX4ZoGpO921wU2LLfoRGqaAmxlbjBLRiXwXgdL94=",
+   "module": "sha256-fTZbY5dpg6QWLRq4N0D46CNJ9iM6iW8LqWlETw8SYCw=",
+   "pom": "sha256-6mNVLZ+Y+OLiEybsekdlCHyNqHpCcZf77VFtAGo5NLI="
+  },
+  "org/springframework/security#spring-security-core/7.0.4": {
+   "jar": "sha256-8XeusAo14SmANQJidUd2gXnp+v6FsWkZVMUf3rSMrz0=",
+   "module": "sha256-c1VF47fmg9Vkh0+m17/fmRYz2k48fqg8ssnncokfZOI=",
+   "pom": "sha256-dZJ124AFx57y+V9BvChiqBIbUib5StblYShLY9ZB/Bo="
+  },
+  "org/springframework/security#spring-security-core/7.0.5": {
+   "jar": "sha256-NEv77YAlAxeBIYy9eJH2uf11DU9SySP3WUjV57Efwuo=",
+   "module": "sha256-pjJ6Wq7uRpiAo5PMLzmGk9s6uLVqvJV+z4IxUrHsQyA=",
+   "pom": "sha256-cuJGjbvjbWDarVC8qq6ZZFyTa8MBTRSCkwNSJSjIc+E="
+  },
+  "org/springframework/security#spring-security-crypto/7.0.4": {
+   "jar": "sha256-4vJ/3nXx263Ny3GEVI0btR+eH00yec4Z8cIyix9n7Rw=",
+   "module": "sha256-V+3hVSOoltCIO6+ydU4Rr0GqifDYwQRcTCs7Af3Tres=",
+   "pom": "sha256-ysjQzV11YbyiBuHek1aQTHSJHa5C0odiSLDo2e4uQ8g="
+  },
+  "org/springframework/security#spring-security-crypto/7.0.5": {
+   "jar": "sha256-+i2+fOauqLOwzIK80JtbTvAwzaxRuF5U14XYXxo9Qtk=",
+   "module": "sha256-IaUCjbPfuL49RoQICpaXSbMdHmYn0adVIYUTnSmzPtg=",
+   "pom": "sha256-50txeP5doBSHA6JFcTsxw8fN6/5v6rEJUdB5MBHiyEs="
+  },
+  "org/springframework/security#spring-security-oauth2-client/7.0.4": {
+   "jar": "sha256-TpmsQEyCj1oTdVhneTz1FKWxMasF7n8GMJTCeQRXjdw=",
+   "module": "sha256-wGZ4aHKdaT/m+8TnLvSzzhYLCTzlhYyzlUT6iShk3/Q=",
+   "pom": "sha256-IVAWYfdFM5riFFZCPEc1wJBay960Np6G2cYUp6gAFOk="
+  },
+  "org/springframework/security#spring-security-oauth2-client/7.0.5": {
+   "jar": "sha256-nFvjqT+rKut1Miq2hLCEX3jGJEZFAOcmh+XWjSUSsk4=",
+   "module": "sha256-uPZvxFdEtMuBXUtKJ57korquM7CXwhVO+kf5+NfjPoA=",
+   "pom": "sha256-Q9th/QSG4fh/EBCinu8z4nj6gaRpjIp+SNZy/Jz1hWQ="
+  },
+  "org/springframework/security#spring-security-oauth2-core/7.0.4": {
+   "jar": "sha256-DiNi7ufWwZt69gbx6x2qNeGEL6kqEmflY8IO2sSf6KM=",
+   "module": "sha256-WX+cReFTh6gP8lAEbtiGRWEAv2R8RA5Xvc+4rPEPjgM=",
+   "pom": "sha256-yq7LtCZY5XEEqPwdnHo7B340YhNXNuoaPgAaBmLI4A0="
+  },
+  "org/springframework/security#spring-security-oauth2-core/7.0.5": {
+   "jar": "sha256-Pl06hVVD1LgFVR0WhafOAezDLHu4T4VXmlb92P6ShuY=",
+   "module": "sha256-mENEQPwA4xu3xwju5QzjEJIMu9MP87oDw8Kgje+5hrU=",
+   "pom": "sha256-Q2S1oeFdcgmFkC/jeByJ4bhMSj3A3uzaLGI3z0UMd7o="
+  },
+  "org/springframework/security#spring-security-oauth2-jose/7.0.4": {
+   "jar": "sha256-benuV5qZDZDvFi3/7irKMip7XbK2RVpfSq5LldZAqdA=",
+   "module": "sha256-OfuTuhVhk5jxVPiYtm0W+yyO8clAFMubyLWjuIQlrY0=",
+   "pom": "sha256-mQQEKtXyVu0qPcl8FF0H6Lx90sbWXBhZtnBTTTQnGE4="
+  },
+  "org/springframework/security#spring-security-oauth2-jose/7.0.5": {
+   "jar": "sha256-bE8eaDmy+pYMiWGz2WSSXkSJbLiDqvrI9FaIcBZXcDo=",
+   "module": "sha256-D0NL0/pc7UAvmJgDXJ9LkZhydiufJLtEo7StQdC3qVw=",
+   "pom": "sha256-oko9gTJacKysAY0dSzh5yo8u3iT+khZTCwFQ7nv8wh8="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/7.0.4": {
+   "jar": "sha256-41gyFFUCsk3+3f9ZWF2l8cvIQ5tnrkEmWY9aJ4JIF9I=",
+   "module": "sha256-jejb6a1SnXnKvcwd2+PZeY/siVR4Y2NNOBnl27l/mIQ=",
+   "pom": "sha256-MvKnUq1dtFpypFPyUJOiASQsOFxx3ZdbXvDcw6qnobE="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/7.0.5": {
+   "jar": "sha256-WcyVn9nxQllnKIS5Iy4ZpcApTVwu/rxd3Mp1HHhG7VQ=",
+   "module": "sha256-3bICxIwovrzwxAYoFUvKBe5PkTevJ2wyplir3pVJcQw=",
+   "pom": "sha256-rwaJoeb+ZLQTDyuITdJaE1JWVKJQ1ELhE/cXMxDSllk="
+  },
+  "org/springframework/security#spring-security-web/7.0.4": {
+   "jar": "sha256-YskkdJkQVGuILglpkJpz3jJAAY4S/dJ2b9lxQ8PzAK4=",
+   "module": "sha256-IZm9UnV0gan8YpKvEzrM8Q5Z3WcGaQfqf2Qkpxd4QRU=",
+   "pom": "sha256-+IhMy+gQttN8gIKKQBbCIar156SRjpVAxSGsxDPlFlU="
+  },
+  "org/springframework/security#spring-security-web/7.0.5": {
+   "jar": "sha256-RhbxOv4jNgDfrYz6TvFHLDeKCApsv1FnOcd52SZ+29k=",
+   "module": "sha256-cmRiwQN1ted8DGmuEHZAStYA4emOAI0gPxFBILv3yuk=",
+   "pom": "sha256-fL66C/hqy3OzV9TZgMEtgDyLN3B6tLbmktxb7r5hdFc="
   },
   "org/springframework/session#spring-session-bom/4.0.2": {
    "module": "sha256-6i2jVcbAc5nu3pKeMhMbWpvD5mbc/o7FgG2z1zXGjBE=",
    "pom": "sha256-8R6IT35xhqOEcte7Psot7AxTbeGMNQhmoagsUftrdcQ="
   },
+  "org/springframework/session#spring-session-bom/4.0.3": {
+   "module": "sha256-0sRMKo21d0nDvzqGTFeUZeQljWy1g3DT+fNqKRQexno=",
+   "pom": "sha256-kgg/9irYXyiE1+HZ5AApij2Fqv7YuG8mj+BJjMiNe3Q="
+  },
   "org/springframework/session#spring-session-core/4.0.2": {
    "jar": "sha256-TCUhtxtwUbRTE0FplOXAzs9Uoywcf9BqeYdcF2LO40M=",
    "module": "sha256-c9tqrz+vBMSGmmD1u0iZ2VIKXPxbadcXF3WF10ypxzk=",
    "pom": "sha256-9MtAbZJovF1frUfLX6Xde37kujJvCdpnGJbMvY/vi+M="
   },
-  "org/springframework/ws#spring-ws-bom/5.0.0": {
-   "pom": "sha256-/Gby+TGt8SDYLyk/juvz9AGPmsrxyq/gBooZpn6P10w="
+  "org/springframework/session#spring-session-core/4.0.3": {
+   "jar": "sha256-wc0Fx9Lsqtc8uECYcQNLg0O5a4Mel6KB935gxL2HtnM=",
+   "module": "sha256-xpMUyi/JtsYHBDLKmzkwIA7XvOWt/Em6P/9jA8uzkJU=",
+   "pom": "sha256-B1bNFBZ35jAtgqLjLvXFfKzrtwKIb0QZ6Rx7NGctUUM="
+  },
+  "org/springframework/ws#spring-ws-bom/5.0.1": {
+   "pom": "sha256-S60ZSF7GYQ3PFLJdIXRCZ+jKlfVEQl6bfks3jKDmWz8="
   },
   "org/telegram#Bots/6.9.7.1": {
    "pom": "sha256-VG8cqk9LdPmjs8ni/5ix9X2uf3vWPln7laf2eVJF/eU="
@@ -3042,12 +3581,15 @@
    "jar": "sha256-v8yh9rLEoNTg/YUoj3y9qUg68kFeZtHbacJmHDX/UR8=",
    "pom": "sha256-fftfinQkB6hvrZXwM6zdAp4DIRgHAyB3bScXmTlXMAY="
   },
-  "org/testcontainers#testcontainers-bom/1.21.4": {
-   "pom": "sha256-EXPBeX/MM6edvj/raXQLPFOAPNLkYB6oCZdL2eHZ1D4="
-  },
   "org/testcontainers#testcontainers-bom/2.0.3": {
    "pom": "sha256-/IQ6LTIby99a5ugFEYESr/69A8fl+IJTKp0XIx87Xyc="
   },
+  "org/testcontainers#testcontainers-bom/2.0.4": {
+   "pom": "sha256-Ua73WDIROPjgGuJ2k4FJLj66Aew2jgM+yAgcHYchStI="
+  },
+  "org/testcontainers#testcontainers-bom/2.0.5": {
+   "pom": "sha256-u7oTdgIfv04UZjph8QzRr/FKXXT7VfGhS+b9beg9fu8="
+  },
   "org/verapdf#core/1.28.2": {
    "jar": "sha256-hHsNWsnv+nbTENuS37jhGmfJT3AnH1SXH8vHWjWKvwE=",
    "pom": "sha256-E2UJcFzRbZjVjKoPotfmIWArLKh1vNGXwk+OfuVWNg4="
@@ -3085,9 +3627,9 @@
    "jar": "sha256-57gnGF8EgMwaQ0dSLq6lGoJuAXdonWI7OWRqAu36tCE=",
    "pom": "sha256-X2g97SHaUG2OmQ5guI/+pAzJQYfUQL26MUaG5hND4TA="
   },
-  "org/webjars#swagger-ui/5.31.0": {
-   "jar": "sha256-/xtYb1PugJV6xdqxhdjIrC+1+pUYIRVigET1SeusNzM=",
-   "pom": "sha256-M3QQLRwcCc/5czC06ByDneKEkGxcNaFHdAwNUGUcU9M="
+  "org/webjars#swagger-ui/5.32.2": {
+   "jar": "sha256-HbE4ZhGx89ccyKzGoYmMO1FAYK0BBVuukE4klp1ZHtA=",
+   "pom": "sha256-GWKkvAYpbNk/4ebthwEu3ynOBXHP4pHh8Jr5wKC9RTo="
   },
   "org/webjars#webjars-locator-lite/1.1.3": {
    "jar": "sha256-e2fE5pQ3qcMrnJAb+qBWx+Lx22JAF1fwI4fB8BS9AMQ=",
@@ -3108,24 +3650,37 @@
    "jar": "sha256-0xB/NyGu3/bPO8Ob+XnVZLvQV75gVrNUsMcHSKN9O0I=",
    "pom": "sha256-mGSPnQ0/apzUwEEAVK/5AHcjGAy2Mk0Xe9ULwUKF1iE="
   },
-  "tools/jackson#jackson-base/3.0.4": {
-   "pom": "sha256-bLWTmjOUsy9wEeFSFY9uAql5xmE46if/j01qLcnQYAU="
+  "tools/jackson#jackson-base/3.1.0": {
+   "pom": "sha256-SJlqUQiUU3caUU8YO+xxEVba/8voy7FUISS8HuPzXGs="
+  },
+  "tools/jackson#jackson-base/3.1.2": {
+   "pom": "sha256-cLeSujP055WEWZ0gJt89RjdNbDcOFVWE4g3bqYLsKrk="
+  },
+  "tools/jackson#jackson-bom/3.1.0": {
+   "pom": "sha256-q/kLZkKDprTs0W18o+KzGmxcxJXBB5p3mSVJxIKUILg="
+  },
+  "tools/jackson#jackson-bom/3.1.2": {
+   "pom": "sha256-vg5eRYB/TeVRTR55M/rPc4gSGz3ZvzGjqz+HogBlCqI="
   },
-  "tools/jackson#jackson-bom/3.0.3": {
-   "pom": "sha256-hOPOTqXFbXvqiGH+HEOayaGd1UqaPem4oIhL8LvHUPI="
+  "tools/jackson/core#jackson-core/3.1.0": {
+   "jar": "sha256-TdOD+WtRubmsS3S98cFQ3wEARD4dofukgPV9oJotzvc=",
+   "module": "sha256-xCmkd4tW+L6sZhHi1m9wn/WzNSvVq6XKttqqz/1ydug=",
+   "pom": "sha256-gm7btuGKf7kydoYXFtS6mvtIEOLa+TXQbYPa80+cm1g="
   },
-  "tools/jackson#jackson-bom/3.0.4": {
-   "pom": "sha256-Jr5k2Yj1MyYLcR7jp9t1nJ5EAq6K48UMIx+QnvIkP6M="
+  "tools/jackson/core#jackson-core/3.1.2": {
+   "jar": "sha256-u7AHY/WZjwOibyHkftUA8lPH/FwVj6PopB2/l6p0Fv0=",
+   "module": "sha256-nTb0dEnZ6TnNEHcOTaPYVc6h9KbSfVBJX3YQTp07n24=",
+   "pom": "sha256-PHY46PnAnIkkT3coVSEJNvC5rmAHlUl9as3tpyOn6rk="
   },
-  "tools/jackson/core#jackson-core/3.0.4": {
-   "jar": "sha256-4HQo3zxgj5CjnwMNFHVc6lFLlE6BSLL5XJUh4ILGlZs=",
-   "module": "sha256-guPo6QKYSMao5XtBrV5evKq613X2T0egol/guJZY9gI=",
-   "pom": "sha256-921CDkXcjyHDNx+wkMBSHR382c49Nt1rMC38xFZmAtk="
+  "tools/jackson/core#jackson-databind/3.1.0": {
+   "jar": "sha256-G/VFSh1Ymifdu5HuFvMfFpsIUwhD9S9eg/YsZQxkUWs=",
+   "module": "sha256-GD86rez6To0WF9ffgJKqYhtoP5jGBAP6MzpMwQq8zy0=",
+   "pom": "sha256-ivk5XYOG4DkhDRJBX61spqLutiMm+Gohyhrz0CdH42g="
   },
-  "tools/jackson/core#jackson-databind/3.0.4": {
-   "jar": "sha256-vSFZk5tBNlFBW7nE4I8UqsdXSACK+buVhVkYo72SR00=",
-   "module": "sha256-BS3OOXvRtl+SOxP81wjZ/u7R2oLM6BbznhAv7EXJHk4=",
-   "pom": "sha256-R/2nj2mX5wSLCl5HOKHKQ3lEPqV7P94wmpHACyLwTYM="
+  "tools/jackson/core#jackson-databind/3.1.2": {
+   "jar": "sha256-CjZrHC9jIeRmwpcIR7ElGl3HIBtoDzIFlCMLd7/I3bI=",
+   "module": "sha256-6JInXdaRVAn7PJRIAyB5rZZfTtQtVb9wqCLcV9UtcpY=",
+   "pom": "sha256-GxCSzDO5UFxRbaSGyP93X283q/tpiqIec7QWocqA8lQ="
   },
   "xml-apis#xml-apis-ext/1.3.04": {
    "jar": "sha256-0LSIfcNNV95JB0pYr/rUOaAT0Lr/oagDT47ypeoZFkY=",
@@ -3137,8 +3692,8 @@
   }
  },
  "https://repository.jboss.org": {
-  "org/jboss#jboss-parent/51": {
-   "pom": "sha256-Lh91oQ4VgfMvj/1mKRQU5ZkMfJZruwedu1IVGEmpzM4="
+  "org/jboss#jboss-parent/52": {
+   "pom": "sha256-BhW0KeOiGg1r2SXQnt4pN4kgNCcrTNBLuathfVfnK0I="
   }
  }
 }
diff --git a/pkgs/by-name/st/stirling-pdf/fix-cargo-lock.patch b/pkgs/by-name/st/stirling-pdf/fix-cargo-lock.patch
new file mode 100644
index 000000000000..78d4caddc442
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/fix-cargo-lock.patch
@@ -0,0 +1,33 @@
+diff --git a/frontend/src-tauri/Cargo.lock b/frontend/src-tauri/Cargo.lock
+index 87d5531..39b03ed 100644
+--- a/frontend/src-tauri/Cargo.lock
++++ b/frontend/src-tauri/Cargo.lock
+@@ -1966,7 +1966,7 @@ dependencies = [
+  "js-sys",
+  "log",
+  "wasm-bindgen",
+- "windows-core 0.61.2",
++ "windows-core 0.62.2",
+ ]
+ 
+ [[package]]
+@@ -6041,6 +6041,19 @@ dependencies = [
+  "windows-core 0.61.2",
+ ]
+ 
++[[package]]
++name = "windows-core"
++version = "0.61.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "c0fdd3ddb90610c7638aa2b3a3ab2904fb9e5cdbecc643ddb3647212781c4ae3"
++dependencies = [
++ "windows-implement",
++ "windows-interface",
++ "windows-link 0.1.3",
++ "windows-result 0.3.4",
++ "windows-strings 0.4.2",
++]
++
+ [[package]]
+ name = "windows-core"
+ version = "0.62.2"
diff --git a/pkgs/by-name/st/stirling-pdf/fix-desktop-file.patch b/pkgs/by-name/st/stirling-pdf/fix-desktop-file.patch
deleted file mode 100644
index f4e8c42e378f..000000000000
--- a/pkgs/by-name/st/stirling-pdf/fix-desktop-file.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/frontend/src-tauri/stirling-pdf.desktop b/frontend/src-tauri/stirling-pdf.desktop
-index 45db59c..8068696 100644
---- a/frontend/src-tauri/stirling-pdf.desktop
-+++ b/frontend/src-tauri/stirling-pdf.desktop
-@@ -3,13 +3,13 @@ Version=1.0
- Type=Application
- Name=Stirling-PDF
- Comment=Locally hosted web application that allows you to perform various operations on PDF files
--Exec=/usr/bin/stirling-pdf
-+Exec=stirling-pdf
- Icon={{icon}}
- Terminal=false
--MimeType=application/pdf;
-+MimeType=application/pdf;x-scheme-handler/stirlingpdf;
- Categories=Office;Graphics;Utility;
- Actions=open-file;
- 
- [Desktop Action open-file]
- Name=Open PDF File
--Exec=/usr/bin/stirling-pdf %F
-\ No newline at end of file
-+Exec=stirling-pdf %F
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 0531186d2048..56c6792449c7 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -7,6 +7,7 @@
 
   cargo,
   cargo-tauri,
+  go-task,
   gradle_8,
   makeBinaryWrapper,
   nodejs,
@@ -36,23 +37,21 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stirling-pdf" + lib.optionalString isDesktopVariant "-desktop";
-  version = "2.8.0";
+  version = "2.10.1";
 
   src = fetchFromGitHub {
     owner = "Stirling-Tools";
     repo = "Stirling-PDF";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5MZwwBT8Qi1kO+DAO/3JIm0/yAFtQLBo1UXDRZUjK7s=";
+    hash = "sha256-Qod8x8aB6qDxbRTE5rWUoqVka5kizfXJAWkKo5lhnFQ=";
   };
 
   patches = [
     # remove timestamp from the header of a generated .properties file
     ./remove-props-file-timestamp.patch
 
-    # Note: only affects the desktop variant
-    # fix path to the stirling-pdf binary
-    # and add support for the stirlingpdf:// protocol
-    ./fix-desktop-file.patch
+    # upstream probably forgot to commit the lockfile after a bump
+    ./fix-cargo-lock.patch
   ];
 
   npmRoot = "frontend";
@@ -61,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src patches;
     postPatch = "cd ${finalAttrs.npmRoot}";
-    hash = "sha256-HyQok7Cd1kfWKCtaeHAhvZgxSvaKCk32bdJoNKj//rA=";
+    hash = "sha256-y+mviHatwhdIGCOKir1nnG/0Zm8oSoLKW345tU9upls=";
   };
 
   cargoRoot = "frontend/src-tauri";
@@ -75,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       cargoRoot
       ;
-    hash = "sha256-t6TBUsfOadn3KNLxva6iajlhg21dFqxgH962e1bIRLI=";
+    hash = "sha256-Tx6twcyFupNOzuXbW8uUulMJFObyPg/i2U0QnvyhIRQ=";
   };
 
   mitmCache = gradle.fetchDeps {
@@ -85,29 +84,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  # we'll trigger it manually in postBuild
-  dontTauriBuild = true;
-
   env = {
     PUPPETEER_SKIP_DOWNLOAD = "1";
-    # taken from here https://github.com/Stirling-Tools/Stirling-PDF/blob/main/.github/workflows/tauri-build.yml#L346-L348
-    VITE_SUPABASE_PUBLISHABLE_DEFAULT_KEY = "sb_publishable_UHz2SVRF5mvdrPHWkRteyA_yNlZTkYb";
-    VITE_SAAS_SERVER_URL = "https://app.stirlingpdf.com";
-    VITE_SAAS_BACKEND_API_URL = "https://api.stirlingpdf.com";
+    DISABLE_ADDITIONAL_FEATURES = "true";
   };
 
-  # disable spotless because it tries to fetch files not in deps.json
-  # and also because it slows down the build process
   gradleFlags = [
-    "-x"
-    "spotlessApply"
-    "-DDISABLE_ADDITIONAL_FEATURES=true"
+    "-PnoSpotless" # disable spotless because it tries to fetch files not in deps.json and also because it slows down the build process
   ]
   ++ lib.optionals buildWithFrontend [ "-PbuildWithFrontend=true" ];
 
   doCheck = true;
 
   nativeBuildInputs = [
+    go-task
     gradle
     jre # one of the tests also require that the `java` command is available on the command line
     makeBinaryWrapper
@@ -133,14 +123,21 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  postBuild = lib.optionalString isDesktopVariant ''
+  dontUseGradleBuild = isDesktopVariant; # we'll use the buildPhase from cargo-tauri-hook for the desktop app
+
+  # prepare the resources before building the desktop app
+  preBuild = lib.optionals isDesktopVariant ''
+    MODE=desktop task frontend:prepare
+
+    # this simulates what the desktop:jlink:jar would do
+    gradle bootJar
     install -Dm644 ./app/core/build/libs/stirling-pdf-*.jar -t ./frontend/src-tauri/libs
-    mkdir -p ./frontend/src-tauri/runtime/
-    ln -s ${jre} ./frontend/src-tauri/runtime/jre
 
-    # Unset these, since tauriBuildHook would recursively call them
-    unset preBuild postBuild
-    tauriBuildHook
+    # creates as minimal jre via jlink
+    task desktop:jlink:runtime
+
+    substituteInPlace frontend/src-tauri/stirling-pdf.desktop \
+      --replace-fail 'MimeType=application/pdf;' 'MimeType=application/pdf;x-scheme-handler/stirlingpdf;'
   '';
 
   # we use the installPhase from cargo-tauri-hook when we're building the desktop variant
@@ -154,17 +151,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  # tauri installs the jre without preserving symlinks
-  # so we just symlink it again into the install location
-  # on darwin, we also create a wrapper for the binary inside the app bundle
-  postInstall = lib.optionalString isDesktopVariant ''
-    res_dir="$out/lib/Stirling-PDF/"
-    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-      res_dir="$out/Applications/Stirling-PDF.app/Contents/Resources"
-      makeWrapper "$out/Applications/Stirling-PDF.app/Contents/MacOS/stirling-pdf" "$out/bin/stirling-pdf"
-    ''}
-    rm -r "$res_dir/runtime/jre"
-    ln -s ${jre} "$res_dir/runtime/jre"
+  postInstall = lib.optionalString (isDesktopVariant && stdenv.hostPlatform.isDarwin) ''
+    makeWrapper "$out/Applications/Stirling-PDF.app/Contents/MacOS/stirling-pdf" "$out/bin/stirling-pdf"
   '';
 
   passthru = {
@@ -180,7 +168,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Stirling-Tools/Stirling-PDF";
     license = lib.licenses.mit;
     mainProgram = if isDesktopVariant then "stirling-pdf" else "Stirling-PDF";
-    maintainers = with lib.maintainers; [ tomasajt ];
+    maintainers = with lib.maintainers; [
+      tomasajt
+      staticdev
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
