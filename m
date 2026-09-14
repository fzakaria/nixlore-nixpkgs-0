From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schildi-revenge: 26.08.08-1 -> 26.09.12
Date: Mon, 14 Sep 2026 21:11:45 +0000
Message-ID: <563338.patch.9f2a4623aba4@nixpkgs.nixlore.dev>
In-Reply-To: <563338@nixpkgs.nixlore.dev>
References: <563338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563338/commits/9f2a4623aba400e24801001cd0a65fe6674f39b7
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schildi-revenge/deps.json   | 2926 ++++++++++---------
 pkgs/by-name/sc/schildi-revenge/package.nix |   14 +-
 2 files changed, 1509 insertions(+), 1431 deletions(-)

diff --git a/pkgs/by-name/sc/schildi-revenge/deps.json b/pkgs/by-name/sc/schildi-revenge/deps.json
index 358eca934bfb..41f49ec08180 100644
--- a/pkgs/by-name/sc/schildi-revenge/deps.json
+++ b/pkgs/by-name/sc/schildi-revenge/deps.json
@@ -41,11 +41,19 @@
    "module": "sha256-KsL3EG4S8mNCW0pN/ICYlEf7iVZ1/pAthnWap0/RK30=",
    "pom": "sha256-/leyKEF/TXxneQPcYftKfPmT1gNJneJtjYET5HfMTxs="
   },
+  "androidx/annotation#annotation-experimental/1.5.0": {
+   "module": "sha256-tQplfZR1b2kEq6oAWH+bmbIj8PbmNj2l4ZMD6cM/ov8=",
+   "pom": "sha256-epRZU5mTHCWkn5r5PapOl33C03VFjk50u40168tRhI0="
+  },
   "androidx/annotation#annotation-jvm/1.10.0": {
    "jar": "sha256-3dBy3btVMXjiBVF853ey8Fqp5BKYLZ7LTu3HTxIS9pc=",
    "module": "sha256-Qq/KN0GUJz5AZ7k3z8RHvTyMT9RB9B1E+VQFDf1hBt0=",
    "pom": "sha256-XuzgkDtIEKodqFQU3EwnRgRth4pUOqEt1PH+dBcfdQY="
   },
+  "androidx/annotation#annotation-jvm/1.8.1": {
+   "module": "sha256-yVnjsM3HXBXv4BYF+laqefAz45I44VBji4+r3mqhIaA=",
+   "pom": "sha256-1JIDczqm+uBGw6PeTnlu7TR1lXVUhqZCc5iYRHWXULQ="
+  },
   "androidx/annotation#annotation-jvm/1.9.1": {
    "jar": "sha256-HjQ5F+vye6lv5NxSscrX/TK3OPvGNVu2zVs7MF1yEtA=",
    "module": "sha256-A/tlkXfIYY5HQlklwRvJHzhHA+omwmW+myXNeSkrURw=",
@@ -72,6 +80,9 @@
   "androidx/annotation/annotation-experimental/1.4.1/annotation-experimental-1.4.1": {
    "aar": "sha256-a9THx0dvgmDNO9u4EYNYPpP8n3kMJ96n3DFBgcv4eqA="
   },
+  "androidx/annotation/annotation-experimental/1.5.0/annotation-experimental-1.5.0": {
+   "aar": "sha256-ArCkJWYY+FOGyS5c7BZtx/MAggiIopAiejwMZbgsuzY="
+  },
   "androidx/appcompat#appcompat-resources/1.7.0": {
    "module": "sha256-18ygtVPsEJ7yCscK5kOPWE/Gu16yaaf1tAmOAsbWh/k=",
    "pom": "sha256-u/Kluax4kEydp5LhZzF5MnT5X7SmEjBxkUCz4O9za6o="
@@ -104,6 +115,10 @@
   "androidx/autofill/autofill/1.0.0/autofill-1.0.0": {
    "aar": "sha256-yUaPVuBQBuoVGkJsVJV80Hmbi4OledKEbdIgYfM+Xs0="
   },
+  "androidx/collection#collection-jvm/1.4.2": {
+   "module": "sha256-qtazU2wPDlcKpzPVFB1w+mubOt03D3OjEcpMpd7iVEg=",
+   "pom": "sha256-rbs3nisWDwjmPjQa0Eu8xwM/bYaOxRrBHkM0ZCpOOe8="
+  },
   "androidx/collection#collection-jvm/1.5.0": {
    "jar": "sha256-cLNZJOS6vN/6N9Dlde4DnFai2XEjNCYkxItgMjNwQ0E=",
    "module": "sha256-3eheKSUJIxtUcbsJG1dQmdT0MWHrKB6HOFA4oBYQcuY=",
@@ -129,63 +144,74 @@
    "module": "sha256-v+t72E8/fdp71ztnCdSh9h9aN/hDcouuCKBn49+aCu8=",
    "pom": "sha256-LWXI0LNtS0+q3ESv+breI9hx1xWe7fKz8C2AKzS3elc="
   },
-  "androidx/compose/animation#animation-android/1.11.2": {
-   "module": "sha256-rvYyphtOF/+CyYGvVpzAK8G/d7J8roSwbkzbQIpdWxQ=",
-   "pom": "sha256-ka56+it4dejAYu0ZtCpYNRWl2SwtGpkjXkrPLPXlmXo="
+  "androidx/compose/animation#animation-android/1.12.0": {
+   "module": "sha256-Fj6IovkHYJTq1WN5txYLkM/ZX9eu4vAaM0y3Su48a34=",
+   "pom": "sha256-vfi/rJLCQa35lfSOd7P70OcYHnna046v8UUDl4XhcC4="
+  },
+  "androidx/compose/animation#animation-core-android/1.12.0": {
+   "module": "sha256-zJ4X4/cDqRQ5MXHEMMBiLQGyOiWs8wDEqG12grfcG+4=",
+   "pom": "sha256-JjQZn5P0fTonPWjpCjOanohkBGuXbLH4hSTY5ndvgJ4="
   },
-  "androidx/compose/animation#animation-core-android/1.11.2": {
-   "module": "sha256-YbXCv2BYgWKSiJ+Hd7XcyCMWTVMlTeY6AJaT5JQxwc4=",
-   "pom": "sha256-QP/GOWTB3xrvpY3nG2AJHXVC3maRqGMjmLlRYqqWnWE="
+  "androidx/compose/animation#animation-core/1.12.0": {
+   "module": "sha256-GgeSSL0RMQ0VfJbuMT56b1IMkLoP4GJbRcBZTABO7/g=",
+   "pom": "sha256-ZtVsJ/NoEcnG5KTQmeaBUgSreHiTeXFBIdQF3q19OY0="
   },
-  "androidx/compose/animation#animation-core/1.11.2": {
-   "module": "sha256-wnW8zE4K0YIJhM/Ttq2uSbwuVFD0lmlvdM9cf+zCdq4=",
-   "pom": "sha256-EOhVmCPzhXxcJGQ7vHvbgnMHN1GQbAPTVX7FSEfh8hY="
+  "androidx/compose/animation#animation-core/1.2.1": {
+   "module": "sha256-kIOsU60WL0Fn7PuJVGmUNQT0zWpiTmEpNqUgkUTFtr8=",
+   "pom": "sha256-U0E/flcvFBCTCCbWOgJ8cyiM5MEmlZHrxQOla6Fj91s="
   },
-  "androidx/compose/animation#animation/1.11.2": {
-   "module": "sha256-NIsbeSIlgiOhe2dj71cysAepvZmk1Db5FP0xLImOdco=",
-   "pom": "sha256-yQ+2AszF2+TiDodBHAJbDeK4Qtk9CT+c4vk2alqd5+s="
+  "androidx/compose/animation#animation-core/1.8.1": {
+   "module": "sha256-IJv+DWvIpwBZd2LGlE66QB8a6SDdf2+Vlzi7zj9N0dI=",
+   "pom": "sha256-tqTK5KNYF5kNfjcW9Yg25z+t6We3b2KVNSeXJFSMYgM="
   },
-  "androidx/compose/animation/animation-android/1.11.2/animation-android-1.11.2": {
-   "aar": "sha256-e6ziQR7qXFoXcW9FnRmuK609uOFd+ik/4SWAbvdBai0="
+  "androidx/compose/animation#animation-core/1.8.2": {
+   "module": "sha256-LsIabLiTp+tYUXch81/52O/7JuhccvQGJQTbxtORoaw=",
+   "pom": "sha256-9ry1AOKj+qY743Hs9dnR2MJp1OiXDKN9pwrYviIhqGU="
   },
-  "androidx/compose/animation/animation-core-android/1.11.2/animation-core-android-1.11.2": {
-   "aar": "sha256-pkgiwzFpSbgFCz9hqIeJGUsEn2X0RPjYubthg8KL9kc="
+  "androidx/compose/animation#animation/1.12.0": {
+   "module": "sha256-hwhI9k4DmjoVvJyf7i5K40CllpbOgDanQ3yxAbT1v24=",
+   "pom": "sha256-vyd2TuCvCPcfZDqBoZAgfbNMGgK9l7tpI+Ux0641gAw="
   },
-  "androidx/compose/foundation#foundation-android/1.11.2": {
-   "module": "sha256-6qKCVahAhxe2LrCmHNMktpSJHkaJwR2AwJQ3PeRR7Lw=",
-   "pom": "sha256-qGjpTc8wdLw5IRAdoOYXECahq3SEBi1QlL/wT0zeI98="
+  "androidx/compose/animation/animation-android/1.12.0/animation-android-1.12.0": {
+   "aar": "sha256-W+JPnUKDKkHk5bZfR3osuyZPZcaFM8GvszOpQsuP8TI="
   },
-  "androidx/compose/foundation#foundation-layout-android/1.11.2": {
-   "module": "sha256-8BPcZmNCnMK87mPKttpncqLfwhJkMaM9Q9F9whCbXHA=",
-   "pom": "sha256-28ffCVZJwys9W1in+wku8DCnbgq3pQse5P5r8BhiEFo="
+  "androidx/compose/animation/animation-core-android/1.12.0/animation-core-android-1.12.0": {
+   "aar": "sha256-A/JskOZe3XSmzTg2HuMSUz1JDKSZGlyDh0Wr2oR5j3U="
   },
-  "androidx/compose/foundation#foundation-layout/1.11.2": {
-   "module": "sha256-n1XOaelLqzL2iXElv3m+JEUTd7pJaiEfeZND2UCTU8c=",
-   "pom": "sha256-nCt+th0bOOiOWlGkQ/pmOHFZXyHFQxbFwuq1+kE6Bzs="
+  "androidx/compose/foundation#foundation-android/1.12.0": {
+   "module": "sha256-CtKGq1FZngOOO6i4/rVGf5KW15AyubL//SqVxsuhvso=",
+   "pom": "sha256-v48ljwZX7qIkpmPcRj9Dym98YYlzQvsHBmqYwSHhQdo="
   },
-  "androidx/compose/foundation#foundation/1.11.2": {
-   "module": "sha256-QoD2r41VMyT1tdKBNaDBrQB9/EtMjQWrv4IzpiyURZ4=",
-   "pom": "sha256-BORtqkQ7iBqL9F6k+UkU06KwRt8iJSnE3Dzias2AO+4="
+  "androidx/compose/foundation#foundation-layout-android/1.12.0": {
+   "module": "sha256-oXxTCGDQeQqBXr3e5cUL2TTR3PJhEEnAecTUqvdrYkM=",
+   "pom": "sha256-MIMbVTtX1VDbtIrtfKGtgRqB13lNfFro/d7GR8IQOlw="
   },
-  "androidx/compose/foundation/foundation-android/1.11.2/foundation-android-1.11.2": {
-   "aar": "sha256-oGJMM9ysSVxBiC/X6ERdEnK9FgrDiToopmzhT5T+3UU="
+  "androidx/compose/foundation#foundation-layout/1.12.0": {
+   "module": "sha256-rMDFERofDPuqfh54Xtcc0uQHbjBNsosuTIWQCkvhI6Q=",
+   "pom": "sha256-KJQJsCnxykGWp2p6nNqgPDWib1yzKl8A3bBH6P740zw="
   },
-  "androidx/compose/foundation/foundation-layout-android/1.11.2/foundation-layout-android-1.11.2": {
-   "aar": "sha256-Pp7jmd6n+4M03Otv7fXiD34vYZcZ9o6gVv7RFmVR7Ug="
+  "androidx/compose/foundation#foundation-layout/1.8.1": {
+   "module": "sha256-wkbH9NweLaFjvSy5kMqnqcECAstH0YmTZaFCm0qMmIw=",
+   "pom": "sha256-FGa4s3L2KRVLULaIWL5Wf9jfXG+0+n0ioVM7+F3ZRl0="
   },
-  "androidx/compose/material#material-android/1.11.2": {
-   "module": "sha256-DVpwWhZcSboT1vqFR6H/JdFyEeBjmWN0vj2uv8KcuIQ=",
-   "pom": "sha256-/YmzX+3b1F3z+G4/8cDktfLp5Dpv6iB+rot+uOB2WCg="
+  "androidx/compose/foundation#foundation/1.12.0": {
+   "module": "sha256-Y/FWRxsfk+gXQ3llBkrYgUxa/grnKEm9hDnw6HwoXJ0=",
+   "pom": "sha256-ETtmC8LyvayY4OhLcAOB0QcTQ5sOZwkj1a9jCeSPHyk="
+  },
+  "androidx/compose/foundation/foundation-android/1.12.0/foundation-android-1.12.0": {
+   "aar": "sha256-ZXwFRl7dro/3oeVaSmFbwm2pASg0pE4eQoLe61Sujqc="
+  },
+  "androidx/compose/foundation/foundation-layout-android/1.12.0/foundation-layout-android-1.12.0": {
+   "aar": "sha256-zDJuqule/jXW5yCuAfbppqRWSJx+WGi0sJcZ+2N5GGQ="
+  },
+  "androidx/compose/material#material-android/1.12.0": {
+   "module": "sha256-r6MHeeSGbHQC0wWq8rb8gurK009ed1FevmQvpFOrL2s=",
+   "pom": "sha256-dPhh1HZt7qNn0L2G19L91eg43fB2oeu/jV0g0T8jGf4="
   },
   "androidx/compose/material#material-icons-core-android/1.7.6": {
    "module": "sha256-eietGojQmSEqfhomiis0BXeFUrAtAgvl8Gprn2o+yUI=",
    "pom": "sha256-DyMnhhbx+raN5Ipg2UQGjelGROS3JucFqIHB53gJj9Q="
   },
-  "androidx/compose/material#material-icons-core-desktop/1.7.6": {
-   "jar": "sha256-tXKSIOJCEysisMAxejBP8WegXMaFw+nmSD1d/KNJX1Y=",
-   "module": "sha256-3V4DkVITF5NXN64zkNfZ1x4pIRfAJhXr07+lQ+GynvE=",
-   "pom": "sha256-RwvnoBxF5HQUAMHwK48zbaUqZDOx+o5mkvkdfuv9tKg="
-  },
   "androidx/compose/material#material-icons-core/1.7.6": {
    "module": "sha256-sRuDHpv+L6ZMeSiVb5/otZT4uPQLQliwmEAGKz9Wsr8=",
    "pom": "sha256-itunFh4OocV1LwuYYW7lKi2Jm5qgYHzzUA+lQyquXEo="
@@ -194,29 +220,28 @@
    "module": "sha256-YGlqfsGPzoI3DMbiFqT56yFgMth8q0A0LjNKdHI+vas=",
    "pom": "sha256-JdIXQwTDF55rO/3YzjzpXJCpLEvUro4Me5QeWBeEAGA="
   },
-  "androidx/compose/material#material-icons-extended-desktop/1.7.6": {
-   "jar": "sha256-Ct4LfVXLAIE217WLcRAM4Bfe24S+IK9toudrWLCQ9pk=",
-   "module": "sha256-XQdKkww2dUVbpWDkojgAD5CFUrTAqxvgwPXnCekzfjQ=",
-   "pom": "sha256-FOi4l0Lie+aPb6sQe+/3CleiqlGpk8CS776zCU0ymw4="
-  },
   "androidx/compose/material#material-icons-extended/1.7.6": {
    "module": "sha256-7NczNuE23rRe267g3qEPelSQHh54FcS9FicJeXmJN4M=",
    "pom": "sha256-rFSvA/qAXWNsC/pFi+Fqw1mL+7NtvsGA9loGGFA/o70="
   },
-  "androidx/compose/material#material-ripple-android/1.11.2": {
-   "module": "sha256-OdMbMNcRXtMCKRhs1Dc0/qlnjhGNYteVls99iTsz01I=",
-   "pom": "sha256-aRV+FeL78zFdmSnfHC5OsmAQRpWBE+oVVqObJl4iGwE="
+  "androidx/compose/material#material-ripple-android/1.12.0": {
+   "module": "sha256-blDn/OgAgAxJTHR0nsQWc2DJD7zGKmXaqKW2FrawUzw=",
+   "pom": "sha256-500DFJ0Lmlug/sntuyPjaG2KUi2LPnad6ePdCu1C/Gg="
   },
-  "androidx/compose/material#material-ripple/1.11.2": {
-   "module": "sha256-Tt2LlYqxto3KGNVr6zYaSItonJNr3f0ZSMzQew75qa4=",
-   "pom": "sha256-xxv4MkHdfziTB3Kfih5fBtYC97/snGuW1e56tndXMCw="
+  "androidx/compose/material#material-ripple/1.12.0": {
+   "module": "sha256-3bpe5m7x6ZLqTHyQktBqf+b84qBlAp3c6prwlxjYwAA=",
+   "pom": "sha256-nQdYM7Sg29WFARBDf70isu6P2Hgz/FT12cZVhFqYMQs="
   },
-  "androidx/compose/material#material/1.11.2": {
-   "module": "sha256-sz0Wv2sUFVrbY3+kbBMo3IDuld+l3qNIYvd3tHM8faQ=",
-   "pom": "sha256-fAYT/rTnGZBKKQFIXuIFne14KUISpekEh8CndD1/ebE="
+  "androidx/compose/material#material-ripple/1.8.1": {
+   "module": "sha256-RovmUvajmmzF8GUtVyfcFDshk5PuONZsjug2hZ50cRc=",
+   "pom": "sha256-lgWjaSYRn6BrVqA4UtV7x/tSAnI3y/CSjoUAq/t46PA="
   },
-  "androidx/compose/material/material-android/1.11.2/material-android-1.11.2": {
-   "aar": "sha256-lh2q9yy9CMw479u86NID2gNvN+cOGLCbfgdx2jXYgqw="
+  "androidx/compose/material#material/1.12.0": {
+   "module": "sha256-WeyJemONAfo195290xWdw9cxjIiu5WiHtcA4QXbRcTc=",
+   "pom": "sha256-+wHjONFm6iuIZhp92qNf13dUfoolWmSPbWRYZbLTACU="
+  },
+  "androidx/compose/material/material-android/1.12.0/material-android-1.12.0": {
+   "aar": "sha256-5CPz4UI1e+IM5xf3oiLN7OChRwwvgEPT4d3CrEbt0B8="
   },
   "androidx/compose/material/material-icons-core-android/1.7.6/material-icons-core-android-1.7.6": {
    "aar": "sha256-SNGCBRI2sd/sgpszv00/0G0DwodtUyII4/dJAVnWXEY="
@@ -224,8 +249,8 @@
   "androidx/compose/material/material-icons-extended-android/1.7.6/material-icons-extended-android-1.7.6": {
    "aar": "sha256-B+l+UvNdeJ70ddnGh+XKRsxU+aDUr44dypKsJfshRQw="
   },
-  "androidx/compose/material/material-ripple-android/1.11.2/material-ripple-android-1.11.2": {
-   "aar": "sha256-VRzxiDTZCgo1e8ur5AEZkaHmnyjQw542UsqtoS0CuhI="
+  "androidx/compose/material/material-ripple-android/1.12.0/material-ripple-android-1.12.0": {
+   "aar": "sha256-FMh9ZUyvMe7JvbYta+qUWzyvIZpgt9SVXmH1FSbgSgo="
   },
   "androidx/compose/material3#material3-android/1.4.0": {
    "module": "sha256-/M1qjQ0z/PfDJ3vEPrRSxzgD7GIFl8gdvEp54pCnGpc=",
@@ -238,206 +263,283 @@
   "androidx/compose/material3/material3-android/1.4.0/material3-android-1.4.0": {
    "aar": "sha256-Ojfos23zgi/h5gWfD5+v2ogAOIhgR3YkrBuUIsQYo24="
   },
-  "androidx/compose/runtime#runtime-android/1.11.2": {
-   "module": "sha256-uIZvUklXzYGh7ecfjemeyfQ1WfM4ELcYp/gNb9vCSgY=",
-   "pom": "sha256-5hPA+jb5BoVtWGyVHaItONXvk0Fa0rcqibHIagHaouY="
+  "androidx/compose/runtime#runtime-android/1.12.0": {
+   "module": "sha256-P3ZQ7YLSy8Rs+hsvPLp5lVwLjUrlelGCQPY+12Rc3Do=",
+   "pom": "sha256-LQN2IRIJrlODkre+vReg59dqsBM9xlCN4J8spM1uRQI="
+  },
+  "androidx/compose/runtime#runtime-android/1.7.0": {
+   "module": "sha256-o0ILrQ7tzorf5j5qJEb3cL7gvI0X7MPhRvNXrjhK5dA=",
+   "pom": "sha256-kRYc0CyaY/Img0M9Dys4KBoLMJoLVm8n0Ipdt0An0Wk="
   },
-  "androidx/compose/runtime#runtime-annotation-android/1.11.2": {
-   "module": "sha256-O6eGZLUOkrOgJeFqThKfjTYmcwmznVufNfHRDNyxZyE=",
-   "pom": "sha256-/5hwEFAR3UYq3yB59k+9pHgUOm+5UN1iIui69Q1lFCQ="
+  "androidx/compose/runtime#runtime-annotation-android/1.12.0": {
+   "module": "sha256-O47iShmNF/WBemogWHz3nXULzzq/qEd4pxrdC7KsPvg=",
+   "pom": "sha256-b1C5/BHVTMovrnuuSakP0QrgU4gkWlrVNeT6SVhpRFc="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.11.2": {
-   "jar": "sha256-4oaoUgcJ173GZIHCcmYMKo0msSdA92ECVDzkVwQ3A5Y=",
-   "module": "sha256-mAOREpmtfxBJH7AM7QZ3H0dLv7UNLLk0sExeV79pFZA=",
-   "pom": "sha256-Wn8tmNFKL4YHDqKdhJDiYpn0jwhQtpG3lU0293kQ5T8="
+  "androidx/compose/runtime#runtime-annotation-jvm/1.12.0": {
+   "jar": "sha256-4pGmrgGrcaf0ilaOyXRMa/mz9G73L7zesow0B65THF4=",
+   "module": "sha256-npsv5VlgGj0+SFugkyk5czdctEhnQJJRMtbafaUAF+s=",
+   "pom": "sha256-C5m2EGx0wPAnW0QQB05x/IYw+j3P0HkfdIogtR9k9kM="
   },
-  "androidx/compose/runtime#runtime-annotation/1.11.2": {
+  "androidx/compose/runtime#runtime-annotation/1.12.0": {
    "jar": "sha256-GQ42On8pUXlPW08JhtpFTzmkJbh3mbLVksKniXLRdd8=",
-   "module": "sha256-NhSpP6QePns7dSfjf64wXhswojyyKF+s428wXbuC9Fk=",
-   "pom": "sha256-Smd2+thKJeT9sP3AaLiAilcuXMDpvscSsilMHjmsCTY="
+   "module": "sha256-nTODCWzcWoVk3adQkvmHo5BWYNsf3S4y5qCp/BHWxhY=",
+   "pom": "sha256-aMes6ylHYoUpJ3RvnWhQ1gbTBmBpbWSvzsrakVm/9oY="
+  },
+  "androidx/compose/runtime#runtime-annotation/1.9.0": {
+   "module": "sha256-aI/PepDHx6su4gF+reuc2inzWuF+aq3sct/QdA8C5iQ=",
+   "pom": "sha256-0Vin/5qk2CFOCF+dXHndAAKjLRgWoCOqn6omucRtg6c="
   },
-  "androidx/compose/runtime#runtime-desktop/1.11.2": {
-   "jar": "sha256-aVUa7o+SEUkhgW89mqpmBiEE2yKO1XEKZmb3rb36/jw=",
-   "module": "sha256-b5bQGrIJuGKdS8crPLYqzT/hKshtjg/0349RsopLKkQ=",
-   "pom": "sha256-EtXDwmN11h2Sv/Bn09S8gJ5H3KE/I9H2BuVUcBJ80Do="
+  "androidx/compose/runtime#runtime-desktop/1.12.0": {
+   "jar": "sha256-7TkNe/e9upUTWdEn9MHd0iP1NfWmpjB4xcWsa2kk6wg=",
+   "module": "sha256-gM0FRHSenyHAJUH5Jn+/7qcs+Ud7pH051SmTNy8Ss1Y=",
+   "pom": "sha256-mdZEaIiGb+0OWyo4G1yTiyIQNoVNmjwY+KUuRPos3Jo="
   },
-  "androidx/compose/runtime#runtime-retain-android/1.11.2": {
-   "module": "sha256-vtZ9MEQZVvLYzsnEL6R+CaLrX4jfipp6BngVRYj73CU=",
-   "pom": "sha256-UtQgmPUe90hJOfieLT7sEJ2pnk3Lo56bxjxWJtuJaWI="
+  "androidx/compose/runtime#runtime-retain-android/1.12.0": {
+   "module": "sha256-Cu8okf6ZGTSlk6dow+xseOwhUVwQa4LllZGXrDqayaM=",
+   "pom": "sha256-ujXwxoehRnq4dCFlo4oOE1xgGDlQbNoNp3Gm726+S7w="
   },
-  "androidx/compose/runtime#runtime-retain-desktop/1.11.2": {
+  "androidx/compose/runtime#runtime-retain-desktop/1.12.0": {
    "jar": "sha256-m35ip98zPDPv+eGm1sJQik2P5LekN3gHVTj+PaS8RIU=",
-   "module": "sha256-jnF2lFlOIuU+IBhrzSS9g6J/QcAQP1sr3LPsRXNCQn0=",
-   "pom": "sha256-x7EjehNSlhZPkgt+FUwmSyv9rQVSVQBDdhV4cA6jNdA="
+   "module": "sha256-RyJ5l4eVz/keoWIEVZxujtuLkxVXAd5LtN35vXPfVbY=",
+   "pom": "sha256-l02DhzvBTVyRR1LYSHMxLx577UzJv1MuIwBS5xQDUU4="
   },
-  "androidx/compose/runtime#runtime-retain/1.11.2": {
+  "androidx/compose/runtime#runtime-retain/1.12.0": {
    "jar": "sha256-o2qxCWSG9aiFkeqG9u1S8RLD+E8b+cM0PcGS00EOhCo=",
-   "module": "sha256-zetoCiKgEn2QY9hj1syYoi6BIXIeGHCZYdU9EpytGHI=",
-   "pom": "sha256-H9Opc9dmUGpvO9tc80BY7xISKV3219XNeSPWtkXPoZw="
+   "module": "sha256-7hf02XzWtYpArlqsq25WzSoCmbFjFpWzifWUePNDLsc=",
+   "pom": "sha256-LDBDCjXWQtE5AvlR8kpSWP1b7Q9wR1XIGoRFSIL0vnA="
   },
-  "androidx/compose/runtime#runtime-saveable-android/1.11.2": {
-   "module": "sha256-5XXpLh42zQlNK5P+9azh21RI80Oh+Ie3dRKs5jwLxFk=",
-   "pom": "sha256-Ed+YtJ8khupdibdMifKqKpcPV2x9jhTUnhu/zGkVTko="
+  "androidx/compose/runtime#runtime-saveable-android/1.12.0": {
+   "module": "sha256-ZRFoJAHdElSu9kARHEBnx6uYpwHuy5iSW+TStNmDc/I=",
+   "pom": "sha256-FNWq98/e272sENxpPme5EpCcNJV6m31LOPdIkjK19fo="
   },
   "androidx/compose/runtime#runtime-saveable-android/1.7.0": {
    "module": "sha256-FPU88sgBBcde61vxmQRDmtXfpDJ93ZRIKdy3KDraCWA=",
    "pom": "sha256-NB5w5ZLSQyjAvfAz9nk5Wz1r6Ps/T/hh2GBkvUrZw3E="
   },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.11.2": {
-   "jar": "sha256-saF+bCJt67Qsoif1gEWdnZ3qYtQqqOaF71bNfOdwsaE=",
-   "module": "sha256-qRjbULEcx/dEJhf9My0a3Ut72bIqIOpMfYHfAeZNe1g=",
-   "pom": "sha256-nUKDfFDNQ3n/5QKT55cT1APh4+73w4HEES6XX24TtDk="
+  "androidx/compose/runtime#runtime-saveable-desktop/1.12.0": {
+   "jar": "sha256-BplJZnQJq23iEFP5/b/whpriofcKchLNuJ59QJ/SVSw=",
+   "module": "sha256-+3puyJRYDQQ0tajUunVG556U0Q/diripEp08uPYdI/Y=",
+   "pom": "sha256-FvIysh97ilzIF4lKSnt/DFzJhlHqxLSOVTnFzYWcPd0="
   },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.7.0": {
-   "module": "sha256-F0NzXaQOObNqKsFZOhDp04Xo7sgUKmenKny0serpvaI=",
-   "pom": "sha256-lSqr8EI0DvOl8TNOUy/4vcQYOa/TjP9MzHRmTLo7H7M="
-  },
-  "androidx/compose/runtime#runtime-saveable/1.11.2": {
+  "androidx/compose/runtime#runtime-saveable/1.12.0": {
    "jar": "sha256-16wwfVhrLKq/C97ElJohyPSaZT+miOZi2fSn6y2UdW4=",
-   "module": "sha256-L0uS8+cbpnQ5rVI2sge9WWYmzNVb7nDYEfLU1+CApk0=",
-   "pom": "sha256-70hZYCbjOYhPNdacUpiMQqyWb0vINRa/X3zyEyh8oic="
+   "module": "sha256-fRcJHxEKlNnW92qGxdnInaE34+GlfdNjud5DQCqd7MI=",
+   "pom": "sha256-pV1s38giSiuBPC+3brG5mfWagMrJaidGmSYlsjVXO1c="
   },
   "androidx/compose/runtime#runtime-saveable/1.7.0": {
    "module": "sha256-V096AtKqST7Zo0pfOFZyJm6XS77qNQMnRU6gCL3S7Zc=",
    "pom": "sha256-UG3TGS4UUkxsHClvNFl7hGoyZPqtF820AuHszCJNDko="
   },
-  "androidx/compose/runtime#runtime/1.11.2": {
-   "jar": "sha256-EjyO2UUlDPUP+610tYV8s32u9aU/hTeHC1VFJbNkExw=",
-   "module": "sha256-aLriuaUArmOAm45H/xSZcnvBSkJASOBVMum55WOqoG0=",
-   "pom": "sha256-Zqsry2Myf6uC84jtBvgW/CIyfhdSEaibFIPN5CmLgAo="
+  "androidx/compose/runtime#runtime/1.12.0": {
+   "jar": "sha256-Uw3Kz0MR3smRhm/mzppi0Xvg4RBxk4t/sfmbLqdtcLQ=",
+   "module": "sha256-TPlhVTo6CjuEdbfoUBxBMptHR171educQz2Zm6gzXDs=",
+   "pom": "sha256-2guy2FQoR+su5iCHKmU1vP8IZP5Mncu5ov/31WxgyOM="
   },
   "androidx/compose/runtime#runtime/1.7.0": {
    "module": "sha256-e5NRsP9t+SdtAtQPEnZa5Vv1xt+4/430x338oTj7n8E=",
    "pom": "sha256-eUHY/NaDVXGG0vU8gXPDX3GqrJ1OZI6a6x7cS5L702E="
   },
-  "androidx/compose/runtime/runtime-android/1.11.2/runtime-android-1.11.2": {
-   "aar": "sha256-VzMcZArTPx9h4NdtTgq9Y3tF2vqzdGfVB1jsH9R7svQ="
+  "androidx/compose/runtime/runtime-android/1.12.0/runtime-android-1.12.0": {
+   "aar": "sha256-QAKkoXaWzRgvCA/jZjSQ5PMn8oXFae2ETxxDW4t3K6c="
+  },
+  "androidx/compose/runtime/runtime-annotation-android/1.12.0/runtime-annotation-android-1.12.0": {
+   "aar": "sha256-QsLyYLFs+vt9X52OX3UQWd4B/cUprT95EX/EDq0cMCw="
   },
-  "androidx/compose/runtime/runtime-annotation-android/1.11.2/runtime-annotation-android-1.11.2": {
-   "aar": "sha256-zb1/i+pEFepW6YUpUKiV2hW6WVBrC5F7HiHlYHpCmEQ="
+  "androidx/compose/runtime/runtime-retain-android/1.12.0/runtime-retain-android-1.12.0": {
+   "aar": "sha256-dUy+Wz2p6ylCaEYcDz7LmkFoRgjfbJxN/kgaf3gcBTI="
   },
-  "androidx/compose/runtime/runtime-retain-android/1.11.2/runtime-retain-android-1.11.2": {
-   "aar": "sha256-KER9kKSgtHZTwRiK4nL/pnhMoIRf/xknv0r9zwlsE68="
+  "androidx/compose/runtime/runtime-saveable-android/1.12.0/runtime-saveable-android-1.12.0": {
+   "aar": "sha256-J37mDVvJlwrkJxb9bdToN6Wi94UXJY8MnWjCpZ1yzvo="
   },
-  "androidx/compose/runtime/runtime-saveable-android/1.11.2/runtime-saveable-android-1.11.2": {
-   "aar": "sha256-GBLtZHvDWvl+pX/HcSKnGuGen61p82I+hu40G1rwhGQ="
+  "androidx/compose/ui#ui-android/1.12.0": {
+   "module": "sha256-8FsFcbyCtycjgbBmZfYoK+OtAMR/3UQnJ3/XJB1zNYc=",
+   "pom": "sha256-qr/RpTPC3pEv2jSd0GKokUjm0C3K9iyJvvxioT8J4Zk="
   },
-  "androidx/compose/ui#ui-android/1.11.2": {
-   "module": "sha256-tWCMOOd+ggHbUGo5J+xTsS+FpB/wRk7DOCFwO4Q8iRA=",
-   "pom": "sha256-6jSe3GeeEu6DDpuu1SIUGta7CN1wf3zlomIdlObKdYo="
+  "androidx/compose/ui#ui-android/1.7.0": {
+   "module": "sha256-v0s+tQ6P+0LgQLQpeHHRasQEb2u/ZEMUCMrol3XtBnY=",
+   "pom": "sha256-8DcoASrCBf1xO7s/fzoSAe3Jmk5ulaCoLpcH1FHq2V8="
   },
-  "androidx/compose/ui#ui-geometry-android/1.11.2": {
-   "module": "sha256-gO3OmMisRWcQX6GdGoFQCuZ/jx0DfcqYC2BtcQboWZ0=",
-   "pom": "sha256-QoQD2hnDC0WZgJBLSRtRx21/cbDx6Fhb0sggXQvXpWQ="
+  "androidx/compose/ui#ui-geometry-android/1.12.0": {
+   "module": "sha256-eK7eN+7ra5k3CNcEVNFJqqzrIxtQ7zugoWeWRIrKKl8=",
+   "pom": "sha256-aqss291CO7yaPsK8INBk4hjJX8Ax1Iv6foBwFhtfb4M="
   },
   "androidx/compose/ui#ui-geometry/1.0.1": {
    "module": "sha256-4v6ktWj/k+NAvEsYyKPCqbr98+EhDZ7TADbB2YiL42k=",
    "pom": "sha256-a8eueqmlaUSxbzq4pWXDMtMHt5ZHH2wPUepXvtq7wgg="
   },
-  "androidx/compose/ui#ui-geometry/1.11.2": {
-   "module": "sha256-qHu7vhOvVrnAxRTSX/uLzNxBn1jrOsdFtEsvCDXPO2o=",
-   "pom": "sha256-eAxENP5NXBdpeoeUq1vaDHYW8jc5xf9jmqOZbXFyyy0="
+  "androidx/compose/ui#ui-geometry/1.10.0": {
+   "module": "sha256-7UclSXfvpz1XsVKNHRQs0eZi+0CDIcsYKv+j+CoqtWk=",
+   "pom": "sha256-Dp0kmTjol3KymLjxFT97pe1bPDuWJfqvo7JPfL1YNMo="
   },
-  "androidx/compose/ui#ui-graphics-android/1.11.2": {
-   "module": "sha256-uSR/yfnXL4lNlzrJWmWUrGOusO4fTY4/T1A5nNKUZO0=",
-   "pom": "sha256-LzD4OVaihZV9X6lEWNupgty3irCXK+4hzkwWLxB+X10="
+  "androidx/compose/ui#ui-geometry/1.12.0": {
+   "module": "sha256-jATl+59h10jIB8gJTqBQZmqssW2QTnvvCnL08bznXL8=",
+   "pom": "sha256-cnz+BFMWibEZFhBNA87hHmP4F4aw9olozxrEkWQORWY="
+  },
+  "androidx/compose/ui#ui-geometry/1.7.0": {
+   "module": "sha256-QJgYaNvQHOg4+2EluPp2rnu+8xkRqTZYc5gR1jFhSMM=",
+   "pom": "sha256-4cbF7Nae9Ixv4wsCjddpIxvJJWjNo0RvuBWOK8w3F80="
+  },
+  "androidx/compose/ui#ui-graphics-android/1.12.0": {
+   "module": "sha256-06H3lwgVqSdoOyy6ou6j18jiUz6tO7l4U9+KOy02yqQ=",
+   "pom": "sha256-OEo/B85Qt+eT56vTJlPRCmw3zc44eJBY3ZKtjv8qhQo="
   },
   "androidx/compose/ui#ui-graphics/1.0.1": {
    "module": "sha256-rZzkDe7HIbiYjEOrhH2APQC+6Ixnz8g43uVlaR8125U=",
    "pom": "sha256-GONZWSUbahn/IUhSZDDJtpPpDm2Zv6ebCEm9lJ1e5VY="
   },
-  "androidx/compose/ui#ui-graphics/1.11.2": {
-   "module": "sha256-MPXuHUeVRAJD05zRyFq9+vdCXqphF9P3aArPZm//Mm8=",
-   "pom": "sha256-SKX6uAEwRVKaC5qQ7ZC7ECwvDXdV74sJsyYqysJ7is8="
+  "androidx/compose/ui#ui-graphics/1.10.0": {
+   "module": "sha256-spuZmCyRtp29UP+Yn24z7U0xVIs2CUkhidumNNDFidk=",
+   "pom": "sha256-IFCvooMuWi76VTYbvnZdgDpzWlq+fpmsIhPWx4HevVQ="
+  },
+  "androidx/compose/ui#ui-graphics/1.12.0": {
+   "module": "sha256-QlpkJCFPKnpG8XqlvvbKHNt+KQbjX+OwedEGJxILGTs=",
+   "pom": "sha256-yZuGcJZsXU2I4kAlZRkRl1LGn3C62vy/VuvGAyUQptk="
+  },
+  "androidx/compose/ui#ui-graphics/1.7.0": {
+   "module": "sha256-hHfqSO6j5fKRTJIlYLTnZf5CGhvL2D6CImmZB+x44ro=",
+   "pom": "sha256-9HNHYZC6XhY2SVFmDnc790r+XlR5Gw5ZlbkbUNt5xQ8="
   },
-  "androidx/compose/ui#ui-text-android/1.11.2": {
-   "module": "sha256-v5zD85CE+CHP5zlfa37nFinhvvK3nNWgRu+SUPtIQcQ=",
-   "pom": "sha256-t2KaGzJ5hE7LoMvWBZIlkzhoLlyzyKn1H4GvkcG1rbA="
+  "androidx/compose/ui#ui-graphics/1.9.3": {
+   "module": "sha256-y2VbVtlTPE+wSP1cAx5Pn2qxsHZjt/zn7Y1Rr8cJLgQ=",
+   "pom": "sha256-g92EW4A1XeVgG6xLNEiC9g4PjBGoOEDUdkOwD5ERIkg="
+  },
+  "androidx/compose/ui#ui-text-android/1.12.0": {
+   "module": "sha256-vm681DUpgQwkSdn6UdxMgRmE0hyilFsthizVilXG8Z0=",
+   "pom": "sha256-l4o8vpx0+KIIDDpwFTIkflhYeNqukiCBzVA4i/biPWg="
   },
   "androidx/compose/ui#ui-text/1.0.1": {
    "module": "sha256-Q6HslNPOzF870g8cU1UasDoLpyivGHGnS/I5xBh5Xxs=",
    "pom": "sha256-sclCzOWe1DTUcgZ7yUk4f7XLxgJ/dAsCWQzrjggKgbw="
   },
-  "androidx/compose/ui#ui-text/1.11.2": {
-   "module": "sha256-ERBLV++3cXI4sR2rotbwkOTPN4G/y5UvecnUW7nf+zw=",
-   "pom": "sha256-7poQVrUiXJVHPvAeCuadTLvLwnzknWH49mMoy3k+qcQ="
+  "androidx/compose/ui#ui-text/1.10.0": {
+   "module": "sha256-kQm4mDdsoa9Oh0isQ3vrpGHw6fgG7d/oOE+BVh5XM8g=",
+   "pom": "sha256-qmEqYAokPBJYx7yw7QnhYLLWOKMCPEXBjodsyB5bYj4="
+  },
+  "androidx/compose/ui#ui-text/1.12.0": {
+   "module": "sha256-f+gs9fLozqLBz5FLF0oWqMSx/HaBum+AepBTxAsG+8g=",
+   "pom": "sha256-A6biNB8j+NUrcGeTmbufs5zFRSnWdmbyVU1227I06pk="
+  },
+  "androidx/compose/ui#ui-text/1.7.0": {
+   "module": "sha256-za4EZb2B+gx95nbLlciLaDVZ4yJh76HT8M2x+QD1HKA=",
+   "pom": "sha256-hITQM9MnM85rBKm1QxeMb0xgBZpaxRtiSVIYjtVmT10="
+  },
+  "androidx/compose/ui#ui-text/1.8.1": {
+   "module": "sha256-AfjZMsPM9qLnRPVPjIqvMpjWSlhE9JtEKV/yTh0p+9o=",
+   "pom": "sha256-eDUA9Ggk/JhrNwngkzI/oaAPhZ/EjS3IvdupXzD/Vdk="
+  },
+  "androidx/compose/ui#ui-tooling-preview-android/1.12.0": {
+   "module": "sha256-pSQ6UzPc26D9YCcPsPC0du0o0dlDlol/MvgNuGYHqOE=",
+   "pom": "sha256-cMnh1JppZYeG8fENZ+jwtcroYBhAsfZuIi5syDY19N4="
   },
-  "androidx/compose/ui#ui-tooling-preview-android/1.11.2": {
-   "module": "sha256-hI4gQNaXrIIs5zCUu5GBvqX1Q1ppc4bxeTpJ/qKKIUo=",
-   "pom": "sha256-Bg+sIq7AbyFzp1wDY4QGT4dxVUwKPal+ToJaIzzmvE8="
+  "androidx/compose/ui#ui-tooling-preview/1.12.0": {
+   "module": "sha256-Te1urNGYH1zhr+cW+Kh2MOtiN7EgsBUM2yS5UgnYA5A=",
+   "pom": "sha256-eBenDgwuqDWQoid9MKB5Bff0q49L0AUwmxObyMF4nKk="
   },
-  "androidx/compose/ui#ui-tooling-preview/1.11.2": {
-   "module": "sha256-onXe5206hFJnbBcFhttxPBtiN3tefWC2+qidCrTJwKk=",
-   "pom": "sha256-OpFj1r4dkFmHXbSi/4tFyXS3P8DGdIR8TQr4NsMXPS8="
+  "androidx/compose/ui#ui-unit-android/1.12.0": {
+   "module": "sha256-Lo81wcPnF3SaK7J3emOdxqCtnomPSbH055P7ROVh2is=",
+   "pom": "sha256-RILBWxQXigk3XdJkKQKAFEdLsgBuL3LGKyp2+OHykvg="
   },
-  "androidx/compose/ui#ui-unit-android/1.11.2": {
-   "module": "sha256-+MOr+zOmIeyyr/WUvk/VNPudJ4dcAFZXUlsKHn1EhGw=",
-   "pom": "sha256-2a93abw9zmQ7Rzo9Cvdjs/95YdNdhsNukTV/9yLDZKQ="
+  "androidx/compose/ui#ui-unit/1.0.0": {
+   "module": "sha256-85OSZO7COYdQj7IP1IdPP+L7+fJugG6epDRUfm7sNuY=",
+   "pom": "sha256-1moh0ZzCbYAoKquZKTdNe+HUi2Gr7BoMc1VqmV2yEso="
   },
   "androidx/compose/ui#ui-unit/1.0.1": {
    "module": "sha256-PbEuW0fW9tqR7Ub+uQL+URKCyEbk7xr/u5FHefprEII=",
    "pom": "sha256-jrCYEDVgGvGhTFv4p/Ae99S0702VciEhxhF/o9CO7lk="
   },
-  "androidx/compose/ui#ui-unit/1.11.2": {
-   "module": "sha256-ncKF5czk992PHR6m0rLT4p6NzdFXmJ+0PKCPjOl9CKw=",
-   "pom": "sha256-Sf7dpUF8Ud6ry9pbGFE69y2ozsCAKx7LIYrB8Al3gOc="
+  "androidx/compose/ui#ui-unit/1.10.0": {
+   "module": "sha256-wQrAh3CyoJBwNmTSEDDjFs/dxEB8GwFLitMlD4vtUdU=",
+   "pom": "sha256-pbkN4Cj4Gznu0eqJOvoQEJNkdtEuNWBJcc9QScYByRM="
+  },
+  "androidx/compose/ui#ui-unit/1.12.0": {
+   "module": "sha256-emtfcGnd0KfTBLJnmhDDPfYgX3aOjIn2Ki/HfO2Z/n8=",
+   "pom": "sha256-LYUSwm1uisspPgSlZwOmkP/bF4uJMRORsaee709bOn0="
+  },
+  "androidx/compose/ui#ui-unit/1.7.0": {
+   "module": "sha256-0cmSuyNJWSN9XvdKuRTMMlBMpUaupciFVyREIo5Y/EQ=",
+   "pom": "sha256-B408xncWnR1ygJEiGyEhcW6rsZRzbaCXlVz5iMKslFQ="
+  },
+  "androidx/compose/ui#ui-util-android/1.12.0": {
+   "module": "sha256-HIwbdwV6KfDjYWhPQMzOve8l84Iq1wyjGPUriOznYWY=",
+   "pom": "sha256-xYQiiygy+9DdyqxZu0dQjTn35vR8Y5NQGsNk48C0GGs="
+  },
+  "androidx/compose/ui#ui-util/1.0.1": {
+   "module": "sha256-b9ro5Lh4UDQlX8kHsP/15h7tBnLeT/8VtghhTjqLCG8=",
+   "pom": "sha256-62vB5YyZHbo0TMT/Wtdf5oXinttAcNx225Kc80qSG44="
+  },
+  "androidx/compose/ui#ui-util/1.10.0": {
+   "module": "sha256-jjvt1cLhyBOnPlKC27/O1CL3hgg4KMQvkgLaOSnlQSI=",
+   "pom": "sha256-Ac8Wd/HOd8joyXVIP6NOG96dv5QSPvEbUeHhYpBoQGM="
   },
-  "androidx/compose/ui#ui-util-android/1.11.2": {
-   "module": "sha256-wVDIfflEGEAJYh0PVVTSEc4BgE31pL7RA14FMREYYt0=",
-   "pom": "sha256-J4aoJKYHeLClXr3iNtPKtUsCPi8NjlLNYy6dQWWpLMI="
+  "androidx/compose/ui#ui-util/1.12.0": {
+   "module": "sha256-ICkooe3nd+PURMejIXpbiDcwGWRc0KiS5BwUF+WWBMo=",
+   "pom": "sha256-0j3/ikODvE2df8aHCaoWv3qjJOC5cPWmfS6NXfF0+cs="
   },
-  "androidx/compose/ui#ui-util/1.11.2": {
-   "module": "sha256-Y9rfTGMmKeB+RoKW7mFJdrtIUbhQKS32umBu8RAe1aE=",
-   "pom": "sha256-L8IPFsnoXf3qsUl6S+EcRL370DazNVRjtSV2nJRtdmE="
+  "androidx/compose/ui#ui-util/1.7.0": {
+   "module": "sha256-fpCtWANT/bY8ku3K5sXILkstLz+RAKY+Gxo/CetuUfg=",
+   "pom": "sha256-Gn+C1Sdw2CmEM+RknMBeBBunBk4OBiFlginHs07sn2E="
+  },
+  "androidx/compose/ui#ui-util/1.8.1": {
+   "module": "sha256-f52/I5DNARP2fw6/tGBvacTx/GfYkSwckhyIBQrnY+I=",
+   "pom": "sha256-AgUVz4t0yO/BM4LAy0JVXgGKiLu/nYtUZ9xPsufQktg="
   },
   "androidx/compose/ui#ui/1.0.1": {
    "module": "sha256-VwMaasm2DltWeS6/XN5uFoEv9WbtkZDL0YiwC0bBN3k=",
    "pom": "sha256-IfZaw0n3m8YNhGbQ64DNBj8YUvRMrKShyfN8GandvWY="
   },
-  "androidx/compose/ui#ui/1.11.2": {
-   "module": "sha256-7WT/sFlotqW6seWh5QqwPVnHzb1GLvbS7AMRBecupmA=",
-   "pom": "sha256-Twps2Hz8SXdQmdKc+OV+I+vEemKhiHvZqyeuk4+cUUw="
+  "androidx/compose/ui#ui/1.10.0": {
+   "module": "sha256-SGAMDS/56q9teIgSRJb6LdSDChzDKFkQVMr+1famV+M=",
+   "pom": "sha256-MZtQd+EWy9V0RiB+Yt6f+G/0sHinPPDPc7UKBRD+3xs="
+  },
+  "androidx/compose/ui#ui/1.12.0": {
+   "module": "sha256-Kgv+sSDA1W5h10KfDlb2/6h5whRzOvfUw/EzLjNb8mM=",
+   "pom": "sha256-P2R48BJ1lvOzrYt4LJbdVt/VkkbTyFtMGk0hcO76Hgg="
   },
   "androidx/compose/ui#ui/1.7.0": {
    "module": "sha256-x/4OGf9OogH/3N5WN7CCJbhFYQvdbagbhtvV96v7TZw=",
    "pom": "sha256-KRexUTV7WWioZ7BQIhTp4SYdi1u9AWiFwGczSSugtsw="
   },
-  "androidx/compose/ui/ui-android/1.11.2/ui-android-1.11.2": {
-   "aar": "sha256-oNf5MK8sp3XOXg5VyD8oo2w7mzXuBHUZDD/wYvaWJXI="
+  "androidx/compose/ui/ui-android/1.12.0/ui-android-1.12.0": {
+   "aar": "sha256-PS2DyWVGw4DLxYIyns4Np0pPkmfVLG3q1pwicr/OAxM="
   },
-  "androidx/compose/ui/ui-geometry-android/1.11.2/ui-geometry-android-1.11.2": {
-   "aar": "sha256-OoOW3zx4L45XU07058gbnMuIm8/89yDoTHyi3RAOLdo="
+  "androidx/compose/ui/ui-geometry-android/1.12.0/ui-geometry-android-1.12.0": {
+   "aar": "sha256-28/wAm2gSs4YcbXb65f9g+Fd4xC9C7sLCuoDH+KcTHo="
   },
   "androidx/compose/ui/ui-geometry/1.0.1/ui-geometry-1.0.1": {
    "aar": "sha256-BNzqed4K+DR/RRe+wgV41CQK5e5AGRAgygfXo45kADM="
   },
-  "androidx/compose/ui/ui-graphics-android/1.11.2/ui-graphics-android-1.11.2": {
-   "aar": "sha256-XFEHfa2KchbnuPL5YNKoLQioMhKf/mn/Bz2P5LozexI="
+  "androidx/compose/ui/ui-graphics-android/1.12.0/ui-graphics-android-1.12.0": {
+   "aar": "sha256-h+eoBXeXIL8TpvRqWnWtgFJtAwDb06y/SNKmifcaHEE="
   },
   "androidx/compose/ui/ui-graphics/1.0.1/ui-graphics-1.0.1": {
    "aar": "sha256-a39dDJREg+o5Cz1tqEOOemngz+MQvRbDxeeKwAFbFmM="
   },
-  "androidx/compose/ui/ui-text-android/1.11.2/ui-text-android-1.11.2": {
-   "aar": "sha256-459edu1nB9iu3z2EZzbGHxG+/eBVBNGL4D+es5urBvA="
+  "androidx/compose/ui/ui-text-android/1.12.0/ui-text-android-1.12.0": {
+   "aar": "sha256-aSi/rYvEu0SgFATupE5PsOgmoTq+XSksLBZximJla8U="
   },
   "androidx/compose/ui/ui-text/1.0.1/ui-text-1.0.1": {
    "aar": "sha256-8na0A/uVvaKfyDoz/3F1kWYuosdp/DTCB37EYLZfDaA="
   },
-  "androidx/compose/ui/ui-tooling-preview-android/1.11.2/ui-tooling-preview-android-1.11.2": {
-   "aar": "sha256-g8oLra9Vr1htelF5emu3URnC38kdePWB8DMxefF/lEA="
+  "androidx/compose/ui/ui-tooling-preview-android/1.12.0/ui-tooling-preview-android-1.12.0": {
+   "aar": "sha256-uUv2gI4QOpmzirWKlwzxX3s/kh3JNrD4Z7CkLbUXwIY="
   },
-  "androidx/compose/ui/ui-unit-android/1.11.2/ui-unit-android-1.11.2": {
-   "aar": "sha256-zfpoLRccipMJY3XiNupZmHOcCbk/cv1x6v8JkBGhaKY="
+  "androidx/compose/ui/ui-unit-android/1.12.0/ui-unit-android-1.12.0": {
+   "aar": "sha256-ky0iwZPKoPcSHnBavowdRey2UFzBqZgZVtpMH71QMO4="
   },
   "androidx/compose/ui/ui-unit/1.0.1/ui-unit-1.0.1": {
    "aar": "sha256-dbE+KhXaijGs912BxCd/8oILG/WCkbRoisVSAM3BgHI="
   },
-  "androidx/compose/ui/ui-util-android/1.11.2/ui-util-android-1.11.2": {
-   "aar": "sha256-Bsz698i8HF9uomMjPEfVhbWl5Rr7opw9IUlZb1RiJZc="
+  "androidx/compose/ui/ui-util-android/1.12.0/ui-util-android-1.12.0": {
+   "aar": "sha256-577EhBG6jYlL/NpONZCwe0r/VwKo5ns6bkjrqOXlMaU="
   },
   "androidx/compose/ui/ui/1.0.1/ui-1.0.1": {
    "aar": "sha256-GUPapKNBKGG5or3Bp8jC/wXZuBkcHT5W67Ij0utKhSY="
   },
+  "androidx/concurrent#concurrent-futures-ktx/1.1.0": {
+   "jar": "sha256-GWi/UgOeOGNqpvEUzRfXJWkZ0eiZdBdxb++dHaHyTYU=",
+   "module": "sha256-abeXJFZtSRQIRnAGkLjSFlIxxXfpPmZyakQ+j5drvhk=",
+   "pom": "sha256-yQP49R4/TqXn4fCm/jvoc8NXIhIn0QPQjX/QQvS3Vww="
+  },
   "androidx/concurrent#concurrent-futures/1.0.0": {
    "pom": "sha256-RQW5peMKlBi1mprWcCw+QZOupuaRo9A88iDHZArQg+I="
   },
@@ -446,9 +548,8 @@
    "module": "sha256-d2OaCwUeIlELrZOv/OoOvXge8SS/m3YhqVdJk3vPzf0=",
    "pom": "sha256-dIo0610T0Z0Yet7K6oJmf97V8bC5imVeE+0uSos9iuY="
   },
-  "androidx/core#core-ktx/1.13.1": {
-   "module": "sha256-q1MLBOL75zIFSEiZo75WyQlohz60lvxS5ep1ltkQNdE=",
-   "pom": "sha256-Mcw0W4xs3SBG3PZ4ct+KjLT0TqDK3k34AALKp+O3GAk="
+  "androidx/core#core-ktx/1.1.0": {
+   "pom": "sha256-cp0RutFth8YhLcmrgOnHcNMzEVBiE24HMhZKaxaW4Rw="
   },
   "androidx/core#core-ktx/1.16.0": {
    "module": "sha256-ifuSyhJ1lM3NEcXvtasOjrI0ZrxBuN91eVFNL+9uEoE=",
@@ -478,10 +579,6 @@
    "module": "sha256-VKTkVvP3EQ6Ro9MBlsrdmKdHhpFnn11j8sQCOkjS7GE=",
    "pom": "sha256-Gpn+aQd17Q6EeI1YlfSlVmRHkXZzfKCYYzYxns/OhTg="
   },
-  "androidx/core#core/1.6.0": {
-   "module": "sha256-g0jitcDH4oM3C4UDfOyLMrSsq41zp6UyNaNyRGsTh8g=",
-   "pom": "sha256-MglHXj3eLNDcxghAQw9RwZzPLAjGVuEj1sxQxkb6Zug="
-  },
   "androidx/core/core-ktx/1.16.0/core-ktx-1.16.0": {
    "aar": "sha256-F2bb2C9koS3NNZ7LbxXzzzXbTWbSKWGnxRsv/GRoMUw="
   },
@@ -507,13 +604,13 @@
   "androidx/customview/customview-poolingcontainer/1.0.0/customview-poolingcontainer-1.0.0": {
    "aar": "sha256-NYQQL8Sb85nFbjt75L/hIADEYRIyDNjPhcwKj5Pz51I="
   },
-  "androidx/databinding#databinding-common/9.3.1": {
+  "androidx/databinding#databinding-common/9.4.0": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-qdQ1bgKqKskFwFQOT1EHUDY/Ah4EN6QVTDO2ox5sXis="
+   "pom": "sha256-quxZusywWGV4L5QNXcvF5Qsisc9sAOpi/HzFK4Q+XjQ="
   },
-  "androidx/databinding#databinding-compiler-common/9.3.1": {
-   "jar": "sha256-j0LeOrbWyuH7U6FNM5bEmwHWpEkhznDP0WQXe65e07g=",
-   "pom": "sha256-ceJN+kTdsGtpuytUGR9PNm8VmfmJVnDcgseNisQcbnU="
+  "androidx/databinding#databinding-compiler-common/9.4.0": {
+   "jar": "sha256-LAckG6blng/13BpgNRKwFH1rMQwZkBp1DRnAydQNdy8=",
+   "pom": "sha256-XdU+cUa9vNPmsMl+XlNKUG9JTsPvTT3FhZqKJaMJ6GY="
   },
   "androidx/datastore#datastore-core-android/1.2.1": {
    "module": "sha256-bQdjAukJZcxR2STEtnplqfqRvd59EHvFeco6IhVQhtU=",
@@ -569,18 +666,6 @@
   "androidx/datastore/datastore-preferences-core-android/1.2.1/datastore-preferences-core-android-1.2.1": {
    "aar": "sha256-SMIjXldvsBX4YXJuee6UdJSON9ox0siHwW6+tGgXBZ8="
   },
-  "androidx/documentfile#documentfile/1.0.0": {
-   "pom": "sha256-ATKIqTF6VScGzmJfskST6CIyiFKSI+xXjPhVpa6cFuU="
-  },
-  "androidx/documentfile/documentfile/1.0.0/documentfile-1.0.0": {
-   "aar": "sha256-hloGHvL60WUi+EM1NrjUcgjEb/fHdFGX36HutIGGlIc="
-  },
-  "androidx/dynamicanimation#dynamicanimation/1.0.0": {
-   "pom": "sha256-RM4i7mINKPFzAbzGCtSbabfQWWwqh7BUrR4/6se0qJg="
-  },
-  "androidx/dynamicanimation/dynamicanimation/1.0.0/dynamicanimation-1.0.0": {
-   "aar": "sha256-zgBRYsIpvzCNLVsS+2ytCHQGnLvqzO5jqBk70I1A3gQ="
-  },
   "androidx/emoji2#emoji2/1.2.0": {
    "module": "sha256-nRmWzKA3d7qh8nzRVTHbmDpjPa43uQ+FvVNQGstWaZ0=",
    "pom": "sha256-+vWVXSybCbupLlFWnyuShBne0FtclknARTySXH2mI2A="
@@ -616,12 +701,6 @@
   "androidx/interpolator/interpolator/1.0.0/interpolator-1.0.0": {
    "aar": "sha256-MxkxNaZP4h+iw17sZojxp25RJgbA/IPcG2ieN63Xcyo="
   },
-  "androidx/legacy#legacy-support-core-utils/1.0.0": {
-   "pom": "sha256-j9CTAIs+58BuUseNoq+YCntHtpuWf6kdrXr0ZvegCjg="
-  },
-  "androidx/legacy/legacy-support-core-utils/1.0.0/legacy-support-core-utils-1.0.0": {
-   "aar": "sha256-p+3PAdW1KzA0BzAnvEd1t4pHZLtiAruR1hyCmt2N0cc="
-  },
   "androidx/lifecycle#lifecycle-common-java8/2.11.0": {
    "jar": "sha256-iV5xZ5zTGduBQGZNZQr2aVsFMPWJa+m47MzSTMT2Z08=",
    "module": "sha256-HIw/yEDkxWVWi6pXuohq7l7Yad8xYzWwVtks27yEr28=",
@@ -651,7 +730,6 @@
    "pom": "sha256-bLkiyxFc6PYeffjRkl4tHTDvPP0I2G7Tl66qc32V+S8="
   },
   "androidx/lifecycle#lifecycle-common/2.9.4": {
-   "jar": "sha256-x6boNdoHEtFe/q4Nct+R5mMQQt9Pzw+cIM7KdAY4xoU=",
    "module": "sha256-xXi9dV6kbXp3gRMJo1OVOOLX+4agX8KtgcZV7Pff96Q=",
    "pom": "sha256-DjoMh5jSb0kjhVCj3E1r1GXUm4K8t1nKPEY6MWAOchw="
   },
@@ -659,14 +737,14 @@
    "module": "sha256-tmy0E6yc3oEcm5bk0rPU/y70AyNhh7PbM/5PHajpX80=",
    "pom": "sha256-z12GURguQ2dZaOS/9bAYp7XZrXXXd97VlP/HwtjAlIo="
   },
-  "androidx/lifecycle#lifecycle-livedata-core-ktx/2.9.4": {
-   "module": "sha256-CpQOeeJWzH++xp2Os1NirHlZmrSyGrSEarpkuklgoZI=",
-   "pom": "sha256-yiBzrEbTZBB/302DLFtynmEM3H0S5zbZFRtaURm+gLk="
-  },
   "androidx/lifecycle#lifecycle-livedata-core/2.11.0": {
    "module": "sha256-0cFBDIzpzxRjYWwZyn2K/KY7y7rJ2r0p2jEh1hvUE0M=",
    "pom": "sha256-vtvowiMPIHx7J8FaZ/qFr/ffaBsUWkX9T9nWzO2vstQ="
   },
+  "androidx/lifecycle#lifecycle-livedata-core/2.9.2": {
+   "module": "sha256-2UWsrRwE0xqEYbIPipugShrUYHw0FNOvKrR3qdSB3QA=",
+   "pom": "sha256-4cKZ/fWjnbpVX6Z3hRnMnQAXrsGfwVYKjKsCqzrmEsU="
+  },
   "androidx/lifecycle#lifecycle-livedata-core/2.9.4": {
    "module": "sha256-3uYGVquxlNoCjZO5vWUrSxZM2rNaAAtHXWMwPF0AmUs=",
    "pom": "sha256-zsEWEUjj9sS31ROqmJcp6EqO6UcfDEfANHiz+zxJ6iE="
@@ -675,10 +753,6 @@
    "module": "sha256-2ZC8kgrkNynXAtgAdzKOill4HqWjWyTAK8R9MmrnPX0=",
    "pom": "sha256-7Ef66h0vaGJaxJrSYPX1Iz2bQNqSIlO1eqFT1JtfXKg="
   },
-  "androidx/lifecycle#lifecycle-livedata/2.9.4": {
-   "module": "sha256-moFToHri7di3kZo0rZGVhHAF6u1p+j5QYGNiCKcowxI=",
-   "pom": "sha256-JPi5RFSZEqtoOqcOYdMrXhqoPC8fnULwno7aMjd2CrE="
-  },
   "androidx/lifecycle#lifecycle-process/2.11.0": {
    "module": "sha256-fZ161HM3CmFH2fybHRxq8UtVpHSElIPll0lAvfi1L90=",
    "pom": "sha256-Y/MwPLDw7OQk/tq6Vc05hOREIufdUHHevKSkQjIWxCA="
@@ -687,6 +761,10 @@
    "module": "sha256-46rj7QS0dE/zFFLpj9KZ4639KNO1cjZh2WeLkvoJzrQ=",
    "pom": "sha256-2n4uEMrn12JaCuRUAXoSV0nheRoTnC13feka3YlBCvU="
   },
+  "androidx/lifecycle#lifecycle-process/2.6.2": {
+   "module": "sha256-2SfUGQOi/wK6G5/vpMJctYGHsc46BUlF9DzmopkYo/M=",
+   "pom": "sha256-HxQ5bsdktE03wUOtrO4B5baMtfNaIbzZzevXyD6n0uk="
+  },
   "androidx/lifecycle#lifecycle-process/2.9.2": {
    "module": "sha256-sLST7Nw14vme9f3lNAYMPQqe70YGocxMeMY+p5Nje0U=",
    "pom": "sha256-Q0y5BeqcHXkoyHKoXddkfoh0WfdYo+mPIoExXu8f0yk="
@@ -699,6 +777,10 @@
    "module": "sha256-Jdepuuty+9umV1aGWpAMN6YUbls/g1xE/ASTsVvRkoY=",
    "pom": "sha256-Hf0fc51xlXFmoFEab7LL/I2nZsGEDVZkBjiY7W2siqY="
   },
+  "androidx/lifecycle#lifecycle-runtime-android/2.9.2": {
+   "module": "sha256-Q6WFnbJfEuIKRFa3SRBCVFNV/iONfDbHqfvsQLK6Fdk=",
+   "pom": "sha256-IjoKshxi6SEBQzSZFIWbh+131Zu0C9k5/wBf/8XTYSM="
+  },
   "androidx/lifecycle#lifecycle-runtime-android/2.9.4": {
    "module": "sha256-x4iOhQxA/QWfssHsW/RuiDE+m11RUhM8OFoar7hDP0c=",
    "pom": "sha256-Jx5UAJ/fOizVq0FOignmr0JRtj1ISkLFMKuGiXSl6h8="
@@ -726,8 +808,11 @@
    "module": "sha256-eBYwlxttY/Xe7YRv6YcBuUbLX9xmDX44lMYsdjKnMqI=",
    "pom": "sha256-K9uH/7HYARDRFUtugntBhyaGYUQG2SDHoQE1vriBeWA="
   },
+  "androidx/lifecycle#lifecycle-runtime-compose/2.8.3": {
+   "module": "sha256-POyc8o8qExazPQeJGG66Pqewzm6gEKfCRUiYldWELVY=",
+   "pom": "sha256-hNFPBfqFpnyYzLCCLEA/gi4BfYeYuKbbYB4TrFUpjeU="
+  },
   "androidx/lifecycle#lifecycle-runtime-compose/2.9.4": {
-   "jar": "sha256-iDVBasWaI/cVLrDyF72rdCo3fphUYjB2OcErr8FAjkE=",
    "module": "sha256-J9hk9AyjC5Z7hdqsa5F7va6mN9Y+EjlIyVBFwhvlhIM=",
    "pom": "sha256-DvP7KPibgLkMeK1ro0UWTVWQiJ7jRZsCfyZpWTYpFXU="
   },
@@ -745,6 +830,10 @@
    "module": "sha256-LnVqCE6SjzZ7ItzLifd11VYv9jTUucTl5UFangD4rM0=",
    "pom": "sha256-peWYg49c4xTP87e1zU7VMRmuejB6UamlGf758f6V1X8="
   },
+  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.9.2": {
+   "module": "sha256-KPcpdIYWOB1J6Qm9oChWH6LRURMTUuXQ6YZM88+zhfU=",
+   "pom": "sha256-iTPlGLVeqBwWux9fYnqnFy5VpCRmgfWM2U7x1/n1V7Y="
+  },
   "androidx/lifecycle#lifecycle-runtime-ktx-android/2.9.4": {
    "module": "sha256-aiBw6dkkO9O11aEIudtVg7zEx0KzLvtF/jP0lCnrcZM=",
    "pom": "sha256-eKrOefvO2OuMF+CwKy1VvpkG+92gU+amF+5uWV/KzhQ="
@@ -757,6 +846,10 @@
    "module": "sha256-OYVPMsmwEPZS9OUEHKTOBpgdy2lUEowejhzALmOrGF8=",
    "pom": "sha256-UF6EiRwSTXiwivfASJMOzc09FpDlBFNZoftGrmzybro="
   },
+  "androidx/lifecycle#lifecycle-runtime-ktx/2.6.2": {
+   "module": "sha256-PJrwOjpUM5TmerWZtye6Mx5vMwpVgp9tUvY6h3L0y9w=",
+   "pom": "sha256-acbKn/n8nGlAvVXvkcW3tX3quraG0sZKWvhRUvKZBM0="
+  },
   "androidx/lifecycle#lifecycle-runtime-ktx/2.9.2": {
    "module": "sha256-/edqfOymbbSbEwD6rX0iIHYGJAWSJpCeq7/tHvTNeKQ=",
    "pom": "sha256-d/i5UFhMLiAK1hUNRrLK8Cqu7CZuv172Xnzl0aa+FQc="
@@ -774,15 +867,26 @@
    "module": "sha256-6gExhGq+H+nepZrG3+Hw+52LbWAMnv+aH9StXuXny8c=",
    "pom": "sha256-gXUlVUbipfUQhl+ErOaAZglUcwJAsZBdkXW0NFvtqXc="
   },
+  "androidx/lifecycle#lifecycle-runtime/2.9.2": {
+   "module": "sha256-Tt2F+xoXbKfoOxW0dltc7hqTSqMX5BcQ+grBM0HXODo=",
+   "pom": "sha256-C7WGx+arw98w0Xnqn72uhnREwnmoF6IQHAzJQ/ks79w="
+  },
   "androidx/lifecycle#lifecycle-runtime/2.9.4": {
-   "jar": "sha256-ulZtD0bcAcIWl3jScjh4ns66oAZVZC4Cwk5Og+fcWQU=",
    "module": "sha256-3LxbW1BmboQlinS/2OUUkYxZOk/87wwDWFYqAvvYDFg=",
    "pom": "sha256-1helGd2zajCCE/W5r5kWOwo6NznOA4G2yND6aBRhOgg="
   },
+  "androidx/lifecycle#lifecycle-service/2.11.0": {
+   "module": "sha256-C0ENoCKSFFTGNBKIEgqkm/neF5NKWq0sJjs/neTmR8A=",
+   "pom": "sha256-reZ6s++FukoY8opur1WMISiwECHNDKIMOZmlZvGilFQ="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-android/2.11.0": {
    "module": "sha256-ZGgT9MULxfGYu5aibxrM8xnaCdCcC/+/Nejc8hc9g5M=",
    "pom": "sha256-xteHQcQ8zxDV2l8OBA3t//2iC5dIyqA43Fi+JdNckKM="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-android/2.9.2": {
+   "module": "sha256-07Z5p/JqSFVh7VhXP/euCBD8YW7pVvie5I5JpQzNjdw=",
+   "pom": "sha256-1d6EHGGIsb7oEBDd7qi2Z/1FhiCgbVka30CS/Opbvbg="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-android/2.9.4": {
    "module": "sha256-tjes3YqrU0iXRmGDCHSnRWusNB9DoLKBgnzGsPz8c8E=",
    "pom": "sha256-lmC1otgP/g8OW0+ZO1gdFZcqjBSq5ReEtgl7yXvgN54="
@@ -806,11 +910,6 @@
    "module": "sha256-89wO7hdOKXAHGaQDgz2t+7jn36k9yHQjXgCPOG0ollk=",
    "pom": "sha256-Tpgo0jp2H/l4HOwNM40yAF8S5Y3V5FAdhP0OJzgTFnA="
   },
-  "androidx/lifecycle#lifecycle-viewmodel-desktop/2.9.4": {
-   "jar": "sha256-mPgWvmhpQHyH1GBYdW+XeA+mxs9hrNupchb0E3Ma8V0=",
-   "module": "sha256-73aG2pDJWnP0A+vKyHzwbNdR5JGecf4gqRFFm8tIT1s=",
-   "pom": "sha256-sLwaHSilS9d4oSYQRI0o/tYDh3gfHNWa+r40sdA0XSs="
-  },
   "androidx/lifecycle#lifecycle-viewmodel-ktx/2.11.0": {
    "module": "sha256-KzWhOBOXYUrRPPMByzaFoVvk1Q0VhDduflQYAQvUCW0=",
    "pom": "sha256-mM7kAGI0QGPu8/cfnWYDLWnmMEughYVh/II9c8YbY7Q="
@@ -827,6 +926,10 @@
    "module": "sha256-Q1HpHBOx5igsrpJCdnmeDv26Z7gB8SFCR5lk4Lm59+4=",
    "pom": "sha256-ZY0ya2agdozNNd+Fx0h0lFacY5UeCQw6GwGbl7uKARA="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.9.2": {
+   "module": "sha256-Pdf7u7jbGuyG6pLzHDbU6/5R2HiMprZqb9pEGTad0P4=",
+   "pom": "sha256-EFyoASTeqUKvw1W8uoQdMRsM4AytZLh85lcp98JIDE8="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.9.4": {
    "module": "sha256-v2TEw89a1f5db9Dgd4fsaAVMwib59nDgWvXvnaZ8JZM=",
    "pom": "sha256-NKuEkea2MRI85ffwrgbfojjCEdzz5xAz7WFlb51HcYw="
@@ -836,18 +939,16 @@
    "module": "sha256-ln0f2kJkS1Xo+PWU3aKHBJ0TE8H9JDehZiVnaD9+jAc=",
    "pom": "sha256-ecHtcIfoJLNfjz7NVpLOeG7KTQw9LI6UuvFPf84uiag="
   },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate-desktop/2.9.4": {
-   "jar": "sha256-PgtE4lFOr91pONVFfZ9G5HhQd8RdO0NktcI8TcuT79M=",
-   "module": "sha256-Zz9dNS3D2hsaNY5aMO9+FjIZs6HXA27hjJNQxT8F8rE=",
-   "pom": "sha256-MV7u84MhWBlbUY4+zOEEWkqSmexIP1YYh2BuVf9qHLk="
-  },
   "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.11.0": {
    "jar": "sha256-6slgN7pqI0mCgVTT0snJKuDJTzd+suuT6ZdU86f44nk=",
    "module": "sha256-3GdQppkb+qwIF0aYZf4sywHiYYagOGKZpdBWusLMcsw=",
    "pom": "sha256-SFIf6vnWMXQ8sHwTjnfDT59/YhgE5/TpFip/teKM1Oo="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.2": {
+   "module": "sha256-wXhdcTP8/hFpz0tPbxgER3wdpv/XmtVg9M7brfFsHo4=",
+   "pom": "sha256-8no6SPJjUb0t4pEq7j9zarJufDfXj4fz9VR18piHIKc="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.4": {
-   "jar": "sha256-wMw+Mfw1hIbZbwJw3+Kw9E+YXwyrDvp3OipWfVX3YaU=",
    "module": "sha256-Q4nMoKmoAace/664j4nwoD2Zwivgk8U5qcD5w5YpVBY=",
    "pom": "sha256-aRK1XHRcV57G/L6wBl1aF9i18G3QpYeIA31B5A21AgI="
   },
@@ -856,17 +957,21 @@
    "module": "sha256-g5OqCT5+hIkC3ps8zAoSJpEGrG53PXX/l/l1QpXEkpg=",
    "pom": "sha256-4i6g/KNu7T9kkSD9rc8dlvf5pH1YRyBZ0jSwzGLJ9XA="
   },
+  "androidx/lifecycle#lifecycle-viewmodel/2.6.1": {
+   "module": "sha256-K0BvrqXBLyuN9LemCTH4RmSPLh9NeDYeGY0RhPGaR5c=",
+   "pom": "sha256-3C6OZdtT0hZZon7ZO5Zt7jNsHC6OhyhhZ3OJqZuLkTQ="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel/2.9.2": {
+   "module": "sha256-uBT8ApPfHqN+GfIGrRg3A/+bslTdbarvXl59H4V/4Yw=",
+   "pom": "sha256-qsFQVEEJtWQoOeo5u2P7e5B6jSK3wXEWmD7YpaI0unw="
+  },
   "androidx/lifecycle#lifecycle-viewmodel/2.9.4": {
-   "jar": "sha256-VBDN/cPyW8y1pNvYEhpdN2sTeQQc7Gsdol+ZZ8oJ8Bk=",
    "module": "sha256-lk1p1rh3KW6Lead7uCbvX7GGrsqnoaf/d2+yJQyZMAY=",
    "pom": "sha256-BU22+S2SMBA7OsqLDavMDWPeJuRA/5jrWxmiVV0+sDc="
   },
   "androidx/lifecycle/lifecycle-livedata-core-ktx/2.11.0/lifecycle-livedata-core-ktx-2.11.0": {
    "aar": "sha256-QI+smbYafKnQYg9PJIkfhcFO4AfP0Cerw991mjGwCGo="
   },
-  "androidx/lifecycle/lifecycle-livedata-core-ktx/2.9.4/lifecycle-livedata-core-ktx-2.9.4": {
-   "aar": "sha256-9Vt6jUM+m4FjFUzKpC+ivlXHDNHt5e7qUhpLS4hN1P4="
-  },
   "androidx/lifecycle/lifecycle-livedata-core/2.11.0/lifecycle-livedata-core-2.11.0": {
    "aar": "sha256-ObJu8eCB/IjXBU/xpj0KXXGHY3PDOnEat4nIIo0CWtE="
   },
@@ -876,9 +981,6 @@
   "androidx/lifecycle/lifecycle-livedata/2.11.0/lifecycle-livedata-2.11.0": {
    "aar": "sha256-G8KOQOBv9eBHi5J2ymKHzmmTQVtwkQdFrJFrFN7Jty8="
   },
-  "androidx/lifecycle/lifecycle-livedata/2.9.4/lifecycle-livedata-2.9.4": {
-   "aar": "sha256-8kDCyUqW1KXq5dN5wqhYnUJqM7mJ2Drp8OAfaVAsAYE="
-  },
   "androidx/lifecycle/lifecycle-process/2.11.0/lifecycle-process-2.11.0": {
    "aar": "sha256-l0Pwx7ryfTRJe36aHNSX2CYCUbAxJFB5Y6v6rWbD9VI="
   },
@@ -903,6 +1005,9 @@
   "androidx/lifecycle/lifecycle-runtime-ktx-android/2.9.4/lifecycle-runtime-ktx-android-2.9.4": {
    "aar": "sha256-lwGZye0awT1iCqjef4q7wozoBlPDzjKNCsLxUnK1bhs="
   },
+  "androidx/lifecycle/lifecycle-service/2.11.0/lifecycle-service-2.11.0": {
+   "aar": "sha256-Jiwk5SGMGWEMEqB0Zc804uRbnPY+sQRxAT9roB/xhSI="
+  },
   "androidx/lifecycle/lifecycle-viewmodel-android/2.11.0/lifecycle-viewmodel-android-2.11.0": {
    "aar": "sha256-UJqlwHEeYaFXECS0+EMdyaoglg0jy62wHyGjP9hkNSo="
   },
@@ -924,24 +1029,6 @@
   "androidx/lifecycle/lifecycle-viewmodel-savedstate-android/2.9.4/lifecycle-viewmodel-savedstate-android-2.9.4": {
    "aar": "sha256-B5RBxD+j/46noC3zsS7sSDw+V1g/gyz6/2Y3UFJ8FCE="
   },
-  "androidx/lifecycle/lifecycle-viewmodel/2.11.0/lifecycle-viewmodel-2.11.0": {
-   "aar": "sha256-S4Cc+etzI9IAUE6Vkh/rd3/wgCFcrbgjd0LV7Qult5I="
-  },
-  "androidx/lifecycle/lifecycle-viewmodel/2.9.4/lifecycle-viewmodel-2.9.4": {
-   "aar": "sha256-yrQEsF1frtIJEEoq7xTAy7MWq5+r5KjwN7BD5dL0NDU="
-  },
-  "androidx/loader#loader/1.0.0": {
-   "pom": "sha256-yXjVUICLR0NKpJpjFkEQpQtVsLzGFgqTouN9URDfjF4="
-  },
-  "androidx/loader/loader/1.0.0/loader-1.0.0": {
-   "aar": "sha256-Efc1yztVxFjUcL7Z4lJUN1tRi0sbrWkmeDpwJtsPUCU="
-  },
-  "androidx/localbroadcastmanager#localbroadcastmanager/1.0.0": {
-   "pom": "sha256-oAAEH1ofeSg8UXXhu2DPNoN4D0Acap00++l1ElP6b/k="
-  },
-  "androidx/localbroadcastmanager/localbroadcastmanager/1.0.0/localbroadcastmanager-1.0.0": {
-   "aar": "sha256-5xwyjO71xKfXby2G3xtl1l/irPhosaTv2Eo/NDNhhtg="
-  },
   "androidx/navigationevent#navigationevent-android/1.0.0": {
    "module": "sha256-b8YiSwG/j8V2ckv9jsyq1twZ5JFQSZEAywzaJOKMlH0=",
    "pom": "sha256-XKu7QPP7oRFmV2qDms9OtttZq15evLFjYdQfi+yAW1A="
@@ -950,28 +1037,33 @@
    "module": "sha256-OOEb49bVROGgC5h/dPVttS93u9ShNE8CLDbFLwFOFi8=",
    "pom": "sha256-ajt+mJsYqyUnTb0FMdzE1m5O+43kmF2v9TnVExKFv/g="
   },
+  "androidx/navigationevent#navigationevent-compose-desktop/1.1.1": {
+   "jar": "sha256-HX0g14JqLMY6zphizd2KcIWhGj6iz/JYwos9WOV/FDs=",
+   "module": "sha256-PyUHjvoV94YPFsnQOEzqAJ13qDkhODfIk7euVL/TU1Y=",
+   "pom": "sha256-uBODgunrV5Puxp6WdD0vifnYsS6z2ljaY3aWd3YylF8="
+  },
   "androidx/navigationevent#navigationevent-compose/1.0.0": {
    "module": "sha256-pRyPY8tfGIVhkD2PLvFJbZ7/V+es3fh9VoWbCYWbqq8=",
    "pom": "sha256-WImcZP76B2gGZiHImUOFGCxSoISKeMiCcF9efavZhHE="
   },
-  "androidx/navigationevent#navigationevent-compose/1.0.1": {
-   "jar": "sha256-LDVRxFHcUHv80eX1H6YdHpYxY5wqvZlPbxb8cnO4ibk=",
-   "module": "sha256-KALUd6Dw9CZ9+voyMRd2gsasxDouET6vN7hgAqHFwRc=",
-   "pom": "sha256-zIkB0X4mBgv69cACJvAMqesF5dOpBlpifyPq30OU0B0="
+  "androidx/navigationevent#navigationevent-compose/1.1.1": {
+   "jar": "sha256-8Rs8jRsdDiytTJGwS2YeRhA/q9xifnjOGbqpMsoBz+w=",
+   "module": "sha256-mRHHq8Ii1rIamHtkmiyaTmfxVKQxM7MmHVe1nouXYak=",
+   "pom": "sha256-BCd9nXEA5zapG3d6G+uYxLXFkSeV9fvsUajG+zOnWo0="
   },
-  "androidx/navigationevent#navigationevent-desktop/1.0.1": {
-   "jar": "sha256-Q97rV3T9c3+pReCaR/k7bxpQjRf6yPO2XxyGPn99BmA=",
-   "module": "sha256-kJ46U7h2B1HXmu9YZfS/SRoWCV2eGvvfueSKxovR/Gg=",
-   "pom": "sha256-MluouGydEyyXeA53cbo8k51iLIfAxYcHlen0OCmd93E="
+  "androidx/navigationevent#navigationevent-desktop/1.1.1": {
+   "jar": "sha256-TJJQjUvTucr7J4XoIRBX057YRltSlmAiOGShliXO21s=",
+   "module": "sha256-/x/yta0QMV/qKZTr+VYx1h1uB8m/P4nSTdIJbMADIJQ=",
+   "pom": "sha256-0SRvQmBMp1ImrIQPOQNR9Pg20P18gcepj/OabU/NsHY="
   },
   "androidx/navigationevent#navigationevent/1.0.0": {
    "module": "sha256-8z8eAwoKfRCqtgilpdP/cNJd8yXOglyiBKoZwOBXi1M=",
    "pom": "sha256-3n+uQrQjT2/tx3YlELy125hgGHvlbzv+w0tz225KIqI="
   },
-  "androidx/navigationevent#navigationevent/1.0.1": {
-   "jar": "sha256-PXBoRNxJYGyxqjzX1rJ/R/GA38TG1Le4DqR4/4jcvZM=",
-   "module": "sha256-NrRI1xJsSW2bEryrKNzWguxI7IP6x+VizS5LZSeB7xE=",
-   "pom": "sha256-h9uD3BBM9BeKnov3Wy44nbkXa1iDoTuNeiqEEGkG99k="
+  "androidx/navigationevent#navigationevent/1.1.1": {
+   "jar": "sha256-rb1XGqesdfrcwx+hoh/NNxilwPi263mqP4I/9hBVAns=",
+   "module": "sha256-7YnWBP05Hd0YMzf2S4b/ApCSk9dR6rLbyvWNIKM/kw8=",
+   "pom": "sha256-nc0ZmUWCIEQj5D3H8zVswiJdzA9ttBMPkH+Kynck8Vw="
   },
   "androidx/navigationevent/navigationevent-android/1.0.0/navigationevent-android-1.0.0": {
    "aar": "sha256-zaS7g9HIkqIIcy6ZwtWeTyR6tcI6HSUk/ABNsuTpp4A="
@@ -979,11 +1071,9 @@
   "androidx/navigationevent/navigationevent-compose-android/1.0.0/navigationevent-compose-android-1.0.0": {
    "aar": "sha256-XO4Bjb4TC1ONLEPMbzg6EJqY8ZupyNem3ajKkKIDRnE="
   },
-  "androidx/print#print/1.0.0": {
-   "pom": "sha256-YkgsBZSEG+4ku5lqu2y3syCmo7d9yp8KC6T+O+VTCqc="
-  },
-  "androidx/print/print/1.0.0/print-1.0.0": {
-   "aar": "sha256-HVx/MTWhu6Zh/Dc/1y4R6wpK27M5Z4eCbdjkGQ1dnt0="
+  "androidx/profileinstaller#profileinstaller/1.3.0": {
+   "module": "sha256-oW/lEeWZwgQtoSK+CVaa7NP0+QytN+8IvQu8ORGMksg=",
+   "pom": "sha256-EsvAHIpa5LQSyvPFoGYszSgALe3P8dvmwqs2Zb6fdYw="
   },
   "androidx/profileinstaller#profileinstaller/1.4.0": {
    "module": "sha256-Ob+ZeijY7tLLMZgZ9vNSobo6eLnJeQBPvgXia499Fgs=",
@@ -999,6 +1089,89 @@
   "androidx/profileinstaller/profileinstaller/1.4.1/profileinstaller-1.4.1": {
    "aar": "sha256-tRn5MX3tHiwcKZMDjAaS4w2jJsqZCX2TMf8tOlhhpCg="
   },
+  "androidx/room#room-common-jvm/2.7.0": {
+   "jar": "sha256-sqALiMi42BDQfsvfkv3/R9t/DqiE7+XDHNp6UmybGuU=",
+   "module": "sha256-spo0zB4zdf2SApU2qych9SCnOxwAAAc5935I684GnrM=",
+   "pom": "sha256-jqAbXXin7uVpeXWrXQ71uKrR+VZtyRWxgHhY9rknC+g="
+  },
+  "androidx/room#room-common/2.7.0": {
+   "module": "sha256-7HbDv4WtRYn9CMNSIAGv+niXDrd3IQfLXgbvYON6dOs=",
+   "pom": "sha256-/NHMaEUFNJFmGFvnQAFSeTMc+tb8gbp6Dwqc5bHYvjM="
+  },
+  "androidx/room#room-runtime-android/2.7.0": {
+   "module": "sha256-aj3Y5Ew+Kq0XPFoP3iJC0y6re2REoCqmtu4U+ewI9E4=",
+   "pom": "sha256-9ZL1QanBnlBqsrAz1YmmEkiHr/WBVs63R9tMrk8eg7A="
+  },
+  "androidx/room#room-runtime/2.7.0": {
+   "module": "sha256-hFvOPtZrDS3j59zXLIWeCw7+KV7+DStX6f4ptheteWQ=",
+   "pom": "sha256-n/HDkKw80IGMI6ARZ2ubg+Pi3b0bZKRXYfBdABPxGvA="
+  },
+  "androidx/room/room-runtime-android/2.7.0/room-runtime-android-2.7.0": {
+   "aar": "sha256-gxC5uhAWRr14+d1lpciujIIXG8+oNB/GRok8nozJqFA="
+  },
+  "androidx/room3#androidx.room3.gradle.plugin/3.0.2": {
+   "pom": "sha256-6xc4UPo9yKhtHi1twCOUZ/3+npxkzb5m0PVKOUvMkK0="
+  },
+  "androidx/room3#room3-common-jvm/3.0.2": {
+   "jar": "sha256-i77GUB/cRNxD4B1KpDsrUJwVfDPqG9IROZyk+CMlLcs=",
+   "module": "sha256-QZXCPj9hFhUCyochQgO1N12fpzzDRq3x91aI7f4WHB0=",
+   "pom": "sha256-g5sTSQAVWvt36h9LoPYaZV5wddlm4+RD5ntgeVL7jZg="
+  },
+  "androidx/room3#room3-common/3.0.2": {
+   "jar": "sha256-CCM2YSe8+A/jBgWS5wKleltuKHIdHN0+RshwvwR2dyw=",
+   "module": "sha256-T6y6EMoFMyKLpdqX9/FYsHj7KD5TkppFSQixD/cKVko=",
+   "pom": "sha256-uyekltUzzwcQPwvDtXQjq+HW7CWFdkGs0HWSnvLwLOY="
+  },
+  "androidx/room3#room3-compiler-processing/3.0.2": {
+   "jar": "sha256-1hIpDl3hvtwdSUmW36Cs4qcrVHXhOccjG+0j+7BO9S8=",
+   "module": "sha256-605KShA2CbxmII9htMDjB25vlsXzPd8UeorC5xCipwA=",
+   "pom": "sha256-uoq514AKf/M4PHWxBgu5elAxtgCnKP2FmxsmqqUZ0rg="
+  },
+  "androidx/room3#room3-compiler/3.0.2": {
+   "jar": "sha256-VHWKrt4GARus8AuXV9AJqvxtBB/q1Cc8UFzDEzwpsRE=",
+   "module": "sha256-qi5qFI88zicbuzZ+QGF6k1Kc2ZOCrb9hkT/bm2Qyq8w=",
+   "pom": "sha256-0uvUxbDYHN8MpzxRrOQlUTMFHPg6KbEcjfHsOVE3kjY="
+  },
+  "androidx/room3#room3-external-antlr/3.0.2": {
+   "jar": "sha256-P7Ur3wf1JpltqNVOR4alda6OUweJV5K1O4muA/jbhbI=",
+   "module": "sha256-F1Jhc2nmB4E0H4TGqub5Z1xYduQCP1UxQ+ufiByA7Go=",
+   "pom": "sha256-/yr6XFa0L83g2RjbsziUTF0eceaLsTqO+QJrD0wQNM0="
+  },
+  "androidx/room3#room3-gradle-plugin/3.0.2": {
+   "jar": "sha256-HlhgO219cXPO+Pj0Cb1034Lwf6fJNp8mi3KYPJHW7fQ=",
+   "module": "sha256-1J5rM7brfnxa1R5JDBAGehDwXHUec/J8D7UpnFZO2bE=",
+   "pom": "sha256-zNeJvYcKegH6hZfWzaiyq92mPdfTzUQvoG8QHO5eFIQ="
+  },
+  "androidx/room3#room3-migration-jvm/3.0.2": {
+   "jar": "sha256-mqoCKcvKbOxLmeu8R8YcjxEx+NwTjeWLlrKAtLrXAG8=",
+   "module": "sha256-8SqH+4zSbA0KjfwLihlQ+6Pjaud9hMoE+juI2l9W7So=",
+   "pom": "sha256-jO5f7NG3L8EWxkjQGzyOY2bplthYwtG1W33ebJzVJrk="
+  },
+  "androidx/room3#room3-migration/3.0.2": {
+   "module": "sha256-oho1xUmwwcNdpsP2kFfMboQcEyY0tPXYt2h6f9FFP6w=",
+   "pom": "sha256-mOko+1EGe5FJku4750ofLDqc3o3PQzetCF1KLygjLJs="
+  },
+  "androidx/room3#room3-runtime-android/3.0.2": {
+   "module": "sha256-w/BphyJOle+kBQ1gpaH5GL34W9/huoDLICAWTFwX9K8=",
+   "pom": "sha256-B80lN0u1HTx2kDoHvWAL5jTrqO4KzXox5lv887ueaFc="
+  },
+  "androidx/room3#room3-runtime-jvm/3.0.2": {
+   "jar": "sha256-0y7P9LmY5nTd7BCms8rOwQddaBbmZjS+DpvE7dIrOAc=",
+   "module": "sha256-9xnxhmsuRwYF4jjkHaDIMq3NYOpFfAqCtEHNRTK5Jjk=",
+   "pom": "sha256-YQnYwHxSLeBlh389iKf6BlHGjpWzZZ7J+wEDfzbti/4="
+  },
+  "androidx/room3#room3-runtime/3.0.2": {
+   "jar": "sha256-Hs41B8xWrXJXdGPfY9FHuGP9lJOYQyDS87brHlpL6zI=",
+   "module": "sha256-PcbK2Ts11f78fYaldRmOwz03ego5x6JscYCBiXqF1LE=",
+   "pom": "sha256-tl+DqtF6Uaw6pZjjhLO4MCS8CJxqNDpntr03eL5bfII="
+  },
+  "androidx/room3/room3-runtime-android/3.0.2/room3-runtime-android-3.0.2": {
+   "aar": "sha256-WNh5aPemkFfIjh+eOl81lhDKbxRoUnbvv7+XfYGPuKM="
+  },
+  "androidx/savedstate#savedstate-android/1.3.1": {
+   "module": "sha256-6ZSZTH3vYMBxFxko7cRaAeOwfjaSYcZp9QgtMGobiF8=",
+   "pom": "sha256-jZu80vbC0Z5MSBeOubvqX/IAk8gjY/uyUQtx/q+OUNE="
+  },
   "androidx/savedstate#savedstate-android/1.4.0": {
    "module": "sha256-AGJRTcuAwup+BBH6i+VFUIU7q3v2sb8UwlF8Lvh0/1A=",
    "pom": "sha256-tEshW0zOJMpktfqlj/Rj9LkavAKvlbpAWt5IiCj093k="
@@ -1022,6 +1195,10 @@
    "module": "sha256-5z8s+IGOzjR9i13/mQ0Ntjmn37j8yF7uyyYYOD9+zvc=",
    "pom": "sha256-jxFKQnNTWta9y+0Zhs/dmNlV6804oyqP7k7n3I4hH14="
   },
+  "androidx/savedstate#savedstate-ktx/1.2.1": {
+   "module": "sha256-lDWRhLK6UcD0mKK5BV03s3IjHvm8xUpJcqyZ8DA6//E=",
+   "pom": "sha256-0JVTIR9nA7Ga79YI1gB8dxMtJ6KBVWqOaJ2Sdk7CfTs="
+  },
   "androidx/savedstate#savedstate-ktx/1.3.1": {
    "module": "sha256-WQB9jTPPFm/f0am/Vsz9IS6YIsBLOnQZZvrOWRhhBlU=",
    "pom": "sha256-FM7JH3Pd5NTHoR7GYLbF0IPd3zDvQSz2oXQ9wQpipbg="
@@ -1034,6 +1211,10 @@
    "module": "sha256-W7ZW/HYNnjmWtTUWDLtBBgM8n3NukInm706wxml4UGY=",
    "pom": "sha256-DTO8KF3x4S8ieA8WJKbws46iphgbCVXsZkHK9iDFDL8="
   },
+  "androidx/savedstate#savedstate/1.3.1": {
+   "module": "sha256-f0RPZf6XnogYNnLa1arxvTn5HYDKyXFtPYTgZkyVkz4=",
+   "pom": "sha256-GhLo7FM8a1UtSX37R/rRo5zQuZY5e3S5YDeo4breW1k="
+  },
   "androidx/savedstate#savedstate/1.4.0": {
    "jar": "sha256-CYWWyN+6K+9EvgN/PT+JzdARWHUF7YL6Yl8qg6ItZBU=",
    "module": "sha256-oPKsWgdgY/DIE891pG37eAvVpaLIZ3JAvKhVFVTaj9I=",
@@ -1048,6 +1229,62 @@
   "androidx/savedstate/savedstate-ktx/1.4.0/savedstate-ktx-1.4.0": {
    "aar": "sha256-I1k5OURrxaFUoeNf3dh7gvGeKt8HIgfxFb8pqLQxwdM="
   },
+  "androidx/sqlite#sqlite-android/2.7.0": {
+   "module": "sha256-FfTsyXUFnm6dVout/PoYc8SbUSRg295/UmcX+elRgwY=",
+   "pom": "sha256-c8nX2lkNCwFsEMTDDFxyiELnWnm3cF1w3JoJdTO5M4c="
+  },
+  "androidx/sqlite#sqlite-async-android/2.7.0": {
+   "module": "sha256-/2ZHtVnDfTyQfVSi+WjOTgUZDK+naL23dMVwGmcVejY=",
+   "pom": "sha256-6hBKrbekefgKubDxvlEIXMBje6gQ+YMQpdzEUOAkEeU="
+  },
+  "androidx/sqlite#sqlite-async-jvm/2.7.0": {
+   "jar": "sha256-2nsEV0TrL5tUYtixpUVXqmoU1J3P7pc5nv0VukV2BdM=",
+   "module": "sha256-BG9fvQn7cb93vjEf3xiR3S/nom74Bjr3F47FDVK4WCM=",
+   "pom": "sha256-pi56CCMjrSPOWHF2NiLJ61aKtNteRUOwwYiP5vz2dic="
+  },
+  "androidx/sqlite#sqlite-async/2.7.0": {
+   "jar": "sha256-0iqlMQmZpgB7drJKo7beppNi5/M/X6Syep9BgTl+Y9Q=",
+   "module": "sha256-KPSt33UdNRNuq6AZli3ovMCqJI+vQF6m76w46m1gTSo=",
+   "pom": "sha256-KrYoTBOznISFYFxJ6W57mLwfFpZujbDTVyv0UDq5JMY="
+  },
+  "androidx/sqlite#sqlite-bundled-jvm/2.7.0": {
+   "jar": "sha256-ZuUxtb9FyMR9jKRDZCWIV3/wJ+YQs/uLZQCglY9PEuQ=",
+   "module": "sha256-UKXi5Rcb9JzIrG5wXociQMF9rKr0StkoH814hVc9g58=",
+   "pom": "sha256-juZ+yt5J3JHnbgT7gO/MuzAb/mnTZYh0WFKs0lcDI70="
+  },
+  "androidx/sqlite#sqlite-bundled/2.7.0": {
+   "jar": "sha256-70TFdeR4fdIoNbSt86qxW5Z/TmRJGS5IVn5HP4P7ls4=",
+   "module": "sha256-KlDoUmOTiX4qwjwY8165cMqwAMKbI8Va3HpMSYrojwE=",
+   "pom": "sha256-AfLfhZwT+KGCGTPNq95exswxO9ngJP/Wfyq/oi0yRT8="
+  },
+  "androidx/sqlite#sqlite-framework-android/2.7.0": {
+   "module": "sha256-tKCuJ2MoAK2ExOOmGTXgc+54ji7gXTUCP+w4iPYftDM=",
+   "pom": "sha256-hvK6vYZ6CjAnvhc8vO5iRHPGfX/WgzLfrFwnTHofQzs="
+  },
+  "androidx/sqlite#sqlite-framework/2.7.0": {
+   "jar": "sha256-b4cmx0hNAEfUQuvkaokkdzXUd6GDoy/Nh+HJBLdyP9Q=",
+   "module": "sha256-c+27amSfCkHQpaj4dGOCM2QHpBb3Q0qxQ2nzQGBU6+E=",
+   "pom": "sha256-mOfzdmIR3Uetz/201EahXpX2egRIxSlNRRCOziIestQ="
+  },
+  "androidx/sqlite#sqlite-jvm/2.7.0": {
+   "jar": "sha256-em2Nta42PZak9lybb2szYbF4xB4VpPBrss1ZQDgHR08=",
+   "module": "sha256-vkKNC4xcocsViDwV9oDZyTV6DkAxo+HzWYuhYNrHm0k=",
+   "pom": "sha256-W4kj9RrvifsDzV00SqGTp0oOzi4aa9HHit/y01zfCcA="
+  },
+  "androidx/sqlite#sqlite/2.7.0": {
+   "jar": "sha256-XuRUUAIvo7fPtdEDfgXQ0zKGxl9b4EdGEYkkc5iTCXE=",
+   "module": "sha256-FsWdq4FkIGUQJACIfn+AwxEXavy09g64Llr28ps/3FY=",
+   "pom": "sha256-MaLLF88w29Al7VDyW50l4PzXkGCbIUc18PrJR4z3va8="
+  },
+  "androidx/sqlite/sqlite-android/2.7.0/sqlite-android-2.7.0": {
+   "aar": "sha256-YWlHMftxCNQOK5/7tyryH4s94ztK8wQTDMYvQvpeAB0="
+  },
+  "androidx/sqlite/sqlite-async-android/2.7.0/sqlite-async-android-2.7.0": {
+   "aar": "sha256-vGzhvjQAC9mlMr+meanllexGE43qEDsa9zCe3CabCjE="
+  },
+  "androidx/sqlite/sqlite-framework-android/2.7.0/sqlite-framework-android-2.7.0": {
+   "aar": "sha256-HnQ5buoGzmbyNNqK43AqyBPVUkRkJQhXwUNZJ8GmPcY="
+  },
   "androidx/startup#startup-runtime/1.0.0": {
    "module": "sha256-QO/8oNbuH94yvClol+VOu8xM9KopsMUxA2y9KoJKPCQ=",
    "pom": "sha256-GQtlQlHxEEUvZ/ahPXZuj+4IEfB+bwsPd9WJBiJqy6g="
@@ -1059,6 +1296,10 @@
   "androidx/startup/startup-runtime/1.1.1/startup-runtime-1.1.1": {
    "aar": "sha256-4KYymjcSYv5MRQNytw/a8zt2nvaRcJRyN4fPzolrHdM="
   },
+  "androidx/tracing#tracing-ktx/1.2.0": {
+   "module": "sha256-OSiLI8caQ5ETKuyZUfXif0Fyeizf9pxuS07OSfY+VAw=",
+   "pom": "sha256-iVi1oBU8GoLLEzcD09ERVYmHOCgKNU6SyhgX18pvTLc="
+  },
   "androidx/tracing#tracing/1.0.0": {
    "module": "sha256-/Ish6+X6OnyW7gmLzc0A8HfrznPyQ/qFjisGcWFfddg=",
    "pom": "sha256-zQKZqQ1HINePHPtf91BfTbwacNBf4j/Z9NS3fqWcoF4="
@@ -1067,16 +1308,12 @@
    "module": "sha256-0NjUhra9MyBtvz8abRZ+m0PCaOpjwzIciGsVQ60F7OM=",
    "pom": "sha256-80vsTrWIcdMQApATdxCKqh6/53+m2IK4uGIAsVjibqE="
   },
+  "androidx/tracing/tracing-ktx/1.2.0/tracing-ktx-1.2.0": {
+   "aar": "sha256-wz+cvZMeYZDKOKoJv4p6ihk5HUsPt6dgWmtZ8tQlgNE="
+  },
   "androidx/tracing/tracing/1.2.0/tracing-1.2.0": {
    "aar": "sha256-b6qQOQ0f2/Ctuamb+Z3me5TGxvNa6pUQWTqdF5c3NqI="
   },
-  "androidx/transition#transition/1.6.0": {
-   "module": "sha256-x2PDdv1tOeUUd8kCsxXljKKh9H1LCZy5n0mhSL1hxWA=",
-   "pom": "sha256-Bw13lQEAce3vvvlLjJ1aLKxctfOxosXlWFRkOBd8jvg="
-  },
-  "androidx/transition/transition/1.6.0/transition-1.6.0": {
-   "aar": "sha256-JIxF4SVNMRgdIEewsBOU8JouU5pdnom3c9U8YsloYPY="
-  },
   "androidx/vectordrawable#vectordrawable-animated/1.1.0": {
    "pom": "sha256-J2ogEWtwX7dbkAPulJbFb2/TsyN1+yMkcoEeumCgQL0="
   },
@@ -1127,140 +1364,162 @@
   "androidx/window/window/1.5.0/window-1.5.0": {
    "aar": "sha256-XeLUiqV4QC9G3rUpSpVc7mLwx9jBhA72Jvx6+4q+Ivk="
   },
-  "com/android#signflinger/9.3.1": {
+  "androidx/work#work-runtime-ktx/2.11.2": {
+   "module": "sha256-Rln3oMOpDLRwRQYpx2V15ADdVqp7ed95J62vuuvBIME=",
+   "pom": "sha256-4j2Ywx5QSGGLS+WEoOM/MKxCc5T70sNhLdhQsvH/po8="
+  },
+  "androidx/work#work-runtime/2.11.2": {
+   "module": "sha256-3wU+aD5XOgibs1BT4WtaaIQVGBtRBGHk2wzgg75Q/T0=",
+   "pom": "sha256-8HA0l+oMbPTDskLvm6ptjMKMGUVj+VNA5X8O/0rinuQ="
+  },
+  "androidx/work/work-runtime-ktx/2.11.2/work-runtime-ktx-2.11.2": {
+   "aar": "sha256-H0kISDUI14DRndtv80XHVnIyc4hJnX3bt90N1rWIp1M="
+  },
+  "androidx/work/work-runtime/2.11.2/work-runtime-2.11.2": {
+   "aar": "sha256-ftVdMI9y0nS61ysiTVaPcK6CuWjeQK6jFGVoj7XAjVw="
+  },
+  "com/android#signflinger/9.4.0": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-CSYW0eNrT/5fw1klNlR7erkRpgSIpDlbLmZuVVQNUqk="
+   "pom": "sha256-9syUmkCUVXkeyVHqGB9P8NtRf+a5vTSx/dmWZYyJrp8="
   },
-  "com/android#zipflinger/9.3.1": {
+  "com/android#zipflinger/9.4.0": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-FGbpNWjSTGsySL/b5Mg7D1XgW2G5WAyJRYKf3kZgCr4="
+   "pom": "sha256-vUigHvlWaCp6RwtW9rnDACFfRAgQZX6sZtCJ4LQsKWU="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.3.1": {
-   "pom": "sha256-lnT8wnuCmLIRWufuJYNtv1yZyKHcRzVhtRZ6GsK2a3o="
+  "com/android/application#com.android.application.gradle.plugin/9.4.0": {
+   "pom": "sha256-YBSNhZde90aNKqu9JUHu0PFkVIFjS4EhTSwjXAeSAyY="
   },
-  "com/android/databinding#baseLibrary/9.3.1": {
+  "com/android/databinding#baseLibrary/9.4.0": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-EokmuyH/5wL4nsO8+Eplulg0dJDNWCUHLjyS+G+Od/8="
+   "pom": "sha256-uQuC7gXc4uH9fuO6PwRNS0994XhvDW5kKVvMebkoM3M="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.3.1": {
-   "pom": "sha256-zA0uAddI+V0od8ZzLSzk/Rl2SGQbe6dj7KMVoy1rnRc="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.4.0": {
+   "pom": "sha256-qyGYGb2jIOhiCy/BCAHChn/rtlpK9opEJ57FbzK/Of8="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.3.1": {
-   "pom": "sha256-kKf14FXa2ErEOLBYmbxfHgRCQUkIm/HhrG+aS1ClTA4="
+  "com/android/library#com.android.library.gradle.plugin/9.4.0": {
+   "pom": "sha256-x6VIUWpZFnZRNVqK0rensd0cu9rNi/DX6DcjQcaNSlQ="
   },
-  "com/android/tools#annotations/32.3.1": {
+  "com/android/tools#annotations/32.4.0": {
    "jar": "sha256-MukCJq5Me1ntYbBmia6DVrqwgM159laUVf2SklQ5ozk=",
-   "pom": "sha256-Su4/tPXrrJ20JGWiIHfsHmz7J5jZopeZljsgwkLyel4="
+   "pom": "sha256-qTOD3HPfY35DHxdNiOGrVLAbrRCDurWKdg6udzk9Ohg="
   },
-  "com/android/tools#common/32.3.1": {
-   "jar": "sha256-LLXftf/xRAiPGIh8Y8jnNoA07eMedBNAWsMlHR65oUc=",
-   "pom": "sha256-JrqSM5TvGcvT4qUxqIwBjR96hz7mG64YeAtccaqSmQM="
+  "com/android/tools#common/32.4.0": {
+   "jar": "sha256-5S4JcRmjSpcg3+06vyfCVgWPtiEEFEk2L3k+/9ZYrRc=",
+   "pom": "sha256-q0bGo1JqP/2GFiBOZ5fWjxvrsDbGAcx/ZBHK1Ho21N8="
   },
-  "com/android/tools#desugar_jdk_libs/2.1.5": {
-   "jar": "sha256-2ARL764JV4G5qAvx+qku3DA4LXXUN0dnhMG/mRWYqXY=",
-   "pom": "sha256-LhlYgPFdRUXI1gstLKxSIBzPmNt6Kdsld61YJqkw/Mo="
+  "com/android/tools#dvlib/32.4.0": {
+   "jar": "sha256-/5EKc0m8fyLtJgHuSK0npsW9J7WfgsRhChLQpMRov0U=",
+   "pom": "sha256-oop5BaJQ4nSufKcoo6s8SwvtkAitx83xI3mU9yAxvi4="
   },
-  "com/android/tools#desugar_jdk_libs_configuration/2.1.5": {
-   "jar": "sha256-e8kFGzoewZgGMR3Laqm5un75wiyqb0gQ2lW94oX7d3A=",
-   "pom": "sha256-sgmXNbk5BdbwG1LhNtE2QoDNanLG5+o74nSmxncD8rQ="
+  "com/android/tools#play-sdk-proto/32.4.0": {
+   "jar": "sha256-z3e0eQgpCJ8S78ihHVNKxZzOpOjayyoeehTTYf0RBgI=",
+   "pom": "sha256-N/P9kAa/Z9ab7GKYL/jpn9NwlKL3WaWNhezpAAKOvaM="
   },
-  "com/android/tools#dvlib/32.3.1": {
-   "jar": "sha256-UuJ/E2TNtdT1MfUuTuxa5I2gQNqpQX1PBt32oXmaBl4=",
-   "pom": "sha256-oWwMX99GotcWPF8MylNb/9VtxfLw4H5nTiPBmWUaqAY="
+  "com/android/tools#repository/32.4.0": {
+   "jar": "sha256-n9QZ8zB75jOq97ArUoMlIcEwDUv5BYzug7sRE5mQp/k=",
+   "pom": "sha256-pd3QCB3GcQeNLR45tNEIbF8Jc9HVcso5rbnFK+2ron0="
   },
-  "com/android/tools#play-sdk-proto/32.3.1": {
-   "jar": "sha256-Q5UdjSh/J7PBJCE5F5iZr1xWToYrdgNT1Vjk9zqIHgM=",
-   "pom": "sha256-Tw3uGA+rxCYGnL9HGfzTR4YL2lgXfiVHndE07kmyW3s="
+  "com/android/tools#sdk-common/32.4.0": {
+   "jar": "sha256-Dvg/XyEvL86DAKFnuiVtHNgeTNpq3IaPcCWo290q4U8=",
+   "pom": "sha256-op54qbU8hJQN1+o2GXe9DoMo3LyvO3zj5BZhOKKlDao="
   },
-  "com/android/tools#repository/32.3.1": {
-   "jar": "sha256-uUcLsB+9j8rUhH4dEJZ7IPqTJVNhwNKyED/G3P8TsXc=",
-   "pom": "sha256-I5WOK1KCf4u6/ffnRX9RHq6GqstfaXJXXWxKCCGf3wA="
+  "com/android/tools#sdklib/32.4.0": {
+   "jar": "sha256-0Lvg4DFVp73ZusA1Z7ayZ5f4GnePVdXq3D5x56CidDQ=",
+   "pom": "sha256-vpumml4p3z5X6bCa5SJK7sGU4n2ogTlmp91A3wmcHqw="
   },
-  "com/android/tools#sdk-common/32.3.1": {
-   "jar": "sha256-fTQwgkEHHkgvR8y3xbpT6DhYNmkFBhl5rk7UYjxtzdY=",
-   "pom": "sha256-p9Lii7VvfZWScm63lumPFicwRmxupyLM7Bi+19bC5n4="
+  "com/android/tools/analytics-library#crash/32.4.0": {
+   "jar": "sha256-ecDn1TMmMbutPABYaF6QJwpMLjB8twTZMfr8DY+wOtg=",
+   "pom": "sha256-InxHCLcCKTB0tfJW5sf1EvhLYVlq0OmAGKTYg1Iq4wg="
   },
-  "com/android/tools#sdklib/32.3.1": {
-   "jar": "sha256-RDPKN52wqfe9Cl1bkxsKxnF0exB5FwbcDUKjSNrLt4I=",
-   "pom": "sha256-6w/o5i36EakHdlmM57bxHj8XNRq3X0IgonHTVWbF+eg="
+  "com/android/tools/analytics-library#protos/32.4.0": {
+   "jar": "sha256-VKky4VWeO0po39DVLyK89DaALwY/72yzIAP5HH3UPGA=",
+   "pom": "sha256-mjT5N6ZSy7Jdgy+lZdirKAJfqRNShkurhf5rz5+yTyQ="
   },
-  "com/android/tools/analytics-library#crash/32.3.1": {
-   "jar": "sha256-ieM7Pq8F53V2yIyhSkWMR9/gc177+kjuGOX6hflfbyo=",
-   "pom": "sha256-MXeJhfsOZK1mEGb0Ai0mtp7crCH9KBbr7b0zm2RCSAg="
+  "com/android/tools/analytics-library#shared/32.4.0": {
+   "jar": "sha256-bR6f5D0n/BqpnleSKFkFx/jQgdlnR6rbHnbMCN/9tT0=",
+   "pom": "sha256-//d+01bLsmWod9JfbNSpPR4b34T8cItlyDBAfcNZ0kg="
   },
-  "com/android/tools/analytics-library#protos/32.3.1": {
-   "jar": "sha256-6eP1AhuOxkFpsumkkjK76LKiPi3PMSI/mCFjIWsy0w8=",
-   "pom": "sha256-CKnyxaNvGJFOcpQYt6kZyhorqg3aN+JkLikHkE7NINs="
+  "com/android/tools/analytics-library#tracker/32.4.0": {
+   "jar": "sha256-qbAtqsMtD1kIpepi+9FA+dOmulE61xhn2+77suK/3RM=",
+   "pom": "sha256-9bwF3xr+rWR2MqYHkdcekmujAlElV1e9b+IezOX3H0w="
   },
-  "com/android/tools/analytics-library#shared/32.3.1": {
-   "jar": "sha256-FyoDexHa4PLLa1xHoAHJAa/PNjHGN1JvVF5FF7lztos=",
-   "pom": "sha256-lY0cItqasU4SOGkObKuhWOZqBRgKStJnL+1BOvcv6cw="
+  "com/android/tools/androidtest#android-test-engine-result-listener/1.0.1": {
+   "jar": "sha256-BLWMlW3NGg34fOsw7/RUEsUx88oKsm2hmjhjZThvjAM=",
+   "pom": "sha256-FnE5OYeA9EiVOY1K6QakjJbhD6O6r+fKjede08cVGPk="
   },
-  "com/android/tools/analytics-library#tracker/32.3.1": {
-   "jar": "sha256-8IPoJieYHb4TErXoBelHDSa0/1bQmuj93M6Phi0ugHo=",
-   "pom": "sha256-g48pgttR8kzTCJXEeBJCjwxYT83evL0G/1oSeDHktnE="
+  "com/android/tools/androidtest#android-test-engine/1.0.1": {
+   "jar": "sha256-oM1OJq2XJhJagoLdyEuTq596dqREitzv1PUcqPqhqNk=",
+   "pom": "sha256-McYAd5UOVn7fm+ApULXX4C/jnirJTB4GcM0/7crZQf4="
   },
-  "com/android/tools/build#aapt2-proto/9.3.1-15703166": {
+  "com/android/tools/androidtest#test-result-event-proto/1.0.1": {
+   "jar": "sha256-HKM+H5rNHzX082lrQhClLqtPSpHTu8gmqs7nMYbus9w=",
+   "pom": "sha256-qMylnWSTRKFmShm0440tX1C6QP+e0C8Idl841NKTD4Y="
+  },
+  "com/android/tools/androidtest#test-result-proto/1.0.1": {
+   "jar": "sha256-N6ev7nmfY0mXOBo/9XcaWLNjmVXvn7IOBIQN//FzSHk=",
+   "pom": "sha256-+v14ViNTNvMQOg4i4mtahxelSJh5CxcA401l1zT/yAM="
+  },
+  "com/android/tools/build#aapt2-proto/9.4.0-15978811": {
    "jar": "sha256-W83XH954Y8aMZ+5Kac+GIG+9Oi3mb1o+RiXOX7Tq0rU=",
-   "module": "sha256-o8WXbWWnh4IrQn0RQRDG5qt/qvuAcQeMM4BLskYDh4I=",
-   "pom": "sha256-+Baxu8UUqqY1UYZbNQQSs1OZRiYowdwLE4DsghYlKzI="
+   "module": "sha256-LFQF4gyCnpVFunvRqKX+Bw8kKdxTiBIoeNzXshHMnZA=",
+   "pom": "sha256-xlebmGEZkEfCabVfesvZsAbk4QyuA32sdlo0T6wclik="
   },
-  "com/android/tools/build#aaptcompiler/9.3.1": {
-   "jar": "sha256-qqPajpWKyUwzUihCJMgsDxU9y8k3bZ3cDY6TUIeEkwI=",
-   "module": "sha256-BxWgM637xsA0NJ5Fh/wSYy8vo/76hZF041CTnOko4DE=",
-   "pom": "sha256-kHDXzZm0mqeu4/3jogAZPEXCvdRkhaX5/p3/Og4OOJQ="
+  "com/android/tools/build#aaptcompiler/9.4.0": {
+   "jar": "sha256-4q2jI2kkULb93bPpe9ZZXAONelgIN3scDwtjrieS0t0=",
+   "module": "sha256-Wd4rxQwWbLBoeYBdwtFChPWvD8n7l7CmL4YpmaIlYOw=",
+   "pom": "sha256-VLPguWcC+tql6ypogOQShKNWzXTtp2l65TUH910TR2o="
   },
-  "com/android/tools/build#apksig/9.3.1": {
-   "jar": "sha256-VizQqIiQlg0uzkjhFsYfEociIvHcwwaJB5k4K8AZsgE=",
-   "pom": "sha256-d++GaP+QFATu4vPowhI1D24yHu/ZCHVtJr+qVuPwNO4="
+  "com/android/tools/build#apksig/9.4.0": {
+   "jar": "sha256-euLlmAx32FPjUTB07nyCK73NzeFmiInRf6p/6LyKqCE=",
+   "pom": "sha256-3tu22Ha6+7TPbUpWY9nOyXZnLG9JJF/2Njiles7kbnM="
   },
-  "com/android/tools/build#apkzlib/9.3.1": {
-   "jar": "sha256-pxRphRErupEYwEsOl0W6tzamZzqBQ/FGfC8+TCYr3iQ=",
-   "pom": "sha256-dGpOQfFztE+vSoFe+lD+ZtD3zCdiZjknZUsxBEc14FQ="
+  "com/android/tools/build#apkzlib/9.4.0": {
+   "jar": "sha256-SxYYnuYKY6srBN363k6FHIWX+tkXkjxNsUBsEFckEH4=",
+   "pom": "sha256-7eGEWiYznP4MqOb+cOukSkxr+5BV7WqIKVVg/VGqC6c="
   },
-  "com/android/tools/build#builder-model/9.3.1": {
-   "jar": "sha256-8do5jdQNKJrlZgIrBXx8572Ttg0NdH+ZONtkXwyHK/w=",
-   "module": "sha256-FWVoWoCVsXD8jYu7nBGX3U9L3FUuVBrwbzySiIFSoOg=",
-   "pom": "sha256-rgtHtqCsI1SLoJaomFEKEVUAlK/+YJPVE1I1BDYV1R8="
+  "com/android/tools/build#builder-model/9.4.0": {
+   "jar": "sha256-nsN9nWGIyErztKeBNLWkLnya7hzeAWnRPhVeHW7oFUI=",
+   "module": "sha256-lo0stT7ndEWhDNuE/cCIAPAfiYVlyJSNxUw/GGZyj+w=",
+   "pom": "sha256-59Gd8IUJaPiMLKPJBapQzG89pv6uIyx7KiGqWXElks0="
   },
-  "com/android/tools/build#builder-test-api/9.3.1": {
+  "com/android/tools/build#builder-test-api/9.4.0": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-IhOs5hBmNc8XDhw/aSznBT56oLJCBJDZgRfag7Evg8A=",
-   "pom": "sha256-yQNOMW1P+N79xh8dOgJB/SK01Wc5h/Qe+BooSWl/Vd8="
+   "module": "sha256-0s6SU5r2D9ECWw1jO2YmJz6z2H+prY6RnDjtUa/IJ2I=",
+   "pom": "sha256-U2jFsxgR9DOvic39SQy0B8Cpt/a1T1saqE5o4e57tj4="
   },
-  "com/android/tools/build#builder/9.3.1": {
-   "jar": "sha256-hz4On+2odi6tD/HOYMMMwr8cCFnhOSRacjJI2ZiwCfo=",
-   "module": "sha256-LmEbS3sL6/33lJfM+JnnL2BThTcCVjcqSiLM6bTKUoU=",
-   "pom": "sha256-1uwopMlNEWJ/flwz53SGhZXqb3/dNUtrKYeptc6HUdA="
+  "com/android/tools/build#builder/9.4.0": {
+   "jar": "sha256-3McSbOkHergRO8KVGOaOQrBascntBTufl/RuJXOWSF8=",
+   "module": "sha256-0sJIhUQLCtAf1bJfDAB4OXEfXDtyCF6ibjN9/gviJwc=",
+   "pom": "sha256-92Ww/zo95ZmP7mEQ6Em6GRQC1ZSx/F/q2kkupi3AB+c="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.3.1": {
-   "jar": "sha256-Iv4StzDJElqDSo0Ax4RTzh+UtTiDMePTHXhAnXKYgS0=",
-   "module": "sha256-GrsKs4U3FN4h1YnUp6jXwB8siLenDnYE+WLwuCzfomg=",
-   "pom": "sha256-lpwraf+XSG7BGtcEbZxC01yRNTkZsLrtozxz/XdpuQY="
+  "com/android/tools/build#gradle-api/9.4.0": {
+   "jar": "sha256-erGMPp+I05NrcU6OIQKW7RxFiJppeUXxnZHyKvbh9KQ=",
+   "module": "sha256-RoP4b7I4054Ci1RKosEFlTIQBSuUl+o0MKXkWyxp1GM=",
+   "pom": "sha256-/jSYCjmDOQwpnSsK5y4upUx/F/zJIGJLhiJ76ROtAmQ="
   },
-  "com/android/tools/build#gradle-common-api/9.3.1": {
+  "com/android/tools/build#gradle-common-api/9.4.0": {
    "jar": "sha256-X4zrFzgDdwfRZvebE73gUgJKY/xSuK0RrSy8eA77uNI=",
-   "module": "sha256-ZUQS6Y5s7ZQNPTCGKGYvwf7Heql5C6wpHEHQm+pqHB8=",
-   "pom": "sha256-npZjthy8rwlAJ7txjESy5pQsOdIsvAPH2kuqyxmKj7Q="
+   "module": "sha256-Gr5hQyFZtAPxs4ebtvNjEQRL1uynn5Y1Z3jDNR8dDZ8=",
+   "pom": "sha256-OMZM6MfXd6eymzoR6rO7n7c9EI33QhwkX1JeJx6K4Sc="
   },
-  "com/android/tools/build#gradle-settings-api/9.3.1": {
+  "com/android/tools/build#gradle-settings-api/9.4.0": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-BKJlGiunlPSerC40HDCN2fTROJ9Hw1JiDaM7+DSHIm0=",
-   "pom": "sha256-f7G2OJ3uoHXqlVnJ33QSpALlobqp5iKE6fu5PzrEqUw="
+   "module": "sha256-FZxgrU3O+m7bi5c/aJ9urCw4i8My0qUo3bCFPHTOIJ4=",
+   "pom": "sha256-rLxzzrVs4ljZp+Rx+RyipZzrzUh93BDCWlVQpxoxZoI="
   },
-  "com/android/tools/build#gradle/9.3.1": {
-   "jar": "sha256-Sun1XO8RWXjef1AuSeoWPonHioq0CUNQSjfJSLlOrbU=",
-   "module": "sha256-YjfuJG0h/lxjeMsGGindxEJqTw3PG8ZuckVqSFvTIYI=",
-   "pom": "sha256-MQuHrVDZMsfOiKQk6YKNRgU2pSSi+RwrFlaRUYPEJt0="
+  "com/android/tools/build#gradle/9.4.0": {
+   "jar": "sha256-YGohNtKR5puhjJshZy/2LeCvZcHrOp9pwOfaakkDSMo=",
+   "module": "sha256-7wjAbYIjgG+Gtr5QvXscZy+YdWpe3bzDF4eS9ujLSHQ=",
+   "pom": "sha256-d5iufv8EUwmZFZSwL/GU37h61YK8p1jIFppIMT/RE0M="
   },
-  "com/android/tools/build#manifest-merger/32.3.1": {
-   "jar": "sha256-41/3qgpLKWYNWLCmZ997VDqoX38d1GKh3SsCGjoXWjA=",
-   "module": "sha256-iyvToBePbjJfO5v36oe2kmVos49K0v9SXbWLvV7ZMS0=",
-   "pom": "sha256-bhBSu+KElFzeDHjodFct7+pNmXgkXMAMd0pqwO7zH/0="
+  "com/android/tools/build#manifest-merger/32.4.0": {
+   "jar": "sha256-qK3hNSPM8yif20lG/PI4MdLqyK2LIW9jp0hQ1GzcjdQ=",
+   "module": "sha256-WgDNnjgFO4nh/ZUDGO/bO85qSDkxJxBM/dHY411fCVw=",
+   "pom": "sha256-uU7UiT7EnldbeomaUFtIeRluk7q0rGmMKPI8Vv/SjGc="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -1272,164 +1531,59 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.3.1": {
-   "jar": "sha256-i8jt8GN6m1IP6/g7ELV/MSDeX18ylcsjLJBGT2XUQxg=",
-   "pom": "sha256-GTO4SU/N5LCx730I57Is53Nisx4w/lIq1AogfBWuZqQ="
+  "com/android/tools/ddms#ddmlib/32.4.0": {
+   "jar": "sha256-rXtJ/AfKNB0gX7frF80GEKGM0WeOVba0qGm73uP78OM=",
+   "pom": "sha256-nR9Rb6A60IZjejMu58ErS6beSfYD+tN4j86zeX3eNqc="
   },
-  "com/android/tools/emulator#proto/32.3.1": {
-   "jar": "sha256-KZemSJjn6IZ0bFWIJFPVaXv8aU2VY1OyQqiDH7EqydY=",
-   "pom": "sha256-LouXh+h56VWNoi7Bty11SNA/XKu4F3kESwHel6zfyhU="
+  "com/android/tools/external/com-intellij#intellij-core/32.4.0": {
+   "jar": "sha256-OqbtPBDTxEum0udZdcsFIwhRts6BjOY/INf/u7w83ao=",
+   "pom": "sha256-lYQMsPT3Y+CS8O15Uu2KMpRVcQQ8a20/aSXgOhwknsU="
   },
-  "com/android/tools/external/com-intellij#intellij-core/32.3.1": {
-   "jar": "sha256-TsapFjA2aZopbIrlqDjHdOqluR/cj5fOy9+PbTzhQVU=",
-   "pom": "sha256-JBAuMEuTr4WtV9IYaqrXkEQeg+2DfrFFZYQx4W8t8Rg="
-  },
-  "com/android/tools/external/com-intellij#kotlin-compiler/32.3.1": {
+  "com/android/tools/external/com-intellij#kotlin-compiler/32.4.0": {
    "jar": "sha256-92BezY5RV/HfaJlR4PIA/3zLCxRD6MSrNaWVyxzNyIY=",
-   "pom": "sha256-4Hl+ZXo0OwuBsybV9e0gfLMYf6p2KUPIMTl/EoU0G40="
+   "pom": "sha256-BKqJY8ldcf6KWw6Z3ayxrLuzE1D8xaDfKii8uaixvrQ="
   },
-  "com/android/tools/external/org-jetbrains#uast/32.3.1": {
-   "jar": "sha256-cI40CtE8XNGDfWoM6589up7tnxLXAvrJeia0aqWUzI0=",
-   "pom": "sha256-X48wkTUR7+KRh1h8u+7TsHFcQ80Y/U5Kxei6nleiUz4="
+  "com/android/tools/external/org-jetbrains#uast/32.4.0": {
+   "jar": "sha256-kkelmLXNvTLtYY8xKx3WTS2yR9h///5VZtMTq1Wfhuw=",
+   "pom": "sha256-EbdvQSJ0fou2tzXMY7kd+j8QbDh7fmCFVhcjYio5BuU="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.3.1": {
-   "jar": "sha256-Ek8E66gAM+UIB0igV5cAOoHJBt61t2Zjq8KJ0AmUPoI=",
-   "pom": "sha256-dN3bgr+mYYG1jkynMoj3y5wnY3ADpb3sjEW2hZLZR8k="
+  "com/android/tools/layoutlib#layoutlib-api/32.4.0": {
+   "jar": "sha256-JNnQh3qVbr1uWGZAFHvGvVLOkE8OardAvgiZJx41RUM=",
+   "pom": "sha256-TJ1l+l5kfJSy8piVbROofWM/FdHjmwfGME5KMXXBCIg="
   },
-  "com/android/tools/lint#lint-api/32.3.1": {
-   "jar": "sha256-3TwMHxLgTIthhUEZ0PKVWLlrWBtxaFMY14CPyDsOprc=",
-   "pom": "sha256-YyBUV/xR3RtmkPa3OHJMh8eIRu2xlpnffHv+IXZcwwc="
+  "com/android/tools/lint#lint-api/32.4.0": {
+   "jar": "sha256-5qbgJEtamjJVgMCokBuU4aizfgzKcDD1/LBhhvf0a2E=",
+   "pom": "sha256-kJRKP3shR5BRoyhTFUkOXq8gKaJiejYJIHmM9rKSS20="
   },
-  "com/android/tools/lint#lint-checks/32.3.1": {
-   "jar": "sha256-HnlPPYU2s6tORF3E7sKnYNIpRz5JsB9J2dJIljVpVx0=",
-   "pom": "sha256-NSjNnMScgEo0ZrTWleT8+TcuAkjXbA+uHkXy4Zv6LJQ="
+  "com/android/tools/lint#lint-checks/32.4.0": {
+   "jar": "sha256-YeawqQ1v6KWsXU2FGfsRNP0GT7uhJSXc/AjOS0P/0K4=",
+   "pom": "sha256-FdRayEiGkuy+EZCtwc7erjgiBQJt1fYz62CqG/B6OWo="
   },
-  "com/android/tools/lint#lint-gradle/32.3.1": {
-   "jar": "sha256-nkV6W9s+WUKOqx6LdF2yNitDlRMeMaNGx6G3TMr3eiM=",
-   "pom": "sha256-hgyyfd++V4tOufrxmvRy1hRjsu9H2GJB1wttQJq4HVs="
+  "com/android/tools/lint#lint-gradle/32.4.0": {
+   "jar": "sha256-6PjtBjt6YmKMjd5pt0L4qG3Utzo3Gs69FMeyHDBiS2M=",
+   "pom": "sha256-BgI4BmUp4mleRBFV+GQ6vDTZEwMkjc8p11jh/4o8Hpo="
   },
-  "com/android/tools/lint#lint-model/32.3.1": {
-   "jar": "sha256-26dxnsK6n36AAUfdIftXvmXg7zFaNzVvaHjYEiLoL8Y=",
-   "pom": "sha256-6oSnaf3jICQmmMjqtQtM7TLKLgLLnpLu6pRvkBrlCKE="
+  "com/android/tools/lint#lint-model/32.4.0": {
+   "jar": "sha256-gawfA/OQ8KqDCNOJqLvkI4+b2EP/cFVW9oVk9u4lfPE=",
+   "pom": "sha256-x0X0pXANFahsETibjnxM2YUzM+xDHrdHwU6yD+shi2A="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.3.1": {
+  "com/android/tools/lint#lint-typedef-remover/32.4.0": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-UGyBfXGfsH0N8TXhiIjexXF8HJtwGlq5Eb2Ja1fLmEI="
-  },
-  "com/android/tools/lint#lint/32.3.1": {
-   "jar": "sha256-F4wArciLdppvxVVyWQfvzU3voxhyboiLn8xJvm7q318=",
-   "pom": "sha256-38yqL3/IjremJlwLgw0tFOUNzcKFeKz4uHHF7XV0hG8="
-  },
-  "com/android/tools/utp#android-device-provider-ddmlib-proto/32.3.1": {
-   "jar": "sha256-niEMgPx0BKhHvniQ3k2+aI7HYldLy2/tEcSBhImNoOY=",
-   "pom": "sha256-WKHRctGsN0LXScCQpo1jflOUxFV3UEkPZZ4jfuypQGI="
-  },
-  "com/android/tools/utp#android-device-provider-ddmlib/32.3.1": {
-   "jar": "sha256-ao/JOZ9Vh4a3OAyJ+IfeqZQko5SXp7SHtX0r/rt4kT8=",
-   "module": "sha256-1RQUNMxbebedHnJS0dhct5VaHT6jR2wNFisnV9MFuhg=",
-   "pom": "sha256-Vow29ZcA4f8/N8UsM46iQaGi/yHDm6ThNJgSfoFrGvY="
-  },
-  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/32.3.1": {
-   "jar": "sha256-G6tNC5ggwf85DIMxbK8jPov4y+rSQ2TkOF+LL+ikUd8=",
-   "pom": "sha256-VIIJrq39faIZUMppwiQefxcVbQEKH897RCYkIDSxHQ0="
-  },
-  "com/android/tools/utp#android-test-plugin-host-additional-test-output/32.3.1": {
-   "jar": "sha256-+knkTFa9BreZd9SJ/X8jQa2k/sUCu5+IGUxX4gsLAPg=",
-   "module": "sha256-ZBR/Vu0cjp+EfUhfZWipm53VkMW4+utdjdbW9vOQycY=",
-   "pom": "sha256-Tf0FrUaFc1GVszw+bsi5v1liSuD3mXn+zW1Q2RIiCAw="
-  },
-  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/32.3.1": {
-   "jar": "sha256-FsiwRiDJ74mlnfMMi5KgINIdf62Hr0OSHtDlaE//oNM=",
-   "pom": "sha256-SV1+YFRVv7Xs4f2aq7FGf3HtGbx03T1uXOLAiWYb6qs="
-  },
-  "com/android/tools/utp#android-test-plugin-host-apk-installer/32.3.1": {
-   "jar": "sha256-S7SW1EGsFKEDlVj54QH6b5/iWCmVyIpCEkKBROmwHvs=",
-   "module": "sha256-9YHxU14WP9JoJK6MfPVF0KKVqetCtMfaAmBnasjU4tg=",
-   "pom": "sha256-5qgP5YK/uwa1RM0FjGMCan3ILn/qK8x2C32bZ4gGpD0="
-  },
-  "com/android/tools/utp#android-test-plugin-host-coverage-proto/32.3.1": {
-   "jar": "sha256-Gyc+FrjrDzGATRv+7coMs+Y/Ub7cJBpSMAT0EmndOPo=",
-   "pom": "sha256-i8+fOZVxrJiTFMskNDjEEjX5wiPwJ2KJTtcwp1JGXEw="
-  },
-  "com/android/tools/utp#android-test-plugin-host-coverage/32.3.1": {
-   "jar": "sha256-fKgQ2IBXZP+A0hF4MU9Hiabhoxn7tYUL1AngWhAwcfs=",
-   "module": "sha256-jSyIthdwUI6PkfOdbeHZF3cO3w6Nzms4QM86uXYVGDM=",
-   "pom": "sha256-3CSrA4wemFa5Le2xSWD+HS6qkhGvKbIxpjbM6t4r6xs="
-  },
-  "com/android/tools/utp#android-test-plugin-host-device-info-proto/32.3.1": {
-   "jar": "sha256-+mVtrpSvGM/TIcY1FM0qtxPuXsHbg4k4vEWmOKPjGLc=",
-   "pom": "sha256-AzOY71u263nZYJ8JCIutY6bBFdCutE/pCvbMAqpo17w="
-  },
-  "com/android/tools/utp#android-test-plugin-host-device-info/32.3.1": {
-   "jar": "sha256-WfKeNC2CRvslqXm53SCnq8PM8os2e6K1u8IpjYgTf8s=",
-   "module": "sha256-wjN/JfLCp+R8QAyD1HM/PcnsK8RrN7n04rxdat1up2k=",
-   "pom": "sha256-AJMnpvzIOaXQhxKkjnciqcyM5yxojvntTsGbnZEfb/Q="
-  },
-  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/32.3.1": {
-   "jar": "sha256-nUIJLqhyaQ8k3JxM5kOEGvox+TPIkQrmG+ZUq+YdDwU=",
-   "pom": "sha256-2W+IbjoGQBP1hVKNhh4BSYc4fOphPVFMmzDH7g6Ir48="
-  },
-  "com/android/tools/utp#android-test-plugin-host-emulator-control/32.3.1": {
-   "jar": "sha256-+sUtYRIEHxpiu3oDY5NHmPrGuRd2sEedmguoqT19Y18=",
-   "module": "sha256-tfU5Qgn1wAVIWy1oSP+1onEALqGNXGLX8NiCzUosaK0=",
-   "pom": "sha256-aV5BpsFpc8v5dWGkifAAR1OC3BwtZ3kQPtfk3TevFs0="
-  },
-  "com/android/tools/utp#android-test-plugin-host-logcat-proto/32.3.1": {
-   "jar": "sha256-8ZBjEDGryL8R5zkp1piEpFcXlimDXMhgFFeU8ZbRtL8=",
-   "pom": "sha256-I3VTzC9p5Tm5u7wVaZKr3KYxDDZOL3DiqMuLvX8yKWo="
-  },
-  "com/android/tools/utp#android-test-plugin-host-logcat/32.3.1": {
-   "jar": "sha256-IvSQ8tJ1jMAvJV/J54X1g5WSElbghTEEy5g5/+wsALU=",
-   "module": "sha256-Ajdft/MaH/cqL1X0BukMGa+hFZJF5W7erbAy2MOXpTY=",
-   "pom": "sha256-5lREdmGK+f79jIKsgjIrBV/Zc6/yPmYDWG7jBrCSykA="
-  },
-  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/32.3.1": {
-   "jar": "sha256-rnY6BErH/EiM4NE81KScyuX8kRLnBgGhRcmp5xVr+bE=",
-   "pom": "sha256-RiU/ICaWf17xd4YQSNxSUQX2L5ZVygX4DTPnPUM6s5U="
-  },
-  "com/android/tools/utp#android-test-plugin-result-listener-gradle/32.3.1": {
-   "jar": "sha256-kxFP5cUIECrq6FJUqaEsg/LE5jByQ7KIhwi9cwn+xTU=",
-   "module": "sha256-r1tRYSL3l1Vnpp4gkdZvmiUu3Bo56EzTTKdf7vsGtKg=",
-   "pom": "sha256-FWeoc+ERLm0xq0MkimQkcy4iD6PnmO74D+KRw3Z+K4M="
-  },
-  "com/android/tools/utp#gradle-work-action-api/32.3.1": {
-   "jar": "sha256-3od3Omd+h/YZx1HDBq9u5zoEp7JuXyBf/yh3KNivSs4=",
-   "module": "sha256-Qz18BGs0B5EMKIPki6SUUekol8IDHavU34U+xalcGoA=",
-   "pom": "sha256-VzjG3Xe21wuEoO2Piowmweb/UbeLhq3my8Z75uTF6y4="
-  },
-  "com/android/tools/utp#gradle-work-action/32.3.1": {
-   "jar": "sha256-yJQi99NGK9VSXm55q7WpgIBQ46E1Lgxu93Gxt6Iv0wc=",
-   "module": "sha256-PVhYZWS0GC/OnrqHtqlhxUD8guoVlhL5JSzoRNAYDmU=",
-   "pom": "sha256-cRfBhtD9amNXRMpUMlK1Lavu8FKExe0gak1vj6HHwGI="
-  },
-  "com/android/tools/utp#utp-common/32.3.1": {
-   "jar": "sha256-MU8u9TgU85MHh+oCr7TO7ZWJHtbJ9NQlnXwqY6Nt110=",
-   "module": "sha256-LT3v0UmSNj2d7US8noDF0ZYEVSK1uBYthZW71Wwo/f4=",
-   "pom": "sha256-e3Ey3Uu7CbtvtpiQPiegzx9oEC23iysHFCN0wk+5aSQ="
-  },
-  "com/google/testing/platform#android-device-provider-local/0.0.9-alpha04": {
-   "jar": "sha256-B0QtwA4p0/G4iOjh0CeGGE/DSN+98EBAYl4lpK+TfXc=",
-   "pom": "sha256-AMjkJ9XKqO/Y2somR7IhPLQCudOSdaOoLYiXfycP9xM="
-  },
-  "com/google/testing/platform#android-driver-instrumentation/0.0.9-alpha04": {
-   "jar": "sha256-zpiuoyDISshww8Q3wgFUybQ4tl1LGI8wBs+9mVQLizU=",
-   "pom": "sha256-Dj7vrn7BShAP7eaPtYaxazmQ1TporOTvP++8pmwruDU="
-  },
-  "com/google/testing/platform#android-test-plugin/0.0.9-alpha04": {
-   "jar": "sha256-rWP5T/wKSXtBrqxlb8JA0BQ5JwM7j/LaB3uFvL9+838=",
-   "pom": "sha256-KFY9aVuuo8RTY8h5K5lU9+fBc82kiYSPtSqRnpDflXY="
-  },
-  "com/google/testing/platform#core-proto/0.0.9-alpha04": {
-   "jar": "sha256-8avhsmNzy4YjwGoin4WLRa8Xwv+2gLBPsL7v7Wl5wIc=",
-   "pom": "sha256-YijZa1VDNPkExFbxm9YIjU7GI4D0EGbcP1bbA529wvA="
-  },
-  "com/google/testing/platform#core/0.0.9-alpha04": {
-   "jar": "sha256-2MbOsKXewFk9vlbZTw0EUfwUaYqJ1zLCdpCLtHSDd/4=",
-   "pom": "sha256-p7btFRZ8ejwm3spWL3buma7bK4/TXKbzLFqb+4Q/abE="
-  },
-  "com/google/testing/platform#launcher/0.0.9-alpha04": {
-   "jar": "sha256-+ybQ+Dxtlc1wCbiFvEQweQYOmcxNm9UUBCmiF78EPC4=",
-   "pom": "sha256-XLwCm+PDy5z3V6WXnw0YRd1WGCZgHj9p+DvY4LE5KAw="
+   "pom": "sha256-ZPqY7JoVeFnjKCwBQ4rzpGZvVS9FCwZ3D5Lc1fuVp0Q="
+  },
+  "com/android/tools/lint#lint/32.4.0": {
+   "jar": "sha256-6FxVLVmn1p5/RJvQSoyGhz2hpDa4xgFcQv+FzlrP40E=",
+   "pom": "sha256-pHUk7THWkRqqlAmu+VINTkm5m6RIi9jBsLiI4tSrLiE="
+  },
+  "com/android/tools/utp#gradle-work-action-api/32.4.0": {
+   "jar": "sha256-1HBWbNGp+v/OiPtCnHNcLcKlHQi7YyPKjs+gKmgo0q8=",
+   "module": "sha256-2lUsBCd7nyytYkY1o1BWlcnfRDK9LH3Vj6muv/3cU9s=",
+   "pom": "sha256-+g+12WKQUKTMfcmx2e8KQtvYGsG+AH03PbZC/asMtok="
+  },
+  "com/android/tools/utp#gradle-work-action/32.4.0": {
+   "jar": "sha256-DA8xRyEBD8SX6I+68xMfJ0tDVv529WmpS8RDqhCyeq0=",
+   "module": "sha256-te6hJg7Pg8nip3IMxXo5nSHlZ1nkxODXBdZ0C1ee+6A=",
+   "pom": "sha256-ocF1HWWabSQ1Eyr0Qvl1KTPtniUNH+mwqzxOKgJ9LUI="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -1455,21 +1609,21 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "io/github/ben-manes#gradle-versions-plugin/0.58.0": {
-   "jar": "sha256-b58wxQL2Cis9Xz5TnR/SENuuVKspMmWp7DkSOblohPE=",
-   "module": "sha256-owSUGOs11GKlWWcbjJdza6I1Yae+dz1OL3NFZtHkfgs=",
-   "pom": "sha256-t7jTGs2OckkS9C02Mj0DqVVwgW6HC9WWLtzm9X+hWK8="
+  "io/github/ben-manes#gradle-versions-plugin/0.61.0": {
+   "jar": "sha256-mJ8+SRowHTvbWPAAas4bbZaErlgqnJQTn/Ts7BAuL0E=",
+   "module": "sha256-G0LzF0nBL+yVnhrcoNx8JhKdSFfDpDpSV+zjbsz/IIs=",
+   "pom": "sha256-VQGnKdnO2QESPQhj8ASaUGhP8L6M3dZeg8ZAdidBSBg="
   },
-  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.58.0": {
-   "pom": "sha256-6RMmMGdQVZF0VX7pwabnX+n47OF5MHfR2VI+wlrw35o="
+  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.61.0": {
+   "pom": "sha256-WVYFYj1mllFw0+LCjVqbI3eflzrk+AXy8ztzkBOsp4M="
   },
-  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.5.7": {
-   "jar": "sha256-zIyqQQGjXQzwQzpj6K04kRpMhIBz/MlPQ64CUfM+Ta8=",
-   "module": "sha256-ENa9ZquwiOylvjYP9yVQyWFU0mdu/t10rzHEUAF8OQk=",
-   "pom": "sha256-q+nzlg+nNZciqHUuYb/ElnYeFdFHNeTGQiB5cHYGq74="
+  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.7.3": {
+   "jar": "sha256-HPSFHEA+Xe84luVtUxXsgaOxtjvCIl/K+qZJLq1ppnw=",
+   "module": "sha256-2Dt+FevNl0Yee7bELjQ4LHkFG8cFodqpXszT2RZx5Yc=",
+   "pom": "sha256-/xILj9SPXF/TjDt0rDkvNrc2TUO8XD0xf6qk8J5de0k="
   },
-  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/6.5.7": {
-   "pom": "sha256-Ldg2zAlxLNrd/u/GgNLqZutD2NxjOGvVlSZYE0l/Ry0="
+  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/6.7.3": {
+   "pom": "sha256-HRtiod2K+F7yGAg2EZfaRkk5PVzqfvpCKrmoAW9ebdE="
   },
   "org/gradle/toolchains#foojay-resolver/1.0.0": {
    "jar": "sha256-eLhqR9/fdpfJvRXaeJg/2A2nJH1uAvwQa98H4DiLYKg=",
@@ -1483,106 +1637,102 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/kotlin#abi-tools-api/2.3.20": {
-   "jar": "sha256-U2hfV4OwSQaDiY11Wrrk1Bi26DugYTSFiv3ctZRYmek=",
-   "pom": "sha256-qIbJ/X8rlmlFf+wCHxnc8V8EY+DbS9rVOuGBJTZsxvk="
-  },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.3.20": {
-   "module": "sha256-bNjWSw5lN3kE8wb2qFja/ZMcQTUkD4RMk9UpTumP6Dk=",
-   "pom": "sha256-SgpFTor25QOv5ngwoYVjubaA3u67GhcGoNe0S8UHQKE="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.0": {
+   "module": "sha256-vRCVQQi4c4E37bzXvL5tjcmT6wxtzvqAaHPPt25YDMA=",
+   "pom": "sha256-ohwl7V22fi+tc3rc0mjGBAX1WFGdBSvleQb8d+i6PN0="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.3.20/gradle813": {
-   "jar": "sha256-pPEKPw6l3dH1VaT3BuCep/VSs8hSK7EAY2HdMG4152o="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.0/gradle813": {
+   "jar": "sha256-Ay0kUy1kjkIwI0iiyApQRtyfRSDGS70gPn4EDfbIaR8="
   },
-  "org/jetbrains/kotlin#kotlin-assignment/2.3.20": {
-   "module": "sha256-GCp0ZM5mvM/ejjG+aPoO7DE8HZDD2POWeclyJyliFjg=",
-   "pom": "sha256-f3R8uTA9Hfqh1hJfZsFUG+o4PsuZh2ta28riSAVZZ48="
+  "org/jetbrains/kotlin#kotlin-assignment/2.4.0": {
+   "module": "sha256-Q8X6goL/gp4NYi8Svq4YoF9rq4kws918YmpInj/lLsY=",
+   "pom": "sha256-FKNvl1+49hT1T8ZRMDJEyKFPD9k764XQDT4ajfyqyV0="
   },
-  "org/jetbrains/kotlin#kotlin-assignment/2.3.20/gradle813": {
-   "jar": "sha256-tYin5gfij7WAIo4SDdX/+L6nO9J3JnM6F35kRYLooB0="
+  "org/jetbrains/kotlin#kotlin-assignment/2.4.0/gradle813": {
+   "jar": "sha256-pdKcP1fiG5Apq5e+lRsDxZmCkuccJnXEMHv+KkM3MQc="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.3.20": {
-   "jar": "sha256-ptJ7PINhdlLdBlYG+Yz1nPviY/jCDr5OvVpvJonrDU8=",
-   "pom": "sha256-nQqNf/FyPV1y00ldVVc9jTxrd3TWHYBXlxT3nCQmX48="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.0": {
+   "jar": "sha256-zZacykIuFEd04opr5Rsjae5F33ZTh358B0mDXCvW7yA=",
+   "pom": "sha256-N7xZONAY7PPyrdumJQvXcZh3xJsJ7WUFXnwkoHcxpoA="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.3.20": {
-   "jar": "sha256-IvGrIjhUuUkJn2slnO9UHVtYo2Q9+aScRXfGPEFuhDs=",
-   "pom": "sha256-G14LLDaQXcL1XgpLeBKuY+MSXe/PaG0sD0kPg7c9nV4="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.0": {
+   "jar": "sha256-ZpFzNUl/mrdaNsNLPZC60ryNwlbDSyQT7NDJRn/PWX0=",
+   "pom": "sha256-lob6jxaGeyq6LlwOTPxKCu7PWf5t5Bn4n3vYOP3ejnQ="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.3.20": {
-   "jar": "sha256-wGnzCkA75wyBUviqnyXsy6GI7q1UJjrgKvFEIUN6Igg=",
-   "pom": "sha256-jYTqDt1gs4vOpWLeUXgVKiZxqaAFPWcPkxRSs9sBMig="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.0": {
+   "jar": "sha256-rZYIFSdA6S2Uoni0/yyoLEv1/47yGSIOPAeutVRjjO4=",
+   "pom": "sha256-Xh7RVsuNOLYeLMxUbb2LK953g2frKY+Idb2CD7/QsPI="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.3.20": {
-   "jar": "sha256-xxp8G+j7/wTgr0XJ7oy3ph2JU7ymuL8iWlcZxyWpC0Q=",
-   "pom": "sha256-nnyLgHJBF/cqrOZfa+SNg224/Dl1OtlR8ruQhi1+cIA="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.0": {
+   "jar": "sha256-9Ubws2mcSYTzIN0DCA3gXK1hBkIIuo833w0/j0p/0Uo=",
+   "pom": "sha256-FDeTYnOC2QXtqT4VKijJk/YyP8S3SDcKRce63JmRShM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.3.20": {
-   "jar": "sha256-4WYu10cyK2P2HU+t2Zq3gQTEXq8JwRp4mGJBXoHBjcQ=",
-   "pom": "sha256-aP+Cf8E1DZPw1nM2jAZHm2K31eXDBlipWM+TBmgx6Nk="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.0": {
+   "jar": "sha256-jIXC7zGApcTqZGoVXgYePWXjnQb0k4urvcU9rayHWXY=",
+   "pom": "sha256-dkUGiahm+XTBxafIFhER0Uqf/Muam07rGjWKfh5F190="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.3.20": {
-   "module": "sha256-04UBEP9ajrcP7S1Xi0X7B+vESvaika5M88eUMMZRKLo=",
-   "pom": "sha256-AdVSITSRyFPVb4frdIEwON+e4dhekIaqN70GY7JJb4g="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.0": {
+   "module": "sha256-EJTFEVALe86CZ+trw/NbVzF4mHmvnlOxo4hoza9bhGc=",
+   "pom": "sha256-0kH1FZczzgOpb5zKL2Vh629yzjxTzYw57aft2xdLB2Y="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.3.20/gradle813": {
-   "jar": "sha256-ybwX32m/OZB8WXweGb7EtHnHWqx1+/1jIeNEW0lxLog="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.0/gradle813": {
+   "jar": "sha256-DX9Uu9HMNo0SmJQGepPFj3pYDjFnl61YHwN0sfG1MvE="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.3.20": {
-   "jar": "sha256-5Cicv5/0lAfwQd3GM24bV3pspM8r4dKjEzgnHBPu0+0=",
-   "pom": "sha256-9veHObqf4nEunwyeW8T16TcZzP6pW0fC9JslC+F2NX4="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.0": {
+   "jar": "sha256-uG+K48G5TfEwQGz7t9poNUgF+RTByowICvnb7qiGR3E=",
+   "pom": "sha256-Tbz4N1ejUNzecedLsZXFuBaYTmZdsBVd5ORoxdH41so="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.3.20": {
-   "jar": "sha256-lS5zlI4qINOYwmuHprtwzPZkGPuvFSfDUVsYjqnUvWA=",
-   "module": "sha256-b7XZcwCl5Vmv1Nn/msA1bE2Wb31pS2Yvrhaf2HQhUx4=",
-   "pom": "sha256-WROHIVGNgqND99wvCRK3BJjT7vM2PJ66wiCssPyTjsw="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.0": {
+   "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
+   "module": "sha256-fXQA95kzkwbz7D1gkcJntHGKsQlwdCrjMjN8QZ6jYpY=",
+   "pom": "sha256-tNmg1qRQ1e2sApCGskRT70QLI7QYU8gg9i30SG+C8EE="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.3.20": {
-   "module": "sha256-lVUmc7gbNXitmy86/xRUtjzoBsb9SrfGBJIx6GQKtHE=",
-   "pom": "sha256-EcMjwt2KgE6fWOBHwsAYZLKgHcDYEys2PApDEiFbwJs="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.0": {
+   "module": "sha256-e3xdqLwLYuP2855Dlg53diXb89oVelXDanzcAhbTBvo=",
+   "pom": "sha256-RucrbRI4Gt+AqNJtqKCfRb+ujiA6br/KnmdAipzehfc="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.3.20/gradle813": {
-   "jar": "sha256-RuFu4mWU9ID+y5LJbarjdTDoNQJreON+8yUelX8D9vs="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.0/gradle813": {
+   "jar": "sha256-ylkDojahmlSog6hpWVjYUW+eOcwzO9HjB3+SrjgnHNY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.3.20": {
-   "module": "sha256-+CvXZF0MPv609PZVIKPGWz6MMCsIMyIDegABuHsC6ZA=",
-   "pom": "sha256-3WuRkZfhMv5x3axw9vxdj65/Und6/YN7FN6HG4wKVAA="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.0": {
+   "module": "sha256-Rt3lC5BJdRei9TIG79bp4Xu8NNbTPiNP/8Xq1WMr6c8=",
+   "pom": "sha256-gGfaWX9ucFwO3FDcTwApPzJrobCF17ahiHHFabHo7D4="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.3.20": {
-   "jar": "sha256-vpN3SFQS0A8B54KZyzC+SAJZHCcwNCtuva/AiU91J0M=",
-   "pom": "sha256-IbFbpb1i0h1Ta7egyMtnQ1cfwPQwklSKQjWybyodIgs="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.0": {
+   "jar": "sha256-7FKjYD8cfNo+CPkF2immI9YkQSL+bPMj2+2FBNkwJwk=",
+   "pom": "sha256-e7NAqXtcsOLoczpca2/MiEcU01GzFidXGdViwujIY2M="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.3.20": {
-   "jar": "sha256-QxnCdkeV773/K3julUVRV9evC5FVaYuqG6Uqar46vy0=",
-   "pom": "sha256-LAp+ADViCIXUN+fxJidEdbpYqiJC+1279D+R8gyvpwg="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.4.0": {
+   "jar": "sha256-gko899QY/E1cFNSUmvVN1hmp060eFkeg3dv2HYvNS0A=",
+   "pom": "sha256-B2L6j76PSy0aTJ/0iLvNguSAVdLrNZEGjOsdb9yxuYw="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.3.20": {
-   "module": "sha256-nhEhx/ZQMDvdx/BH/tMCf4FjuzZ1Gy3w+vNjfumFsh8=",
-   "pom": "sha256-Y/Gk4+TT3jrPghTwWgtW/5IM4L9ZYVSnkE8gVuP41RE="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.4.0": {
+   "module": "sha256-mYGDuAeBQcEKUqZxZ/gKfGVwFCVIZxBx4bhOsl+E5zQ=",
+   "pom": "sha256-lrRDliGRsg9C1MD5CDJ5jRqD4tqc86vRtp6HfQSedhg="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.3.20/gradle813": {
-   "jar": "sha256-oHxdPMvaP8dWTkB0RybhNz5UvSXwVGPT9D1DnXeOy90="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.4.0/gradle813": {
+   "jar": "sha256-nGkbzTK1Gky/gjwQEwB7yJWwNHP+LPV0DTjdAEjvkBc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.3.20": {
-   "jar": "sha256-CuElBKUEDrrzdwOQhINCDRpWJN0dk/NXZl+Md8hIoB4=",
-   "module": "sha256-9Os0T8TR46KK4WwIbsPkL1I3O0ZtQwgYL7OG45LA76M=",
-   "pom": "sha256-yDwC2afi6VRzBJHDPC8dwDwnZi4ntWbsK0TS0Bhjm5g="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.0": {
+   "jar": "sha256-zLFP+D+ryxFFi3mNvJgkdIzN/+7HnJq6eJ5u0c2oaxw=",
+   "module": "sha256-wkpH3L2Sldd29EO+Qdd6wkUwlgHtBTcR3uKwJUvgLbY=",
+   "pom": "sha256-gZT/eanuJKf6P3SmsXnAShhZ3ouYek8JgwVuWUUXId4="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.3.20": {
-   "jar": "sha256-NnFCeBKZvA+RIMHe7A5ik0oa+ep/AaqpxaU1TcXY19k=",
-   "pom": "sha256-R+Ou/SS1vmLYB7bLzXnFW4P5S1XP4Y79xuM84RvxkOQ="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.0": {
+   "jar": "sha256-WeowU3LjordBd2Tc/s9kUGag2bF5KrQK/RXBzIU1tYo=",
+   "pom": "sha256-eYTfzTtLw3UYauCe/rtIEviW26AFbQ3NbjbIM5aHCRs="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.3.20": {
-   "jar": "sha256-DnbnRx6RxT6mjS0k7x8p+1kqxfuw0dEPqpFkMO/z2so=",
-   "pom": "sha256-lcKKgo/B8eWeZWOCR6ZPdm2B2LWfbY3r7y0YoMwyH4k="
+  "org/jetbrains/kotlin#kotlin-util-io/2.4.0": {
+   "jar": "sha256-vP0n+n2dTTRDFz6/A62JD00XZN7S1JL4/K7DBrgAQ6w=",
+   "pom": "sha256-eOBZy5ScsDGgePYgoSh1QJUZLYGXIZE6JlLoc/Z9o8o="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.3.20": {
-   "jar": "sha256-qJlOC8poRt+xn0WMTMFdexN3nKGw2fNIgLX/LCorc7M=",
-   "pom": "sha256-jxApEHGu+rvY5m/5r3dDojiB1pxqryjhNhbMDpW9F7c="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.0": {
+   "jar": "sha256-PNew/RrxCamTnbJPiuOwO2VV8C4jCvTi1u4Zjd0gYQo=",
+   "pom": "sha256-H2DxDMLBuTKYp0+vGMK1Ud+yohpa/YOhAxfdtFLiZmI="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.3.20": {
-   "jar": "sha256-lWK407egS+uisUwFZx5xOFnqVLvAohB+ZbK88nP6hEg=",
-   "pom": "sha256-WlhMPMK6O0HR5c1+eiCDV2wbjDl6ebuBY2dtjvew6hc="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.4.0": {
+   "jar": "sha256-WwWNJyG0xYyvVLJlf0+tQqOyNkFJHm23Q1i4I3f0r9Y=",
+   "pom": "sha256-IbvIjVgTqEPysfiQULDuZ+Yq/VsqSAXtFf+m/DBBfc8="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
@@ -1611,18 +1761,10 @@
   "ca/gosyer/kotlin-multiplatform-appdirs-android/2.0.0/kotlin-multiplatform-appdirs-android-2.0.0": {
    "aar": "sha256-uRGCzwx3t9BqwAtvlc+v28rT09uaZr8xuxKTC0b09KM="
   },
-  "co/touchlab#kermit-android-debug/2.1.0": {
-   "module": "sha256-PTX96AWuxv0Wqm5CsaLzDGgvvOx3Tm12YRbe8tzQE6s=",
-   "pom": "sha256-NYv9620vxczOcluG9tEeMDUUf3P+EQi0kqJq7hnFJlg="
-  },
   "co/touchlab#kermit-android/2.1.0": {
    "module": "sha256-NcVcObKiKiIqskFvYAKZyJ1Yw7wRX/xi+OAJ3u5prCk=",
    "pom": "sha256-QEC1Js97SAg4Uk4WoTQvdnG6uMaHDeWlJ3L1NR1RbVo="
   },
-  "co/touchlab#kermit-core-android-debug/2.1.0": {
-   "module": "sha256-SmbpuYMCzXPSUgVgpFtC+1AuRIcnc6ifqSKBYsM2+3w=",
-   "pom": "sha256-buAIP6qf7d/O/w7lVuxFgaMd5Aiu3i1GPjrfLbQuESo="
-  },
   "co/touchlab#kermit-core-android/2.1.0": {
    "module": "sha256-X+k/0c82jnuRGBwi6pdh0DFSVgRafEcG41gdJWFRPUQ=",
    "pom": "sha256-hYBZ6LfjBzx6TORAcgoZ8bXNJ6YVB12jTnC1jX8mg0M="
@@ -1647,15 +1789,9 @@
    "module": "sha256-j5+C8LO6FjpyFoyjtNDIreZjiYWlSHCmrmxVSiVoDMc=",
    "pom": "sha256-LttgVDFR0D1gnKQZd/mAyiPCauXJZUdfBIEsCDsWLFI="
   },
-  "co/touchlab/kermit-android-debug/2.1.0/kermit-android-debug-2.1.0": {
-   "aar": "sha256-/CXcJ5JOmeNNvcKUN2yFDwZ4L8SQ3lySEnY57bqVUa4="
-  },
   "co/touchlab/kermit-android/2.1.0/kermit-android-2.1.0": {
    "aar": "sha256-smFeJdqT8yKlaNKldAB8q4CZOjAAbmlzi8g5+Z5aQBE="
   },
-  "co/touchlab/kermit-core-android-debug/2.1.0/kermit-core-android-debug-2.1.0": {
-   "aar": "sha256-Bw6RvhVuf/SIXPPXBc4h1B8czxC9cPv3oIFu5wFsSA8="
-  },
   "co/touchlab/kermit-core-android/2.1.0/kermit-core-android-2.1.0": {
    "aar": "sha256-4d5az3Azn+MG4UEZMLnLZPswa8EYMJ9n4MMXYHFzc4c="
   },
@@ -1780,18 +1916,6 @@
   "com/google/accompanist/accompanist-drawablepainter/0.37.3/accompanist-drawablepainter-0.37.3": {
    "aar": "sha256-BFPExU7D7xOuGLgzAPHSoHixypLTo3gUN1FmMOO4UN8="
   },
-  "com/google/android#annotations/4.1.1.4": {
-   "jar": "sha256-unNOHoTAnWFa9qCdMwNLTwRC+Hct7BIO+zdthqVlrhU=",
-   "pom": "sha256-5LtUdTw2onoOXXAVSlA0/t2P6sQoIpUDS/1IPWx6rng="
-  },
-  "com/google/api/grpc#proto-google-common-protos/2.17.0": {
-   "jar": "sha256-TvH+DDJ/wVIdHXU7CxxKh1pUvRTr3tOv/wyjlTILbqk=",
-   "pom": "sha256-PwKBU6WFxZ9Viz5Dp8mAmmAai7XpEGHWxlj/+iTLjiY="
-  },
-  "com/google/api/grpc#proto-google-common-protos/2.48.0": {
-   "jar": "sha256-Q+x4B0WaqkAS6Dihvk7y1ZDPIzMF2mCvW1TwjsjPIwI=",
-   "pom": "sha256-ReuSeyJoX8Eb+rac5q07Q59y2Bajp95GvSP07Rm/icM="
-  },
   "com/google/auto#auto-common/1.2.1": {
    "jar": "sha256-9D8p/ipuuvBLJZjN7sMqTjRtSalATpkPX8GcGfOijQ4=",
    "pom": "sha256-E7S1AGKUn4sTQ5J8WBU207sFG4r+pQmqb5AvTeKLwbI="
@@ -1799,52 +1923,44 @@
   "com/google/auto#auto-parent/6": {
    "pom": "sha256-BfdAxmSBZdsAz2GN1WwgDEcl41jm1U9YU+C+wVc06go="
   },
-  "com/google/auto/service#auto-service-aggregator/1.1.1": {
-   "pom": "sha256-4tw+JjpdsMyBcvsuubzSMqzs/clugXED6rPI2fGQDGo="
-  },
-  "com/google/auto/service#auto-service-annotations/1.1.1": {
-   "jar": "sha256-Fqdt0AomUFaER/XW46niyAnZpCNn1WtFIVz7iXMfTSQ=",
-   "pom": "sha256-Fln9CiXOqfqav7GN6517GAzOOs6rFv+eYlRhVn5Eot8="
-  },
-  "com/google/auto/service#auto-service/1.1.1": {
-   "jar": "sha256-H0j0UVA+Yj2rp9ntNozKD4Hh44FWU6RWARPhLAEp69U=",
-   "pom": "sha256-DFPC+HlJs76PHIxnu3bAjtT0vrjbqkdcMrpZPUYXYxc="
+  "com/google/auto#auto-parent/7": {
+   "pom": "sha256-pGQm/MtdMnBa2cu8mW94a9BIzIy90h2wRlABafFaQ1Y="
   },
   "com/google/auto/value#auto-value-annotations/1.6.2": {
    "jar": "sha256-tIsE3bpA6KwzvwNvBvxDmV/FCEvZS9qs6AfOJ9O+o/s=",
    "pom": "sha256-HHbNRi/JbnqpbccM6C8NVAY9bfFts1ycfZzA0amdP/8="
   },
+  "com/google/auto/value#auto-value-annotations/1.6.3": {
+   "jar": "sha256-DpUf7owx9gJwvEZVOoWGABt7k9uxKuwGNzqpmhUDksA=",
+   "pom": "sha256-4fx4D37gJeZis9pycj2+KsjawKL4kg8mUxXE4b49dlw="
+  },
   "com/google/auto/value#auto-value-parent/1.6.2": {
    "pom": "sha256-J7ZAyCF59c/2IAnAtyAz2bxg9g6ZAqZoAidLf+N/yBw="
   },
+  "com/google/auto/value#auto-value-parent/1.6.3": {
+   "pom": "sha256-5Z31cytMs01XJxgURvne2c5EJRMaChBiUZ7qGW3k2KE="
+  },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.10.1": {
-   "pom": "sha256-QkjgiCQmxhUYI4XWCGw+8yYudplXGJ4pMGKAuFSCuDM="
-  },
   "com/google/code/gson#gson-parent/2.11.0": {
    "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
   },
-  "com/google/code/gson#gson-parent/2.8.9": {
-   "pom": "sha256-sW4CbmNCfBlyrQ/GhwPsN5sVduQRuknDL6mjGrC7z/s="
-  },
-  "com/google/code/gson#gson/2.10.1": {
-   "jar": "sha256-QkHBSncnw0/uplB+yAExij1KkPBw5FJWgQefuU7kxZM=",
-   "pom": "sha256-0rEVY09cCF20ucn/wmWOieIx/b++IkISGhzZXU2Ujdc="
+  "com/google/code/gson#gson-parent/2.13.2": {
+   "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
   },
   "com/google/code/gson#gson/2.11.0": {
    "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
    "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
   },
-  "com/google/code/gson#gson/2.8.9": {
-   "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
-   "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
+  "com/google/code/gson#gson/2.13.2": {
+   "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
+   "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
   },
-  "com/google/crypto/tink#tink/1.18.0": {
-   "jar": "sha256-MN8SofWQRWNyE0d2VuAfb7zAJhbCDaFpbL1GQ62maO8=",
-   "pom": "sha256-CMLcrJzjdCispzsdaqapPzXDhSJNsDs8roQ7dOZNHt8="
+  "com/google/crypto/tink#tink/1.23.0": {
+   "jar": "sha256-W83IeYzhBvUUWstKDpk8XlhhM3sedcqIzrarnaEPpRI=",
+   "pom": "sha256-EqfnsNSlXmnC1ABuJocUWYvIgbDd+ooF8awJ5OkMSLw="
   },
   "com/google/crypto/tink#tink/1.7.0": {
    "jar": "sha256-iJcKRWoIukxmsBsj5YRsoQlcwU5Uy0g2Pl0uFaEwcwg=",
@@ -1854,19 +1970,39 @@
    "jar": "sha256-8d0j+K40qOkTZnI5kerQ1kmdGj6RY85VDCALAtdqhys=",
    "pom": "sha256-JlupWajhPDoGEz8EtTkWnBAY2v/U0z9TxFOrTLOG9XA="
   },
-  "com/google/dagger#dagger/2.48": {
-   "jar": "sha256-H6Im0rSgLMgJUPpNSaSiNcyOztSZtYH8NYpVRGqD9Xk=",
-   "pom": "sha256-df10hXPlgHWxMG9/rhnPWwLAsIUJCPdlExsJKhFWqUQ="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.3.11": {
+   "pom": "sha256-FmOyWQRp5grJsiWyfoOKPbjXYuH0Wf6B4JiLRx9OCWY="
+  },
+  "com/google/devtools/ksp#symbol-processing-aa-embeddable/2.3.11": {
+   "jar": "sha256-Q1t2gCq06NggVfgKFWkWtAO06hLQA+U9tVkft5GNvFU=",
+   "pom": "sha256-0joCJsZnsYDeqwLLhLkQ5g9JN/5ywPEJ8qbyrKWZH80="
+  },
+  "com/google/devtools/ksp#symbol-processing-api/2.0.10-1.0.24": {
+   "jar": "sha256-3X3eBwvlTeZse91N4ExD+0KeDGK7EypkSM+jNlOvsik=",
+   "module": "sha256-v8OiFHE2oHw5IP2mGeugc8uTgcVlf++xYc/ViZSPmVI=",
+   "pom": "sha256-RSj+eY/v7sCVpz6GHBIG+oJUlqDntlInL0D/yWCBTmI="
+  },
+  "com/google/devtools/ksp#symbol-processing-api/2.3.11": {
+   "jar": "sha256-iIGckkNinucQyZLT79wUba4xqvu32AKc5dKdT71dIyY=",
+   "module": "sha256-sm2mrIVlHsOmXxy+iL/Vh3dIAAORZnovP33DTIkjIT4=",
+   "pom": "sha256-Ks0XjffsesaeFKJsPRNLEqcNuo6ULI4vbREs26xN3WE="
+  },
+  "com/google/devtools/ksp#symbol-processing-common-deps/2.3.11": {
+   "jar": "sha256-MFEKQ2TgKIDOL78MTw71ZN6tOBju9PwFAMvO4j/DYq8=",
+   "module": "sha256-FwT4uQCakuRI9j9HQmMLGpnouM6DOd+F2/wyTh0ACOw=",
+   "pom": "sha256-h56kOnHr48I8XfjPL8+2rFab/J05+0binPhk8v3yivE="
+  },
+  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.3.11": {
+   "jar": "sha256-igBQJpW3xEoZDBK5tU1maHJLeqWD9I+WV/q0N/vPj7k=",
+   "module": "sha256-kxMMmhpj43phdiEoLp8yA0uRQwNG+qY/2kv8zYdF1G4=",
+   "pom": "sha256-x77zF8+W6nSJSyc4wgpQ917K/9OCweN/7GcoxfXUIg0="
   },
   "com/google/errorprone#error_prone_annotations/2.18.0": {
    "pom": "sha256-kgE1eX3MpZF7WlwBdkKljTQKTNG80S9W+JKlZjvXvdw="
   },
-  "com/google/errorprone#error_prone_annotations/2.22.0": {
-   "pom": "sha256-tyXFIVFBaOnCDTcZp2qgG1DlpygoWfTqhMJRz5+EIIA="
-  },
-  "com/google/errorprone#error_prone_annotations/2.23.0": {
-   "jar": "sha256-7G858Gi2/5rDI8aOKLkpn4wKgMpRLcyx1KcPQKw+wFQ=",
-   "pom": "sha256-1auxfyMbY78Ak1j6ZAKBt0SBDLlYflmUl3g0lZwH29g="
+  "com/google/errorprone#error_prone_annotations/2.26.1": {
+   "jar": "sha256-3iXy2aIVZSm9dl9R2O/fwN+nMB4E77nMdbfxDPXQ4Ps=",
+   "pom": "sha256-rqfpkeLf3LR/X71QhYdTX3gCvLni/C1Ou1C+QbaE2p8="
   },
   "com/google/errorprone#error_prone_annotations/2.27.0": {
    "pom": "sha256-TKWjXWEjXhZUmsNG0eNFUc3w/ifoSqV+A8vrJV6k5do="
@@ -1878,14 +2014,15 @@
    "jar": "sha256-d0QOJwsLyaJJkDxaB2w2pyLEiGyk9CZ18pA6HFPtYaU=",
    "pom": "sha256-15z9N8hfdta3VMdQHuHchEe3smQsI4LXeCUhZr0zHpw="
   },
+  "com/google/errorprone#error_prone_annotations/2.41.0": {
+   "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
+   "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
+  },
   "com/google/errorprone#error_prone_parent/2.18.0": {
    "pom": "sha256-R/Iumce/RmOR3vFvg3eYXl07pvW7z2WFNkSAVRPhX60="
   },
-  "com/google/errorprone#error_prone_parent/2.22.0": {
-   "pom": "sha256-XSUivqg99aWBzNayJ2Nco04NOXt2ct50ispBVwgFc8c="
-  },
-  "com/google/errorprone#error_prone_parent/2.23.0": {
-   "pom": "sha256-9UcKSzEE/jCfvpSoDRbDxU0g90j0xd5PaKQoaI8wy9Q="
+  "com/google/errorprone#error_prone_parent/2.26.1": {
+   "pom": "sha256-SmrQDTGwpa3Nmk9gUGXVtEX65KBMv4J+XRrBB34vgU0="
   },
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
@@ -1896,14 +2033,13 @@
   "com/google/errorprone#error_prone_parent/2.36.0": {
    "pom": "sha256-Okz8imvtYetI6Wl5b8MeoNJwtj5nBZmUamGIOttwlNw="
   },
+  "com/google/errorprone#error_prone_parent/2.41.0": {
+   "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
+  },
   "com/google/flatbuffers#flatbuffers-java/1.12.0": {
    "jar": "sha256-P4wIi03QSphYch8uFiUIyU2w3Yb5YeMG7mPvLtqHG/c=",
    "pom": "sha256-yyJrr1RiYHcPIegVKmqoi6FSMNc591DfSA8qZo1D4Os="
   },
-  "com/google/guava#failureaccess/1.0.1": {
-   "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
-   "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
-  },
   "com/google/guava#failureaccess/1.0.2": {
    "jar": "sha256-io+Bz5s1nj9t+mkaHndphcBh7y8iPJssgHU+G0WOgGQ=",
    "pom": "sha256-GevG9L207bs9B7bumU+Ea1TvKVWCqbVjRxn/qfMdA7I="
@@ -1911,22 +2047,16 @@
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
   },
-  "com/google/guava#guava-parent/32.0.1-jre": {
-   "pom": "sha256-Q+0ONrNT9B5et1zXVmZ8ni35fO8G6xYGaWcVih0DTSo="
-  },
-  "com/google/guava#guava-parent/33.3.1-jre": {
-   "pom": "sha256-VUQdsn6Iad/v4FMFm99Hi9x+lVhWQr85HwAjNF/VYoc="
+  "com/google/guava#guava-parent/33.2.1-jre": {
+   "pom": "sha256-kJX22O43ZZUCB1EHhYMMwigOeBBnkV+pnP4XQNSGXBQ="
   },
   "com/google/guava#guava-parent/33.4.0-jre": {
    "pom": "sha256-Okme00oNnuDxvMOSMAIaHNTi990EJqtoRPWFRl1B3Nc="
   },
-  "com/google/guava#guava/32.0.1-jre": {
-   "jar": "sha256-vX+iJ1kfuFCWd9DREiz5UVjzuKn0VlP1goHYefbcSMU=",
-   "pom": "sha256-QsJX9/c203ezGv7u6XirJtcwzXCvYN3nZi4YI1LiSCo="
-  },
-  "com/google/guava#guava/33.3.1-jre": {
-   "module": "sha256-QYWMhHU/2WprfFESL8zvOVWMkcwIJk4IUGvPIODmNzM=",
-   "pom": "sha256-MTtn/BPrOwY07acVoSKZcfXem4GIvCgHYoFbg6J18ZM="
+  "com/google/guava#guava/33.2.1-jre": {
+   "jar": "sha256-RSstl4e302b6jPXtmhxAQEVC0F7/p6WY2gO7u7dtnzE=",
+   "module": "sha256-0j7aahwsC9JfijNGzd7sQ7Ufdb+Bm5MeqpgybqZEdCI=",
+   "pom": "sha256-QoF73BwMjHN9a0Ec+vSoR2nn0nHoebAW/QhQJIoG2rU="
   },
   "com/google/guava#guava/33.4.0-jre": {
    "jar": "sha256-uRjJin5E2+lOvZ/j5Azdqttak+anjrYAi0LfI3JB5Tg=",
@@ -1942,7 +2072,6 @@
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
   },
   "com/google/j2objc#j2objc-annotations/2.8": {
-   "jar": "sha256-8CqV+hpele2z7YWf0Pt99wnRIaNSkO/4t03OKrf01u0=",
    "pom": "sha256-N/h3mLGDhRE8kYv6nhJ2/lBzXvj6hJtYAMUZ1U2/Efg="
   },
   "com/google/j2objc#j2objc-annotations/3.0.0": {
@@ -1956,56 +2085,29 @@
    "jar": "sha256-xIKOKNfAqTCvk4dRCzutp9qlwE18Jadce4sIHxwlfd0=",
    "pom": "sha256-76huXNki8XtHL9/K5XI02NSsPhSLYlBzffzkVK96ekQ="
   },
-  "com/google/protobuf#protobuf-bom/3.22.3": {
-   "pom": "sha256-E6Mt+53m/Bw8P3r1Pk1cd/130rR2uuOLdLdYHN7i5lU="
-  },
   "com/google/protobuf#protobuf-bom/3.25.5": {
    "pom": "sha256-CA4phBcyOLUOBkwiav/7sbAjNSApXHkKf9PWrkWT8GM="
   },
-  "com/google/protobuf#protobuf-bom/4.28.2": {
-   "pom": "sha256-Q2Zs0HJyjGRsxFphSu7q0eCyP4GPZSmC3yeaDlra8xY="
-  },
-  "com/google/protobuf#protobuf-bom/4.28.3": {
-   "pom": "sha256-vjuqm0GIZLXtfTnDvrMUHYP6eNEkVU6qkggyQ9y/sno="
-  },
-  "com/google/protobuf#protobuf-java-util/3.22.3": {
-   "jar": "sha256-xhX3aHncXDA+TfW5Smr6OVNAWMdUXbLUg/2V2fY8i/4=",
-   "pom": "sha256-tEcBsGoGSGXsm1YUqT6eKPrdfU38S0YPIcgZ71Pb4tY="
+  "com/google/protobuf#protobuf-bom/4.33.6": {
+   "pom": "sha256-GGpoENQV4YYUVTMTCLB1x/mmpzlow0YyHiv6ytPpsVs="
   },
   "com/google/protobuf#protobuf-java-util/3.25.5": {
    "jar": "sha256-2sxYssPS+o1L3cGsuIHnjWz3wTfdeLwdZ/aspzJDao0=",
    "pom": "sha256-oJ0ZDqpqeWFrxfS1QE6UsMq1WYA6mMigkMQJmWL0H5I="
   },
-  "com/google/protobuf#protobuf-java-util/4.28.3": {
-   "jar": "sha256-1wbre0+7Y7ejmJEQY0EIDrutu3jdja7Lp6bmjSgxyc0=",
-   "pom": "sha256-iAC+TsBG2X2VmSzE88YjnIbOtHTqVXgsPQCz4+Ajwh0="
-  },
   "com/google/protobuf#protobuf-java/3.25.5": {
    "jar": "sha256-hUAkf62eBrrvqPtF6zE4AtAZ9IXxQwDg+da1Vu2I51M=",
    "pom": "sha256-51IDIVeno5vpvjeGaEB1RSpGzVhrKGWr0z5wdWikyK8="
   },
-  "com/google/protobuf#protobuf-java/4.28.2": {
-   "pom": "sha256-Hq7M4j+0exrlSZbxbA1UhVY6ly7CYreKgYDgfwqnclM="
-  },
-  "com/google/protobuf#protobuf-java/4.28.3": {
-   "jar": "sha256-ugKXfA/vi0Cvn4X+aa82LY4T8mhbSal1J1CxjacmFX4=",
-   "pom": "sha256-9wvqdL0LUyXC0vxNWNhhY3RAGXONHKQ24GfXM8X3wSU="
-  },
-  "com/google/protobuf#protobuf-kotlin/4.28.3": {
-   "jar": "sha256-AvZQvvET/YMNJuGTKutUPcSIJ8FpBQM9OswMVv5RtJs=",
-   "pom": "sha256-DaXxcIeVCUCECUk8cinKo6P4tyKSCAxg9tEdz1hCVfE="
-  },
-  "com/google/protobuf#protobuf-parent/3.22.3": {
-   "pom": "sha256-OZEz1/b1eTTddsSxjoY0j0JFMhCNr0oByPgguGZfCSk="
+  "com/google/protobuf#protobuf-java/4.33.6": {
+   "jar": "sha256-wkskZOz+msHUTjqP4oH8oJ5q0spz29aJ3X1tcZ35h7U=",
+   "pom": "sha256-/61VaM9LJIhTM7ZqBdBnr4y5DVWXatfjBjCw1ahDTS4="
   },
   "com/google/protobuf#protobuf-parent/3.25.5": {
    "pom": "sha256-ZMwOOtboX1rsj53Pk0HRN56VJTZP9T4j4W2NWCRnPvc="
   },
-  "com/google/protobuf#protobuf-parent/4.28.2": {
-   "pom": "sha256-9/I/wW7UY89SV5//r6A5QOjmU7M8a08QYILFvxUFD3U="
-  },
-  "com/google/protobuf#protobuf-parent/4.28.3": {
-   "pom": "sha256-U2TNwFiy5aISr238GJQpkHDdQ0AmoVgnu+MTd0SJ9AM="
+  "com/google/protobuf#protobuf-parent/4.33.6": {
+   "pom": "sha256-jIBUwnp0ZtkWePDh3Q4HtPkznVps45q++Y02bMGhnVk="
   },
   "com/googlecode/htmlcompressor#htmlcompressor/1.5.2": {
    "jar": "sha256-psxeXeBb7nQgj9MHj8H66uVPdK1wzlbqX0k2TFbSw4M=",
@@ -2015,6 +2117,10 @@
    "jar": "sha256-dXv+kGGTuLZR553CbNZ9a1XQdwos37A4FZFQT3edSnY=",
    "pom": "sha256-eEY5mzXHzWQqmzoADD4tYtBOs3pFR7aTPMixi8wvCGs="
   },
+  "com/intellij#annotations/12.0": {
+   "jar": "sha256-+KsTsUvggP4vYX+Q5VWZdg5KG03u6lxZXfY9DWN17W0=",
+   "pom": "sha256-+vgt4NwC4MCuMnzWU/NyVUlrLlP84oCzq0yzRVOokIY="
+  },
   "com/squareup#javapoet/1.13.0": {
    "jar": "sha256-THUX6EinGzbQadErs79Gpw/UzaMQXYIrDtLhnAC2kpE=",
    "pom": "sha256-VKNPqFAqRryQ79tJJiYAWR+oC/mjT1pMeYMRrsFsqXc="
@@ -2023,6 +2129,20 @@
    "jar": "sha256-/PsJ+w6gqpfTz+fqeSOYCBNI5GjxJrNgPLOAPyQBl/A=",
    "pom": "sha256-4avX8RFs9eDFmUdpPiGJII7JQpayozlMlZ41EdOZp7A="
   },
+  "com/squareup#kotlinpoet-javapoet/2.0.0": {
+   "jar": "sha256-KSnzuajXOdCupAvzx70B+tOnzS0PtW8t4kjrubRndKQ=",
+   "module": "sha256-QBrtmARyMg/TvaTMtauCIEcnlJNw8zAadpXcnssIisg=",
+   "pom": "sha256-ru9aexDvKlqGjl1/lLf0WTEHC4yF1v81Djk9UmqovEQ="
+  },
+  "com/squareup#kotlinpoet-jvm/2.0.0": {
+   "jar": "sha256-ZeLV4ceESGHRNGNWknkffbrICK2wYNpzKcGMS9iNKss=",
+   "module": "sha256-00uNSKfU64to5hGiPhK0+HHLmWOkZoOO4IFtiT7DuUA=",
+   "pom": "sha256-T3Q6EXspaaqkvf9zTr1T1gWXbMmOaefwZitFrbH7yu0="
+  },
+  "com/squareup#kotlinpoet/2.0.0": {
+   "module": "sha256-uZBCyTTsx1JotnUEgJJ/8ZC3ljbOPq4ECauWn7xKbXI=",
+   "pom": "sha256-EMM0mmyFlXbluDpkqTnDfOzrvMRpv1wWatpaWQTjXDo="
+  },
   "com/squareup/moshi#moshi-kotlin/1.12.0": {
    "jar": "sha256-HENsB8FZzRrwMrt5NRpIqY5/eBrIB8/4tXEamZtWZt8=",
    "module": "sha256-KnvKZtbM8WhVy1oKp8lRWPaIklomPv5MIEsjclSGH6E=",
@@ -2038,10 +2158,10 @@
    "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
    "pom": "sha256-fHNwQKlBlSLnxQzAJ0FqcP58dinlKyGZNa3mtBGcfTg="
   },
-  "com/squareup/okio#okio-jvm/3.17.0": {
-   "jar": "sha256-OxPcw+FXMEfC1Qf8T3/LC7DLzZ05XaIdIOCUBuLNanM=",
-   "module": "sha256-1GF9DfcfIC5ymUcYSOYl9PNtf6ZNRsNQP3Cs9IIaRd4=",
-   "pom": "sha256-5ORCN6ZvQJG8D1sdWiu+IorAFKs8D5GM1vwCujGZkDA="
+  "com/squareup/okio#okio-jvm/3.18.1": {
+   "jar": "sha256-uXtkBVemUNFUEfK+Ka71WMTkIqg2U8sYuklDEdvtGL4=",
+   "module": "sha256-NYGGUUPL51VuGXW+TII4NKe3dVNN6FbQs1XHevlGAns=",
+   "pom": "sha256-ZFdxK/ff36DRslowNgAojDSh/4YT1VwkyMmbzGMwHdA="
   },
   "com/squareup/okio#okio-jvm/3.6.0": {
    "jar": "sha256-Z1Q/Bzb8QirpJ+0OUEuYvF4mn9oNNQBXkzfLcT2ihBI=",
@@ -2053,10 +2173,10 @@
    "module": "sha256-sK+pGSxC18Rj3jjWMlk2xpAdnjtxSXNf/RihHfMQNKs=",
    "pom": "sha256-VXZInO8kBTNoAPxt6VhUU18zVxpO/lpa0OybmwkNIdU="
   },
-  "com/squareup/okio#okio/3.17.0": {
-   "jar": "sha256-iSiY/xOwz9pfC/aJ6zO3wAyFOyUx/NT+IP5TAtN5gdg=",
-   "module": "sha256-PYeNuf/U6VnDD5qDZqiMItAB6bMkN419vu2YVo5+xVk=",
-   "pom": "sha256-FbSDHoT1ylLdN8HW4XCaKQfi6bwqnD6hPyggMd4MATU="
+  "com/squareup/okio#okio/3.18.1": {
+   "jar": "sha256-bZdGWSFw3ubbh3lptSCl952XQIODXJEaPhpYKV7lH2c=",
+   "module": "sha256-FhbyEuq8tsHC0E/1yA2RMsDl9OQIxlnV7keu8o68XRA=",
+   "pom": "sha256-MyCiQjaytD2xUVtWWHsYqKHN8jj0Rl4g4+GeX0/RAhQ="
   },
   "com/squareup/okio#okio/3.6.0": {
    "module": "sha256-akesUDZOZZhFlAH7hvm2z832N7mzowRbHMM8v0xAghg=",
@@ -2133,181 +2253,184 @@
    "jar": "sha256-8cwY8VldRBroOc2hRlwIsefbRrcsHX87NzIK4WQexys=",
    "pom": "sha256-tNgod+BwsV0dTmdrQV9qVCnw4i3U75gX2F5MWcU7yr8="
   },
-  "dev/zacsweers/metro#compiler/1.4.0": {
-   "jar": "sha256-Qf+QZDBzAMmrB61/F7G5K9ZjNUcmQtgxNK1KPrVOLHk=",
-   "module": "sha256-k9ymz+nkPNFO06QS/YSlvbzn5nmI04GYztKFqGvkKDw=",
-   "pom": "sha256-AJ+UKj1tqVN5myMw4y5qdPCdo87vusHFNp4LGT2HXPc="
-  },
-  "dev/zacsweers/metro#dev.zacsweers.metro.gradle.plugin/1.4.0": {
-   "pom": "sha256-7LMyc2+NiU98G0c1YSdwsb+ejSUzjcNaHiU3IV5r5qU="
-  },
-  "dev/zacsweers/metro#gradle-plugin/1.4.0": {
-   "jar": "sha256-38qoYdFLYO/Cl6VahF/46cRlZRLQb8p5p20VTqKfYFc=",
-   "module": "sha256-IbKrNHn8fcSKuyPsF9Zx/0wPtn57+7cIrph0vtISxB8=",
-   "pom": "sha256-nIIk9XBP9RggxFeppGXDgsNE++88EdR/NLBwCle48Rk="
+  "dev/nucleusframework#composenativetray-jvm/2.1.6": {
+   "jar": "sha256-Yy1LSTnHlU+s7w30I+MG30JXoOf+bTsGKfc+PHmfNME=",
+   "module": "sha256-gIwcwbCaltoz115b6vmg4MHfu6sPdj9IsZuVQ+DGWk8=",
+   "pom": "sha256-AvWyopJRgXrLr1/C5X0eSfj5yzatflPeyOk9xtH3FkQ="
   },
-  "dev/zacsweers/metro#metro-common/1.4.0": {
-   "jar": "sha256-WFSwJLf1B1IPp8w1ddPUaTdeUcl9YA/DCS5xhwh8GNU=",
-   "module": "sha256-60iah5Xjr05g0+mWBNVOOLJQMRto0jHbtt+fQrVMCLs=",
-   "pom": "sha256-+jp+OVghCkBzf9finDNN0DKzwpDTyS02hU2m/Px0YV4="
-  },
-  "dev/zacsweers/metro#runtime-jvm/1.4.0": {
+  "dev/nucleusframework#composenativetray/2.1.6": {
+   "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
+   "module": "sha256-evyYL++cRTuqxtWq3ob1SAisg/kZ1cc0i52uTz+iTPI=",
+   "pom": "sha256-njhqQ4ds2YzEvNRvAriX7XwvQ9vmzuFogbWMV9NnRuU="
+  },
+  "dev/nucleusframework#nucleus.core-runtime/2.5.5": {
+   "jar": "sha256-6pWqgnmNkNSJiFJlIPLszObcXRCw1mvEhlYN/igXbIo=",
+   "module": "sha256-/of53YZST/aXzdW/DJ/44wpCGc9llvxa+3mz93pLS/s=",
+   "pom": "sha256-gqYCjDLTpyMMucgbGDBAo1sRd9p5SB/Ci4UtMNIXCd8="
+  },
+  "dev/nucleusframework#nucleus.darkmode-detector/2.5.5": {
+   "jar": "sha256-Pmnl0Lb+S2d5oaXzLQqSHfbjjLtlaw+mW1gs8zVoDLU=",
+   "module": "sha256-MEvqtmqh3/Il4RNmKEgKqYqVLZaUEQB93LbC16dGHaM=",
+   "pom": "sha256-S7hmAi5lZfKx5LvPIPZx1zTMOQqMOWU6WdYcDgF/nVQ="
+  },
+  "dev/zacsweers/metro#compiler/1.4.2": {
+   "jar": "sha256-w9UwjqtNjJ5s6R7Rc7t9JJy8ODp6QixVtLSdetone+A=",
+   "module": "sha256-i8GvReYzi9jv3zueRxYu2bQFaXYuDQsoQSLSwQXgONY=",
+   "pom": "sha256-R4MBbmHvlLCKLgkx39viM5oUbj5ZY4h95kvEn65TmFM="
+  },
+  "dev/zacsweers/metro#dev.zacsweers.metro.gradle.plugin/1.4.2": {
+   "pom": "sha256-Qs6r3AeJy0jpGJUGLXHqO2K0V6pDqiL1cdiyXXc56wY="
+  },
+  "dev/zacsweers/metro#gradle-plugin/1.4.2": {
+   "jar": "sha256-mQ9uGPwHLY2hnJGP35HtoEmDH9mkUnqiO/bWYaFHaGQ=",
+   "module": "sha256-PEILjvniiHWBvTkuAdyqfDXtjgsLWdWcc0eKMRcF4qY=",
+   "pom": "sha256-YYbJH4SKKNFHzS4T6hI83/uzP2ahSFEsGy1qTIXYJyg="
+  },
+  "dev/zacsweers/metro#metro-common/1.4.2": {
+   "jar": "sha256-duDyHRG76cbLoMyd9bYOmt13+/YGQeSP/xn+IWTHMYk=",
+   "module": "sha256-h6xCz4NoT7OdKntpcMtr5N9LyZ7XgyicE2FSMNR5HNc=",
+   "pom": "sha256-VSnXLnOqemtd6EZwhaNVWRqlxPQvLCMUONW4jnxKZpw="
+  },
+  "dev/zacsweers/metro#runtime-jvm/1.4.2": {
    "jar": "sha256-bFlp0p6tOMJyq8kD4BUIrzVN460auu2/I1uwK42Z5B0=",
-   "module": "sha256-XEE9MaifzCzuRtBhQp83a0yhGSmi1pdatf95jN7Nw48=",
-   "pom": "sha256-BaCCsRjtRS//GdIClzU/CWVb4oIwYfEv43A1fHiIaj4="
+   "module": "sha256-fD2O777WJtbJ3K7ja1OJpjJ2RlxgPvGx4EATsHg4kCU=",
+   "pom": "sha256-gxQAHPs3+prQ4cRaomobwTtd48C4WYKfZnpgtn4m20o="
   },
-  "dev/zacsweers/metro#runtime/1.4.0": {
-   "jar": "sha256-hLrLeGdK65qkCO72UC8bN9mFYrsbrp5etx56MV3eKMg=",
-   "module": "sha256-uYQYGuFTMvzK/byGV6JkayOGgZaPZWsM4J7uspPZ5eM=",
-   "pom": "sha256-alO3I1NIl1bjVjo3RqvrLo/a7Mv3yz624DJM3bQhReU="
+  "dev/zacsweers/metro#runtime/1.4.2": {
+   "jar": "sha256-6hb50+f958KgZ+S+poJa8ciBBfyOgvQxJ3hVWbxzNX0=",
+   "module": "sha256-QBN0Pwh2KLj5aO7QXb2VaVO12aGRP2miubq5B7oGDSc=",
+   "pom": "sha256-SUkveef0jJGk5os+0i1hSa/hvvp+KXsAjnKTGbBmVKE="
   },
-  "io/coil-kt/coil3#coil-android/3.5.0": {
-   "module": "sha256-xj0b9vXW4fUpGSKIzfAnBGzopUABhNX/e6IH60XPmWU=",
-   "pom": "sha256-tjaXy/DNcD7FJ7Q02OJEnNEFSr9edgXDhZctyBKUzEQ="
+  "io/coil-kt/coil3#coil-android/3.6.1": {
+   "module": "sha256-xJ54gswZvQblucLRMc+doG7mGze2C0kSHfza+APF+d8=",
+   "pom": "sha256-Rmx2jkqOXumKnos4XWI+ep9iJPWGhSVN8+lXCi9qO04="
   },
-  "io/coil-kt/coil3#coil-compose-android/3.5.0": {
-   "module": "sha256-0kJHjXUyB6lxQTABhREhEoOGiQ4fPjn/atuTzRLjb20=",
-   "pom": "sha256-m0lhHSQ8voovAFH3t8DbVH5ITDTAXc/QBcwwy10fuaI="
+  "io/coil-kt/coil3#coil-compose-android/3.6.1": {
+   "module": "sha256-N+fE1EIqFIX1QJv2ZrPtbWgNw6v7Ckxuq7edixRNkeg=",
+   "pom": "sha256-5PMG6rP6IJmaY/JRljHTUd/mUJoB2C7ihDj1v49eaDw="
   },
-  "io/coil-kt/coil3#coil-compose-core-android/3.5.0": {
-   "module": "sha256-2dU3QgcHFbIeOpLF3jdJBaBDIV/UQv8DDhQSPspYP98=",
-   "pom": "sha256-PsxMg63zJoP5+WILfnuaFIGARqMvXxi1Lfvnq/bMueI="
+  "io/coil-kt/coil3#coil-compose-core-android/3.6.1": {
+   "module": "sha256-APmGWrF2oJGhcwAG1xS6j3rsP52hJJ2SCodZo6UtBAU=",
+   "pom": "sha256-beyFDWKqBenlBF0KHKWBDxGwvGBhCp0f1SdOhK1SIyA="
   },
-  "io/coil-kt/coil3#coil-compose-core-jvm/3.5.0": {
-   "jar": "sha256-ONgOU82dzaH6hEcL06p6YIBFG2zFKwPJ3/oiVwt/Djs=",
-   "module": "sha256-DT1BREh0xTtkcIi0wJ/zaV+RgHszPQUPrL3IIL2tQF4=",
-   "pom": "sha256-Ui50fnx943T8QTAqlov8SQ0YDc2tO2RWNfoSnse2BcI="
+  "io/coil-kt/coil3#coil-compose-core-jvm/3.6.1": {
+   "jar": "sha256-AsixuxHTsw5MjbfqHimSq3TtwVDwOGMwqDJWIJvZ/fg=",
+   "module": "sha256-zGhqW/DorJVh9qIfkzEEjutKx3nInYdfppW7R6neRuw=",
+   "pom": "sha256-IR5z2uDuSWIyp7E6GUk6Dq6tW9JealvJmkF+WnCycoM="
   },
-  "io/coil-kt/coil3#coil-compose-core/3.5.0": {
-   "jar": "sha256-snkO5Mh5WbH5kcTG2mG2HIR0tQWP6FFNoUbxJcAFHKk=",
-   "module": "sha256-s/JTzWL5ov39GnzEhWH8wGaLxCft9enQUAEvxxGcIRQ=",
-   "pom": "sha256-k5bLPvlAUEvaKwxhLonoAx6zu8YumGRpUYESvqKY5Ug="
+  "io/coil-kt/coil3#coil-compose-core/3.6.1": {
+   "jar": "sha256-4p6UhdCwMWXUeolpcYmX2mzRf/e1M8DJBLvlwBFhcL8=",
+   "module": "sha256-sLkktjMVIZ5tJFqNIVfatAeEtsFi2g1gKQQ8zdjpZOk=",
+   "pom": "sha256-Vh1M7TZnUEAQ2rMgJ7hdu+mkQJinBUceztB1VqqntXc="
   },
-  "io/coil-kt/coil3#coil-compose-jvm/3.5.0": {
+  "io/coil-kt/coil3#coil-compose-jvm/3.6.1": {
    "jar": "sha256-7HjdXqoMQyaxl4gOXnpEwxsObaps0rhjbKfhwDLONWc=",
-   "module": "sha256-GuzmZYiIKCAb9iRKdffmbKAO45Kso+RQ9V2ggBG4604=",
-   "pom": "sha256-Lc97ffgtv4hScSN8flVcA44hCnWa8yO6S/AOvRviK0A="
+   "module": "sha256-i2XNcRcFa4E1G4pXBLwL3/isfvIW5odgdxJf9JEZDkA=",
+   "pom": "sha256-U8h4j8gG3KUY/0OP6/pZJ8y5uUiNzky6JBeHFlMHmc4="
   },
-  "io/coil-kt/coil3#coil-compose/3.5.0": {
-   "jar": "sha256-/nF5oHlfdOHo/pAWQr1/HBoRUBltnMIDfg9ac1npefI=",
-   "module": "sha256-MvIs2stFswQnXjVbh9a1UiXYjg95owYwG7WeAc+mh8o=",
-   "pom": "sha256-wHrUPUFRuB9NdATEm2teDpTeO6KeK3QS+n+cBW0aGYo="
+  "io/coil-kt/coil3#coil-compose/3.6.1": {
+   "jar": "sha256-sVlaIIOj5Aj0ShhBI5Ykgxm4OLAG+Ik5UxGyJiuJ1RE=",
+   "module": "sha256-OEClR7hU4SSClnAAQlU2aSEqjacybKNZ9DRD5RpKesQ=",
+   "pom": "sha256-w0OTT0UX3u66ud32Yl5rV0SplybUf21mmDk9Skjx8AI="
   },
-  "io/coil-kt/coil3#coil-core-android/3.5.0": {
-   "module": "sha256-xFW39yUVBwXsb8QlWKNPwLFXNNNVNyJrbrTuMJcvP30=",
-   "pom": "sha256-FPf6Hdn3NHFUiO+75pkd9mmu/pC/e8VQiTx49WYIYPI="
+  "io/coil-kt/coil3#coil-core-android/3.6.1": {
+   "module": "sha256-sUK6IoQmLUD4Ers5R9SWcfYzrq/dwi4O2oKwKr8IsgE=",
+   "pom": "sha256-TZHjDu1jM/CRZVpg96mE0noClsQldWSenmRebMfsP3U="
   },
-  "io/coil-kt/coil3#coil-core-jvm/3.5.0": {
-   "jar": "sha256-R5MR31Z6Q12IrvT6u+wEWFVWdw54gdhsF1iwfVsSb0A=",
-   "module": "sha256-PGcCC5wwI3tOUpcgag6z6ryaVUJLDb7xBiISFP2NnTk=",
-   "pom": "sha256-GG+zuR92UiTCYKX/qEhNZx//X9MQICBiH/rAStV2K4g="
+  "io/coil-kt/coil3#coil-core-jvm/3.6.1": {
+   "jar": "sha256-FzyTueBBJVLlkIPZ1m80usgzl7bQXP+PdrmbMyzB9wM=",
+   "module": "sha256-v7kOJ5c1ZZ3uBQI4LizmeDl/sph2cCKQWGypBr5Iw5w=",
+   "pom": "sha256-EahiORnLIzgQ4j+PfCKeb3u2+ysUelrJtme8O9yOnWw="
   },
-  "io/coil-kt/coil3#coil-core/3.5.0": {
-   "jar": "sha256-kvzkOZHG/8czx8fQpKhuZA1Gg0p+PgoRxtwfxENcKtU=",
-   "module": "sha256-rDdDBgllEqRfCBatYdtIYvjHRoID3GcL6mjaO9odZXE=",
-   "pom": "sha256-mfQPAnIBPPsi7mW1AeZ/qlJtbxzarj1djVGR7jX3PsA="
+  "io/coil-kt/coil3#coil-core/3.6.1": {
+   "jar": "sha256-hYmSpowT970neXhOrUs3K0awQshDsY/ixEJuvTnIurk=",
+   "module": "sha256-wLkH7DrVqKWtg/mAqIlMjuFtzQnStuSV4iXHH82mDLQ=",
+   "pom": "sha256-85kYTqKzO9yLDObUmySIBslEPveBI5jN6Y1F73ODUcM="
   },
-  "io/coil-kt/coil3#coil-gif/3.5.0": {
-   "module": "sha256-n5S0553doFh5sMXDUsqh/AnIsoj/97R4GlCCe4h990s=",
-   "pom": "sha256-T++guqHsFr3Yu11MimosKx0DzsQkz1yzL5tsV4hOuV4="
+  "io/coil-kt/coil3#coil-gif/3.6.1": {
+   "module": "sha256-hUo1bqH5RS+v4N+hCM/AGKj90nRoNydkYWU1SOAco6g=",
+   "pom": "sha256-MloSaWQX4X39/R6hnxoJKhTYVHiFASqK0u28eH8YGSw="
   },
-  "io/coil-kt/coil3#coil-jvm/3.5.0": {
+  "io/coil-kt/coil3#coil-jvm/3.6.1": {
    "jar": "sha256-ooDTOMsipr3C9/J6yh/szDFCpnwp9c2UW9lI1bMScnw=",
-   "module": "sha256-vJMhGSQDbldwrvRUiFlDRD80ns8WiKX5g6xRzsz1mXw=",
-   "pom": "sha256-rygl/tKTKae4577HmP6T9eEAXmdmh3K9V60LOSZeZO0="
+   "module": "sha256-8Lh3ERrW8ojJiYvUoAylqMQigwTKu0mSaYe1k/3V0iY=",
+   "pom": "sha256-oHoSTCMnTTT05g1pSzqEczCeweFjM243EIKB9BH2ZIU="
   },
-  "io/coil-kt/coil3#coil-network-core-android/3.5.0": {
-   "module": "sha256-GzrUiWlo/cJpRomvdKO5WbJojQsC5qpfxVNNyxAq6rE=",
-   "pom": "sha256-ngQ2S0TCgPJhzX1d0ybGwktF9N2eBmbOknRDko7B2WA="
+  "io/coil-kt/coil3#coil-network-core-android/3.6.1": {
+   "module": "sha256-HMHyOAtXYuGqijjwx+lMuv3aSKGkyfK/ZFy9eygeAPk=",
+   "pom": "sha256-/mFRrytgkQTQbFomjehcslIxblG0dXRNQckjmwStDpA="
   },
-  "io/coil-kt/coil3#coil-network-core-jvm/3.5.0": {
-   "jar": "sha256-PrLqeCMkYMm5rl6+luO/s7ULLEGzknfvtK5FSthlLWo=",
-   "module": "sha256-lay1QHUipwwI56DljJDI0OEWmod7sddN2gvz2pzluRY=",
-   "pom": "sha256-hyOXypVdpkY0iAOdS6x42wgyKgtTvIUTRGGKHRU6CvU="
+  "io/coil-kt/coil3#coil-network-core-jvm/3.6.1": {
+   "jar": "sha256-t/p1OANz6W0raTVCk+s1p4nTeSGsC0r4sBU8kayHZR4=",
+   "module": "sha256-4SuD7P946QrZy9HbDruN2a/UkPz8gwdclkKcqq+KwOo=",
+   "pom": "sha256-T0NjsgtEMIjSeCilRryE5yq9sTrV2lcm7/eGAWgD+es="
   },
-  "io/coil-kt/coil3#coil-network-core/3.5.0": {
-   "jar": "sha256-GKOaO2nmBxn9Toueu8CQ+VPmDZC7EpIE54i4pN9QXY0=",
-   "module": "sha256-l1jlB3oWnZZ66d7Zb+68dFU/eQVcT9r/emdvoxqHxJE=",
-   "pom": "sha256-XaWUFSdgDZl2p+s2Of87LU5h3SKz3ljFBORe9C3ML+I="
+  "io/coil-kt/coil3#coil-network-core/3.6.1": {
+   "jar": "sha256-62ioY4XgK8WR8XbTtz7NrvKLAy+8udgwVLczUv6ea/Q=",
+   "module": "sha256-WLl/3rchDrOz26YOnjg3Gr0avxjw1wiPPZsS3IJ4tAQ=",
+   "pom": "sha256-2/YKSWwpTBIUT/BAsQPnLoYgYzYSlMUmuJgHUYHdsi8="
   },
-  "io/coil-kt/coil3#coil-network-okhttp-android/3.5.0": {
-   "module": "sha256-XJpsa8vtVWQiFz3wmr7YV3U+XYCr3/nK8FKL0JL1jfc=",
-   "pom": "sha256-HG/XarmnCZW7ti5P+ystgDRW8RNkONxY/xDPMn1zdSw="
+  "io/coil-kt/coil3#coil-network-okhttp-android/3.6.1": {
+   "module": "sha256-LNAdkzSN5ttgwBgZ/Rf3pEAjUtLHur2Reubd4ybSzbA=",
+   "pom": "sha256-dine9RMvcEDBbsNy3C/aWYuGnRyQAX6TZbllnIpKUU8="
   },
-  "io/coil-kt/coil3#coil-network-okhttp-jvm/3.5.0": {
+  "io/coil-kt/coil3#coil-network-okhttp-jvm/3.6.1": {
    "jar": "sha256-c7EYleMkgSpEA9MtbF2Mtn2tP8Px1X/7BVXaBsWSll8=",
-   "module": "sha256-0vwcRS7E4014cMY4EvePV9XqqNIaVW87auu69B6kfQI=",
-   "pom": "sha256-YaCTPhuzGSyCz0P5Y/gVgYq7OuRSIEIWp1VdiCLmvLU="
+   "module": "sha256-IDHhpAg5EhjKBay6sqEROABmRH+nn7HRmrRHi3OTh7U=",
+   "pom": "sha256-GSKtI758Ni30ukcaoI5914wQZF3pzHTV0HUWxri5r7Q="
   },
-  "io/coil-kt/coil3#coil-network-okhttp/3.5.0": {
+  "io/coil-kt/coil3#coil-network-okhttp/3.6.1": {
    "jar": "sha256-mUDHZn3QbRihsY0j0ktKlXvXEFif66VLUNlhiEUtHpY=",
-   "module": "sha256-LTzqV7DWpjIiC1luVRahwB8bhtLZgEKRIUnED/D5AGA=",
-   "pom": "sha256-0pqRZ8xGlRh+hWEvqz6NNDTBrrLyCbIL6q7zpbwZ4no="
-  },
-  "io/coil-kt/coil3#coil-svg-android/3.5.0": {
-   "module": "sha256-TegTOJ+aAFCpgJUm8wrdbX7JxX4fhCxOcN7tT7jw/9Y=",
-   "pom": "sha256-AUR1FeR/etaLecPj7F/5A0BMaOhXyuDa1N+I1qF3ST0="
+   "module": "sha256-w/Le8G7udsu/tVdTdUBNHPi6IexMSBJGOp8Xyajg8ak=",
+   "pom": "sha256-p9on6Hf3gdCNHvKhHAEy45CLjmaGqt1/ExRXfNCglXE="
   },
-  "io/coil-kt/coil3#coil-svg-jvm/3.5.0": {
-   "jar": "sha256-X7U1Fs8IPCvdPPQqi+SWUoiWXJ9tGOh3YnxmgF69JZQ=",
-   "module": "sha256-A7zOmK69qBzAT1aXqUSgGKrXVji2JuPo8PhFFtSfPD0=",
-   "pom": "sha256-QqLl97XVFrjvzMM/BGVmgtl2SlhUCoOc6sQ1TPASZ7I="
+  "io/coil-kt/coil3#coil-svg-android/3.6.1": {
+   "module": "sha256-nu5AqdMXYeSrcC4HIjylkB9nsv9KfjrNmjCS8jsZ5/8=",
+   "pom": "sha256-vZlVXHl0io3YHURWKHdd+aTkwhdBc+LeQhfA7Jh3r40="
   },
-  "io/coil-kt/coil3#coil-svg/3.5.0": {
-   "jar": "sha256-Km5vLhrHJzjRmGjKVy/nY7BNU9ULm+EI3XFlAMV/FHQ=",
-   "module": "sha256-pWtep+cI6gRPusAYZaMrAlJY0lxmxy9J1MRzHAzW4D0=",
-   "pom": "sha256-g8FdE+5Mid7ikI2TFMcFkkQlFmb+dNcIKgG7vJ/x238="
+  "io/coil-kt/coil3#coil-svg-jvm/3.6.1": {
+   "jar": "sha256-3gLmOxYQk3VHr6STDCKstJbHLwTByRn8kyWJ0y1bExo=",
+   "module": "sha256-hF6bzxNPNbjXV/Ty7wMM8FydI1r3zMGSLfH1XvFkIv8=",
+   "pom": "sha256-bfBnWx9Mn5i75PO9MS17W6Cbrvzx5R+gFm2rihaJ6k8="
   },
-  "io/coil-kt/coil3#coil/3.5.0": {
-   "jar": "sha256-UlVn9j7ckTvfQRfd5fPeEGGhGtaOxltx6BQ7MZdRP8U=",
-   "module": "sha256-biyG2PvnFnYnXmTVhqCU5+ObW71/dQEKLY23vPvcWgE=",
-   "pom": "sha256-6vIl0PbBLtS+ahvU3skjAYplRAi2uFKW0ia7Yg21nTw="
+  "io/coil-kt/coil3#coil-svg/3.6.1": {
+   "jar": "sha256-nPQVc1SJs+ZVuVP9aXnAFt+Qzw0TCB+LIypdlkuO4WU=",
+   "module": "sha256-S/tON1eLrdlXt7EIKjJYFDjVmRtNeqhONambX8cbizE=",
+   "pom": "sha256-fTJYk3JEaZVN+ulKPspUk7ikmKTj7G9zEGPVrQigtAc="
   },
-  "io/coil-kt/coil3/coil-android/3.5.0/coil-android-3.5.0": {
-   "aar": "sha256-o4h/id47m/VP6U0B+L240r0iTABgfmohrJApLCsg0Z4="
+  "io/coil-kt/coil3#coil/3.6.1": {
+   "jar": "sha256-MH4XVGUDoLcAa4RB+jyxsl89/wBfYyW2soB36HkBnu4=",
+   "module": "sha256-7gTNlRtKjPZsix5PgT5OglLvkTBKrRs8uYVgxJMtidI=",
+   "pom": "sha256-0BoUuj0WtAQAl6655zaDbj2KNxW2yvEAdRgoI1GX1i4="
   },
-  "io/coil-kt/coil3/coil-compose-android/3.5.0/coil-compose-android-3.5.0": {
-   "aar": "sha256-f4zhXi/hRW8qFtVfPl7J00XW4bOEAmldz6obXVctocI="
+  "io/coil-kt/coil3/coil-android/3.6.1/coil-android-3.6.1": {
+   "aar": "sha256-g8xehKYJbJ180QI+K0Me1o/iRrzKDiq+7q9mOgtqAGM="
   },
-  "io/coil-kt/coil3/coil-compose-core-android/3.5.0/coil-compose-core-android-3.5.0": {
-   "aar": "sha256-4mS9fAggF4DGmQJc5pr1jUDeJ2pEA24QNYscZBA3wWI="
+  "io/coil-kt/coil3/coil-compose-android/3.6.1/coil-compose-android-3.6.1": {
+   "aar": "sha256-pqSrAHAZMcA9en0GP8FJoKKl7+4CoUS8xb1W8vKUhOY="
   },
-  "io/coil-kt/coil3/coil-core-android/3.5.0/coil-core-android-3.5.0": {
-   "aar": "sha256-nnCyiJ1c1qDkvd2C66L2MCK3eQokQjBg+0mhMazl2nU="
+  "io/coil-kt/coil3/coil-compose-core-android/3.6.1/coil-compose-core-android-3.6.1": {
+   "aar": "sha256-MbSTCMzW2sBgOCM2NZAOSPexy7iVi+NDrRqb4BjeLPg="
   },
-  "io/coil-kt/coil3/coil-gif/3.5.0/coil-gif-3.5.0": {
-   "aar": "sha256-EoOk8E7wv7p0BOb8ckc6PIw42RrAw5HXxBSxlf+k7/I="
+  "io/coil-kt/coil3/coil-core-android/3.6.1/coil-core-android-3.6.1": {
+   "aar": "sha256-WghC1aP2ECb0PpjsqEJWcrIHZa57Y1B3qMrAi/NiV24="
   },
-  "io/coil-kt/coil3/coil-network-core-android/3.5.0/coil-network-core-android-3.5.0": {
-   "aar": "sha256-M0DsFW3I9fRa3ATPd4PBnX6tIS67AvokL6K4T1Ofg6s="
+  "io/coil-kt/coil3/coil-gif/3.6.1/coil-gif-3.6.1": {
+   "aar": "sha256-5TxXeyTBfVYTcQBWqtZ4X2OPaa7e0pE8Sxkw1k603eg="
   },
-  "io/coil-kt/coil3/coil-network-okhttp-android/3.5.0/coil-network-okhttp-android-3.5.0": {
-   "aar": "sha256-FIYDXva+eSaJJiPvYhFsUzu3+uCBaTY1j3SLPhHy4tU="
+  "io/coil-kt/coil3/coil-network-core-android/3.6.1/coil-network-core-android-3.6.1": {
+   "aar": "sha256-JIKMhxcZfEZR34Xk09XL5xh2ueYUJMDKPbbt5U7TPaE="
   },
-  "io/coil-kt/coil3/coil-svg-android/3.5.0/coil-svg-android-3.5.0": {
-   "aar": "sha256-JvTgWFBqY4nBM9cejqggvB4PsELLMklc6uOwVGbxfmo="
+  "io/coil-kt/coil3/coil-network-okhttp-android/3.6.1/coil-network-okhttp-android-3.6.1": {
+   "aar": "sha256-NWXm+PrlASk/+a9QVli+ORNIvbiElBiikaoB2g3MhGc="
   },
-  "io/github/java-diff-utils#java-diff-utils-parent/4.12": {
-   "pom": "sha256-2BHPnxGMwsrRMMlCetVcF01MCm8aAKwa4cm8vsXESxk="
-  },
-  "io/github/java-diff-utils#java-diff-utils/4.12": {
-   "jar": "sha256-mZCiA5d49rTMlHkBQcKGiGTqzuBiDGxFlFESGpAc1bU=",
-   "pom": "sha256-wm4JftyOxoBdExmBfSPU5JbMEBXMVdxSAhEtj2qRZfw="
+  "io/coil-kt/coil3/coil-svg-android/3.6.1/coil-svg-android-3.6.1": {
+   "aar": "sha256-n5ep/r/3zVnq5ba/bQNvdy9cGmNJGGG+nXWNuF8Xibc="
   },
   "io/github/kdroidfilter#androidcontextprovider/1.0.1": {
    "module": "sha256-Yr0DpoiTACCwevVi8YDE5HAZRvhjx++mITlp3IHKWDg=",
    "pom": "sha256-XESpbotbhEnKaAf2WDeod9P6waERqw+xKW37aTFk8D8="
   },
-  "io/github/kdroidfilter#composenativetray-jvm/1.3.3": {
-   "jar": "sha256-F8B12fsLN+a+kJoNJ9bHrhwm+KxEFUzOL3QbTIsbdzI=",
-   "module": "sha256-xV7iYEfVmceX3qCYLN+FY9QWluvxyDb1MeDQSR9JZ50=",
-   "pom": "sha256-Gz0+ry3HVxCcJpzlOo68UxswX+wiSGiVMJCR0TQ8ia4="
-  },
-  "io/github/kdroidfilter#composenativetray/1.3.3": {
-   "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
-   "module": "sha256-jd+NctkHizJCrXzjCP+XZn1EEtpKDp4iBbccfVSoRL0=",
-   "pom": "sha256-HnJD8doNqY/PMwkU+4CFUNIcKVSwW3PZgzTtLDV7DuM="
-  },
   "io/github/kdroidfilter#knotify-compose-jvm/0.4.3": {
    "jar": "sha256-T0fvdaCRBa56tibZ30IX1sYnSQVYx0KXKXg+ZxklSw0=",
    "module": "sha256-g+YNmwvOxe82HhzdBtq2fHeP2Y9E5P0tmib0c6+oBaY=",
@@ -2328,16 +2451,6 @@
    "module": "sha256-+pkfIQzRj+eh0FF1gsX66EpBXW0V7zHd+FSHtV6ojwQ=",
    "pom": "sha256-/UIOKxswaQFYJ5W3I8FHAlSLXah9ZjPGa+ZhWsuwEVE="
   },
-  "io/github/kdroidfilter#nucleus.core-runtime/1.12.0": {
-   "jar": "sha256-nFE1QP+Nz5bKg1lwFbfFYxKcg5SQ7TsUrhzqCFw4GPk=",
-   "module": "sha256-0Cwqx8GR73aW3w3RQldaZhY/ByCsCPYXP0+sDnn184E=",
-   "pom": "sha256-5+uQf8FiwSDrZiW3miknJqFUNWwTwU9/JPhpQlItzag="
-  },
-  "io/github/kdroidfilter#nucleus.darkmode-detector/1.12.0": {
-   "jar": "sha256-42DrbzI7xLEF06R5DmK5I9Azt0okZUD7W25LP1cLUg0=",
-   "module": "sha256-MESuVblJgO2rT4HMqbFFQ+g8h0B1g96dtAHZuMdbOaU=",
-   "pom": "sha256-ppnWzCJ3L+KybcWm/y+brDpIsHTVLfsjmrKRisVtTsw="
-  },
   "io/github/kdroidfilter#platformtools.core-android/0.7.5": {
    "module": "sha256-KpEP5zXN61K8NxeuYJsKjehjClV8GHeBr9rzmQnmN/w=",
    "pom": "sha256-4mESu4kE7J+4yEk2MpVFn9LqyqnEhk+bvrSgmOva93Y="
@@ -2384,73 +2497,6 @@
    "module": "sha256-r47Cbzag83hN4HfkIUgh96EVS1RuFZEba3YZmzNqPIM=",
    "pom": "sha256-ybI+IQltbdj+K3ATr0SlejCwIm+xAtwvGWNF02vc+Ng="
   },
-  "io/grpc#grpc-api/1.57.2": {
-   "jar": "sha256-QrcuZXLAhAVaw84D5u/kM+sF72ILPa9RNqQ1n8csw+E=",
-   "pom": "sha256-x99FUaZPAoKnZugJUU1COEUKdCkFX5x3GIgdFqMQoCY="
-  },
-  "io/grpc#grpc-api/1.69.1": {
-   "jar": "sha256-qNPW3McfOrYT1miEIoK0iL3ZPT6ZoO9dyn7ub6c0woM=",
-   "pom": "sha256-vq8uR11cRdBjTU0yS/hNsqjWqSkilx5vfcJ+hRxCkH8="
-  },
-  "io/grpc#grpc-context/1.27.2": {
-   "pom": "sha256-DyErFOvYNMvtm9iGml1snBeY7OtRLH/MKNqJ9vik7dg="
-  },
-  "io/grpc#grpc-context/1.57.2": {
-   "jar": "sha256-m4rIjZzvKBna/+1729LyJoAjfUgsbGcf4C022j8IzwA=",
-   "pom": "sha256-iSf3fWOB4kSHaCcIGWpspyg2i4/XzrsQT9kyS2sSSRc="
-  },
-  "io/grpc#grpc-context/1.69.1": {
-   "jar": "sha256-Re+VuMFYqLW906y2e55oLvJUFLsUj0iOyEdDirZHFdQ=",
-   "pom": "sha256-beKbzqslob0L4R7qhGjQ4/HAxHbQpTMhW0/eHIKEtXA="
-  },
-  "io/grpc#grpc-core/1.57.2": {
-   "jar": "sha256-WhAHCr/rSWbsTVgJYdzE5/afqDqyUkL5LBdl77B7hgY=",
-   "pom": "sha256-CpcgGv4Xh08DX4ol/7lwZ45Jqt8pksfZfG/5+x1dohE="
-  },
-  "io/grpc#grpc-core/1.69.1": {
-   "jar": "sha256-UTUsra7L+aSkqkLZP28fxyjx/QGwUWgDg+0J5WMf+9A=",
-   "pom": "sha256-loCY9KhFG7zT17iMaoq1t6dO+A397npgUvNS//eDssU="
-  },
-  "io/grpc#grpc-netty/1.57.2": {
-   "jar": "sha256-mAnUwQyU0R57KUbN61sohL4goJUQKJVE83Vp8CyHeiE=",
-   "pom": "sha256-ixIWHPKqz785j7Wvw7DXOiGvIGulDD2Pe/T2xLN16/g="
-  },
-  "io/grpc#grpc-netty/1.69.1": {
-   "jar": "sha256-Uqhu1m94kz6D0aP7cWKtFmdIlWTEVWNmt6NXnHAkpEc=",
-   "pom": "sha256-jwZlDMkUKMxRMRG/676r95mUGF1yREsC5d+so4vkNxQ="
-  },
-  "io/grpc#grpc-protobuf-lite/1.57.2": {
-   "jar": "sha256-/EkX3F1BmsgQ+z8nUjwU514f5QNyFU+rKTJCFe5qlVo=",
-   "pom": "sha256-YHeMHqQHo7oKfw8J3wmegnInjoq8KYIsnPUOGgUvG3U="
-  },
-  "io/grpc#grpc-protobuf-lite/1.69.1": {
-   "jar": "sha256-wp+Q+t88diD5NZokPAZ92FtzvXZbKPPZXfkQrC0zFVU=",
-   "pom": "sha256-Jj8fhE11bBXbX6uIaZZeM3IrP0/pB/4ciFqQ4EZGFzE="
-  },
-  "io/grpc#grpc-protobuf/1.57.2": {
-   "jar": "sha256-MWMNip6fCKlZhiAV4wpIY5CL42gMOmhvTB8I0v/q9wY=",
-   "pom": "sha256-xeIpKAIFOXfwRhCxcEhKmh6mrxVBwUSyfRiECsVE+p0="
-  },
-  "io/grpc#grpc-protobuf/1.69.1": {
-   "jar": "sha256-TFLvlI+4mHo7qn1GujYre/MH3TxR8pJBzVxZg5igEN8=",
-   "pom": "sha256-v0ynbSrORNlpRxT7zz/XKcmO8uWGOrkgpIPAUqIvRCM="
-  },
-  "io/grpc#grpc-services/1.57.2": {
-   "jar": "sha256-BXpDumR4M3VqsvhRusgKO5+NzgJvwawfF9TzFWSPQXI=",
-   "pom": "sha256-dHYBoDpYoYl5gZrFLO/8WGuPnGprQi4XI/Mmr0iBPrk="
-  },
-  "io/grpc#grpc-stub/1.57.2": {
-   "jar": "sha256-hNKvEnGRaPdjdfKv39brUTOoZe26kkTUDmuWjjrd4dM=",
-   "pom": "sha256-IVnmFKh5R3XrmOLhyFg0q05ZEb4cSnXHFjqZPpyJK6w="
-  },
-  "io/grpc#grpc-stub/1.69.1": {
-   "jar": "sha256-45xjJz1TBS6+n2ONiumBdnNexWcyjZoXCSzdtvI5uMI=",
-   "pom": "sha256-9a2BV+xA2KI0djKWXWoD0YpIrUYl8y62SzenpHDOU7s="
-  },
-  "io/grpc#grpc-util/1.69.1": {
-   "jar": "sha256-3Vl71nXqoELz41eGSNkFDIE8RZXF3mhp753btEkAYDE=",
-   "pom": "sha256-0g00aMt01WvlXtPUb2PKOO5LygkY2arXJ3pEj24HpbQ="
-  },
   "io/ktor#ktor-client-core-jvm/3.5.2": {
    "jar": "sha256-PgPXHFxjcNEo9IPPY8/mJijVwNGxrF5F2+Kmgl5pavQ=",
    "module": "sha256-5Wd4i2WHWCiih9/Z1mx7L67a0YP2rH8mFO0/b8y00Qk=",
@@ -2722,120 +2768,8 @@
    "module": "sha256-2auRGosY8R3/V+OqjgpuPeli7tFcnQvsOwc2yagHmvI=",
    "pom": "sha256-YwAYy6jHAcr8goiZ7JrLLcBEVGB0NHUO2b4hUknx2Zg="
   },
-  "io/netty#netty-bom/4.2.16.Final": {
-   "pom": "sha256-WdUPXJUeZFXEdP5SYbfYSyxUa5wfxzl2+yzWbbWEkzg="
-  },
-  "io/netty#netty-buffer/4.1.110.Final": {
-   "jar": "sha256-RtdOeRJarMBVwx8YFS/cXUpWmqjWAJEgPQuqgzlzrDw=",
-   "pom": "sha256-cQrBnMAc2A32vpo/qtPCIrShoy9LVRN74HtgmdXaNWI="
-  },
-  "io/netty#netty-buffer/4.1.93.Final": {
-   "jar": "sha256-AHx9nDeN8C05BWfQ1931Qv/dsCG3MT2/UCOSET/6uwg=",
-   "pom": "sha256-g/vFTitzuG1Vsgj2GNGioVaRDsFG9+zldWUAe3UK3Xg="
-  },
-  "io/netty#netty-codec-http/4.1.110.Final": {
-   "jar": "sha256-3A1q9QVGMKcP8O81TyCqem5Gc4yfxWNu09T+d+OL1I0=",
-   "pom": "sha256-Ua6ZCvFKMh2209aIS5F7fUNj62Dd3A8Uk7GAIaFC560="
-  },
-  "io/netty#netty-codec-http/4.1.93.Final": {
-   "jar": "sha256-2s94znirLSlXAyXbTNJFHqWJY5gH3pWIGg+nFVqea1U=",
-   "pom": "sha256-o9r/8HG20oToBj2WhD3iu4PPO4iergzJ4K22SlejG4I="
-  },
-  "io/netty#netty-codec-http2/4.1.110.Final": {
-   "jar": "sha256-tUbHVEWkh7t7zVqUd5yuzOM1gs974xuLOfwOZbHuJvw=",
-   "pom": "sha256-KdL2wmw8yp/oOTZxcH/o75w+MQIKLf4GuCxCZJnCWDc="
-  },
-  "io/netty#netty-codec-http2/4.1.93.Final": {
-   "jar": "sha256-2WzAkEWhNBxtR0lDUqomO4e3L7HS6p7KFhqnOCC/6Ls=",
-   "pom": "sha256-CEQztC1UH3rEtZKH3SUyhc/aOj1l3nLnNou37D02cnE="
-  },
-  "io/netty#netty-codec-socks/4.1.110.Final": {
-   "jar": "sha256-l2BSo8m7KAvG2Z86KeZARnfPlYw94FsgUJPTjABriAw=",
-   "pom": "sha256-/+V7MWGR3U+WvuZsVwnBPL207KsIXAEMjbDGqoCav2w="
-  },
-  "io/netty#netty-codec-socks/4.1.93.Final": {
-   "jar": "sha256-DqR7W6I8odqOuRRsj8dVwScUFGM7Hivizh33ZLoP/yo=",
-   "pom": "sha256-jNgW7ZkalGBBurTLJL2cjkHuBpJRJRHy2DzvU462Bdc="
-  },
-  "io/netty#netty-codec/4.1.110.Final": {
-   "jar": "sha256-nszOmo2Ce7jOhPnDGD/sWL0clqUQEM9xEpd0YDSvNwE=",
-   "pom": "sha256-qAa7U2uzI2Zbr/fNEiPysnKi1HF6tPmxI2EIbarl3z4="
-  },
-  "io/netty#netty-codec/4.1.93.Final": {
-   "jar": "sha256-mQw3gWjcY2TG/1aXAfTy8SL//omYs+GJ66TE2GjtEIQ=",
-   "pom": "sha256-Gc3tJnoHDf8avJ0Cm1UvrSYqzBq6XGxnsiePyhE6Jqs="
-  },
-  "io/netty#netty-common/4.1.110.Final": {
-   "jar": "sha256-mFHsZlSLng1BFkzpiUPN1LvjBfaN29JOrlLkUBoNexo=",
-   "pom": "sha256-fUF/UzUwTa4eoIoGWGA4yD/orYTB01uqFe0RkhzveSA="
-  },
-  "io/netty#netty-common/4.1.93.Final": {
-   "jar": "sha256-RDuzFlmfsW47rrovtYiBgU1/8LevF2/nbjgHGm6G+MA=",
-   "pom": "sha256-QtiDsT6zjKv1SWFkYsXzMfUzO/DI/JIVdE+DwBgKT2s="
-  },
-  "io/netty#netty-handler-proxy/4.1.110.Final": {
-   "jar": "sha256-rVSrT+nEfvPnI9cSURJttT6NtUOHGtuer8lERlOe/1I=",
-   "pom": "sha256-xhPLTn4G9C76MduNiyoznti/QfAMRtONCQmkwGxlbc8="
-  },
-  "io/netty#netty-handler-proxy/4.1.93.Final": {
-   "jar": "sha256-KsX3+++gtz73g4iQaTRNVRVQWhSyMDvmk8UALEht8rQ=",
-   "pom": "sha256-bcUNoOZ/WXgSh0+B6qRUBPfQdrgZnqkIiTKoXBthAkU="
-  },
-  "io/netty#netty-handler/4.1.110.Final": {
-   "jar": "sha256-1aCNfeNkkS5ChZaN5NTM4/AdpLsEjVxpN+Xyrx+OFIo=",
-   "pom": "sha256-TUPBPRT1Y1oviw1QlNejHFCe4PUsck66DvMM/+PqFVU="
-  },
-  "io/netty#netty-handler/4.1.93.Final": {
-   "jar": "sha256-Tl9WOuFO1xM4GBbVgvX8/QYVrvspIDSGzft4LYoAoCs=",
-   "pom": "sha256-hKFSXKwLR1nvrvKZekf+Gbm1ZC+Sc/oP1YoudsegWf4="
-  },
-  "io/netty#netty-parent/4.1.110.Final": {
-   "pom": "sha256-aFra83Nmb8FUJ8gQ+K/zpP4ZSpfH7XS2nQfFSPDULxw="
-  },
-  "io/netty#netty-parent/4.1.93.Final": {
-   "pom": "sha256-sQnLdvN1/tuKnvdaxYBjFw3rfqLd0CT0Zv723GXN/O4="
-  },
-  "io/netty#netty-resolver/4.1.110.Final": {
-   "jar": "sha256-oum0rnyqkvxb10fhHR3sINgbGPwAlZVUMCJErFxWznA=",
-   "pom": "sha256-ZV80GS6MdhizxaeeSI5NqjXe9BsNFtRfo2Ujw7TJ9kE="
-  },
-  "io/netty#netty-resolver/4.1.93.Final": {
-   "jar": "sha256-5Zdwtm6Bgi5dERrE5UTX6wxUPgooX1JijlOUGs2O11k=",
-   "pom": "sha256-WzUMPJHp5V0py+aM/k7yEWzB8DKGd+v59hW6twgsefQ="
-  },
-  "io/netty#netty-transport-native-unix-common/4.1.110.Final": {
-   "jar": "sha256-UXF7t0cRQZUDkMZxOkSf2xBU0H5gc37n3acIN5bN7kg=",
-   "pom": "sha256-6hjOBMmpesDFH045exhSKf2VmX6QsRM5rc98UZRtU9g="
-  },
-  "io/netty#netty-transport-native-unix-common/4.1.93.Final": {
-   "jar": "sha256-d0FlocTbqssX+cGtZms1aaallxWugo58PUdwP0eaU+c=",
-   "pom": "sha256-Fbwltn/wpJJysnDvK4z/1iAFfKFssp3/etVmGtyirhI="
-  },
-  "io/netty#netty-transport/4.1.110.Final": {
-   "jar": "sha256-pC3Wg5DKFLT/LUBiiglsdkhbStt8GWAtUokyGgZp5wQ=",
-   "pom": "sha256-MPXaDnZG8YQNYy+IYVyLnYIFSZ1oVZucRUezsEoGg80="
-  },
-  "io/netty#netty-transport/4.1.93.Final": {
-   "jar": "sha256-paeAGbwc1D28PHt83TgBkSyibR9Jj7VgUU/uSXhkupY=",
-   "pom": "sha256-DdYqDrPLHqABpNBCbk9cCN8ccNkmVnW/+lxYNhNCLUM="
-  },
-  "io/opencensus#opencensus-api/0.31.0": {
-   "jar": "sha256-cCulXXjznVUZXc8EH9+qt6dJCprEUBNUJIftnk06TSM=",
-   "pom": "sha256-m0eVkefD4KtFOB+gQ6kWV4Fb3Yw1k68BDHrDb0yQWRk="
-  },
-  "io/opencensus#opencensus-proto/0.2.0": {
-   "jar": "sha256-DBktRR6d106Ychsn0C8OK2vKRLUVY7Xavy4hH3o+vxM=",
-   "pom": "sha256-twh5B5IPyKgVNGhrLxorMxEnr5fwFau9s3hqUfP6HlI="
-  },
-  "io/perfmark#perfmark-api/0.26.0": {
-   "jar": "sha256-t9I+k6NFN84zJwgmmg0UBHiKW14ZSegvVTX85Rs+qVs=",
-   "module": "sha256-MdgyMyR0zkgVD1uuADNDMZE28zav0QdqKJApMZ4+qXo=",
-   "pom": "sha256-ft7khhbhe2Epfq46gutIOoXlbSVnkpN4qkbzCpUDIto="
-  },
-  "io/perfmark#perfmark-api/0.27.0": {
-   "jar": "sha256-x7R4UD7FJOVd8ZtCTUbSfIporrgBZk+t1PBptx9S0PY=",
-   "module": "sha256-n2xOamK43v0UFzrNt9spPQhjU7Ikkj7vYpP1gWGJPMo=",
-   "pom": "sha256-IsF1wsGCNmdjDITnMiV2f1lwSS2ObL/7gaZXXbpHLSY="
+  "io/netty#netty-bom/4.2.17.Final": {
+   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
   },
   "jakarta/activation#jakarta.activation-api/1.2.1": {
    "jar": "sha256-iwoPUvqLBcVDGSGgY+2GbvqkHa3y46fuPhlh8rDZZFs=",
@@ -2848,10 +2782,6 @@
    "jar": "sha256-aRVjBAeb3u2fwK47OTifGbPMS6REO8gFCJlTlOrXQuo=",
    "pom": "sha256-tTeziNurTMBpC50vsMdBJNZyUxc0VnrPblMTDqsTGtY="
   },
-  "javax/annotation#javax.annotation-api/1.3.2": {
-   "jar": "sha256-4EulGVvNVV3JVlD3zGFNFR5LzVLSmhC4qiGX86uJq5s=",
-   "pom": "sha256-RqSiUcpAbnjkhT16K66DKChEpJkoUUOe6aHyNxbwa5c="
-  },
   "javax/inject#javax.inject/1": {
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
@@ -2860,9 +2790,6 @@
    "jar": "sha256-jklbY0Rp1k+4rPo0laBly6zIoP/1XOHjEAe+TBbcV9M=",
    "pom": "sha256-Vptpd+5GA8llwcRsMFj6bpaSkbAWDraWTdCSzYnq3ZQ="
   },
-  "net/java#jvnet-parent/3": {
-   "pom": "sha256-MPV4nvo53b+WCVqto/wSYMRWH68vcUaGcXyy3FBJR1o="
-  },
   "net/java/dev/jna#jna-jpms/5.18.1": {
    "jar": "sha256-RKxmAoCCMvPelQp9Dum4xrmec3M7aUYeZDV2YHvnTbY=",
    "pom": "sha256-WT8axHM+AsCT6K6oru0pgZBPOYzWqJrk7nWd7JgcQHM="
@@ -2944,6 +2871,15 @@
   "org/apache/commons#commons-parent/72": {
    "pom": "sha256-Q0Xev8dnsa6saKvdcvxn0YtSHUs5A3KhG2P/DFhrIyA="
   },
+  "org/apache/groovy#groovy-bom/4.0.29": {
+   "module": "sha256-I5KFPCD/O3R0eR1m+DGQnyU5bLOXz2O/FeGZilwLgvw=",
+   "pom": "sha256-wkJ33sk/FGvNol9a5DkdZSfjhOITLvoyGEwehStCvKk="
+  },
+  "org/apache/groovy#groovy/4.0.29": {
+   "jar": "sha256-FrEln1QEvEO/BmVW4EN2mx91cLLKI/2vFp8SSZZ36TY=",
+   "module": "sha256-568ERkJjISGZI23Y8Tai71ZmJlT/kSX+NXPxlosUdzg=",
+   "pom": "sha256-C4rL+QY7J+bMfNoWVDEdQsujtM8DTnrhSH4a2WL5Lrg="
+  },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
    "pom": "sha256-8YNVr0z4CopO8E69dCpH6Qp+rwgMclsgldvE/F2977c="
@@ -2979,55 +2915,31 @@
    "jar": "sha256-gI+zFm8+Z9rZgRwzECmrFoEkL9Urc1vD8z8oEWf8xy4=",
    "pom": "sha256-utAkGAobRpy9lOXy2xKEG8rFRD2VRWB/Zzz95nfB2HI="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.79": {
-   "jar": "sha256-NjmiTd+bpLfroGWbRHcOkeuoFkIYiOVx8oWq3v5TLNY=",
-   "pom": "sha256-NeSfQTTeKsMmw6UKJXYsu021bzgC+j9zDMhbZTrQmHs="
+  "org/bouncycastle#bcpkix-jdk18on/1.80.2": {
+   "jar": "sha256-1DusrLVX5+ndbgPwPKViEyFKZGzuWE4sZXsOCw20o/U=",
+   "pom": "sha256-KyXM81mWZJeDvHjCn0d44UDjP3zvOWXD3KwNtUFHQ0A="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.79": {
-   "jar": "sha256-DYHswxJFNrU5vOmqP+liG3+Eyc7jcbY1pbMceLeasdo=",
-   "pom": "sha256-2PGgaxSddG6dmN5U4veqmy62E/s1ymfYrjls6qxmHuQ="
+  "org/bouncycastle#bcprov-jdk18on/1.80.2": {
+   "jar": "sha256-szIn8H3OJk2vGqwueY7xCaSQHzGr7axTY1dG3ZNnnTs=",
+   "pom": "sha256-EqUFpxejvHZH99jt6ndzLJxty1PE32Kju1i3pUIooo8="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.79": {
-   "jar": "sha256-xwuIraWJOMvC8AXUAykFQHi8+hFJ5v/APpJC62qyGDY=",
-   "pom": "sha256-4kwftM8WBUBaaYjp5NbksuH0OT/HOompRSrmJe4xHQI="
+  "org/bouncycastle#bcutil-jdk18on/1.80.2": {
+   "jar": "sha256-vHjTLX/7FB7ifk+3ffBCWdhCyJnn6Or5EvmQ1yU707Q=",
+   "pom": "sha256-Joi+GvSZ1SUJYRTML1HHp6TKI8PScxe3HhjByWvsA9E="
   },
   "org/checkerframework#checker-qual/2.5.8": {
    "pom": "sha256-M6xqDxNBrpZkfH1EZfSqPST+l9Jpe87izq5vyLXvLDw="
   },
-  "org/checkerframework#checker-qual/3.33.0": {
-   "jar": "sha256-4xYlW7/Nn+UNFlMUuFq7KzPLKmapPEkdtkjkmKgsLeE=",
-   "module": "sha256-6FIddWJdQScsdn0mKhU6wWPMUFtmZEou9wX6iUn/tOU=",
-   "pom": "sha256-9VqSICenj92LPqFaDYv+P+xqXOrDDIaqivpKW5sN9gM="
+  "org/checkerframework#checker-qual/3.42.0": {
+   "jar": "sha256-zK7dM68LeJTZ8vO2RPTRnkOSjjKQLmGsTRB3eDD1qsc=",
+   "module": "sha256-4PpiK33mPq4RBH726RtMKtDx8OE8uQP/UggKR/V6V0Y=",
+   "pom": "sha256-v1/KqycvVMvPG753w72WPIIcmrrSBYcIvwvtPIdUlMo="
   },
   "org/checkerframework#checker-qual/3.43.0": {
    "jar": "sha256-P7wumPBYVMPfFt+auqlVuRsVs+ysM2IyCO1kJGQO8PY=",
    "module": "sha256-+BYzJyRauGJVMpSMcqkwVIzZfzTWw/6GD6auxaNNebQ=",
    "pom": "sha256-kxO/U7Pv2KrKJm7qi5bjB5drZcCxZRDMbwIxn7rr7UM="
   },
-  "org/codehaus/groovy#groovy/3.0.22": {
-   "jar": "sha256-ySySxLmxg/mYG6c5nzZZLl461vTNrHEBtaIswXmY0T8=",
-   "pom": "sha256-Ubcx5c/xIe/W0yD0qAHNYWhpxb7U6cDjU7KQYLHSNV8="
-  },
-  "org/codehaus/mojo#animal-sniffer-annotations/1.23": {
-   "jar": "sha256-n/5Sa/Q6Y0jp2LM7nNb1gKf17tDPBVkTAH7aJj3pdNA=",
-   "pom": "sha256-VhDbBrczZBrLx6DEioDEAGnbYnutBD+MfI16+09qPSc="
-  },
-  "org/codehaus/mojo#animal-sniffer-annotations/1.24": {
-   "jar": "sha256-xyDm5by+ay9I3tdaR7zNt2Pu3nnRQzAQLg01Lj2J7ZI=",
-   "pom": "sha256-iEhPYKatQjipf+us8rMz6eCMF4uPGAoFo+2/9KOKg24="
-  },
-  "org/codehaus/mojo#animal-sniffer-parent/1.23": {
-   "pom": "sha256-a38FSrhqh/jiWZ81gIsJiZIuhrbKsTmIAhzRJkCktAQ="
-  },
-  "org/codehaus/mojo#animal-sniffer-parent/1.24": {
-   "pom": "sha256-Sd2rQ8g2HcLvDB/4fLWQ+nIxcCq59i4m1RLcGKHxzQQ="
-  },
-  "org/codehaus/mojo#mojo-parent/74": {
-   "pom": "sha256-FHIyWhbwsb2r7SH6SDk3KWSURhApTOJoGyBZ7cZU8rM="
-  },
-  "org/codehaus/mojo#mojo-parent/84": {
-   "pom": "sha256-L+UQYYsvYPzV8vuCvEssLDRASNdPML5xn8uGgp7orDA="
-  },
   "org/eclipse/ee4j#project/1.0.2": {
    "pom": "sha256-dJWgenl+iOQ8O8GodCG9ix/FXjIpH6GOTjLYAx3chz8="
   },
@@ -3196,6 +3108,16 @@
   "org/jetbrains/androidx/lifecycle/lifecycle-viewmodel-savedstate-android/2.11.0/lifecycle-viewmodel-savedstate-android-2.11.0": {
    "aar": "sha256-sMj9DZ1YLEh/hB3IokdqhshJXXuW8nN3GKfJT+wn3is="
   },
+  "org/jetbrains/androidx/navigationevent#navigationevent-compose-desktop/1.1.0": {
+   "jar": "sha256-BRT11cFN47QixIpOrx2d0s4mUEEznkxRzjDbjaFpCHQ=",
+   "module": "sha256-TRk1ZWQBQccW6qvjR2JffSepavMCaOPaNNL2aKEABLs=",
+   "pom": "sha256-byAnPVlbDFYJ6c4CSaF9eoaxyGhLsc/aIa0afJUykRU="
+  },
+  "org/jetbrains/androidx/navigationevent#navigationevent-compose/1.1.0": {
+   "jar": "sha256-JsDIujV0C8Ztkoijheq4p0UHYtJgVW22PCQTOYlakI8=",
+   "module": "sha256-zSpdihMYZ8M7G5TAOx3efWXQ3VpD24ucZKFXz8sWOaE=",
+   "pom": "sha256-omQEzV33wf0tIDzcjWW1/VsAOt4pdqrW6Ac7QWvHXWI="
+  },
   "org/jetbrains/androidx/savedstate#savedstate-compose-desktop/1.3.6": {
    "jar": "sha256-Dz0EXF/X4TAatsOM0HeAZ7BITPOaysEjO+cacjpqgHU=",
    "module": "sha256-krjcB5kBhmwbUgx1DDHghRtQSZUkfa3yu1HPcLgO9pg=",
@@ -3211,38 +3133,56 @@
    "module": "sha256-5Z+aDYcs4zt44W18XqY2lgRuYXKTSozo1Cdyawd5GTQ=",
    "pom": "sha256-+01/UV0FOzQ9G+gAao4Ehw3SFbi1L89/DJvIv+7WgMY="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.11.1": {
-   "jar": "sha256-p4uEexWdXLcC0bYs+o8miX4A3coL2I4KVwNarvN0hqk=",
-   "module": "sha256-75q6+yrL5z/87yVmzsoI54hUZckPQO+RRJiRxS3FHHc=",
-   "pom": "sha256-tyr7g2O40X0i4s4hLZZqnPhSoOHkC/6EwYkRbgzHeUw="
+  "org/jetbrains/compose#compose-gradle-plugin/1.12.0": {
+   "jar": "sha256-9arQfpl+5iaL0jrO6yKsjnuUXBNQRcRCplpwGu7r1Dc=",
+   "module": "sha256-m2E8A2tL/SEQ9vQsRP7N2ia/5F0fLfa3eNfknW2ZS20=",
+   "pom": "sha256-NsrjngL4fuJAe4wCaz5c3aqu3IQgQ2Uu1XLLYkHBvbQ="
+  },
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.12.0": {
+   "jar": "sha256-DPpNXbRz8w+PJRd/owHEaBz4WxS4VwLX7KbNXas06KE=",
+   "module": "sha256-Cqn1xtjN8fQNT7cdoTb4EbP7+pbZE9QWPgxFXilgqIo=",
+   "pom": "sha256-/ymONHxQK6GGxtxMjOLVrNEbI+rE7frCDwiKbOrJeGY="
+  },
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.0": {
+   "pom": "sha256-WKkv0EckV+97q/qPIgLWKw0ZOTzZDCMGvENDeuSgt2A="
+  },
+  "org/jetbrains/compose/animation#animation-android/1.12.0": {
+   "module": "sha256-cgkq9CDgX4Y957gWka2rxTy+qU3VAxh/qsGMB/nmNbo=",
+   "pom": "sha256-zDXlERc8H16V1VLCP3fQwFb1NWA87lo2avOgJ8EUR3s="
   },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.11.1": {
-   "jar": "sha256-wNLTPRbxdffJXv5W7gVMenf/ii2dpXFLvolDmbZIcpo=",
-   "module": "sha256-+0zIBUd6uqCMC2OcIMdldGVZ4HXGrNnu4X6AXRTkjnc=",
-   "pom": "sha256-2h+OFRyH5nAhrE/rBsQTWLHWfziNte/9b9dcz1d5mSk="
+  "org/jetbrains/compose/animation#animation-core-android/1.12.0": {
+   "module": "sha256-UkvJou50VjTWsjKMGPp00T5pZiYN6qQhONBp/KU0+ew=",
+   "pom": "sha256-w9b83k9sWPGq3eFWUJLrAIgAuycezdZKFwJPRgSj70s="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.11.1": {
-   "pom": "sha256-l0NsU/5PZQPKybETrkdAVuAE2UB4JfSgC+54Yitqm8w="
+  "org/jetbrains/compose/animation#animation-core-desktop/1.12.0": {
+   "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
+   "module": "sha256-fDlzLX6/uIKboTyVOvGAvgAp41ywtoYyoJc34kq9ZHU=",
+   "pom": "sha256-MzFDl3jak7ZpBw0kcwts3DMcT5X+LS8kG6/cMg2HMRk="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.11.1": {
-   "jar": "sha256-Gzr40gYnsBEB2Cf3LibbrczI0hLA/8DAL/Km/JZ6bKg=",
-   "module": "sha256-RcYWgKu7S0Pjeu6AGADn+McNYQVsbhHNOAZhSiMEHmQ=",
-   "pom": "sha256-z3Gjr4mGYDoAyTVLm3Ql8zAfGfm4Q2C4xPsQCQ4NXW8="
+  "org/jetbrains/compose/animation#animation-core/1.12.0": {
+   "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
+   "module": "sha256-ZNCqPidqf17oKvDBy+mGku+MrgU7KCOhduBY6nzJdnk=",
+   "pom": "sha256-Zt3g0waSVBjuLkalTk0uZUVLpGuaML22qnUJ+NBDi8g="
   },
-  "org/jetbrains/compose/animation#animation-core/1.11.1": {
-   "jar": "sha256-yVDtLCc6sA4VznLQTqo4AYiNXVXkM18C1NACkAnffXo=",
-   "module": "sha256-PNhXR4ESEdkz69mwnAZ47QoTdEJUTUWXfH+0y7xpYeg=",
-   "pom": "sha256-WZd8s6w6nSmzcDTmf7HB0OpggME41inpqaQ3XzlBvio="
+  "org/jetbrains/compose/animation#animation-core/1.9.1": {
+   "module": "sha256-sLNcaXIN2EWqMr9DTUyMalYOE4elIAh0jvlGeJSOoyQ=",
+   "pom": "sha256-u3hZBa0EmVIiHZzNxcJFY5ri9TfiEICldU/YZ0UhvK0="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.11.1": {
-   "jar": "sha256-u0HGxVCkccaMURhcO7BFhIKk6APuB0vyFa3Igy4gB+E=",
-   "module": "sha256-Xspxyb3gALsU4gUE5VfMPUzoVZdEpiowMTTdCyImKsU=",
-   "pom": "sha256-1cmnfoKnK6vZ+nAcHGdj76d5LFvxdIo2QCT9r8ooOXo="
+  "org/jetbrains/compose/animation#animation-desktop/1.12.0": {
+   "jar": "sha256-BMCtsZYYUmcXPO9QZYo62ymHpPoDKHM8po8CkyToagk=",
+   "module": "sha256-v/+hjw/jS5jOY+bwcgz9fnpT0r9+RQNk2AR6OdEJHLQ=",
+   "pom": "sha256-NHLwfo9HcZtDZZFPCySuWijB6PuTw6sdq1dea0K+s1k="
   },
-  "org/jetbrains/compose/animation#animation/1.11.1": {
-   "jar": "sha256-CzkZYHS7VWNHvRiSt32kT4nXysl4jRV70i5Ea2xwk64=",
-   "module": "sha256-hddIC1HSPOPPHTVqZMIzXWdXZxVOXvlsfzLq+o8OsIs=",
-   "pom": "sha256-d50b/Qi0HKFp+g7M4fRQthYgM7eAZ0vlgRfhgBxRqz0="
+  "org/jetbrains/compose/animation#animation/1.12.0": {
+   "jar": "sha256-2bXIupRzYi/l6KHGrlYWXh/AFKVX1foyuE+rPh8Trbw=",
+   "module": "sha256-uGsOz1aQUlxtRgZZfyWRomrIyjMyfDbMzn8sh2IXUe0=",
+   "pom": "sha256-ecfR2s56Y1SdgzrWD5ZX5ZDxGamYLE9Y8gP/onhEnc4="
+  },
+  "org/jetbrains/compose/animation/animation-android/1.12.0/animation-android-1.12.0": {
+   "aar": "sha256-0TpPETt2e2LVal9beO0B5WgxxjTEETW9ibS7mR3HUK0="
+  },
+  "org/jetbrains/compose/animation/animation-core-android/1.12.0/animation-core-android-1.12.0": {
+   "aar": "sha256-2yYgHXyz1Ae7mHduk3oP7b6fPVZCXzoGHQ523eECOKY="
   },
   "org/jetbrains/compose/annotation-internal#annotation/1.10.0": {
    "jar": "sha256-WaDpt3s+H2HT4/Dfj5ntKhKxaN7YCeo55v117v+UvhI=",
@@ -3262,58 +3202,76 @@
    "module": "sha256-Zr648cP02SBn/9YViufb8WeZlOB1RM6NNMSpD3fZsfA=",
    "pom": "sha256-Pt165cmCi3TPEev8QyhpdWSiDIcELs9u+/SbSJfaVMc="
   },
-  "org/jetbrains/compose/components#components-resources-android/1.11.1": {
-   "module": "sha256-PWhXK+C5SgFvJ33zkg2StEn3J0RRiHB/CP87o/BLv10=",
-   "pom": "sha256-LZiynzZmuOviZ6Xw+vGfqb6ugP9i2R4IKHyZJYtvilQ="
+  "org/jetbrains/compose/components#components-resources-android/1.12.0": {
+   "module": "sha256-P8c5gSRcwg6h1N+6cfCwHExmM4GT5nuFjZHlVutVYU4=",
+   "pom": "sha256-pn8fpP3M86vlenqFpCqxGzzWy+0RAS0VaFg7TvJTG+c="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.11.1": {
-   "jar": "sha256-BeHK13yO3nkwrSEiO4GZMrcNetlp6/75fd8nL8GnvDk=",
-   "module": "sha256-wg/4XvLT1WWTJUY5RD+AXD3gGygz4nsWcZ35SwQzUXU=",
-   "pom": "sha256-B2F/aMr/i7Q5yzuD48EjjBSquPUmHsTDv7bPCE4Khzg="
+  "org/jetbrains/compose/components#components-resources-desktop/1.12.0": {
+   "jar": "sha256-nVrQfQgv/8GccoUW6H1R0+Q5wACHzAZ/ghoRbyfosp4=",
+   "module": "sha256-PJCPbH4VMHUTbA6oisktXtBkmFtMQlRVHN0TEKa5/xU=",
+   "pom": "sha256-+UeYz4QuXsZ8VfGrqCje4fi2bUFKcImwRhk2fFaaR/U="
   },
-  "org/jetbrains/compose/components#components-resources/1.11.1": {
-   "jar": "sha256-arSpUPBmPXY85qZsNn2f5Ud2VT9skrzrbOXTKNtEWI4=",
-   "module": "sha256-FY0UPT9BXVsn8nHRP4waqwbfl3ZeCTfyMO8H3Z1L8zo=",
-   "pom": "sha256-cSuuPBIodvYHy1kelwhZtLfoCscNiahBgimEPY7fv/c="
+  "org/jetbrains/compose/components#components-resources/1.12.0": {
+   "jar": "sha256-+o6gv03BQllsOmWHXWELEv7W+JltPxhjzfOdP7vQywg=",
+   "module": "sha256-lzPgtGSX6oaPZl/e58YKT+40CGUxXvaY9U6I+Yce7uE=",
+   "pom": "sha256-uwn5HGZ+96+JUylvDP9c9Z6dVsrkZjpHa++dDR3dQBQ="
   },
-  "org/jetbrains/compose/components/components-resources-android/1.11.1/components-resources-android-1.11.1": {
-   "aar": "sha256-rf9g5bjEAWHNSfjfTD3i2ERlUoqCkf/tFZb2IMcFwTI="
+  "org/jetbrains/compose/components/components-resources-android/1.12.0/components-resources-android-1.12.0": {
+   "aar": "sha256-BIEv/xjBks1kFcuxVYlN4GCT6fQplZUTnOzjLjyTLyA="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.1": {
-   "pom": "sha256-H9Q2XorYZZKgFLJ/TF0JdLiY5dVwjf2tFwon3D74u2A="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.0": {
+   "pom": "sha256-WcADAVwoT/4tBaKlsL2AEVVhdNAEB3oxq6nXx59g0oE="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.9.0": {
    "pom": "sha256-JiGp36CoFnnMhSVjEflgjoMQj5zRlDvQa1F/fblo1kw="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.11.1": {
-   "jar": "sha256-nz0iHhrM1sfGSsKg18gFNTe8f0lZLETXK3ZkNN/OdEA=",
-   "module": "sha256-L1zMciy73iVgOeMSEsAm9zGL5IU9/MnF3U4fwtxgOMU=",
-   "pom": "sha256-lfOCogMYZh6K4DpAdHjqUKaRYI0nQtOnEPxqeR7O1yk="
+  "org/jetbrains/compose/desktop#desktop-jvm/1.12.0": {
+   "jar": "sha256-ra6m7GMEIHEtz9UqNWtGrvYDEpyn92y6IEVpES+oDhw=",
+   "module": "sha256-WVpd1lji/3TyPmf0HzlW2XVi3zYe+IcTMB55jA4gSr8=",
+   "pom": "sha256-f1q0Cb/t7XoaZfAUsE4xBO8HfG/5fJa0xqaKr30v31g="
+  },
+  "org/jetbrains/compose/desktop#desktop/1.12.0": {
+   "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
+   "module": "sha256-ujXZ/qXXhCWjKSvNKOvPwRgtdPoIxzt/vXYbM6P/0DU=",
+   "pom": "sha256-Isupzi3TKsvY1GhBumW7ZJieeP7VbOLCEdm3+yWMwbQ="
+  },
+  "org/jetbrains/compose/foundation#foundation-android/1.12.0": {
+   "module": "sha256-cPiaprRSybMSwlnBiiWmUl89dCUWMcv4jIi0EsdlFrQ=",
+   "pom": "sha256-wvcUPtR2uuZYU4sx7int4YS7RXIv9OXCZlRXr9WOQAA="
+  },
+  "org/jetbrains/compose/foundation#foundation-desktop/1.12.0": {
+   "jar": "sha256-F9OfyBgqtGHX71LNmGGLSJ6XCzpIpJs81oRBqCnhMx4=",
+   "module": "sha256-LL6ec3Xe2n7AveQicba7lzukCFa0cPyyUWuLkApgfhw=",
+   "pom": "sha256-c+xgmEm3EZ662nq3Z73x8CcMsqDhCokXG1HRSkF3LRo="
   },
-  "org/jetbrains/compose/desktop#desktop/1.11.1": {
-   "jar": "sha256-uF4VUMzSz46+U78IHMv7PWmvYaXzVbj8sRsuin96ohQ=",
-   "module": "sha256-91Hc17faBt+lcbSQJQ5+johwxpmegVieo4OjjrWb300=",
-   "pom": "sha256-DTBaW5mD5ygF1YrGVHuDn4SkwIbC5cN2JvBQgz0rwD8="
+  "org/jetbrains/compose/foundation#foundation-layout-android/1.12.0": {
+   "module": "sha256-OtxrVuLSJJFS3YkiHuexSCGNC2U1o/HXMVi4b2yFlRk=",
+   "pom": "sha256-Qf+ixnJexWX965aftSvufpm5BJ1QAuGeZBilpwmj+Xc="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.11.1": {
-   "jar": "sha256-MmAWU2N+R8xEL6d8nl3ZWlV6BTOlMEulIAzHLFZfB0o=",
-   "module": "sha256-MYn6H3Eb30h5ewnt7DbxxEYDG21s/HiULXJY3wFH7bI=",
-   "pom": "sha256-OkA9BQm/hR0p7LqSdJW1wmn+sQCYXBcfdjWF7uIAtWk="
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.0": {
+   "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
+   "module": "sha256-+GryM9Ia/afYyUmaX8Ure/C/TsFVo+euPj8KHUszM1Y=",
+   "pom": "sha256-yltG/+ySt6PJBUoR4XexCYSChJzRkpvYjh3aoMMcFnI="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.11.1": {
-   "jar": "sha256-15kptFUh3/DHfTGEQSAHs7lpV1XIsZM9X/nk8ek/oTE=",
-   "module": "sha256-0o6VTq2HvE4cIg0Tm8FJVUHBjdEWbK9U7cj+Au/OeVk=",
-   "pom": "sha256-eQO2y+HHwzMm1B+6pWm5G60IKPCTeQNArkzQERkqhe0="
+  "org/jetbrains/compose/foundation#foundation-layout/1.12.0": {
+   "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
+   "module": "sha256-4Q6LXy4fMfFbVvIfq+BmeYmfUwBjTGNCuRqpw1ufjXM=",
+   "pom": "sha256-uJSJTTaB2NVwr8GvTxA3VJS0OvGGozmXZmEKuwIzpLY="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.11.1": {
-   "jar": "sha256-sUYAI/yC0pioGhcNGPPnL+39QoRI0r5gUCPbFbg2xWo=",
-   "module": "sha256-QuPM5CdYs9tRHynzfhhoD0wsPKbY/Zr/Pbar2Z7BJQk=",
-   "pom": "sha256-1EJsKsBwAIzN/MPV/NGtBbC9xMu9+ysFRVWDnQHV9Kc="
+  "org/jetbrains/compose/foundation#foundation-layout/1.9.1": {
+   "module": "sha256-5I4B2ii6BVQk8sorcbbU5Ez9k8Dx70iTqlvZH6A1lHE=",
+   "pom": "sha256-vN0xuwnu/6wZOkaTYYLs1Yeaqje4UMEactSPRY4SHZY="
   },
-  "org/jetbrains/compose/foundation#foundation/1.11.1": {
-   "jar": "sha256-TSDNftbAbktx+pCa7iY3wVEyDzgmvarzLZt6VVZJM7I=",
-   "module": "sha256-6/fS6fGq7hC1sUyJpTPIB/Di9YJl5mZlD3cq4eEM7JM=",
-   "pom": "sha256-M7AOmYx1WEw3v5OSfg45iXySV2LBNVoDl3T6+4Ly7dA="
+  "org/jetbrains/compose/foundation#foundation/1.12.0": {
+   "jar": "sha256-3KinopzOW9jNgUsvpDPgF1fqwMRVSMMAAB52dWn2U2g=",
+   "module": "sha256-4QS4UpojxfGhx6qaIxc5yo96uNz7l7gxF3Fns1fZk/o=",
+   "pom": "sha256-KGZfdVewOZNJzhb+5tXngbUhJWUJnfIMi+AY1jklTQk="
+  },
+  "org/jetbrains/compose/foundation/foundation-android/1.12.0/foundation-android-1.12.0": {
+   "aar": "sha256-F8RGbKdTps5o3PQzNnTgk00VyCRrIjZT0Y9duu8PbBA="
+  },
+  "org/jetbrains/compose/foundation/foundation-layout-android/1.12.0/foundation-layout-android-1.12.0": {
+   "aar": "sha256-o7zlCfNBK4ACx+sghPRgXh+NBKjv9CC3sWXRo5b2Ed8="
   },
   "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.2.0": {
    "jar": "sha256-9QbjmAxn+HbJUUvgIJW8rTvv969P3tu/WXlD2G3wcPM=",
@@ -3368,10 +3326,14 @@
   "org/jetbrains/compose/hot-reload#org.jetbrains.compose.hot-reload.gradle.plugin/1.2.0": {
    "pom": "sha256-Ae30mDrgQozANk50CsjkdARLGV9fLPXJdflR8x1461c="
   },
-  "org/jetbrains/compose/material#material-desktop/1.11.1": {
-   "jar": "sha256-/NiBITYov1Cx4niSXbiS9VLCO9Y7x+25m5aHkMngl/g=",
-   "module": "sha256-eP9qdfrxc7Vef3T7jy78/lUf/yqcARZd4d7jXtkuPNw=",
-   "pom": "sha256-FHmRJK0j4aKzEb8bcDUhns561uU2w89JMnwMmc11fYk="
+  "org/jetbrains/compose/material#material-android/1.12.0": {
+   "module": "sha256-MM2V5A8yH8ICnaifXgBGaLKRyl2vrxzmXXfc0MoHRuk=",
+   "pom": "sha256-tj9ijCkKKtSLmlGtTzl0pzpD8YMHlKSa8Nd6eq3GCw0="
+  },
+  "org/jetbrains/compose/material#material-desktop/1.12.0": {
+   "jar": "sha256-DB3Tl7RafNgwI03fMNJTtYYlnnJqXNgWzKLnkRmkf6I=",
+   "module": "sha256-jGPbcHwdj62OLi7cG4S5mazeD/T16dj/EdQ7F5gUJgQ=",
+   "pom": "sha256-VYNYgnZaJtDFLpxJB26oDIvac0Bx7FfsedKBwOLDcKQ="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
@@ -3393,20 +3355,34 @@
    "module": "sha256-sfqa12veAdmGn5uwxxKc0rByeU8jfgTRXj73yKZqSHI=",
    "pom": "sha256-3NyiJy7t6vlAZmO5s4zMl8cXnoWqHKeJMuxhIuVZlYw="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.11.1": {
-   "jar": "sha256-4k7Qp0BDhQjMg+s8sH3FXYOwouJfIz9I/8KgeCpy4Ac=",
-   "module": "sha256-VIlnE1bPlsJY+xLEmuYL33TtHYW3CxLpv+1ASkVLKhA=",
-   "pom": "sha256-9B1CZZeqEaa2HiYVkhzylupzSobj1mQnKTuAGzWMOZs="
+  "org/jetbrains/compose/material#material-ripple-android/1.12.0": {
+   "module": "sha256-JMIlSYM9HVqhYNy3xjq1yrY5V6+QnHx5dZhMv3oX014=",
+   "pom": "sha256-rgyMLQfo2+gIOTJJFlGufSeplvPvKhJWW9xCRusqDZ4="
+  },
+  "org/jetbrains/compose/material#material-ripple-desktop/1.12.0": {
+   "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
+   "module": "sha256-6NeLr4jmEsa10zAnVswKrHIoolReAsVgqIx/xBZ4RZc=",
+   "pom": "sha256-qipw4gNTKSRSKMhRtE+5ekWHw1X0aCVRtsqR6ahsk4I="
+  },
+  "org/jetbrains/compose/material#material-ripple/1.12.0": {
+   "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
+   "module": "sha256-Hw6QDjDWu6b4GM8o6EoxikJjyHJqPsGgCxJkULSiLII=",
+   "pom": "sha256-mBSB31+ITXEGK0zcUcirPR9ecN5jCzkwycgA+KcZfUE="
   },
-  "org/jetbrains/compose/material#material-ripple/1.11.1": {
-   "jar": "sha256-aCKiJ1yYknuGNUbXdYUydrFZkhTkI02btHEHstpwdOM=",
-   "module": "sha256-4cXp8ji+k3PPrs17nYPvvpU/zFzheZYrr6PyIAWJIlg=",
-   "pom": "sha256-8S2WkwTwAJJVQoC6ah+0rpuZ9LAa5FjpI12aIEXXrJc="
+  "org/jetbrains/compose/material#material-ripple/1.9.1": {
+   "module": "sha256-iY2+mg5iyco5GzdewaJ7SZZXQ7dKBq2F9ucQoLu0o9o=",
+   "pom": "sha256-9S84Kui5GL5SNnYUELp9jdEuC2rJkjB5fFOyQLoaMeg="
   },
-  "org/jetbrains/compose/material#material/1.11.1": {
-   "jar": "sha256-8pMkH9XVFXmeT3wbfOQrPghdIaSZoZVZH7Pq2UyZVXU=",
-   "module": "sha256-zRVOaYXpFUjuCLjIQBdJk3lFDotRHstXL1n4rMJASeQ=",
-   "pom": "sha256-L9p0J+ElR+kEUII0E6WGjo3SMSvmROY6pjPtojWn8WI="
+  "org/jetbrains/compose/material#material/1.12.0": {
+   "jar": "sha256-3PFkEq/mObT6V9adUaX8I4P5IyJz6DYcwHl/e9MDKEo=",
+   "module": "sha256-wbr4lLUWxqSo2tFyx1qTvxRAfUI5rOgymTRWJWwohdw=",
+   "pom": "sha256-1yOwRG4NCF0JRW9TSndMCF1/7hVu1zEkLrxrBadyv8U="
+  },
+  "org/jetbrains/compose/material/material-android/1.12.0/material-android-1.12.0": {
+   "aar": "sha256-kLvn6jvpOSY0fi6EF1ODfzKSgNGuB8FzIcr+HE5nyfg="
+  },
+  "org/jetbrains/compose/material/material-ripple-android/1.12.0/material-ripple-android-1.12.0": {
+   "aar": "sha256-qQA84k8r0KesDJRHyk9g/S6aSdfsMm1n4qng5q37thc="
   },
   "org/jetbrains/compose/material3#material3-desktop/1.9.0": {
    "jar": "sha256-ePB4ehxtIPmyRgo4f1Hs9VTiEdPIdLItZlMKVAOQuBE=",
@@ -3418,144 +3394,212 @@
    "module": "sha256-+np0XfkXBZHZjzdzMDvPU4KTE6z7Q8csGqT4+5m6RaQ=",
    "pom": "sha256-lyjwhwOCTgT6yPhOZuHn8obuQwiQ8yf/ix51Qx3fGto="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.11.1": {
-   "jar": "sha256-vOssUG5CCZNL4BrA9FMysMEreIbuANw5DHu9+/WPQhc=",
-   "module": "sha256-IqGKlVggz4zIxmQPUf2+feRncV6suiXMU4aIPZQrzWo=",
-   "pom": "sha256-+B5PSD8GxVjXclg/KNig9bPrpZZw7phPluQOEf7lmOk="
+  "org/jetbrains/compose/runtime#runtime-android/1.12.0": {
+   "module": "sha256-F1GArm/ak/44Z9E0bfsXJEwZLIbB98Sm48NfXPwLc5w=",
+   "pom": "sha256-Bk8YFF/KbCQuztCGURg3Gx2p6JbPfg2z8YZCwfmiSdE="
+  },
+  "org/jetbrains/compose/runtime#runtime-desktop/1.12.0": {
+   "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
+   "module": "sha256-xk18vgZmy1KdIBsdlCWl926O7TVhweG9IM9uh2qQt8k=",
+   "pom": "sha256-fHIXgoco1xFyk1iQSCL35cSmMgB6zgFy0w1L9ZR5aAA="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.11.1": {
-   "jar": "sha256-dpbBXdI94BQNgVDxEV9Z0qIRMx47qiQ/QYR0R36Ylxw=",
-   "module": "sha256-nT3r1HAKUl7E4JspOOwX/mkw+AccE0/FTVqmiOkHB5Q=",
-   "pom": "sha256-90MTqloWvsPZAbjYKYHNKgci/dwqxqji5Psne/hTTOI="
+  "org/jetbrains/compose/runtime#runtime-saveable-android/1.12.0": {
+   "module": "sha256-G9uk+wr8oCQn5e8XSjDobJcTwyfZXFzJD21n1HCrBMg=",
+   "pom": "sha256-YOyqJeeShtCsdWkpA9S43M3V031StmXSwjoENVSqgU4="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.11.1": {
-   "jar": "sha256-aZ+/dGYW6ifIkD9QuV04BZDB8Hw5VaI7fAvwual51A0=",
-   "module": "sha256-cG31drzu1+6WQLpyHHWZwitc5Il23mW+vYXFaSfGtaU=",
-   "pom": "sha256-oE+rRUIsu/z5rnu8/DT4dIpbIev067rua1NAOQE5TnY="
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.0": {
+   "jar": "sha256-2Blz3O0iPWrqe/n21OrShUlMZW6gA7WQcrq+/SVHDHs=",
+   "module": "sha256-/PQhLsFpRK3lQRQ9I8pSXgSpDYSrrB78atM9gXfcVoc=",
+   "pom": "sha256-v2ncefGd2aaBZYTsEYB7ldrJ1IUVZtW9tNFV7QDkvfo="
   },
-  "org/jetbrains/compose/runtime#runtime/1.11.1": {
-   "jar": "sha256-dJL4PPeRpyeIDFVcrCmLkd/S4MqSJK2vkiO9gj64wMw=",
-   "module": "sha256-K16b4y2ouXH+yhrdU/OfXGb/rKuBCzFfXmJzPe2wEF4=",
-   "pom": "sha256-ZiHJEdYlb9Em5YpDnSjnIWnD+XYJ2CGOeUbirgCf+Us="
+  "org/jetbrains/compose/runtime#runtime-saveable/1.12.0": {
+   "jar": "sha256-33BvOcsMzqsbWAwywLh9hVIkdY36wtmN3WJD4rpiijY=",
+   "module": "sha256-YLdw5lhQJ+AhPaE2fHUn0aWP0p6T1ShAOAz0geDQ4Sk=",
+   "pom": "sha256-Hg9BohKR/5w/mP4WwSBylamcYg5C2tkZoRRdPnBNIXY="
+  },
+  "org/jetbrains/compose/runtime#runtime/1.12.0": {
+   "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
+   "module": "sha256-i6PyMZ3JMinlnQhcLR02yq+ct9/7IP7v1PqW5tlFDf8=",
+   "pom": "sha256-rwAnxfY0PIzH/82TkmYA0xZnGdpfsF1/Ggvz+HbVNzw="
   },
   "org/jetbrains/compose/runtime#runtime/1.9.3": {
    "module": "sha256-RoPOYaDjW2fnQuNTqNRlcXglAxwQgc+7+zojate9s9o=",
    "pom": "sha256-4yJMwKXBCThxJVp+fmcbXoXsxKLloEg1Q7o3Tc9awq4="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-android-debug/1.9.1": {
-   "module": "sha256-19K/nVe3u0l2A4khAQPy49mvhs93P4IVgfffsTix3HM=",
-   "pom": "sha256-MddXn+UHZyPpN4ZrlXpEncv4TvYhYGlAUnmVTJRQcsk="
+  "org/jetbrains/compose/runtime/runtime-android/1.12.0/runtime-android-1.12.0": {
+   "aar": "sha256-VzK1m8IUuUxaDCwpQQ7abKiijFK8V7oglk8CWZEL2f4="
+  },
+  "org/jetbrains/compose/runtime/runtime-saveable-android/1.12.0/runtime-saveable-android-1.12.0": {
+   "aar": "sha256-rCYNRZ+C9lS3M2vBjJ+DXJ8NKyrcUJbfxymq04bqxcU="
+  },
+  "org/jetbrains/compose/ui#ui-android/1.12.0": {
+   "module": "sha256-qk6Tt6Z9qeg9e94YdKUSaxcI2MItFendoxjxQbME2OU=",
+   "pom": "sha256-eRfsLrUGYghav/4UCeW074Tuha7IXFlXpvCXG1NRMDE="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler-android/1.12.0": {
+   "module": "sha256-ygKV9AWnpwmnBfkRaXgNQU9haelcw/PRx4A58b6Jctc=",
+   "pom": "sha256-ljvqEukRXxdZHEOdqOXrvJrxBwq5G83LukQeme76woA="
   },
   "org/jetbrains/compose/ui#ui-backhandler-android/1.9.1": {
    "module": "sha256-wm5ZfRh4NgAA2PZvCW4XTnsqEEIY0v/gfhrg2xMkW+8=",
    "pom": "sha256-KJdxsgWQBooM6fHuSRonOoA+9ayDWUyKVQN+A94iQr8="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.11.1": {
-   "jar": "sha256-AH+5qD+kBbi/4d2+/vPdkp3qK+QpU+ZRDORvhf9jXjA=",
-   "module": "sha256-0QGxD3yuXegOFJdTyNg7lRaSLm79BCJaM5wJvdrEVGk=",
-   "pom": "sha256-KopUqbkj11gjfd/ZXm57NxJ2gIYDJOWN0gjlqGGH+5Q="
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.0": {
+   "jar": "sha256-C8AhrMxhbCqZr+DDnKHsKQgvp4p7mYaO0SLRYuq4KL0=",
+   "module": "sha256-vzpW0ppjrkOr6GJ7iaWgbscKGybqc7seB4tnfXjMWFw=",
+   "pom": "sha256-dFWOcRWXhOM820SuuYM57kxRzvhP2KVdUZaFk75+pl8="
   },
-  "org/jetbrains/compose/ui#ui-backhandler/1.11.1": {
-   "jar": "sha256-ni/S+T5C4kpwidSx1VIpp2f1G1MspEqDDpjknWrd6DQ=",
-   "module": "sha256-TDymAUhUKkHYT5IkioExCUqgXOad7SLB4KkL5kIbGt4=",
-   "pom": "sha256-ro3VqyhA7HVN3PsFy4H4erLHf/NkFkA+7MWWr1PwDXQ="
+  "org/jetbrains/compose/ui#ui-backhandler/1.12.0": {
+   "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
+   "module": "sha256-1DtfgVJ3Wya+xNgHoYc9iWT5ZfyrbKke2xOEGvUiDoY=",
+   "pom": "sha256-KfWF7zbsjP3AdtNONQ9lPfI1oI9FnuscbVVlOBRhcmg="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.9.1": {
    "module": "sha256-Md+hhs1xs1XLG+eGB//VJW3Mg8/xFaJg6k1pdJIJJYI=",
    "pom": "sha256-jKkBhNsSyAgoKenTNle2BzBOI6o2nTbfy7sQjib+DuI="
   },
-  "org/jetbrains/compose/ui#ui-desktop/1.11.1": {
-   "jar": "sha256-RC1KLw2VBURTtoGRME3KmVJn5y/Ny7wKY5l7/03N+Uk=",
-   "module": "sha256-J26MT45zVFyDgdA1SQcvu7hsO5j0fzqS5N3mO3hwGt4=",
-   "pom": "sha256-OBBx4nN56euSbGNATHbtIm+4+CEQ+PJkMANFYkzQwtQ="
+  "org/jetbrains/compose/ui#ui-desktop/1.12.0": {
+   "jar": "sha256-o0Wgci/OgK44f4s8YHd0kt9gUcCVN+UMlW94nyw0HQA=",
+   "module": "sha256-lUMDJhj5RO/lu51Prup+7TJYpGBf2y7RgLuyUzHMztA=",
+   "pom": "sha256-1FR7SK4mJ82XeL2fNE3Y6yWRiWByckp5lYn1x6J6W6M="
+  },
+  "org/jetbrains/compose/ui#ui-geometry-android/1.12.0": {
+   "module": "sha256-mqdcteQ8DaG0s2ZvlKELWpzvp2QeJqLVt6sEkwhtQH0=",
+   "pom": "sha256-D+I3eg3vZHHsLOIYMra+7AZqUFuYfIeMm4wzzqaTYdA="
+  },
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.0": {
+   "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
+   "module": "sha256-swm/AauCX1edFAZPYMF8EWnN23kX5t/4sqJt4kydH28=",
+   "pom": "sha256-BcQGn5TsS1XNIwY1YKyuNNRTsW9RIXJZ1bFS8cKm1lk="
   },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.11.1": {
-   "jar": "sha256-rW1VV1cnCKzuvxqmJsWQDo/OYfBAptXZcbGtylhpq4w=",
-   "module": "sha256-nkZ3Rd+KER895SD6pftnlFFEdTCrmbak58QnyEww0ig=",
-   "pom": "sha256-4TnWipls4mpydKoJrfPl9yGtjse0gnVzz7N6Bn8rMAs="
+  "org/jetbrains/compose/ui#ui-geometry/1.12.0": {
+   "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
+   "module": "sha256-08YOIP3otK8HWQVGSXzRV2IVK/wdGBFVuef4h4JrEZo=",
+   "pom": "sha256-sGuKaHGSSC7mh1WDB4Uj7XrGoyyEFgwjO8tsXXLXsIg="
   },
-  "org/jetbrains/compose/ui#ui-geometry/1.11.1": {
-   "jar": "sha256-+3sqZUb2gbwrjukuVlD83kKpHaBmnYG4g4VFISnj3eI=",
-   "module": "sha256-8frXRcmYYY5Tgm+iSVfYjhwKFueCs/ctNxYAA78MerQ=",
-   "pom": "sha256-uhc2rmi4+mQZMdUpkwXoPRCpzn0cZOWIbUyfou+AJEU="
+  "org/jetbrains/compose/ui#ui-geometry/1.9.1": {
+   "module": "sha256-KmiD64OLC34LSJ9kXayTRm8LRgItm1TL6E1EKw69JDQ=",
+   "pom": "sha256-bnEYtitqW2nPZexVdsC7UXEbpMxK98jNTx957qylTQA="
   },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.11.1": {
-   "jar": "sha256-x9diDHjw5kBS8fKN9UqWmzbPSRjnlltWaHWFVWk0blk=",
-   "module": "sha256-eMKnTI0R9NfIxAE9ksmqkhML4wYloE7VvyK7UkziRcM=",
-   "pom": "sha256-sbg9CWCygnJssIXQPwsmx2CvmcQ1mgeuiIqmAOwZ+8U="
+  "org/jetbrains/compose/ui#ui-graphics-android/1.12.0": {
+   "module": "sha256-Gjn42XQzHTaTxC5UDQfUdRSnl2MZlX9jo7r/j2BctV4=",
+   "pom": "sha256-OElk32DLBrGqLhu8oAg1Gj3MywJiylsoNvVJJvd/wtE="
   },
-  "org/jetbrains/compose/ui#ui-graphics/1.11.1": {
-   "jar": "sha256-txpnyyuomXi00QvmmykNVvltxuCfahAgR+8S+YFB+Kc=",
-   "module": "sha256-26V/jt8uDPbelpKYFQXGi+Tnj+7yhS7c2s/JFfs68Sc=",
-   "pom": "sha256-d6XkNSQTllS293GgVBAofQEc7sjnq3roZCcE/Up5L2o="
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.0": {
+   "jar": "sha256-WuBG8HReT0hPOaAgLlVFuP/dGTDFUKYNdvbBypU06v8=",
+   "module": "sha256-v96Ea8eY9OmrET5P55jBDUCSrilYttOm+7Yv1DRmhrE=",
+   "pom": "sha256-PTL4mL+FNFSJbwSu/QuVNoEH7tH5g+OJawYJXmYcetM="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.12.0": {
+   "jar": "sha256-xmrKI1Z3cOAnnyTpDXBXv70SgnMSExvHxmTcwQB0iNY=",
+   "module": "sha256-c7ylZZNsrGhXDTMC2v25sF1iGQnFkFjm6wctQCfbyR4=",
+   "pom": "sha256-mBjJdgYpLiI4enJsU8vfJZRsClP9aUbrwgDZLQVrF1o="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.9.1": {
    "module": "sha256-ttJkrI5cSN1PbxPZ/YGQeA8aOG5KEL2Qw7sFVlLUdAE=",
    "pom": "sha256-Fg1bjrRrnNaYMU32OM+sNDC5aC3fm1RAG3kWxjd7z6c="
   },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.11.1": {
-   "jar": "sha256-wajOseh1xvG7LmfsqHePwEAn3WGPMaafiGNoy9017uw=",
-   "module": "sha256-9scak1ko0uAWzsZveE52qtzUKhnXaKyBrXpFUXSgt1I=",
-   "pom": "sha256-hcEWmHvTA0hEYx1kLTP9goNcuZqc7J2bZ94s4wNDQNE="
+  "org/jetbrains/compose/ui#ui-text-android/1.12.0": {
+   "module": "sha256-PJnqLA+1Es3ncmCGR3Dl0DAJ5Dxrsge3NtaEKdGUu9Q=",
+   "pom": "sha256-4uhfXV7uwnyk2X01HVTkdAt1wRDOww02/9kGBR+kHT0="
+  },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.12.0": {
+   "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
+   "module": "sha256-NGbKmpnff5KTpG8Pd6HkQzofmY4uVaC+gsXF5VVJIO4=",
+   "pom": "sha256-1zVXJHV+bUtQuF5HXtxsQRM+5ALv/gLnYuZhT7gW6tI="
+  },
+  "org/jetbrains/compose/ui#ui-text/1.12.0": {
+   "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
+   "module": "sha256-iEUbAkBaT3HcxzAHyfRYG5H/J1TALHUJ/w0sduQ0Ihg=",
+   "pom": "sha256-1PkHMpz71CDcesoe2J/eln8UpyuCaQD2SWaiBdhNGTY="
   },
-  "org/jetbrains/compose/ui#ui-text/1.11.1": {
-   "jar": "sha256-XdkHaJyLQ6YQAFx/qGkYDCC2ozWhOnLM7Sw7w3di1ug=",
-   "module": "sha256-YymeOu/iaYtpeI/e/NDyz6C41ybk/Uxw0119qvexek0=",
-   "pom": "sha256-LoyJ7XELS9uTjWgqHFaY+ubFVMleMoRCAchw1mAEpNQ="
+  "org/jetbrains/compose/ui#ui-text/1.9.1": {
+   "module": "sha256-lEvw4Xg0uVarRga3jgXG90MxqSVAcnYJ0Qq1cjd6F9k=",
+   "pom": "sha256-jEFrj59tZfdBvaLWzwySOJjfJyA99Q2alHSiLNDhQig="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.11.1": {
-   "jar": "sha256-YNOpE+VQpAdiSNYhBc0Ki1xsgHzwnF3nLLr0KI3FKpA=",
-   "module": "sha256-EtH9xNyF1SIYoD3GzD4QHchll8+PW9APQvBYmUqHVXE=",
-   "pom": "sha256-tTgw2EyCDGaI3pFSDEL2l3dQ00gqJKLfOQWS86F3/9A="
+  "org/jetbrains/compose/ui#ui-tooling-preview-android/1.12.0": {
+   "module": "sha256-jqylqIZKQQnqQrwnjt8OE0J7g0t2huOcOxO1luXFe5A=",
+   "pom": "sha256-g4ZgewT6TZktlg+KVWIsoN+hW0rirmtgjoLtxc/Dm+E="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.11.1": {
-   "jar": "sha256-LUfR7+TwgJksRPI+0u2ARq3O1XqneezIIW/8cA+qXjY=",
-   "module": "sha256-eI6dM0RECTpSX6AYmyTJak3yVxX5NhV11yxzuVAyttI=",
-   "pom": "sha256-n+vWaCE0Zl/E6ucbMa3AtpZcHO6nOaBH1PoovUdi06o="
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.0": {
+   "jar": "sha256-GfUAW6on378/Q1/u1E37qck4ujhqxnU9AKZ6JwzXIjE=",
+   "module": "sha256-m2PJakk5pSgK9KmXrZed8b82lZRuOQyeSa2LVgk4aaM=",
+   "pom": "sha256-EMl3r01SOEas+5zfJB7CqqJRltG90K3VN5dQ9eGKYbo="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.11.1": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.0": {
+   "jar": "sha256-2aTqcrJIW80TSYOl/AtcoQ9sj0u3pC+dVWxoMlS/Egk=",
+   "module": "sha256-W5laAPLZQXwzQZ1dWxHK1TP8vU60wSJe9ehHI3QLRlk=",
+   "pom": "sha256-LjLWQjdPRaBPABsjQBSQ6uvTSlNhsgrdVqpH926VPLY="
+  },
+  "org/jetbrains/compose/ui#ui-uikit/1.12.0": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
-   "module": "sha256-ITx8vB7IvSEct1kZ2OIl1uZ4/hn+llLYJFL/6D1yvFI=",
-   "pom": "sha256-vCeDFBSpwqrywW6XwY4uG3U8cWBPf87lo8Ws19SUBJg="
+   "module": "sha256-aeQIzHZJcv/hk3xlVzcmU8/5vJXxAdqGKTniqvljfIE=",
+   "pom": "sha256-LkVaUzv8+s4MAKBQPEWAFg/39SIYX6SPeye7Gi3m3HQ="
+  },
+  "org/jetbrains/compose/ui#ui-unit-android/1.12.0": {
+   "module": "sha256-AdJcEJ08Zq/dnHdWG5AZYNhvISlVz3cepiodODPvCv0=",
+   "pom": "sha256-q1jxXm97YKIYRjyjF/A5flsTdB0TN/8FPqe3RReVDVw="
+  },
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.0": {
+   "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
+   "module": "sha256-9qujSD1o4uSFdFe784YByX6W3/JDSTB9u2dQSntXtkc=",
+   "pom": "sha256-wQ9jPN7fULG/ef/ohvgWuADaKWy9ipyrnLw/jkMeuuU="
+  },
+  "org/jetbrains/compose/ui#ui-unit/1.12.0": {
+   "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
+   "module": "sha256-oK82aL/9pLwNYDcll2/2PoRNXjcLCu5dblnpE7xgTSM=",
+   "pom": "sha256-Ya7sl8VU/33WCiHNsAAbBPKLHXeyrtW1We4ufGJpXxw="
+  },
+  "org/jetbrains/compose/ui#ui-unit/1.9.1": {
+   "module": "sha256-FlmolCDFHiAbVIr/NelCYi1hhV88cs8ee+5clIiBBT8=",
+   "pom": "sha256-hjFuu4wXKvHU9vTIzTJfoP5s1ojiWkm4hYw+lfiaXeA="
+  },
+  "org/jetbrains/compose/ui#ui-util-android/1.12.0": {
+   "module": "sha256-L8vR3XJkhMF++auXTmU93aTTBuc5FZWqkmxIfmmjf28=",
+   "pom": "sha256-hAop6rur6hyAn+6F4Sn+4wOuzWMrPPzXd+QQOMfhjJ4="
+  },
+  "org/jetbrains/compose/ui#ui-util-desktop/1.12.0": {
+   "jar": "sha256-u4HpdIybyt6uuZurZH4hRC5i4lOjpJeiE8aOBAyys4U=",
+   "module": "sha256-fJezf6ZGc+Z926WEV7pt94UcHIJ6uIxOtZv9QOjqdjg=",
+   "pom": "sha256-+o3KnB6XWnz6rkseXAeeYLdCblK60h07SW1nreJA2GY="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.11.1": {
-   "jar": "sha256-nJGGiwvZZ9ZPcm7cMZyJXjWYcaRO9+ddxp/wytRqwNo=",
-   "module": "sha256-mmIUrNREcxfb9da5Xj7DopDK15Gca8W7p/n2ETT/LzY=",
-   "pom": "sha256-QWbnNxm2rjaMRwE8mTjZ032FOOmST2YhsxRj92gg83s="
+  "org/jetbrains/compose/ui#ui-util/1.12.0": {
+   "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
+   "module": "sha256-yCpm8gXLksPjvUTp5TLwxU6G7J61xOUle5FklXIYJLo=",
+   "pom": "sha256-/4VTcqjWfQvb8Rsjqq6t66zdgNjfCgceea2Z5iyCluM="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.11.1": {
-   "jar": "sha256-aoewfvoRvawJxaZZ9oLMjDc+DiwntHkWUwtzC0g9Jc4=",
-   "module": "sha256-zR8anUPkHHrlt9gVAEbd4BPjxlayx62fol4c3gI2gLg=",
-   "pom": "sha256-4CbxFkMTGn+jwtZzTgP4JX4+NS6eHxJpxDUh80EwiWs="
+  "org/jetbrains/compose/ui#ui-util/1.9.1": {
+   "module": "sha256-gDfPzZEt7zCRG0ZBHuKNE1WmRX4FER1DVND+wzOq/Hc=",
+   "pom": "sha256-klJCPEXmq6j3BO3hbdC/CB4HemYXELrephPtNyks1bg="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.11.1": {
-   "jar": "sha256-c9BJMKkfuaIETywZjsbj8dphaWzLWaKI0f8KFbqwju0=",
-   "module": "sha256-Y/eRvdSFrp2hu+mhKs192NlJRUi3rSxih7OCfgh99yM=",
-   "pom": "sha256-x1kLUwQm1IyRQ+KYivDfHuWzWuIPm5kjrILdiJw4L8w="
+  "org/jetbrains/compose/ui#ui/1.12.0": {
+   "jar": "sha256-5XDWOGt6xOqxs4Bb0LdPgk5Ar3WwDn62RFMFnFcHhgo=",
+   "module": "sha256-4SY8Ztrr2rlHntzFqgsT4bv1t7EeREyIE1z3eImHmd0=",
+   "pom": "sha256-04muUHpKblpkqqJ0HU7uoU7BV6YoBoFz5EvS3NZLgQY="
   },
-  "org/jetbrains/compose/ui#ui-util/1.11.1": {
-   "jar": "sha256-zb1LEe9BZ7FIOHnExuxS0VLBtQfwyBdBuD+UNACoOvU=",
-   "module": "sha256-j488kSfdGBmN9aMoBH7vbum/UU9aMNo9MD8D52ryrQg=",
-   "pom": "sha256-adivGuv/w0tIRdaGyLuam1IJwDhhDFDDeBO6Az5dJhg="
+  "org/jetbrains/compose/ui/ui-android/1.12.0/ui-android-1.12.0": {
+   "aar": "sha256-irrkFr6Ntb9YYbdwWh4bsDNppF0lPw5U1CFbnoCsftg="
   },
-  "org/jetbrains/compose/ui#ui/1.11.1": {
-   "jar": "sha256-Plv/lbmorLcTPvj87ENDgvcHDRyLWsPc5soSyAKlJRY=",
-   "module": "sha256-jOjNcE6cjIFg87/k3Ks2hqSNJUzQTMoyBHDn6HKifdI=",
-   "pom": "sha256-XcGk1dMXvlIA7gRZYzaxb75Jl8MDNPwhzxvfn0xDETw="
+  "org/jetbrains/compose/ui/ui-backhandler-android/1.12.0/ui-backhandler-android-1.12.0": {
+   "aar": "sha256-ZjqKIHI3mj3kRl19C/XsbQ0+CuHyGpFOA38clrVTZ0o="
   },
-  "org/jetbrains/compose/ui/ui-backhandler-android-debug/1.9.1/ui-backhandler-android-debug-1.9.1": {
-   "aar": "sha256-27zWOMnruel/YfK/EwQI5Wxs5dAB3F9ecIRc4JNXySk="
+  "org/jetbrains/compose/ui/ui-geometry-android/1.12.0/ui-geometry-android-1.12.0": {
+   "aar": "sha256-Dvpq+Nn/nI0okw3qvp7emETOLYzqtVLZ4jfKCEEuQSA="
   },
-  "org/jetbrains/compose/ui/ui-backhandler-android/1.9.1/ui-backhandler-android-1.9.1": {
-   "aar": "sha256-j4830Osz9Zdgi8IPh1AhsdgNtvg1wTjNfO+Qk8etTCQ="
+  "org/jetbrains/compose/ui/ui-graphics-android/1.12.0/ui-graphics-android-1.12.0": {
+   "aar": "sha256-dV7fB0/CpFWtfDUwgEj7dt4XNqYgw31/6MPeFIbnSr4="
   },
-  "org/jetbrains/kotlin#abi-tools-api/2.3.20": {
-   "jar": "sha256-U2hfV4OwSQaDiY11Wrrk1Bi26DugYTSFiv3ctZRYmek=",
-   "pom": "sha256-qIbJ/X8rlmlFf+wCHxnc8V8EY+DbS9rVOuGBJTZsxvk="
+  "org/jetbrains/compose/ui/ui-text-android/1.12.0/ui-text-android-1.12.0": {
+   "aar": "sha256-BuylwmP6wPfUA+jA08LrHWg3I81nGQHVg/FnW9GZN+U="
   },
-  "org/jetbrains/kotlin#abi-tools/2.3.20": {
-   "jar": "sha256-R9fBgRPZhYUGWrUky6HEcLTDaTB2l8qdHIEOULk9C9E=",
-   "pom": "sha256-Pi8inRHuIgaFPTAL/l0R3dzpYFqJ5cmvrwa3Ij0Zh1c="
+  "org/jetbrains/compose/ui/ui-tooling-preview-android/1.12.0/ui-tooling-preview-android-1.12.0": {
+   "aar": "sha256-NddSRJn0EQJJ8h8U5RrtfKw2O7qWQBA5WJtMlPIIkWw="
+  },
+  "org/jetbrains/compose/ui/ui-unit-android/1.12.0/ui-unit-android-1.12.0": {
+   "aar": "sha256-NHip0IGP3n3kG4RRJSHUuLVTbkCr7zNMEFsHyQP4ZsM="
+  },
+  "org/jetbrains/compose/ui/ui-util-android/1.12.0/ui-util-android-1.12.0": {
+   "aar": "sha256-dtNZuHTY8M1PAXF8vv58s8wx6galDcptTZpTaOOkLHs="
   },
   "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.10": {
    "module": "sha256-ex+asAI2BHlhjuCapscAWgKCw55wXlYSUPNYaoKDcpY=",
@@ -3575,9 +3619,9 @@
    "jar": "sha256-8Gn4ePD840pbgRFk67PAaiDRWxBhFZPSnVtLDoVeAt8=",
    "pom": "sha256-ZZ8aK6OUEelqP6gt/U6z4XuEXDLH2/BU7ivg3XJzQhI="
   },
-  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.3.20": {
-   "jar": "sha256-EjVTkgnMVtLi7G+XeYaHiHK3Cgh4H2Sv/0Ubwfe9VrE=",
-   "pom": "sha256-m9zHQ84iL4oxnuYJe2Cq7unmvqe1vzKXYVp1tLpsFDM="
+  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.4.0": {
+   "jar": "sha256-GtjotVczK1Sywax4e5QsRJVw7t59R/YUTQtgAo8zPZY=",
+   "pom": "sha256-r2lMJWNafZCl6XpVIssz33AV/GySgfU2OW5qv3Nqlro="
   },
   "org/jetbrains/kotlin#kotlin-bom/2.4.10": {
    "pom": "sha256-O6/jfBQqdSfxEHgjrWQ66y84kz2yBZR7n/IdXdMSjow="
@@ -3586,10 +3630,6 @@
    "jar": "sha256-uidItn+3sk7hQB7s/uMutn3QVchaWaV0IYj3lUd6Ecw=",
    "pom": "sha256-AcwyrTsRJ0REk50GQky/Q6PiB+h3aD0chRGWyhkIisE="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.3.20": {
-   "jar": "sha256-IvGrIjhUuUkJn2slnO9UHVtYo2Q9+aScRXfGPEFuhDs=",
-   "pom": "sha256-G14LLDaQXcL1XgpLeBKuY+MSXe/PaG0sD0kPg7c9nV4="
-  },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.0": {
    "jar": "sha256-ZpFzNUl/mrdaNsNLPZC60ryNwlbDSyQT7NDJRn/PWX0=",
    "pom": "sha256-lob6jxaGeyq6LlwOTPxKCu7PWf5t5Bn4n3vYOP3ejnQ="
@@ -3598,18 +3638,18 @@
    "jar": "sha256-OVPSg+dxDJkGcuQDqH3zk9lyapvz4XIZTrtcM+Bi/LA=",
    "pom": "sha256-eCQqlED5JADq89+NIQitcG9mmlMSWEWn0x0998TeRDk="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.3.20": {
-   "jar": "sha256-RMMHtO3UysUflgqBNBEtZkyTB2cAzaXoZulNmkKWNA4=",
-   "pom": "sha256-rpC+JesEdhCNlo6+Mqjd9SXhQIhYj6BUc9sSgVoPG3Q="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.20": {
+   "jar": "sha256-R6Yi3OcjGxkWM0tpoAvBCUrfZXfmSS+fBrPZwkUP5Fk=",
+   "pom": "sha256-6M2f/X0IhroaF5XL9KNKBmgfGEqlDyVobv/u+zwfVvU="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.0": {
+   "jar": "sha256-H+c5emCyMKgv/cotWWFd3nrFcgzsCJIgSpgY8w6AwWw=",
+   "pom": "sha256-QskIndnJV55MErLOe1oT9GednpOcfEaa5LC1AymyfdQ="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.10": {
    "jar": "sha256-zcxQ2AFvQlDn3GGCLyjyJ7qam30/nrVQPDFesSGI2VI=",
    "pom": "sha256-oIGnlvgormRLWZUPByzQC9ZKx08SsS6DA5najeLk+jQ="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.3.20": {
-   "jar": "sha256-VOztYw8oEkzP4uRk5srMKB5SiopQqJclchVUyWk1SP4=",
-   "pom": "sha256-5zeMZYHvXw4stA46TOxR0rlj5iVkWpK2fqCVJa+XxMM="
-  },
   "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.0": {
    "jar": "sha256-UWi4ZpRfasH/y21MiM9YJJcklGnC5KTq/AvNNbWiZKk=",
    "pom": "sha256-hW1ZOVSJJ26T7bQ5DJk5feg+INJ1csUjjFbtIeQ0M9o="
@@ -3618,9 +3658,9 @@
    "jar": "sha256-eByVoo8FPe0tGDuBi9rpjbPW0V68BVXOz2SAD+oAOzs=",
    "pom": "sha256-rabst8tUTvL87nPiUsMfgMjjQsO9tRu5mZ/lf+wEH9I="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.3.20": {
-   "jar": "sha256-loG8IWSovZ9t30wIXPSoNrktJ1BmZ9c7q59thVM2yRA=",
-   "pom": "sha256-gswavl5j0/5nV+eXKE8F25r9fq3D6D0ROcOlW2TUstU="
+  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.20": {
+   "jar": "sha256-J30qzI99vvNk3KM/d3uc7q9f2APwdlLCvaFOFV+DB28=",
+   "pom": "sha256-ivUu+ohu7UXFTVaLaS4zm3Ddx8dovumrnC0vlu2LsOE="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.0": {
    "jar": "sha256-B2wKf4TTA/HjkHdEEMhni4tYT6o/ZCQ1+T0uToHavnw=",
@@ -3630,9 +3670,9 @@
    "jar": "sha256-SjL2NSLvRyavve4Xg/BWmEmavHpeyt46bK+j5AdFYu4=",
    "pom": "sha256-8bQxw3cX8NRyzQU9yB2JMgTLWSgPgDXWNvU0vHxdjbQ="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.3.20": {
-   "jar": "sha256-l2+YnQtfXYDo6KitS3PaC/wn/dllufo4Nisr557MEzc=",
-   "pom": "sha256-DDWu7jcvB1FOvtN7lAe44RgdFCd1UTnlzudxnKBf5+g="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.20": {
+   "jar": "sha256-aPtvJmpmRjobo925m5bl6yAqsZpcpOO1ba1e7GJkHH0=",
+   "pom": "sha256-ehOrLYGKXekq+iMASqm67ZlnG7SFU7cJjPkg+nhcM1E="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.0": {
    "jar": "sha256-wrJejByT7EFrpDJ/XjHq7A8MiEckG5NT4pS4253OVk8=",
@@ -3642,9 +3682,9 @@
    "jar": "sha256-kwljii7gPmvenvS3REBVqUuEq5BlY2ddcf+a7LZNqRM=",
    "pom": "sha256-w6209m+/qoQ8AZtALSx+XwiA0ylWvY3YQCKUYXclEQI="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.3.20": {
-   "jar": "sha256-wGnzCkA75wyBUviqnyXsy6GI7q1UJjrgKvFEIUN6Igg=",
-   "pom": "sha256-jYTqDt1gs4vOpWLeUXgVKiZxqaAFPWcPkxRSs9sBMig="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.20": {
+   "jar": "sha256-z5cWFDBoP7mvltxqcBf/rh/oc3uA0S7uEfL+Pnb43tg=",
+   "pom": "sha256-Jp2YzExoZwwR5K60BOHHxvMbeCMhkI1yaLolzSNtWbI="
   },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.0": {
    "jar": "sha256-rZYIFSdA6S2Uoni0/yyoLEv1/47yGSIOPAeutVRjjO4=",
@@ -3654,14 +3694,14 @@
    "jar": "sha256-noadZlBFcoUvQhvLFiXA1WTCs8jOy/bNX+9+fzPgAT4=",
    "pom": "sha256-GAc4diyJQcTjDXF0qSBxlVvYaVhzMteF5hORFnyCvFo="
   },
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.20": {
+   "jar": "sha256-zEZ8W2Pap0Qda/ty89VZ1og2zmHNv5/I4eOnbsSIPS4=",
+   "pom": "sha256-RWaUYoCXH+jWeZDug0gK9IDoRlkPMlpAlR9iZX4mpAo="
+  },
   "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.4.10": {
    "jar": "sha256-B+3/lsYZbFNUyqJ1t0hhZ5TMiIOvAuOA0JHSIfAr3IA=",
    "pom": "sha256-3LrrzWOOrqKt4Uzq81Xy0YN1cKA4sNZdMtf44+Z6co4="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.3.20": {
-   "jar": "sha256-xxp8G+j7/wTgr0XJ7oy3ph2JU7ymuL8iWlcZxyWpC0Q=",
-   "pom": "sha256-nnyLgHJBF/cqrOZfa+SNg224/Dl1OtlR8ruQhi1+cIA="
-  },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.4.0": {
    "jar": "sha256-9Ubws2mcSYTzIN0DCA3gXK1hBkIIuo833w0/j0p/0Uo=",
    "pom": "sha256-FDeTYnOC2QXtqT4VKijJk/YyP8S3SDcKRce63JmRShM="
@@ -3670,9 +3710,9 @@
    "jar": "sha256-o9GlhU/ZJ2beHKN/8AOoItPaIDmQIAg4TdH3N189XPk=",
    "pom": "sha256-9t6eOg6JrdjgQ/p2hm2aL/EPuHljsTljd7uwDCKf3m4="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.3.20": {
-   "jar": "sha256-iHC6uEC4CHyWxN3AYIi0rt9RMcQIrzZ0MGME8flq8/Q=",
-   "pom": "sha256-YVQOWzoywLEZYkSWZZJMbNdVTqmu4IVb2OT1t/YQoKs="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.20": {
+   "jar": "sha256-iVMnVvwlj73hd88WVDg/FRJ8BI0XUlFBySLpqglp2Zc=",
+   "pom": "sha256-N8/2auNMkk8Pc4EG7rcjTnrOiA8ZneM2Lpk/SYcCWtw="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.0": {
    "jar": "sha256-ODCTr14HhDW2AEPRm/qD62GRvg9NE6KPscig86sk/mY=",
@@ -3682,6 +3722,10 @@
    "jar": "sha256-VH2Wmi6rYC/gvf2fyxtWOlxtMAmdM1E5TWQn66gohGc=",
    "pom": "sha256-RO0aSQpLZGMT/AvCaDiXoerE2Ma1fAgl0+gfp8o3bTU="
   },
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.20": {
+   "jar": "sha256-7vcs+PF+bZjTPlt8fhyrMaHPX8NAhN1eVj57Hz71NDU=",
+   "pom": "sha256-ymMc58fMKo7LR9NGK0KQBMHNNIhDez9znjXq/qIDO/s="
+  },
   "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.10": {
    "jar": "sha256-FcO5jxjIdLmsW+JWXzcks+r2xs9X3HhNc1FqIqnkcM8=",
    "pom": "sha256-RPxaCnEckt8W8A01ddDyxKJk9Dqy9YjkVbPGBDEk/VM="
@@ -3713,17 +3757,13 @@
    "module": "sha256-SOtHVihNHX6iRjnSKGHxX/DLaFoVMxpsajZ0/0S68Ck=",
    "pom": "sha256-cz/M2gOuNHc+e1yF0OJ4yJffKDNwBZyzmCX3wDgeSbY="
   },
-  "org/jetbrains/kotlin#kotlin-klib-abi-reader/2.3.20": {
-   "jar": "sha256-XAo6pyBAjdL2PnYIdd0/Z9t+0Ws/AAKA4IgcYHDOT2M=",
-   "pom": "sha256-ui+7W5OjnlGraeWCJPGNdxYqDrYDkIbl9lVne8O3xno="
-  },
   "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.10": {
    "jar": "sha256-lxu5aLSvEJMrzBjzOVch7kjMFmWXtQkmcxru/zNAhto=",
    "pom": "sha256-E5s86NZVgH62ikV5jwQyl2CyEGZpqzMtKsEIhD11iyk="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.3.20": {
-   "jar": "sha256-4FeWYwUcbaKyPZX8LDpBKnYnnbg6eQHuhqfjrPbnHjQ=",
-   "pom": "sha256-shhlfghlbEa018djdux6BOoGAJpGLTpkcBFvr92OPss="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.0": {
+   "jar": "sha256-IQr85Hku1iu16oPeVXm2HGnlkgGvd0ayFigHadLc9+E=",
+   "pom": "sha256-8QNCSOvGtOV2ND94zeelUDg7joYYZJIf0yOPcBiCSEo="
   },
   "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.10": {
    "jar": "sha256-xeVDQS+Boy/0YRqIbhg5n6WvoVx34+8v3A+qOXrYq84=",
@@ -3753,9 +3793,9 @@
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
    "pom": "sha256-V5BVJCdKAK4CiqzMJyg/a8WSWpNKBGwcxdBsjuTW1ak="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/1.8.21": {
-   "jar": "sha256-imzVo88JKs7idM4sRE3Dbu/bYxV5hZ3U2FezMJpSnJE=",
-   "pom": "sha256-OdeNszIizbsythjHxSI9RFfMGXQoVtEWqFCQ5KlvYjo="
+  "org/jetbrains/kotlin#kotlin-reflect/2.0.10": {
+   "jar": "sha256-d/9bCll7ppfJdVbWYfaJkaAZynHUDEnozLaZH0+T4wg=",
+   "pom": "sha256-NmbNQR+B744nZL2XHhzx5bdiKmDINTATu1TJdZJV910="
   },
   "org/jetbrains/kotlin#kotlin-reflect/2.2.10": {
    "jar": "sha256-xI20+M0b/Wf3LVklUGX7Qb/aQ8opQtrE2d64l6oSa6Q=",
@@ -3765,17 +3805,13 @@
    "jar": "sha256-cU30voGVRf9N4fNqohg+DeqUtMjN98op6ciZGbrzY2I=",
    "pom": "sha256-89F2jvL7UxBIPb6R4w6fo2x7Pi/e5pRaCLujEBQtKcE="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/2.3.20": {
-   "jar": "sha256-40b6PD/0RR9fcHoxKIf9TIVV2kjMFfqdsrqTwz+J+BM=",
-   "pom": "sha256-iwC9L+srtVON85aVQXTZ3cDsVA00ElhjA1ObHpZVwzM="
+  "org/jetbrains/kotlin#kotlin-reflect/2.4.0": {
+   "jar": "sha256-8NjokIYk60R4uxMen4hzZmgNLiOXQRleVI+lyQaWO5A=",
+   "pom": "sha256-nhge5PIdScXIVQw8/KcZnBdZCo3z0eopPjlnmOTxCEI="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/2.3.20": {
-   "jar": "sha256-hvch6zOswK/QbdZoDnenZLY0qb2LEbc77yv8CQnxiUA=",
-   "pom": "sha256-Vg23nSOjmud5dqVmkZRw3sQazHeqUa6qVlzAKbkXGqw="
-  },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.3.20": {
-   "jar": "sha256-b8232m5lz4zEPlqrq5S9zEiCXnkzaG+KG/aU64j44A4=",
-   "pom": "sha256-ZgmWdnA6CB/ZrEMTlmWIPlwUUCC2QHWd4FOdiRb/JH8="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/2.4.0": {
+   "jar": "sha256-5zynv+ocCWCt1eKSVgZv7KmoGhM0z69lrA1bUXcLj+I=",
+   "pom": "sha256-eiUSGTv9uuCZaNpLNgxsH2b+t+HJbJjed0BZGu14zyU="
   },
   "org/jetbrains/kotlin#kotlin-script-runtime/2.4.0": {
    "jar": "sha256-GW6Oy/Y9r0d+NOZ8L4ce4jKue/izd0Mth20bv50nPeM=",
@@ -3785,33 +3821,37 @@
    "jar": "sha256-9KWzDC/fvjhrCXEBt5idvuo3Q8BjlhNmZHhOCOFcaJk=",
    "pom": "sha256-7c8OLNcJZGxOWUW+DwpJIKDz9BfzKHVnRqKdkrI7FZM="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.3.20": {
-   "jar": "sha256-tMI52HsjvhgvBb9Xz16B+V1wv370qYnrmLczicbryJ8=",
-   "pom": "sha256-h+/vFa4RjxNDUmPrEJcAZGD7qDlph340uKcvDjPIOsk="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.20": {
+   "jar": "sha256-/FoZ33i+RF2E6DUuDQEJimqBgTJKpQxve/hQM46B4bQ=",
+   "pom": "sha256-3Q44RrYabWQTAJWMxS5Gk817R70dYmUF84Oy+dI63g4="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.0": {
+   "jar": "sha256-WQLlzQEE+aO9ZaoDZ5xYmNHOs2zgFlGkij22BruXraM=",
+   "pom": "sha256-lIWwejKPhi8/IMTaDlTP8Yp7PiqED+ZBUKcpFKRI8K0="
   },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.4.10": {
    "jar": "sha256-1TmZgs2/WZT386cxr6z7xcIbeX2X/9cyi2LOpnAQMHY=",
    "pom": "sha256-GFY2qRwY8J+K+H+H6heIwtVfcqaIAhCgNlpaakTWGDM="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.3.20": {
-   "jar": "sha256-vVX49hvUHOxSllbC1HeEvLpawmDpT0FWwnLDFJZu71k=",
-   "pom": "sha256-1l8YaBd9zkuKkv+93bVrFzH5+66IyOcw7XvLcAy7soo="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.0": {
+   "jar": "sha256-x9GvvtwPtONnMW96tTXZFisUFDs9L7amJLQx4UK3DH4=",
+   "pom": "sha256-rjJ1rZkr2HX5TRoZ8Q5PZVOs4VUKdH2vCt1BzGul4uw="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.10": {
    "jar": "sha256-FWxo/4FiUcnSl8kNd+fo5RPqrVlCd87lCjb67dvoiTU=",
    "pom": "sha256-B9mROoMxfCjKdwS+DBCaFCmidiNuQ76LmPh9vU0Cr60="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.3.20": {
-   "jar": "sha256-gG/WOzvOxea17rGghD1qsJTVV4aoRl5HSiQ5KVocCiU=",
-   "pom": "sha256-xKkTo4XzTjKlbyBd8XoI3U4RfDBsV+XkfcXUlSPw6+E="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.0": {
+   "jar": "sha256-Y++p3+7Fp+vSOfZD26FCVI4YLBQlsDnrl6obA/yVUd4=",
+   "pom": "sha256-xzoOxukmkt4CzLZGkce33KMAi0LGsXxW4oGVTVb19FM="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.10": {
    "jar": "sha256-Hc/FSV2MdJZvy705JAqcD4qza7T6rS6l/8AAxdd4UXE=",
    "pom": "sha256-qAtGPcTj3ldVXE4bbnNljUCsIVsniPTBk/VskbNJTKk="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.3.20": {
-   "jar": "sha256-cEfOA1P0kSXDx0Z5LU92wyZde3L+YmlLfuwHW7oCUow=",
-   "pom": "sha256-B8Ba4tHs4K4e1mAQ7TGNnN3LNYcEbGM8GGvRTM8EYdU="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.0": {
+   "jar": "sha256-cmOOLEPvCgiYGGMBd4CxMyEhk/uwv9D181okMhdkEF8=",
+   "pom": "sha256-CvgZ/+OPTFTEDCiEfA1lNZkuubTEPx9MkZ5MBUCmh9o="
   },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.10": {
    "jar": "sha256-C3UYIZ2mm0J+Cz+EDxPigNueYag5x9P/CU3kYw3byfU=",
@@ -3828,26 +3868,14 @@
   "org/jetbrains/kotlin#kotlin-serialization/2.4.10/gradle813": {
    "jar": "sha256-4OaeExlPOkj+csXh0MGHTQbWmjtLmmHwqSubufRQAVc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/1.8.21": {
-   "jar": "sha256-akTJ7MnXdU2elD+x41iMdNSj8Xhb5RB09J1sVyNoKnM=",
-   "pom": "sha256-4ZpVd8vOqJcolw21MzyCZMjGmuci7recv0HV8LDJrmU="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.0": {
-   "jar": "sha256-KDJ0IEvXwCB4nsRvj45yr0JE1/VQszkqV+XKAGrXqiw=",
-   "pom": "sha256-NmDTanD+s6vknxG5BjPkHTYnNXbwcbDhCdqbOg3wgqU="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.2.10": {
-   "module": "sha256-M2r7UShSAosdpdXQem+4M8+aeX7kszUZaU0xL2gyJ8k=",
-   "pom": "sha256-4ZmwT3NvDHM07V3rc3iZIzRCs2I4pZMQeQsha2k0wGc="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.24": {
+   "module": "sha256-6Y6oxE+zaCDQG7iwAxaOI6IhtAHLQyVtcjo/C3fWFsI=",
+   "pom": "sha256-XZfiDNWGLoR6aYF1uTno3Fxr11vtmZ1vPU6ghIESFsA="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.10": {
    "module": "sha256-Xa9+3NbWMF0LASG+WXqdUElrq/0pkL32sI/XACWpTdE=",
    "pom": "sha256-AG6dbnsq+nfK5w4W2Ak1yeaqv1r/WUOClXrgcV8tNoc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.20": {
-   "jar": "sha256-rx7EDDuVGv3MDCoBc8e4F2PFKBwtW6+/CoVEokxdzAw=",
-   "pom": "sha256-NiLRBleM3cwKnsIPjOgV9/Sf9UL2QCKNIUH8r4BhawY="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.21": {
    "jar": "sha256-M9FI2w4R3r0NkGd9KCQrztkH+cd3MAAP1ZeGcIkDnYY=",
    "pom": "sha256-m7EH1dXjkwvFl38AekPNILfSTZGxweUo6m7g8kjxTTY="
@@ -3860,10 +3888,6 @@
    "jar": "sha256-56j+fKzzucg49rP8sm391B+ERVGjumf9P5WaDZ1cC+8=",
    "pom": "sha256-kk1NXVO8CbyNA8JiMZ3QG3/YdtQfTP4wlvWFxC/2qkg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.20": {
-   "jar": "sha256-45i2eXdiJxi/GP+ZtznH2doGDzP7RYouJSAyIcFq8BA=",
-   "pom": "sha256-OkYiFKM26ZVod2lTGx43sMgdjhDJlJzV6nrh14A6AjI="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
    "jar": "sha256-PbdSowB08G7mxXmEqm8n2kT00rvH9UQmUfaYjxyyt9c=",
    "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
@@ -3876,14 +3900,6 @@
    "jar": "sha256-CDRrf0z7pAwRORYcnzC2gZn0Jc7PO2PeZ4OAY/NKBcc=",
    "pom": "sha256-O0/XwE1zlcr+fh4d7oSSYb/gPGjQVFlBjLNWBXUM2ic="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.8.21": {
-   "jar": "sha256-BCoc0ayXbNz+XrY/HY4LC4kskkjhWmnIz7pJXVRupSo=",
-   "pom": "sha256-/gzZ4yGT5FMzP9Kx9XfmYvtavGkHECu5Z4F7wTEoD9c="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.9.0": {
-   "jar": "sha256-Na7/vi21qkRgcs7lD87ki3+p4vxRyjfAzH19C8OdlS4=",
-   "pom": "sha256-N3UiY/Ysw+MlCFbiiO5Kc9QQLXJqd2JwNPlIBsjBCso="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.1.21": {
    "jar": "sha256-JjvcZ54fYgEtt7CReWJ5ttcc829Hl6mP8azgWDXyAcg=",
    "module": "sha256-DTc1BD1ot6WvtE0n3mX4Cp0rIIRicJwu27SP1bOVrYo=",
@@ -3917,6 +3933,11 @@
   "org/jetbrains/kotlin#kotlin-stdlib/2.4.10/all": {
    "jar": "sha256-0OSdYm1Dxmd8nduTluiLSK/uSyG0CCsPtx2JSy+gbA8="
   },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.20": {
+   "jar": "sha256-IibeRj0wnUpVAKSBMgs96lFaaYHcrh3vUx+8FYiE4l8=",
+   "module": "sha256-r7KAUqxsPWBcD2YYFuplPgc+sDloL+01v6bNxwTAkRw=",
+   "pom": "sha256-vWmzgtuo4reuOEY3XrLxOJAX65CJhydwUa5OOs7IyTg="
+  },
   "org/jetbrains/kotlin#kotlin-test-junit/2.4.10": {
    "jar": "sha256-GXy3pC/3c+sMdv10fyWd0VWJeQNk0VWf8tOOCY1QZAE=",
    "module": "sha256-RoI0PpsHXgra8Yn8E1PoXIXcxyGvsc7IwBtC85aNuII=",
@@ -3930,14 +3951,18 @@
   "org/jetbrains/kotlin#kotlin-test/2.4.10/all": {
    "jar": "sha256-V2DVLudpZBnA/Z9zrrs4Z7yGLMpxbtkgtHCyd2fLx4Q="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.3.20": {
-   "jar": "sha256-NnFCeBKZvA+RIMHe7A5ik0oa+ep/AaqpxaU1TcXY19k=",
-   "pom": "sha256-R+Ou/SS1vmLYB7bLzXnFW4P5S1XP4Y79xuM84RvxkOQ="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.0": {
+   "jar": "sha256-WeowU3LjordBd2Tc/s9kUGag2bF5KrQK/RXBzIU1tYo=",
+   "pom": "sha256-eYTfzTtLw3UYauCe/rtIEviW26AFbQ3NbjbIM5aHCRs="
   },
   "org/jetbrains/kotlin#kotlin-tooling-core/2.4.10": {
    "jar": "sha256-WeowU3LjordBd2Tc/s9kUGag2bF5KrQK/RXBzIU1tYo=",
    "pom": "sha256-WQJIMoqGPY8ADvBjrA7otEg/UtPiL6UcokPOf2p4x1w="
   },
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.20": {
+   "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
+   "pom": "sha256-Kd157SvB5k9r/VzPDBM2xrbBHuKmngxYXj+tL0W1Ml0="
+  },
   "org/jetbrains/kotlin#kotlin-util-io/2.4.10": {
    "jar": "sha256-Bqmg+JiEwcGoa6qWJgI42Sf7AnB3ume7XSlYr2/Xdtc=",
    "pom": "sha256-PJykPr/4Q2bn/yh0K3R1VTYZxfD4rMLXqXmm9LQ3yBo="
@@ -3953,6 +3978,13 @@
   "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.4.10": {
    "pom": "sha256-IC7H9YxuI/vsopOD6jPOyaToVHgm5wrIeAA3THh7P4A="
   },
+  "org/jetbrains/kotlin/kotlin-build-tools-impl/maven-metadata": {
+   "xml": {
+    "groupId": "org.jetbrains.kotlin",
+    "lastUpdated": "20260907091024",
+    "release": "2.4.20"
+   }
+  },
   "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.4.10": {
    "pom": "sha256-gjDYT7eB0WFCSJtYWWymc1mJOdooe1Vs9gEq7Qq4EsY="
   },
@@ -3965,20 +3997,11 @@
   "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.10": {
    "pom": "sha256-PuZ5adgb3vNw+DHx1T7Z9jjR/q0DL8ZAX98Bg8pR2vU="
   },
-  "org/jetbrains/kotlinx#atomicfu-jvm/0.22.0": {
-   "jar": "sha256-LaBzcn86teVYTnTBLhFRnJCK4t+vausl3tQrZoIpeII=",
-   "module": "sha256-NQcPkjzmn4fG+Q5TBXIOJwRAm2miN0SSrEW+cAde5Jo=",
-   "pom": "sha256-CSM9N5NaKWh4/H6+92ECEmT64oBb+SZCAyi3y5DWelY="
-  },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.28.0": {
    "jar": "sha256-OVduxGuDQS/3opCdJMzLupBADpH5qmeyUDCbwIcuz1I=",
    "module": "sha256-NLYjr5wlyn8uUkBvEElcRub0EINdegWMYLo2kj1oljU=",
    "pom": "sha256-3X+tXV1LIcqdsHiHULCZe6HbaILe2G5SEvXIP8UfrOw="
   },
-  "org/jetbrains/kotlinx#atomicfu/0.22.0": {
-   "module": "sha256-XIdu9+HuB90wchxDtG6tjtojzisiJg5w+TPL4AToBgc=",
-   "pom": "sha256-lsP4fQNiioMRHD35NOgD134Q1hNCD3vE0wBZg4bI7zc="
-  },
   "org/jetbrains/kotlinx#atomicfu/0.23.1": {
    "jar": "sha256-fbhmDr5LkbtHjts2FsTjpQulnAfcpRfR4ShMA/6GrFc=",
    "module": "sha256-Pokf5ja1UQgZIQD884saObzRwlM+I8Ri/AdkTur8sg8=",
@@ -4003,25 +4026,29 @@
    "module": "sha256-kpgCjz11BHs+QSdFl9iK4gLFmoyHmJJHadEgOkdXjsM=",
    "pom": "sha256-Lu9uDGgGK7h1lWYaHGeajJ/4JJy/qA4lF394vNcXqAo="
   },
-  "org/jetbrains/kotlinx#kotlinx-collections-immutable-jvm/0.5.1": {
-   "jar": "sha256-1eS7JdbpD3RxZis1ACWeJHUjpBDmqCDcxAANOGsMJIw=",
-   "module": "sha256-KHZ5Cs3XoHxXy5htiv1qItadT8nBPLnyUGfeqUC/+P4=",
-   "pom": "sha256-lu/eMQRvsSU4uIj2qUE4v4qbDyic93iZ4DULibXZ8sU="
+  "org/jetbrains/kotlinx#kotlinx-collections-immutable-jvm/0.5.2": {
+   "jar": "sha256-bX+E1URkT6hXu6gykoIM2x4NrkCPpB0tztkD0pAoZGM=",
+   "module": "sha256-GbI+vftb7vYT4RFca+0SyZh/3lV4xS+/SgeI3o6alNQ=",
+   "pom": "sha256-iTJpbRmjX9qnwHQLF1UUnk5L+blpcGbAiS1T4kgfPP4="
   },
   "org/jetbrains/kotlinx#kotlinx-collections-immutable/0.4.0": {
    "module": "sha256-hcc5iv+JMuodhuYKsl/IsngaVsbrZIVfz/TcZaG3d6U=",
    "pom": "sha256-NPZcN43q2J+3yi0Sr4Pdg0A8uoXI7bOlxrxa1R/+90k="
   },
-  "org/jetbrains/kotlinx#kotlinx-collections-immutable/0.5.1": {
-   "jar": "sha256-jvyTtkSus1OWR8wwHuu8+HdEEHyKYPSfa6+IJirIhf0=",
-   "module": "sha256-4x6Nhhqi7m28YVyQsPn8pXRTKIg039FnxNlrGaM4phU=",
-   "pom": "sha256-Mam3N5agFwFvYFLT34iK9n1VoVdTuDGd0b+Wt3zTBmU="
+  "org/jetbrains/kotlinx#kotlinx-collections-immutable/0.5.2": {
+   "jar": "sha256-xc+I/hDhEeWrK00CcCfbQWb7FvmEN9S6Vq+L+a+G02Q=",
+   "module": "sha256-xinMbVeh30fywmGELWc1Tb38nUbO3X/XXqOzMqD6nrY=",
+   "pom": "sha256-KndMqsHiSPlY1ueC25EGh7GTHMcjDgxGXeLkjmvc9zY="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.11.0": {
    "jar": "sha256-wssgbScBfH0b9f8Xl4c5dUPRN0jbq7DXI34VheCykEQ=",
    "module": "sha256-e30d3fGIgX3qrXOOkuEfqlq9+TfIcSDN8DYQJWatS+M=",
    "pom": "sha256-IkVnQg0+DtX+9A94n97UXf1RsWIxnijXfTyajexIIbg="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.5.0": {
+   "module": "sha256-0aJ1eve+TxlBdp8i4DqIE2F1dNYc9scDBXd+tZSolTE=",
+   "pom": "sha256-RfbcW0x89GJyVXjCl9ejXJt6oIpGKEhXzK/pjqu8BvE="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.6.4": {
    "module": "sha256-aFFlWeb4SmIbl4PNiSpkYwzNeHWENYjds/BQFCXjPxU=",
    "pom": "sha256-SffjJHTWQ5bs4sAU29wiBNZlz6j9c+aaahs/qxOBmLc="
@@ -4031,35 +4058,31 @@
    "module": "sha256-ffHgTXfwzEEYkNmZqUSbDjvNTxWaRsMGCxECBMpgfUM=",
    "pom": "sha256-voYCDNW5O4poykMYWgSbmwuqNF/Rvh/aoBT9rvktbnw="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.10.2": {
+   "pom": "sha256-+vDGU45T3cBJmmNmTY52PCFlgLLhjnIsy98bQxpq/iY="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.11.0": {
    "pom": "sha256-9lhgvOWKK/rfBf3FFtODM0IfDjh/74fiREnAOUyA0lQ="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
    "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.7.3": {
-   "pom": "sha256-Tl0ZAOY3nvP1lw0EqPMFKa3IL4WejMEHwhzoFJ72ZsQ="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.9.0": {
    "pom": "sha256-vqVRHpAB8sWTq1CA3xMbIZq14ghcxZec5YPqzUlG/Xg="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.10.2": {
+   "jar": "sha256-XKF1s43zMf1kFVs1zYyuElH6nuNpcJs21C4KKIzM4/0=",
+   "module": "sha256-6eSnS02/4PXr7tiNSfNUbD7DCJQZsg5SUEAxNcLGTFM=",
+   "pom": "sha256-ZY9Xa5bIMuc4JAatsZfWTY4ul94Q6W36NwDez6KmDe8="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.11.0": {
    "jar": "sha256-0ddaoB3/u00cUg5n5MTn9fYXRxjny0YyQSUD8vDmBPo=",
    "module": "sha256-WyVWU61rHyHgxGEIYF8SnjqlbtlBSEnMn1tDZEFRdSg=",
    "pom": "sha256-3VS5eqP6uR/CT13ykWwivpQpoznS9Ft/8JIzL2wZ3Dk="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.6.4": {
-   "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
-   "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
-  },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.7.3": {
-   "jar": "sha256-GrOsw48+c1XE+dHsYhB6RvpzyJnzBw0FXl1Dc9/mfhI=",
-   "module": "sha256-NNbumbdqwGK1FVW0pwvhg0n+VWbaeaGQYU8XHIC2U44=",
-   "pom": "sha256-dThYdT3su7I5c0PiuHHwYvaXgS6UIuQcnuRqZrk+7jA="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
    "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
@@ -4075,14 +4098,6 @@
    "module": "sha256-Hhl4XTRyi3Ul16d/8y6tRUfVHMekXUrETU3mCBabDA0=",
    "pom": "sha256-QbbnjBsNEbyZ3nlTkN+eTs5k3BE/SC1uMI8bekIcHTA="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.6.4": {
-   "module": "sha256-pu7UoYNViOfIT817BHX86aezREyHDrx5e4i6ZMz0V2s=",
-   "pom": "sha256-E2tO24ekfhUlHwhC8xifoxl560q1Gs+0I5tL+NFtRYg="
-  },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.7.3": {
-   "module": "sha256-f7FiOWWU7CjhtqRBG0V5SadnD14SAZF2d04f1rlHG78=",
-   "pom": "sha256-7W6wOYcXA14p8cHWCk4927iYWPPbnge1etdZ03Ta6Ck="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.8.0": {
    "module": "sha256-FE7s1TZd4+MNe0YibAWAUeOZVbXBieMfpMfP+5nWILo=",
    "pom": "sha256-yglaS/iLR0+trOgzLBCXC3nLgBu/XfBHo5Ov4Ql28yE="
@@ -4176,6 +4191,9 @@
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.7.3": {
    "pom": "sha256-QiakkcW1nOkJ9ztlqpiUQZHI3Kw4JWN8a+EGnmtYmkY="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.8.1": {
+   "pom": "sha256-APNVWudiSFHGfbEsMIvJziauMnzw1yR2akAeW6AGCMc="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.9.0": {
    "pom": "sha256-bX/zZcDvHNN2+1SxoWyAoh7Vj+tGwz80ULbPIuKxNT0="
   },
@@ -4189,6 +4207,11 @@
    "module": "sha256-c7tMAnk/h8Ke9kvqS6AlgHb01Mlj/NpjPRJI7yS0tO8=",
    "pom": "sha256-c09fdJII3QvvPZjKpZTPkiKv3w/uW2hDNHqP5k4kBCc="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.8.1": {
+   "jar": "sha256-NWW21NeJv3BoPEVWaUQof8HY3HXCPZi9h9AQWcx28rM=",
+   "module": "sha256-++GdWIrX1fZGZmaCA0/0Tglo0iBx/mzPn5ngPHpe+lc=",
+   "pom": "sha256-RGZV6NQ4KL+7OHzp0VGpNxowkrSLkJ6AYGtT/FiXnig="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-core/1.11.0": {
    "jar": "sha256-Xw0W3F0IA7c+FLupBFUHVl0vp7AYbQ3DgkqUA6Bx0Hs=",
    "module": "sha256-TgEUBvLCKFpam6jDtkcawWj26Cr4KxqTtxoHMdJwNk4=",
@@ -4199,6 +4222,10 @@
    "module": "sha256-OdCabgLfKzJVhECmTGKPnGBfroxPYJAyF5gzTIIXfmQ=",
    "pom": "sha256-MdERd2ua93fKFnED8tYfvuqjLa5t1mNZBrdtgni6VzA="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.8.1": {
+   "module": "sha256-eL3oMFSUrxs445ZrUleskINAFkk/i60hm4iGx/vbJdU=",
+   "pom": "sha256-Rz8Ko+Sheqt4YNykkNxC6rthJPHSlT5qmVoIcX5QxxQ="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.11.0": {
    "jar": "sha256-u/MAVSJCasS6Ks1tw49H6loydO6CuTK4hBg1x+rdq3Q=",
    "module": "sha256-093oGAZbawtfOhC491ivJ5bgqcdceZ1TRCWz2W4hi2Y=",
@@ -4226,6 +4253,11 @@
    "module": "sha256-D/cOITHypldYIvdhHAXig8SuCBczA/QQSUy0Eom9PvY=",
    "pom": "sha256-0zRdKAgXvgfpwnrNYHPUleF73/VxxHADTglmQgeGp90="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.8.1": {
+   "jar": "sha256-h2nlZHVX43AJGcMtUI9cXa1TxdgjTNEIRjVPvP8UqiQ=",
+   "module": "sha256-uZHLSTQAwdlgut+oYhcVjGN+XsqIgbIM0BJbtOz8+DE=",
+   "pom": "sha256-1mXWtB/gWPZmpvOGrS5JzBAe+P0u7+/vy8ER6R7oJDY="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-json/1.11.0": {
    "jar": "sha256-V3iMNxB/VfqYDvNsFX5w7O9XMVinYng7/TDtSCRBnoA=",
    "module": "sha256-kxa2Th0N4KjHQTS0YJFtz20Z5ieUG0xO62PgfpBxEa8=",
@@ -4236,6 +4268,10 @@
    "module": "sha256-HPAiijWIcx1rrzvLvbCKMiUB9wQg1Q4pKrUB5V2Mz08=",
    "pom": "sha256-BaiftqSvoKHUB51YgsrTSaF/4IqYv5a30A0GplUh3H0="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.8.1": {
+   "module": "sha256-f33wBUM932BPUqq9avsh65YJMZfLS90Hk8SEydPEtnU=",
+   "pom": "sha256-x3AMmcg94CtGVBo9fktps4h0m3wPV9zrRU0UPyzYens="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-protobuf/1.7.3": {
    "jar": "sha256-dMdtR+VdhmvBjZ7Yia45y859sLd95acgENqx8kR5NXc=",
    "module": "sha256-Mes2Fe5po0XkuEjgxBiDLAvNX8hGCk3gZsGG9Ss3oRA=",
@@ -4249,30 +4285,30 @@
    "jar": "sha256-fjcoTjO1swTuYXTcqpLblJslfMTImRyoZefa9RE9gnk=",
    "pom": "sha256-M7lsUL7ccqirVffzfSN8X+MwugWvMRZHeKGpgP1N3E8="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.144.6": {
-   "jar": "sha256-PtFr43PMu6f73Kms13R/8u09RBdkrAcKogaCyEdkpnE=",
-   "pom": "sha256-QnxTZkt/qBWscS6xKF/ZNrz2mxJE2vs0gqxm3+iSJhU="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.150.1": {
+   "jar": "sha256-kgwcsDOr+3kgL59FX7hkkb7F5FwVbxhsASWxD86X4JM=",
+   "pom": "sha256-2t5MaGRtWefa0ITlIK/ISAW4VnYUaFHETqyi/JzEj6g="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.144.6": {
-   "jar": "sha256-rsN7ROjav03mIAaBRnaWVXSL45cb+GhhTl7GskCyrDU=",
-   "pom": "sha256-lL7LBJrdupIyi+3lgPP1V4sa0NAypqXWzGr/pj2Ko1Q="
+  "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.150.1": {
+   "jar": "sha256-vRht1r+HNutpvhkBB+Gzq3vSRSrpF/qqUW71EyF6XzM=",
+   "pom": "sha256-Mky/dYNxdEwRx1CH94W1AAQyNJYE3aNOfAUlXfzBRGk="
   },
   "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.9.22.2": {
    "pom": "sha256-sqCj8EKIL9aGPFpynw1S3TpVTWpxCYfW8PNVifDY3oY="
   },
-  "org/jetbrains/skiko#skiko-awt/0.144.6": {
-   "jar": "sha256-V0IBIu0B/vBc20lBV2yY6mIlxSXzc4DCFqPARrK1Up0=",
-   "module": "sha256-+HxTqxf2SfK4U8c7UkTsyUMSimXTCRczRV5j3HXt1Gw=",
-   "pom": "sha256-hYumSDgVeq/Oe0lvNq3HPyLLjfk4W4Rw3G6UYp7Ckos="
+  "org/jetbrains/skiko#skiko-awt/0.150.1": {
+   "jar": "sha256-u2EK2ihQnr7jpiPARpr/NmVon77HPRGAVfPb9aNyEfU=",
+   "module": "sha256-+AH6sle53AvXLZyc8JwwXYwm5ugD4GL9gL6k0jO/jFI=",
+   "pom": "sha256-+md/vcKkkSlXhWtcrugtdGHkZPkv3mZMzpxgkdyj37Y="
   },
-  "org/jetbrains/skiko#skiko/0.144.6": {
-   "jar": "sha256-JwF75Q+DlQyJgm9TM/FkMYqcEfyA+CXTbyRL3cKTRvE=",
-   "module": "sha256-WERq+5TVVDcMFmDrn7aM1G0X3jlfrSyClHcXvU8H0q0=",
-   "pom": "sha256-VMhrNiyMumSLoJ0bRgaqgamX1hK+dnMVKeqMWkA4xzE="
+  "org/jetbrains/skiko#skiko/0.150.1": {
+   "jar": "sha256-f1EAu0qsmf9LiW3fWlnoxzz+TA+DxZUXYqCPhIVlqKg=",
+   "module": "sha256-CxLkSe9Uyod3Gj7Q6EQvuvYp0mScYWReYafvaY8AHNY=",
+   "pom": "sha256-eJoOVzN71/xJ7dIqcxGSQIwIGvW9BIeFYQs13jpOFiw="
   },
-  "org/jsoup#jsoup/1.23.1": {
-   "jar": "sha256-ixXiso7rHgqIqbfatNwMI1JEkcVpWXhd6iL3hGiXtmg=",
-   "pom": "sha256-EPq6Um1mdgzzpXF2Y2l2zHiGWTXpT63b8WN/PM5kwhs="
+  "org/jsoup#jsoup/1.23.2": {
+   "jar": "sha256-6djIVoVmgEJ/CW0VbwKkFCiZhckwmY/LUZzlvjm0IAM=",
+   "pom": "sha256-P/KL6v1ITpw0XgdJ1pfSqjHyms5UtdTaToN15tj+GAI="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -4287,13 +4323,32 @@
    "module": "sha256-hkd6vPSQ1soFmqmXPLEI0ipQb0nRpVabsyzGy/Q8LM4=",
    "pom": "sha256-Sj/8Sk7c/sLLXWGZInBqlAcWF5hXGTn4VN/ac+ThfMg="
   },
+  "org/junit#junit-bom/5.12.2": {
+   "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
+   "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
+  },
+  "org/junit#junit-bom/5.13.3": {
+   "module": "sha256-XchNdO+YHQI8Y56wy8Sx+e+JEDQofOGxAe/7vA8VNLQ=",
+   "pom": "sha256-47k+m7iHGWnPEcDo/xD1B4QdsYhcoQV44pCEb2YP1o4="
+  },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
-  "org/junit#junit-bom/5.9.2": {
-   "module": "sha256-qxN7pajjLJsGa/kSahx23VYUtyS6XAsCVJdyten0zx8=",
-   "pom": "sha256-LtB9ZYRRMfUzaoZHbJpAVrWdC1i5gVqzZ5uw82819wU="
+  "org/junit/platform#junit-platform-commons/1.13.3": {
+   "jar": "sha256-As1mpV33UKEj2Pdh5lA+RVrBCP8bNl1EbodLo7xWyok=",
+   "module": "sha256-MmJyJpoK1TOz9tUlhMcPa8E0XRZ2xgxkO1IgGOXOvdM=",
+   "pom": "sha256-8DzdBrvQUhqlwlI20iAup4caOmajwFcDQFNORENpyXI="
+  },
+  "org/junit/platform#junit-platform-engine/1.13.3": {
+   "jar": "sha256-SQoqNyvSSR0KmzxgUx2E8TgbGh18oJ7rO/5542b46to=",
+   "module": "sha256-OQuYuO1TJ5k4x+T4L7+sLksnkKs7OPKjjRG+oj6GrG4=",
+   "pom": "sha256-zsTGtvETYww1W8+Yk3ltgCokl4v0ABt4XFKOWeFmZ8s="
+  },
+  "org/junit/platform#junit-platform-launcher/1.13.3": {
+   "jar": "sha256-rWJM6tV+q7CBE9e2GqGfkWrHJaTujH+zJeIgd2KwyH8=",
+   "module": "sha256-BZrZXmcB3PToGp9ki1uhBWU5TDy5r5bFfG2vcpE+KN0=",
+   "pom": "sha256-o1I7XgaHhSfkRj0Z7S3JtHo4pC1d7dTCfLIu8lxcOm0="
   },
   "org/jvnet/staxex#stax-ex/1.8.1": {
    "jar": "sha256-IFIlSQVunlCqNe8LRFouR6U9Br4LCpRn1wTiSD/7BJo=",
@@ -4309,6 +4364,11 @@
    "module": "sha256-lJqFU1NY2cIKTBWgKFvZIoN4QNTM9auIpr6jtEudN0c=",
    "pom": "sha256-wJhAvuRccLCuOdQ96D3buVi/7bYoFrF5qubHXpT6XVc="
   },
+  "org/opentest4j#opentest4j/1.3.0": {
+   "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
+   "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
+   "pom": "sha256-m/fP/EEPPoNywlIleN+cpW2dQ72TfjCUhwbCMqlDs1U="
+  },
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
@@ -4368,25 +4428,43 @@
   "org/tensorflow#tensorflow-lite-metadata/0.2.0": {
    "jar": "sha256-6fGLikHwF+kDPLDthciiuiMHKSzf4l6uNlkj56MdKnA=",
    "pom": "sha256-D+MTJug7diLLzZx11GeykfAf/jzG4+dmUawFocHHo2A="
+  },
+  "org/unifiedpush/android#connector/3.3.5": {
+   "module": "sha256-nlZpin0wgCy29Fra7EFxoZ3TgnodAi7rVnKCMVRW43s=",
+   "pom": "sha256-vVwp7nHNqEGs8ayGfU5dwoF9aDHOLMIbPVKNTlqpA9c="
+  },
+  "org/unifiedpush/android#embedded-fcm-distributor/3.1.0": {
+   "module": "sha256-SxHXenWjgn7ztPEo6GXDWQkSs3kWO8rjSB9I7pP4fTw=",
+   "pom": "sha256-Xo33aYRnUFDd+SG7/G247cPc3HRQECBxH6gtTqCV+AM="
+  },
+  "org/unifiedpush/android/connector/3.3.5/connector-3.3.5": {
+   "aar": "sha256-+gF836u9ya8CHh+Mjv8sgJjnAdeixZmTfc4LTs8ekps="
+  },
+  "org/unifiedpush/android/embedded-fcm-distributor/3.1.0/embedded-fcm-distributor-3.1.0": {
+   "aar": "sha256-oucw4zxUpdWRQaxmV7aWk3XJHif2Sukpn6sideRwcpE="
+  },
+  "org/xerial#sqlite-jdbc/3.50.3.0": {
+   "jar": "sha256-o/U6KqFa6UJannk7vpyOUoj+vrS2XvXBpOgNTCBFzwg=",
+   "pom": "sha256-Z5fXaAoU/+FbCb4l177Koo6CvF2LXZ3rRlsDj5UBTsg="
   }
  },
  "https://www.jitpack.io/com/github/beeper": {
-  "matrix-messageformat-compose#messageformat-android/fca1dc79c84cf65195624c35f926acbff852ba81": {
-   "module": "sha256-2h0fEFBI/0yShj2i/SvxfAW+p3b9GnhKz3hXVmYJDJM=",
-   "pom": "sha256-TcJlqpdFwquXWoB5HjvA80o5eDb+ivqHPAbZSxTeQBo="
+  "matrix-messageformat-compose#messageformat-android/da7f5358377a851148a90a9a3b70943ff9f6886d": {
+   "module": "sha256-tu3vWbp+ylBMcokCXU/CGA6HbGXYWvCFa8uEdOREd5Q=",
+   "pom": "sha256-Dk7fIy6lsMw68cFCMIfytkFCqvOSoHTb7Zj9KQCtQHE="
   },
-  "matrix-messageformat-compose#messageformat-jvm/fca1dc79c84cf65195624c35f926acbff852ba81": {
-   "jar": "sha256-tzdWF3XBtVgbue8iXvfBuaCUAG02+wyGd5Cozi0wUD8=",
-   "module": "sha256-EqWpZ4NWR3387aQrdotH9MfAvED8EbJRLcSGAFnGcd0=",
-   "pom": "sha256-Gjkl0+hcCWCilJbzsRk42xGQ1gE1MpssAtVs+u6ychk="
+  "matrix-messageformat-compose#messageformat-jvm/da7f5358377a851148a90a9a3b70943ff9f6886d": {
+   "jar": "sha256-z4ymUJz+fOLgC0aoaFecqMFWZKxelkSIETxkU8PJIqI=",
+   "module": "sha256-JXw3fjhC5wmZiUvcP5vwSIrzjivQm0A7hO/ftkMd9Ns=",
+   "pom": "sha256-PtpDDdAMg5gUx+FmHnBCNEjioNE9D4Pnxyo/id4/WcY="
   },
-  "matrix-messageformat-compose#messageformat/fca1dc79c84cf65195624c35f926acbff852ba81": {
+  "matrix-messageformat-compose#messageformat/da7f5358377a851148a90a9a3b70943ff9f6886d": {
    "jar": "sha256-swtSuuU+MpS8OiDuKQqxIvX8j/5M1+maux3D93XE8j0=",
-   "module": "sha256-fY/1I6Y81Wmnkdm59H0d97gGbeVX837IYk15Q2CdCw0=",
-   "pom": "sha256-AEJ5ThzgcUGnErtIAkZt6z3U3GpeqNTom17N03cTsTM="
+   "module": "sha256-kIg65ZcrJFiV2i0d36THUI6rQUGBb7I9NEJvaDa3H1U=",
+   "pom": "sha256-uj7nQDYjhx6tBc84r0SaXayNQT1CtUse7IsXCs/IWeo="
   },
-  "matrix-messageformat-compose/messageformat-android/fca1dc79c84cf65195624c35f926acbff852ba81/messageformat-android-fca1dc79c84cf65195624c35f926acbff852ba81": {
-   "aar": "sha256-5Bfih3jmzDjKqr8PTBLgi2TN8o+dacnSTIgUKhRLHZA="
+  "matrix-messageformat-compose/messageformat-android/da7f5358377a851148a90a9a3b70943ff9f6886d/messageformat-android-da7f5358377a851148a90a9a3b70943ff9f6886d": {
+   "aar": "sha256-2S9j7WmjHETa0HlYeIHfEI5mMOrvRc65xomXmLRO0Xc="
   }
  }
 }
diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
index ad068c400d8f..150738c3366e 100644
--- a/pkgs/by-name/sc/schildi-revenge/package.nix
+++ b/pkgs/by-name/sc/schildi-revenge/package.nix
@@ -14,20 +14,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schildi-revenge";
-  version = "26.08.08-1";
+  version = "26.09.12";
 
   src = fetchFromGitHub {
     owner = "SchildiChat";
     repo = "schildi-revenge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SbDdC910EdQy4HEwovuHjTzK4zEbzeI1w6pEQ1EQAGI=";
+    hash = "sha256-8bI2cysknSHohBJky17rHPV+BO3bsTM1rjbTIRRmUQQ=";
     fetchSubmodules = true;
   };
 
   cargoRoot = "matrix-rust-sdk";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src cargoRoot;
-    hash = "sha256-P0NcsKNmLHlfZ8tMjkfOChLrJ7l5tc9xy6FtZqyL1As=";
+    hash = "sha256-cR+0Y13VJgevuwz7LlhQuLuRx50FYycj0dUnrOCgAbk=";
   };
 
   nativeBuildInputs = [
@@ -40,9 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   #broken entry unused entry in Cargo.toml, can probably be removed with next update
   postUnpack = ''
-      substituteInPlace ./source/matrix-rust-sdk/Cargo.toml --replace-fail \
-      "ruma = { git = \"https://github.com/matrix-org/ruma\", rev = \"2a1d714314f6f711d5bca755c73cf2ce3053c3d1\" }" \
-    ""
+    substituteInPlace ./source/matrix-rust-sdk/Cargo.toml --replace-fail \
+      "ruma = { git = \"https://github.com/matrix-org/ruma\", rev = \"bf21677a8fcba04fd01e341809eb5991908441a2\" }" \
+      ""
   '';
 
   gradleBuildTask = "createReleaseDistributable";
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   gradleUpdateScript = ''
     runHook preBuild
 
-    gradle composeApp:dependencies composeApp:checkRuntime --write-verification-metadata sha256
+    gradle composeApp:dependencies composeApp:checkRuntime composeApp:kspCommonMainKotlinMetadata --write-verification-metadata sha256
     ##### Fallback
     ## If the update script starts missing dependencies after an update this should still work.
     ## Unfortunately it also unnecessarily builds the entire rust crate
