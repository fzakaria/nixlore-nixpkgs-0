From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] grimmory: update to 3.5.0
Date: Wed, 05 Aug 2026 21:44:54 +0000
Message-ID: <549682.patch.e063b6756bcc@nixpkgs.nixlore.dev>
In-Reply-To: <549682@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682/commits/e063b6756bcc0fbb4aa6c8bbd84f3a54ba380d7d
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimmory/deps.json            | 1536 ++++++++---------
 pkgs/by-name/gr/grimmory/package.nix          |   39 +-
 .../gr/grimmory/patch-jacoco-version.patch    |   19 +
 3 files changed, 808 insertions(+), 786 deletions(-)
 create mode 100644 pkgs/by-name/gr/grimmory/patch-jacoco-version.patch

diff --git a/pkgs/by-name/gr/grimmory/deps.json b/pkgs/by-name/gr/grimmory/deps.json
index a9c63d46412d..bbcf695c3c18 100644
--- a/pkgs/by-name/gr/grimmory/deps.json
+++ b/pkgs/by-name/gr/grimmory/deps.json
@@ -2,9 +2,9 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://jitpack.io": {
-  "com/github/RouHim#jaudiotagger/2.0.23": {
-   "jar": "sha256-01MqkH3K1CeB1eOjbZ+C8GFN3SYqfBbmg+p7WujelBw=",
-   "pom": "sha256-9HEJkIE0G7lOa38WeiwcNl6t2eofgnKUedxmU8o3VM4="
+  "com/github/RouHim#jaudiotagger/2.0.27": {
+   "jar": "sha256-ENC7y5UG8pDekUfxqGrPNyNlZfZAsUZJf0/OHnPt56Q=",
+   "pom": "sha256-Vz17g3qSGJGrl+J03BWHS1nt72ZvFHq80U7QTovyixQ="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -22,13 +22,8 @@
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/github/ben-manes#gradle-versions-plugin/0.54.0": {
-   "jar": "sha256-GwK15/qy3AUq4vlHU+5tsezaQoE/dXGycpqURbROpdU=",
-   "module": "sha256-2WoCXAumonbmVKE4UxXPExZ9CN+2uQuwSQo5RTUvmsg=",
-   "pom": "sha256-WX6mffXE8mkYP1y+WZAa2cBuExeLVZHNII2bMwQZ2J8="
-  },
-  "com/github/ben-manes/versions#com.github.ben-manes.versions.gradle.plugin/0.54.0": {
-   "pom": "sha256-o07zaR8ZggeMe8ef2fuJojK3xzxFpYuBEVH+m/dgb+I="
+  "com/github/ben-manes/versions#com.github.ben-manes.versions.gradle.plugin/0.62.0": {
+   "pom": "sha256-t0fbTsk4FtkzeQ5PKFkON7EXZtvW/lergJ1ccsH9gbs="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
@@ -77,6 +72,11 @@
    "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
    "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
   },
+  "io/github/ben-manes#gradle-versions-plugin/0.62.0": {
+   "jar": "sha256-/Rn6BCgQ7/bNod/g9vO+6hmU6u2+U/guHckMCICtA1E=",
+   "module": "sha256-2LMYh/p59jr+8T7CENtLtP37bvvvt4m/dz2gxztbN3s=",
+   "pom": "sha256-Bptb9MyyPmLyR/Q81FE6i7MlVaO1tMXREs7zxHKldIE="
+  },
   "io/opentelemetry#opentelemetry-bom/1.49.0": {
    "module": "sha256-7YtwXA8nXz623UslqH6t+Wa7cEWeDbC6bVTU2Odqr5E=",
    "pom": "sha256-RPy6c5ErlQ0+yIEp444DwYG5dfW17nPXureGaks3bFA="
@@ -179,23 +179,23 @@
   "org/apache/httpcomponents#httpcomponents-parent/14": {
    "pom": "sha256-Xc62qyBqQZF5Jz8V0NK0cvlHK7t0fGyLfpbar3jMRSc="
   },
-  "org/apache/httpcomponents/client5#httpclient5-parent/5.6.1": {
-   "pom": "sha256-iwYOagVFpBhk+yYODDi1pYJhz5EdkSnnxuj2EFgR/UQ="
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.6.4": {
+   "pom": "sha256-BTBVl+ggj9/MgmkY252tNqQsex3cs2YAjC8Jde0tcZI="
   },
-  "org/apache/httpcomponents/client5#httpclient5/5.6.1": {
-   "jar": "sha256-Hj2ERMPCd3LkudQqeQ8GszRajs5P0W0AmB8vJGDh53I=",
-   "pom": "sha256-ZNprKVCwkMApt79AOlzQ2cRzBM6Xo8yQurkcYdDYbLw="
+  "org/apache/httpcomponents/client5#httpclient5/5.6.4": {
+   "jar": "sha256-ve9fiEEUXNdsTGBf8wG8hA7qDVKSMyt7iSqTMWwNjuE=",
+   "pom": "sha256-28CEQEONXopgAEGpth4knwx9nYa5mOcqmgOQC0xkqkQ="
   },
-  "org/apache/httpcomponents/core5#httpcore5-h2/5.4": {
-   "jar": "sha256-Lg9KzhXbLRYJwrBuymAS51gq/kqZrY0VBz9i3Y7bNGA=",
-   "pom": "sha256-GNM9GMNl0Oe/IlndT+uxN3dcBAhm9KQFcUNRuQNii6o="
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.4.3": {
+   "jar": "sha256-x9twJrji3qORMrBKYGn2Zx4oWDCbIKFG7Fx91u1zoLY=",
+   "pom": "sha256-BagbqwxpX/eaOB5KHfCm9YK6VWstjWC+hMTcipyfUCc="
   },
-  "org/apache/httpcomponents/core5#httpcore5-parent/5.4": {
-   "pom": "sha256-rjcqE/yM3kQTXmHtjdMLf6i30zy8QJQkZ6eUYz+6owY="
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.4.3": {
+   "pom": "sha256-KqDD9ps3nUm2lsxZePvhV3PsyQp7ORBteBDlVNBUd4s="
   },
-  "org/apache/httpcomponents/core5#httpcore5/5.4": {
-   "jar": "sha256-zsKYH6f1IO+2PweHwk8QryZ54x+fdcRIxN3kCjroEA0=",
-   "pom": "sha256-OfnURyO+7f3Yfh0CKp7PkHBRGz814taHyIaNIWS8cZU="
+  "org/apache/httpcomponents/core5#httpcore5/5.4.3": {
+   "jar": "sha256-GL+7q7R437Z/Ma6vQow4fzw99lRYLhMJ9wjuHzCGgwo=",
+   "pom": "sha256-pIPvmVmcxf4sYQWpHiqnrEbBw1e1Wb63bHBFMm3L09E="
   },
   "org/eclipse/angus#angus-activation-project/2.0.3": {
    "pom": "sha256-00lnOGg3iZZGKSpFGj7PHk79EmLCkbN9FeENPZDsK80="
@@ -308,32 +308,32 @@
    "jar": "sha256-xyVnbyVQyqP1eUPy0Q36x+FMOrs0pqnYmsfrvxveMmk=",
    "pom": "sha256-7LKAZJeJ3TDHbGSkyJGAWj1eMCa6wP3LHKRPmlGlCvw="
   },
-  "org/hibernate/models#hibernate-models/1.1.1": {
-   "jar": "sha256-fLZF8uvl/LY+IdJiWc72LZOhynfEAL2mmSySyxmCaok=",
-   "module": "sha256-AvswZAF3mMdQ3rCVidSRwVKiV4YABa2fPVGGDDwKR1E=",
-   "pom": "sha256-nPUl2KYUZbKRWAqgUepzRjfk/bohUTpjTGCKmr7htms="
+  "org/hibernate/models#hibernate-models/1.1.2": {
+   "jar": "sha256-1oPXDiWSsjxfL7w1ENLgh6ph8qw5mpCQuUGhpC0/Opg=",
+   "module": "sha256-apdONZuDSZJE4sUi/VlOknjOrVBa+JJ2bjoGQNyfjBc=",
+   "pom": "sha256-iovk2xcIj+/QC8j5HwbeRCuke6J2GrDFo6jZAMvTwYA="
   },
-  "org/hibernate/orm#hibernate-core/7.4.1.Final": {
-   "jar": "sha256-5L/n30I/NVXzIu77GrUfKN9DmERhDvdsNtkqhdSDAE4=",
-   "module": "sha256-l8HGVdq1lXSmtiC1yeloEBVSx6sFguHf81BVRdS8k6w=",
-   "pom": "sha256-8TAmIxp8caKPHMS3qw2eARxORazSsrQrGBhBUjgjEe4="
+  "org/hibernate/orm#hibernate-core/7.4.8.Final": {
+   "jar": "sha256-DM/Qrw4/tVIHcVx9JWXwJw7WtmXMb9Yftgj079gVHCQ=",
+   "module": "sha256-kRKUR8jkfOAHmKTBD0zdi/aPwLyVEpVGO7pEr4nd1sg=",
+   "pom": "sha256-Ddh2/74dNV5wNGprVjwB4uWLgvgOgMjXazADG3E4snA="
   },
-  "org/hibernate/orm#hibernate-gradle-plugin/7.4.1.Final": {
-   "jar": "sha256-jmHj7K90N/HlAC9aRYcFWRpKqUB0eZfMIIUHbQ1UNsE=",
-   "module": "sha256-O19kx7+hC0m/HMdQavZqZHPOmyuFJwEPJcvc/yN6QnA=",
-   "pom": "sha256-GgFvF2QNTZQ4tXC+iU4CResovf+ShgTCPxWXlO3oL98="
+  "org/hibernate/orm#hibernate-gradle-plugin/7.4.8.Final": {
+   "jar": "sha256-vdqzXbM4LzD3w+/Ndf4lpwqPiYC6EJahEtORgZf752M=",
+   "module": "sha256-ofBQgZWp21Az5VhlWfFHxPW8tjCAG2WlP7HuOk0dMI4=",
+   "pom": "sha256-GgyByJi++9HOJCKyXUSdyoTwsk2fkeBybnKuJTu6KIY="
   },
-  "org/hibernate/orm#hibernate-platform/7.4.1.Final": {
-   "module": "sha256-ry/qECl3kQu3KE2OtoQUT5gEDFa0+DABILfT9Nwx6oI=",
-   "pom": "sha256-uoXtViIDz2n3M0m9XqUz4Q5fjL6KK5bzRzwqdfWy8jI="
+  "org/hibernate/orm#hibernate-platform/7.4.8.Final": {
+   "module": "sha256-+s8RVgj6c9/WMgkBr1ylOPcrtKeUiwtFVGl217S8T7M=",
+   "pom": "sha256-J7bQFgCHtpwRUv9Vd4tVmYbYSDnHiXDLOVMnblCKNs8="
   },
-  "org/hibernate/orm#hibernate-reveng/7.4.1.Final": {
-   "jar": "sha256-cnNdAEvbIhnP6v54CRlFG1KzJSQcwdaPKV2A07EgIi0=",
-   "module": "sha256-RcHh2vJJUslrrgeR6iXNVEgS4YT1jcEOmyyXa/8TYTI=",
-   "pom": "sha256-ZbtWZaKG+hcFDUfAlenmQPKR9uMz9XqV5TsSpBkf4Ls="
+  "org/hibernate/orm#hibernate-reveng/7.4.8.Final": {
+   "jar": "sha256-XBEiAXYlOWFbfvhvjHBTzuLLELKDtwDbv7DJfNWpR/w=",
+   "module": "sha256-ZyYN3q10Fo/F7+pjsKmNtId3duV3koE40dMWkZe4wiY=",
+   "pom": "sha256-+O2q0YMrOZTKwqk+8Y15PYEiGPtd7VRwWlmcK/Tcuf0="
   },
-  "org/hibernate/orm#org.hibernate.orm.gradle.plugin/7.4.1.Final": {
-   "pom": "sha256-kq2qSG5a51rKWbkmxocRh4fT7HAeVd0b5g8dZBZuPco="
+  "org/hibernate/orm#org.hibernate.orm.gradle.plugin/7.4.8.Final": {
+   "pom": "sha256-5zP+5aylnZ40QMtlUByOLnaQ5xufU7RdG8kzL7idHu8="
   },
   "org/jboss#jboss-parent/42": {
    "pom": "sha256-5BJ27+NQkFTLpBl7PWNgxR3Ve8ZA3eSM832vqkWgnDs="
@@ -355,33 +355,29 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/kotlin#kotlin-bom/2.0.21": {
-   "pom": "sha256-1Ufg3iVCLZY+IsepRPO13pQ8akmClbUtv/49KJXNm+g="
+  "org/jetbrains/kotlin#kotlin-bom/2.4.10": {
+   "pom": "sha256-O6/jfBQqdSfxEHgjrWQ66y84kz2yBZR7n/IdXdMSjow="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/2.3.20": {
-   "jar": "sha256-40b6PD/0RR9fcHoxKIf9TIVV2kjMFfqdsrqTwz+J+BM=",
-   "pom": "sha256-iwC9L+srtVON85aVQXTZ3cDsVA00ElhjA1ObHpZVwzM="
+  "org/jetbrains/kotlin#kotlin-reflect/2.4.10": {
+   "jar": "sha256-JaGu90VNRlSOyq9RAhsOUuOBQaYu11rxJNoQm3MkxOU=",
+   "pom": "sha256-QljwIS9L1y4wR/farOOODeLr/z9+kj6DZDH9j1sZGJ0="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.0.21": {
-   "module": "sha256-b134r2M2AKa5z7D8x2SvPVEZ83Zndne5G2rugWsdMKs=",
-   "pom": "sha256-X0As+413MZW5ZwUBJMnom1+EsXJGThiUkpeJv1xMLyk="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.10": {
+   "module": "sha256-Xa9+3NbWMF0LASG+WXqdUElrq/0pkL32sI/XACWpTdE=",
+   "pom": "sha256-AG6dbnsq+nfK5w4W2Ak1yeaqv1r/WUOClXrgcV8tNoc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.3.20": {
-   "module": "sha256-fV4z3nFM3ddQeGQgmMvL7pfBg5jQNLd9MrSwdLlQOTk=",
-   "pom": "sha256-/Xtj7fb31urrwWoYVgu7koszQlYepcnR92kZiw/puYg="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.4.10": {
+   "jar": "sha256-56j+fKzzucg49rP8sm391B+ERVGjumf9P5WaDZ1cC+8=",
+   "pom": "sha256-kk1NXVO8CbyNA8JiMZ3QG3/YdtQfTP4wlvWFxC/2qkg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.0.21": {
-   "jar": "sha256-cS9IB2Dt7uSKhDaea+ifarUjdUCLsso74U72Y/cr7jE=",
-   "pom": "sha256-TXE+dTi5Kh15cX6nHPHQI1eoThFFDEbLkuMgee40224="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.4.10": {
+   "jar": "sha256-CDRrf0z7pAwRORYcnzC2gZn0Jc7PO2PeZ4OAY/NKBcc=",
+   "pom": "sha256-O0/XwE1zlcr+fh4d7oSSYb/gPGjQVFlBjLNWBXUM2ic="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.0.21": {
-   "jar": "sha256-FcjArLMRSDwGjRaXUBllR0tw39gKx5WA7KOgPPUeSh0=",
-   "pom": "sha256-MQ1tXGVBPjEQuUAr2AdfyuP0vlGdH9kHMTahj+cnvFc="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.3.20": {
-   "jar": "sha256-CuElBKUEDrrzdwOQhINCDRpWJN0dk/NXZl+Md8hIoB4=",
-   "module": "sha256-9Os0T8TR46KK4WwIbsPkL1I3O0ZtQwgYL7OG45LA76M=",
-   "pom": "sha256-yDwC2afi6VRzBJHDPC8dwDwnZi4ntWbsK0TS0Bhjm5g="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.10": {
+   "jar": "sha256-TsApO8N1FCOyA/HYSTJRxXxC5z62N3prhWDQl0/wpt8=",
+   "module": "sha256-HASpjxIAyHBdAV3wiXchFYnuy8h88cTG0oqSaC/oRG4=",
+   "pom": "sha256-n4HyXpa5GRUzkt7VO9MyFudmJJCc/QgKPtsnjUT8NPA="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -437,48 +433,48 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springframework#spring-core/7.0.8": {
-   "jar": "sha256-cmuipRMIM2RL3yZ6Vf8m4fUujcyaof+gaQTKnBRhnyU=",
-   "module": "sha256-sCo2kXn/4IRw8TB2POj5GPgK+nN6R9nmERBhI9cAG5Y=",
-   "pom": "sha256-rmipWfN4t/1SrvN50z04YZXXHwUrfPa3r7miQ6W9kLs="
+  "org/springframework#spring-core/7.0.9": {
+   "jar": "sha256-UZX0ciaZs5h42ZqDJUn+Zd8okLFZ0GO4j/8xscplrjY=",
+   "module": "sha256-W78KddrWKtgyvvTLkkjx82Wn4RwvEDUzJ/aU2pYnv+Y=",
+   "pom": "sha256-LnBrgsTfvzrSp6WRdoIVULq6SaSx95ETaELSJKt3V/8="
   },
-  "org/springframework/boot#org.springframework.boot.gradle.plugin/4.1.0": {
-   "pom": "sha256-XvSAql71Ybik0OM4/dWoH6uNFNQkIlga1K1AMWWwLSQ="
+  "org/springframework/boot#org.springframework.boot.gradle.plugin/4.1.1": {
+   "pom": "sha256-14AH3eP4MGPZcDHQdrJmZBQJophfzCieyIpxce2MhdI="
   },
-  "org/springframework/boot#spring-boot-buildpack-platform/4.1.0": {
-   "jar": "sha256-nA0CA7qjaKrPVEmTKjpBTzmRzS63vmY44zxP6UhKf2A=",
-   "module": "sha256-J7V3Dg2wnWxCM4FcuU6auN3rRWxVGZYCKTS0cXHQJxo=",
-   "pom": "sha256-0ZURtYQok07OMYcpVqxzd5/7xEkkkXQLjiI1QSdy6mA="
+  "org/springframework/boot#spring-boot-buildpack-platform/4.1.1": {
+   "jar": "sha256-cy4JkpZJLiS2CJRVPauDSdqE3C8CyEMirD5urbeWhTk=",
+   "module": "sha256-+8cRChuTfpEcr8fH4WC+u37B8qwTieZdhoWTzxZugCs=",
+   "pom": "sha256-kIymsWOdIiaCa+VGhLj/6Jp9p6Dh3uAKzpiqhpD7Dkg="
   },
-  "org/springframework/boot#spring-boot-gradle-plugin/4.1.0": {
-   "jar": "sha256-hh/YC/tUKFav/DmHiZ3U438bIifYE7V5rigjBeiQWqw=",
-   "module": "sha256-QUD02plY+WYHe9t9qVziDBx3rLcvBTxnBEm9hjTLZI0=",
-   "pom": "sha256-LRRs/OdruQ0tJ3ktqv9iSbC1b3oY894w/u5AkMKdFNw="
+  "org/springframework/boot#spring-boot-gradle-plugin/4.1.1": {
+   "jar": "sha256-Hpt6ObsMJPFchg9tREpataIH1Axi8Z1xz7lfyBnM8vI=",
+   "module": "sha256-weeTi7/48XI9iYKWBTwJN+F9eQAroI1F01uuQeeTzZk=",
+   "pom": "sha256-CaaPPQx64VibGXMKjX6LYaWf/ZP/2vBY6mgcXKpNOHE="
   },
-  "org/springframework/boot#spring-boot-loader-tools/4.1.0": {
-   "jar": "sha256-W91u+xPrIW5OCZ+D0WWwn/wzOOPyGoE1yR3YyolAoXo=",
-   "module": "sha256-k1OsLB6yVO03Plnj1TBm4F3unYh+cxNzIOu9Ik9ZFzQ=",
-   "pom": "sha256-q+QT0ekFo+J3ywz9rctmtQcynPpB2wqsbRYACn0kNpY="
+  "org/springframework/boot#spring-boot-loader-tools/4.1.1": {
+   "jar": "sha256-smkRl4x4X8uJSzmMWngeQJaCMJvwg7lYcIP90CvgapY=",
+   "module": "sha256-uy6uyJ4HEeMUeR+bcN9/nGti4fF8Uaq3IAIUB6IkZh8=",
+   "pom": "sha256-yGyIysCCRE7kcz1ULqYgj9xUV0tQ2Xvu2Zc+6BG9Fv4="
   },
   "org/tomlj#tomlj/1.0.0": {
    "jar": "sha256-Mml8dWeykhxHNnioILE/xkcAqoe7FFdu60jQ7VhHz9Q=",
    "pom": "sha256-rYGSAH9zRQxRyIAwXxTdIqxVFEm3IbWF/FEjFCLLCRM="
   },
-  "tools/jackson#jackson-base/3.1.4": {
-   "pom": "sha256-fZGrdBvITsjqRhIwgROkBPRd1xuRQzmF3SxMeErwVHk="
+  "tools/jackson#jackson-base/3.1.5": {
+   "pom": "sha256-AxN2LAxUr6+FtMD4YWWBTMvn1OcLPhOuNL0VF3COzrk="
   },
-  "tools/jackson#jackson-bom/3.1.4": {
-   "pom": "sha256-LDuEZyWVFPJJQewb1DhjxhKQRfZTrQamcAJaqEgekE4="
+  "tools/jackson#jackson-bom/3.1.5": {
+   "pom": "sha256-FP29y7amAjytv/qtyHjWbFz5T1HIFiuf/vwlfnQkEvQ="
   },
-  "tools/jackson/core#jackson-core/3.1.4": {
-   "jar": "sha256-O9oc1u/wqNR738rq58K9UxHWyO1JTvXz5RApu0Sqm98=",
-   "module": "sha256-t/NF4XpYsftSDAuQZyDzpMvBXRyYv6FDvArcO+C6p1k=",
-   "pom": "sha256-2GpjpOxPevlSwYut5dXMIPSHMD0GZbPtS8bABzxzRXE="
+  "tools/jackson/core#jackson-core/3.1.5": {
+   "jar": "sha256-lDG3+iZzu7YYwR2GX+FeEyIv0YKiFP+ZjLflav2PNdI=",
+   "module": "sha256-1L5h2egYzoZUy3b6k48FwvcWazK8o/k3p5nh6np/nSs=",
+   "pom": "sha256-0Fwfn0NoZjBtJrj0gs5JUH0qX14IFuOgfzUJa5+D4bo="
   },
-  "tools/jackson/core#jackson-databind/3.1.4": {
-   "jar": "sha256-FANL/fOStuvsG0u2wd4p1gTwqpclElmhnV8Zr4cZuyA=",
-   "module": "sha256-ZoAHTAVpGtIDrwTR75vofiBRIUuPBWTf2qyg169/qqA=",
-   "pom": "sha256-BXInoHzUStFT+ofbvYIqWJzAb19dIvuJIYkB1kuM7KQ="
+  "tools/jackson/core#jackson-databind/3.1.5": {
+   "jar": "sha256-OiM42Zb9MFZ5HfjTNfqbqKYqcG7UJF7PgbPlg9830Io=",
+   "module": "sha256-oC3NjCPkdisob+NIgeEHNiwiPfqLXeazI25j9Yc94BQ=",
+   "pom": "sha256-k26Jl7VJ3lYhJUPCq/npH7oJRr5RSvqVbXFMLcKeosg="
   }
  },
  "https://repo.maven.apache.org/maven2": {
@@ -486,19 +482,19 @@
    "jar": "sha256-9pwt46aVwRPRJayAU8kqaAo86dAuolhFCVzy1GJqdmM=",
    "pom": "sha256-WCLfSRg9+SK6Wa53Oi2Mzrhq4eIPQfGYcxMd0YJJT3o="
   },
-  "ch/qos/logback#logback-classic/1.5.34": {
-   "jar": "sha256-tl4FB2pcGq22WbT+S8X+4xyybNcDkCkusD5KeiTP8Q8=",
-   "pom": "sha256-ZjA96nM+qfLnDRt2h/NvlUrAO6xu4Ec5b3YPpOBZ9hE="
+  "ch/qos/logback#logback-classic/1.5.38": {
+   "jar": "sha256-r7Q5xh+ih8nhklUjsTuqsDYX5yRAajidSLYcLD5GtwA=",
+   "pom": "sha256-YzE/hDtmnGAlXmbyxSqcHTrzeHAJ2fOJFZ41ppG2OFc="
   },
-  "ch/qos/logback#logback-core/1.5.34": {
-   "jar": "sha256-Qu2iZMDGUMK+xZ5mFRqItwioZj3BtJ14ggLVPni4yq4=",
-   "pom": "sha256-UjCi823P4Z0xA1HHw3Lt9Xzf3nhSf6OaxF9ueqhgL5U="
+  "ch/qos/logback#logback-core/1.5.38": {
+   "jar": "sha256-qFWg/Jex0G9O+xw7ul69DrUI2LWOaOieS7wjqFE1yIM=",
+   "pom": "sha256-26FwfwJSAv40QFIWPDQZoPA9BWd3rFw0YXXlUjyTfWA="
   },
-  "ch/qos/logback#logback-parent/1.5.34": {
-   "pom": "sha256-207/wzzLxkWHPkeqZqg3vinJY/9+ZXFyjHPXL7zD3vc="
+  "ch/qos/logback#logback-parent/1.5.38": {
+   "pom": "sha256-K846YaZEmtuaByLhwMHjkVM4gLoCkW09+DIImZrqbGY="
   },
-  "com/azure#azure-sdk-bom/1.3.7": {
-   "pom": "sha256-pyjPQJxsykMebV5hslaKJStrrPvqYBeOYELKcexoEps="
+  "com/azure#azure-sdk-bom/1.3.8": {
+   "pom": "sha256-9h3iEW/eYMuJtjJYgMh2eoNxPf75HrDpDaWQKW7Q9dc="
   },
   "com/fasterxml#classmate/1.7.3": {
    "jar": "sha256-dfvaRUVvEj+24gKKYYlELY0HMLNXrc5MCm1+eJ9wZps=",
@@ -513,77 +509,73 @@
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
-  "com/fasterxml#oss-parent/76": {
-   "pom": "sha256-EJ5sUm6y29o6GyFwD+xL4t2rJABaufH4Cqk0WRodi+s="
-  },
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-base/2.21.4": {
-   "pom": "sha256-kenJXgztc1a/puKCl/LB4qza5nMGcT+pRapSRcDQ/vU="
+  "com/fasterxml/jackson#jackson-base/2.21.5": {
+   "pom": "sha256-T04r6gD/5XX17AVMB6T7w0wZVdhjXAGj6IATvyxx3v8="
   },
   "com/fasterxml/jackson#jackson-bom/2.19.1": {
    "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.2": {
-   "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.21.3": {
-   "pom": "sha256-BccqDyCuH9ec7X7SnP9y2yhC0WCXCn6gM06bX9BH1Zc="
-  },
   "com/fasterxml/jackson#jackson-bom/2.21.4": {
    "pom": "sha256-UqUOaWhqvUSJyWLbTBXzDuXMdzKEneYwGEXkZg2xoLc="
   },
+  "com/fasterxml/jackson#jackson-bom/2.21.5": {
+   "pom": "sha256-V/4i3sZZ3gZVNX+tBYLvfIsv5aiQam8f8by70eRVSEY="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.22.1": {
+   "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
+  },
   "com/fasterxml/jackson#jackson-parent/2.19.2": {
    "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
   },
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
+  "com/fasterxml/jackson#jackson-parent/2.22": {
+   "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
+  },
   "com/fasterxml/jackson/core#jackson-annotations/2.21": {
    "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.21.4": {
-   "jar": "sha256-S0CgY5byOfjeLaV0Ga3ebpTl7cGKIXHUceoF7u1OXC0=",
-   "module": "sha256-fH/dUsdwqHfiBgIa6WW0zisbK8I2YX+AhGe51lNWcrc=",
-   "pom": "sha256-50rI70rp1eUEq3+9pfYaOWRbej5mIkbV0JCpwLIuf98="
+  "com/fasterxml/jackson/core#jackson-core/2.21.5": {
+   "jar": "sha256-tktYdBYrUDoOWKj3dYJm6N2fkb9J46Wa4LX0dYmiMbc=",
+   "module": "sha256-3hE/RTHe9Q/rEr4E5wdKj3b18+8pDPiGuQCGpOJ0Uw8=",
+   "pom": "sha256-N2IPWbeJFti+VjAcczhNFdVFwOIXQxvG0Seo2IDfQH0="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.4": {
-   "jar": "sha256-OIjp5pq2b7rKrMmuoOn/vxU2gojkrKRosCTboRwJ+/k=",
-   "module": "sha256-mDoxWn3cUzCa6BhejCP9IbB54COq3vIoB6trA0tP6EE=",
-   "pom": "sha256-WMnIfD1G7I+1fYVfxnUYXgEUfzqaQVqSouRkpcArnOw="
+  "com/fasterxml/jackson/core#jackson-databind/2.21.5": {
+   "jar": "sha256-UHQYwPr9OLKyz7cEUhYw2mE6jkzIOBGVpvQYAXiD4sA=",
+   "module": "sha256-kg4qAhGjH1TS5+Tv/cWA0Cw0Eqb+/bYyqAVOYMR1g4E=",
+   "pom": "sha256-cu7sNq3UbNfRhf7YkmXNuXp/wFzzQTzipZRA7+GCOhI="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.4": {
-   "jar": "sha256-BV60wAirEvDLY+k6ZFRGPQMv3g/KhZQ9afjcdGlInks=",
-   "module": "sha256-lVROoBRJzehhPTyosMH+ia+adj9Yv+acOmEM2VXZr8w=",
-   "pom": "sha256-X4PC5uFqsLHsgGGkXsx/Uusq+0FEbxbTvG363xgl0e8="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.5": {
+   "jar": "sha256-wmFDrFUD/VRb1ekGP0WiSZvomXFVmHXkfMho75NZ0Qs=",
+   "module": "sha256-vt0uMLCLU+l7ZFxEgg6r4Lw0hdweEhzK8oRVNiobX7o=",
+   "pom": "sha256-pcVAEOZRk1PLU4rPBUcLfPIGkRNxYvgIAAK6jUodjhI="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.4": {
-   "pom": "sha256-arVMqPPI5kc2b8Z/LBT58LDorFC2Bl2EVvmzv/G6VmI="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.5": {
+   "pom": "sha256-S0Hyl4NxwA3DoZo8O5y1tIodakF/HHo/04OzPDMQeRE="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.4": {
-   "jar": "sha256-0axLmLcDBOVkSEI1if3l53WxAIiWQ60erWLMeBFjNoQ=",
-   "module": "sha256-QR9qF8XKEUt2LKE5Ernyj7p/Xhb026PrIWtDemHTDzA=",
-   "pom": "sha256-KsSN7+NQGgd6HZ3FUV3cOaZ5HKD1u0OYO6gUUkiBwow="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.5": {
+   "jar": "sha256-6UH5cY0WpklhTLBnEd4G2jRyKv/5zuC3cl/FMYY4MEw=",
+   "module": "sha256-sHkfYRkFFK8zZmAKR0DEmpI6w8fiPchZC9w11wwV5Kw=",
+   "pom": "sha256-jFvmbIvyBblO0PRTTZKlmG/oig/TrtEhJmVXMBAN/xo="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.4": {
-   "pom": "sha256-n/EdPH2m13P2DTrddB5fTvK4tnVg1/cppYhamWCXU/s="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.5": {
+   "pom": "sha256-OBg4tfHp+pnIJ1ar68DM0gvH2TdQEXzp0WxKdQ4eZsU="
   },
   "com/github/ben-manes/caffeine#caffeine/3.2.4": {
    "jar": "sha256-nZ0s/Wgf2Sct7T0nyZMNsS+J9zI0WXWqET68Iju/EiQ=",
    "module": "sha256-tfFqD2+QAKRqYrGDBrs4d3vR7PxYLEya0FySjUUbpAI=",
    "pom": "sha256-Yk7J/FOOGmGJZN+p+M+TRENWB8WORagYN456ZD1OCbM="
   },
-  "com/github/gotson/nightcompress#nightcompress/1.1.1": {
-   "jar": "sha256-Fn1wXIxtJ4uuW1SoyQSFoCuAW1ewE5zbd7ciJEuADcI=",
-   "module": "sha256-QQCDIBGe66KxlP3irSoEme3bq7uMMizPnl6P/LQ5pVc=",
-   "pom": "sha256-NXBoyMc83Zv10/P3w3KPQ9mjq97qCnx5FguxdVgjN9s="
-  },
-  "com/google/code/findbugs#jsr305/3.0.2": {
-   "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
-   "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
+  "com/github/junrar#junrar/8.1.1": {
+   "jar": "sha256-LenvkaF5tAE4wUgNFs7MY7zobeUHb1E2xFmK14/5IA4=",
+   "module": "sha256-8EHMIteze6KEEAExPzSpSs/2USi8tpJOWHw10rCHgSI=",
+   "pom": "sha256-XFQ0Rxwrf2qk79tp5cbP374xJRVcq/gV/klQhpUvlh8="
   },
   "com/google/errorprone#error_prone_annotations/2.49.0": {
    "jar": "sha256-OxAD5RuK5W/b18cQc+gdFoO5fmxN/1qRURZNWbdp0Tw=",
@@ -595,6 +587,9 @@
   "com/google/protobuf#protobuf-bom/4.34.2": {
    "pom": "sha256-YcIGQk6pLLAUivHhnpOCaRGONN+q6buR+5gbMHzmydw="
   },
+  "com/google/protobuf#protobuf-bom/4.35.1": {
+   "pom": "sha256-CO7Fa9FhG0DEcfS2FG0KZ7wVSzW1XgAU6HKg0rdDc9U="
+  },
   "com/h2database#h2/2.4.240": {
    "jar": "sha256-KbcOQnzBxAzcN2KDrbsMxihTBzeXu1/ldh+B/nPVfOA=",
    "pom": "sha256-J69LeAWFazFw1YfgoCyqyT1CH4dc/JSX2/X/1/Mkeko="
@@ -631,50 +626,50 @@
   "com/sun/istack#istack-commons/4.1.2": {
    "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
   },
-  "com/twelvemonkeys#twelvemonkeys/3.13.1": {
-   "pom": "sha256-MY7BaWEIe8rvIqNKm9IZSFShQGs9OQ2Cx0m91y4lyVg="
+  "com/twelvemonkeys#twelvemonkeys/3.15.0": {
+   "pom": "sha256-mFRpyxzzSgsyfMa9JUKV99Ibvwz+dQBRg+/PDGnXi9M="
   },
-  "com/twelvemonkeys/common#common-image/3.13.1": {
-   "jar": "sha256-xzjPU8Tv+gAwIDMwNI1zZ6YufSBV4UyS2E/VRpGeObI=",
-   "pom": "sha256-tyeSetxuzD1vdfSKMjm6c31jd3JMZm3QuUQQYCNOtSc="
+  "com/twelvemonkeys/common#common-image/3.15.0": {
+   "jar": "sha256-7E4+EQtVCYlXYdHdSXxYDgahCVRtCq5eW089oBNJayk=",
+   "pom": "sha256-+QKdbkpZ1poUpjOaHBZACsXVhbRlYwDvE0Oly6BUsdM="
   },
-  "com/twelvemonkeys/common#common-io/3.13.1": {
-   "jar": "sha256-aNzw+f4KQF5jzfJeP4A1X2b61JYUpHwTfDbOuUagncY=",
-   "pom": "sha256-Byby7FJOzv0F5Zftd7/aJkofh58VrVbUOECLwKu+gp0="
+  "com/twelvemonkeys/common#common-io/3.15.0": {
+   "jar": "sha256-iZTTy5XG68c/NyK5gYXtdnrXoVt6KZ++EnWaiohiwb0=",
+   "pom": "sha256-B8nYg6NApIZvjyq5G4gcR4EZ2WWhhOkjSS01763Ev0c="
   },
-  "com/twelvemonkeys/common#common-lang/3.13.1": {
-   "jar": "sha256-vKd/kVy1bz8jcpv2AkWBUuccfRRnqz2LmPqXfL1qooU=",
-   "pom": "sha256-5Bv56MQbFA6zVA7BPt99CT+A5TSyq7RVJdgrSyTB43Y="
+  "com/twelvemonkeys/common#common-lang/3.15.0": {
+   "jar": "sha256-E7DpVFN1BL3KK+CsLy0zdt0Oh5QfK/B8ah2fg3NJg6k=",
+   "pom": "sha256-znwz25tdyece//QL5t571AG9lxvH9ojtlqIb7vWTqrk="
   },
-  "com/twelvemonkeys/common#common/3.13.1": {
-   "pom": "sha256-f0f9iaYIU2FAQUVuhYQWUDEd8zSId4FJ9jeF3Pv7I+s="
+  "com/twelvemonkeys/common#common/3.15.0": {
+   "pom": "sha256-ZZs8RveKyQ3zBerwtLeMcTZ92iVWrMNY1R7pleD3Uz4="
   },
-  "com/twelvemonkeys/imageio#imageio-bmp/3.13.1": {
-   "jar": "sha256-WnK8/gIR/8OFBzVoq0+daVrwZ0qA588k5V5rR9JicH8=",
-   "pom": "sha256-pLQJY2PHSbyFM1qxBuwtlHcNd8KmxuFSePjPmdHqAw8="
+  "com/twelvemonkeys/imageio#imageio-bmp/3.15.0": {
+   "jar": "sha256-jWUSbcnhygllLYiXKfSA0J70znsJVdupUKsus94xTok=",
+   "pom": "sha256-oacMc1oro8Lyh4KT+r2YqwDY4o2xNSt09uve5lrPKoI="
   },
-  "com/twelvemonkeys/imageio#imageio-core/3.13.1": {
-   "jar": "sha256-ZiqqW4cT3Ii+7stlKw6D85T6jBtD/L4vuEfVXmNbzac=",
-   "pom": "sha256-T5O0KfMsk8xzjkEXsuXSuGu5EinBUw+krMh24WLi2YA="
+  "com/twelvemonkeys/imageio#imageio-core/3.15.0": {
+   "jar": "sha256-ESZmOyj8BomvTdx8xYk1CQM7Qsj4vzYdA75ym3byoEs=",
+   "pom": "sha256-jw/Rx8zpV5+5tsejnb0DrOVptD3mbWd3HhhB6ChEbho="
   },
-  "com/twelvemonkeys/imageio#imageio-jpeg/3.13.1": {
-   "jar": "sha256-C7A+xWF3njomrlMXZWCQ6bS663M07pn68rLt8MIz5hM=",
-   "pom": "sha256-UqMWPxijqr4ANlQEIBtWTIX9TeL763VY92npxzDqZtU="
+  "com/twelvemonkeys/imageio#imageio-jpeg/3.15.0": {
+   "jar": "sha256-6d+CMfeqZXvcv0UZqrK+gI76gv+MNsCdp21yt+rrn9M=",
+   "pom": "sha256-LvAJxudddNr+QCuQ+wUfaKqRU5eQAXBTB8E087KOiss="
   },
-  "com/twelvemonkeys/imageio#imageio-metadata/3.13.1": {
-   "jar": "sha256-gTypnwrCbz4us4xT2J9hbJ0VM6MfyAqPqCs4YFqEzCs=",
-   "pom": "sha256-HNgh++a8LyhGF8iLKQnoCfOCySp9COupiRBjWNYXbtg="
+  "com/twelvemonkeys/imageio#imageio-metadata/3.15.0": {
+   "jar": "sha256-XIaTkL32IAKx2tSwTi3+2fsRFrJCnn1tt14bkiIfMck=",
+   "pom": "sha256-oT6MiIqz9ly8Oiwav6p+y6uVBp5cU8tpoSG9t/gyaRA="
   },
-  "com/twelvemonkeys/imageio#imageio-tiff/3.13.1": {
-   "jar": "sha256-UqO4PprrpDwV+RwxpsLp+J1pi7IrIf97nOODKh7Ux0c=",
-   "pom": "sha256-JGNG0jd0rOvjGDl02hGUkQcl8+ZQPjJ2g4QWEEW+aP0="
+  "com/twelvemonkeys/imageio#imageio-tiff/3.15.0": {
+   "jar": "sha256-b8dae7JfTIVuWLyddHS9pWw4znC7yIo5lqTS26wOlPk=",
+   "pom": "sha256-kGTUC80k2YK9TBO0WSXcEarcPtwxk3zY0P+76EehZUI="
   },
-  "com/twelvemonkeys/imageio#imageio-webp/3.13.1": {
-   "jar": "sha256-KXYUGvV6J4L7fh0YuJbtN9P14jGTQv24vcxzEuQ7BMQ=",
-   "pom": "sha256-/gj7ncbeZkLXrSypz3fZcxvKel9ae+hGb+389/4wBKc="
+  "com/twelvemonkeys/imageio#imageio-webp/3.15.0": {
+   "jar": "sha256-ApiCM32p17gFXqIiOPdQGCpYGmI1R8g8JJPBeibgb70=",
+   "pom": "sha256-qVvfO15dnKssHAQle6ZM83KGZ7zDA9NzmJJrul/Ub30="
   },
-  "com/twelvemonkeys/imageio#imageio/3.13.1": {
-   "pom": "sha256-JgL9Vntyb7HiyLAM5dxI6AdP+0m9ckPxrSv2FBOYZM4="
+  "com/twelvemonkeys/imageio#imageio/3.15.0": {
+   "pom": "sha256-Mm5Hqir7u8fwn0YUuXfaz6w9JuNcJlpugsn3OsNIaJg="
   },
   "com/vaadin/external/google#android-json/0.0.20131108.vaadin1": {
    "jar": "sha256-37e64vQEz+C3K00jlEaYy3FrdmUXGBKgpND1kmwPrHk=",
@@ -702,99 +697,98 @@
   "io/grpc#grpc-bom/1.80.0": {
    "pom": "sha256-TSeZrEUt0sx+rCALuxbjenrHJxXXO/k0AABx9Fw0cEE="
   },
-  "io/grpc#grpc-bom/1.81.0": {
-   "pom": "sha256-f1HXvBXFyaFOI+W3MUKZzKcdMjuqba9rug/02A48Kyk="
-  },
-  "io/micrometer#micrometer-bom/1.16.4": {
-   "pom": "sha256-MzctnkRE2kislUebqJKUK21O/ftHKZNcPV11MjfJfck="
+  "io/grpc#grpc-bom/1.83.1": {
+   "pom": "sha256-WMwcDA5tw6ooprj2yMwcvb3EeEPPuigtB/aUwrGvT4s="
   },
   "io/micrometer#micrometer-bom/1.17.0": {
    "pom": "sha256-yTtbC2cbjfzSEfwlgISqgwv0d6aJzUdxyJROMBdfYSw="
   },
-  "io/micrometer#micrometer-commons/1.17.0": {
-   "jar": "sha256-A5Gdxx4kF+xLXCVMS6kkljyXLhJBkPc83LaO1Rxu7eY=",
-   "pom": "sha256-sB2uNdQ0sA6mL7w7XRdlSlpZ5ErND8P6tCY8ezIxPtE="
+  "io/micrometer#micrometer-bom/1.17.1": {
+   "pom": "sha256-/lzzlAPyQpb4mfAUslGWpnC9j2L/HIdheC1QwcTitMw="
+  },
+  "io/micrometer#micrometer-commons/1.17.1": {
+   "jar": "sha256-8s7m7wRucu7IEoR0x/WMYhcXO0WuNzww3gKJ8qVqsP0=",
+   "pom": "sha256-++n4NSiyd5vp2xofs35BaE3iSDWvZViq8l1zcj1B2l8="
   },
-  "io/micrometer#micrometer-core/1.17.0": {
-   "jar": "sha256-c1A+cBo3f6/q8ztxubiRCo14hMu6iKsnlxszs3U7Zao=",
-   "pom": "sha256-ImQlSg0/ucMnI5f4XSaq8GmTIbqm14hHPK9QoGcNGek="
+  "io/micrometer#micrometer-core/1.17.1": {
+   "jar": "sha256-nKR9+oMUCbQCU8jcmMF7nT4FDrveTRVDxVIdyiuVrVY=",
+   "pom": "sha256-9NnZUAOCAixW8/fvlHDrTt8qW5DgaiEhIRXkmk22Aq8="
   },
-  "io/micrometer#micrometer-jakarta9/1.17.0": {
-   "jar": "sha256-SunbyQcv6ow2aEp0Xg6US5VA/RUCff568KGG+N9DJyw=",
-   "pom": "sha256-0gziDEuoFIVj3uuskhFkMGRVPPXsR4Bcl8OAYy4RlyY="
+  "io/micrometer#micrometer-jakarta9/1.17.1": {
+   "jar": "sha256-N/uwqYupLhha5+vggE/mwTlL9/unVzsgT6b8OZjC4kY=",
+   "pom": "sha256-Rh8mw9tw54JOFAnoVEZvKT0hOpQx40LWJLu1QvDarik="
   },
-  "io/micrometer#micrometer-observation/1.17.0": {
-   "jar": "sha256-L8laMnV407KoHD/0DmRqSiHkawFTzLv5FpAUK/gNlmE=",
-   "pom": "sha256-grnBIxRYMq3dodXhYcvNmtljrfjXrrM8BrynE8MEuSA="
+  "io/micrometer#micrometer-observation/1.17.1": {
+   "jar": "sha256-6zTwzYSoeTk65cIRYPwGOFzNx082pNHjGxmfWaz9r3E=",
+   "pom": "sha256-r2Fn66088cLu9ZCl5WfVNCJFuKorDe2TygT//EZiJcw="
   },
   "io/micrometer#micrometer-tracing-bom/1.7.0": {
    "pom": "sha256-ogpJnNpCVKEjYx45NRuhFNP4a1/ewffz02qv7QnDQs0="
   },
+  "io/micrometer#micrometer-tracing-bom/1.7.1": {
+   "pom": "sha256-NP1WKO2pyC1BhC9bEefMWpUDy/RP5z9QzoTqubBQJCw="
+  },
   "io/netty#netty-bom/4.2.12.Final": {
    "pom": "sha256-Sx6sh5HJMaM9ni+4wINDJVLPh0adtBm30kNBeONPBww="
   },
-  "io/netty#netty-bom/4.2.13.Final": {
-   "pom": "sha256-Ua8kiRxINeMj5A2UFn+S5VdF50mA3VzogSX4xDvu7sQ="
-  },
   "io/netty#netty-bom/4.2.15.Final": {
    "pom": "sha256-58gySrJ2FALH0YkkAyDozH+IGKnRo70H2J+qYr5XAqI="
   },
-  "io/opentelemetry#opentelemetry-bom/1.55.0": {
-   "module": "sha256-J2SqhUlah4ETphyqnkR7UXB/t1k2wrWAkaP2T2li5QE=",
-   "pom": "sha256-lOb2mNGpfIJE827cZc8JBjbRI/fQCnFyQ21A9KkIGaw="
+  "io/netty#netty-bom/4.2.17.Final": {
+   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
   },
   "io/opentelemetry#opentelemetry-bom/1.62.0": {
    "module": "sha256-WZ+fFjLlgDOk3KJTVbez+FS8xcYBpLjtroitJZ+FrWk=",
    "pom": "sha256-2FT3moa+aCGEzx1/ch+nRIPccjSoQ0FyzPhDA2o0T5g="
   },
-  "io/projectreactor#reactor-bom/2025.0.4": {
-   "module": "sha256-2MirWYt8mqqRXnIoXeI7LMzD+QVdbca/TPaIdS7EMlI=",
-   "pom": "sha256-lglSINQsckFPfE9c1r26OuZdFhcdg48g0zZrFE7GsSA="
-  },
   "io/projectreactor#reactor-bom/2025.0.6": {
    "module": "sha256-m3e3DYNbuPP4/BMbtLgwEVXjXx75xT9YN3iwq62i54s=",
    "pom": "sha256-T6EXwfAYgB8QQkLQAp0RtaDp1Fk29d3bl+rzUKKV4+g="
   },
-  "io/projectreactor#reactor-core/3.8.6": {
-   "jar": "sha256-/8ZGsiVGXvzlXT6jUPG80dJ9SlbpEjI+MW3Y5tBL/xE=",
-   "module": "sha256-1YAzsfv6uI9D3ORDoilZi9crux7J/MEW7Pl2vTRtIeI=",
-   "pom": "sha256-Nn4EZRvvnmlpYTpKGKVNVHRe198CkaW9IuG5896NRuI="
+  "io/projectreactor#reactor-bom/2025.0.7": {
+   "module": "sha256-HNoqJFXqfQVoWtKMQ81CUfVDA1glLi0iNuXzr4oA5sQ=",
+   "pom": "sha256-ZNLk6g+gh8TMyf4Muj7+0T3L+IPPMtPzRKV4jbgZUzQ="
   },
-  "io/prometheus#client_java_parent/1.4.3": {
-   "pom": "sha256-g97t7BwPTOZ/khf3dJpwU/ym+q3O70AY4Rx38f/uqQ4="
+  "io/projectreactor#reactor-core/3.8.7": {
+   "jar": "sha256-ml8b/FrQQWpBD/Y76qJ5zDDC2jrpsRGmeMg8mSmKFVE=",
+   "module": "sha256-7kNMYmPvtbf4+NEC6GPPnnH5t2Hzb3TVe3EH7U7diXI=",
+   "pom": "sha256-VBZFtNGWfR7j21NgmEuv6aQzj7MpXjg92jrBNYSZ47o="
   },
   "io/prometheus#client_java_parent/1.5.1": {
    "pom": "sha256-ibt26d9oaBZHiorK1VQUBFdYPSXg/HPzA+lU4szO3aw="
   },
+  "io/prometheus#client_java_parent/1.7.0": {
+   "pom": "sha256-+sAPRXRDfzMguDpUZSaQQciMWIuWY+6FuKGkoA9wjsA="
+  },
   "io/prometheus#parent/0.16.0": {
    "pom": "sha256-citVEZCXsE1xFHnftg3VSye1kgoa63cCAnxEohX/xZY="
   },
-  "io/prometheus#prometheus-metrics-bom/1.4.3": {
-   "pom": "sha256-g0dtQUGHU+pN5Kt3zooO3HDWVDGBYmQVjCTpZb+fpkw="
-  },
   "io/prometheus#prometheus-metrics-bom/1.5.1": {
    "pom": "sha256-PrrQkkfynUsZZuexltyq/WEk08+fD4gtnjVtWd4+1zg="
   },
+  "io/prometheus#prometheus-metrics-bom/1.7.0": {
+   "pom": "sha256-cEAdFzOLS8g2irDphZJ5jYL/mxGJXVa5y5hyy4XheZQ="
+  },
   "io/prometheus#simpleclient_bom/0.16.0": {
    "pom": "sha256-r0QdMpXeEacONf6+s9kZui7RdVJ1MWMyW5VNU1lNVcM="
   },
   "io/rsocket#rsocket-bom/1.1.5": {
    "pom": "sha256-Ck4TdcyMFOz+MSIZQGgXmO+Ke4r26JaONj8VwO1HjD8="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.47": {
-   "jar": "sha256-mzCzGfHDGZPmEo0i4SZSvppohYnjDGeBnthOlbluf4g=",
-   "pom": "sha256-yDP6F7AXZgp/p2/Lp+GmHLBrs9B3GeepeEb0CRjYWF0="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.55": {
+   "jar": "sha256-1GRSGqwOmuLP6tnS9W6ejBEO9LFa2cBGQIoIekxYlSs=",
+   "pom": "sha256-7Ibay7Se+ltg7cRzcmxSAlLkfTLTiJF9wTH+9Fk3SUw="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.47": {
-   "jar": "sha256-5jt4weWwSeZnDKm7Q8PzXPNi7MCKxZp4OZSmpzKn1+s=",
-   "pom": "sha256-f+M3jWjP8wydRqTFmzXYp2H0yIkMziwmSLgDUc1BO1o="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.55": {
+   "jar": "sha256-PXJ4anEz2/hWndoZVJ4O8+DWjQHTtN0iGpbrGykmPV8=",
+   "pom": "sha256-xo4Tm1MZT0y/0B35qYtakbl0QUp6XkkLJvV0cOPI9g0="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.47": {
-   "jar": "sha256-FdEPT36sHgKo/5QLQwxjT8nf4INopU3/oyFswtyBGqI=",
-   "pom": "sha256-BqphK2Z1hOJ4BzxY0I8pxiasxAggvBXrPajxpEK+0IQ="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.55": {
+   "jar": "sha256-+DV31AkDAaSTQt1zcIrOdD6kb+OC6SKp6JI2jEXMao0=",
+   "pom": "sha256-18ormt8bxW/YVjjxD1xoXGjSZKwLOCH9Qyh4U3Qsjis="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.47": {
-   "pom": "sha256-UL3qH4opQXOIilE0IajxXHkoXGVqhSKdkcOrDs9INew="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.55": {
+   "pom": "sha256-6zNzJitnZsrHxghB8+f8lB4OQN4YcmlXBzy2z842MZo="
   },
   "io/zipkin/brave#brave-bom/6.3.1": {
    "pom": "sha256-oCazbb3O4sOt6dNa7x9kTZdHcGX6xUMz8jhn2wusbmc="
@@ -843,16 +837,16 @@
    "jar": "sha256-XkibbIdMQRngA/8UA9tSPuOolZ7EmfPeKedyRe/M8hY=",
    "pom": "sha256-WW9lSUZRt561ibL1eaVob6vNXLto8skowc82A0HWjBY="
   },
-  "net/bytebuddy#byte-buddy-agent/1.18.10": {
-   "jar": "sha256-nPo8ccjwe/tfTDxo23cVlA15KAHrqC00b8ND9718JAE=",
-   "pom": "sha256-e4crcOwWBh6ywOyWXa75Tr2d0cLtbLwBFcrbh//DIdw="
+  "net/bytebuddy#byte-buddy-agent/1.18.11": {
+   "jar": "sha256-eAs2AcNBUKufuCJnPEcvcinBBB6OKhL6z2pd6bp6LWQ=",
+   "pom": "sha256-k5YFEaWJS8ti2X+mcwXyAnTuzDnTP7OsYjyGzuCW5aM="
   },
-  "net/bytebuddy#byte-buddy-parent/1.18.10": {
-   "pom": "sha256-jAWWPJOikMbWVmmUOGVE1cfR9FZ6tAcOqQVSDh/ed7w="
+  "net/bytebuddy#byte-buddy-parent/1.18.11": {
+   "pom": "sha256-iV09BCqazrxby2Q5Rq9aWbyyA1RPOPQcZ71QIQEao+0="
   },
-  "net/bytebuddy#byte-buddy/1.18.10": {
-   "jar": "sha256-izH06oBq+qkAtnv/2EmHYNH2VGT0wup4zb2i8+YziYs=",
-   "pom": "sha256-IxyDtIjJZb5WWnT6D43SvHDP98uEfMl93VaypwCgz2I="
+  "net/bytebuddy#byte-buddy/1.18.11": {
+   "jar": "sha256-4y9FTCwfSsqYL57HZO2JLZpu7n6Kd/Q1y90YD2/9uCE=",
+   "pom": "sha256-+LhaSlC/bXJbYDFCmrCBENBUkXz7Za9NZoud23BpHQ0="
   },
   "net/minidev#accessors-smart/2.6.0": {
    "jar": "sha256-IiyfVHuyCpn8SGQDo5g1LRMG+2cbOKvX7KtkAd8XDmE=",
@@ -879,20 +873,14 @@
   "org/apache#apache/37": {
    "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
-  "org/apache#apache/38": {
-   "pom": "sha256-mwpfKN37S3UAo3AivugkXv3QRPuaPXn7gnVQkj7MxLU="
-  },
-  "org/apache/activemq#activemq-bom/6.1.8": {
-   "pom": "sha256-qUF6jlh2GhfWVwzZClBokbUfd03TKZ7IC4Uxr/TlMHw="
+  "org/apache#apache/39": {
+   "pom": "sha256-cXUu1MJDWh2Dhf4KTTMPOdBO/sifDRul0VmNOfc5ekQ="
   },
   "org/apache/activemq#activemq-bom/6.2.6": {
    "pom": "sha256-mm8KEXBWvVlvGI14rCNnJYPp1x2Xs4MX7Kq7M7deZeo="
   },
-  "org/apache/activemq#artemis-bom/2.43.0": {
-   "pom": "sha256-m4YiHIgY93JlMyHVWmZ58qu1jCADpC8RYQACNYXULm0="
-  },
-  "org/apache/activemq#artemis-project/2.43.0": {
-   "pom": "sha256-EdArnk4CrLdw4OShlsMiB/RwtAKR31hy1Ufdp5Do9QM="
+  "org/apache/activemq#activemq-bom/6.2.9": {
+   "pom": "sha256-WNYGZCcHbN8RKmgG0h1E1AVexGON5QzpDGTFISBgwMo="
   },
   "org/apache/artemis#artemis-bom/2.53.0": {
    "pom": "sha256-KzQL/F+iTTeEYtXDIGfKGmHjTG7MgvHvbKLZHDEN5fY="
@@ -900,9 +888,6 @@
   "org/apache/artemis#artemis-project/2.53.0": {
    "pom": "sha256-z0dbv0VWvzcdUfNqxgwownWudT2FdHAHbwT/J9xbmHU="
   },
-  "org/apache/cassandra#java-driver-bom/4.19.2": {
-   "pom": "sha256-Fd2aJawP2NxTD46JodjZCUFBAmPInO+uGq6r9zJSS18="
-  },
   "org/apache/cassandra#java-driver-bom/4.19.3": {
    "pom": "sha256-PCLWyGG1nC5E9/5yfGnZMWkcYWKlEpSvZG3yYjw+PvA="
   },
@@ -936,70 +921,70 @@
    "jar": "sha256-WNLaMPBYUSoef5FOOSQd7KTf9cJ6CFtO0vqp5yCAZ/Y=",
    "pom": "sha256-XlFoaHvO2uoqqFVrizL1r6CO/Lwx0RuUfIZ2mHvJ0jk="
   },
-  "org/apache/cxf#cxf-bom/4.0.11": {
-   "pom": "sha256-yrnN7ka9dZde4RgT0pTTR6UF1Zg1G870maj1/MCA/fk="
+  "org/apache/cxf#cxf-bom/4.2.3": {
+   "pom": "sha256-YSObJIwfqKFiWTF2LuU1SPc9d2VogyB8q09BsMIEts4="
   },
-  "org/apache/cxf#cxf/4.0.11": {
-   "pom": "sha256-TWZq950VxfY7j2g4KwMKrRZYNCu6/IdPBKOINi5Mfxs="
+  "org/apache/cxf#cxf/4.2.3": {
+   "pom": "sha256-WhRKS1PenW5hoA1bsWnvd3aWcu90QXcCxhFqX2Kq9+c="
   },
   "org/apache/groovy#groovy-bom/4.0.27": {
    "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
    "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
   },
-  "org/apache/groovy#groovy-bom/5.0.4": {
-   "module": "sha256-HslyzxmAv/g2b6bW0VPimiE7b2Vs6DHIZtKu0kZzcrQ=",
-   "pom": "sha256-9OFcmq8LR4OcfogcpOo/MFWk1Am/9CFx0C/IMRD9zts="
-  },
   "org/apache/groovy#groovy-bom/5.0.6": {
    "module": "sha256-WvAjs4vXBXsmj4en1c3XQnv4qOKVwzTKn5N8AbcsOdA=",
    "pom": "sha256-rV1LU+Fh5lN6/lfclqZgjLNols+3M8qpl+m+KNWatU4="
   },
-  "org/apache/logging/log4j#log4j-api/2.25.4": {
-   "jar": "sha256-xLZCp/BHJ1IV3hF+DjhH6yx3EdhKCqdDPns8CW2vNB0=",
-   "module": "sha256-vtG2eRoxTiT5fbBjv2vQXTp/12wUUNbHtF/bvXpPWP8=",
-   "pom": "sha256-lDpD2hQw2+tQGr0Ily8oPqifOx2/xCUuwwWVQ7Tga1U="
+  "org/apache/groovy#groovy-bom/5.0.8": {
+   "module": "sha256-Nlf1IHFV0WMPHE9QNG0/PgYRh1CmlLQt8QSVLvv6dyI=",
+   "pom": "sha256-gv1eOPthR/nPeYdpv5wAfNyjq4syq62qEQdh/JBngnM="
   },
-  "org/apache/logging/log4j#log4j-bom/2.25.3": {
-   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
+  "org/apache/logging/log4j#log4j-api/2.25.5": {
+   "jar": "sha256-ZHd/c+oLMQTATrgr773MwwpCWhnoOtBssvk6owNRGGM=",
+   "module": "sha256-9RcwmjqKIsZ6FieqHAt7DmHvZ6DwbGUF3m6Be0brby8=",
+   "pom": "sha256-A1s+YFfSZTXKx05TM0A6eXRg6+8LkxO4RIJhQO023mc="
   },
   "org/apache/logging/log4j#log4j-bom/2.25.4": {
    "pom": "sha256-cxPTOftjKoYQ4RQLMpD8JNY3Q7mqYl4qC9Wd7UCjrlQ="
   },
-  "org/apache/logging/log4j#log4j-bom/2.26.0": {
-   "pom": "sha256-1K8Y0C3O/GV/Wkl/M5wUuf3lVGhsfIHF+Acr4WXbdXg="
+  "org/apache/logging/log4j#log4j-bom/2.25.5": {
+   "pom": "sha256-W1ZIm0BcMFopGO6ppKwA/SYJPVU10efuL1ZKw1tLX6A="
   },
-  "org/apache/logging/log4j#log4j-to-slf4j/2.25.4": {
-   "jar": "sha256-17ePwKqqXoraOIsp1xiwqxh+USllvtCyWbtKspnxPbI=",
-   "module": "sha256-g5iFkez2alL4vYyBlzsMaI1aCER5J6eAZA6yZwApWfA=",
-   "pom": "sha256-tPPdJ8bmJiPdGiV0UvRLvUnhxhEMDHeFzeqtfbDhQ8M="
+  "org/apache/logging/log4j#log4j-bom/2.26.1": {
+   "pom": "sha256-RBWtGJ3QTbVJWKQ+I7N8w5eh7e6eiIIUuL1H++gZBy4="
   },
-  "org/apache/logging/log4j#log4j/2.25.4": {
-   "pom": "sha256-+K6JBKKONPoEw103QGGdroNjJAG6HjE7r9fM9aMADew="
+  "org/apache/logging/log4j#log4j-to-slf4j/2.25.5": {
+   "jar": "sha256-to6LRzQtvJs1ZEoU/i78C3vxjacDkQzQWtVQH/4Hu6E=",
+   "module": "sha256-ArCkWskUwfxgGgzGuB1avqn8da5W849rQb0g6Ul6wM8=",
+   "pom": "sha256-O68ktkgRv8Y0rfaLGHIWb0ppbQStSOOAp6fgqMmBjVo="
   },
-  "org/apache/pulsar#pulsar-bom/4.1.3": {
-   "pom": "sha256-7MraWhEnN/p0yuE9aB8eOiER3KGHC/5eSUlWBBaPomI="
+  "org/apache/logging/log4j#log4j/2.25.5": {
+   "pom": "sha256-APrsocYkuXc6cbD8/4+9GV5RAaR4KqsIXXSm+0aYgb0="
   },
   "org/apache/pulsar#pulsar-bom/4.2.2": {
    "pom": "sha256-AU4/kYIglgrJbzHbK0ZviattarcfM+duESIbcqP3C/0="
   },
-  "org/apache/tika#tika-core/3.3.1": {
-   "jar": "sha256-nyLNz55kjrMBUlyreL8yXs43DGXCDpYe+h1qvCaYX8A=",
-   "pom": "sha256-b8fZspK9s+HxAWGpxmDqVCLamhegKaYz/3NCNtREk7g="
+  "org/apache/pulsar#pulsar-bom/4.2.4": {
+   "pom": "sha256-+qWObBmeUuDrdit7ZoIhEK1Xbq+MrfbhTB+rEzz3DhA="
   },
-  "org/apache/tika#tika-parent/3.3.1": {
-   "pom": "sha256-83yZSqOFFJDktNhYFtGUe1N/YppY8LjApb+vQkZ7EAI="
+  "org/apache/tika#tika-core/4.0.0": {
+   "jar": "sha256-jxtj1A5Zj4Ii/irORVDq0C+5V27HDe7PeQDz5s14MBc=",
+   "pom": "sha256-IYFZLTgnknFEXGTkOmTFLG8Q4sxhixwUfVmrR3iIvAE="
   },
-  "org/apache/tomcat/embed#tomcat-embed-core/11.0.22": {
-   "jar": "sha256-eM1818EEtrhxQsGwvZAuHOAFsCRcPO+ooGdZFIlHIAs=",
-   "pom": "sha256-KsXhQj3U4fNu26P0ZUuvlLzTB3Od0sixyC5qNyBNx9E="
+  "org/apache/tika#tika-parent/4.0.0": {
+   "pom": "sha256-INmT58vD9RndG8R3lOOapgThoWCO1Y0CFzxB9g5TgEI="
   },
-  "org/apache/tomcat/embed#tomcat-embed-el/11.0.22": {
-   "jar": "sha256-GzTDO4WMFB3zbFAbTYCeaANsQGvKNnGob6yuKXkXx94=",
-   "pom": "sha256-ob0iovWNyPrauSwdTWc6VJCvvBcUUMPXN0f4UYv3mPM="
+  "org/apache/tomcat/embed#tomcat-embed-core/11.0.24": {
+   "jar": "sha256-57lm3KrIxf+k8Q5EAx6/W3HyEjVgwIrItxIAKGFa6gg=",
+   "pom": "sha256-sRNpocd2bWWaPK2d3jcX1r2BHFnemBknT5YOh2CNwe8="
   },
-  "org/apache/tomcat/embed#tomcat-embed-websocket/11.0.22": {
-   "jar": "sha256-IQ4MerGUp2zHKD3wvjZSdgkbBCNp2uEl+0d4KLpn6SI=",
-   "pom": "sha256-XRshY26Q3irkeD9T614uL00t4qVRe3i1rjiLSagbpBY="
+  "org/apache/tomcat/embed#tomcat-embed-el/11.0.24": {
+   "jar": "sha256-rQVG8S2s4AiqzOGLoTIiE3dgsxDKcZ4XPT4TAhua9sY=",
+   "pom": "sha256-wUTHwln9Q3tk79WdcY06pzXFX2E02A94+sDBs/j+czY="
+  },
+  "org/apache/tomcat/embed#tomcat-embed-websocket/11.0.24": {
+   "jar": "sha256-glFgEB8NpKEOGbVzDCri+Z+MLHpyEawFVicmxel6uR4=",
+   "pom": "sha256-hTgUdUsBV8GTJ/1K8qyIaJrbAgEUA/BqMDP4m79A31M="
   },
   "org/apiguardian#apiguardian-api/1.1.2": {
    "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
@@ -1024,6 +1009,25 @@
    "jar": "sha256-7lhWjqWUXc+YhVFQFlUYPcGE4j5FqOAT/f2QNhlOb3s=",
    "pom": "sha256-7IF1FsgxQaM/aV/49Nc8pt868mjDqzd+XO5+/8zKgUA="
   },
+  "org/bouncycastle#bc-jdk18on-bom/1.85.2": {
+   "module": "sha256-+zuVjOYSaDgdVXS/s0DEQJyug41/KoMPM1e4l0CTB44=",
+   "pom": "sha256-78yeRxsV8raI3q9tGrehGM3ZjBoA4ofmJaT2e9pJDF0="
+  },
+  "org/commonmark#commonmark-ext-gfm-strikethrough/0.30.0": {
+   "jar": "sha256-L+0gZK8xFMn9/iM/mYdoKvax2gc1IoeVIP24WTtlyZU=",
+   "pom": "sha256-mSR/DQ3T8VNVb+pd2jgnyhqIGM3EFkEXbFZJgGfjwnk="
+  },
+  "org/commonmark#commonmark-ext-gfm-tables/0.30.0": {
+   "jar": "sha256-Xii0jmb3aXvuTf60yPjwioSign2RtTu9m9VEXoLRS9o=",
+   "pom": "sha256-OPol+1hZzqOSYlxjZZ6Ds6c3MehC062zN4lCXgYn9Rg="
+  },
+  "org/commonmark#commonmark-parent/0.30.0": {
+   "pom": "sha256-KESGw6PrD0LgNSbz+Kzv8AavyEyQ12osIdHiv2li8HA="
+  },
+  "org/commonmark#commonmark/0.30.0": {
+   "jar": "sha256-CQ8KdYrC9PUaqG3/nf8P33QDZm0O/Sn1mIbcjoserFM=",
+   "pom": "sha256-z3VU3n8N7DnPnXs2Qt3v/2p14Iew0IGFFcSmNczywFo="
+  },
   "org/eclipse/angus#all/2.0.5": {
    "pom": "sha256-Yk3ST3oU8IDdCEbK5mINoRb+JUv+snBK0uDxldqNbag="
   },
@@ -1050,20 +1054,17 @@
   "org/eclipse/ee4j#project/2.0.4": {
    "pom": "sha256-XO/uYuq5SfLTEapN1boARkYmDF3j39fIsx4mIg01dPk="
   },
-  "org/eclipse/jetty#jetty-bom/11.0.26": {
-   "pom": "sha256-Iyqf1oLlxbyCwaRj70NMgGJA5i9cH5oWfArWnRXZ/WQ="
-  },
   "org/eclipse/jetty#jetty-bom/12.1.10": {
    "pom": "sha256-NyfZP2Kr2WENlr2YPw4yxPNEsUeao74dgGQa8/llikY="
   },
-  "org/eclipse/jetty#jetty-bom/12.1.7": {
-   "pom": "sha256-cbLfwlLVyGBtrkpBKEUfXBNHwibA9Kc7+BS7yVOqLIU="
+  "org/eclipse/jetty#jetty-bom/12.1.12": {
+   "pom": "sha256-IiSyUXxabbm9WRQdKPSUF5uJuxZ7Cu/aPA2f7Xza5MM="
   },
   "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.10": {
    "pom": "sha256-hU/Yvv7bCBamBtpZNUKejE5FKCIJKlvZ4pjkpmY+rZs="
   },
-  "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.7": {
-   "pom": "sha256-qm/97eqMRilMwMBd520VYOe8G8iHh1JwsmUOmJ/ho6s="
+  "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.12": {
+   "pom": "sha256-kzZveRLfPi8xSU3pOyGtjT6WvHxFP3cg9OXPzAsBsao="
   },
   "org/flywaydb#flyway-core/12.4.0": {
    "jar": "sha256-w/k98fPgydFGUq21rel0AfLt5QOFmsaTwq9cBuJ5d5k=",
@@ -1072,21 +1073,25 @@
   "org/flywaydb#flyway-mysql/12.4.0": {
    "pom": "sha256-WUXgBppvDsHVSgCEIXfgc7Trxf2XesaKmfzoMm8nF2U="
   },
-  "org/flywaydb#flyway-mysql/12.9.0": {
-   "jar": "sha256-l1LtPx8gxbOuDIx4iTF6co+pcQwrgjrb/p9d2AJ49WU=",
-   "pom": "sha256-PBeWTSwvbjGAWMNyUPKfi2kimeFU9+0on8ptLk/zQn8="
+  "org/flywaydb#flyway-mysql/13.6.0": {
+   "jar": "sha256-60nudNaaJFBTzZOfyVEbNzdCkWLXZXhr3dB3M/x6aaE=",
+   "pom": "sha256-n6qDRaqF51OFWVPdb8+41mf5FFQQe+bJrYivex5aPFU="
   },
   "org/flywaydb#flyway-parent/12.4.0": {
    "pom": "sha256-cHZ9gng+4U4KwLe+eKaOvZIwjJvr5cP4kl0k20rFQIg="
   },
-  "org/flywaydb#flyway-parent/12.9.0": {
-   "pom": "sha256-yTluMIVVO434k8w/kqAcyyXX5JJe5lOThC+Cpu1lUHw="
+  "org/flywaydb#flyway-parent/13.6.0": {
+   "pom": "sha256-joBHj8RZP+YPcl7euGOAb5/xcI8mOd8xVRmYX7AjRvg="
   },
   "org/freemarker#freemarker/2.3.34": {
-   "jar": "sha256-mp+5HNZBmSMuscqXZhSKXTDviUS+X6wFEBj5bHDI9qM=",
    "module": "sha256-bko6b8p1bAuE8ZuFY/ajRx82BIXHVx2PryVAYYjYejw=",
    "pom": "sha256-Dtnqkx4hGSojzbMKH/8wWuZ7bOTZMVsiuF5/r1JeWFs="
   },
+  "org/freemarker#freemarker/2.3.35": {
+   "jar": "sha256-D6yH3d148SIxOejviOgZx/SDwKODXN9Zgq1eRXbR2JY=",
+   "module": "sha256-uv5stO4NNHrX+EoIyai39Ces+0r6d2yk+Akl5jLn9JE=",
+   "pom": "sha256-9v34gyNIF3mHkOzZJPwNBcDD4gFRyf28cBlKXcG/NjY="
+  },
   "org/glassfish/jaxb#jaxb-bom-ext/4.0.9": {
    "pom": "sha256-8bl82lzgJEeipa5UjKBWLAmnG5EIPAKiYNvyNqxmNJA="
   },
@@ -1117,18 +1122,10 @@
   "org/glassfish/jersey#jersey-bom/4.0.2": {
    "pom": "sha256-EjPg0OV9fSCzEd5GNk9hF4LQlqMkpPtKzEDFUVehguc="
   },
-  "org/grimmory#epub4j-core/1.4.0": {
-   "jar": "sha256-QvpCH1P3LM/Vu+9pWL7ycV0pV5hETRuH9wr67C+FzHE=",
-   "module": "sha256-V74Em3d/xhmNKnja8gHbOeKV09G7DLvnuMUYrNYonIU=",
-   "pom": "sha256-EjmyjUZdaaIROO1xI4sFA326dWEQRln06rDUoGd7aV8="
-  },
-  "org/grimmory#epub4j-native/1.4.0": {
-   "jar": "sha256-em1WggouwxxOTKX51CXsIYC53QFRw1nzx4BFedX7OUo=",
-   "module": "sha256-r1NCd8NtZW/QnLgvFG2SS5KNnmpsrggJbJ0Wr5RWPFA=",
-   "pom": "sha256-sXJRvamyEHYDtzn3QHNIPPaeZnFMjAW05O54NFFlp6Q="
-  },
-  "org/grimmory#epub4j-native/1.4.0/linux-x86_64": {
-   "jar": "sha256-rO7106fa/hz0KKEteyyBCMITKh0ajRuBhkZORcLyDio="
+  "org/grimmory#epub4j-core/2.1.0": {
+   "jar": "sha256-IKxYhszv2mt6BPYiKxuL0a3aTNerKQnqw8IzoTnptNI=",
+   "module": "sha256-aU5LvZN4u8aovOui6zJoU+Wm3z6/m7iZTFfl5dHk2Q0=",
+   "pom": "sha256-vlazWchC0bK0fUIAN5DY6CYR2QK3ORQTQUP2Xqj9Pb4="
   },
   "org/grimmory#pdfium4j/1.2.0": {
    "jar": "sha256-35+Rv4Kck0GC0hYRqDUeDK7fb/DUGo+98G1gMFU+nQ8=",
@@ -1148,50 +1145,56 @@
    "pom": "sha256-JiM0ZTf3BvIgWbkRcgnLBoGwJBFFs1x10sXj7EGCZ2Y="
   },
   "org/hibernate/models#hibernate-models/1.1.1": {
-   "jar": "sha256-fLZF8uvl/LY+IdJiWc72LZOhynfEAL2mmSySyxmCaok=",
    "module": "sha256-AvswZAF3mMdQ3rCVidSRwVKiV4YABa2fPVGGDDwKR1E=",
    "pom": "sha256-nPUl2KYUZbKRWAqgUepzRjfk/bohUTpjTGCKmr7htms="
   },
-  "org/hibernate/orm#hibernate-core/7.4.1.Final": {
-   "jar": "sha256-5L/n30I/NVXzIu77GrUfKN9DmERhDvdsNtkqhdSDAE4=",
-   "module": "sha256-l8HGVdq1lXSmtiC1yeloEBVSx6sFguHf81BVRdS8k6w=",
-   "pom": "sha256-8TAmIxp8caKPHMS3qw2eARxORazSsrQrGBhBUjgjEe4="
+  "org/hibernate/models#hibernate-models/1.1.2": {
+   "jar": "sha256-1oPXDiWSsjxfL7w1ENLgh6ph8qw5mpCQuUGhpC0/Opg=",
+   "module": "sha256-apdONZuDSZJE4sUi/VlOknjOrVBa+JJ2bjoGQNyfjBc=",
+   "pom": "sha256-iovk2xcIj+/QC8j5HwbeRCuke6J2GrDFo6jZAMvTwYA="
+  },
+  "org/hibernate/orm#hibernate-core/7.4.5.Final": {
+   "module": "sha256-OQPN+AKfCJ+iTj3mhlSnrUHeDpA30hevzYsrcv84nNc=",
+   "pom": "sha256-mFm0pTEmEYhA6ggBSgUnpcEFCF4L/+AF4CJMFPuWiEk="
+  },
+  "org/hibernate/orm#hibernate-core/7.4.8.Final": {
+   "jar": "sha256-DM/Qrw4/tVIHcVx9JWXwJw7WtmXMb9Yftgj079gVHCQ=",
+   "module": "sha256-kRKUR8jkfOAHmKTBD0zdi/aPwLyVEpVGO7pEr4nd1sg=",
+   "pom": "sha256-Ddh2/74dNV5wNGprVjwB4uWLgvgOgMjXazADG3E4snA="
   },
-  "org/hibernate/orm#hibernate-platform/7.4.1.Final": {
-   "module": "sha256-ry/qECl3kQu3KE2OtoQUT5gEDFa0+DABILfT9Nwx6oI=",
-   "pom": "sha256-uoXtViIDz2n3M0m9XqUz4Q5fjL6KK5bzRzwqdfWy8jI="
+  "org/hibernate/orm#hibernate-platform/7.4.5.Final": {
+   "module": "sha256-+8Fd6Y6ZjdPrBD8aDqvik3ZH1kzjd867C1T2klCIgNw=",
+   "pom": "sha256-gbw+gp6ykSQ2cb8QKuYVCJjn5b3cCp4g5YBD3feXL2c="
   },
-  "org/hibernate/validator#hibernate-validator/9.1.0.Final": {
-   "jar": "sha256-Teogx4DRLorW4f59aVRgr3T4Zo3561iRCZGRkZRBIYg=",
-   "pom": "sha256-1XS291wE5USxv3YAcMLvuDnfufY0SNN19Z/dB+QM4JQ="
+  "org/hibernate/orm#hibernate-platform/7.4.8.Final": {
+   "module": "sha256-+s8RVgj6c9/WMgkBr1ylOPcrtKeUiwtFVGl217S8T7M=",
+   "pom": "sha256-J7bQFgCHtpwRUv9Vd4tVmYbYSDnHiXDLOVMnblCKNs8="
   },
-  "org/infinispan#infinispan-bom/15.2.6.Final": {
-   "pom": "sha256-u5OCufYvaxwsp5SsAO/N9r9Jgimo1jJg/li5dezIuG4="
+  "org/hibernate/validator#hibernate-validator/9.1.3.Final": {
+   "jar": "sha256-BJfrviP6/kGAt0vQuWpn7uhVZVLezE08Egwdxzeitfs=",
+   "pom": "sha256-+yv5mWZPPaCrSRH+s8rVAPG3MPlKaGGFC7i/c/fTtF0="
   },
   "org/infinispan#infinispan-bom/16.1.4": {
    "pom": "sha256-rqveBOymbhrDD53zzDbJsHolo3xSBDszQY4nTOWiNhY="
   },
-  "org/infinispan#infinispan-build-configuration-parent/15.2.6.Final": {
-   "pom": "sha256-Om9mkHTwu24ztx17FOLxh3jFB0X2QNcCfQOA1smMSQs="
+  "org/jacoco#org.jacoco.agent/0.8.15": {
+   "jar": "sha256-gWB62qWwOmh6BASd7msH6WZXCMPm97BiaJLKllm+WHw=",
+   "pom": "sha256-R+sksVd+Rzy7pjQ5m8Vv57NmsYQBv5EdDYdx9W8iiWY="
   },
-  "org/jacoco#org.jacoco.agent/0.8.14": {
-   "jar": "sha256-IL6YUzhb38ZaWSlkNBLQkkPRRRQwS4m6I6JlFYzIeSs=",
-   "pom": "sha256-lD537VzLma7rP+VkP+paY29vgo45WPhgX0Jt3Jr6uMk="
+  "org/jacoco#org.jacoco.ant/0.8.15": {
+   "jar": "sha256-VPtq+XyVNS197rSRE9etY/GQ6qjMmujgaP2y8qbeAJ4=",
+   "pom": "sha256-ltFoij6HI1Od426us/B4nsBZFFhdaerg9FPCkktVmgo="
   },
-  "org/jacoco#org.jacoco.ant/0.8.14": {
-   "jar": "sha256-n/9olU1d46rSv4OOr4hu1n0sIqLWxvCVVIut6MRcrq4=",
-   "pom": "sha256-L8jktUIWP+7zRetZ6Ji8697hb2XfQDAwMtkgYkJ7FaU="
+  "org/jacoco#org.jacoco.build/0.8.15": {
+   "pom": "sha256-OiyJ+AwqucrxtAOmLaS8vZCe5S6lN0c5EmelzclowSM="
   },
-  "org/jacoco#org.jacoco.build/0.8.14": {
-   "pom": "sha256-h9BZs1hJ35d3kUj9flL2Px/NA6Tn5kwqYabJzOYajec="
+  "org/jacoco#org.jacoco.core/0.8.15": {
+   "jar": "sha256-reHg/bTNgNhTe1fG7bcKE2DEf9xRjCDGUxRRdHm8TQ0=",
+   "pom": "sha256-eyg7Nbsr2juCe02onOlo0lfR2Y3YWU18jLWy9tjNmxU="
   },
-  "org/jacoco#org.jacoco.core/0.8.14": {
-   "jar": "sha256-KKu/DupaCOTyQJfy+6xmPKF8NBwlw6BNkNbNMllDyZU=",
-   "pom": "sha256-e3W64sF3mvVENpgzr+HWj1o5VekdFmyxnf+IZTSxrWw="
-  },
-  "org/jacoco#org.jacoco.report/0.8.14": {
-   "jar": "sha256-o+ICYGCri41cZQcGQGI0u0wDPf1Tdq/rixZm6O0nxFM=",
-   "pom": "sha256-4uvyxYD4avp/dfQ6KBCd2JTEJGOSi8mRF3fjUnUQjlg="
+  "org/jacoco#org.jacoco.report/0.8.15": {
+   "jar": "sha256-ZqeeNu3Heh6/ZonnapduEqtPGvUVy9CVVYQPundXFPQ=",
+   "pom": "sha256-oeqQHKBFR/HcJOdd3hBLOnFx/50MK49DsxU74JrDwIo="
   },
   "org/jboss#jboss-parent/52": {
    "pom": "sha256-BhW0KeOiGg1r2SXQnt4pN4kgNCcrTNBLuathfVfnK0I="
@@ -1204,9 +1207,6 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/kotlin#kotlin-bom/2.2.21": {
-   "pom": "sha256-qtACdiJ5Q3MlciPxPZHFon2pizGcArlFut4FVG4W/zI="
-  },
   "org/jetbrains/kotlin#kotlin-bom/2.3.21": {
    "pom": "sha256-lQcEutBMUUNlbPyh0sV08l/K2crDOQWrIqV+n997/Yg="
   },
@@ -1221,30 +1221,27 @@
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.11.0": {
    "pom": "sha256-O+IhttqG3NpRysbEskBLielasJzI0GoFaJvi7zZzXew="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.9.0": {
-   "pom": "sha256-bX/zZcDvHNN2+1SxoWyAoh7Vj+tGwz80ULbPIuKxNT0="
-  },
   "org/jmolecules#jmolecules-bom/2025.0.2": {
    "pom": "sha256-19pW5hKtkYCw5/uv75E+mZaUIYMykkdbzCTZt79K2HI="
   },
-  "org/jooq#jooq-bom/3.19.31": {
-   "pom": "sha256-6D1z3h5xwvBQ0Q/cK6WX+NpP1TaaaA7kaB7w1xl55GU="
-  },
   "org/jooq#jooq-bom/3.21.5": {
    "pom": "sha256-/QjFLQSNRnhKBP7EUEG2dNYGosZFhm0QlYySh7a9pkE="
   },
+  "org/jooq#jooq-bom/3.21.7": {
+   "pom": "sha256-vr3/1+8hQ/VWLBgoeGimyNFW6nGjmhoLI9nfzRVAl+o="
+  },
   "org/json#json/20250517": {
    "jar": "sha256-PqYbKgbjHt8ckRNP6RBrDrsWYovhafPbdbx6Kwa0V5Y=",
    "pom": "sha256-caH7hqKwVTejz8HIfbQtA279u/x+nDSbY10hrB+odqc="
   },
-  "org/jsoup#jsoup/1.22.2": {
-   "jar": "sha256-WWeFmW08bfFvVEwjLRCpodiHg7KkdAz1JRy2FvK+cE0=",
-   "pom": "sha256-VPq5kKDvVilwiMJSIT+oM5T6/O+lFgWQRMCeOo4F5VI="
+  "org/jsoup#jsoup/1.23.2": {
+   "jar": "sha256-6djIVoVmgEJ/CW0VbwKkFCiZhckwmY/LUZzlvjm0IAM=",
+   "pom": "sha256-P/KL6v1ITpw0XgdJ1pfSqjHyms5UtdTaToN15tj+GAI="
   },
-  "org/jspecify#jspecify/1.0.0": {
-   "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
-   "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
-   "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
+  "org/jspecify#jspecify/1.0.1": {
+   "jar": "sha256-Bw118mH+TFuCAlCDZnFffy1GYPiMjvfm01deSMloO2Y=",
+   "module": "sha256-aDXWrHYqmchebDumyUK+LGmXquyY8H3t/pkX2uIr2pY=",
+   "pom": "sha256-VbOL8aex2OpRjPL0866aqiNuYbvwtr0x/7SXU6BZ3V4="
   },
   "org/junit#junit-bom/5.13.1": {
    "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
@@ -1266,10 +1263,6 @@
    "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
    "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
   },
-  "org/junit#junit-bom/5.14.3": {
-   "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
-   "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
-  },
   "org/junit#junit-bom/5.7.0": {
    "module": "sha256-Jd5FSzrdZ2VNZpG1PedZO1ApZ7X/VJVHsQTXlh8aUr0=",
    "pom": "sha256-NfsV+NC+4rWQCiKDJ2I2ZVL5o0nFbO1guhI85Hc4/wA="
@@ -1278,6 +1271,10 @@
    "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
    "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
   },
+  "org/junit#junit-bom/6.1.3": {
+   "module": "sha256-n11X2tz6B/ezjvz7IrBS7OGIkiod92tamORKHfencBs=",
+   "pom": "sha256-qQAAQ2EKPpDIUud5prGo63JKnzEs9ffd1XhisBDGXcg="
+  },
   "org/junit/jupiter#junit-jupiter-api/6.0.3": {
    "jar": "sha256-1lXX5vDHrgfxCi87uq67bTDpsmIEoGitnps5UKooeSw=",
    "module": "sha256-6k1/evmsFrsuF34miQeJb6PG+a5QcmBNRoLXrv/inKg=",
@@ -1324,19 +1321,13 @@
    "jar": "sha256-ALUkZ/MdSC+Gc7C3Qwb0vgowXNzjHlh7wbPXv3efHb8=",
    "pom": "sha256-TT7Zmj7mjCrxJtC4RApXWlUk75wp6UKRak4BACIRQYg="
   },
-  "org/mariadb/jdbc#mariadb-java-client/3.5.8": {
-   "pom": "sha256-sClyzMbgkqqcWZFXiXOuFl4i3oeMry+5adGrYf1nISg="
-  },
-  "org/mariadb/jdbc#mariadb-java-client/3.5.9": {
-   "jar": "sha256-EeO7W7+O8OgGrk1sXVAz/t9yYsx3fwGQveii88jmvY0=",
-   "pom": "sha256-kzVlbY8h7tfDpysfJlp1ig1hdQVzymZS0aDdu9rkvY4="
+  "org/mariadb/jdbc#mariadb-java-client/3.5.10": {
+   "jar": "sha256-kZuMHHcdnuNGWBFGLyQslUOrQB4UDGSYjdvx2KvLGLI=",
+   "pom": "sha256-ND91vpaRgutXf3cwyiZW2be4zILWHRnq1jqyMBp0F/I="
   },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
-  "org/mockito#mockito-bom/5.20.0": {
-   "pom": "sha256-YmvA9584nSxBVD0W2NnbC1OtCEjMN6bgtM53Gk/gvEk="
-  },
   "org/mockito#mockito-bom/5.23.0": {
    "pom": "sha256-Cvlh4F29XWlMpZx8mfNyRlJ/5QDpkpPeZb4zMEOP0ZU="
   },
@@ -1348,21 +1339,15 @@
    "jar": "sha256-ZZOFJv3DEbs6HAAV6xyKC+gVFaqZjyK59OkvG2aOT2M=",
    "pom": "sha256-tm0N+BqrLtL6U8mQ6pDC8fkVAxvIXkGGAt5M+40q1+g="
   },
-  "org/mongodb#mongodb-driver-bom/5.6.4": {
-   "pom": "sha256-1c92liX+WdxT9biqOwTnR33SfZFN/pc59ToB7vM1BKo="
-  },
   "org/mongodb#mongodb-driver-bom/5.8.0": {
    "pom": "sha256-eXyVZmbLk8tf308DfysjUtqJIEGpHSoZN0qg873xBTQ="
   },
-  "org/neo4j/bolt#neo4j-bolt-connection-bom/10.1.1": {
-   "pom": "sha256-mtbY3RtF9CJVqKNBrylVrpMpF3uNfL9c3cNCwDOdpVA="
+  "org/mongodb#mongodb-driver-bom/5.8.1": {
+   "pom": "sha256-SJJt3+szrVekrm4DghYA5p3I5HDpXlPtjOmyCi3zms4="
   },
   "org/neo4j/bolt#neo4j-bolt-connection-bom/11.0.2": {
    "pom": "sha256-qix+/ZrBKFvNeormPYgil1z/HYBHAWWBsNg7jlpqUgA="
   },
-  "org/neo4j/driver#neo4j-java-driver-bom/6.0.3": {
-   "pom": "sha256-BzvNiIjefK0mqHGpJfDGLbrIySuLDb2EWh6coHHw4z4="
-  },
   "org/neo4j/driver#neo4j-java-driver-bom/6.1.0": {
    "pom": "sha256-ULIQ0HUgeFp80d7VC9lHlEVBKS/6adxbar1ghOCMI5k="
   },
@@ -1397,17 +1382,26 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm-bom/9.9": {
-   "pom": "sha256-D6JzNvp7YpI8qb3GlSbr5xKjv7H37ov3bEoLP4XxnWI="
+  "org/ow2/asm#asm-bom/9.10.1": {
+   "pom": "sha256-cJRy1pz3hdS2ee7g5uBXXUsQRHbd81Jl7xEX5zwSnNQ="
+  },
+  "org/ow2/asm#asm-commons/9.10.1": {
+   "pom": "sha256-zrLEPzonPbiK+GUtie1jEvPpGhoeD/xveCMWknjPeVw="
   },
   "org/ow2/asm#asm-commons/9.9": {
    "jar": "sha256-2y9vJhULvnwSZga0oRUYNrzCKh4FpCOzWFaYvs6ZX/g=",
    "pom": "sha256-GKXT7xN351RLPKMhDyYTlrmH9gEO9ZHThyra5jEZ7kM="
   },
+  "org/ow2/asm#asm-tree/9.10.1": {
+   "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
+  },
   "org/ow2/asm#asm-tree/9.9": {
    "jar": "sha256-QhePN3XJxj+eXhRGdH0ptOyk2RvW515cQ8+jcqR9OMY=",
    "pom": "sha256-0BeI7Y5ujiSsr2y0p73MJzNBYlL6oAIylZ4+Lp3xv0Q="
   },
+  "org/ow2/asm#asm/9.10.1": {
+   "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
+  },
   "org/ow2/asm#asm/9.7.1": {
    "jar": "sha256-jK3UOsXrbQneBfrsyji5F6BAu5E5x+3rTMgcdAtxMoE=",
    "pom": "sha256-cimwOzCnPukQCActnkVppR2FR/roxQ9SeEGu9MGwuqg="
@@ -1417,16 +1411,16 @@
    "pom": "sha256-z4Ye8edF1XFUr3muFN80DtU0Hl3NAVfO/NLrfxqgXFc="
   },
   "org/projectlombok#lombok/1.18.46": {
-   "jar": "sha256-AfexoBXjPiti1fXzcFMwY1erFBX9GB/Lp3lPXRmMESY=",
    "pom": "sha256-KU6YfPJrN+2d4bl9MgOQkNJ8WH0OBM6irkd2b6cDiZU="
   },
+  "org/projectlombok#lombok/1.18.48": {
+   "jar": "sha256-hUd6RlXrssB0qQmc+3Sb5FREn+5WTUKCYQ3xuF98UIs=",
+   "pom": "sha256-rYt7pEz3JMnENLIQzye2sRA5RUjKszA2N/bLUCu8E0o="
+  },
   "org/reactivestreams#reactive-streams/1.0.4": {
    "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
    "pom": "sha256-VLoj2HotQ4VAyZ74eUoIVvxXOiVrSYZ4KDw8Z+8Yrag="
   },
-  "org/seleniumhq/selenium#selenium-bom/4.37.0": {
-   "pom": "sha256-RPEDRxkvwDC27s5Y8NEPWKpTvCgwVyvb8QD6H3G6vB4="
-  },
   "org/seleniumhq/selenium#selenium-bom/4.43.0": {
    "pom": "sha256-Xk81nzVigoJ3DCk5jTQsJmXrse1m05C4w32SWh6opqY="
   },
@@ -1454,364 +1448,369 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springdoc#springdoc-openapi-starter-common/3.0.3": {
-   "jar": "sha256-oLWmpThLSjZxj9emnvvUgxH9X0BMls4oamwoXF0AOOY=",
-   "pom": "sha256-t4lv/I0CcQ/Stupm2EspshS5r3v2qDtFdgdYwj3QHHY="
+  "org/springdoc#springdoc-openapi-starter-common/3.1.1": {
+   "jar": "sha256-h2VGBpV3i8OD8S2fltYhleyN2u9kJ3hUiR6f8Pdum5c=",
+   "pom": "sha256-gpBXGO9PvVm7FnU00EDIdTZa5axzbubzmV4ruhpMf6Q="
   },
-  "org/springdoc#springdoc-openapi-starter-webmvc-api/3.0.3": {
-   "jar": "sha256-x+AiF5ckADfq8gyDTy0D+r7D8mBRvXBSvovxafLAKHY=",
-   "pom": "sha256-+LR+h8alsFIsfFmlomxRHgqDGfVW+/FGse/1bIbBIR0="
+  "org/springdoc#springdoc-openapi-starter-webmvc-api/3.1.1": {
+   "jar": "sha256-O5qiCPk8Pm/5OuUF6puEZ9AJQ8qfbwBB7g3oAI0Hmi0=",
+   "pom": "sha256-6F9pQA7KOqj+ia7QAMRzhwlv9AE0ONUqH+0eHKDFJt8="
   },
-  "org/springdoc#springdoc-openapi/3.0.3": {
-   "pom": "sha256-Xy6nRNQfujUohddAT7/Avgl4e2aMYC+iNEmPOgueCc4="
+  "org/springdoc#springdoc-openapi/3.1.1": {
+   "pom": "sha256-kwabIntxw6+TY5de8TCmQjmxIEsdEwwlDiUV4RlNCXA="
   },
-  "org/springframework#spring-aop/7.0.8": {
-   "jar": "sha256-EXjwOeCHiEF04q/8RuSE9Ki9fypOAR0z3ZE3cJ90D4A=",
-   "module": "sha256-YEdTJrhMWitLYxvEtzQyTZWbvP6ETg7xPug2XxuuLMU=",
-   "pom": "sha256-XTAqVpDhBPhoSW0rqWcHGIEtiMspdkX2uqLCbe+xVrM="
+  "org/springframework#spring-aop/7.0.9": {
+   "jar": "sha256-uMXWv8sfSZPyzBJPerf6xA7fUla55DwvclCnM8tVEOk=",
+   "module": "sha256-buuDa/zyublIukGSttlijJtuc4O9ZdJyaXG4KiwY3sc=",
+   "pom": "sha256-PZK2pa+xGeagv+Dwwu73GWHgHNEgtna1nB05rX4yCso="
   },
-  "org/springframework#spring-aspects/7.0.8": {
-   "jar": "sha256-9efrVP9bY1WXaXdAGFLA8GcDEqovGMFT0p/wKUOIOwY=",
-   "module": "sha256-MlVLqqpyj5nODir2NUc320ZA7rWw3rYtNo2sHMlpVyk=",
-   "pom": "sha256-WbkxPrRw1oWdGbshj+QxQQfbbSVPjFd5ZPR+QXKKNvI="
+  "org/springframework#spring-aspects/7.0.9": {
+   "jar": "sha256-aCR+pdjMfC0G+za4C56Wkr3aty//6sXmj5dNVH+yiHU=",
+   "module": "sha256-3VsqgdwrHYMaRwPJb55Cw7qr50F7StAnM2cOY1jceVA=",
+   "pom": "sha256-Vu7TMVyGE+FW0yGaoh/JfCNDV0r+mV6TLNjT3RwgfSc="
   },
-  "org/springframework#spring-beans/7.0.8": {
-   "jar": "sha256-bsLjYaiHKnHYsf9m8by4z6KfzEN5MZmJGdp87PtZtFs=",
-   "module": "sha256-L4UhjjnkUoAHpM2bEFJ6FfFZknTvCNHn+8L2KsVfI+g=",
-   "pom": "sha256-FWNyDRnu49DRQIJxnKBeE/DPhXzCvG/smGUGg1Uuyac="
+  "org/springframework#spring-beans/7.0.9": {
+   "jar": "sha256-/yGLgnolyeiSmwzVbftWkWzqnVtmntl9x8smJQj/VIs=",
+   "module": "sha256-CBYCPJJnyD2O0Vm2LXyxNhaH0Wye9EH5wNQ7nSsgsqc=",
+   "pom": "sha256-XRbfSZJzUdoyZxTD36Ph3VP9JxBX40JluSVjd9H+bRY="
   },
-  "org/springframework#spring-context-support/7.0.8": {
-   "jar": "sha256-mrgHFWgsR61moaLA6asr6ew9goJ28oFZfxLFIIFHuS4=",
-   "module": "sha256-6x7Hk+wlTDkm9Mygak0G4hrBK7aNErYKEV+w0Lwvt20=",
-   "pom": "sha256-E/5nRA/6/tk1iIV1CFT3R/prbuZZFIigtmRguvYyqzQ="
+  "org/springframework#spring-context-support/7.0.9": {
+   "jar": "sha256-PAw1oDcVOfXn1OnQImuaAJpBCc0OIOgF4nEy3Wrgcn0=",
+   "module": "sha256-oqF510p7MXdH1U5mHhPyAtn3C1uNvmv+jCOv/Xs7tOE=",
+   "pom": "sha256-lqeD7ZyQkXHu0dHEX4v8FAq8yIizjeTypGsghM1aPZ8="
   },
-  "org/springframework#spring-context/7.0.8": {
-   "jar": "sha256-HrfVUkFOusAOMKs+gJE42BB4X20sQnHbd83wGB8wjxk=",
-   "module": "sha256-zG6wO+un3fdyV9ohKwMQao2cMTKq1SoTAPr2IFjMAjs=",
-   "pom": "sha256-ruzKoHO7Nk1ipivNEejI4slGHdfvNLAZMX2oi15seoY="
+  "org/springframework#spring-context/7.0.9": {
+   "jar": "sha256-dVKi/PowzqU+sU16Zaeo4bHdgugypxZPt+b7EF9DiFg=",
+   "module": "sha256-jzVU3DpHgOX3TyC1IJ6YpR6mCi+lBef7KejO54fhUdU=",
+   "pom": "sha256-KstKxEp/+sEEwrjrm1la00JFms1QOAZYjn4vesc99eA="
   },
-  "org/springframework#spring-core/7.0.8": {
-   "jar": "sha256-cmuipRMIM2RL3yZ6Vf8m4fUujcyaof+gaQTKnBRhnyU=",
-   "module": "sha256-sCo2kXn/4IRw8TB2POj5GPgK+nN6R9nmERBhI9cAG5Y=",
-   "pom": "sha256-rmipWfN4t/1SrvN50z04YZXXHwUrfPa3r7miQ6W9kLs="
+  "org/springframework#spring-core/7.0.9": {
+   "jar": "sha256-UZX0ciaZs5h42ZqDJUn+Zd8okLFZ0GO4j/8xscplrjY=",
+   "module": "sha256-W78KddrWKtgyvvTLkkjx82Wn4RwvEDUzJ/aU2pYnv+Y=",
+   "pom": "sha256-LnBrgsTfvzrSp6WRdoIVULq6SaSx95ETaELSJKt3V/8="
   },
-  "org/springframework#spring-expression/7.0.8": {
-   "jar": "sha256-PJfDirWcd+6IbgjM+Alva7WKEkX2jf7XpA6T9BxDX5o=",
-   "module": "sha256-nqE/hcEFXBKTjdtMFhrKAwA4M2YFnV02DLfMBY2h224=",
-   "pom": "sha256-QlVDIogh1fYNooN+TXjiHXZRf3+tMmrs4BwLPEju/x0="
+  "org/springframework#spring-expression/7.0.9": {
+   "jar": "sha256-BGQ0xA9DgZcpubHbDmxlnfpoGEwcLC76X3s6WyfE4uI=",
+   "module": "sha256-AgpqsX+zJpe5rWunrUAP7+9qweJHTNjTrERJfouDsGA=",
+   "pom": "sha256-0KxnXPTaArVqXLMUD1M7p919lbnxxtaa1JSSsXyDWE4="
   },
   "org/springframework#spring-framework-bom/5.3.39": {
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/springframework#spring-framework-bom/7.0.6": {
-   "module": "sha256-BWbzrij/gW5oNkc2w5s4RxXqE3tyIXwRJOzv4qPDdiQ=",
-   "pom": "sha256-AVb6cRO+cu6/NI3E8orgclxeKnDz1E4juMDrdn8Cp2k="
-  },
   "org/springframework#spring-framework-bom/7.0.8": {
    "module": "sha256-CBkxVO4ITx/m/wahmCue3Cf8wml7YqMEzjPM/DG1FHs=",
    "pom": "sha256-0baXDVexEnd9Q2+5YF2IodPm9o6u85h1xMInMLpVdGI="
   },
-  "org/springframework#spring-jdbc/7.0.8": {
-   "jar": "sha256-fWu/Ew7ZGdX08B7A6ncatZrDk2qyn1D9OnBcARmHHjI=",
-   "module": "sha256-7Y53t2vNGGNBIOIquaBaC/pWA5QaC6OvgkRvYPd3jVM=",
-   "pom": "sha256-KM6UodB0TFCS01RvU0N6DbLEmmJTXpE+g47V4dPZiVA="
-  },
-  "org/springframework#spring-messaging/7.0.8": {
-   "jar": "sha256-D5ZpTruI/ta/Su9ggBDCPukipHbdceD6t2yp7Q6qcLA=",
-   "module": "sha256-MdX+34YrATeYRqgN4FUgJJKjhPVTCWNRwe5WTxuh0RA=",
-   "pom": "sha256-Shji7cwry42i6MrnM6ijohJilbo21XRMpxU94h1Scf0="
-  },
-  "org/springframework#spring-orm/7.0.8": {
-   "jar": "sha256-P/GtarTrzH3J7wL0CqYHkL3erRGw4Px/dcsg9B99KR4=",
-   "module": "sha256-p60q73uW6GIHDUJ6BmrjJWkcAkxtOqT700AVOZB7fHo=",
-   "pom": "sha256-oDhQYsvB8cXC9Tfc84LrngPo/3sjwPv3/Smz66VmGlI="
-  },
-  "org/springframework#spring-test/7.0.8": {
-   "jar": "sha256-b/t3lgdaIEkV7cS7nlTcQgGDzstSDXUwBPZg8VN2PI4=",
-   "module": "sha256-pczgrHzfZ+tdzGXhJyEbAN7ExTYTCQhrjkw4Gvol460=",
-   "pom": "sha256-VgZ6NugFZaiZV4w8+FJEbSgN24kOlTyXOb4iX3/UScw="
-  },
-  "org/springframework#spring-tx/7.0.8": {
-   "jar": "sha256-V+j9tt6Unn7CYXaD/sA68CU7299L89JlGpJqlEE98oM=",
-   "module": "sha256-ozMo4P5AUDQRadRCFCzDWXdaaY/6EN4Chm/SmWr6Vn8=",
-   "pom": "sha256-rGqrQHiMTEY12/yHztQcfq3vkiQbUfn1hpiMGZ6yf5o="
-  },
-  "org/springframework#spring-web/7.0.8": {
-   "jar": "sha256-TU7X7LBFPSXXNeon0CXqNrADw9Kct9AGvt1tUYii9cA=",
-   "module": "sha256-ERTvFvmmtVhRVLukiOCGF3ZED5X8903BqVcc3mhr+h0=",
-   "pom": "sha256-jfiVC4lBdtvqp22mpjISeF4JNCd1C3weWqyOyf4mYwk="
-  },
-  "org/springframework#spring-webmvc/7.0.8": {
-   "jar": "sha256-SPfh4tDUbpjtP6MNWmTLH37SqjOagu3Nhyie2P8hbwQ=",
-   "module": "sha256-+rurnY5uH08QUu5s+lEueHT/7N7hp02qRZBChQOio3E=",
-   "pom": "sha256-jiS7IBf9aOZ30yAs8yZYBUydk+sKRcpcBDy+W4M5/bc="
-  },
-  "org/springframework#spring-websocket/7.0.8": {
-   "jar": "sha256-USfJvR1WW5CBsHdDSWyJJCShni9CqB7BSAy8mPs90qU=",
-   "module": "sha256-c5jvR75V9IrUg8z8fmGv/mxH9Gz3S8lZeoiQ7CJ4KIc=",
-   "pom": "sha256-YYbCCPY1DF92bAQefvo/M8xe0/87WusYS0Ixvzr+Q40="
-  },
-  "org/springframework/ai#spring-ai-bom/1.1.2": {
-   "pom": "sha256-GZjwxGKOmYb5z9YPJMI60RdxCvhm2f/dwLi5oTB5/ow="
-  },
-  "org/springframework/amqp#spring-amqp-bom/4.0.2": {
-   "module": "sha256-qILrQSZgX5VC1v4+/kTIhI/Jd8ABPoY0pMBu7DHbSTM=",
-   "pom": "sha256-sl2YBY3+d0ANNEyIW/CvEUaJ9d6XJHfqUtxdoynMxLY="
+  "org/springframework#spring-framework-bom/7.0.9": {
+   "module": "sha256-fM/c3eObgIRfmWUG3cC9fBsHFAAnQiYpVC00MWcxra0=",
+   "pom": "sha256-RWXs+UbkcoJocGf/W02Xtm4jy9mRLX44JBwhSc/8g8A="
+  },
+  "org/springframework#spring-jdbc/7.0.9": {
+   "jar": "sha256-yg2a8cVyHu+MrB+UyLnSenUySLwzyG40cr09Hb149FA=",
+   "module": "sha256-tOIXu7uKTsyCvh9gnPOX1cAEHYSjQguy4PCrV5FxV9Q=",
+   "pom": "sha256-8pVU5vsaNTqvg++rNbhPSUBetJn4m6sDrx/44XOBtfA="
+  },
+  "org/springframework#spring-messaging/7.0.9": {
+   "jar": "sha256-Gep1YeXWHhm+4MlHM9A7v5OEyTVu6i1OkMznujwKsBs=",
+   "module": "sha256-1fsWslusAzDY1SZuUsw63vcovSjrfx697znQHS+7jEI=",
+   "pom": "sha256-stwahHqSFMv43j25mucjctzlhOuKA+2+GrDeuDDZRSI="
+  },
+  "org/springframework#spring-orm/7.0.9": {
+   "jar": "sha256-1ECCrNk3e2eFiuIHMWBX4u8jahbJbhtP2K+NQ6Z4SzE=",
+   "module": "sha256-HYAakgeW7oMjjO5nyt2Z55NY4Ezk/YMphsLjybyxx3U=",
+   "pom": "sha256-X7tBz0VyZ4lNtZ0mw7THH4r/v/iCXwJjgri0GAxs3WY="
+  },
+  "org/springframework#spring-test/7.0.9": {
+   "jar": "sha256-bOj8EW9dMJuaxQpnOL0bFepAEqSlVjwO6Jt5W/ya8Nw=",
+   "module": "sha256-cPmKlKzbCiaOE7hJ7K1gdkPNbOzpVgEImzse2UOHJ7E=",
+   "pom": "sha256-yySjIFEf7Yv9wRPGIwz8vO8/TCQcd6HhULLzsYSe55k="
+  },
+  "org/springframework#spring-tx/7.0.9": {
+   "jar": "sha256-v7FdpuCW4sB1Lp25mH0kFb8NoddE78mIU1wQxrbC7t0=",
+   "module": "sha256-ytQ91737yefsCCcgXy2cJR4FKGVYwsNodI082I6jrHM=",
+   "pom": "sha256-xaNuD5nEBgj6Om0wi5g9BPSopYAtAFwMQvitFlC4P+M="
+  },
+  "org/springframework#spring-web/7.0.9": {
+   "jar": "sha256-lBztR2QnveJTOHLyk9pTX9AljePzplCn8b/gHtKScwI=",
+   "module": "sha256-1FTt/fHzAHjfqb8eZymNRGLtu3s7zocLvC10NPRzubc=",
+   "pom": "sha256-1Nz/27+HFKzmMExtEr/g4szTZYCemLpiiHY92TO7CWI="
+  },
+  "org/springframework#spring-webmvc/7.0.9": {
+   "jar": "sha256-jxFMFGFpLF5TToKyfeI7f7IzcNuN7nzgyS1RBpBslVU=",
+   "module": "sha256-mBintoOoAfEOtNqzuvTe9P9gcg0gbzcEoAIP4OLDZhk=",
+   "pom": "sha256-hlSRdtZXmklogdrEEwjDZz2JdafMez2S5uZFP7vD9AI="
+  },
+  "org/springframework#spring-websocket/7.0.9": {
+   "jar": "sha256-TXff6h3YjMgj2efG4I93aYwClhRWZqs5sT/xqc/zElI=",
+   "module": "sha256-GPNufkQM0wX6y/J3hwkHTp3mXMXKl4ABiwYGxxAnqs0=",
+   "pom": "sha256-NOaq/YmqtX1iy6EfAwklg9yHuAO5H37cIu2Xqb6SclY="
+  },
+  "org/springframework/ai#spring-ai-bom/2.0.0": {
+   "pom": "sha256-u/JevEcXmV4II7VRxWi/hdLyw1vDwKIbvJM5AV+AlMA="
   },
   "org/springframework/amqp#spring-amqp-bom/4.1.0": {
    "module": "sha256-0usFgeFYWgW3EVmgHP4LLQ1ax6TnrlYvi63l/sALY/Y=",
    "pom": "sha256-XQ9fIOVfqbaBptikogMioO3/B57BBG/I4OwtptkeE7g="
   },
-  "org/springframework/batch#spring-batch-bom/6.0.3": {
-   "pom": "sha256-gM/L8eVFdL7J8FGjCk32HQ4o4N3/FqjJyMJ7t2007VM="
+  "org/springframework/amqp#spring-amqp-bom/4.1.1": {
+   "module": "sha256-ySX6RbDwp/tfsWz8i1MNH8ip0W0AaL7126Xq9mkm2k0=",
+   "pom": "sha256-eEFP+C7GxbtVQ2QOm18XNTOgbidikltoGLA4n+/qdbo="
   },
   "org/springframework/batch#spring-batch-bom/6.0.4": {
    "pom": "sha256-HT6n8pleNJzlVJDn1Lj9iX+mHd37MFzMlJRMse11mNk="
   },
-  "org/springframework/boot#spring-boot-actuator-autoconfigure/4.1.0": {
-   "jar": "sha256-ESTCK8hI5e1Vf+RUNpgFbvcJDxNPLMvK+z1sGKVhOxM=",
-   "module": "sha256-I/6nbvA031eoRB4+cDF2gMFIivQC5k3cvCmr3/wDjpA=",
-   "pom": "sha256-dKS9CwE1QaS9CmTCFRiOv06yc8bSMZyRWyu1+vhKjkQ="
+  "org/springframework/batch#spring-batch-bom/6.0.5": {
+   "pom": "sha256-ESHvlu1GBX0SU/tC6KATO4lLApE2HI7Fr0kj0WGOlJ4="
   },
-  "org/springframework/boot#spring-boot-actuator/4.1.0": {
-   "jar": "sha256-ECedh6tHqaQctpxW/GlJSlSjuE8lyFMUHtI01IMuhbQ=",
-   "module": "sha256-pGjGYSOy1G1r+kE5lTwoynfKdXA4L1L9fLzotfqMUQA=",
-   "pom": "sha256-v6i+SRznecY39Cmw20vX2Ib1Rd6mCMFdOq55eD92KpU="
+  "org/springframework/boot#spring-boot-actuator-autoconfigure/4.1.1": {
+   "jar": "sha256-vtvUKCoPDGoIvVNC05QLUNigE0INilNmla7bFCG14PU=",
+   "module": "sha256-OIm9jW45nCDnE64AwILqxeTXmIpdIQ2eYKLgA5eMySo=",
+   "pom": "sha256-59rDTRpCeRpQlZKt9PYODEHB8Oz35vIDKjPk4ifQyIQ="
   },
-  "org/springframework/boot#spring-boot-autoconfigure/4.1.0": {
-   "jar": "sha256-D8qjBQuoNcprOHn4HNSNxZCmJi9Tu/ENKpXHC/fASKw=",
-   "module": "sha256-iAIs4N70sP+hGhIZw0QMtDVG6478+e+idYKcBLoEHr4=",
-   "pom": "sha256-viLdLnr6FaQAvFAd14DYbxa5Yxkgk7dqJ1s/bcSqYvE="
+  "org/springframework/boot#spring-boot-actuator/4.1.1": {
+   "jar": "sha256-K7s4QXryXPxvV6mwGoXbm2zNytueXUD2sbL1Sgj4t5g=",
+   "module": "sha256-OJN0qPm8l0IQjSMAXnI1Kg/sMy4yepXPu47Wx74SgHY=",
+   "pom": "sha256-N91b7ZA/HEGt5OWP1uYAQ2bUpL/MCKYfQIq5dnht6+g="
   },
-  "org/springframework/boot#spring-boot-cache/4.1.0": {
-   "jar": "sha256-sO0FqxYh+r2D+NIZHAWTsQUSD9trNOK4E2NKvplZGpA=",
-   "module": "sha256-VpoheCs4qWZg87Fg+G1q906aEp6TT1Q/au5D6XmFJms=",
-   "pom": "sha256-tzna19f5d8WsrphrA+piLtT7ciKIdylaO7xRe9qpOJE="
+  "org/springframework/boot#spring-boot-autoconfigure/4.1.1": {
+   "jar": "sha256-WSKHVt3XbOoFD5XYbe/zNHibxTtmiL6qZzsa8rl5RZI=",
+   "module": "sha256-/DfOz4tyt7gMfMnXjcJR1s16U+r4yxt7E8DyzQmm7Ok=",
+   "pom": "sha256-QpZhgCLQuTnR5SarQBtDZg80lTUwtBTddHQ8Ox+07oI="
   },
-  "org/springframework/boot#spring-boot-data-commons/4.1.0": {
-   "jar": "sha256-RGEykqkcIx2B050FsQVQuZiOfcrzuTG3AOhvsKwCmTc=",
-   "module": "sha256-+4O6HwFoBUNQZoVZN5RANnDuS8L69V7cvqRciWPR2vk=",
-   "pom": "sha256-1F0ufkP9K7+kHDiuujIh8ZjaHfjvIvXy0SLluLmZW8g="
+  "org/springframework/boot#spring-boot-cache/4.1.1": {
+   "jar": "sha256-wxID0GtVDbMmJgDgPJgnrn3uGG4x5gzKpmw4H2uyqh4=",
+   "module": "sha256-9R9sU5wO+GtVaMPp3ac7Z4r5hTd834PEazs+rVl3eJM=",
+   "pom": "sha256-WPilHhyXT0U+PFqj7lFtnQzeJsnXL7416HFiLTTmiyQ="
   },
-  "org/springframework/boot#spring-boot-data-jpa/4.1.0": {
-   "jar": "sha256-XJ/o7oMKRbuoKee9FQqgYzwY1QhwVh2FKZrx6EGNqsQ=",
-   "module": "sha256-VwbtsGVWmzu+a+RppSc1gGzEZC+h5MnG5SMXpi91rJE=",
-   "pom": "sha256-UvKGZ4fSAuJjGtnL6fUdeCfWMy2zzCUff9lNK3zvWrg="
+  "org/springframework/boot#spring-boot-data-commons/4.1.1": {
+   "jar": "sha256-6ZEbmYJepWUIJ+weLS/BiQx+Y7bwSMH026LI6F/201Q=",
+   "module": "sha256-Grc8Rs6I/o25I9H9XbJE0/VTC+Q+ERr5cZ9lgIiUvFI=",
+   "pom": "sha256-T887pjkI/fGmRfJFLmR/eg/PqevE/UVQSR1Go+t4NPw="
   },
-  "org/springframework/boot#spring-boot-dependencies/4.0.5": {
-   "pom": "sha256-bvJiVf9HiNx7c4S7p/oUc2V18TqXZwCgBdrqNHjS1F4="
+  "org/springframework/boot#spring-boot-data-jpa/4.1.1": {
+   "jar": "sha256-GYYBOcz/zesn6lpslrwpd7vFhvCqLlu2TspJYC6d6Vw=",
+   "module": "sha256-IjumBJ6jRF+9MCCN3giEwuh53GQPTs290BT0+fwher0=",
+   "pom": "sha256-PtfMkGjH2XL0lUG4y5Wt8Gs+J7/tkDryx9myarroXIM="
   },
   "org/springframework/boot#spring-boot-dependencies/4.1.0": {
    "pom": "sha256-WL6TFr2eNNVLTArCD9GIufVj1KsQwAr+J15fo6EoNdE="
   },
-  "org/springframework/boot#spring-boot-flyway/4.1.0": {
-   "jar": "sha256-riCP5P8H3hM0AIChUzY19SncGc8vXC8szTvfNFeLVDg=",
-   "module": "sha256-4WXvqYQQouHcallMSdH6TaMAtdZc/SUpQBTWA9kmGe4=",
-   "pom": "sha256-RL/ZaO2mSsl9D9JSjNUHjHjSVo9gbg5ypxsa9yrKVxY="
-  },
-  "org/springframework/boot#spring-boot-health/4.1.0": {
-   "jar": "sha256-y9krQiVP4mSl1FVlOASROaq7/cNn9dBvtbTPl6pw/Bg=",
-   "module": "sha256-4qQ2huG3RkFUbfU73iBM3HuuAQjZSpL9c8TGYUt9fts=",
-   "pom": "sha256-4wvqK3Uqw8K0R6N3kXFy9erF+87xdiiY9nq80nbped0="
-  },
-  "org/springframework/boot#spring-boot-hibernate/4.1.0": {
-   "jar": "sha256-/Nz0tJCo+g5s5GYzS8iudSqA4f8cnrWKEB4v/4eKKGM=",
-   "module": "sha256-ytRrdX3GpxTV3p5FemhilaohZ1ku2y769QjdXd2RmHo=",
-   "pom": "sha256-gep8lXONHMHxWSyjzHiuQOiG/XShrWPpsFrVP7OCSf8="
-  },
-  "org/springframework/boot#spring-boot-http-converter/4.1.0": {
-   "jar": "sha256-+CyJE+oXpgYwpdJvoAbPefKMfZINu++HYPW8cFNwb+o=",
-   "module": "sha256-vumUGdzsRdhsguEVeCN5jwIdLAkOG9osvsAT2d/KIRE=",
-   "pom": "sha256-tuHQtcJo3qzFbzg4YRQXa1spyRkhWbdAgUaPTcgTNA8="
-  },
-  "org/springframework/boot#spring-boot-jackson/4.1.0": {
-   "jar": "sha256-ELbmOkCyVxaIVAk/QT6quLipr7fpifzH9nMrQsPxc9E=",
-   "module": "sha256-FalFF4YLT8d041fd28wlNDZFIEz1cuE6w1uBG5gz9qc=",
-   "pom": "sha256-S/8aKM+vXjnYS9mn8uXvDjmUG9LdANntminii6ZmFrU="
-  },
-  "org/springframework/boot#spring-boot-jdbc/4.1.0": {
-   "jar": "sha256-O1qrl+ctihWkBUbDE2XtIJDPJUUeGHYq3Y7SLLtOrUM=",
-   "module": "sha256-CI86vtP9yW21GZKVgZTTzsMhrpzKtJKr6vrMeoJ3fBE=",
-   "pom": "sha256-64Qw+pL4MZ5kGHR0s8FEuJh+2hPWoZxDQf5FxWcLf6g="
-  },
-  "org/springframework/boot#spring-boot-jpa/4.1.0": {
-   "jar": "sha256-zWEwGuvvWfPSh069UYYu1S00LYwWKHR5FHVIYjIxbZU=",
-   "module": "sha256-QwE778GbQegAVcc8gtJEJXCVPBc03YwJyJD/0nq3AB4=",
-   "pom": "sha256-KsHNqTZ1O3Y+jg7bSkJ9Hn/Yv9g3ZXMnHryO3Fm7l3k="
-  },
-  "org/springframework/boot#spring-boot-mail/4.1.0": {
-   "jar": "sha256-njOJc3PiLcMZhPwTwTGQNrppbX3oOuACIDOBt1AHp8A=",
-   "module": "sha256-P/wzJt5tRKgojWA2BK7XtrhjHDEGzhK5fjWrHx5aoWs=",
-   "pom": "sha256-rks4Me6QmC9MxgbvdkIZqy3zvVNRR6h9xNVeC6vDqd8="
-  },
-  "org/springframework/boot#spring-boot-micrometer-metrics/4.1.0": {
-   "jar": "sha256-IDD3nbxZydhPH01tKkI7Rqi6XMJ3y9p1rFSkNrPqlvs=",
-   "module": "sha256-GXDk5qFTYOE5ynHLMFDRx1VgiWqOX7JIxJ2w/1FDTUc=",
-   "pom": "sha256-lb2JaCIALnxjUb5TvDS8e4l+1eyiUHV5thqSLk6Deis="
-  },
-  "org/springframework/boot#spring-boot-micrometer-observation/4.1.0": {
-   "jar": "sha256-H0p6l1WzhHAVcxbc7IqfGbG4mGTF90IUm42wxRf0GFM=",
-   "module": "sha256-u5L6ptc7StIM0MNQ5bbgXXUVN4t+qQS+ynulVK/32EY=",
-   "pom": "sha256-evIIn6M1ieyTuNWIxSPLx2hWpo50F/z62rtmlROonn0="
-  },
-  "org/springframework/boot#spring-boot-persistence/4.1.0": {
-   "jar": "sha256-2dkmIkxzi9YVJxjAeBNOOuoQV9tNakUsN60SCJPg5NY=",
-   "module": "sha256-53AkGD7oMFA17PpkBj98HSlc0MQkaqrVU9q+Jd0rp9A=",
-   "pom": "sha256-QSv/+qIOsN/29BJFlUOduEbNonhd+SjU6P+APFuFJ8U="
-  },
-  "org/springframework/boot#spring-boot-security/4.1.0": {
-   "jar": "sha256-XjCj6h1ixe8q9ai88xI3WD8hb0DbsLduwu2nKYHqK6w=",
-   "module": "sha256-JVVl7LAMHVTgFhNsgMlxOW/FYblzJs+zZ4m7XjGk5Hk=",
-   "pom": "sha256-FYcBY/7KCa+liBd34IAG7jMaGBfYIuctdaCNDBVHxEY="
-  },
-  "org/springframework/boot#spring-boot-servlet/4.1.0": {
-   "jar": "sha256-X2lKfGw1eocDK8ktsOfg4DtkAQ93iS5ZkshrEPVopa4=",
-   "module": "sha256-tz6TRdfB9QTv9JU/q+c52Wiw9vbHb0jwVphCLbM9v1k=",
-   "pom": "sha256-rRuHqDFdcyNx7U1J5gVK4L5KbjeznCKLCeZ7U+cyvIc="
-  },
-  "org/springframework/boot#spring-boot-sql/4.1.0": {
-   "jar": "sha256-KCalOAZ1M39MWz6Q2wInnmiiyafrKyrDEoKMBfuCepo=",
-   "module": "sha256-XsZa+KkttCRwr7iJJw1qx/79nwavG28bXfgzX4Yaxcw=",
-   "pom": "sha256-zxJZc4rIDO6pb7W5mCoDhF57WeLwUzhBwJX7sZmTt/U="
-  },
-  "org/springframework/boot#spring-boot-starter-actuator/4.1.0": {
-   "jar": "sha256-9vbEFmQwlTUVM27POyXqRn4kxOVwXLzIzvonOkvWveg=",
-   "module": "sha256-qYyEsT6IozARrTJlu47JmBrbn2dJPv2HcxLxVAU7leY=",
-   "pom": "sha256-rVP2lb1VQrfdHKr7avCuxnse62UG7wzXxB8xzw1G/xY="
-  },
-  "org/springframework/boot#spring-boot-starter-cache/4.1.0": {
-   "jar": "sha256-4E5mMDNreAoGk/pwjpJCUDisP2kP0x1+flzeGgGQiRg=",
-   "module": "sha256-dex/7JcZwUV6MsRskxOfdpBlmSwsdkBRKlhTIbpLtPk=",
-   "pom": "sha256-DN3lWp39CsWJKstBeWHoMCflSYRgljI0CI6aOW6/sw4="
-  },
-  "org/springframework/boot#spring-boot-starter-data-jpa/4.1.0": {
-   "jar": "sha256-n+THl9mOEMN2HB/2vBT6XKaLwOS5lBqVHzm5lQL1fVY=",
-   "module": "sha256-hCjjpX08aNty6mXtB83Z/1vJryYrpM5cJ4RsQ6YNToM=",
-   "pom": "sha256-UKwQWLFv6/X/5YjlIGJ8+PRsO+aQk6flChKqOexaY/g="
-  },
-  "org/springframework/boot#spring-boot-starter-flyway/4.1.0": {
-   "jar": "sha256-PsL698jLemVwZ5I9Wkx96xoaYvK1F1C+Y9VU1LjVmj0=",
-   "module": "sha256-fupN5rSToIYAzxvUm95yODKk+MbpA5vhxOcW66DYqhw=",
-   "pom": "sha256-g2jGvAdsk6fK0vlEulmcqFrFWB2Rd5620UkUUbWFKZ4="
-  },
-  "org/springframework/boot#spring-boot-starter-jackson/4.1.0": {
-   "jar": "sha256-QhTFNMylx8fhz5LbkPF4o9/97eUD+2isPA3ZBfMxQx8=",
-   "module": "sha256-meDYtF69KxzLYCucjo/NfiZYtVdAl2lm+Y7Q/UmgPmo=",
-   "pom": "sha256-WlaRwUMWoAy/bF+qqPOyY9XMA/XCOSMO7EXc8rgQDP4="
-  },
-  "org/springframework/boot#spring-boot-starter-jdbc/4.1.0": {
-   "jar": "sha256-zj49/d4mfxHSGWBxWWe1lxNXXKuOXos7APumo7sCLJk=",
-   "module": "sha256-ESuZUNMN91v/kFIBpNuYa2STr4nKnXPDqDsMw7RpHvI=",
-   "pom": "sha256-6v9z47fRHPAmN1XyVfUMff/Gh66YMiCshpdYsUY1NGI="
-  },
-  "org/springframework/boot#spring-boot-starter-logging/4.1.0": {
-   "jar": "sha256-c6akLStqWJvXIqoQeACCnQsgtzHZQTX1PEt0Tbi+r78=",
-   "module": "sha256-0Y10jYzjaNHlqAi8mW6SG3TxqJsKOfEAICOinPkSicw=",
-   "pom": "sha256-HgJt37ueJaI4DfbHGyby3RxsfuIjXQXkPJ/2+dPDE38="
-  },
-  "org/springframework/boot#spring-boot-starter-mail/4.1.0": {
-   "jar": "sha256-8i1bXMiKDGjCu+IdCaJE1Whc+hROMeMgoxWYx+Y9NVc=",
-   "module": "sha256-LJKhqX0F81LYh/nUHRRwMOOIlSvJ25PUKPGZevpyDd4=",
-   "pom": "sha256-R9cpo3o+wxd8bD4BnPJWZXyvJiFVHLbw2bHdybNidm0="
-  },
-  "org/springframework/boot#spring-boot-starter-micrometer-metrics/4.1.0": {
-   "jar": "sha256-rUo0uogOaoyBHpDBwDS5N7ingDDq5g7FtDgmxCWQyAI=",
-   "module": "sha256-SpGXFVd9flsa7NFMufxQ0QK93XskB1JgQArt1FqqkeE=",
-   "pom": "sha256-7Ykov9R+b58fhJiKCuj9hmshpkwRT9a/mZvQA+63TK8="
-  },
-  "org/springframework/boot#spring-boot-starter-parent/4.0.5": {
-   "pom": "sha256-lEUWG1cN/NEp8jR+nVQORBScsLzjaDfGaMiujY2SuhI="
-  },
-  "org/springframework/boot#spring-boot-starter-security/4.1.0": {
-   "jar": "sha256-U3Cta9hH6FZ17oGi2pj1+rz8hkkZewqHNBegUapDXEE=",
-   "module": "sha256-9kPJr/toUdbqnk6l94tPamvfIMgJpLVBCM4dmx9j9JA=",
-   "pom": "sha256-Qfa0lQAnKG+NIum2KmEzmcXjkR7Apa3Y9Y9FNG3RUwM="
-  },
-  "org/springframework/boot#spring-boot-starter-test/4.1.0": {
-   "jar": "sha256-A87tRpCseHwqoi5yx2fDlcRG2D8uWBKCzy5qOhHLwtg=",
-   "module": "sha256-4yx2dNOGC/rEY8teODh4CtyP5HGII6BlmyIAf8QTECY=",
-   "pom": "sha256-1iPZzBkgqJn9T+vlwIVwEVKy77L08EVSwyQEnyX2wYw="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat-runtime/4.1.0": {
-   "jar": "sha256-E1+gt6QjLGS5dfNIyrOeIlnTahjhR2j18hMUek/r9o0=",
-   "module": "sha256-2022hkpxunMDZE032+48L/NuND2i1FhVJVTkOGTiS5c=",
-   "pom": "sha256-X2NwWeux10ASBnCwE10VLzFs2p5QuYUHKc1A44Ym+MU="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat/4.1.0": {
-   "jar": "sha256-Poy9FB7m9PKs+vYyDxlRMHgW8IbeQm0I6sGe9KV9fpA=",
-   "module": "sha256-SxM0yFTG4qLs2TtYh4wOpL3pGwJF0i2pcOTxPTeaB3k=",
-   "pom": "sha256-DoC2UKs2/ViVILaAKiUO7qFB/iqp7i7gEOJ0Qhytp50="
-  },
-  "org/springframework/boot#spring-boot-starter-validation/4.1.0": {
-   "jar": "sha256-9KFaY3EvSglzR8riDcpUVr5KfYem8nkb44Fez1hjiDc=",
-   "module": "sha256-oOIDq1nYgzhR+8xfvjgYUoYkrOReq75xqPQ9WpXn73w=",
-   "pom": "sha256-N+ZQW2Qj2x24v7W9agVdE2Qgwn7EvR0TpfRmE+3ewek="
-  },
-  "org/springframework/boot#spring-boot-starter-web/4.1.0": {
-   "jar": "sha256-0nMr3DB9NijWgNMnWLMAlyEJ9JnsjgI71mPNrQAsZ8Y=",
-   "module": "sha256-4PmsDxAeZtORl5q0GsNlqbDVpJm8Stbt+G7D9jtyGz8=",
-   "pom": "sha256-D5IgRy9U1GmC1qCc2+ZMUotzPuwx9i+o/bN0bQpTsYw="
-  },
-  "org/springframework/boot#spring-boot-starter-webmvc/4.1.0": {
-   "jar": "sha256-SWhqSUEnEtdEDt1+T3/n9udbY9aKEaJ1pQteypAt+uw=",
-   "module": "sha256-eMbIt91yBUgfHGS15IUJALQdQAciZyYRg7RNK9NQwwA=",
-   "pom": "sha256-or0FV4ToYfeqMM6Wige3Y6h2L6/DIGjRWAlSP/gZkqY="
-  },
-  "org/springframework/boot#spring-boot-starter-websocket/4.1.0": {
-   "jar": "sha256-lj4XDU7tbdCiUqV6i6oYSqsXAW8qhfWqB3ReNmt1hXA=",
-   "module": "sha256-Eopq5FS4gOaTc3ree2OEz/Uxy+y7K7ZYckNXfxOimak=",
-   "pom": "sha256-mxV+fXe5g6iemSp8t8BOiDSydVLSGkOA8l6ISZMGoLc="
-  },
-  "org/springframework/boot#spring-boot-starter/4.1.0": {
-   "jar": "sha256-QDUrP8CDTVgw9m1AEA/Ir6isc+JKE0x3eb1Cty8tZQY=",
-   "module": "sha256-XxqdRF7TJ428mQwZIuMOULd6G7Cs/2hrMdI2u/Nhu50=",
-   "pom": "sha256-UqGxH5eMlDNIRkSybTFUyKGURAJ+nUai8DgSahiAXTM="
-  },
-  "org/springframework/boot#spring-boot-test-autoconfigure/4.1.0": {
-   "jar": "sha256-zuvQT1j9UfA3reksrErBSvNv+l6y8nPBf4hgQf4y0Mw=",
-   "module": "sha256-dXl1SJa6C1EWfj2rhaezAoML1ztnKSEefr7KBbo2y4U=",
-   "pom": "sha256-oOD1hvlmgFY++OYf0jA4Tu8uEQF4UfwftO6P28YK25w="
-  },
-  "org/springframework/boot#spring-boot-test/4.1.0": {
-   "jar": "sha256-NCHb5ljTLp4BZcEYsDHkWF+MVXELG2uTaEU8bY2q61g=",
-   "module": "sha256-EWh/5sI786cB5HVjHhRrJeedtsINU7STe8Dh+MIJGME=",
-   "pom": "sha256-mbJrlfMH1uIbau1TDWBnoAfMTXnpljMLtl2QNZdd4hc="
-  },
-  "org/springframework/boot#spring-boot-tomcat/4.1.0": {
-   "jar": "sha256-AR5mLrb59KgMXaz5FM/KiiWjP811NzbsRT3PcBM33SQ=",
-   "module": "sha256-kSq6yF8HutvTN8mvdpKMOtmv+BbsSapKrnrFi5EAOiI=",
-   "pom": "sha256-vXSpk0/nrOl3RCsZcOKvppm7sJjKr/FerCzANuv8sq4="
-  },
-  "org/springframework/boot#spring-boot-transaction/4.1.0": {
-   "jar": "sha256-VALf7vXWYztIXWzo0c+yEWx6VecPj129MbacpD4AbxM=",
-   "module": "sha256-8bSHjXhC6Brx6JZX+JP1zbVCAD9XZSkcc1V1RrDtORc=",
-   "pom": "sha256-72TaUo8GtnKpzAZMGjv8m7Uz4BcyXccKcrDGdJQ7+og="
-  },
-  "org/springframework/boot#spring-boot-validation/4.1.0": {
-   "jar": "sha256-OONAncgFDhSvz+FLe7CfENEHfH+9MxULommNU915tMw=",
-   "module": "sha256-WPLWnIYJIu/evduylcEwPusOv+Py0CgmOq/+b9ttn58=",
-   "pom": "sha256-eD414K++G5bV1z1LaSXG2wC87dKsX/cx8rKbK3w/uio="
-  },
-  "org/springframework/boot#spring-boot-web-server/4.1.0": {
-   "jar": "sha256-qFQcy9KfWo235gkvqDRjqk0cAC+sB7i1ur4RitbEo9M=",
-   "module": "sha256-u1fvR0gX0DYGx0p7HJOHZuFDe0gFAd1JV6Gn3X9u3Gk=",
-   "pom": "sha256-R+lvJQTLYirll2OIRY/dvCqR+kKmdQhtNp5fcleovIs="
-  },
-  "org/springframework/boot#spring-boot-webmvc/4.1.0": {
-   "jar": "sha256-qyFzWlUMv++qStb/uxqJFZJYDvBa1ynNICW8AkWGK1U=",
-   "module": "sha256-CGAFhzL8Y/JlmougoJyFDn2X4MEF89p1p56ez+dk4ZQ=",
-   "pom": "sha256-SviDKIZWrYTK3W8QhMTBC8LBUUXasFmdQXScH2eoB84="
-  },
-  "org/springframework/boot#spring-boot-websocket/4.1.0": {
-   "jar": "sha256-QgMMZ0kvuv4iFaCyQd3WOYu8HrsTIPOq1ihlPKQpkuI=",
-   "module": "sha256-feXYCQih6oWBwNRS3w4qMEpBqWgaHE7ipcVQp3ysw4Q=",
-   "pom": "sha256-5bpCv1G9TN2dHOqd1E3AkGWzSBzxWbvpKuoigEQzu7Y="
-  },
-  "org/springframework/boot#spring-boot/4.1.0": {
-   "jar": "sha256-sjlRo6f4Z+ONtHKbhZThtyN0UW84ax3Zz01TF9bT+R8=",
-   "module": "sha256-yU2ZU2wHPt53g4QI9gpWJXqEf0585f1yOAS7W0S3JVA=",
-   "pom": "sha256-hA3xyJ0hRjE3SlMoDkL6u3dPPLiOtvnZNYx1NFhfu6E="
+  "org/springframework/boot#spring-boot-dependencies/4.1.1": {
+   "pom": "sha256-HJKe7MtI+O4SIl6f7HJRdxcLiVdXVL2QPxhMGF23d3U="
+  },
+  "org/springframework/boot#spring-boot-flyway/4.1.1": {
+   "jar": "sha256-Ydsy0I8rGwTPAG6RZXXaIuzuCi4LsGBKyibAT3vUqg4=",
+   "module": "sha256-NAwadfsryW7W1Mi+MW7hVdPyWXQaLVZUvS+4UrYXsEs=",
+   "pom": "sha256-Zj/9seuMdNqAyMLCYUgqODV7upUhkpq0J9/xnvrYgVE="
+  },
+  "org/springframework/boot#spring-boot-health/4.1.1": {
+   "jar": "sha256-9gFR4fAUtAdh0GRL4csE+C33/D6be/bpRoSFR+7Dmec=",
+   "module": "sha256-BxklQ8jBPDs/jkiKFXCgi+zWBQFJehEkWU82ecFmyW4=",
+   "pom": "sha256-cSjthFad9PXszPvabAPaM6pPfccvhY1OvZkgvk7LcPM="
+  },
+  "org/springframework/boot#spring-boot-hibernate/4.1.1": {
+   "jar": "sha256-itcqf+p5ECOQZhd5FXpQZKyeYcOV3MwBwGlt6/PGmFk=",
+   "module": "sha256-gCZSpiOLrOJENmu3t71qrUx3WyC8WSDW72OLGnXbHVY=",
+   "pom": "sha256-Y13Tpzl++ajqF2Su0sCEBTVvROY+PDI1HNX6Me4yNxw="
+  },
+  "org/springframework/boot#spring-boot-http-client/4.1.1": {
+   "jar": "sha256-p7rpDD056zGP7nZNihjfpACdYqmw1oQ8POmH9MCtYG4=",
+   "module": "sha256-x+85moujgDjvXYdEGZGvgEL41szWlGiAawvce1gzaMY=",
+   "pom": "sha256-kV78RbXBdy7FXNI+or8TxXtkhagy/E2bi9O2a4UfySQ="
+  },
+  "org/springframework/boot#spring-boot-http-converter/4.1.1": {
+   "jar": "sha256-UqFnQwqRjCI7LM0utir/kajkPm2uvloHyqN7mgTGHLk=",
+   "module": "sha256-6OxMJVps6uyXOjUAIdiA2W8rGnMcqFR3JD65pc0Aw7A=",
+   "pom": "sha256-XMI5OGm568x7X2nfvKqmifC+vBvHO3xo9YSIB6g3pzo="
+  },
+  "org/springframework/boot#spring-boot-jackson/4.1.1": {
+   "jar": "sha256-aam02IUKBTKl5E/3MGoDYhSFsmWW5/lIHefSjmii3UI=",
+   "module": "sha256-JeCFJsZh9qQS0Sk2GTL0HQxPhsYHOVmAlvBvEfWA2vM=",
+   "pom": "sha256-jrm+tmnpOkdIPzQQthRqIARcACYkbhlCUJONT1iSwlk="
+  },
+  "org/springframework/boot#spring-boot-jdbc/4.1.1": {
+   "jar": "sha256-MN5WoGzO20AkX9OmmlEHx7PAUARHu5gqVKO12ihZriw=",
+   "module": "sha256-x9c1p27e++IEizC2CTSF1XUbNPE+l8uwoJRzDHk7gxc=",
+   "pom": "sha256-7V9rvGovr3xlngQz5F9MWySQdnEp3HptNyEbe0iC8n8="
+  },
+  "org/springframework/boot#spring-boot-jpa/4.1.1": {
+   "jar": "sha256-zO/shOMfmZOFQwMVESFeoW2aBphL4BBwLKXFlgw6LB8=",
+   "module": "sha256-qLwyeE/NwwqTUEwtdb6aw2Nb2zkK2Am5ON34QAPpPks=",
+   "pom": "sha256-K9RCO142+/7DIVHN/VIzQ+/Ae0tGAXPOByS+TkeuME8="
+  },
+  "org/springframework/boot#spring-boot-mail/4.1.1": {
+   "jar": "sha256-DoXUtVHL3TY4e+U9MQYrBXt9iRTu4TJV1SQqkHj00lw=",
+   "module": "sha256-DoSXzgnsIA2Zfz+TNE9HJ8VJ7lN1Eo/H7uY+sRDBu/Q=",
+   "pom": "sha256-ryXXxgQOUeklCVzxPtpQD64DRcIVpLMB7c8+f7p9pAo="
+  },
+  "org/springframework/boot#spring-boot-micrometer-metrics/4.1.1": {
+   "jar": "sha256-cN2R3MMZ0AmYzl5BCwO4QeaCqi9g5LqxWceP8OzbfQ8=",
+   "module": "sha256-4LmxMwUP5sBP6Pf81vy+dsZnZoFc6ID02Xota7iDJtg=",
+   "pom": "sha256-C7jqqqyHPqhRg+gRXvQYgfXpXBBW6B+xhsxmE3FfgXc="
+  },
+  "org/springframework/boot#spring-boot-micrometer-observation/4.1.1": {
+   "jar": "sha256-CevZ/33iHRCx8Rxwyg6odmqKcnr/0ZZCWEvuWjFOoRo=",
+   "module": "sha256-lbO5+8BzoFpmU/Npj7NtwVeRCh/hmcOcWgnbVIW0nUw=",
+   "pom": "sha256-eWU4CBwS/JobqGrCziAWCLT4gx1YvO//6UCpv61peXo="
+  },
+  "org/springframework/boot#spring-boot-persistence/4.1.1": {
+   "jar": "sha256-D3jSVWrD7XX56vMTSh+6lK0ew0FLUqonnB9pAhfnHjw=",
+   "module": "sha256-imSne/7ZnVOykRgLBUTN3OGCA9vOXHKkhvswivaGLhU=",
+   "pom": "sha256-gka5xgwF5UGJ6uMHMmyZ8R3QObPTXWvAWvMJj1/69AU="
+  },
+  "org/springframework/boot#spring-boot-security/4.1.1": {
+   "jar": "sha256-yUBpe+m8Z4INUBG4bVgQWDa3yufI+11OYdY1tRs5LL4=",
+   "module": "sha256-EuZpY52DB+eozqbjAVfgz+iDOH13fP10Y787fKBep0I=",
+   "pom": "sha256-UaDXMG1buGEnFqRTA7KiKI766EL/LxfQpXBhi7SzK2k="
+  },
+  "org/springframework/boot#spring-boot-servlet/4.1.1": {
+   "jar": "sha256-TcsVbjEaTBrV8e1+q9lKeOp0UQsFxCmk/P3Pi+udWII=",
+   "module": "sha256-RadmjKlFfYddQPKoAIcGQTnpcONqxEeiL2HV3XqmtcE=",
+   "pom": "sha256-KQ1f0qrMRbKKR3z8A2IHkbwtgvXNzcyWFPMWigbw3+g="
+  },
+  "org/springframework/boot#spring-boot-sql/4.1.1": {
+   "jar": "sha256-+k9t3e0bs7vElol2hjNthDPjTx8i2qiGhyviqhhN7yM=",
+   "module": "sha256-WiPgr+geZID9rp/PsnGi8VFWPk8OJ804cu0P6VhhSmg=",
+   "pom": "sha256-X7UcYeLG2/u8W/Y0eU7vAGGBLUmcSK5n65tak2zsd1A="
+  },
+  "org/springframework/boot#spring-boot-starter-actuator/4.1.1": {
+   "jar": "sha256-0mu4RhzMQXyXqGn70unwBnzopWqatgWAkwl8oW5MwSg=",
+   "module": "sha256-DQH1b5jsdAac8XbivJ9PwVxd2tsqEoHLMnYO5QWBRuI=",
+   "pom": "sha256-wLvGJZlPYCk9eco0wE6pT7J37i7RNnc5EX03q3XLVkY="
+  },
+  "org/springframework/boot#spring-boot-starter-cache/4.1.1": {
+   "jar": "sha256-EUGhIrkxs2qEZBIDcXEiH4YGKFgDqNE4p1YtMai65jo=",
+   "module": "sha256-U8csj3ItMCvFIIuZTxlbVmkM/4cM0ULomY7xCoDVTb4=",
+   "pom": "sha256-ioBtizRSjntmrXtyt/y7VlO+OHXKd8oe7rI2oenkPJU="
+  },
+  "org/springframework/boot#spring-boot-starter-data-jpa/4.1.1": {
+   "jar": "sha256-iOt8ik0a9DM/QOnI1Tg1/TBmAK6KB41jO2c/SR/Lp5o=",
+   "module": "sha256-W/fo2CGC+r+USdzcwIQE7oBVjyJO0FFy3lmzWlW75ls=",
+   "pom": "sha256-9Z+/RpM6JG55BNQqU05UGPVI6i9CfMga6aQ2qber53w="
+  },
+  "org/springframework/boot#spring-boot-starter-flyway/4.1.1": {
+   "jar": "sha256-2aRU9JzIRLHClA9kX2WcUGMi0CREkSQioZumGd5g5sc=",
+   "module": "sha256-8WPAf+RjimjnQKo0J26LsrNyi0rRRnOOg9qHG+LzIsg=",
+   "pom": "sha256-nfQJziWrFFee42JgjDguMM0YRPNNgmDntRrAgvfDbLQ="
+  },
+  "org/springframework/boot#spring-boot-starter-jackson/4.1.1": {
+   "jar": "sha256-0w5ZSj4POgkEOPwiAAqHq1d6O4DGdBgKEFRMozEgfyQ=",
+   "module": "sha256-3u98BRDHtueYqjw/ys82A1tlYQDoXr+Bi5uHq14VHjk=",
+   "pom": "sha256-dy/iDac830SC+YdR7pu4OWpHztwjF3fng+F94U+WKIo="
+  },
+  "org/springframework/boot#spring-boot-starter-jdbc/4.1.1": {
+   "jar": "sha256-xRsoo3kxaL/4N+6pCxrmQe/Doo1s25gN0rCyMJFOk+4=",
+   "module": "sha256-JhKzCeryWJevPtXGvDyEkutVZRT9NWO0Z+OnxzHDwyw=",
+   "pom": "sha256-QqO5GSb/bpWCTZPn4CtTbNl5xDwOZPaMCc5KRAX7Reg="
+  },
+  "org/springframework/boot#spring-boot-starter-logging/4.1.1": {
+   "jar": "sha256-jsp9cshDT1w7k1OFxlbNUzf0c0NL28tJE7Ozo0iX0Xg=",
+   "module": "sha256-9K45bHLNyug1o7P5/4XaPl0jSS4me/rXKCJVvlnJScI=",
+   "pom": "sha256-wFhVfkNinO13yo4hUgLZuIiejFo8HCtj7zr8NYRWo2A="
+  },
+  "org/springframework/boot#spring-boot-starter-mail/4.1.1": {
+   "jar": "sha256-uafOjKmh/qVXn6TBz2b7c4hsDRu31v5mAV5V3DsjDsY=",
+   "module": "sha256-iqaFvGAzzsvsruh2AROtn78Z2ikIzN76MKlcrOjdGKQ=",
+   "pom": "sha256-gXwP5E0MdKxkYoSL8Ny06gH2Zs1vq3xUJYEOKIqeyFI="
+  },
+  "org/springframework/boot#spring-boot-starter-micrometer-metrics/4.1.1": {
+   "jar": "sha256-rTTONTWoKzkg7+p/nF1jIt5ISWnzq1+m2gUDDt18FNQ=",
+   "module": "sha256-xJurzu3gUUHh8yIJgaO6T6jd/dZSQWVZPJqmbco3HRQ=",
+   "pom": "sha256-ie8nA0RmMWOttMyJpF+++x36I/e903LWVqsL9Kd9ojI="
+  },
+  "org/springframework/boot#spring-boot-starter-parent/4.1.0": {
+   "pom": "sha256-FltWw+j7dedvJ1PMVKeOWskFbaYR5vuq0sQz7F0hF5o="
+  },
+  "org/springframework/boot#spring-boot-starter-security/4.1.1": {
+   "jar": "sha256-OGKIdbdcvta6RkLzsKS69HNb1PgrSUUOSuWl5NG3tKk=",
+   "module": "sha256-h24TNBF8+lpbEOcL8jVILx/PT5RCSbz/GEBbc1YxF6A=",
+   "pom": "sha256-N+wVPJsqtN2eliA1hj7C8VOGEcEb6ROJgh5kFdaXhr0="
+  },
+  "org/springframework/boot#spring-boot-starter-test/4.1.1": {
+   "jar": "sha256-N7rst/32vV/8H4gyCwTqFm2g4K8LIrNbyhfUi7x6XR4=",
+   "module": "sha256-RViNflZjjnoJR9gVq4a5XnNe5x21QLdJ3L7moPouPsA=",
+   "pom": "sha256-/GHnwE7eGJNT2AqPwpaDfWyXAx7KyPEQeqVd2dbCpbc="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat-runtime/4.1.1": {
+   "jar": "sha256-WA8Nmp0Coabjh2QOQir0L5298wKDbVYuxZX9srMaHCk=",
+   "module": "sha256-QWZ4HGwEhsp6BHnCGln9xoi3F/e37F5bVCyIkMG8Lws=",
+   "pom": "sha256-06YUbH0VRD5Eoeu7a9Dcz5jEkBUN8tkhO1XFzGSWiyY="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat/4.1.1": {
+   "jar": "sha256-8iTYUEvjtBOCXuhe9UmnsVmO6FEuBixr1d3OEEPNOIo=",
+   "module": "sha256-eleNR4kUHSvpUrZ4kbuoDLWif5o/IBdl591RyQ0VoUc=",
+   "pom": "sha256-yudMNhWiUE0InLyPsFuHFU2+ziGkShThgAIxRRXOkQ0="
+  },
+  "org/springframework/boot#spring-boot-starter-validation/4.1.1": {
+   "jar": "sha256-+G7dC6N35n8VSTWdk2dW5yfSOUS0OZ12gkYrZxfQ3tY=",
+   "module": "sha256-XlA8b6g1kL09GUP5WbkZAaNjgN+UNNpBfjkAu3RznZ0=",
+   "pom": "sha256-UPtsaXBi+eZYt+S+9kA4BZSgCYtRnRMLZDV4VI2mhzc="
+  },
+  "org/springframework/boot#spring-boot-starter-web/4.1.1": {
+   "jar": "sha256-hA0sz6iUW7veUmEh97u8B1uYyBb+wYjAxfibewW+XiE=",
+   "module": "sha256-Hm+aTd0a8pMvAiWFn3vfrIlIINvbMNnM3GnohmN4t7g=",
+   "pom": "sha256-ql90DS2PtaoW/y6yXvchwIlx5gd4rNhRfOYF9xU+HIw="
+  },
+  "org/springframework/boot#spring-boot-starter-webmvc/4.1.1": {
+   "jar": "sha256-Suw+299jF/7+I9sbmJ2LuhQ6RaUcH8MjRhRuzr9n1iU=",
+   "module": "sha256-RB6wBKpGzPCXTpxisFzC6yxjkGUC8tNLSl2mlQa+vOQ=",
+   "pom": "sha256-t/5DtWELCz3VUhz0LXuj6Oq9atPnhUYtolAzi2K6FFU="
+  },
+  "org/springframework/boot#spring-boot-starter-websocket/4.1.1": {
+   "jar": "sha256-qyCJl4yEBGIoGXmXntrsvAQLVaxPybZzpc5IwyX/Tt4=",
+   "module": "sha256-nH6RyPmCrTGpzwKnUJkh/hWc+U2Qn6KVAkMZgY7Hazg=",
+   "pom": "sha256-GhST6YeA/TuJSu5w8f6pejHVyh18qyMAbW5NaJYZcjM="
+  },
+  "org/springframework/boot#spring-boot-starter/4.1.1": {
+   "jar": "sha256-3lst0oQA7aIJFP1KYFTQwgHmjS5N41olpNifBUzMLmM=",
+   "module": "sha256-xakJ2oHeToIss8TPPwkUpzky5VNqZCM11G9XfCACc9A=",
+   "pom": "sha256-rI05mPY+cp2dgR0LorLQfB6Wh6ogK6M9ID9BtrpHIbY="
+  },
+  "org/springframework/boot#spring-boot-test-autoconfigure/4.1.1": {
+   "jar": "sha256-/K4QO7LKZSJvIluEayELoZ+/xCvewb9wCdMIO664Gbg=",
+   "module": "sha256-4paLBnSeOp6GkUndrZ4bMKOP+5+JLUviJFZcV7bDBCs=",
+   "pom": "sha256-YecNpH/fG6+FS3q5GYxryrqybhp2a4rjwrZINi0d6ok="
+  },
+  "org/springframework/boot#spring-boot-test/4.1.1": {
+   "jar": "sha256-wW78zq98D3//bCy6xboefkfuaLrMakRvit/gf/5OpXk=",
+   "module": "sha256-UJeS/BjPt1k5yvASKMDqU0W0garlQAC57V3txYGEoGM=",
+   "pom": "sha256-d8pXlYwlPP5KkwTHn6o3F9fJQ9zooehLrJ7ONHC0juY="
+  },
+  "org/springframework/boot#spring-boot-tomcat/4.1.1": {
+   "jar": "sha256-F/ZWKeTrPJecBXK2m1fWMLsS5khp6ddSCt3apnNCVrY=",
+   "module": "sha256-1dW6rtzSmf0UqCx2FJUOcwZANUTXGikRRR1FeM7u2Zs=",
+   "pom": "sha256-jsf3k56NfL2ZOlF16qFglnL+AQQNqpLhFiOuYIxq/Ek="
+  },
+  "org/springframework/boot#spring-boot-transaction/4.1.1": {
+   "jar": "sha256-5/L61P5lv2qvGxpTimihz2mYittVj0oPwJkqi+T932Q=",
+   "module": "sha256-0eIb6WyYMFuenJFzbF/i0SajjHW1oT2AXYFV88wPI9Q=",
+   "pom": "sha256-NzY74ndVZsj3D+DmRGvUP3Nzb5SmkXsvR6UdR6pOqqg="
+  },
+  "org/springframework/boot#spring-boot-validation/4.1.1": {
+   "jar": "sha256-wlRqgba3o59R2InJkEfyRWfkso0XF/tTpl6TJ8/ENvE=",
+   "module": "sha256-sjl467JRn1DP2JLBH5JZU4URlwtcuOew4QRRNFsqDbI=",
+   "pom": "sha256-hVgT5vKTnsLFzKJmfesiJBaE+xhhSnPDjsYNHqkkMFY="
+  },
+  "org/springframework/boot#spring-boot-web-server/4.1.1": {
+   "jar": "sha256-aRL7H99/ZXphrAUHYPqDX7HnSWOZKRaX4pAfgoh6T+4=",
+   "module": "sha256-dvIFwaoV50+yM880ATx9msc14i5jX50xBgtgiGqemic=",
+   "pom": "sha256-pgTcqEWfWR31Pkv54GYRsoDL49+UuDzLcj8n5WhkZZg="
+  },
+  "org/springframework/boot#spring-boot-webmvc/4.1.1": {
+   "jar": "sha256-nwjB+5OMRahpP+xfMGW+OsogOUinq01WsGREmG91prI=",
+   "module": "sha256-2qvYmJRidG0Cd8aB+C7L5+BOinp4NjlFvcRYez/DURo=",
+   "pom": "sha256-U0B21n6Nx/+Tks2ZUbrfmNvPHpVELTiXHE71K44O1ME="
+  },
+  "org/springframework/boot#spring-boot-websocket/4.1.1": {
+   "jar": "sha256-N8P/39eEQBdnVKk+rxBdnkQ95KPMG8Ko1Ryt8/xtyw4=",
+   "module": "sha256-iK5chOP6FSNpMFwo1MfWHTIkRCvF413CvgX/Sr/b0As=",
+   "pom": "sha256-C/xrzN8HsPQJ3nDR0d2//FuBlwXC6KnmUyNKBO4X79o="
+  },
+  "org/springframework/boot#spring-boot/4.1.1": {
+   "jar": "sha256-DZK1MrHUAgZA5y14wxrxdcI9uODd1FuBhVt/30yccPA=",
+   "module": "sha256-D6cqF/wGuMUR05hI1wgsJJRG+ML6iIUo+65rMhT1LDE=",
+   "pom": "sha256-nxVIY6qpo9/JjeTGvln+to+jpZSjBd1lkbLtnMS5qAs="
   },
   "org/springframework/cloud#spring-cloud-dependencies-parent/5.0.0-M1": {
    "pom": "sha256-Lf2aaDW5iJ7XybLcWdIAEQCD0j6E0IzaMVJ2Jyt75Qc="
@@ -1819,96 +1818,87 @@
   "org/springframework/cloud#spring-cloud-function-dependencies/5.0.0-M1": {
    "pom": "sha256-gt5B2VMyoF5jrzBFMiNZFYmxYgQQLWiEJ51W0SLNrm8="
   },
-  "org/springframework/data#spring-data-bom/2025.1.4": {
-   "pom": "sha256-d/QM/SSZmBJyRoe/zOJMWNGtCf8BiwpprL8Og7jC6VA="
-  },
   "org/springframework/data#spring-data-bom/2026.0.0": {
    "pom": "sha256-tWIZlWl9B8gBfY7fTxVzOlwlhAtQ/+BYdnK7TL/QFgM="
   },
-  "org/springframework/data#spring-data-commons/4.1.0": {
-   "jar": "sha256-yeQdRbMKrMDOUMRCbwZQo1RMBmq11tAwSEDm+Hg4jFw=",
-   "pom": "sha256-/IkMIOW5R7zcT/yqx2MZZj/E63BCH/b1IAamleMoLVU="
+  "org/springframework/data#spring-data-bom/2026.0.1": {
+   "pom": "sha256-QRWEe481xo2cvC+0AbQr9Go3vEM7XJ7yLSNwo7w8QG4="
   },
-  "org/springframework/data#spring-data-jpa-parent/4.1.0": {
-   "pom": "sha256-3+SknJLPRxTDuJvFIY887KRJbHF/V3/PFxqQo9z8qDY="
+  "org/springframework/data#spring-data-commons/4.1.1": {
+   "jar": "sha256-zyo/m/q+/KGowsDwplw5PZ/4Owyxz3twWsysGKbtDuQ=",
+   "pom": "sha256-eng0Ohxign/+r1aWgU6EQSi6VGLZXPeIOPb0qYAH7lc="
   },
-  "org/springframework/data#spring-data-jpa/4.1.0": {
-   "jar": "sha256-YLcrBRP67LPvUfU/NddN5osZOvBtx8HGa1TiZXYrrWY=",
-   "pom": "sha256-twJpuAS/zpARoUyTQiwbVZI0DVOSzNayJNKJtCRCF+0="
+  "org/springframework/data#spring-data-jpa-parent/4.1.1": {
+   "pom": "sha256-C5vKG7ZmdltEB2JBnheFpK4AOoxOlUrVkhkDeJLEJs4="
   },
-  "org/springframework/data/build#spring-data-build/4.1.0": {
-   "pom": "sha256-BlspJv+e5WHViTa9lZsoNOINVqr0w5Y9CQIszyQsfTw="
+  "org/springframework/data#spring-data-jpa/4.1.1": {
+   "jar": "sha256-6QGRuNnxxak5jbBYdGDx9AAuD+T/JnMh7ToQf3/sRuE=",
+   "pom": "sha256-NrmqxxXOPAY3jjUNwaaSFLo7WKiokXmV6qB8z5sQ+L4="
   },
-  "org/springframework/data/build#spring-data-parent/4.1.0": {
-   "pom": "sha256-k/Y6yzGUHGqSngc/7zjzjd/UEc9oXOOVzwgedXXooyc="
+  "org/springframework/data/build#spring-data-build/4.1.1": {
+   "pom": "sha256-HW+KhJqCEtLSNXWNndZQoZf/kqvNdmN/vdRNwcUVOU8="
   },
-  "org/springframework/integration#spring-integration-bom/7.0.4": {
-   "module": "sha256-VA5J6C4Jx9QuBhLWz/mWkYuMOZUax4eQQcAqCy/cD5I=",
-   "pom": "sha256-0uUbT/h731STzSj1yzFtHJsYMyN++xV1dWyAcDqJbEE="
+  "org/springframework/data/build#spring-data-parent/4.1.1": {
+   "pom": "sha256-9qwowcQLlu0OWnA6khv6ez0ynHPJm9GJpNrSH2F+M6w="
   },
   "org/springframework/integration#spring-integration-bom/7.1.0": {
    "module": "sha256-k48hhMxiwEXKhpiAyoeK0SFvX7fRahGFXCSaqxUoV10=",
    "pom": "sha256-PsqKOT+5hlDTjxWm3RxGkhkotCbTdiLqlX24HXym4r4="
   },
-  "org/springframework/pulsar#spring-pulsar-bom/2.0.4": {
-   "module": "sha256-t83nr25wP0E4RcpY4Rk89hB2lqUdVBovyuyOLyDB510=",
-   "pom": "sha256-xiJHryMO47xRmiD7uZGXUC9UTcCEjhUFzglAsMFcgz0="
+  "org/springframework/integration#spring-integration-bom/7.1.1": {
+   "module": "sha256-P7QuLk+qB1g94O7omhzpU7M5270ZCjV4nzaYhf4cWFc=",
+   "pom": "sha256-wd2kZnV4hil/tUc654BuiV3JrNbY5mkDm3d16Q54BkU="
   },
   "org/springframework/pulsar#spring-pulsar-bom/2.0.6": {
    "module": "sha256-Qclxv81ot9Y0eVEcs6aN8rRB7Nz8ZDSpN58LrsVsSMg=",
    "pom": "sha256-D02UOIWZ51+NsgGcTJbBJ+uv8V7506aZ1jg+HiqdabY="
   },
-  "org/springframework/restdocs#spring-restdocs-bom/4.0.0": {
-   "pom": "sha256-EH2AOkSUKX9B+umiOryUgO5s/7suNvMwNgow1tZweiA="
+  "org/springframework/pulsar#spring-pulsar-bom/2.0.7": {
+   "module": "sha256-xBSYw/2J1aHfphdbl6pQZcqyMYVkGLdlfO2Y9HD5JCQ=",
+   "pom": "sha256-0MTwdytWxTiWLbbrMFK3SRaz6fXv+BNv3At/RU3GxSQ="
   },
   "org/springframework/restdocs#spring-restdocs-bom/4.0.1": {
    "pom": "sha256-J0Osj/zbugft4d+/8vsWf6OWlwB1F7RsDUi+yJotnGI="
   },
-  "org/springframework/security#spring-security-bom/7.0.4": {
-   "module": "sha256-IGHRbZIcWfeguZwYX8SS4sPr2xJdmxUKmOZ3Cj2j8Fk=",
-   "pom": "sha256-BlSaYT3cB0LHi3NyVnFlU+3Ae1QVDJdFFAn/ksxSF70="
-  },
   "org/springframework/security#spring-security-bom/7.1.0": {
    "module": "sha256-XRatN+rdnzQYv2gyleyGMtFlb64skj0rMps5bALOc/Y=",
    "pom": "sha256-utx91eTAUQJf5qeBwhdlPqtb8ohWN1Q4Km4vVmtKfsM="
   },
-  "org/springframework/security#spring-security-config/7.1.0": {
-   "jar": "sha256-MjQDW7XM1FqTZ85SZyPWuNpQHFw/cltUqYNU+SLC6Xg=",
-   "module": "sha256-Od1xI5+fOEj0Qw72fjE0e4ymS5Nb7gj3vbsfuNbyGso=",
-   "pom": "sha256-0E/9ePcmYA2+aHH0nzc8vI9weKJPJ6Pqfa3q/7YqKn0="
+  "org/springframework/security#spring-security-bom/7.1.1": {
+   "module": "sha256-D+7Ty2ZsmLtxUhK3ZWvca5mjv1i2JWvhxUk3C6sNl4A=",
+   "pom": "sha256-eDTdJYFopfmk0pkqos/SpLlTL0YHuT/7YylGET/WF5E="
   },
-  "org/springframework/security#spring-security-core/7.1.0": {
-   "jar": "sha256-+M7M6eZduf6epCypKwTW5OQyD/nUkqpgt1NxbqOXJiw=",
-   "module": "sha256-asBj/koe5Whre4pnkjpiO+AUo3aEU1+f7mswldrSA14=",
-   "pom": "sha256-9fQrZOsL5JgccbycGs/Wme1PxAQcnoLk16IUKlrsQ3M="
+  "org/springframework/security#spring-security-config/7.1.1": {
+   "jar": "sha256-H5R8hT8UyrdlY0ZO4i5y9mcvORPbUmR9L10d9fKx5aU=",
+   "module": "sha256-1vjhRDAlJfsuUzzHEEj3+gOQy94TNxIwCAa0+pPk1Lc=",
+   "pom": "sha256-iX3dEztNAwpM3hCb1ak6bDLAdEb1MAaM9IsGJokeJ2U="
   },
-  "org/springframework/security#spring-security-crypto/7.1.0": {
-   "jar": "sha256-b2lXVIooRRcS5TuUo+dwV3NbL87ATJnKbdVVtXRFOpg=",
-   "module": "sha256-DhMFtzYGIkgesYkQuTbscupOB9bENqSnTP7KZQUn9D4=",
-   "pom": "sha256-iREru9C4OdjVVA0g3JwdE3RiBpi+1u6C/TnA9GFjBKE="
+  "org/springframework/security#spring-security-core/7.1.1": {
+   "jar": "sha256-mKUBG6p43zb7GE5s4OjghsqaZPzdjxYcCpZHWjoJB70=",
+   "module": "sha256-qxvsVf8QPDJafCrfjIuSSsbcuN+hlkPGyWvYlkYrXOw=",
+   "pom": "sha256-rOSSo81oAvSvgAmvMahYLxlz2WruTnhIgjNZ2TvAisc="
   },
-  "org/springframework/security#spring-security-web/7.1.0": {
-   "jar": "sha256-He7mEhBM6F7IFQdrgFeM2OgsBwZ+EiBo8J+/74YLPLE=",
-   "module": "sha256-PWMyBXJFNfPbxjPq19VGleHGhw8K69sblNJMPtnwNUg=",
-   "pom": "sha256-UtpFdM4OTLYwJ5mvWw+BZ5LFwgfaeCNa2SS57dAlY54="
+  "org/springframework/security#spring-security-crypto/7.1.1": {
+   "jar": "sha256-bouyM3+syr0wYm+RftHSv6nd6YIim2s3O2RNGgFjVAM=",
+   "module": "sha256-bPBNjSQD0dDpTkBeUv1aMELlRKP8+xiX949l9ww6eMQ=",
+   "pom": "sha256-FCS4/Sf9R6yfZEzaC3Rnpu7hNsIs3faJzS+yUFGPfZM="
   },
-  "org/springframework/session#spring-session-bom/4.0.2": {
-   "module": "sha256-6i2jVcbAc5nu3pKeMhMbWpvD5mbc/o7FgG2z1zXGjBE=",
-   "pom": "sha256-8R6IT35xhqOEcte7Psot7AxTbeGMNQhmoagsUftrdcQ="
+  "org/springframework/security#spring-security-web/7.1.1": {
+   "jar": "sha256-3s4TSiMyyXaiyU7PE/gWxk6Op/ITl5VIWv5lX7oECPM=",
+   "module": "sha256-pXUxhak5NiJVzAAkrYHub518l0bgfO9bGI4N3oihTCw=",
+   "pom": "sha256-wpc/sWzatOOliyML3I2cteAio9CcLvxOwMrdH8oDouE="
   },
   "org/springframework/session#spring-session-bom/4.1.0": {
    "module": "sha256-7VUQz8+ECwEdlRtfCL5cyo625o2N4bfipjItzu9Sw48=",
    "pom": "sha256-qC474fL2CMW77cW7c+hYp2jXhbE9FfNL85VKdHjenZE="
   },
-  "org/springframework/ws#spring-ws-bom/5.0.1": {
-   "pom": "sha256-S60ZSF7GYQ3PFLJdIXRCZ+jKlfVEQl6bfks3jKDmWz8="
+  "org/springframework/session#spring-session-bom/4.1.1": {
+   "module": "sha256-YEM156WjtXqOnXfjvaZIbfnouA54LHK9MjFbh+qruLk=",
+   "pom": "sha256-h5rbzwMvK1o4w++h+7eOX0/ygLDVWmE3f3Hew0rXQG0="
   },
   "org/springframework/ws#spring-ws-bom/5.0.2": {
    "pom": "sha256-HjV6geeM2GIPI7+V08ZsGicZ/lRE3q4Q8kMKys2r2W8="
   },
-  "org/testcontainers#testcontainers-bom/2.0.4": {
-   "pom": "sha256-Ua73WDIROPjgGuJ2k4FJLj66Aew2jgM+yAgcHYchStI="
-  },
   "org/testcontainers#testcontainers-bom/2.0.5": {
    "pom": "sha256-u7oTdgIfv04UZjph8QzRr/FKXXT7VfGhS+b9beg9fu8="
   },
@@ -1930,36 +1920,36 @@
   "software/amazon/awssdk#aws-sdk-java-pom/2.21.1": {
    "pom": "sha256-CtaQyeHoWC81+y8gPj+2POToxGsLRNxVja1U9Wia/70="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.44.9": {
-   "pom": "sha256-tz7olke/St2cFf8pI/6g4KF+JkImqMqBZKaaI6a1/nA="
+  "software/amazon/awssdk#aws-sdk-java-pom/2.53.1": {
+   "pom": "sha256-IA5RzLDrT0XrhGkbTij6o0NGR3O/ka/1bANAirfO8LY="
   },
   "software/amazon/awssdk#bom/2.21.1": {
    "pom": "sha256-NeOKrfa2CjN8mPxV2RpXfCtUfvFZNKF8LH+k5LnRIx4="
   },
-  "software/amazon/awssdk#bom/2.44.9": {
-   "pom": "sha256-yWgMR9THzK/PyFTnTgeu9DUejRvFf+hp7xAdj89F9DY="
+  "software/amazon/awssdk#bom/2.53.1": {
+   "pom": "sha256-57Ge8BcoLYogIRxsh4zq1oe+RjSm35bBkDLe+lL2TAc="
   },
-  "tools/jackson#jackson-base/3.1.4": {
-   "pom": "sha256-fZGrdBvITsjqRhIwgROkBPRd1xuRQzmF3SxMeErwVHk="
-  },
-  "tools/jackson#jackson-bom/3.1.0": {
-   "pom": "sha256-q/kLZkKDprTs0W18o+KzGmxcxJXBB5p3mSVJxIKUILg="
+  "tools/jackson#jackson-base/3.1.5": {
+   "pom": "sha256-AxN2LAxUr6+FtMD4YWWBTMvn1OcLPhOuNL0VF3COzrk="
   },
   "tools/jackson#jackson-bom/3.1.4": {
    "pom": "sha256-LDuEZyWVFPJJQewb1DhjxhKQRfZTrQamcAJaqEgekE4="
   },
-  "tools/jackson#jackson-bom/3.2.0": {
-   "pom": "sha256-2ZTDY+oEzzg0BfcYgL3/j/C/elMXjjNb5a7Lx+N9s6o="
+  "tools/jackson#jackson-bom/3.1.5": {
+   "pom": "sha256-FP29y7amAjytv/qtyHjWbFz5T1HIFiuf/vwlfnQkEvQ="
+  },
+  "tools/jackson#jackson-bom/3.2.2": {
+   "pom": "sha256-HWyoExFTQjGzTacfDIsrCLCIgzMGnVbtsFucXAD1HCk="
   },
-  "tools/jackson/core#jackson-core/3.1.4": {
-   "jar": "sha256-O9oc1u/wqNR738rq58K9UxHWyO1JTvXz5RApu0Sqm98=",
-   "module": "sha256-t/NF4XpYsftSDAuQZyDzpMvBXRyYv6FDvArcO+C6p1k=",
-   "pom": "sha256-2GpjpOxPevlSwYut5dXMIPSHMD0GZbPtS8bABzxzRXE="
+  "tools/jackson/core#jackson-core/3.1.5": {
+   "jar": "sha256-lDG3+iZzu7YYwR2GX+FeEyIv0YKiFP+ZjLflav2PNdI=",
+   "module": "sha256-1L5h2egYzoZUy3b6k48FwvcWazK8o/k3p5nh6np/nSs=",
+   "pom": "sha256-0Fwfn0NoZjBtJrj0gs5JUH0qX14IFuOgfzUJa5+D4bo="
   },
-  "tools/jackson/core#jackson-databind/3.1.4": {
-   "jar": "sha256-FANL/fOStuvsG0u2wd4p1gTwqpclElmhnV8Zr4cZuyA=",
-   "module": "sha256-ZoAHTAVpGtIDrwTR75vofiBRIUuPBWTf2qyg169/qqA=",
-   "pom": "sha256-BXInoHzUStFT+ofbvYIqWJzAb19dIvuJIYkB1kuM7KQ="
+  "tools/jackson/core#jackson-databind/3.1.5": {
+   "jar": "sha256-OiM42Zb9MFZ5HfjTNfqbqKYqcG7UJF7PgbPlg9830Io=",
+   "module": "sha256-oC3NjCPkdisob+NIgeEHNiwiPfqLXeazI25j9Yc94BQ=",
+   "pom": "sha256-k26Jl7VJ3lYhJUPCq/npH7oJRr5RSvqVbXFMLcKeosg="
   },
   "xmlpull#xmlpull/1.1.3.4d_b4_min": {
    "jar": "sha256-sJwRCKVhtPqSr7EFxJ9mVUt0Sw+CHBrJuS+ft8OssX0=",
diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index 3c849cc2b9a8..8ba1fb4158be 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -21,16 +21,16 @@
   pnpmConfigHook,
 }:
 let
-  version = "3.2.4";
+  version = "3.5.0";
   gradle = gradle_9;
   src = fetchFromGitHub {
     owner = "grimmory-tools";
     repo = "grimmory";
     tag = "v${version}";
-    hash = "sha256-RiERszsb/oGsXja6EWoGSVGQ0T2KIfWBXqnDOFcoiQU=";
+    hash = "sha256-j9VXtqWLc13qVn89T1OmLQcAlhTP4w8AmOZINqhtNa4=";
   };
   meta = {
-    description = "Grimmory is a self-hosted digital library for people who take their reading seriously.";
+    description = "Grimmory is a self-hosted library for your ebooks, comics and audiobooks.";
     homepage = "https://grimmory.org";
     maintainers = [ lib.maintainers.kraftnix ];
     license = lib.licenses.agpl3Only;
@@ -48,10 +48,10 @@ let
     __structuredAttrs = true;
 
     pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src;
+      inherit (finalAttrs) pname version src pnpmWorkspaces;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-S/Q4+kSOIrL7JSebH0XWGCCMaegre9Fx63RbuIs5P9s=";
+      hash = "sha256-wOldjA3z+KknkGjLJKz4J0ddWnP3DN/x6jSVuKgI35I=";
     };
 
     nativeBuildInputs = [
@@ -60,13 +60,15 @@ let
       pnpmConfigHook
     ];
 
+    pnpmWorkspaces = [ "grimmory" ];
+
     env.NG_CLI_ANALYTICS = "false";
     env.CI = "1";
 
     buildPhase = ''
       runHook preBuild
 
-      pnpm -C frontend run build:prod
+      pnpm --filter=grimmory run build:prod
 
       runHook postBuild
     '';
@@ -86,9 +88,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "grimmory";
-  inherit version;
+  inherit version src;
+
+  patches = [
+    # gradle.fetchDeps fetches jacoco 0.8.15 instead of 0.8.14
+    ./patch-jacoco-version.patch
+  ];
 
-  src = "${src}/backend";
+  sourceRoot = "${finalAttrs.src.name}/backend";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -97,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     gradle
     makeWrapper
     jdk25_headless
-    grimmory-frontend
   ];
 
   buildInputs = [
@@ -108,10 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mitmCache = gradle.fetchDeps {
-    inherit (finalAttrs) pname;
+    # inherit (finalAttrs) pname;
+    pkg = finalAttrs.finalPackage;
     data = ./deps.json;
   };
 
+  __darwinAllowLocalNetworking = true;
+
   env.APP_VERSION = finalAttrs.version;
   env.APP_REVISION = "nix";
 
@@ -120,10 +129,14 @@ stdenv.mkDerivation (finalAttrs: {
   gradleFlags = [
     "-Dorg.gradle.java.home=${jdk25_headless.home}"
     "-Dfile.encoding=utf-8"
-    # NOTE: this doesn't correctly embed the frontend
-    "-DfrontendDistDir=${grimmory-frontend}"
   ];
 
+  preConfigure = ''
+    cp -r ${grimmory-frontend} frontend-dist
+    chmod -R u+w frontend-dist
+    gradleFlagsArray+=("-PfrontendDistDir=$PWD/frontend-dist")
+  '';
+
   installPhase = ''
     mkdir -p $out/{bin,share/grimmory}
     cp build/libs/backend-${finalAttrs.version}.jar $out/share/grimmory/grimmory.jar
@@ -141,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = writeShellScript "update-grimmory" ''
     ${lib.getExe nix-update} grimmory --src-only
     ${lib.getExe nix-update} --subpackage grimmory-frontend grimmory --no-src
-    $(nix-build -A grimmory.mitmCache.updateScript)
+    $(nix-build -A grimmory.mitmCache.updateScript --no-out-link)
   '';
 
   passthru.src = src;
diff --git a/pkgs/by-name/gr/grimmory/patch-jacoco-version.patch b/pkgs/by-name/gr/grimmory/patch-jacoco-version.patch
new file mode 100644
index 000000000000..e9e9e25f5764
--- /dev/null
+++ b/pkgs/by-name/gr/grimmory/patch-jacoco-version.patch
@@ -0,0 +1,19 @@
+diff --git a/backend/gradle.lockfile b/backend/gradle.lockfile
+index 588e26912..2ddad7fb5 100644
+--- a/gradle.lockfile
++++ b/gradle.lockfile
+@@ -91,10 +91,10 @@ org.hibernate.models:hibernate-models:1.1.2=productionRuntimeClasspath,runtimeCl
+ org.hibernate.orm:hibernate-core:7.4.8.Final=compileClasspath,productionRuntimeClasspath,runtimeClasspath,testCompileClasspath,testRuntimeClasspath
+ org.hibernate.orm:hibernate-platform:7.4.8.Final=compileClasspath,productionRuntimeClasspath,runtimeClasspath,testCompileClasspath,testRuntimeClasspath
+ org.hibernate.validator:hibernate-validator:9.1.3.Final=compileClasspath,productionRuntimeClasspath,runtimeClasspath,testCompileClasspath,testRuntimeClasspath
+-org.jacoco:org.jacoco.agent:0.8.14=jacocoAgent,jacocoAnt
+-org.jacoco:org.jacoco.ant:0.8.14=jacocoAnt
+-org.jacoco:org.jacoco.core:0.8.14=jacocoAnt
+-org.jacoco:org.jacoco.report:0.8.14=jacocoAnt
++org.jacoco:org.jacoco.agent:0.8.15=jacocoAgent,jacocoAnt
++org.jacoco:org.jacoco.ant:0.8.15=jacocoAnt
++org.jacoco:org.jacoco.core:0.8.15=jacocoAnt
++org.jacoco:org.jacoco.report:0.8.15=jacocoAnt
+ org.jboss.logging:jboss-logging:3.6.3.Final=compileClasspath,productionRuntimeClasspath,runtimeClasspath,testCompileClasspath,testRuntimeClasspath
+ org.jetbrains.kotlin:kotlin-stdlib:2.3.21=compileClasspath,productionRuntimeClasspath,runtimeClasspath,testCompileClasspath,testRuntimeClasspath
+ org.jetbrains:annotations:13.0=compileClasspath,productionRuntimeClasspath,runtimeClasspath,testCompileClasspath,testRuntimeClasspath
