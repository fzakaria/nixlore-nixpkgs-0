From: "xeni" <xeni@koeln.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schildi-revenge: 26.09.12 -> 26.10.01
Date: Sat, 03 Oct 2026 19:36:58 +0000
Message-ID: <569938.patch.cb6a27e60578@nixpkgs.nixlore.dev>
In-Reply-To: <569938@nixpkgs.nixlore.dev>
References: <569938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569938/commits/cb6a27e605781c9c713f18a2e7532f462d150068
X-GitHub-Login: Gernomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schildi-revenge/deps.json   | 1963 ++++++++++++-------
 pkgs/by-name/sc/schildi-revenge/package.nix |   23 +-
 2 files changed, 1257 insertions(+), 729 deletions(-)

diff --git a/pkgs/by-name/sc/schildi-revenge/deps.json b/pkgs/by-name/sc/schildi-revenge/deps.json
index bd0d1f1553e6..c6ccbdc0d12e 100644
--- a/pkgs/by-name/sc/schildi-revenge/deps.json
+++ b/pkgs/by-name/sc/schildi-revenge/deps.json
@@ -149,14 +149,26 @@
    "module": "sha256-Fj6IovkHYJTq1WN5txYLkM/ZX9eu4vAaM0y3Su48a34=",
    "pom": "sha256-vfi/rJLCQa35lfSOd7P70OcYHnna046v8UUDl4XhcC4="
   },
+  "androidx/compose/animation#animation-android/1.12.1": {
+   "module": "sha256-3XCQ5B2GT21cNnjMNLIxesRZqhqjpZszMPONcISJODk=",
+   "pom": "sha256-8tJd2j/yEv612yc3rBiC4msZ8YER7oGSPQbHlHr3xrY="
+  },
   "androidx/compose/animation#animation-core-android/1.12.0": {
    "module": "sha256-zJ4X4/cDqRQ5MXHEMMBiLQGyOiWs8wDEqG12grfcG+4=",
    "pom": "sha256-JjQZn5P0fTonPWjpCjOanohkBGuXbLH4hSTY5ndvgJ4="
   },
+  "androidx/compose/animation#animation-core-android/1.12.1": {
+   "module": "sha256-xu46dL0ZihqmpUSVxGQH329WBFQ8geHzsSqYMOtKNyM=",
+   "pom": "sha256-qgj0Gyrtiq7bEd41P2GYoWvD+PwZzA7PQ2k29g9T0Ho="
+  },
   "androidx/compose/animation#animation-core/1.12.0": {
    "module": "sha256-GgeSSL0RMQ0VfJbuMT56b1IMkLoP4GJbRcBZTABO7/g=",
    "pom": "sha256-ZtVsJ/NoEcnG5KTQmeaBUgSreHiTeXFBIdQF3q19OY0="
   },
+  "androidx/compose/animation#animation-core/1.12.1": {
+   "module": "sha256-SkG6YTlQrpqy0A/xU2dvz6XwyPnewpYvN3eJbppr+k4=",
+   "pom": "sha256-FC0oxPjoQAwfdKbaisoozADDKi26uka97/nmcFQ719g="
+  },
   "androidx/compose/animation#animation-core/1.2.1": {
    "module": "sha256-kIOsU60WL0Fn7PuJVGmUNQT0zWpiTmEpNqUgkUTFtr8=",
    "pom": "sha256-U0E/flcvFBCTCCbWOgJ8cyiM5MEmlZHrxQOla6Fj91s="
@@ -173,24 +185,46 @@
    "module": "sha256-hwhI9k4DmjoVvJyf7i5K40CllpbOgDanQ3yxAbT1v24=",
    "pom": "sha256-vyd2TuCvCPcfZDqBoZAgfbNMGgK9l7tpI+Ux0641gAw="
   },
+  "androidx/compose/animation#animation/1.12.1": {
+   "module": "sha256-aqPm9m+axPQ0lg57+g1AQ3RnTkMAIkYcA+RHd5B1raY=",
+   "pom": "sha256-wSSQv4WWxyj4dRtZK/bvju+ytDTf/rBSZqzXKQR1FL0="
+  },
   "androidx/compose/animation/animation-android/1.12.0/animation-android-1.12.0": {
    "aar": "sha256-W+JPnUKDKkHk5bZfR3osuyZPZcaFM8GvszOpQsuP8TI="
   },
+  "androidx/compose/animation/animation-android/1.12.1/animation-android-1.12.1": {
+   "aar": "sha256-SmGcqGm5ck6c9hJ+rVPY+33YYBqTHEAGsVyvW7O/Gfg="
+  },
   "androidx/compose/animation/animation-core-android/1.12.0/animation-core-android-1.12.0": {
    "aar": "sha256-A/JskOZe3XSmzTg2HuMSUz1JDKSZGlyDh0Wr2oR5j3U="
   },
+  "androidx/compose/animation/animation-core-android/1.12.1/animation-core-android-1.12.1": {
+   "aar": "sha256-KeJpWbLFZFxTpCqoMCVwv4zDZEdV1sqXvxAo0IpmW5c="
+  },
   "androidx/compose/foundation#foundation-android/1.12.0": {
    "module": "sha256-CtKGq1FZngOOO6i4/rVGf5KW15AyubL//SqVxsuhvso=",
    "pom": "sha256-v48ljwZX7qIkpmPcRj9Dym98YYlzQvsHBmqYwSHhQdo="
   },
+  "androidx/compose/foundation#foundation-android/1.12.1": {
+   "module": "sha256-kyb+CLekmpINXLNA5wqNqCWcPmARieoHJCgjypZfHYg=",
+   "pom": "sha256-lBUmP0eMK2kk6rcSxCeriHxtR/uBBQqi7+IQSd868yU="
+  },
   "androidx/compose/foundation#foundation-layout-android/1.12.0": {
    "module": "sha256-oXxTCGDQeQqBXr3e5cUL2TTR3PJhEEnAecTUqvdrYkM=",
    "pom": "sha256-MIMbVTtX1VDbtIrtfKGtgRqB13lNfFro/d7GR8IQOlw="
   },
+  "androidx/compose/foundation#foundation-layout-android/1.12.1": {
+   "module": "sha256-U5auOXihWhORvXAMSkTTPLO/agISFacAG9Td/iHztmA=",
+   "pom": "sha256-hXLFFBWU7Coru6LEOiJfPDRqXeGabPgniOaw9MLK4rg="
+  },
   "androidx/compose/foundation#foundation-layout/1.12.0": {
    "module": "sha256-rMDFERofDPuqfh54Xtcc0uQHbjBNsosuTIWQCkvhI6Q=",
    "pom": "sha256-KJQJsCnxykGWp2p6nNqgPDWib1yzKl8A3bBH6P740zw="
   },
+  "androidx/compose/foundation#foundation-layout/1.12.1": {
+   "module": "sha256-Fbi465JzYPC84ZpydU+SuKsdBmgLAQ9BQkS9SEpyuMk=",
+   "pom": "sha256-wQeuQtwOBKQmaT26mE5mibELGzu44C88muSwZhExK5A="
+  },
   "androidx/compose/foundation#foundation-layout/1.8.1": {
    "module": "sha256-wkbH9NweLaFjvSy5kMqnqcECAstH0YmTZaFCm0qMmIw=",
    "pom": "sha256-FGa4s3L2KRVLULaIWL5Wf9jfXG+0+n0ioVM7+F3ZRl0="
@@ -199,15 +233,25 @@
    "module": "sha256-Y/FWRxsfk+gXQ3llBkrYgUxa/grnKEm9hDnw6HwoXJ0=",
    "pom": "sha256-ETtmC8LyvayY4OhLcAOB0QcTQ5sOZwkj1a9jCeSPHyk="
   },
+  "androidx/compose/foundation#foundation/1.12.1": {
+   "module": "sha256-Kgjd5mX5MpXRqxjsm3UpgpnY8kP+LEDkuxbreyitbgg=",
+   "pom": "sha256-A4b1DCe8L2KUnIGjxeNvC3RJ5ogDeFYp6kkDvRlk66M="
+  },
   "androidx/compose/foundation/foundation-android/1.12.0/foundation-android-1.12.0": {
    "aar": "sha256-ZXwFRl7dro/3oeVaSmFbwm2pASg0pE4eQoLe61Sujqc="
   },
+  "androidx/compose/foundation/foundation-android/1.12.1/foundation-android-1.12.1": {
+   "aar": "sha256-REdJ6ntaVj5TBQS5A1yH5H7Q+2K597oA6Qr4qoHmv7g="
+  },
   "androidx/compose/foundation/foundation-layout-android/1.12.0/foundation-layout-android-1.12.0": {
    "aar": "sha256-zDJuqule/jXW5yCuAfbppqRWSJx+WGi0sJcZ+2N5GGQ="
   },
-  "androidx/compose/material#material-android/1.12.0": {
-   "module": "sha256-r6MHeeSGbHQC0wWq8rb8gurK009ed1FevmQvpFOrL2s=",
-   "pom": "sha256-dPhh1HZt7qNn0L2G19L91eg43fB2oeu/jV0g0T8jGf4="
+  "androidx/compose/foundation/foundation-layout-android/1.12.1/foundation-layout-android-1.12.1": {
+   "aar": "sha256-J0NwqIYh4AFBfnbC2GL/rWHryMotnxUce2DdAtZevlE="
+  },
+  "androidx/compose/material#material-android/1.12.1": {
+   "module": "sha256-3k9CyE4lmpdXbUOB0zgxKcAKn9e/4X5fopwNGtJ4vzo=",
+   "pom": "sha256-Ymcvqd8cJGwrHd5evRlAj+e3S9NUSA3LTcQKDXyJ11Y="
   },
   "androidx/compose/material#material-icons-core-android/1.7.6": {
    "module": "sha256-eietGojQmSEqfhomiis0BXeFUrAtAgvl8Gprn2o+yUI=",
@@ -235,24 +279,24 @@
    "module": "sha256-7NczNuE23rRe267g3qEPelSQHh54FcS9FicJeXmJN4M=",
    "pom": "sha256-rFSvA/qAXWNsC/pFi+Fqw1mL+7NtvsGA9loGGFA/o70="
   },
-  "androidx/compose/material#material-ripple-android/1.12.0": {
-   "module": "sha256-blDn/OgAgAxJTHR0nsQWc2DJD7zGKmXaqKW2FrawUzw=",
-   "pom": "sha256-500DFJ0Lmlug/sntuyPjaG2KUi2LPnad6ePdCu1C/Gg="
+  "androidx/compose/material#material-ripple-android/1.12.1": {
+   "module": "sha256-fPvcUK8pClGG6YWVptOO04AM8D4pmNtFnwcSiiTzX2U=",
+   "pom": "sha256-lb9tJ+ugPGagWOmMr3Zu0w2oVW156z27EQRJp+sllXs="
   },
-  "androidx/compose/material#material-ripple/1.12.0": {
-   "module": "sha256-3bpe5m7x6ZLqTHyQktBqf+b84qBlAp3c6prwlxjYwAA=",
-   "pom": "sha256-nQdYM7Sg29WFARBDf70isu6P2Hgz/FT12cZVhFqYMQs="
+  "androidx/compose/material#material-ripple/1.12.1": {
+   "module": "sha256-xduc0iJegB22/ZYHpTrk169vwXIL8j5Hm9aQJINc2gk=",
+   "pom": "sha256-mUcIDB4nQUcNbDv+TNbfKEhFh93/drxSnkCaPvRrBvk="
   },
   "androidx/compose/material#material-ripple/1.8.1": {
    "module": "sha256-RovmUvajmmzF8GUtVyfcFDshk5PuONZsjug2hZ50cRc=",
    "pom": "sha256-lgWjaSYRn6BrVqA4UtV7x/tSAnI3y/CSjoUAq/t46PA="
   },
-  "androidx/compose/material#material/1.12.0": {
-   "module": "sha256-WeyJemONAfo195290xWdw9cxjIiu5WiHtcA4QXbRcTc=",
-   "pom": "sha256-+wHjONFm6iuIZhp92qNf13dUfoolWmSPbWRYZbLTACU="
+  "androidx/compose/material#material/1.12.1": {
+   "module": "sha256-Z1jY0aUDJHzkUlkcaul9tyJCh2PWrK1/5mubZbM6fpo=",
+   "pom": "sha256-IM289X8Dh2mEBQCTgNIexfpqVTWN0P511BAcWHxuexY="
   },
-  "androidx/compose/material/material-android/1.12.0/material-android-1.12.0": {
-   "aar": "sha256-5CPz4UI1e+IM5xf3oiLN7OChRwwvgEPT4d3CrEbt0B8="
+  "androidx/compose/material/material-android/1.12.1/material-android-1.12.1": {
+   "aar": "sha256-2H06N8Sm0NTPYjlids2VohJjLcXfVVZ86lNwP/vEgss="
   },
   "androidx/compose/material/material-icons-core-android/1.7.6/material-icons-core-android-1.7.6": {
    "aar": "sha256-SNGCBRI2sd/sgpszv00/0G0DwodtUyII4/dJAVnWXEY="
@@ -260,8 +304,8 @@
   "androidx/compose/material/material-icons-extended-android/1.7.6/material-icons-extended-android-1.7.6": {
    "aar": "sha256-B+l+UvNdeJ70ddnGh+XKRsxU+aDUr44dypKsJfshRQw="
   },
-  "androidx/compose/material/material-ripple-android/1.12.0/material-ripple-android-1.12.0": {
-   "aar": "sha256-FMh9ZUyvMe7JvbYta+qUWzyvIZpgt9SVXmH1FSbgSgo="
+  "androidx/compose/material/material-ripple-android/1.12.1/material-ripple-android-1.12.1": {
+   "aar": "sha256-eV2HQhZYde6WODymT/TNi8Erg++wkY9oRy58L51YJt8="
   },
   "androidx/compose/material3#material3-android/1.4.0": {
    "module": "sha256-/M1qjQ0z/PfDJ3vEPrRSxzgD7GIFl8gdvEp54pCnGpc=",
@@ -278,6 +322,10 @@
    "module": "sha256-P3ZQ7YLSy8Rs+hsvPLp5lVwLjUrlelGCQPY+12Rc3Do=",
    "pom": "sha256-LQN2IRIJrlODkre+vReg59dqsBM9xlCN4J8spM1uRQI="
   },
+  "androidx/compose/runtime#runtime-android/1.12.1": {
+   "module": "sha256-9JQDNffGOFmnSSCcANN3ihi+l9KgO9Z/czJTEkyyg48=",
+   "pom": "sha256-KYQM8ylg7Zhb7YLAcrdmK4BmMnGHCB4Pz9VGfO5cZwk="
+  },
   "androidx/compose/runtime#runtime-android/1.7.0": {
    "module": "sha256-o0ILrQ7tzorf5j5qJEb3cL7gvI0X7MPhRvNXrjhK5dA=",
    "pom": "sha256-kRYc0CyaY/Img0M9Dys4KBoLMJoLVm8n0Ipdt0An0Wk="
@@ -286,16 +334,30 @@
    "module": "sha256-O47iShmNF/WBemogWHz3nXULzzq/qEd4pxrdC7KsPvg=",
    "pom": "sha256-b1C5/BHVTMovrnuuSakP0QrgU4gkWlrVNeT6SVhpRFc="
   },
+  "androidx/compose/runtime#runtime-annotation-android/1.12.1": {
+   "module": "sha256-i8UEdn+4xGR36ldz/Xunlf58/q6GEwSR/XXEtjO3TPs=",
+   "pom": "sha256-hAej2F1wkNC6zMcoBQ5+gio06etgdqRp05fr0ncp6FY="
+  },
   "androidx/compose/runtime#runtime-annotation-jvm/1.12.0": {
    "jar": "sha256-4pGmrgGrcaf0ilaOyXRMa/mz9G73L7zesow0B65THF4=",
    "module": "sha256-npsv5VlgGj0+SFugkyk5czdctEhnQJJRMtbafaUAF+s=",
    "pom": "sha256-C5m2EGx0wPAnW0QQB05x/IYw+j3P0HkfdIogtR9k9kM="
   },
+  "androidx/compose/runtime#runtime-annotation-jvm/1.12.1": {
+   "jar": "sha256-4pGmrgGrcaf0ilaOyXRMa/mz9G73L7zesow0B65THF4=",
+   "module": "sha256-pvjxdQ6cqIGxbIgjAI98UWfrlV598072kYdMu9IiHo0=",
+   "pom": "sha256-C5QzsQzurcR1FgkJsmVHZCsuZqhdHr+K4CVLQEgW0l4="
+  },
   "androidx/compose/runtime#runtime-annotation/1.12.0": {
    "jar": "sha256-GQ42On8pUXlPW08JhtpFTzmkJbh3mbLVksKniXLRdd8=",
    "module": "sha256-nTODCWzcWoVk3adQkvmHo5BWYNsf3S4y5qCp/BHWxhY=",
    "pom": "sha256-aMes6ylHYoUpJ3RvnWhQ1gbTBmBpbWSvzsrakVm/9oY="
   },
+  "androidx/compose/runtime#runtime-annotation/1.12.1": {
+   "jar": "sha256-GQ42On8pUXlPW08JhtpFTzmkJbh3mbLVksKniXLRdd8=",
+   "module": "sha256-Q7y1qXqlys4KtdmBqPcGGKh17DW2Bx57sY1V0+oSfY0=",
+   "pom": "sha256-fmUoGzM6uBr3Nt68Gajk6oare26C6xzXpLPoxsppXI8="
+  },
   "androidx/compose/runtime#runtime-annotation/1.9.0": {
    "module": "sha256-aI/PepDHx6su4gF+reuc2inzWuF+aq3sct/QdA8C5iQ=",
    "pom": "sha256-0Vin/5qk2CFOCF+dXHndAAKjLRgWoCOqn6omucRtg6c="
@@ -305,6 +367,11 @@
    "module": "sha256-gM0FRHSenyHAJUH5Jn+/7qcs+Ud7pH051SmTNy8Ss1Y=",
    "pom": "sha256-mdZEaIiGb+0OWyo4G1yTiyIQNoVNmjwY+KUuRPos3Jo="
   },
+  "androidx/compose/runtime#runtime-desktop/1.12.1": {
+   "jar": "sha256-7TkNe/e9upUTWdEn9MHd0iP1NfWmpjB4xcWsa2kk6wg=",
+   "module": "sha256-KSDthTRAbRIG5A+qpzNSGozqfCApk97F5JsTLr+J2KQ=",
+   "pom": "sha256-kZ9ZZI7uVxRLcLPYwXCYi0uxmHuSzBBZIfNLhKiVyaE="
+  },
   "androidx/compose/runtime#runtime-desktop/1.7.0": {
    "module": "sha256-CBHbQkBhdL7mgmBtNA0U5+hOnE1XbQrGvvF2AcxHkMg=",
    "pom": "sha256-HZTCeRtjO/9UPLyqAiCePKVtvNohZdEH2vI/eoNvvFU="
@@ -313,20 +380,38 @@
    "module": "sha256-Cu8okf6ZGTSlk6dow+xseOwhUVwQa4LllZGXrDqayaM=",
    "pom": "sha256-ujXwxoehRnq4dCFlo4oOE1xgGDlQbNoNp3Gm726+S7w="
   },
+  "androidx/compose/runtime#runtime-retain-android/1.12.1": {
+   "module": "sha256-z/LcWrz/okdha3Cu5MBzPPyQVD7YQAv9mN2g8WSwaug=",
+   "pom": "sha256-a2/VJE4DjEwbGCNh5QOl4RzBCQrVgsnikJDqRumKzls="
+  },
   "androidx/compose/runtime#runtime-retain-desktop/1.12.0": {
    "jar": "sha256-m35ip98zPDPv+eGm1sJQik2P5LekN3gHVTj+PaS8RIU=",
    "module": "sha256-RyJ5l4eVz/keoWIEVZxujtuLkxVXAd5LtN35vXPfVbY=",
    "pom": "sha256-l02DhzvBTVyRR1LYSHMxLx577UzJv1MuIwBS5xQDUU4="
   },
+  "androidx/compose/runtime#runtime-retain-desktop/1.12.1": {
+   "jar": "sha256-m35ip98zPDPv+eGm1sJQik2P5LekN3gHVTj+PaS8RIU=",
+   "module": "sha256-AtNaHpTY2IIQtLDe5WwPUZk/Xevdvw57LkLAf3lpc6U=",
+   "pom": "sha256-YmtHT1gvfw4U0Tmk48dMKq/sx3OHkyUE6CGefLieX2Y="
+  },
   "androidx/compose/runtime#runtime-retain/1.12.0": {
    "jar": "sha256-o2qxCWSG9aiFkeqG9u1S8RLD+E8b+cM0PcGS00EOhCo=",
    "module": "sha256-7hf02XzWtYpArlqsq25WzSoCmbFjFpWzifWUePNDLsc=",
    "pom": "sha256-LDBDCjXWQtE5AvlR8kpSWP1b7Q9wR1XIGoRFSIL0vnA="
   },
+  "androidx/compose/runtime#runtime-retain/1.12.1": {
+   "jar": "sha256-o2qxCWSG9aiFkeqG9u1S8RLD+E8b+cM0PcGS00EOhCo=",
+   "module": "sha256-xvitHVRQu05kezkra9uneVux054XzmJ6LIMTCyCH6UY=",
+   "pom": "sha256-eXAXJVCuDp8+erCFmeSdi378tpbGywHitTyF+5AHpOw="
+  },
   "androidx/compose/runtime#runtime-saveable-android/1.12.0": {
    "module": "sha256-ZRFoJAHdElSu9kARHEBnx6uYpwHuy5iSW+TStNmDc/I=",
    "pom": "sha256-FNWq98/e272sENxpPme5EpCcNJV6m31LOPdIkjK19fo="
   },
+  "androidx/compose/runtime#runtime-saveable-android/1.12.1": {
+   "module": "sha256-7NEAZcdzcLfwCmffUQ4MibInnwYZvOVQAXcFOQObitk=",
+   "pom": "sha256-sk+deHsW41YzGrWu7oU2Ous6AIvdZ02hKwoTYiNrjuk="
+  },
   "androidx/compose/runtime#runtime-saveable-android/1.7.0": {
    "module": "sha256-FPU88sgBBcde61vxmQRDmtXfpDJ93ZRIKdy3KDraCWA=",
    "pom": "sha256-NB5w5ZLSQyjAvfAz9nk5Wz1r6Ps/T/hh2GBkvUrZw3E="
@@ -336,6 +421,11 @@
    "module": "sha256-+3puyJRYDQQ0tajUunVG556U0Q/diripEp08uPYdI/Y=",
    "pom": "sha256-FvIysh97ilzIF4lKSnt/DFzJhlHqxLSOVTnFzYWcPd0="
   },
+  "androidx/compose/runtime#runtime-saveable-desktop/1.12.1": {
+   "jar": "sha256-BplJZnQJq23iEFP5/b/whpriofcKchLNuJ59QJ/SVSw=",
+   "module": "sha256-P4QAKDgHZOGzNByPSLj4kkfV9j5gwWhkprSqalxb3iA=",
+   "pom": "sha256-aB7lAn7gp2zjc3kavELR240SZLDiDTDYNoXpoQvycY4="
+  },
   "androidx/compose/runtime#runtime-saveable-desktop/1.7.0": {
    "module": "sha256-F0NzXaQOObNqKsFZOhDp04Xo7sgUKmenKny0serpvaI=",
    "pom": "sha256-lSqr8EI0DvOl8TNOUy/4vcQYOa/TjP9MzHRmTLo7H7M="
@@ -345,6 +435,11 @@
    "module": "sha256-fRcJHxEKlNnW92qGxdnInaE34+GlfdNjud5DQCqd7MI=",
    "pom": "sha256-pV1s38giSiuBPC+3brG5mfWagMrJaidGmSYlsjVXO1c="
   },
+  "androidx/compose/runtime#runtime-saveable/1.12.1": {
+   "jar": "sha256-16wwfVhrLKq/C97ElJohyPSaZT+miOZi2fSn6y2UdW4=",
+   "module": "sha256-fyNQzb5L64oY+xaKdaLZgMPq4+4KyA7uAjl5POPoZxw=",
+   "pom": "sha256-vCpTxgHh0xCgZ/2ct994AoM4nh9YhWkMKM4zNj+lIe4="
+  },
   "androidx/compose/runtime#runtime-saveable/1.7.0": {
    "module": "sha256-V096AtKqST7Zo0pfOFZyJm6XS77qNQMnRU6gCL3S7Zc=",
    "pom": "sha256-UG3TGS4UUkxsHClvNFl7hGoyZPqtF820AuHszCJNDko="
@@ -354,6 +449,11 @@
    "module": "sha256-TPlhVTo6CjuEdbfoUBxBMptHR171educQz2Zm6gzXDs=",
    "pom": "sha256-2guy2FQoR+su5iCHKmU1vP8IZP5Mncu5ov/31WxgyOM="
   },
+  "androidx/compose/runtime#runtime/1.12.1": {
+   "jar": "sha256-Uw3Kz0MR3smRhm/mzppi0Xvg4RBxk4t/sfmbLqdtcLQ=",
+   "module": "sha256-YinEbnQ9KEFVuaDT27yeYexs7WpPvb74XOJhmJXfvK4=",
+   "pom": "sha256-C8tmwbEjp0If0IjSYg7gTS5WITu10snEJ6axpBpof8s="
+  },
   "androidx/compose/runtime#runtime/1.7.0": {
    "module": "sha256-e5NRsP9t+SdtAtQPEnZa5Vv1xt+4/430x338oTj7n8E=",
    "pom": "sha256-eUHY/NaDVXGG0vU8gXPDX3GqrJ1OZI6a6x7cS5L702E="
@@ -361,19 +461,35 @@
   "androidx/compose/runtime/runtime-android/1.12.0/runtime-android-1.12.0": {
    "aar": "sha256-QAKkoXaWzRgvCA/jZjSQ5PMn8oXFae2ETxxDW4t3K6c="
   },
+  "androidx/compose/runtime/runtime-android/1.12.1/runtime-android-1.12.1": {
+   "aar": "sha256-FwGmHQbS9hRPLNiwFau8WtaVLqy3DCTCCM39K7GI3ec="
+  },
   "androidx/compose/runtime/runtime-annotation-android/1.12.0/runtime-annotation-android-1.12.0": {
    "aar": "sha256-QsLyYLFs+vt9X52OX3UQWd4B/cUprT95EX/EDq0cMCw="
   },
+  "androidx/compose/runtime/runtime-annotation-android/1.12.1/runtime-annotation-android-1.12.1": {
+   "aar": "sha256-Bx1iAPXzT/tc5pzBnujbV3wYiDK7Ryd5IT1GM+yiZWU="
+  },
   "androidx/compose/runtime/runtime-retain-android/1.12.0/runtime-retain-android-1.12.0": {
    "aar": "sha256-dUy+Wz2p6ylCaEYcDz7LmkFoRgjfbJxN/kgaf3gcBTI="
   },
+  "androidx/compose/runtime/runtime-retain-android/1.12.1/runtime-retain-android-1.12.1": {
+   "aar": "sha256-bjIRHu0PZ+8q5wwtnIPLa/tUCV/i+y/cgA/r0U0NemE="
+  },
   "androidx/compose/runtime/runtime-saveable-android/1.12.0/runtime-saveable-android-1.12.0": {
    "aar": "sha256-J37mDVvJlwrkJxb9bdToN6Wi94UXJY8MnWjCpZ1yzvo="
   },
+  "androidx/compose/runtime/runtime-saveable-android/1.12.1/runtime-saveable-android-1.12.1": {
+   "aar": "sha256-DIPUeCD7yP+24+STEczUdVZ21vlLuMbYVkq0x5nfh3k="
+  },
   "androidx/compose/ui#ui-android/1.12.0": {
    "module": "sha256-8FsFcbyCtycjgbBmZfYoK+OtAMR/3UQnJ3/XJB1zNYc=",
    "pom": "sha256-qr/RpTPC3pEv2jSd0GKokUjm0C3K9iyJvvxioT8J4Zk="
   },
+  "androidx/compose/ui#ui-android/1.12.1": {
+   "module": "sha256-ZCkVfaxB829lYoeMVAlLT1ZfMrFt6jay2QFRfTaV+ZQ=",
+   "pom": "sha256-jLAbfUxw4kkgEtHSEuptdwFIXcecGZ7ctWDq+kN13ec="
+  },
   "androidx/compose/ui#ui-android/1.7.0": {
    "module": "sha256-v0s+tQ6P+0LgQLQpeHHRasQEb2u/ZEMUCMrol3XtBnY=",
    "pom": "sha256-8DcoASrCBf1xO7s/fzoSAe3Jmk5ulaCoLpcH1FHq2V8="
@@ -382,6 +498,10 @@
    "module": "sha256-eK7eN+7ra5k3CNcEVNFJqqzrIxtQ7zugoWeWRIrKKl8=",
    "pom": "sha256-aqss291CO7yaPsK8INBk4hjJX8Ax1Iv6foBwFhtfb4M="
   },
+  "androidx/compose/ui#ui-geometry-android/1.12.1": {
+   "module": "sha256-+6aXCb6A1OszvbAXdZrPYW+qdyXmIUq5zbKb2rY0zGY=",
+   "pom": "sha256-13IbQgtr7i17u9ElgeCr/xzQLo6qLqGAXxEICy64KyI="
+  },
   "androidx/compose/ui#ui-geometry/1.0.1": {
    "module": "sha256-4v6ktWj/k+NAvEsYyKPCqbr98+EhDZ7TADbB2YiL42k=",
    "pom": "sha256-a8eueqmlaUSxbzq4pWXDMtMHt5ZHH2wPUepXvtq7wgg="
@@ -394,6 +514,10 @@
    "module": "sha256-jATl+59h10jIB8gJTqBQZmqssW2QTnvvCnL08bznXL8=",
    "pom": "sha256-cnz+BFMWibEZFhBNA87hHmP4F4aw9olozxrEkWQORWY="
   },
+  "androidx/compose/ui#ui-geometry/1.12.1": {
+   "module": "sha256-Pw8cf1/9sMCgKcAyBpHedWYMDHHnZs6MtNhPlGO8fTY=",
+   "pom": "sha256-sCp2TaeHPhvUYHiCEDnGKcLsnWZmQP86Y3EiNHNTmtA="
+  },
   "androidx/compose/ui#ui-geometry/1.7.0": {
    "module": "sha256-QJgYaNvQHOg4+2EluPp2rnu+8xkRqTZYc5gR1jFhSMM=",
    "pom": "sha256-4cbF7Nae9Ixv4wsCjddpIxvJJWjNo0RvuBWOK8w3F80="
@@ -402,6 +526,10 @@
    "module": "sha256-06H3lwgVqSdoOyy6ou6j18jiUz6tO7l4U9+KOy02yqQ=",
    "pom": "sha256-OEo/B85Qt+eT56vTJlPRCmw3zc44eJBY3ZKtjv8qhQo="
   },
+  "androidx/compose/ui#ui-graphics-android/1.12.1": {
+   "module": "sha256-mMnxRLYtfiK1QnqMxn6CRSH6vUPLOeNlJqBRmNU958Q=",
+   "pom": "sha256-Def3jYIsb6Hjf4Vbonv8fTBD53tepbOBoNIp/qpQxlA="
+  },
   "androidx/compose/ui#ui-graphics/1.0.1": {
    "module": "sha256-rZzkDe7HIbiYjEOrhH2APQC+6Ixnz8g43uVlaR8125U=",
    "pom": "sha256-GONZWSUbahn/IUhSZDDJtpPpDm2Zv6ebCEm9lJ1e5VY="
@@ -414,6 +542,10 @@
    "module": "sha256-QlpkJCFPKnpG8XqlvvbKHNt+KQbjX+OwedEGJxILGTs=",
    "pom": "sha256-yZuGcJZsXU2I4kAlZRkRl1LGn3C62vy/VuvGAyUQptk="
   },
+  "androidx/compose/ui#ui-graphics/1.12.1": {
+   "module": "sha256-NMhvmkrC1xvVCdIpFA7Ox3z8OzWQ0LFkd1GyfuB7qdQ=",
+   "pom": "sha256-QbgE+UhC/oN6yEcgzX+Kt39LYbDbsZZLZH+mC+mQq0M="
+  },
   "androidx/compose/ui#ui-graphics/1.7.0": {
    "module": "sha256-hHfqSO6j5fKRTJIlYLTnZf5CGhvL2D6CImmZB+x44ro=",
    "pom": "sha256-9HNHYZC6XhY2SVFmDnc790r+XlR5Gw5ZlbkbUNt5xQ8="
@@ -426,6 +558,10 @@
    "module": "sha256-vm681DUpgQwkSdn6UdxMgRmE0hyilFsthizVilXG8Z0=",
    "pom": "sha256-l4o8vpx0+KIIDDpwFTIkflhYeNqukiCBzVA4i/biPWg="
   },
+  "androidx/compose/ui#ui-text-android/1.12.1": {
+   "module": "sha256-kxe592JLwC/Msit8d5nHu2iWmGEkG9snk0Kk2bQ50tg=",
+   "pom": "sha256-N8P4ttD+eb7yosuD3MTWkOmdsoJ4X/t/HOaxpkxvdEA="
+  },
   "androidx/compose/ui#ui-text/1.0.1": {
    "module": "sha256-Q6HslNPOzF870g8cU1UasDoLpyivGHGnS/I5xBh5Xxs=",
    "pom": "sha256-sclCzOWe1DTUcgZ7yUk4f7XLxgJ/dAsCWQzrjggKgbw="
@@ -438,6 +574,10 @@
    "module": "sha256-f+gs9fLozqLBz5FLF0oWqMSx/HaBum+AepBTxAsG+8g=",
    "pom": "sha256-A6biNB8j+NUrcGeTmbufs5zFRSnWdmbyVU1227I06pk="
   },
+  "androidx/compose/ui#ui-text/1.12.1": {
+   "module": "sha256-dL8hGSaZCsC8Tr3EzRWK1Jb6OYg0yqrxvGuFbJY0HJ0=",
+   "pom": "sha256-bbuvtz2+52fuThqsiqjMT83T8HkMvB9HKWljjfuXwcE="
+  },
   "androidx/compose/ui#ui-text/1.7.0": {
    "module": "sha256-za4EZb2B+gx95nbLlciLaDVZ4yJh76HT8M2x+QD1HKA=",
    "pom": "sha256-hITQM9MnM85rBKm1QxeMb0xgBZpaxRtiSVIYjtVmT10="
@@ -446,18 +586,22 @@
    "module": "sha256-AfjZMsPM9qLnRPVPjIqvMpjWSlhE9JtEKV/yTh0p+9o=",
    "pom": "sha256-eDUA9Ggk/JhrNwngkzI/oaAPhZ/EjS3IvdupXzD/Vdk="
   },
-  "androidx/compose/ui#ui-tooling-preview-android/1.12.0": {
-   "module": "sha256-pSQ6UzPc26D9YCcPsPC0du0o0dlDlol/MvgNuGYHqOE=",
-   "pom": "sha256-cMnh1JppZYeG8fENZ+jwtcroYBhAsfZuIi5syDY19N4="
+  "androidx/compose/ui#ui-tooling-preview-android/1.12.1": {
+   "module": "sha256-WKV9x1AKi3IynIovd6HtjbcMauOf61mjFAaa425fEgs=",
+   "pom": "sha256-ODsdmA19aTg6hXbfpd7bcDRBqQ0vrfy9NnMCzoJSXn8="
   },
-  "androidx/compose/ui#ui-tooling-preview/1.12.0": {
-   "module": "sha256-Te1urNGYH1zhr+cW+Kh2MOtiN7EgsBUM2yS5UgnYA5A=",
-   "pom": "sha256-eBenDgwuqDWQoid9MKB5Bff0q49L0AUwmxObyMF4nKk="
+  "androidx/compose/ui#ui-tooling-preview/1.12.1": {
+   "module": "sha256-A9kiBDg+P2EZV5IpKMTQMZg2ViBWrt3kmG0skCnRU00=",
+   "pom": "sha256-6a+IadtAtnECtmKZsc68wLX/seg2GxLsmgzibVUwkPo="
   },
   "androidx/compose/ui#ui-unit-android/1.12.0": {
    "module": "sha256-Lo81wcPnF3SaK7J3emOdxqCtnomPSbH055P7ROVh2is=",
    "pom": "sha256-RILBWxQXigk3XdJkKQKAFEdLsgBuL3LGKyp2+OHykvg="
   },
+  "androidx/compose/ui#ui-unit-android/1.12.1": {
+   "module": "sha256-QwhZmW8NY+Iz42FdhC4C+PDIxzSRzvdAicqabMDZxVw=",
+   "pom": "sha256-j19eU4dxAUQuvc/gP/DBZ8AzYpKP/L7KX+8CVzpTWsE="
+  },
   "androidx/compose/ui#ui-unit/1.0.0": {
    "module": "sha256-85OSZO7COYdQj7IP1IdPP+L7+fJugG6epDRUfm7sNuY=",
    "pom": "sha256-1moh0ZzCbYAoKquZKTdNe+HUi2Gr7BoMc1VqmV2yEso="
@@ -474,6 +618,10 @@
    "module": "sha256-emtfcGnd0KfTBLJnmhDDPfYgX3aOjIn2Ki/HfO2Z/n8=",
    "pom": "sha256-LYUSwm1uisspPgSlZwOmkP/bF4uJMRORsaee709bOn0="
   },
+  "androidx/compose/ui#ui-unit/1.12.1": {
+   "module": "sha256-tFCqF2deFhCLmd1LEeEOJTXKaHKN/4KC2jtKWsoUrcM=",
+   "pom": "sha256-tXuPTMzhQJEzM78vguDcQm14j4O0JphyYYgDz/BbT+E="
+  },
   "androidx/compose/ui#ui-unit/1.7.0": {
    "module": "sha256-0cmSuyNJWSN9XvdKuRTMMlBMpUaupciFVyREIo5Y/EQ=",
    "pom": "sha256-B408xncWnR1ygJEiGyEhcW6rsZRzbaCXlVz5iMKslFQ="
@@ -482,6 +630,10 @@
    "module": "sha256-HIwbdwV6KfDjYWhPQMzOve8l84Iq1wyjGPUriOznYWY=",
    "pom": "sha256-xYQiiygy+9DdyqxZu0dQjTn35vR8Y5NQGsNk48C0GGs="
   },
+  "androidx/compose/ui#ui-util-android/1.12.1": {
+   "module": "sha256-0dFzIH7z0abL0KvNxr3VVSlTYIM0UgxJO1SYUG4Z5hA=",
+   "pom": "sha256-EG7trtKB9i8vwXut40yWbd+MuT6kViexWS4ulksCcZk="
+  },
   "androidx/compose/ui#ui-util/1.0.1": {
    "module": "sha256-b9ro5Lh4UDQlX8kHsP/15h7tBnLeT/8VtghhTjqLCG8=",
    "pom": "sha256-62vB5YyZHbo0TMT/Wtdf5oXinttAcNx225Kc80qSG44="
@@ -494,6 +646,10 @@
    "module": "sha256-ICkooe3nd+PURMejIXpbiDcwGWRc0KiS5BwUF+WWBMo=",
    "pom": "sha256-0j3/ikODvE2df8aHCaoWv3qjJOC5cPWmfS6NXfF0+cs="
   },
+  "androidx/compose/ui#ui-util/1.12.1": {
+   "module": "sha256-GXFFkb7ThPHGus+MbN6WVxXgAtzU4gJ9QUgFYD5So8A=",
+   "pom": "sha256-IgMjMYNiBl5yINN039plns6tOpvHGmcxjN/QyV4R/EM="
+  },
   "androidx/compose/ui#ui-util/1.7.0": {
    "module": "sha256-fpCtWANT/bY8ku3K5sXILkstLz+RAKY+Gxo/CetuUfg=",
    "pom": "sha256-Gn+C1Sdw2CmEM+RknMBeBBunBk4OBiFlginHs07sn2E="
@@ -514,6 +670,10 @@
    "module": "sha256-Kgv+sSDA1W5h10KfDlb2/6h5whRzOvfUw/EzLjNb8mM=",
    "pom": "sha256-P2R48BJ1lvOzrYt4LJbdVt/VkkbTyFtMGk0hcO76Hgg="
   },
+  "androidx/compose/ui#ui/1.12.1": {
+   "module": "sha256-Uit/461cb15gMZrGbGf9/y3Eegx4MX8O+j+HsQXI3DU=",
+   "pom": "sha256-ngJv5LzXVZWxG7IzBWiIfDI8dVlxjFt1hH9ie/ZU85M="
+  },
   "androidx/compose/ui#ui/1.7.0": {
    "module": "sha256-x/4OGf9OogH/3N5WN7CCJbhFYQvdbagbhtvV96v7TZw=",
    "pom": "sha256-KRexUTV7WWioZ7BQIhTp4SYdi1u9AWiFwGczSSugtsw="
@@ -521,36 +681,54 @@
   "androidx/compose/ui/ui-android/1.12.0/ui-android-1.12.0": {
    "aar": "sha256-PS2DyWVGw4DLxYIyns4Np0pPkmfVLG3q1pwicr/OAxM="
   },
+  "androidx/compose/ui/ui-android/1.12.1/ui-android-1.12.1": {
+   "aar": "sha256-PxrhfiN9ncCioPQssEuFuN5uEvZ63F9cEhc/4x5QHLI="
+  },
   "androidx/compose/ui/ui-geometry-android/1.12.0/ui-geometry-android-1.12.0": {
    "aar": "sha256-28/wAm2gSs4YcbXb65f9g+Fd4xC9C7sLCuoDH+KcTHo="
   },
+  "androidx/compose/ui/ui-geometry-android/1.12.1/ui-geometry-android-1.12.1": {
+   "aar": "sha256-CaI8dvXVLqXsYdSnjUh2lA8PAzyXXlxgQkb4mmNTJ1Q="
+  },
   "androidx/compose/ui/ui-geometry/1.0.1/ui-geometry-1.0.1": {
    "aar": "sha256-BNzqed4K+DR/RRe+wgV41CQK5e5AGRAgygfXo45kADM="
   },
   "androidx/compose/ui/ui-graphics-android/1.12.0/ui-graphics-android-1.12.0": {
    "aar": "sha256-h+eoBXeXIL8TpvRqWnWtgFJtAwDb06y/SNKmifcaHEE="
   },
+  "androidx/compose/ui/ui-graphics-android/1.12.1/ui-graphics-android-1.12.1": {
+   "aar": "sha256-HmRR8FrVaeMG5wIrPEHRaqdQgLssmbWcTWfn2/b0KOc="
+  },
   "androidx/compose/ui/ui-graphics/1.0.1/ui-graphics-1.0.1": {
    "aar": "sha256-a39dDJREg+o5Cz1tqEOOemngz+MQvRbDxeeKwAFbFmM="
   },
   "androidx/compose/ui/ui-text-android/1.12.0/ui-text-android-1.12.0": {
    "aar": "sha256-aSi/rYvEu0SgFATupE5PsOgmoTq+XSksLBZximJla8U="
   },
+  "androidx/compose/ui/ui-text-android/1.12.1/ui-text-android-1.12.1": {
+   "aar": "sha256-5xCld2lmU33wmi5cTKHazBTKEdeyCmrxbA6ZLd067NM="
+  },
   "androidx/compose/ui/ui-text/1.0.1/ui-text-1.0.1": {
    "aar": "sha256-8na0A/uVvaKfyDoz/3F1kWYuosdp/DTCB37EYLZfDaA="
   },
-  "androidx/compose/ui/ui-tooling-preview-android/1.12.0/ui-tooling-preview-android-1.12.0": {
-   "aar": "sha256-uUv2gI4QOpmzirWKlwzxX3s/kh3JNrD4Z7CkLbUXwIY="
+  "androidx/compose/ui/ui-tooling-preview-android/1.12.1/ui-tooling-preview-android-1.12.1": {
+   "aar": "sha256-5djml/z9pzJzTgEWgpZoJoLTHghbd+yCRecrrbxnNoY="
   },
   "androidx/compose/ui/ui-unit-android/1.12.0/ui-unit-android-1.12.0": {
    "aar": "sha256-ky0iwZPKoPcSHnBavowdRey2UFzBqZgZVtpMH71QMO4="
   },
+  "androidx/compose/ui/ui-unit-android/1.12.1/ui-unit-android-1.12.1": {
+   "aar": "sha256-l9K/BiOV2YFDW8jVcbHV11WHp/JvNERnGyKH8jPhiuc="
+  },
   "androidx/compose/ui/ui-unit/1.0.1/ui-unit-1.0.1": {
    "aar": "sha256-dbE+KhXaijGs912BxCd/8oILG/WCkbRoisVSAM3BgHI="
   },
   "androidx/compose/ui/ui-util-android/1.12.0/ui-util-android-1.12.0": {
    "aar": "sha256-577EhBG6jYlL/NpONZCwe0r/VwKo5ns6bkjrqOXlMaU="
   },
+  "androidx/compose/ui/ui-util-android/1.12.1/ui-util-android-1.12.1": {
+   "aar": "sha256-zUfwZibBmgYIbhaCOjLkngoMfZA0UWaNovd30GNQeqU="
+  },
   "androidx/compose/ui/ui/1.0.1/ui-1.0.1": {
    "aar": "sha256-GUPapKNBKGG5or3Bp8jC/wXZuBkcHT5W67Ij0utKhSY="
   },
@@ -574,9 +752,9 @@
    "module": "sha256-ifuSyhJ1lM3NEcXvtasOjrI0ZrxBuN91eVFNL+9uEoE=",
    "pom": "sha256-RmDPtgbtiYKLo+EPebKYCf+2d+5dI0b+m8sD38S5tkU="
   },
-  "androidx/core#core-ktx/1.19.0": {
-   "module": "sha256-tGJE6PW4T63vmkx6Azr2QINtpSzRtuGfvaWPKL4Tg/k=",
-   "pom": "sha256-uP4VaKHLRiyZxmDOuvgDSMLdGIEFS+XZZZwaJYnMO6g="
+  "androidx/core#core-ktx/1.19.1": {
+   "module": "sha256-WAtupqztFgUgSZYC3EJjQnegstvBzKsYEFQI3qKksgI=",
+   "pom": "sha256-3379DGIfqH0j4CtDVPxA6Ck1rjt0a1qiRsx0qERyo7o="
   },
   "androidx/core#core-splashscreen/1.2.0": {
    "module": "sha256-HIgQZAbN+mnTsNvWnlrvTDdqQFmZyOjbvq0scoH0q7I=",
@@ -594,15 +772,15 @@
    "module": "sha256-SrSjsLwWZOOixg3saZr2NXeOFcbuNzlxaQlI8HPdch4=",
    "pom": "sha256-B0l0oVUCIa96qF3taQPD2Eyb3t+ea0/zsMtHEym1rHc="
   },
-  "androidx/core#core/1.19.0": {
-   "module": "sha256-VKTkVvP3EQ6Ro9MBlsrdmKdHhpFnn11j8sQCOkjS7GE=",
-   "pom": "sha256-Gpn+aQd17Q6EeI1YlfSlVmRHkXZzfKCYYzYxns/OhTg="
+  "androidx/core#core/1.19.1": {
+   "module": "sha256-DYynKOU+G2lLmhTwtogkCFkZUAvBI2hHRvH0Pp9+qM0=",
+   "pom": "sha256-cTQc1MTY07UMiQhSus03PZzjGbX5wFqivXpbVhDzPWs="
   },
   "androidx/core/core-ktx/1.16.0/core-ktx-1.16.0": {
    "aar": "sha256-F2bb2C9koS3NNZ7LbxXzzzXbTWbSKWGnxRsv/GRoMUw="
   },
-  "androidx/core/core-ktx/1.19.0/core-ktx-1.19.0": {
-   "aar": "sha256-2xriSxXDY1itRkl9VhsZwyVkJWVDLVZHnr5H7juqDX4="
+  "androidx/core/core-ktx/1.19.1/core-ktx-1.19.1": {
+   "aar": "sha256-mj4pGeZAJq0YtCv5kx6P6pCmpw6V4TomUZhB6Sb+WRM="
   },
   "androidx/core/core-splashscreen/1.2.0/core-splashscreen-1.2.0": {
    "aar": "sha256-Ws6GXE634PJDaXkNLHbt2v0Nux6+oyiPVcGNlgXqDuA="
@@ -613,8 +791,8 @@
   "androidx/core/core/1.16.0/core-1.16.0": {
    "aar": "sha256-a/A9OdvjdErM4ifTtpc3TDYlquECX77IrZ/XvVi85DE="
   },
-  "androidx/core/core/1.19.0/core-1.19.0": {
-   "aar": "sha256-VURa0P8CWWOSmJJWmgv8a0xo5g2LfJZdz/ugkEjDbI4="
+  "androidx/core/core/1.19.1/core-1.19.1": {
+   "aar": "sha256-CBCOp4AgW9VGAwiKYqbdU3j2O9JVQmdL4kzUzbgZGgk="
   },
   "androidx/customview#customview-poolingcontainer/1.0.0": {
    "module": "sha256-kDA01RUt0uAWKxRo6iWiLhyjhABrPSgtWhQ8x2AyGgE=",
@@ -623,13 +801,13 @@
   "androidx/customview/customview-poolingcontainer/1.0.0/customview-poolingcontainer-1.0.0": {
    "aar": "sha256-NYQQL8Sb85nFbjt75L/hIADEYRIyDNjPhcwKj5Pz51I="
   },
-  "androidx/databinding#databinding-common/9.4.0": {
+  "androidx/databinding#databinding-common/9.4.1": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-quxZusywWGV4L5QNXcvF5Qsisc9sAOpi/HzFK4Q+XjQ="
+   "pom": "sha256-bkNybcuXbwOvJ4GSKuohM/NDBELxvgcxZKq5fjUNj7U="
   },
-  "androidx/databinding#databinding-compiler-common/9.4.0": {
-   "jar": "sha256-LAckG6blng/13BpgNRKwFH1rMQwZkBp1DRnAydQNdy8=",
-   "pom": "sha256-XdU+cUa9vNPmsMl+XlNKUG9JTsPvTT3FhZqKJaMJ6GY="
+  "androidx/databinding#databinding-compiler-common/9.4.1": {
+   "jar": "sha256-uVW2IBhn8A2/w294GAHpCKxgGWVUf0eZcPMgY5tBt34=",
+   "pom": "sha256-N9Abr28IafCZ69xvs58909Jn8X8kdT0lh8zEO8RWhaE="
   },
   "androidx/datastore#datastore-core-android/1.2.1": {
    "module": "sha256-bQdjAukJZcxR2STEtnplqfqRvd59EHvFeco6IhVQhtU=",
@@ -725,6 +903,11 @@
    "module": "sha256-HIw/yEDkxWVWi6pXuohq7l7Yad8xYzWwVtks27yEr28=",
    "pom": "sha256-PQL0CviNuhYdS+QH7QdyPXExrEZBk//gXJa8nLcukDQ="
   },
+  "androidx/lifecycle#lifecycle-common-jvm/2.10.0": {
+   "jar": "sha256-FZQwgth7zXiDA5j6N38sixJkPeKQ0JBu2OSaLTNd21Q=",
+   "module": "sha256-k9kBazr9A2OaQH9RoRnVyk2umI3jdsOA8OUd2diOaG0=",
+   "pom": "sha256-ygYrmrsCmLDUCuEMLRygbUEp9fYO/cXoxExsKzN10Vs="
+  },
   "androidx/lifecycle#lifecycle-common-jvm/2.11.0": {
    "jar": "sha256-5qZuZ7n2Og+2NE8WXB2HI3bl/m0jW/+xOK9FEiz0Uqk=",
    "module": "sha256-yUd9Z4TI3LmS8aF3Tdld8x8+EB5dHpy3sBqv85JKGUI=",
@@ -735,20 +918,19 @@
    "module": "sha256-HRg385QrM+owqiMB/c6iY5QIoP1v1DaMIkePqBU6678=",
    "pom": "sha256-MXNemVOq7qtOB/z/pMarNRn5CzMcSx2oFz35EWB9OQY="
   },
+  "androidx/lifecycle#lifecycle-common/2.10.0": {
+   "module": "sha256-XRJHse373J3e3L5SXJ0mKVZ7HFOMt6nGIM0EShJLXHM=",
+   "pom": "sha256-EAT03wURixPCqQmEa63GZkbtJ3lEcGpgTk3YKE1TVIs="
+  },
   "androidx/lifecycle#lifecycle-common/2.11.0": {
    "jar": "sha256-qb0prIZneYdQGrfQI2CXNK4Hpn3gsTkOFYwaqJ7rPrI=",
    "module": "sha256-Wz20MsYajxZoAj0K6z4svD7zN+XaItua+xC3UT0dTlo=",
    "pom": "sha256-ErcKLUQ4P5diQwfG2aP/hugmV7uOwwC5VUG6SBc+26w="
   },
   "androidx/lifecycle#lifecycle-common/2.6.2": {
-   "jar": "sha256-80gxtscc2ETh010b5J1eeUR8WrhWNGUxsehnb9pzdLE=",
    "module": "sha256-D6fyj1z/ikBqT3hwskPLDW16fCD6p6K+yv9ZB64S+cw=",
    "pom": "sha256-VzBM2sTaKJpuzdBzjhax2IWPHvjp+r4tZaljcZ/YHbo="
   },
-  "androidx/lifecycle#lifecycle-common/2.9.2": {
-   "module": "sha256-SDP4jjmhvSZO1eoYciAj6+UedLGaBBEkaqPXQOFukIE=",
-   "pom": "sha256-bLkiyxFc6PYeffjRkl4tHTDvPP0I2G7Tl66qc32V+S8="
-  },
   "androidx/lifecycle#lifecycle-common/2.9.4": {
    "module": "sha256-xXi9dV6kbXp3gRMJo1OVOOLX+4agX8KtgcZV7Pff96Q=",
    "pom": "sha256-DjoMh5jSb0kjhVCj3E1r1GXUm4K8t1nKPEY6MWAOchw="
@@ -757,6 +939,10 @@
    "module": "sha256-tmy0E6yc3oEcm5bk0rPU/y70AyNhh7PbM/5PHajpX80=",
    "pom": "sha256-z12GURguQ2dZaOS/9bAYp7XZrXXXd97VlP/HwtjAlIo="
   },
+  "androidx/lifecycle#lifecycle-livedata-core/2.10.0": {
+   "module": "sha256-HYO9XzzMEpjtolue0SjowYf4MOfzr40ClL5oirsDw10=",
+   "pom": "sha256-S+1ekc0qfAFVgyC2oXbbuGf8o8TGl9uUjiA75F+RDWQ="
+  },
   "androidx/lifecycle#lifecycle-livedata-core/2.11.0": {
    "module": "sha256-0cFBDIzpzxRjYWwZyn2K/KY7y7rJ2r0p2jEh1hvUE0M=",
    "pom": "sha256-vtvowiMPIHx7J8FaZ/qFr/ffaBsUWkX9T9nWzO2vstQ="
@@ -773,6 +959,10 @@
    "module": "sha256-2ZC8kgrkNynXAtgAdzKOill4HqWjWyTAK8R9MmrnPX0=",
    "pom": "sha256-7Ef66h0vaGJaxJrSYPX1Iz2bQNqSIlO1eqFT1JtfXKg="
   },
+  "androidx/lifecycle#lifecycle-process/2.10.0": {
+   "module": "sha256-xorsfMHQ0Z9RMo59KMkdz7SsjhqYQ8/WGB4aqUrhnJs=",
+   "pom": "sha256-osMGIyCHP5rCne0dnKSiQVUpwuRWjVO18rgT7FKtxmQ="
+  },
   "androidx/lifecycle#lifecycle-process/2.11.0": {
    "module": "sha256-fZ161HM3CmFH2fybHRxq8UtVpHSElIPll0lAvfi1L90=",
    "pom": "sha256-Y/MwPLDw7OQk/tq6Vc05hOREIufdUHHevKSkQjIWxCA="
@@ -793,6 +983,10 @@
    "module": "sha256-981QUbrLP0uOx9xArGNCph7qEUdZLdqfNkokz4gsfds=",
    "pom": "sha256-XqxaCicThHf0Dwqg50nNB/v1WA1KmtxtLVnbZMrEmxA="
   },
+  "androidx/lifecycle#lifecycle-runtime-android/2.10.0": {
+   "module": "sha256-dJtuekQikUWB4HldnUj7T5bao/7pd0dCH/QjSGAYX0c=",
+   "pom": "sha256-6X7gHa9vTcy5AL23Zyuqta08fCXEVJH9zPXroztur/8="
+  },
   "androidx/lifecycle#lifecycle-runtime-android/2.11.0": {
    "module": "sha256-Jdepuuty+9umV1aGWpAMN6YUbls/g1xE/ASTsVvRkoY=",
    "pom": "sha256-Hf0fc51xlXFmoFEab7LL/I2nZsGEDVZkBjiY7W2siqY="
@@ -805,6 +999,10 @@
    "module": "sha256-x4iOhQxA/QWfssHsW/RuiDE+m11RUhM8OFoar7hDP0c=",
    "pom": "sha256-Jx5UAJ/fOizVq0FOignmr0JRtj1ISkLFMKuGiXSl6h8="
   },
+  "androidx/lifecycle#lifecycle-runtime-compose-android/2.10.0": {
+   "module": "sha256-pZT365OTD+9SwsuxlPj0GyWQZ5+eZq7DNZVMRRosCPg=",
+   "pom": "sha256-gHgw76JxMGSShrAGHJcq2dwLGmHRv8LXGi6N33H2K8U="
+  },
   "androidx/lifecycle#lifecycle-runtime-compose-android/2.11.0": {
    "module": "sha256-UM7jgRLjFA4JNeh4Zztselo9FTLxwMr42r+NlbHzJSU=",
    "pom": "sha256-AGhysT6XmiYsFbQOFCLq686QurJAsaCKyf1/YCD8yo4="
@@ -823,6 +1021,10 @@
    "module": "sha256-xANG1Q0gglWZKxsFPINcljYxhBtw34tvxp8kUpmI3MU=",
    "pom": "sha256-EHpGt+Pp/+28BWd4Ler5/3ZztYgdDFX72Bsv49r9CHQ="
   },
+  "androidx/lifecycle#lifecycle-runtime-compose/2.10.0": {
+   "module": "sha256-YyuoWyQ6BAT28zrW58mW97qaQvN32whHNK56MY6qbsg=",
+   "pom": "sha256-D3kM4VGREBDVN80gRSZ1AX/yX9/x+1zfSZvzoFrULKo="
+  },
   "androidx/lifecycle#lifecycle-runtime-compose/2.11.0": {
    "jar": "sha256-BFk4v/aAM3z/UEgcr32WQx7xzp8vOOFkeRADkjuIDOo=",
    "module": "sha256-eBYwlxttY/Xe7YRv6YcBuUbLX9xmDX44lMYsdjKnMqI=",
@@ -846,6 +1048,10 @@
    "module": "sha256-+VLq6Qa8BiePYEGvs8EzPp1rAL5DeIV7zWahulg2eQk=",
    "pom": "sha256-+yriSTRTAzy/Kzp0qh36Z8/bwYmlTRkJg9/RVQLQtuc="
   },
+  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.10.0": {
+   "module": "sha256-mAob4UbK+harOxaAmR3eFLIHeksT1bMUJ8uY3Ikw8ks=",
+   "pom": "sha256-XBomndDwrOh/IoMog7iYvXtCUtaofwTBc0fYPjEoZg4="
+  },
   "androidx/lifecycle#lifecycle-runtime-ktx-android/2.11.0": {
    "module": "sha256-LnVqCE6SjzZ7ItzLifd11VYv9jTUucTl5UFangD4rM0=",
    "pom": "sha256-peWYg49c4xTP87e1zU7VMRmuejB6UamlGf758f6V1X8="
@@ -858,6 +1064,10 @@
    "module": "sha256-aiBw6dkkO9O11aEIudtVg7zEx0KzLvtF/jP0lCnrcZM=",
    "pom": "sha256-eKrOefvO2OuMF+CwKy1VvpkG+92gU+amF+5uWV/KzhQ="
   },
+  "androidx/lifecycle#lifecycle-runtime-ktx/2.10.0": {
+   "module": "sha256-VW8VlXN2hYtuOrwI+z31ZupetAZxSSUxlL8qBJYG204=",
+   "pom": "sha256-BgrRdTOB56+deluJgp85Tvb9R/d+MbpMgSRivDe9phg="
+  },
   "androidx/lifecycle#lifecycle-runtime-ktx/2.11.0": {
    "module": "sha256-u2ujFQUJaUGpiMxp99SQUUYpzUXLXaKc2nmpveS83OU=",
    "pom": "sha256-i46wEeSliHOCNAb7RSIOUPOQWPyav7LAgGc1r2Xt95o="
@@ -866,10 +1076,6 @@
    "module": "sha256-OYVPMsmwEPZS9OUEHKTOBpgdy2lUEowejhzALmOrGF8=",
    "pom": "sha256-UF6EiRwSTXiwivfASJMOzc09FpDlBFNZoftGrmzybro="
   },
-  "androidx/lifecycle#lifecycle-runtime-ktx/2.6.2": {
-   "module": "sha256-PJrwOjpUM5TmerWZtye6Mx5vMwpVgp9tUvY6h3L0y9w=",
-   "pom": "sha256-acbKn/n8nGlAvVXvkcW3tX3quraG0sZKWvhRUvKZBM0="
-  },
   "androidx/lifecycle#lifecycle-runtime-ktx/2.9.2": {
    "module": "sha256-/edqfOymbbSbEwD6rX0iIHYGJAWSJpCeq7/tHvTNeKQ=",
    "pom": "sha256-d/i5UFhMLiAK1hUNRrLK8Cqu7CZuv172Xnzl0aa+FQc="
@@ -878,6 +1084,10 @@
    "module": "sha256-BeV4jgAF06oz4tZaXctRvasGCUolTBNbggMW1kkxq8c=",
    "pom": "sha256-CvaMzSgqP5jYMvORtmVQmNR28Z2R9A+QnTxpWBShHKs="
   },
+  "androidx/lifecycle#lifecycle-runtime/2.10.0": {
+   "module": "sha256-2oBfoBekrM4T9QFGmnWj8wYkjuvFj1vMKAGbABXfumU=",
+   "pom": "sha256-Sote7FTV7N8JnqU7Lk6fJNspZ+pdOTCXtqbFSe1pMI0="
+  },
   "androidx/lifecycle#lifecycle-runtime/2.11.0": {
    "jar": "sha256-fySFJRJtwLpW47DaolSp0snWbOXS97p0qB+GKSBgHpM=",
    "module": "sha256-XPHBXOH9kym473VRfDCeOquWe9eF2WrhAMPZyJBuMX4=",
@@ -899,6 +1109,10 @@
    "module": "sha256-C0ENoCKSFFTGNBKIEgqkm/neF5NKWq0sJjs/neTmR8A=",
    "pom": "sha256-reZ6s++FukoY8opur1WMISiwECHNDKIMOZmlZvGilFQ="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-android/2.10.0": {
+   "module": "sha256-BrB6B64Xx1kqMMUzw9RqEl/LG+8JbX5hNOJCDbJGTQo=",
+   "pom": "sha256-CqFxpQ9QqFyQaHrYLc038xr90b/SRjwhXRMilg5R4ig="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-android/2.11.0": {
    "module": "sha256-ZGgT9MULxfGYu5aibxrM8xnaCdCcC/+/Nejc8hc9g5M=",
    "pom": "sha256-xteHQcQ8zxDV2l8OBA3t//2iC5dIyqA43Fi+JdNckKM="
@@ -930,6 +1144,10 @@
    "module": "sha256-89wO7hdOKXAHGaQDgz2t+7jn36k9yHQjXgCPOG0ollk=",
    "pom": "sha256-Tpgo0jp2H/l4HOwNM40yAF8S5Y3V5FAdhP0OJzgTFnA="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-ktx/2.10.0": {
+   "module": "sha256-g3v92Eju/vd1RPoonb/0xChoDdmCBkHq24Qcx6dMg/k=",
+   "pom": "sha256-4TnbsaAM4Iqu2GVXqpaO7HFR1tSzBMMk4uVyJ1qs2Qg="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-ktx/2.11.0": {
    "module": "sha256-KzWhOBOXYUrRPPMByzaFoVvk1Q0VhDduflQYAQvUCW0=",
    "pom": "sha256-mM7kAGI0QGPu8/cfnWYDLWnmMEughYVh/II9c8YbY7Q="
@@ -942,6 +1160,10 @@
    "module": "sha256-VjHv6reX95oa26XfZLLwzKVOCLQodW33YwyyO5AJimc=",
    "pom": "sha256-DM0OnTYa1ptqclOrTtISSjvU+/mzOONsFDGzxe57x5Q="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.10.0": {
+   "module": "sha256-lJ0qhitrWEzuka9wqeAXvbEX0iW7RgltqUJKFyjKeek=",
+   "pom": "sha256-X81Cm6V+Hd4bQ4U05Twj1idNI04zx0iWP2+qn4GTPIc="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.11.0": {
    "module": "sha256-Q1HpHBOx5igsrpJCdnmeDv26Z7gB8SFCR5lk4Lm59+4=",
    "pom": "sha256-ZY0ya2agdozNNd+Fx0h0lFacY5UeCQw6GwGbl7uKARA="
@@ -959,6 +1181,10 @@
    "module": "sha256-ln0f2kJkS1Xo+PWU3aKHBJ0TE8H9JDehZiVnaD9+jAc=",
    "pom": "sha256-ecHtcIfoJLNfjz7NVpLOeG7KTQw9LI6UuvFPf84uiag="
   },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.10.0": {
+   "module": "sha256-UIV3gePd+OOZBeTkpXowSWwkX5kB0bfT8XOCOCGINH0=",
+   "pom": "sha256-WWVv/K4eDhRwQ7DW2JlmpflnUvBSkev6AoQG7ZRETdE="
+  },
   "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.11.0": {
    "jar": "sha256-6slgN7pqI0mCgVTT0snJKuDJTzd+suuT6ZdU86f44nk=",
    "module": "sha256-3GdQppkb+qwIF0aYZf4sywHiYYagOGKZpdBWusLMcsw=",
@@ -972,6 +1198,10 @@
    "module": "sha256-Q4nMoKmoAace/664j4nwoD2Zwivgk8U5qcD5w5YpVBY=",
    "pom": "sha256-aRK1XHRcV57G/L6wBl1aF9i18G3QpYeIA31B5A21AgI="
   },
+  "androidx/lifecycle#lifecycle-viewmodel/2.10.0": {
+   "module": "sha256-T9cd9zMkXEbkuI6FtKkLgsmvSjWe8x8r3yUPk6AsdFI=",
+   "pom": "sha256-HYYK/wylmNSOjoPaP05naQeEmFdKGNO4iewrjECQsZg="
+  },
   "androidx/lifecycle#lifecycle-viewmodel/2.11.0": {
    "jar": "sha256-fLpKoc6KaeWlTNt2sua25b1jbXM7drgtIxMKQ22/p/Q=",
    "module": "sha256-g5OqCT5+hIkC3ps8zAoSJpEGrG53PXX/l/l1QpXEkpg=",
@@ -992,6 +1222,9 @@
   "androidx/lifecycle/lifecycle-livedata-core-ktx/2.11.0/lifecycle-livedata-core-ktx-2.11.0": {
    "aar": "sha256-QI+smbYafKnQYg9PJIkfhcFO4AfP0Cerw991mjGwCGo="
   },
+  "androidx/lifecycle/lifecycle-livedata-core/2.10.0/lifecycle-livedata-core-2.10.0": {
+   "aar": "sha256-Et1hqYQ8zrtFR9Pr4vbQMMqPaYjSL4+tGcCvk7SpfpU="
+  },
   "androidx/lifecycle/lifecycle-livedata-core/2.11.0/lifecycle-livedata-core-2.11.0": {
    "aar": "sha256-ObJu8eCB/IjXBU/xpj0KXXGHY3PDOnEat4nIIo0CWtE="
   },
@@ -1001,36 +1234,48 @@
   "androidx/lifecycle/lifecycle-livedata/2.11.0/lifecycle-livedata-2.11.0": {
    "aar": "sha256-G8KOQOBv9eBHi5J2ymKHzmmTQVtwkQdFrJFrFN7Jty8="
   },
+  "androidx/lifecycle/lifecycle-process/2.10.0/lifecycle-process-2.10.0": {
+   "aar": "sha256-ELtbsSdz3KEdg0PAFM/RfftAln1uzjfo8V0E2M6wd1w="
+  },
   "androidx/lifecycle/lifecycle-process/2.11.0/lifecycle-process-2.11.0": {
    "aar": "sha256-l0Pwx7ryfTRJe36aHNSX2CYCUbAxJFB5Y6v6rWbD9VI="
   },
   "androidx/lifecycle/lifecycle-process/2.9.4/lifecycle-process-2.9.4": {
    "aar": "sha256-R4S40IPCEeB22RFb+hc39+D2K1U+gBz1DKpEAONKldY="
   },
+  "androidx/lifecycle/lifecycle-runtime-android/2.10.0/lifecycle-runtime-android-2.10.0": {
+   "aar": "sha256-IZOhVz1iPzeyDH0n0aj5A6cvZRzG8y5XlPhd2nRP7nU="
+  },
   "androidx/lifecycle/lifecycle-runtime-android/2.11.0/lifecycle-runtime-android-2.11.0": {
    "aar": "sha256-hxGGX402A7wF3swDu0Kqsvqo2LxVs7EqCo5Ra1YrYMo="
   },
   "androidx/lifecycle/lifecycle-runtime-android/2.9.4/lifecycle-runtime-android-2.9.4": {
    "aar": "sha256-hvFqEzDrI2ALqQ0DNLPh2zjTowyLHvzZLKIaqFr6gXM="
   },
+  "androidx/lifecycle/lifecycle-runtime-compose-android/2.10.0/lifecycle-runtime-compose-android-2.10.0": {
+   "aar": "sha256-RumW1SaClZb220YmFpqWfwVv3nEDUH/1lrzRd7c8NnU="
+  },
   "androidx/lifecycle/lifecycle-runtime-compose-android/2.11.0/lifecycle-runtime-compose-android-2.11.0": {
    "aar": "sha256-ezFInm4WIUPEgfFOGuWk3AifjsWOZZdqBQK5EMZBmH8="
   },
   "androidx/lifecycle/lifecycle-runtime-compose-android/2.9.4/lifecycle-runtime-compose-android-2.9.4": {
    "aar": "sha256-toA/kGqJ/YXHffND3Urus0kSXKeeEtVdaNTPQvQiMfY="
   },
+  "androidx/lifecycle/lifecycle-runtime-ktx-android/2.10.0/lifecycle-runtime-ktx-android-2.10.0": {
+   "aar": "sha256-hxiDcDM5+HKE0jLLQ24xfG9K9WEtkrQ/J8axO5IQn6c="
+  },
   "androidx/lifecycle/lifecycle-runtime-ktx-android/2.11.0/lifecycle-runtime-ktx-android-2.11.0": {
    "aar": "sha256-H+rZZgf4tOvSvFhAxvzwiwn8R86xZl5LOB3OgLGfMqA="
   },
   "androidx/lifecycle/lifecycle-runtime-ktx-android/2.9.4/lifecycle-runtime-ktx-android-2.9.4": {
    "aar": "sha256-lwGZye0awT1iCqjef4q7wozoBlPDzjKNCsLxUnK1bhs="
   },
-  "androidx/lifecycle/lifecycle-runtime/2.6.2/lifecycle-runtime-2.6.2": {
-   "aar": "sha256-SGf9Unl0L7qDiIIZMMsq/+BtgaUoFOfkHnA5LqDviHw="
-  },
   "androidx/lifecycle/lifecycle-service/2.11.0/lifecycle-service-2.11.0": {
    "aar": "sha256-Jiwk5SGMGWEMEqB0Zc804uRbnPY+sQRxAT9roB/xhSI="
   },
+  "androidx/lifecycle/lifecycle-viewmodel-android/2.10.0/lifecycle-viewmodel-android-2.10.0": {
+   "aar": "sha256-kwMocDACfKC4z5inSN3rEh7Bv6ExLABpQo5HZburzng="
+  },
   "androidx/lifecycle/lifecycle-viewmodel-android/2.11.0/lifecycle-viewmodel-android-2.11.0": {
    "aar": "sha256-UJqlwHEeYaFXECS0+EMdyaoglg0jy62wHyGjP9hkNSo="
   },
@@ -1040,12 +1285,18 @@
   "androidx/lifecycle/lifecycle-viewmodel-compose-android/2.11.0/lifecycle-viewmodel-compose-android-2.11.0": {
    "aar": "sha256-K6/UAoB71K8FwGz1jEjL2tCVIeIUUnP6rpCQi3cS9ok="
   },
+  "androidx/lifecycle/lifecycle-viewmodel-ktx/2.10.0/lifecycle-viewmodel-ktx-2.10.0": {
+   "aar": "sha256-VClayGtniG3AYT449iHFMZldBmIAX8dj40DhmpCZT4Q="
+  },
   "androidx/lifecycle/lifecycle-viewmodel-ktx/2.11.0/lifecycle-viewmodel-ktx-2.11.0": {
    "aar": "sha256-Iwr2yGYHbTINksIsfES7Uq/Kl/aJLd+YfikG7ykZmY8="
   },
   "androidx/lifecycle/lifecycle-viewmodel-ktx/2.9.4/lifecycle-viewmodel-ktx-2.9.4": {
    "aar": "sha256-t9WLuGu44szGB9H4Vw5xSBD3z7P+ujfTdf8WRjg0NaE="
   },
+  "androidx/lifecycle/lifecycle-viewmodel-savedstate-android/2.10.0/lifecycle-viewmodel-savedstate-android-2.10.0": {
+   "aar": "sha256-GUBCOfpYQyLC+B6WWeFivAEbdG0p3JUKEdJgYk2DIl4="
+  },
   "androidx/lifecycle/lifecycle-viewmodel-savedstate-android/2.11.0/lifecycle-viewmodel-savedstate-android-2.11.0": {
    "aar": "sha256-F2FwfB3e4AK9l+GgiJpQFvfNa9jgtrBpvLqLJSPWNyM="
   },
@@ -1132,64 +1383,64 @@
   "androidx/room/room-runtime-android/2.7.0/room-runtime-android-2.7.0": {
    "aar": "sha256-gxC5uhAWRr14+d1lpciujIIXG8+oNB/GRok8nozJqFA="
   },
-  "androidx/room3#androidx.room3.gradle.plugin/3.0.2": {
-   "pom": "sha256-6xc4UPo9yKhtHi1twCOUZ/3+npxkzb5m0PVKOUvMkK0="
+  "androidx/room3#androidx.room3.gradle.plugin/3.0.3": {
+   "pom": "sha256-IR3DSpcK0m1GUliW9CkiRfpyPFPDQJ8E6wzKI5ZYWgs="
   },
-  "androidx/room3#room3-common-jvm/3.0.2": {
+  "androidx/room3#room3-common-jvm/3.0.3": {
    "jar": "sha256-i77GUB/cRNxD4B1KpDsrUJwVfDPqG9IROZyk+CMlLcs=",
-   "module": "sha256-QZXCPj9hFhUCyochQgO1N12fpzzDRq3x91aI7f4WHB0=",
-   "pom": "sha256-g5sTSQAVWvt36h9LoPYaZV5wddlm4+RD5ntgeVL7jZg="
+   "module": "sha256-FpInr+k+Wb9ZxDfbOsSDnxlLp5/D+MrlbRlADuswzQI=",
+   "pom": "sha256-p/HCYyHg0oECTTBvhUkP6DecoFivXNW5OTsAbyTrts0="
   },
-  "androidx/room3#room3-common/3.0.2": {
+  "androidx/room3#room3-common/3.0.3": {
    "jar": "sha256-CCM2YSe8+A/jBgWS5wKleltuKHIdHN0+RshwvwR2dyw=",
-   "module": "sha256-T6y6EMoFMyKLpdqX9/FYsHj7KD5TkppFSQixD/cKVko=",
-   "pom": "sha256-uyekltUzzwcQPwvDtXQjq+HW7CWFdkGs0HWSnvLwLOY="
+   "module": "sha256-Sl+Ic/5a1hMgCvLc1jb1NNLfNFM3db13XPp5xgFF1Uw=",
+   "pom": "sha256-Qw4gK76ocrNKCBZIO6R4wYFFPVGMrt5Q9A7TSSxZ9Yc="
   },
-  "androidx/room3#room3-compiler-processing/3.0.2": {
+  "androidx/room3#room3-compiler-processing/3.0.3": {
    "jar": "sha256-1hIpDl3hvtwdSUmW36Cs4qcrVHXhOccjG+0j+7BO9S8=",
-   "module": "sha256-605KShA2CbxmII9htMDjB25vlsXzPd8UeorC5xCipwA=",
-   "pom": "sha256-uoq514AKf/M4PHWxBgu5elAxtgCnKP2FmxsmqqUZ0rg="
+   "module": "sha256-/pVDI2/js4RLwola8+31W9NQMPp8keGyIGCf+ScFKW0=",
+   "pom": "sha256-1to8epzBkdIf9Nk7zgXCyx0x7OK8jtT/vsbDpeCn+TM="
   },
-  "androidx/room3#room3-compiler/3.0.2": {
+  "androidx/room3#room3-compiler/3.0.3": {
    "jar": "sha256-VHWKrt4GARus8AuXV9AJqvxtBB/q1Cc8UFzDEzwpsRE=",
-   "module": "sha256-qi5qFI88zicbuzZ+QGF6k1Kc2ZOCrb9hkT/bm2Qyq8w=",
-   "pom": "sha256-0uvUxbDYHN8MpzxRrOQlUTMFHPg6KbEcjfHsOVE3kjY="
+   "module": "sha256-0ZMSFF3A1XzzQMJfpGRZj+bLQlVX8pq2OavFiAgfd7A=",
+   "pom": "sha256-c4ThOfco1zU6LFb1OqWQoj9J8bfP1nm4PAHhv2mSp8I="
   },
-  "androidx/room3#room3-external-antlr/3.0.2": {
+  "androidx/room3#room3-external-antlr/3.0.3": {
    "jar": "sha256-P7Ur3wf1JpltqNVOR4alda6OUweJV5K1O4muA/jbhbI=",
-   "module": "sha256-F1Jhc2nmB4E0H4TGqub5Z1xYduQCP1UxQ+ufiByA7Go=",
-   "pom": "sha256-/yr6XFa0L83g2RjbsziUTF0eceaLsTqO+QJrD0wQNM0="
+   "module": "sha256-v0nccDSYozNvFOb9payLUFbC4RHN8eH11LQ6oWDXtsc=",
+   "pom": "sha256-pSDrGaiU30DtlFrhW8nqX208HRzAm1P5J1enX6N4Qvg="
   },
-  "androidx/room3#room3-gradle-plugin/3.0.2": {
+  "androidx/room3#room3-gradle-plugin/3.0.3": {
    "jar": "sha256-HlhgO219cXPO+Pj0Cb1034Lwf6fJNp8mi3KYPJHW7fQ=",
-   "module": "sha256-1J5rM7brfnxa1R5JDBAGehDwXHUec/J8D7UpnFZO2bE=",
-   "pom": "sha256-zNeJvYcKegH6hZfWzaiyq92mPdfTzUQvoG8QHO5eFIQ="
+   "module": "sha256-DBFyR07S4hYb4h3QO4pzzcgNp8h5DtiDX9LA7qCCoO4=",
+   "pom": "sha256-/2wo8g7lViIbHCmgIVEh9Tw1ZApuY3fk94sXK72r0e0="
   },
-  "androidx/room3#room3-migration-jvm/3.0.2": {
+  "androidx/room3#room3-migration-jvm/3.0.3": {
    "jar": "sha256-mqoCKcvKbOxLmeu8R8YcjxEx+NwTjeWLlrKAtLrXAG8=",
-   "module": "sha256-8SqH+4zSbA0KjfwLihlQ+6Pjaud9hMoE+juI2l9W7So=",
-   "pom": "sha256-jO5f7NG3L8EWxkjQGzyOY2bplthYwtG1W33ebJzVJrk="
+   "module": "sha256-CkgNEMhoYj/vqaEBXpr4cNx+qhfpBwQ06sD6SPya2r0=",
+   "pom": "sha256-9J6DyyYONgfNcjv8ah0YGuy26k6FfN+GWgVLJHKJb+w="
   },
-  "androidx/room3#room3-migration/3.0.2": {
-   "module": "sha256-oho1xUmwwcNdpsP2kFfMboQcEyY0tPXYt2h6f9FFP6w=",
-   "pom": "sha256-mOko+1EGe5FJku4750ofLDqc3o3PQzetCF1KLygjLJs="
+  "androidx/room3#room3-migration/3.0.3": {
+   "module": "sha256-5XuEDwXK9IJAqroqBVAsjN9/0qVFwX3oDQ5ug1v8hnw=",
+   "pom": "sha256-WA8/XdSUMS7HysHrEedEQoPB2F6UgubfcadZKGd7T2Q="
   },
-  "androidx/room3#room3-runtime-android/3.0.2": {
-   "module": "sha256-w/BphyJOle+kBQ1gpaH5GL34W9/huoDLICAWTFwX9K8=",
-   "pom": "sha256-B80lN0u1HTx2kDoHvWAL5jTrqO4KzXox5lv887ueaFc="
+  "androidx/room3#room3-runtime-android/3.0.3": {
+   "module": "sha256-VttuquHpJs3v421X0RLPwUmrIKTbmeKn1GC544J9LQg=",
+   "pom": "sha256-5K+Fh53OMqdnB/Fs6FKRQV77GOUIju9pbh1XaW4Qw/o="
   },
-  "androidx/room3#room3-runtime-jvm/3.0.2": {
-   "jar": "sha256-0y7P9LmY5nTd7BCms8rOwQddaBbmZjS+DpvE7dIrOAc=",
-   "module": "sha256-9xnxhmsuRwYF4jjkHaDIMq3NYOpFfAqCtEHNRTK5Jjk=",
-   "pom": "sha256-YQnYwHxSLeBlh389iKf6BlHGjpWzZZ7J+wEDfzbti/4="
+  "androidx/room3#room3-runtime-jvm/3.0.3": {
+   "jar": "sha256-vXBK3smyoo0gU9QvM7TmR/wu3/EwvRfoKFT1MuCqnxM=",
+   "module": "sha256-AP8W5xuFsDsy58M9X6E+5v3JUcWLnb2gp84+JpwtPfI=",
+   "pom": "sha256-O3f4ChS2OfBaDjuqobTF1QpVWOs6Jij9ekAA334PpY0="
   },
-  "androidx/room3#room3-runtime/3.0.2": {
-   "jar": "sha256-Hs41B8xWrXJXdGPfY9FHuGP9lJOYQyDS87brHlpL6zI=",
-   "module": "sha256-PcbK2Ts11f78fYaldRmOwz03ego5x6JscYCBiXqF1LE=",
-   "pom": "sha256-tl+DqtF6Uaw6pZjjhLO4MCS8CJxqNDpntr03eL5bfII="
+  "androidx/room3#room3-runtime/3.0.3": {
+   "jar": "sha256-P+lWw+TykfG9ft/1Sc4D1Xge/DSt5ZANhuooW92CaL0=",
+   "module": "sha256-KQ3miiW3qVzF3ymJmHQ/ODkSfULA/6gCzrToNOetU74=",
+   "pom": "sha256-DLG0p2AEJlBv+iAEhrOfT5K6WEYgzTMSNVLKKyJf6nM="
   },
-  "androidx/room3/room3-runtime-android/3.0.2/room3-runtime-android-3.0.2": {
-   "aar": "sha256-WNh5aPemkFfIjh+eOl81lhDKbxRoUnbvv7+XfYGPuKM="
+  "androidx/room3/room3-runtime-android/3.0.3/room3-runtime-android-3.0.3": {
+   "aar": "sha256-V3H/YrcOPeGCb/Eu7iwx6ddztZ17hGStjVBgSPC7sxs="
   },
   "androidx/savedstate#savedstate-android/1.3.1": {
    "module": "sha256-6ZSZTH3vYMBxFxko7cRaAeOwfjaSYcZp9QgtMGobiF8=",
@@ -1252,61 +1503,65 @@
   "androidx/savedstate/savedstate-ktx/1.4.0/savedstate-ktx-1.4.0": {
    "aar": "sha256-I1k5OURrxaFUoeNf3dh7gvGeKt8HIgfxFb8pqLQxwdM="
   },
-  "androidx/sqlite#sqlite-android/2.7.0": {
-   "module": "sha256-FfTsyXUFnm6dVout/PoYc8SbUSRg295/UmcX+elRgwY=",
-   "pom": "sha256-c8nX2lkNCwFsEMTDDFxyiELnWnm3cF1w3JoJdTO5M4c="
+  "androidx/sqlite#sqlite-android/2.7.1": {
+   "module": "sha256-nkk0nsr4zCqMwsEXQFZ9Rjl/5m2JLLktAcjVg7pp1kE=",
+   "pom": "sha256-bQ5bPMphpZ9q1/TQQJ6N/QdsnAEKfIOgEzBWw8R2U/Y="
   },
-  "androidx/sqlite#sqlite-async-android/2.7.0": {
-   "module": "sha256-/2ZHtVnDfTyQfVSi+WjOTgUZDK+naL23dMVwGmcVejY=",
-   "pom": "sha256-6hBKrbekefgKubDxvlEIXMBje6gQ+YMQpdzEUOAkEeU="
+  "androidx/sqlite#sqlite-async-android/2.7.1": {
+   "module": "sha256-YUDVGJMhJPvnY+gJdStOuudy58bAmpZMSc1nFYnutV8=",
+   "pom": "sha256-e4VM++aMcdeXNe1jq7RTb7V5GzuCEhTkVJySpH112tA="
   },
-  "androidx/sqlite#sqlite-async-jvm/2.7.0": {
+  "androidx/sqlite#sqlite-async-jvm/2.7.1": {
    "jar": "sha256-2nsEV0TrL5tUYtixpUVXqmoU1J3P7pc5nv0VukV2BdM=",
-   "module": "sha256-BG9fvQn7cb93vjEf3xiR3S/nom74Bjr3F47FDVK4WCM=",
-   "pom": "sha256-pi56CCMjrSPOWHF2NiLJ61aKtNteRUOwwYiP5vz2dic="
+   "module": "sha256-jpZPGSsmXrRH+LjMsERXBhSh8h4k+iLA0CcwRynEN6o=",
+   "pom": "sha256-IM1p5vjiZKywfN6xOW9QdpYvEIDT/UmY4WW2ygnuSVk="
   },
-  "androidx/sqlite#sqlite-async/2.7.0": {
+  "androidx/sqlite#sqlite-async/2.7.1": {
    "jar": "sha256-0iqlMQmZpgB7drJKo7beppNi5/M/X6Syep9BgTl+Y9Q=",
-   "module": "sha256-KPSt33UdNRNuq6AZli3ovMCqJI+vQF6m76w46m1gTSo=",
-   "pom": "sha256-KrYoTBOznISFYFxJ6W57mLwfFpZujbDTVyv0UDq5JMY="
+   "module": "sha256-2yZNFPmMYNbiFMs4eqn2CKuAa6X2brKKoZ2Xzg7jk4c=",
+   "pom": "sha256-FgRpmtAbZLbYyWAD3MrUaW6hbyY+v9aEKI7M7BUEAuU="
   },
-  "androidx/sqlite#sqlite-bundled-jvm/2.7.0": {
-   "jar": "sha256-ZuUxtb9FyMR9jKRDZCWIV3/wJ+YQs/uLZQCglY9PEuQ=",
-   "module": "sha256-UKXi5Rcb9JzIrG5wXociQMF9rKr0StkoH814hVc9g58=",
-   "pom": "sha256-juZ+yt5J3JHnbgT7gO/MuzAb/mnTZYh0WFKs0lcDI70="
+  "androidx/sqlite#sqlite-bundled-jvm/2.7.1": {
+   "jar": "sha256-ztbz2EM6cJF0XClPHkvX8XQ0mG2B39IUUUfNVxsWclE=",
+   "module": "sha256-yYJksXrFMpEtzj5xpaPMTdtoPiQAgmx0SPjSwCXJwr0=",
+   "pom": "sha256-kq9MhcWtOMGQZzSFiWEgwhIYjiWt0ATue0SpZvKs4Ow="
   },
-  "androidx/sqlite#sqlite-bundled/2.7.0": {
+  "androidx/sqlite#sqlite-bundled/2.7.1": {
    "jar": "sha256-70TFdeR4fdIoNbSt86qxW5Z/TmRJGS5IVn5HP4P7ls4=",
-   "module": "sha256-KlDoUmOTiX4qwjwY8165cMqwAMKbI8Va3HpMSYrojwE=",
-   "pom": "sha256-AfLfhZwT+KGCGTPNq95exswxO9ngJP/Wfyq/oi0yRT8="
+   "module": "sha256-tTZ+ZReCrGWWmh3d8gi6qJG5nloLPwEbLMVR+T9YGg8=",
+   "pom": "sha256-vh7hlq30nUJjqtECVLV0Cd2Fpe+zXQN8YILGzki/L9Q="
   },
-  "androidx/sqlite#sqlite-framework-android/2.7.0": {
-   "module": "sha256-tKCuJ2MoAK2ExOOmGTXgc+54ji7gXTUCP+w4iPYftDM=",
-   "pom": "sha256-hvK6vYZ6CjAnvhc8vO5iRHPGfX/WgzLfrFwnTHofQzs="
+  "androidx/sqlite#sqlite-framework-android/2.7.1": {
+   "module": "sha256-T+ODGxepJDbtLrYg7f+zKKl5kUCbUdTLGCOQarN4VF8=",
+   "pom": "sha256-ALPNWt25GLgVE/aSrx9+Hl/5MaYujxQ6bOQYhZm131w="
   },
   "androidx/sqlite#sqlite-framework/2.7.0": {
-   "jar": "sha256-b4cmx0hNAEfUQuvkaokkdzXUd6GDoy/Nh+HJBLdyP9Q=",
    "module": "sha256-c+27amSfCkHQpaj4dGOCM2QHpBb3Q0qxQ2nzQGBU6+E=",
    "pom": "sha256-mOfzdmIR3Uetz/201EahXpX2egRIxSlNRRCOziIestQ="
   },
-  "androidx/sqlite#sqlite-jvm/2.7.0": {
+  "androidx/sqlite#sqlite-framework/2.7.1": {
+   "jar": "sha256-JopMmKf2x1uEhUHN3/Im/hUQHTD+hzOyfChWOYFzwjM=",
+   "module": "sha256-rSXiYj/rHg0wktMZq8L3gM11djGFNtZZr+wUQcsz6TY=",
+   "pom": "sha256-lrMGn/71vq4WF9gT5o83M++zJlDZC42Lo1zuUf5ZGlY="
+  },
+  "androidx/sqlite#sqlite-jvm/2.7.1": {
    "jar": "sha256-em2Nta42PZak9lybb2szYbF4xB4VpPBrss1ZQDgHR08=",
-   "module": "sha256-vkKNC4xcocsViDwV9oDZyTV6DkAxo+HzWYuhYNrHm0k=",
-   "pom": "sha256-W4kj9RrvifsDzV00SqGTp0oOzi4aa9HHit/y01zfCcA="
+   "module": "sha256-UFoamQH7AJZ6vVsxWQngd4OsXqB6dTdZsfGuy2Od8r0=",
+   "pom": "sha256-ykLk6mU/sNFEqFmo2XmFAmzY5yOjfAQOCIeSGvoR2AQ="
   },
-  "androidx/sqlite#sqlite/2.7.0": {
+  "androidx/sqlite#sqlite/2.7.1": {
    "jar": "sha256-XuRUUAIvo7fPtdEDfgXQ0zKGxl9b4EdGEYkkc5iTCXE=",
-   "module": "sha256-FsWdq4FkIGUQJACIfn+AwxEXavy09g64Llr28ps/3FY=",
-   "pom": "sha256-MaLLF88w29Al7VDyW50l4PzXkGCbIUc18PrJR4z3va8="
+   "module": "sha256-Jj3FqETF1JNwMqfTJ3aZoiZuZzxTwnq/BI7HMnzm4hc=",
+   "pom": "sha256-Z5RcHtC7lTHGNCh1ksajv0RJY15guz7To0U/xhKtMGU="
   },
-  "androidx/sqlite/sqlite-android/2.7.0/sqlite-android-2.7.0": {
-   "aar": "sha256-YWlHMftxCNQOK5/7tyryH4s94ztK8wQTDMYvQvpeAB0="
+  "androidx/sqlite/sqlite-android/2.7.1/sqlite-android-2.7.1": {
+   "aar": "sha256-H0yIh1cKHMolX9Jj3bKaNMd+7mStoc+AYt5qojv2SbY="
   },
-  "androidx/sqlite/sqlite-async-android/2.7.0/sqlite-async-android-2.7.0": {
-   "aar": "sha256-vGzhvjQAC9mlMr+meanllexGE43qEDsa9zCe3CabCjE="
+  "androidx/sqlite/sqlite-async-android/2.7.1/sqlite-async-android-2.7.1": {
+   "aar": "sha256-LbYqCuO5fQc4XgAQqjquz6qz+ooUg76yqsd+PUUCi/8="
   },
-  "androidx/sqlite/sqlite-framework-android/2.7.0/sqlite-framework-android-2.7.0": {
-   "aar": "sha256-HnQ5buoGzmbyNNqK43AqyBPVUkRkJQhXwUNZJ8GmPcY="
+  "androidx/sqlite/sqlite-framework-android/2.7.1/sqlite-framework-android-2.7.1": {
+   "aar": "sha256-GMyv3erngu4tv3YxkLx7nOj0bpXyubiN4WkkAZpMGl8="
   },
   "androidx/startup#startup-runtime/1.0.0": {
    "module": "sha256-QO/8oNbuH94yvClol+VOu8xM9KopsMUxA2y9KoJKPCQ=",
@@ -1387,48 +1642,48 @@
   "androidx/window/window/1.5.0/window-1.5.0": {
    "aar": "sha256-XeLUiqV4QC9G3rUpSpVc7mLwx9jBhA72Jvx6+4q+Ivk="
   },
-  "androidx/work#work-runtime-ktx/2.11.2": {
-   "module": "sha256-Rln3oMOpDLRwRQYpx2V15ADdVqp7ed95J62vuuvBIME=",
-   "pom": "sha256-4j2Ywx5QSGGLS+WEoOM/MKxCc5T70sNhLdhQsvH/po8="
+  "androidx/work#work-runtime-ktx/2.12.0": {
+   "module": "sha256-fAeGdjgXKrjY6YWEzFiSYRT6EN2qmpWH4UQDoBJxU4s=",
+   "pom": "sha256-8Z0tf86zbOB2+Xd+mSTMBkPaYpGL+7jkqnGnL3maKJo="
   },
-  "androidx/work#work-runtime/2.11.2": {
-   "module": "sha256-3wU+aD5XOgibs1BT4WtaaIQVGBtRBGHk2wzgg75Q/T0=",
-   "pom": "sha256-8HA0l+oMbPTDskLvm6ptjMKMGUVj+VNA5X8O/0rinuQ="
+  "androidx/work#work-runtime/2.12.0": {
+   "module": "sha256-lFgLZTCcwxkCD8GLtBNrA1rqLgwgpEij3397JYqQ4pY=",
+   "pom": "sha256-aFRNTtcGIlLtxcvCVAs+BxoxqwRbrqAXxmhMFQ01c3k="
   },
-  "androidx/work/work-runtime-ktx/2.11.2/work-runtime-ktx-2.11.2": {
-   "aar": "sha256-H0kISDUI14DRndtv80XHVnIyc4hJnX3bt90N1rWIp1M="
+  "androidx/work/work-runtime-ktx/2.12.0/work-runtime-ktx-2.12.0": {
+   "aar": "sha256-MonNQYwVF5/QpOYcSYWmkd2QBOM5S6ujmWn4CK42LXg="
   },
-  "androidx/work/work-runtime/2.11.2/work-runtime-2.11.2": {
-   "aar": "sha256-ftVdMI9y0nS61ysiTVaPcK6CuWjeQK6jFGVoj7XAjVw="
+  "androidx/work/work-runtime/2.12.0/work-runtime-2.12.0": {
+   "aar": "sha256-qWfHdtLC/5p6VBZ50vtRzv3HjUAQ/PaPP91MV8Keidw="
   },
-  "com/android#signflinger/9.4.0": {
+  "com/android#signflinger/9.4.1": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-9syUmkCUVXkeyVHqGB9P8NtRf+a5vTSx/dmWZYyJrp8="
+   "pom": "sha256-lwtQBV5nTTAvDRH24oipGCpC7OPsGS58aZ+lSJXUb9g="
   },
-  "com/android#zipflinger/9.4.0": {
+  "com/android#zipflinger/9.4.1": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-vUigHvlWaCp6RwtW9rnDACFfRAgQZX6sZtCJ4LQsKWU="
+   "pom": "sha256-t2VRyXfcCrCeW0xLY5fkmUSxe7RY7tFT9GgJ/3Qtn9M="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.4.0": {
-   "pom": "sha256-YBSNhZde90aNKqu9JUHu0PFkVIFjS4EhTSwjXAeSAyY="
+  "com/android/application#com.android.application.gradle.plugin/9.4.1": {
+   "pom": "sha256-Dkt/BdqP+i8CUVvR1MCQVDIZqTqxr4vJFctysOUdvXY="
   },
-  "com/android/databinding#baseLibrary/9.4.0": {
+  "com/android/databinding#baseLibrary/9.4.1": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-uQuC7gXc4uH9fuO6PwRNS0994XhvDW5kKVvMebkoM3M="
+   "pom": "sha256-VI6CmqMVp2rKKXIJHFf53YBusvHAivNf9MSfx7IVgxs="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.4.0": {
-   "pom": "sha256-qyGYGb2jIOhiCy/BCAHChn/rtlpK9opEJ57FbzK/Of8="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.4.1": {
+   "pom": "sha256-xEP4YkfLBZiNKdGE0vPsqttN5tE45agPBySglwCF8jw="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.4.0": {
-   "pom": "sha256-x6VIUWpZFnZRNVqK0rensd0cu9rNi/DX6DcjQcaNSlQ="
+  "com/android/library#com.android.library.gradle.plugin/9.4.1": {
+   "pom": "sha256-HiOKfPfUtc1yyLJnLpTwL+ISnVP0bnukEwF+8n6Eu8I="
   },
-  "com/android/tools#annotations/32.4.0": {
+  "com/android/tools#annotations/32.4.1": {
    "jar": "sha256-MukCJq5Me1ntYbBmia6DVrqwgM159laUVf2SklQ5ozk=",
-   "pom": "sha256-qTOD3HPfY35DHxdNiOGrVLAbrRCDurWKdg6udzk9Ohg="
+   "pom": "sha256-T+bVyKRDJxq+mKDIAu3WmgKHZSa/lr55pM3ePinx5gw="
   },
-  "com/android/tools#common/32.4.0": {
-   "jar": "sha256-5S4JcRmjSpcg3+06vyfCVgWPtiEEFEk2L3k+/9ZYrRc=",
-   "pom": "sha256-q0bGo1JqP/2GFiBOZ5fWjxvrsDbGAcx/ZBHK1Ho21N8="
+  "com/android/tools#common/32.4.1": {
+   "jar": "sha256-ys5bKPI0IRn+Gi21uqNvi9M5GghniOBPuDJrtw1sSYk=",
+   "pom": "sha256-nQRWozh8chVwSaQ9GifMc8hZr+TS0E2sHmc4sKhuSik="
   },
   "com/android/tools#desugar_jdk_libs/2.1.5": {
    "jar": "sha256-2ARL764JV4G5qAvx+qku3DA4LXXUN0dnhMG/mRWYqXY=",
@@ -1438,41 +1693,41 @@
    "jar": "sha256-e8kFGzoewZgGMR3Laqm5un75wiyqb0gQ2lW94oX7d3A=",
    "pom": "sha256-sgmXNbk5BdbwG1LhNtE2QoDNanLG5+o74nSmxncD8rQ="
   },
-  "com/android/tools#dvlib/32.4.0": {
+  "com/android/tools#dvlib/32.4.1": {
    "jar": "sha256-/5EKc0m8fyLtJgHuSK0npsW9J7WfgsRhChLQpMRov0U=",
-   "pom": "sha256-oop5BaJQ4nSufKcoo6s8SwvtkAitx83xI3mU9yAxvi4="
+   "pom": "sha256-xY3d/0YCrfx61D9p/P2xBXCgty2HB56a4ZtrLlP+Ooo="
   },
-  "com/android/tools#play-sdk-proto/32.4.0": {
+  "com/android/tools#play-sdk-proto/32.4.1": {
    "jar": "sha256-z3e0eQgpCJ8S78ihHVNKxZzOpOjayyoeehTTYf0RBgI=",
-   "pom": "sha256-N/P9kAa/Z9ab7GKYL/jpn9NwlKL3WaWNhezpAAKOvaM="
+   "pom": "sha256-3tNRaWlAkFUaTctPL1vRgyGExTx23/cRY6T9d8rBJzU="
   },
-  "com/android/tools#repository/32.4.0": {
+  "com/android/tools#repository/32.4.1": {
    "jar": "sha256-n9QZ8zB75jOq97ArUoMlIcEwDUv5BYzug7sRE5mQp/k=",
-   "pom": "sha256-pd3QCB3GcQeNLR45tNEIbF8Jc9HVcso5rbnFK+2ron0="
+   "pom": "sha256-hsiHrd+NRBLGKyzrQib9nwUfMEraR9JCvJHDbQ3bsi8="
   },
-  "com/android/tools#sdk-common/32.4.0": {
+  "com/android/tools#sdk-common/32.4.1": {
    "jar": "sha256-Dvg/XyEvL86DAKFnuiVtHNgeTNpq3IaPcCWo290q4U8=",
-   "pom": "sha256-op54qbU8hJQN1+o2GXe9DoMo3LyvO3zj5BZhOKKlDao="
+   "pom": "sha256-VoJUyLMYjIxw6Nh+kgcaj/RhL0OtfKpXlLNWY8Cs64g="
   },
-  "com/android/tools#sdklib/32.4.0": {
+  "com/android/tools#sdklib/32.4.1": {
    "jar": "sha256-0Lvg4DFVp73ZusA1Z7ayZ5f4GnePVdXq3D5x56CidDQ=",
-   "pom": "sha256-vpumml4p3z5X6bCa5SJK7sGU4n2ogTlmp91A3wmcHqw="
+   "pom": "sha256-DFfgkLY/3KRpRkrqV0FfVPqbMBNF7OGIgB1v+eTE9dI="
   },
-  "com/android/tools/analytics-library#crash/32.4.0": {
+  "com/android/tools/analytics-library#crash/32.4.1": {
    "jar": "sha256-ecDn1TMmMbutPABYaF6QJwpMLjB8twTZMfr8DY+wOtg=",
-   "pom": "sha256-InxHCLcCKTB0tfJW5sf1EvhLYVlq0OmAGKTYg1Iq4wg="
+   "pom": "sha256-vrdE+y1OvpHoVaNTTYbPJTlBarVDxDgPWGDiLS6ydys="
   },
-  "com/android/tools/analytics-library#protos/32.4.0": {
+  "com/android/tools/analytics-library#protos/32.4.1": {
    "jar": "sha256-VKky4VWeO0po39DVLyK89DaALwY/72yzIAP5HH3UPGA=",
-   "pom": "sha256-mjT5N6ZSy7Jdgy+lZdirKAJfqRNShkurhf5rz5+yTyQ="
+   "pom": "sha256-N0kPbtTY7gwJBIGItlU9wXmNcmbT2B+ztsnt/+QVnEg="
   },
-  "com/android/tools/analytics-library#shared/32.4.0": {
+  "com/android/tools/analytics-library#shared/32.4.1": {
    "jar": "sha256-bR6f5D0n/BqpnleSKFkFx/jQgdlnR6rbHnbMCN/9tT0=",
-   "pom": "sha256-//d+01bLsmWod9JfbNSpPR4b34T8cItlyDBAfcNZ0kg="
+   "pom": "sha256-4+OipBhorclGL5zmPFZY4WFZ+1ZtPVz7BD0rhaY0GjY="
   },
-  "com/android/tools/analytics-library#tracker/32.4.0": {
+  "com/android/tools/analytics-library#tracker/32.4.1": {
    "jar": "sha256-qbAtqsMtD1kIpepi+9FA+dOmulE61xhn2+77suK/3RM=",
-   "pom": "sha256-9bwF3xr+rWR2MqYHkdcekmujAlElV1e9b+IezOX3H0w="
+   "pom": "sha256-yFmnQnQGs1z2vMzgpBSR9s9VxZe4sanbyErXnh+/HaE="
   },
   "com/android/tools/androidtest#android-test-engine-result-listener/1.0.1": {
    "jar": "sha256-BLWMlW3NGg34fOsw7/RUEsUx88oKsm2hmjhjZThvjAM=",
@@ -1490,67 +1745,67 @@
    "jar": "sha256-N6ev7nmfY0mXOBo/9XcaWLNjmVXvn7IOBIQN//FzSHk=",
    "pom": "sha256-+v14ViNTNvMQOg4i4mtahxelSJh5CxcA401l1zT/yAM="
   },
-  "com/android/tools/build#aapt2-proto/9.4.0-15978811": {
+  "com/android/tools/build#aapt2-proto/9.4.1-15978811": {
    "jar": "sha256-W83XH954Y8aMZ+5Kac+GIG+9Oi3mb1o+RiXOX7Tq0rU=",
-   "module": "sha256-LFQF4gyCnpVFunvRqKX+Bw8kKdxTiBIoeNzXshHMnZA=",
-   "pom": "sha256-xlebmGEZkEfCabVfesvZsAbk4QyuA32sdlo0T6wclik="
+   "module": "sha256-WgW/lm5byqJG7IEQgadcmqrYJvtuwmW4MZswpxzeQpU=",
+   "pom": "sha256-C4QT3t9c16H65tjwrjJF/9YDVHeNdi3+fWcKrbo8+Aw="
   },
-  "com/android/tools/build#aaptcompiler/9.4.0": {
+  "com/android/tools/build#aaptcompiler/9.4.1": {
    "jar": "sha256-4q2jI2kkULb93bPpe9ZZXAONelgIN3scDwtjrieS0t0=",
-   "module": "sha256-Wd4rxQwWbLBoeYBdwtFChPWvD8n7l7CmL4YpmaIlYOw=",
-   "pom": "sha256-VLPguWcC+tql6ypogOQShKNWzXTtp2l65TUH910TR2o="
+   "module": "sha256-kMsHgHWkdR4DAWLCYAF8L+tFYb52TB3M1lUaQynDTHE=",
+   "pom": "sha256-g/tZDdsTpqxHuQJYUotNxlNhXqdaYDPE42C+Av9ogOM="
   },
-  "com/android/tools/build#apksig/9.4.0": {
+  "com/android/tools/build#apksig/9.4.1": {
    "jar": "sha256-euLlmAx32FPjUTB07nyCK73NzeFmiInRf6p/6LyKqCE=",
-   "pom": "sha256-3tu22Ha6+7TPbUpWY9nOyXZnLG9JJF/2Njiles7kbnM="
+   "pom": "sha256-1R/l0d7EqHPc+0oyzz98Ex1bIYOSa2sdmsbIeO4ir6M="
   },
-  "com/android/tools/build#apkzlib/9.4.0": {
+  "com/android/tools/build#apkzlib/9.4.1": {
    "jar": "sha256-SxYYnuYKY6srBN363k6FHIWX+tkXkjxNsUBsEFckEH4=",
-   "pom": "sha256-7eGEWiYznP4MqOb+cOukSkxr+5BV7WqIKVVg/VGqC6c="
+   "pom": "sha256-5k/iNg/XMcVJ4IrrIcEKD2bRArgtKSyf1GX6lih6zLM="
   },
-  "com/android/tools/build#builder-model/9.4.0": {
-   "jar": "sha256-nsN9nWGIyErztKeBNLWkLnya7hzeAWnRPhVeHW7oFUI=",
-   "module": "sha256-lo0stT7ndEWhDNuE/cCIAPAfiYVlyJSNxUw/GGZyj+w=",
-   "pom": "sha256-59Gd8IUJaPiMLKPJBapQzG89pv6uIyx7KiGqWXElks0="
+  "com/android/tools/build#builder-model/9.4.1": {
+   "jar": "sha256-b8rjzzj6BsSy1eq+VhbI4PXJ2oZRLLmx77tpsvgBm2A=",
+   "module": "sha256-rldEzRgAdknd3VuqfWNxZ7TnCpVAY3k/xNeH+tKZBOQ=",
+   "pom": "sha256-fs4Xw6eDwZux3SnUmQPxthMjPU4zRWPPgID2B0CEdsE="
   },
-  "com/android/tools/build#builder-test-api/9.4.0": {
+  "com/android/tools/build#builder-test-api/9.4.1": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-0s6SU5r2D9ECWw1jO2YmJz6z2H+prY6RnDjtUa/IJ2I=",
-   "pom": "sha256-U2jFsxgR9DOvic39SQy0B8Cpt/a1T1saqE5o4e57tj4="
+   "module": "sha256-JCe72KS+D9sWWcC1NF74qiZK5tcXzMQygDFFPKtNx/c=",
+   "pom": "sha256-0qVFgWblyBCmGspUUKEpV2twMj6mEt+p6ydPE6pehZk="
   },
-  "com/android/tools/build#builder/9.4.0": {
-   "jar": "sha256-3McSbOkHergRO8KVGOaOQrBascntBTufl/RuJXOWSF8=",
-   "module": "sha256-0sJIhUQLCtAf1bJfDAB4OXEfXDtyCF6ibjN9/gviJwc=",
-   "pom": "sha256-92Ww/zo95ZmP7mEQ6Em6GRQC1ZSx/F/q2kkupi3AB+c="
+  "com/android/tools/build#builder/9.4.1": {
+   "jar": "sha256-OsbM6OmqpCaD1mzzsNELC7ROQPnepKTbUSSB6FgZe3U=",
+   "module": "sha256-9cCZD4Y5df6hXpbPmKifXOP593NS466ME3GTEEOsPmI=",
+   "pom": "sha256-f7/NGEuOqdVTi7q4e12X3KUpGH4w6FN8Tg569kjiWsg="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.4.0": {
-   "jar": "sha256-erGMPp+I05NrcU6OIQKW7RxFiJppeUXxnZHyKvbh9KQ=",
-   "module": "sha256-RoP4b7I4054Ci1RKosEFlTIQBSuUl+o0MKXkWyxp1GM=",
-   "pom": "sha256-/jSYCjmDOQwpnSsK5y4upUx/F/zJIGJLhiJ76ROtAmQ="
+  "com/android/tools/build#gradle-api/9.4.1": {
+   "jar": "sha256-8plsFBwrNt2KAgdTlferw9KnpkjWsI+GdwC6iNKbGOg=",
+   "module": "sha256-4zN+XNuV6Pakfx77I7avIWtR+9fHA2y90dvCohRZ/FE=",
+   "pom": "sha256-50rozh9btpie2qmX9LcGkW234lorOz5pk3mWagR5aog="
   },
-  "com/android/tools/build#gradle-common-api/9.4.0": {
+  "com/android/tools/build#gradle-common-api/9.4.1": {
    "jar": "sha256-X4zrFzgDdwfRZvebE73gUgJKY/xSuK0RrSy8eA77uNI=",
-   "module": "sha256-Gr5hQyFZtAPxs4ebtvNjEQRL1uynn5Y1Z3jDNR8dDZ8=",
-   "pom": "sha256-OMZM6MfXd6eymzoR6rO7n7c9EI33QhwkX1JeJx6K4Sc="
+   "module": "sha256-P+zcaqlKnGC0g2wCKa3wIMRP48q4j4AVtqv3nfUOBxs=",
+   "pom": "sha256-9wm1iXxEMriAxEKybXQjzYvjNyFCch2Eo16dubjNqCA="
   },
-  "com/android/tools/build#gradle-settings-api/9.4.0": {
+  "com/android/tools/build#gradle-settings-api/9.4.1": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-FZxgrU3O+m7bi5c/aJ9urCw4i8My0qUo3bCFPHTOIJ4=",
-   "pom": "sha256-rLxzzrVs4ljZp+Rx+RyipZzrzUh93BDCWlVQpxoxZoI="
+   "module": "sha256-B31CYHz5YbSU3XLzAEbRN6EBj6jyOka0Agdc8Oia6FU=",
+   "pom": "sha256-olFwzvg4EIwwCTNGMUlf12Nf60EVO1zdL7HLM1lz9QE="
   },
-  "com/android/tools/build#gradle/9.4.0": {
-   "jar": "sha256-YGohNtKR5puhjJshZy/2LeCvZcHrOp9pwOfaakkDSMo=",
-   "module": "sha256-7wjAbYIjgG+Gtr5QvXscZy+YdWpe3bzDF4eS9ujLSHQ=",
-   "pom": "sha256-d5iufv8EUwmZFZSwL/GU37h61YK8p1jIFppIMT/RE0M="
+  "com/android/tools/build#gradle/9.4.1": {
+   "jar": "sha256-QCH6bqdrb6wHbdC9rLs+G3bDHzO2w5LhpJouQgchlr8=",
+   "module": "sha256-zLmbwAVhI7YU4aN2x6eE5pWx1QJc2pA84VGsIsPeHa8=",
+   "pom": "sha256-7n0p59Qcs4ncZbAlGP+oyAbFIspWVRBpTrjuja1/k4o="
   },
-  "com/android/tools/build#manifest-merger/32.4.0": {
+  "com/android/tools/build#manifest-merger/32.4.1": {
    "jar": "sha256-qK3hNSPM8yif20lG/PI4MdLqyK2LIW9jp0hQ1GzcjdQ=",
-   "module": "sha256-WgDNnjgFO4nh/ZUDGO/bO85qSDkxJxBM/dHY411fCVw=",
-   "pom": "sha256-uU7UiT7EnldbeomaUFtIeRluk7q0rGmMKPI8Vv/SjGc="
+   "module": "sha256-g4KF2Jsl22Up2JSwMRLxFEF9H4qwEISCsfnYjy+KFqA=",
+   "pom": "sha256-DDVP3Y5U0h37Tro+kDNgcUSPVa8sfocBp2qeK5m6Lz4="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -1562,59 +1817,59 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.4.0": {
+  "com/android/tools/ddms#ddmlib/32.4.1": {
    "jar": "sha256-rXtJ/AfKNB0gX7frF80GEKGM0WeOVba0qGm73uP78OM=",
-   "pom": "sha256-nR9Rb6A60IZjejMu58ErS6beSfYD+tN4j86zeX3eNqc="
+   "pom": "sha256-GwF4+jcw9nQeNwqz+oM8zMHSjnE65J/Cym13kmFznig="
   },
-  "com/android/tools/external/com-intellij#intellij-core/32.4.0": {
+  "com/android/tools/external/com-intellij#intellij-core/32.4.1": {
    "jar": "sha256-OqbtPBDTxEum0udZdcsFIwhRts6BjOY/INf/u7w83ao=",
-   "pom": "sha256-lYQMsPT3Y+CS8O15Uu2KMpRVcQQ8a20/aSXgOhwknsU="
+   "pom": "sha256-KOTC3Zq731vWMESf19/Rz/t/BF9X873h82TOdMQLZv0="
   },
-  "com/android/tools/external/com-intellij#kotlin-compiler/32.4.0": {
+  "com/android/tools/external/com-intellij#kotlin-compiler/32.4.1": {
    "jar": "sha256-92BezY5RV/HfaJlR4PIA/3zLCxRD6MSrNaWVyxzNyIY=",
-   "pom": "sha256-BKqJY8ldcf6KWw6Z3ayxrLuzE1D8xaDfKii8uaixvrQ="
+   "pom": "sha256-Q7go3tiMd5RMY7WT/PTjiR4dQiUzb9RP3zvXD7p/y+g="
   },
-  "com/android/tools/external/org-jetbrains#uast/32.4.0": {
+  "com/android/tools/external/org-jetbrains#uast/32.4.1": {
    "jar": "sha256-kkelmLXNvTLtYY8xKx3WTS2yR9h///5VZtMTq1Wfhuw=",
-   "pom": "sha256-EbdvQSJ0fou2tzXMY7kd+j8QbDh7fmCFVhcjYio5BuU="
+   "pom": "sha256-is/FFztXZV47JJPdI4V1i+DmtaBfno8jesywqdwLUK0="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.4.0": {
+  "com/android/tools/layoutlib#layoutlib-api/32.4.1": {
    "jar": "sha256-JNnQh3qVbr1uWGZAFHvGvVLOkE8OardAvgiZJx41RUM=",
-   "pom": "sha256-TJ1l+l5kfJSy8piVbROofWM/FdHjmwfGME5KMXXBCIg="
+   "pom": "sha256-hdAcQuiqZjNM4DQ8ZJ8HNloNRHxncqhgihE6evlCQM0="
   },
-  "com/android/tools/lint#lint-api/32.4.0": {
+  "com/android/tools/lint#lint-api/32.4.1": {
    "jar": "sha256-5qbgJEtamjJVgMCokBuU4aizfgzKcDD1/LBhhvf0a2E=",
-   "pom": "sha256-kJRKP3shR5BRoyhTFUkOXq8gKaJiejYJIHmM9rKSS20="
+   "pom": "sha256-XeuZfNq7+iL9TL/02tPesoZQfDwBHBfOwCNftG6TYEI="
   },
-  "com/android/tools/lint#lint-checks/32.4.0": {
+  "com/android/tools/lint#lint-checks/32.4.1": {
    "jar": "sha256-YeawqQ1v6KWsXU2FGfsRNP0GT7uhJSXc/AjOS0P/0K4=",
-   "pom": "sha256-FdRayEiGkuy+EZCtwc7erjgiBQJt1fYz62CqG/B6OWo="
+   "pom": "sha256-sERGSL80AfQVer3ir+eTRijY5UKSG4TY/QX1JVU9k+8="
   },
-  "com/android/tools/lint#lint-gradle/32.4.0": {
+  "com/android/tools/lint#lint-gradle/32.4.1": {
    "jar": "sha256-6PjtBjt6YmKMjd5pt0L4qG3Utzo3Gs69FMeyHDBiS2M=",
-   "pom": "sha256-BgI4BmUp4mleRBFV+GQ6vDTZEwMkjc8p11jh/4o8Hpo="
+   "pom": "sha256-K24se1pFmxeXAyfmq82lbMoYyLJ6t6nB6hdxX7ek6eU="
   },
-  "com/android/tools/lint#lint-model/32.4.0": {
+  "com/android/tools/lint#lint-model/32.4.1": {
    "jar": "sha256-gawfA/OQ8KqDCNOJqLvkI4+b2EP/cFVW9oVk9u4lfPE=",
-   "pom": "sha256-x0X0pXANFahsETibjnxM2YUzM+xDHrdHwU6yD+shi2A="
+   "pom": "sha256-oQdgrn2waG1ZqpZDupazHRRz746IfK3OhRFd4KpoUK4="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.4.0": {
+  "com/android/tools/lint#lint-typedef-remover/32.4.1": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-ZPqY7JoVeFnjKCwBQ4rzpGZvVS9FCwZ3D5Lc1fuVp0Q="
+   "pom": "sha256-gSWj98hDAtVGGNVnByzmrNe7KCUbPXuz2T+Afyb/WrU="
   },
-  "com/android/tools/lint#lint/32.4.0": {
+  "com/android/tools/lint#lint/32.4.1": {
    "jar": "sha256-6FxVLVmn1p5/RJvQSoyGhz2hpDa4xgFcQv+FzlrP40E=",
-   "pom": "sha256-pHUk7THWkRqqlAmu+VINTkm5m6RIi9jBsLiI4tSrLiE="
+   "pom": "sha256-2GUc3MWZMu5d1+7g/FRx3qwvVwP1tP5UpFRExBEAWuw="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.4.0": {
+  "com/android/tools/utp#gradle-work-action-api/32.4.1": {
    "jar": "sha256-1HBWbNGp+v/OiPtCnHNcLcKlHQi7YyPKjs+gKmgo0q8=",
-   "module": "sha256-2lUsBCd7nyytYkY1o1BWlcnfRDK9LH3Vj6muv/3cU9s=",
-   "pom": "sha256-+g+12WKQUKTMfcmx2e8KQtvYGsG+AH03PbZC/asMtok="
+   "module": "sha256-vLS2tocjv4z0Y1zw8fbKVrK3Zjgojyj/0jAzaPg31kc=",
+   "pom": "sha256-hHhB9gu2WQYGXXjdmeGX9HYYUtRdRyd7qIs+bu+zE7c="
   },
-  "com/android/tools/utp#gradle-work-action/32.4.0": {
+  "com/android/tools/utp#gradle-work-action/32.4.1": {
    "jar": "sha256-DA8xRyEBD8SX6I+68xMfJ0tDVv529WmpS8RDqhCyeq0=",
-   "module": "sha256-te6hJg7Pg8nip3IMxXo5nSHlZ1nkxODXBdZ0C1ee+6A=",
-   "pom": "sha256-ocF1HWWabSQ1Eyr0Qvl1KTPtniUNH+mwqzxOKgJ9LUI="
+   "module": "sha256-7Uvrnc9Fwi9HKr/ZbCXODLYXnVqN+jP86uyFEMsevig=",
+   "pom": "sha256-HgiAfmI5ptl2LB7sDz5ZyIlrrm3O27iCLhlpyZzMpQE="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -1640,13 +1895,13 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "io/github/ben-manes#gradle-versions-plugin/0.61.0": {
-   "jar": "sha256-mJ8+SRowHTvbWPAAas4bbZaErlgqnJQTn/Ts7BAuL0E=",
-   "module": "sha256-G0LzF0nBL+yVnhrcoNx8JhKdSFfDpDpSV+zjbsz/IIs=",
-   "pom": "sha256-VQGnKdnO2QESPQhj8ASaUGhP8L6M3dZeg8ZAdidBSBg="
+  "io/github/ben-manes#gradle-versions-plugin/0.64.0": {
+   "jar": "sha256-tkGy5+maInkamrST1eQbL6yVWMJ9LL4lZz2jxAQkqhI=",
+   "module": "sha256-ZcaSxn0mw6BKpcgQe1fcBTWnSou6R6BITEqnGVyKbMI=",
+   "pom": "sha256-gJsgkIKiwkmHnyWPBPxGVxe5Jq4lqOpUJDkj0UG9oyM="
   },
-  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.61.0": {
-   "pom": "sha256-WVYFYj1mllFw0+LCjVqbI3eflzrk+AXy8ztzkBOsp4M="
+  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.64.0": {
+   "pom": "sha256-ls50Ilh7bGzNvwDkRRq50J5OyGiO0tOrJ9jj1hD/atY="
   },
   "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.7.6": {
    "jar": "sha256-Jfnf6D/ujRJAisqUyLWW0uvbczFzD62BXVRwzLkqrrA=",
@@ -1792,53 +2047,39 @@
   "ca/gosyer/kotlin-multiplatform-appdirs-android/2.0.0/kotlin-multiplatform-appdirs-android-2.0.0": {
    "aar": "sha256-uRGCzwx3t9BqwAtvlc+v28rT09uaZr8xuxKTC0b09KM="
   },
-  "co/touchlab#kermit-android-debug/2.1.0": {
-   "module": "sha256-PTX96AWuxv0Wqm5CsaLzDGgvvOx3Tm12YRbe8tzQE6s=",
-   "pom": "sha256-NYv9620vxczOcluG9tEeMDUUf3P+EQi0kqJq7hnFJlg="
-  },
-  "co/touchlab#kermit-android/2.1.0": {
-   "module": "sha256-NcVcObKiKiIqskFvYAKZyJ1Yw7wRX/xi+OAJ3u5prCk=",
-   "pom": "sha256-QEC1Js97SAg4Uk4WoTQvdnG6uMaHDeWlJ3L1NR1RbVo="
-  },
-  "co/touchlab#kermit-core-android-debug/2.1.0": {
-   "module": "sha256-SmbpuYMCzXPSUgVgpFtC+1AuRIcnc6ifqSKBYsM2+3w=",
-   "pom": "sha256-buAIP6qf7d/O/w7lVuxFgaMd5Aiu3i1GPjrfLbQuESo="
-  },
-  "co/touchlab#kermit-core-android/2.1.0": {
-   "module": "sha256-X+k/0c82jnuRGBwi6pdh0DFSVgRafEcG41gdJWFRPUQ=",
-   "pom": "sha256-hYBZ6LfjBzx6TORAcgoZ8bXNJ6YVB12jTnC1jX8mg0M="
-  },
-  "co/touchlab#kermit-core-jvm/2.1.0": {
-   "jar": "sha256-o7+Kg6Q1Pz3UcpMjsojt0bfwR0x9MlHhYbJBodBwVDo=",
-   "module": "sha256-1XB+LtLHU5Q3bjQXEux323nhpW0ouMa/Bt9AJiDyotw=",
-   "pom": "sha256-EbvK7nunAWJYi3FA1uqBGdUArrWoka2w+SJNHYrOfYU="
+  "co/touchlab#kermit-android/2.2.0": {
+   "module": "sha256-bKEotbcLaZ7/tZnvQyVbqlmd6gt/zviOich6j0p8qVE=",
+   "pom": "sha256-NHzc02WoCLfqhqzp4ZAIGObRbSnAgyOKhOVfz56AdHQ="
   },
-  "co/touchlab#kermit-core/2.1.0": {
-   "jar": "sha256-I+HZ6s9suxI+J71rHzp/SJ6NefDt0A6xg35YgnNKWv4=",
-   "module": "sha256-GFS2DlFXadp6mK9ctAzr9SqBmq5VibhMewuxRkCL+eM=",
-   "pom": "sha256-hByDSKnOdSX6ljgb8O7UnLaOCtiK97ag3dJAXT9RSNE="
+  "co/touchlab#kermit-core-android/2.2.0": {
+   "module": "sha256-ei7gw2FFPqGy7HP+5y6Mn0sEOFVxGDiimEnpp17Rjn0=",
+   "pom": "sha256-Z8NoYrIIIafZdPWg76bw1TpM2IiVdLOoA2Band1uETU="
   },
-  "co/touchlab#kermit-jvm/2.1.0": {
-   "jar": "sha256-DHD/2yCQVAb9oWyCZYhSvIEyjma3FAF2CWDyEHKTL+0=",
-   "module": "sha256-QQvKCBq8Vr6kGtToDwAlhRIFi49hDpyDqFXwC6tVpKE=",
-   "pom": "sha256-Fg7hxMN89WSMVGxyofD05wgoGmrZYOwNkiFq4pB8lFI="
+  "co/touchlab#kermit-core-jvm/2.2.0": {
+   "jar": "sha256-mK+zbTfUUjvxz+xtDVFLFTZXgv4XVlJj5ndrGeTYeXk=",
+   "module": "sha256-aD+zv/jKOJNjz6vVjgLeSUVNgSYVjYDZdtjfkZbMmzM=",
+   "pom": "sha256-w8Qat6hRzVYqQqPhnpLfrDstOs6gfo8KUWE/0+Q4s6M="
   },
-  "co/touchlab#kermit/2.1.0": {
-   "jar": "sha256-ZgGKM6VfvPiP4jZLXQyk3m8bgi0n+25lgQIfC5nkmnw=",
-   "module": "sha256-j5+C8LO6FjpyFoyjtNDIreZjiYWlSHCmrmxVSiVoDMc=",
-   "pom": "sha256-LttgVDFR0D1gnKQZd/mAyiPCauXJZUdfBIEsCDsWLFI="
+  "co/touchlab#kermit-core/2.2.0": {
+   "jar": "sha256-SOJctZVaEoSRPeDSyC1Zq+i28o/iCWs+z3rxCq2mBtc=",
+   "module": "sha256-LrQ2yeJb/wxPGaVx3BllRS50pJaaSmO3kpD7tU12bww=",
+   "pom": "sha256-3JQJ8o1qvhVghIA8mek6TT9uGuwUSCDj5BudFAZAWGg="
   },
-  "co/touchlab/kermit-android-debug/2.1.0/kermit-android-debug-2.1.0": {
-   "aar": "sha256-/CXcJ5JOmeNNvcKUN2yFDwZ4L8SQ3lySEnY57bqVUa4="
+  "co/touchlab#kermit-jvm/2.2.0": {
+   "jar": "sha256-ytbqeIZDchueylynfZ5oPpIO7EAH3Ae9Uh7x9fBUh8Y=",
+   "module": "sha256-iA0ZJp0FQ0vViCm9AMSmGUgxLxsP8s7P9B2ECdjNJ/M=",
+   "pom": "sha256-h3/oe7kcP0zLla4QbcYdysOisQd6yGY54k4bwjOloIM="
   },
-  "co/touchlab/kermit-android/2.1.0/kermit-android-2.1.0": {
-   "aar": "sha256-smFeJdqT8yKlaNKldAB8q4CZOjAAbmlzi8g5+Z5aQBE="
+  "co/touchlab#kermit/2.2.0": {
+   "jar": "sha256-WjLjTxHs18/5brsEFuK8MXWE8mCowlt0CDjKKVo0e/w=",
+   "module": "sha256-Jpq4ZpLFNRh1NMbCWk8sFe8eIXjHzv6v88c6cf5co+c=",
+   "pom": "sha256-R+4auWwlUSqrxudRK+QOtonRALJ7Na4Vm/gAs4NJodA="
   },
-  "co/touchlab/kermit-core-android-debug/2.1.0/kermit-core-android-debug-2.1.0": {
-   "aar": "sha256-Bw6RvhVuf/SIXPPXBc4h1B8czxC9cPv3oIFu5wFsSA8="
+  "co/touchlab/kermit-android/2.2.0/kermit-android-2.2.0": {
+   "aar": "sha256-m96XIupxVxZgCEmd3+/Um9jFbrxyq4j647L+YWoWgtw="
   },
-  "co/touchlab/kermit-core-android/2.1.0/kermit-core-android-2.1.0": {
-   "aar": "sha256-4d5az3Azn+MG4UEZMLnLZPswa8EYMJ9n4MMXYHFzc4c="
+  "co/touchlab/kermit-core-android/2.2.0/kermit-core-android-2.2.0": {
+   "aar": "sha256-S7FWZZdWYzou3yEfvgi0z40SS4md/maT6XD1F9N9B70="
   },
   "com/akuleshov7#ktoml-core-jvm/0.7.1": {
    "jar": "sha256-wiy2Ye78deMAB6GwjTfE6ToVf386lQpHglFjLAr2BQ0=",
@@ -1933,16 +2174,16 @@
    "module": "sha256-1JvlTnf/S5YQ3C8ij4HcBlaqklvHJYj2JFjbWZiVCVE=",
    "pom": "sha256-5cbZkBgl3gKJ5J0tt1A+A546FmCq2sY3Oyp2zd9eZRM="
   },
-  "com/github/hypfvieh#dbus-java-core/5.2.0": {
-   "jar": "sha256-nfrdZb3+whVMzyMDn5rmI53GJXNbkzZT2UA+EcLJzxA=",
-   "pom": "sha256-GTBdbengYm1EEkidGEWINcnc/vap8otSg8LT5mHvhl0="
+  "com/github/hypfvieh#dbus-java-core/5.2.2": {
+   "jar": "sha256-3WJbpZpjK30F1xLynuBFUXNtWE0PbEDR2KCeq67cnPA=",
+   "pom": "sha256-OoaQO8j1CnZwydZuZfobvfGfS/qRfHHKCBN4MTQdBoM="
   },
-  "com/github/hypfvieh#dbus-java-parent/5.2.0": {
-   "pom": "sha256-KbHZo4gNB+vRrLYrYIOITOENP7OSvpBV1+MkEff3fRw="
+  "com/github/hypfvieh#dbus-java-parent/5.2.2": {
+   "pom": "sha256-Ct2MW09CoM6fPZcpGROsX5vBeEfVfrXGXvqOsaTKRjU="
   },
-  "com/github/hypfvieh#dbus-java-transport-native-unixsocket/5.2.0": {
-   "jar": "sha256-7+uC/s1uF25en2P7bWd18ZwZRYS/AB/VeaGltWC78GE=",
-   "pom": "sha256-MsajaJbCn5N4fvGpql7lEG3kQ/5DO7WswCUPKutXsmU="
+  "com/github/hypfvieh#dbus-java-transport-native-unixsocket/5.2.2": {
+   "jar": "sha256-YXT4JW+64zVUi+deVxZwQsv657r7RCKVxW6n84Rm2mo=",
+   "pom": "sha256-CBNMrdwq4VngeDlOFNALuYrRtq+Fof62zGTaETbnvEw="
   },
   "com/github/skydoves#compose-stable-marker-jvm/1.0.7": {
    "jar": "sha256-g7TNfM+YOWoYN+0ZnygHu0HfleHM+LysaAPbmY+6kDw=",
@@ -2015,32 +2256,32 @@
    "jar": "sha256-8d0j+K40qOkTZnI5kerQ1kmdGj6RY85VDCALAtdqhys=",
    "pom": "sha256-JlupWajhPDoGEz8EtTkWnBAY2v/U0z9TxFOrTLOG9XA="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.3.11": {
-   "pom": "sha256-FmOyWQRp5grJsiWyfoOKPbjXYuH0Wf6B4JiLRx9OCWY="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.3.12": {
+   "pom": "sha256-pxZTacjKBUz8lJbfaju7Y+OXNwOVUMF7aGGTgI1z8hM="
   },
-  "com/google/devtools/ksp#symbol-processing-aa-embeddable/2.3.11": {
-   "jar": "sha256-Q1t2gCq06NggVfgKFWkWtAO06hLQA+U9tVkft5GNvFU=",
-   "pom": "sha256-0joCJsZnsYDeqwLLhLkQ5g9JN/5ywPEJ8qbyrKWZH80="
+  "com/google/devtools/ksp#symbol-processing-aa-embeddable/2.3.12": {
+   "jar": "sha256-hi8AQvwkZ83Pd1LhWID5c5ainiRpdB3GRT83WE8bTGk=",
+   "pom": "sha256-4VsetCeoXutarZlBvw1GXiScsmDb+4DmtCQhXyaBfcI="
   },
   "com/google/devtools/ksp#symbol-processing-api/2.0.10-1.0.24": {
    "jar": "sha256-3X3eBwvlTeZse91N4ExD+0KeDGK7EypkSM+jNlOvsik=",
    "module": "sha256-v8OiFHE2oHw5IP2mGeugc8uTgcVlf++xYc/ViZSPmVI=",
    "pom": "sha256-RSj+eY/v7sCVpz6GHBIG+oJUlqDntlInL0D/yWCBTmI="
   },
-  "com/google/devtools/ksp#symbol-processing-api/2.3.11": {
-   "jar": "sha256-iIGckkNinucQyZLT79wUba4xqvu32AKc5dKdT71dIyY=",
-   "module": "sha256-sm2mrIVlHsOmXxy+iL/Vh3dIAAORZnovP33DTIkjIT4=",
-   "pom": "sha256-Ks0XjffsesaeFKJsPRNLEqcNuo6ULI4vbREs26xN3WE="
+  "com/google/devtools/ksp#symbol-processing-api/2.3.12": {
+   "jar": "sha256-/H0RzqO82HNYnIkUrWMgvch3vOFMx8L3FzlGRq9WvTc=",
+   "module": "sha256-mf7tMRRqDo5trlgoHCarzSZqqkqY6Yp0tLOx9qgHEpA=",
+   "pom": "sha256-/kmgYMYfMckieMFKVTOPJtM207xXiLOR4C5k1y8NoPc="
   },
-  "com/google/devtools/ksp#symbol-processing-common-deps/2.3.11": {
+  "com/google/devtools/ksp#symbol-processing-common-deps/2.3.12": {
    "jar": "sha256-MFEKQ2TgKIDOL78MTw71ZN6tOBju9PwFAMvO4j/DYq8=",
-   "module": "sha256-FwT4uQCakuRI9j9HQmMLGpnouM6DOd+F2/wyTh0ACOw=",
-   "pom": "sha256-h56kOnHr48I8XfjPL8+2rFab/J05+0binPhk8v3yivE="
+   "module": "sha256-SBurTa+w4wPNYSaEJVkd59AQ/5+6n2wg7TEEsrBcUBs=",
+   "pom": "sha256-j2IpI3nKfBy4xoptw429HSXMihahEbXZe0WNsREsh5Q="
   },
-  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.3.11": {
-   "jar": "sha256-igBQJpW3xEoZDBK5tU1maHJLeqWD9I+WV/q0N/vPj7k=",
-   "module": "sha256-kxMMmhpj43phdiEoLp8yA0uRQwNG+qY/2kv8zYdF1G4=",
-   "pom": "sha256-x77zF8+W6nSJSyc4wgpQ917K/9OCweN/7GcoxfXUIg0="
+  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.3.12": {
+   "jar": "sha256-ZHQGC0ABBhZUdM18mvKNs9Q5JFyvv87OZSZ61Ikhpa8=",
+   "module": "sha256-gldgZryzRaPrblJjwus436CZ+FLoY77ozxVK8Ey4EQc=",
+   "pom": "sha256-qOejRE2tugtcVKPcCaDr2yk+wzjY/Gc/fYTjnAuSYlE="
   },
   "com/google/errorprone#error_prone_annotations/2.18.0": {
    "pom": "sha256-kgE1eX3MpZF7WlwBdkKljTQKTNG80S9W+JKlZjvXvdw="
@@ -2188,15 +2429,15 @@
    "module": "sha256-uZBCyTTsx1JotnUEgJJ/8ZC3ljbOPq4ECauWn7xKbXI=",
    "pom": "sha256-EMM0mmyFlXbluDpkqTnDfOzrvMRpv1wWatpaWQTjXDo="
   },
-  "com/squareup/moshi#moshi-kotlin/1.12.0": {
-   "jar": "sha256-HENsB8FZzRrwMrt5NRpIqY5/eBrIB8/4tXEamZtWZt8=",
-   "module": "sha256-KnvKZtbM8WhVy1oKp8lRWPaIklomPv5MIEsjclSGH6E=",
-   "pom": "sha256-gwdSmAK8nLCHd24CabvdaSBG+kpz8ZDVgUpaj5JmJ24="
+  "com/squareup/moshi#moshi-kotlin/1.15.2": {
+   "jar": "sha256-XDnNd+g7ERr5xUcIFzr5aon9OwnRUBmhHaNV6D6X11o=",
+   "module": "sha256-6ddoeYIDBJSDyuIM4wDO3/Ibu0NL7zjH+R7mqi8DTDE=",
+   "pom": "sha256-q2sPPkQKRQndlAu6HCZlj+tGqHaZxtZSZ+n/lsnRsDA="
   },
-  "com/squareup/moshi#moshi/1.12.0": {
-   "jar": "sha256-7pCR4dGlkm+ptN8mQsH7e7lq7Ahjm2IZwZ4LhyTUJHU=",
-   "module": "sha256-uGqTFURxITGVpEL4XKBG55oAHG1EbEHU0WiTbahW6+I=",
-   "pom": "sha256-YbyUJDqTc9mUini25xAAl161EPtvf0aoHq/N3TgeR3k="
+  "com/squareup/moshi#moshi/1.15.2": {
+   "jar": "sha256-dn91ksbGHraTVJom0zPBIfU4OCa9KHuJmGeqMm2uVeQ=",
+   "module": "sha256-2VLG3ZGntCbD8KUe3D986zSQrAH/GDAVJ63+x6eDfdk=",
+   "pom": "sha256-MXodP7cFQDG/6QzKibECSQH9m5/MqZFmws54U7X8e9k="
   },
   "com/squareup/okhttp3#okhttp/4.12.0": {
    "jar": "sha256-sQUAgbFLt6On5VpNPvAbXc+rxFO0VzpPwBl2cZHV9OA=",
@@ -2208,10 +2449,15 @@
    "module": "sha256-NYGGUUPL51VuGXW+TII4NKe3dVNN6FbQs1XHevlGAns=",
    "pom": "sha256-ZFdxK/ff36DRslowNgAojDSh/4YT1VwkyMmbzGMwHdA="
   },
-  "com/squareup/okio#okio-jvm/3.6.0": {
-   "jar": "sha256-Z1Q/Bzb8QirpJ+0OUEuYvF4mn9oNNQBXkzfLcT2ihBI=",
-   "module": "sha256-scIZnhwMyWnvYcu+SvLsr5sGQRvd4By69vyRNN/gToo=",
-   "pom": "sha256-YbTXxRWgiU/62SX9cFJiDBQlqGQz/TURO1+rDeiQpX8="
+  "com/squareup/okio#okio-jvm/3.18.2": {
+   "jar": "sha256-aB/tVJ0dLGNxD0LJ6rQz1kLHGvd4ur1nA1xQ+MQlqv8=",
+   "module": "sha256-1OzufC5XvTFVvvCia9Lv9JttfbwQjuMhtMe+YGKHMNQ=",
+   "pom": "sha256-lO9njGwm8Ew4CpApURdPIWu65NPxv8Qh4YMPmqxVbSg="
+  },
+  "com/squareup/okio#okio-jvm/3.7.0": {
+   "jar": "sha256-2LNa3Ch2j0OuWv5qfRqiqHi6UeC5ak8wiBHzsfWxPlU=",
+   "module": "sha256-b64CAbCuSKGWBt4Ab/6YQtjQ/CoeQ04Hhc7Ni3Wr5HQ=",
+   "pom": "sha256-d07LnSsHlLT7J+eeCHYMpWC39U+qlRm5GDxn/rRfLJc="
   },
   "com/squareup/okio#okio-jvm/3.9.1": {
    "jar": "sha256-/m/pE3j5v6ewjDhkgozkGABc8orMoS6IR+tlxWXDdQA=",
@@ -2223,10 +2469,18 @@
    "module": "sha256-FhbyEuq8tsHC0E/1yA2RMsDl9OQIxlnV7keu8o68XRA=",
    "pom": "sha256-MyCiQjaytD2xUVtWWHsYqKHN8jj0Rl4g4+GeX0/RAhQ="
   },
+  "com/squareup/okio#okio/3.18.2": {
+   "module": "sha256-H1b39IQM3g7J5kyjaphpbjs4TkVVDrLV3DrlsSvGJec=",
+   "pom": "sha256-1jho/rU77+rllElNMpv6q9WM2cbwgYsaHaq4ntIEt4Y="
+  },
   "com/squareup/okio#okio/3.6.0": {
    "module": "sha256-akesUDZOZZhFlAH7hvm2z832N7mzowRbHMM8v0xAghg=",
    "pom": "sha256-rrO3CiTBA+0MVFQfNfXFEdJ85gyuN2pZbX1lNpf4zJU="
   },
+  "com/squareup/okio#okio/3.7.0": {
+   "module": "sha256-88rgCfC2yEL7vFLOd1QsGdGdVu6ZpeVVZH8Lr8nVDPo=",
+   "pom": "sha256-H2KMRSg726uM4DwHps+3akeLjdrhgL2PNKusJz5Id24="
+  },
   "com/squareup/okio#okio/3.9.1": {
    "jar": "sha256-mcjrvEmV8p3ViwXXVYP8yLlX2yHu64xdiXM/DTSVWJc=",
    "module": "sha256-m5C0J0pa1gLdV01tS0iQNmOy3ppgufw0AiSCk9hD4SE=",
@@ -2318,159 +2572,177 @@
    "module": "sha256-MEvqtmqh3/Il4RNmKEgKqYqVLZaUEQB93LbC16dGHaM=",
    "pom": "sha256-S7hmAi5lZfKx5LvPIPZx1zTMOQqMOWU6WdYcDgF/nVQ="
   },
-  "dev/zacsweers/metro#compiler/1.4.2": {
-   "jar": "sha256-w9UwjqtNjJ5s6R7Rc7t9JJy8ODp6QixVtLSdetone+A=",
-   "module": "sha256-i8GvReYzi9jv3zueRxYu2bQFaXYuDQsoQSLSwQXgONY=",
-   "pom": "sha256-R4MBbmHvlLCKLgkx39viM5oUbj5ZY4h95kvEn65TmFM="
-  },
-  "dev/zacsweers/metro#dev.zacsweers.metro.gradle.plugin/1.4.2": {
-   "pom": "sha256-Qs6r3AeJy0jpGJUGLXHqO2K0V6pDqiL1cdiyXXc56wY="
-  },
-  "dev/zacsweers/metro#gradle-plugin/1.4.2": {
-   "jar": "sha256-mQ9uGPwHLY2hnJGP35HtoEmDH9mkUnqiO/bWYaFHaGQ=",
-   "module": "sha256-PEILjvniiHWBvTkuAdyqfDXtjgsLWdWcc0eKMRcF4qY=",
-   "pom": "sha256-YYbJH4SKKNFHzS4T6hI83/uzP2ahSFEsGy1qTIXYJyg="
-  },
-  "dev/zacsweers/metro#metro-common/1.4.2": {
-   "jar": "sha256-duDyHRG76cbLoMyd9bYOmt13+/YGQeSP/xn+IWTHMYk=",
-   "module": "sha256-h6xCz4NoT7OdKntpcMtr5N9LyZ7XgyicE2FSMNR5HNc=",
-   "pom": "sha256-VSnXLnOqemtd6EZwhaNVWRqlxPQvLCMUONW4jnxKZpw="
-  },
-  "dev/zacsweers/metro#runtime-jvm/1.4.2": {
-   "jar": "sha256-bFlp0p6tOMJyq8kD4BUIrzVN460auu2/I1uwK42Z5B0=",
-   "module": "sha256-fD2O777WJtbJ3K7ja1OJpjJ2RlxgPvGx4EATsHg4kCU=",
-   "pom": "sha256-gxQAHPs3+prQ4cRaomobwTtd48C4WYKfZnpgtn4m20o="
-  },
-  "dev/zacsweers/metro#runtime/1.4.2": {
-   "jar": "sha256-6hb50+f958KgZ+S+poJa8ciBBfyOgvQxJ3hVWbxzNX0=",
-   "module": "sha256-QBN0Pwh2KLj5aO7QXb2VaVO12aGRP2miubq5B7oGDSc=",
-   "pom": "sha256-SUkveef0jJGk5os+0i1hSa/hvvp+KXsAjnKTGbBmVKE="
-  },
-  "io/coil-kt/coil3#coil-android/3.6.1": {
-   "module": "sha256-xJ54gswZvQblucLRMc+doG7mGze2C0kSHfza+APF+d8=",
-   "pom": "sha256-Rmx2jkqOXumKnos4XWI+ep9iJPWGhSVN8+lXCi9qO04="
-  },
-  "io/coil-kt/coil3#coil-compose-android/3.6.1": {
-   "module": "sha256-N+fE1EIqFIX1QJv2ZrPtbWgNw6v7Ckxuq7edixRNkeg=",
-   "pom": "sha256-5PMG6rP6IJmaY/JRljHTUd/mUJoB2C7ihDj1v49eaDw="
-  },
-  "io/coil-kt/coil3#coil-compose-core-android/3.6.1": {
-   "module": "sha256-APmGWrF2oJGhcwAG1xS6j3rsP52hJJ2SCodZo6UtBAU=",
-   "pom": "sha256-beyFDWKqBenlBF0KHKWBDxGwvGBhCp0f1SdOhK1SIyA="
-  },
-  "io/coil-kt/coil3#coil-compose-core-jvm/3.6.1": {
-   "jar": "sha256-AsixuxHTsw5MjbfqHimSq3TtwVDwOGMwqDJWIJvZ/fg=",
-   "module": "sha256-zGhqW/DorJVh9qIfkzEEjutKx3nInYdfppW7R6neRuw=",
-   "pom": "sha256-IR5z2uDuSWIyp7E6GUk6Dq6tW9JealvJmkF+WnCycoM="
-  },
-  "io/coil-kt/coil3#coil-compose-core/3.6.1": {
+  "dev/zacsweers/metro#compiler/1.4.5": {
+   "jar": "sha256-6UJG8POvH36LNNQjj1yVGHq/acuUC/ltI51Kcx67gk4=",
+   "module": "sha256-mhURgOoCSCWTwMPaybaR0QvW8dyv2s5ov3zduIx2Rrc=",
+   "pom": "sha256-2k1ROj+NTYu4xbbzVADs5jEUdltxBN16zxXDbM7NVa4="
+  },
+  "dev/zacsweers/metro#dev.zacsweers.metro.gradle.plugin/1.4.5": {
+   "pom": "sha256-d1wqhvhHv+ocOetsbOeW0RUTMwWkChWsE04Lph50mAg="
+  },
+  "dev/zacsweers/metro#gradle-plugin/1.4.5": {
+   "jar": "sha256-l43mctWsS0AxmtuDkjYwTRVc65SfWtZcdlenKYaUAns=",
+   "module": "sha256-GyiQWVKCnNIrv2WuS+n2ZYr1QSjONerg7je0845KVqU=",
+   "pom": "sha256-wvmxD9OkynVMeKR94xSOZ0H1SCGgWxGV8pV9ZLNLjv4="
+  },
+  "dev/zacsweers/metro#graph-viewer-jvm/1.4.5": {
+   "jar": "sha256-ZMDi4/IuCU+MWOLO70APDpdwCUlgIg7f4kUtfFD/XUU=",
+   "module": "sha256-NStZWzIFNX6PL4qUHIGkgsmOqMGEXLl9YpU3p9yRNhI=",
+   "pom": "sha256-57dRW6hMDUprH8C0N+fYvxkMbBw/H7RhB4MqvG7fa9I="
+  },
+  "dev/zacsweers/metro#graph-viewer/1.4.5": {
+   "module": "sha256-Mr5FIWN7Szb4hHgeCzigQGJ/Zu7jZfWhVLOw66SuFF8=",
+   "pom": "sha256-BEPd/ACaSmihFNy1YjQ55o2AMYV4ekMV8FkA4d24vuI="
+  },
+  "dev/zacsweers/metro#graphs-jvm/1.4.5": {
+   "jar": "sha256-tbrvkA+xZvNZEsSoZRZbHm1YMhfetfU+hl9AAyNvatg=",
+   "module": "sha256-vuia91dQi3TJIk5kitcKvmV2tW8NlLuB6vJw7GGCm8Q=",
+   "pom": "sha256-gZ83wQY2gJ2cCE6F+z2evTZTuOSxZm1qVEeE7y+mWQc="
+  },
+  "dev/zacsweers/metro#graphs/1.4.5": {
+   "module": "sha256-NWtYLkdZWuWYhUIviO+m5iLdg7mTs/fCYtdNSWej9yM=",
+   "pom": "sha256-7WNgojzc8zfHa64OtUtBWEy3g1/gsq7WQcSS3XuaWpY="
+  },
+  "dev/zacsweers/metro#metro-common/1.4.5": {
+   "jar": "sha256-uJaoQVpQao/2MkVl4ZeXlmrK2TXU0ymb1LAz9I7j4cY=",
+   "module": "sha256-qDGifrZrDO/0Qj7bkm9CPKRQM4W/msVtdGx9N7m/ocI=",
+   "pom": "sha256-b9lqzNIZMn2KstL5CPlgzer5/xAY8K+ek7zt/3cE94s="
+  },
+  "dev/zacsweers/metro#runtime-jvm/1.4.5": {
+   "jar": "sha256-mri/WtyJk2745wYSMc+isDt5ayLPbi6wvyzHSGxC+80=",
+   "module": "sha256-h9gewE0c/oj0Hps7cepBfwTo7YmX4xvW55RCXe48NNY=",
+   "pom": "sha256-NRZ/Yen2cDYgwq5fbEq+tTr/IRykNvzFt4zqCw5l5xM="
+  },
+  "dev/zacsweers/metro#runtime/1.4.5": {
+   "jar": "sha256-uSzfVzglHmsxST/qtLA2lB4fiBCgGPG5sTq2KAREBrU=",
+   "module": "sha256-mtHel7acFv+hq+5yrqTiqF7J3TagTOKJ6/8VXf9V1w8=",
+   "pom": "sha256-Khhq/1r/AYX5fVROk9zJw01vKFwz88dl41NTWKhSFGk="
+  },
+  "io/coil-kt/coil3#coil-android/3.6.3": {
+   "module": "sha256-qZ/f/TbNApW2GE9Rl6wBjjPzwx0diqA12QjurE9uNR0=",
+   "pom": "sha256-jwQW9R3gU9QjCwb5Tg8c2WBrLmY3CTkQEdjkOyY8NN8="
+  },
+  "io/coil-kt/coil3#coil-compose-android/3.6.3": {
+   "module": "sha256-Jtj3RU5F2GruarNBS+Xh/TQmWkaRBBhggW/b9iiLmec=",
+   "pom": "sha256-UZ4qe1r20IR/aiJR9pCGwndRw72Vern8JSJqTth8wcg="
+  },
+  "io/coil-kt/coil3#coil-compose-core-android/3.6.3": {
+   "module": "sha256-yrg8ly97uKOcZ8Ki5rJ66DtdxDrJJP+TMSVXhbgRdqk=",
+   "pom": "sha256-L7kzU4k46Kd/s7yn0jJjymn546hqRCzn+gBBq7WBcCE="
+  },
+  "io/coil-kt/coil3#coil-compose-core-jvm/3.6.3": {
+   "jar": "sha256-AOftEg80vMk9bfrioywPeKlfxAYvdRjiqOLuGwuZUlQ=",
+   "module": "sha256-rzdf7o82x/VmdA3OqHzJxPOMiEAaG/6f+obKWie40ec=",
+   "pom": "sha256-DGjS5KlmLQL8BgDNkRPkNUzXKUfKqQrN9V35gp09q9E="
+  },
+  "io/coil-kt/coil3#coil-compose-core/3.6.3": {
    "jar": "sha256-4p6UhdCwMWXUeolpcYmX2mzRf/e1M8DJBLvlwBFhcL8=",
-   "module": "sha256-sLkktjMVIZ5tJFqNIVfatAeEtsFi2g1gKQQ8zdjpZOk=",
-   "pom": "sha256-Vh1M7TZnUEAQ2rMgJ7hdu+mkQJinBUceztB1VqqntXc="
+   "module": "sha256-4F205kGL6dFDYSQLeVw8b2s1CdNiQzHzBox9ToBiQnQ=",
+   "pom": "sha256-4UkLvf03tZ4J/xT3sJbwSAxVVZt5zulrBubI/9At6gk="
   },
-  "io/coil-kt/coil3#coil-compose-jvm/3.6.1": {
-   "jar": "sha256-7HjdXqoMQyaxl4gOXnpEwxsObaps0rhjbKfhwDLONWc=",
-   "module": "sha256-i2XNcRcFa4E1G4pXBLwL3/isfvIW5odgdxJf9JEZDkA=",
-   "pom": "sha256-U8h4j8gG3KUY/0OP6/pZJ8y5uUiNzky6JBeHFlMHmc4="
+  "io/coil-kt/coil3#coil-compose-jvm/3.6.3": {
+   "jar": "sha256-+/WxGPZZ6XQJVXVTcGTVrv+5cgB/OfjNMR+OJLIKbng=",
+   "module": "sha256-DahewjWXTuForxBDsgvADmADsnFuCVX4sK+oTs6dgb8=",
+   "pom": "sha256-0RY+upPbJE9hz03xrxgmlAZqRmiqsKyamyUs2DiY7Zo="
   },
-  "io/coil-kt/coil3#coil-compose/3.6.1": {
+  "io/coil-kt/coil3#coil-compose/3.6.3": {
    "jar": "sha256-sVlaIIOj5Aj0ShhBI5Ykgxm4OLAG+Ik5UxGyJiuJ1RE=",
-   "module": "sha256-OEClR7hU4SSClnAAQlU2aSEqjacybKNZ9DRD5RpKesQ=",
-   "pom": "sha256-w0OTT0UX3u66ud32Yl5rV0SplybUf21mmDk9Skjx8AI="
-  },
-  "io/coil-kt/coil3#coil-core-android/3.6.1": {
-   "module": "sha256-sUK6IoQmLUD4Ers5R9SWcfYzrq/dwi4O2oKwKr8IsgE=",
-   "pom": "sha256-TZHjDu1jM/CRZVpg96mE0noClsQldWSenmRebMfsP3U="
-  },
-  "io/coil-kt/coil3#coil-core-jvm/3.6.1": {
-   "jar": "sha256-FzyTueBBJVLlkIPZ1m80usgzl7bQXP+PdrmbMyzB9wM=",
-   "module": "sha256-v7kOJ5c1ZZ3uBQI4LizmeDl/sph2cCKQWGypBr5Iw5w=",
-   "pom": "sha256-EahiORnLIzgQ4j+PfCKeb3u2+ysUelrJtme8O9yOnWw="
-  },
-  "io/coil-kt/coil3#coil-core/3.6.1": {
-   "jar": "sha256-hYmSpowT970neXhOrUs3K0awQshDsY/ixEJuvTnIurk=",
-   "module": "sha256-wLkH7DrVqKWtg/mAqIlMjuFtzQnStuSV4iXHH82mDLQ=",
-   "pom": "sha256-85kYTqKzO9yLDObUmySIBslEPveBI5jN6Y1F73ODUcM="
-  },
-  "io/coil-kt/coil3#coil-gif/3.6.1": {
-   "module": "sha256-hUo1bqH5RS+v4N+hCM/AGKj90nRoNydkYWU1SOAco6g=",
-   "pom": "sha256-MloSaWQX4X39/R6hnxoJKhTYVHiFASqK0u28eH8YGSw="
-  },
-  "io/coil-kt/coil3#coil-jvm/3.6.1": {
-   "jar": "sha256-ooDTOMsipr3C9/J6yh/szDFCpnwp9c2UW9lI1bMScnw=",
-   "module": "sha256-8Lh3ERrW8ojJiYvUoAylqMQigwTKu0mSaYe1k/3V0iY=",
-   "pom": "sha256-oHoSTCMnTTT05g1pSzqEczCeweFjM243EIKB9BH2ZIU="
-  },
-  "io/coil-kt/coil3#coil-network-core-android/3.6.1": {
-   "module": "sha256-HMHyOAtXYuGqijjwx+lMuv3aSKGkyfK/ZFy9eygeAPk=",
-   "pom": "sha256-/mFRrytgkQTQbFomjehcslIxblG0dXRNQckjmwStDpA="
-  },
-  "io/coil-kt/coil3#coil-network-core-jvm/3.6.1": {
-   "jar": "sha256-t/p1OANz6W0raTVCk+s1p4nTeSGsC0r4sBU8kayHZR4=",
-   "module": "sha256-4SuD7P946QrZy9HbDruN2a/UkPz8gwdclkKcqq+KwOo=",
-   "pom": "sha256-T0NjsgtEMIjSeCilRryE5yq9sTrV2lcm7/eGAWgD+es="
-  },
-  "io/coil-kt/coil3#coil-network-core/3.6.1": {
-   "jar": "sha256-62ioY4XgK8WR8XbTtz7NrvKLAy+8udgwVLczUv6ea/Q=",
-   "module": "sha256-WLl/3rchDrOz26YOnjg3Gr0avxjw1wiPPZsS3IJ4tAQ=",
-   "pom": "sha256-2/YKSWwpTBIUT/BAsQPnLoYgYzYSlMUmuJgHUYHdsi8="
-  },
-  "io/coil-kt/coil3#coil-network-okhttp-android/3.6.1": {
-   "module": "sha256-LNAdkzSN5ttgwBgZ/Rf3pEAjUtLHur2Reubd4ybSzbA=",
-   "pom": "sha256-dine9RMvcEDBbsNy3C/aWYuGnRyQAX6TZbllnIpKUU8="
-  },
-  "io/coil-kt/coil3#coil-network-okhttp-jvm/3.6.1": {
-   "jar": "sha256-c7EYleMkgSpEA9MtbF2Mtn2tP8Px1X/7BVXaBsWSll8=",
-   "module": "sha256-IDHhpAg5EhjKBay6sqEROABmRH+nn7HRmrRHi3OTh7U=",
-   "pom": "sha256-GSKtI758Ni30ukcaoI5914wQZF3pzHTV0HUWxri5r7Q="
-  },
-  "io/coil-kt/coil3#coil-network-okhttp/3.6.1": {
+   "module": "sha256-NyoSSzsq/ib4EYm01YI0pVyUeKFoCVigNnk0R8uZmJs=",
+   "pom": "sha256-dmUGMW4A2bmiAh+o3yrMjzmtRCtQ6JBP3BBiIkZcQ98="
+  },
+  "io/coil-kt/coil3#coil-core-android/3.6.3": {
+   "module": "sha256-qGRLSJf8FTNcpzv0Zx1q550QTJt0hQdUjcUH4fWkg0I=",
+   "pom": "sha256-ydli6tO3TDUdHn4zbN5sCgY8q86MWndXSQ0LVj/hx3M="
+  },
+  "io/coil-kt/coil3#coil-core-jvm/3.6.3": {
+   "jar": "sha256-zTMSSfTLUKFd+VbRzjlw60avpZPo4Yvg91IaQBIKrps=",
+   "module": "sha256-/2sBD5PJjIWEXw9hA9j0Yhr3w9tx7G3vTiVyvatfuGo=",
+   "pom": "sha256-WJ2+tYOiPEPKLDD9TGl1a3hgUXBi8yfWpp3RbgB/ai8="
+  },
+  "io/coil-kt/coil3#coil-core/3.6.3": {
+   "jar": "sha256-cduFkMhsgneJHUbCGTT4MF5RzI3q0vMQO/S1nNC4gP8=",
+   "module": "sha256-grSua6ovca5IDPkPzUqxZO6S+tRc+T8I+5s4lFZVsho=",
+   "pom": "sha256-bKisxW4ynZCeCGFPg1WQ9DUOvVoEZMsxF+7VLY7R8Aw="
+  },
+  "io/coil-kt/coil3#coil-gif/3.6.3": {
+   "module": "sha256-sB9x6ihrfTVqS3dVDhq9bc29AN8epaz3K4MxcH73ObE=",
+   "pom": "sha256-ehfTF8828hLeD4PzyRh7MkUEsLrGASLG1YwmwDafOBE="
+  },
+  "io/coil-kt/coil3#coil-jvm/3.6.3": {
+   "jar": "sha256-qdvvtnS4pT6xjHSW12+VSFsZJw1n6NChumpmrqEB0TA=",
+   "module": "sha256-CmOwg20NDWwIntGU9HGSLYvu9M1AtpZOLbQ4Q0fCM6A=",
+   "pom": "sha256-gbxyXHqTKpKM4xFuuaZY0aR2e+bSvDmKLDitnuVnTU8="
+  },
+  "io/coil-kt/coil3#coil-network-core-android/3.6.3": {
+   "module": "sha256-z8U+uBXhTAPEJ/0a9/r1j/3shE9DqOC/oLK0cYMtb3k=",
+   "pom": "sha256-064XwflbHxPstHU4b5hfLZ5UBjyC2srlpBH8czURcOc="
+  },
+  "io/coil-kt/coil3#coil-network-core-jvm/3.6.3": {
+   "jar": "sha256-NCGZcuhxzzPUO7atcx4wfMPoDohHsEbQJLfXMEU7bBg=",
+   "module": "sha256-2r9eX5I0Rh5y0XvlQXspA2vRq2VUy5ruc054DI8C6J8=",
+   "pom": "sha256-PuIKcqYu6oBy6Ex9zvkFuua5oV3PERphazIiJe2AGVE="
+  },
+  "io/coil-kt/coil3#coil-network-core/3.6.3": {
+   "jar": "sha256-XOFjlkyCBICBTISqBZDToPpBkz/mznBbX5Jo/NRlLDA=",
+   "module": "sha256-BHiM/WEQcixl77nRUelxJj+7/u9jGfxN6iSp2WBqk0o=",
+   "pom": "sha256-VAZsxuBBOTefleniz0E/r1f33S899ImE6l4aNBUV8sM="
+  },
+  "io/coil-kt/coil3#coil-network-okhttp-android/3.6.3": {
+   "module": "sha256-+etPZRcd1EJGYfFEDKjv2Etpa+cDR5YjSjzYtWfFMK0=",
+   "pom": "sha256-bIaAJQqt7y/r/fkf0hUuPi1Y5KwTmNtcJoLRQEGtIY4="
+  },
+  "io/coil-kt/coil3#coil-network-okhttp-jvm/3.6.3": {
+   "jar": "sha256-OeIpx9ULJcRFVOvijrLdO+Gqju2E6QvQt5wNZeE7EgE=",
+   "module": "sha256-QBeRf8oMSTfl9CULiuX9kZKilP6vWp8lCxgSCmO8SBA=",
+   "pom": "sha256-vx8VfxDgf23S41FqbEhkkuCdjlmrRvHXQ2HWqDYjruU="
+  },
+  "io/coil-kt/coil3#coil-network-okhttp/3.6.3": {
    "jar": "sha256-mUDHZn3QbRihsY0j0ktKlXvXEFif66VLUNlhiEUtHpY=",
-   "module": "sha256-w/Le8G7udsu/tVdTdUBNHPi6IexMSBJGOp8Xyajg8ak=",
-   "pom": "sha256-p9on6Hf3gdCNHvKhHAEy45CLjmaGqt1/ExRXfNCglXE="
+   "module": "sha256-FzFU8xwHDVACYbCwLWc9ELKeIP35mVnWAR6URU3e4UE=",
+   "pom": "sha256-RjjnMq0yfikyoRuMH+/2UB7fwnOCXV+Ghd7FvDn/F5I="
   },
-  "io/coil-kt/coil3#coil-svg-android/3.6.1": {
-   "module": "sha256-nu5AqdMXYeSrcC4HIjylkB9nsv9KfjrNmjCS8jsZ5/8=",
-   "pom": "sha256-vZlVXHl0io3YHURWKHdd+aTkwhdBc+LeQhfA7Jh3r40="
+  "io/coil-kt/coil3#coil-svg-android/3.6.3": {
+   "module": "sha256-JvMN5HBk5GtAGq5xaG2u6wY9VkCLugOxbnvbfnrbSwI=",
+   "pom": "sha256-tv1LBFkhaaWUnbSZs6MpJ6EvVI0vkkl3VCVu48gzf54="
   },
-  "io/coil-kt/coil3#coil-svg-jvm/3.6.1": {
-   "jar": "sha256-3gLmOxYQk3VHr6STDCKstJbHLwTByRn8kyWJ0y1bExo=",
-   "module": "sha256-hF6bzxNPNbjXV/Ty7wMM8FydI1r3zMGSLfH1XvFkIv8=",
-   "pom": "sha256-bfBnWx9Mn5i75PO9MS17W6Cbrvzx5R+gFm2rihaJ6k8="
+  "io/coil-kt/coil3#coil-svg-jvm/3.6.3": {
+   "jar": "sha256-aCbO9U/BRIbUcXbYufhjNTnHOMPrj/LlWEylQUTzIFU=",
+   "module": "sha256-W45L4xuNEZ378EQBIoBPFArjc7PTUhxxJINc7NCxRNQ=",
+   "pom": "sha256-V4sMM/Cwq9t8pe/nvelaTbD9sVBJquZkw9gJDQRJc6M="
   },
-  "io/coil-kt/coil3#coil-svg/3.6.1": {
+  "io/coil-kt/coil3#coil-svg/3.6.3": {
    "jar": "sha256-nPQVc1SJs+ZVuVP9aXnAFt+Qzw0TCB+LIypdlkuO4WU=",
-   "module": "sha256-S/tON1eLrdlXt7EIKjJYFDjVmRtNeqhONambX8cbizE=",
-   "pom": "sha256-fTJYk3JEaZVN+ulKPspUk7ikmKTj7G9zEGPVrQigtAc="
+   "module": "sha256-s6VTpiIRqg3PxzRploQkisaHQ+s6Uf5ybL5xY01Yo5Q=",
+   "pom": "sha256-0PN+vqr+QC4Tby7aDt6YkyKRBQcLR4SBLmwqVAOxwVI="
   },
-  "io/coil-kt/coil3#coil/3.6.1": {
+  "io/coil-kt/coil3#coil/3.6.3": {
    "jar": "sha256-MH4XVGUDoLcAa4RB+jyxsl89/wBfYyW2soB36HkBnu4=",
-   "module": "sha256-7gTNlRtKjPZsix5PgT5OglLvkTBKrRs8uYVgxJMtidI=",
-   "pom": "sha256-0BoUuj0WtAQAl6655zaDbj2KNxW2yvEAdRgoI1GX1i4="
+   "module": "sha256-WMzbbfdnY/6bHxjIcnbqZNoyycw52emP92C+QjwTqHs=",
+   "pom": "sha256-mU3Vkeru6DkkqSGQQUbYwuSyr8RsMquLyLKERHn8O+o="
   },
-  "io/coil-kt/coil3/coil-android/3.6.1/coil-android-3.6.1": {
-   "aar": "sha256-g8xehKYJbJ180QI+K0Me1o/iRrzKDiq+7q9mOgtqAGM="
+  "io/coil-kt/coil3/coil-android/3.6.3/coil-android-3.6.3": {
+   "aar": "sha256-imLw+euXoztzt/PLDhY6dWEUr7hIDRp++iKcvNDD8/o="
   },
-  "io/coil-kt/coil3/coil-compose-android/3.6.1/coil-compose-android-3.6.1": {
-   "aar": "sha256-pqSrAHAZMcA9en0GP8FJoKKl7+4CoUS8xb1W8vKUhOY="
+  "io/coil-kt/coil3/coil-compose-android/3.6.3/coil-compose-android-3.6.3": {
+   "aar": "sha256-iOwPM2TnZCYOqBne6DFJKOq4O2kwKc1S0qPYli9sDLA="
   },
-  "io/coil-kt/coil3/coil-compose-core-android/3.6.1/coil-compose-core-android-3.6.1": {
-   "aar": "sha256-MbSTCMzW2sBgOCM2NZAOSPexy7iVi+NDrRqb4BjeLPg="
+  "io/coil-kt/coil3/coil-compose-core-android/3.6.3/coil-compose-core-android-3.6.3": {
+   "aar": "sha256-POYJdR101jKA9H2LMhmYmO6Y7ZVn3nHzbXViawzWYNQ="
   },
-  "io/coil-kt/coil3/coil-core-android/3.6.1/coil-core-android-3.6.1": {
-   "aar": "sha256-WghC1aP2ECb0PpjsqEJWcrIHZa57Y1B3qMrAi/NiV24="
+  "io/coil-kt/coil3/coil-core-android/3.6.3/coil-core-android-3.6.3": {
+   "aar": "sha256-UhioFoWff20PVoGt/yWwJZxeaZ5ssTlq29azLJSxJxQ="
   },
-  "io/coil-kt/coil3/coil-gif/3.6.1/coil-gif-3.6.1": {
+  "io/coil-kt/coil3/coil-gif/3.6.3/coil-gif-3.6.3": {
    "aar": "sha256-5TxXeyTBfVYTcQBWqtZ4X2OPaa7e0pE8Sxkw1k603eg="
   },
-  "io/coil-kt/coil3/coil-network-core-android/3.6.1/coil-network-core-android-3.6.1": {
-   "aar": "sha256-JIKMhxcZfEZR34Xk09XL5xh2ueYUJMDKPbbt5U7TPaE="
+  "io/coil-kt/coil3/coil-network-core-android/3.6.3/coil-network-core-android-3.6.3": {
+   "aar": "sha256-GAgTxVglukCFmGdSuzNJS7m3Hkq60j7bbjgRJUKv7T4="
   },
-  "io/coil-kt/coil3/coil-network-okhttp-android/3.6.1/coil-network-okhttp-android-3.6.1": {
-   "aar": "sha256-NWXm+PrlASk/+a9QVli+ORNIvbiElBiikaoB2g3MhGc="
+  "io/coil-kt/coil3/coil-network-okhttp-android/3.6.3/coil-network-okhttp-android-3.6.3": {
+   "aar": "sha256-+7mdybITog7xUyQ3kDRtcZqxxSOOvuBIBnWgLwDCmeo="
   },
-  "io/coil-kt/coil3/coil-svg-android/3.6.1/coil-svg-android-3.6.1": {
-   "aar": "sha256-n5ep/r/3zVnq5ba/bQNvdy9cGmNJGGG+nXWNuF8Xibc="
+  "io/coil-kt/coil3/coil-svg-android/3.6.3/coil-svg-android-3.6.3": {
+   "aar": "sha256-Le8wU0fX5EnHDTmwsK2FJB6l5Muusb6Qt87pImu8kLc="
   },
   "io/github/kdroidfilter#androidcontextprovider/1.0.1": {
    "module": "sha256-Yr0DpoiTACCwevVi8YDE5HAZRvhjx++mITlp3IHKWDg=",
@@ -2542,119 +2814,119 @@
    "module": "sha256-r47Cbzag83hN4HfkIUgh96EVS1RuFZEba3YZmzNqPIM=",
    "pom": "sha256-ybI+IQltbdj+K3ATr0SlejCwIm+xAtwvGWNF02vc+Ng="
   },
-  "io/ktor#ktor-client-core-jvm/3.5.2": {
-   "jar": "sha256-PgPXHFxjcNEo9IPPY8/mJijVwNGxrF5F2+Kmgl5pavQ=",
-   "module": "sha256-5Wd4i2WHWCiih9/Z1mx7L67a0YP2rH8mFO0/b8y00Qk=",
-   "pom": "sha256-OCnQqtatf187nXfKa97h3Vw/OJrItwSXp7EjCYDPP3o="
+  "io/ktor#ktor-client-core-jvm/3.6.0": {
+   "jar": "sha256-fcmjx2v0P2cugzGq0eywaGT2n0ZKsVF8JO2KOMhvgS8=",
+   "module": "sha256-6hn2X9eEEesDBZIVnuK9JCcMW8GYqmhuuABnL5YZB3g=",
+   "pom": "sha256-tdFO8HInNj20ARABVlVFuFH9XPJZtjUXdWINjG2wv2Y="
   },
-  "io/ktor#ktor-client-core/3.5.2": {
-   "jar": "sha256-NYl86DJjCk4z8EFpUbiyYDpd6zvmUpqxeoUEPPASRjk=",
-   "module": "sha256-IcCLNdRFVpQZMFgldjUiCS4E+9su9eOvQ2e/B47AzXw=",
-   "pom": "sha256-ivRBpkstvC5MHwCNsqt6G9QglV4GH/iUQaDAViGbKCk="
+  "io/ktor#ktor-client-core/3.6.0": {
+   "jar": "sha256-UMyt4eV02UZgNAe+cAuIuUqGX0cxHtgzdOeiTlf2elc=",
+   "module": "sha256-0qI3nsPfiQIuw8Q4FhENH8VZ1jV6pTMXSS1m2VNlj44=",
+   "pom": "sha256-4VXLLxrZC24jGKqKznGGAPia/xc1a7kExCdzcvg7Nso="
   },
   "io/ktor#ktor-events-jvm/3.4.3": {
    "jar": "sha256-DwShuDgBMaFOlwW/HcvJ3yMvEkFTP8W40avYMHR93KQ=",
    "module": "sha256-eeEIV/SWgUg1Pei+2HDfZqifPr8d6K4LaM9ff2T2+Gg=",
    "pom": "sha256-9UhK45rMTWxivK2R+LbzroYqxrxoaemh8s8bo+7jalA="
   },
-  "io/ktor#ktor-events-jvm/3.5.2": {
-   "jar": "sha256-dxLtHVFxYYCpZm/ojaXF7w5JEjSDrizRSuPpJS7nEUg=",
-   "module": "sha256-+sTDeXDiLRbWTbZodoRPxUjkUSPcUGqJOR5FR2drWPw=",
-   "pom": "sha256-3pbDg0qvmqwqhSGPIJGoZxKnjSrZ31BfsceliQaQQPI="
+  "io/ktor#ktor-events-jvm/3.6.0": {
+   "jar": "sha256-05YvSkJEEC0e+LhLIUKf/Ca+NRK18flsYHJlyhzsXAs=",
+   "module": "sha256-r/Qp2SSQvt7j6gk5FBO0IO7qPfAeUtPzhUF9SxmCwO0=",
+   "pom": "sha256-8NKgRA+lMlSezEMyekrdLu3tUUsUzWJQzY7WX2nTrnk="
   },
   "io/ktor#ktor-events/3.4.3": {
    "module": "sha256-iFOMVNRUJlYsI/dtPg0Xh5dQu2dJla0gERa4UrAIhdU=",
    "pom": "sha256-AMiqw04HLRxxjWn5e7Xaejg0YvaNiOoMHFp+3kd95+k="
   },
-  "io/ktor#ktor-events/3.5.2": {
+  "io/ktor#ktor-events/3.6.0": {
    "jar": "sha256-y2t/GV/ZyDsXJxL7E2i7me5gHCM66+/7nt8XK2oQKkA=",
-   "module": "sha256-E8ITjdOBvsYoXxcKGqBf3XM6oVF2AR1WMOVSQzcqQVs=",
-   "pom": "sha256-2dBbwHE8A1CJXfc4Re0v0U+Ip8BnL7K6xw8dULpxYDU="
+   "module": "sha256-6tOLuZiwqO/X8aNt1xeF6Quo7Rz30sNcEVEuOcggoSA=",
+   "pom": "sha256-2pmoEJEbbVQ3qd84B9t/hpbXserTkJtQMZgOfzcPwc0="
   },
   "io/ktor#ktor-http-cio-jvm/3.4.3": {
    "jar": "sha256-8ElYQSa29Nouk9fUMzYpYxLiqI1dUmPx0dJPG41m/zo=",
    "module": "sha256-ySfYy+G12KCFyJRlS4rLwJoHkn0cGhxjW1VtN+NBTFQ=",
    "pom": "sha256-JZ9NsLXMSaR1c0v3hIehFaGS6S/AmJHhHhlhqmiaDwM="
   },
-  "io/ktor#ktor-http-cio-jvm/3.5.2": {
-   "jar": "sha256-PIej47NomUpIXi9i9Zy+IgHXZwlAGLcm6B/76bSXZVQ=",
-   "module": "sha256-kH8fGOehtb/tmI23iSsTYJTHAnilCTkXDqKsKO95teM=",
-   "pom": "sha256-MLo3kP6ddRV9OmzmhsRgYUX5e9Hd2XWdNpEpdkLXFRE="
+  "io/ktor#ktor-http-cio-jvm/3.6.0": {
+   "jar": "sha256-TKvoPLNn4KgH+Eny1DE7neVjz/zsDSYoRKeD1RpHc40=",
+   "module": "sha256-ZBrgsYjxZJnJQh29JCJd5mrTK8XZUPqrhXvRVAe+/Hc=",
+   "pom": "sha256-YW25swlvmctXkOl2CtTWZX2YkFJxYM38yx6sgrXEWy4="
   },
   "io/ktor#ktor-http-cio/3.4.3": {
    "module": "sha256-bJGF/f35izzYbLpwez4NoUr7ihTePe20hccafwPMyuU=",
    "pom": "sha256-62gfWQOGEvNs8oXWt6bpyuWDBCTwrPmaAWUUu8nYjp8="
   },
-  "io/ktor#ktor-http-cio/3.5.2": {
-   "jar": "sha256-z+ZRVd4Smrx6O5bfYsizebK7Tj83ER+IQ8Fb8O+1Qc8=",
-   "module": "sha256-Jir8yxjcNckKTj5CqUpS0DjNg7P+4PXs22YzPF1EEzQ=",
-   "pom": "sha256-KEOq++mO0/BjjMQtRcYw7W/PtAU+P66zzz1Tg1W1pbA="
+  "io/ktor#ktor-http-cio/3.6.0": {
+   "jar": "sha256-Nln+vYEghtF8QN3chYifHY18Nx6bjPqOFsZfPJfVZQ8=",
+   "module": "sha256-y0fGq7js7y6z8gZNmFYHOQjMfBO38fSYFGBV16c8ZOo=",
+   "pom": "sha256-TGV4ALzCILP0I5LOhY599dqSRfbuoADHJnqExHR/8Ww="
   },
   "io/ktor#ktor-http-jvm/3.4.3": {
    "jar": "sha256-sxNMLGxJvMl0ekJCeNByPtuiSiU7NkUOq8x/pWLirak=",
    "module": "sha256-gq5sIoutescyEwStMduZdvPP0zOPOazWtPNIKEAkvpo=",
    "pom": "sha256-wdL9ezT+PT/mFSZXkZJvIBeAwfUHJk1uodKk3AHdmsU="
   },
-  "io/ktor#ktor-http-jvm/3.5.2": {
-   "jar": "sha256-avyAdPYHMu1gzZBKPlK0aphCWzWhuURtLPpFfy7mO0E=",
-   "module": "sha256-cisd1GB8hrsFzsancIirFuug+aB5VE1usJMJ6A9ruZA=",
-   "pom": "sha256-DXHI6rXj+kD1Ow60WucRYFuxBWLbVWdfUYcNP+KrLvw="
+  "io/ktor#ktor-http-jvm/3.6.0": {
+   "jar": "sha256-KhTLFgQ2sTTBB5Nyeu7TBVrnAU/xcMef+82Qsm3ZDeI=",
+   "module": "sha256-hYeosEhOMMa8BbQp62GFxrkh2kuYcQBNYWlWKQ7OdTA=",
+   "pom": "sha256-yK2wycb4uDVjxQm96F8OVTvpwpkWR5wN69LxtTs7pQs="
   },
   "io/ktor#ktor-http/3.4.3": {
    "module": "sha256-N0VSChyPVCRmCovRJ34JlqH/Ehp1aVJmqR7PEti5/iM=",
    "pom": "sha256-TRz1iMxd+vLlf1+yrnMjxA3pY22q2/5lLofqmPW8VkM="
   },
-  "io/ktor#ktor-http/3.5.2": {
-   "jar": "sha256-Hf1GUk4bvz7XtPUjdlTYcY+RGGRYgoQlX7bLcv2FsnU=",
-   "module": "sha256-LVImlZNGRAeVM9tEwjm+WtYU/b+XUDWYOjY5SWnWeq8=",
-   "pom": "sha256-hEwLmtymxHJS7/uXhP2s21Cv27L6q5hEffkj+wZImUY="
+  "io/ktor#ktor-http/3.6.0": {
+   "jar": "sha256-3IzYSwpZLvYJwJzWUjUWxMbSxqbySVTMKkHt0Xjd4Dc=",
+   "module": "sha256-ldziJMBreLbVjtrzSfxJAaTiQnVmueg/S0LbcaF5cf8=",
+   "pom": "sha256-wV6O4Ahi4Nc3M30pMFMCRw+ZyQC5EvxtpmLeF/Hi6yk="
   },
   "io/ktor#ktor-io-jvm/3.4.3": {
    "jar": "sha256-RdpGKS4cKwWAxIfrp2fX28tQRg3y1uiTf0PoddkrRN8=",
    "module": "sha256-nc98up0ZHkVwxE1EP5TWCyhJiIkc40feWWBXocNsppE=",
    "pom": "sha256-LtT6ft1CHFIGV2/wlOXwHodDjonSYqVOZZmSMlKGCWk="
   },
-  "io/ktor#ktor-io-jvm/3.5.2": {
-   "jar": "sha256-uZC0MZtxEhj7zuL5jh3PKJoloXGUg3mS77W5cLO2xkw=",
-   "module": "sha256-tk4XinhkcQworIWiOi9AHHlz1f186AI9aaqbxOWnCik=",
-   "pom": "sha256-IJbnf8HMo6gNk4QClGNIhRtBPTqR3BQ4Rv5i2jBpLPA="
+  "io/ktor#ktor-io-jvm/3.6.0": {
+   "jar": "sha256-dCatF1mDNGBQfucGXxcIVBDcezIIGh2u6Mkc9vQOJXw=",
+   "module": "sha256-TWHr+VLuthUAxMEuEqXyKMWM6z0cD3q/OjHFBk24aMg=",
+   "pom": "sha256-Wz6P+zwhuyomzLbIexbjDKEeiGgA4kM9IhDVU5MS13U="
   },
   "io/ktor#ktor-io/3.4.3": {
    "module": "sha256-//2lHn3hMeIpcl+0IVMSi++p5rkRNAmxD4gZ0ehhdi0=",
    "pom": "sha256-vqyeo/zmS0cuMVI2afPLIX0xnqs8qd5LHq26ZBZV1Jo="
   },
-  "io/ktor#ktor-io/3.5.2": {
-   "jar": "sha256-1O7MEIKpqCgOph3Z/PdTGa7XGqTlmm8cRrK/+s4dapw=",
-   "module": "sha256-jYyiWyCU/a75BQ5fAVbJfamBaUl3ZaBvXxvlqwoMyiY=",
-   "pom": "sha256-egddBpj08lPqsBiULP7O1cJt4EeCHlMUolcCEIWeEg4="
+  "io/ktor#ktor-io/3.6.0": {
+   "jar": "sha256-MqdQ7TRqH0SXqidpbmjKRet9KUw8q6CPMI13/jErM5U=",
+   "module": "sha256-DtHquU0NkqvbxIW6IkDuiN55VFivPIEjH4otHuiBLsk=",
+   "pom": "sha256-QZTAodMp5NT4/TATas1s1ese8Qt8aUrdYq27a667zAU="
   },
   "io/ktor#ktor-network-jvm/3.4.3": {
    "jar": "sha256-pro+Kta7OKI7CPCO3DLjpgBArZUsbDqeCIctXZbdi0U=",
    "module": "sha256-3wYcaZ9FR9LhGCepP0+I/lEfDK6/hXNOAU32gIkiqKA=",
    "pom": "sha256-T8kNVYjgG5tXc+5MG6C9r80a1mLksHtXWLBMTR38FZU="
   },
-  "io/ktor#ktor-network-jvm/3.5.2": {
-   "jar": "sha256-8dlm+vXprfkDqWhID2waQiPVllg6ly67rz+h/X+b510=",
-   "module": "sha256-cdkgxBtzep9wlsdvj7XzadvPaMXf5+P5CcuijMFL07Q=",
-   "pom": "sha256-oTdS54LS+mr2fVlbo9/1NZuOe/b5K7SJKjXT83Ut5ZA="
+  "io/ktor#ktor-network-jvm/3.6.0": {
+   "jar": "sha256-dGp1EUbWGGX1HW3Vaxjj4Ppos2WHVh7hI/985zDYxZA=",
+   "module": "sha256-5+lnPIRuOAZm8eHBb+DnI9gda01BBILka+ksCqx3E/I=",
+   "pom": "sha256-nvyfr3K7WXnKVSoBEbvr3pOzZfHo1yMMdrCZm1VI+aQ="
   },
   "io/ktor#ktor-network/3.4.3": {
    "module": "sha256-Mo0KmmgMefqIDSvcGGBNuOB3U2sT/lb2KM/ILbRWAxw=",
    "pom": "sha256-9HGimig98gDhJT/vCsw+yOMPGtSyFLFvWnQJy6zzZko="
   },
-  "io/ktor#ktor-network/3.5.2": {
-   "module": "sha256-Qmohe+8iuGW1LQYAIS8s+nKARil27OVMHeN/3X5AwsE=",
-   "pom": "sha256-8/+oqIvLu6poHERIAT1VgtTUbq2yzq9vvcvxAl4vJuI="
+  "io/ktor#ktor-network/3.6.0": {
+   "module": "sha256-1Hbx5Zd4/TNYSRc9sy2QJ+qvOJPoXNsNh/WwYF3hJpo=",
+   "pom": "sha256-7CfyNTYgzsYkszhtYS9YHdP0yZ3p0jC9tsbolNz8+pY="
   },
   "io/ktor#ktor-serialization-jvm/3.4.3": {
    "jar": "sha256-WH37qUYnL2W0El/QpoJCxC2E3jn/wrguN7q/N+QtaRk=",
    "module": "sha256-1tWshNysj1H91xB5cm0Wec8XSUxIF9VEfmY68pGgIMU=",
    "pom": "sha256-23rkKbgpGlRXi4djqD0LJItBM64l6HjibDUGIHbluCo="
   },
-  "io/ktor#ktor-serialization-jvm/3.5.2": {
-   "jar": "sha256-t8hdCHFM456cF6I1A43m+cKxIeX7V86QxaNJpl9h6fY=",
-   "module": "sha256-CQtA2Ouf+GIu0BJUuDsGb5M08E07PEn2FCHqfJxbl8M=",
-   "pom": "sha256-0M4BAEnK4tLNr/KZF0p+5hlt2bAmKFlzoQy4jMiboPQ="
+  "io/ktor#ktor-serialization-jvm/3.6.0": {
+   "jar": "sha256-1n9Gz2T4yXouFNTVwMGkvjFci8EovMWDcMBxY2PCWNs=",
+   "module": "sha256-G2L1VqjjrwAlYauPo3GBOf6HuqU+t94yPWShJWBjMe8=",
+   "pom": "sha256-J6YoU9d4/MAtM+zmHhKzfNuwrqZZZ7IPZSpHTKD9gMs="
   },
   "io/ktor#ktor-serialization-kotlinx-json-jvm/3.4.3": {
    "jar": "sha256-MoonKE5M3A0VVCFrfkrPhZ/jsM/UIcwgdcQ8E+PHYSc=",
@@ -2678,10 +2950,10 @@
    "module": "sha256-T+4wl1yw6S4NYqMkioF0sfB7uI62DF1laKNRJedWCPs=",
    "pom": "sha256-4upPJ0roD+p5VYJDWkOJ1cmH15Uanb5aYJsUMWrmFGw="
   },
-  "io/ktor#ktor-serialization/3.5.2": {
+  "io/ktor#ktor-serialization/3.6.0": {
    "jar": "sha256-/SrvFQlzPKSOhMeVPMdy52gWhCiVyTc6ctQqzPbBDlY=",
-   "module": "sha256-mrPpT/6r0rk4uSwGUDxG91041OUV0GSsWpQ156IlOZU=",
-   "pom": "sha256-Sm4Jqi+sS1JuMb+1t4viIBW2zDysI6jRnkacoqBSglM="
+   "module": "sha256-1Q3ElMVhGi6yG6Fgm0vo0S1V7ZNO03yrVzgtrHnNbNU=",
+   "pom": "sha256-LI/AnyrwxtIBa6Q99o7Ziz6kXIz16tl3AU6UWib2jRo="
   },
   "io/ktor#ktor-server-content-negotiation-jvm/3.4.3": {
    "jar": "sha256-oEuI4lcu/C5+85bZ3kpDzwdeBt6iXhk7mS4SR4tCHBw=",
@@ -2724,76 +2996,76 @@
    "module": "sha256-GAzZFl4HYVhbtTmjRTR9zKw8hqE8dMRnL0ytITfoGsw=",
    "pom": "sha256-clI40vwgtKittZB6vTOQcUa2LJJG3UFp8Tp4pikskaA="
   },
-  "io/ktor#ktor-sse-jvm/3.5.2": {
-   "jar": "sha256-xRCQT+Dn3Wud8vp8VHRpb9pk1zZhKc5fqazi6/RQ0og=",
-   "module": "sha256-Cqb+8A9qGxB2vq/JRD7osnv124ddIzjyTOgzAF4N/dE=",
-   "pom": "sha256-s0JeiUjrS0b9O1AdAGtpmH4Yiv14kDXjzNMfOm1uQjo="
+  "io/ktor#ktor-sse-jvm/3.6.0": {
+   "jar": "sha256-n8tQdLdNFLnxis5O6azWJjF2rgG06OXI9ytqqXjCeeo=",
+   "module": "sha256-tNwrJ0u2nGKpDheD73eAszSl9Krk2lZ4JXEEu5RBRjI=",
+   "pom": "sha256-q9G0oUeyntgtc0pnjTwI1nItLWYLRLDphKzKBTqjB04="
   },
   "io/ktor#ktor-sse/3.4.3": {
    "module": "sha256-44dTyTiU/6SGb2ftjhDjd9xwCdJPdsJ3aIsu6dEsTMs=",
    "pom": "sha256-iZfzk4e1n8qxvvFcfuQ7eymDJOs5U+MXOfDJ7hDDn4Q="
   },
-  "io/ktor#ktor-sse/3.5.2": {
+  "io/ktor#ktor-sse/3.6.0": {
    "jar": "sha256-H0g43bfVfoS905E69LQGJ2Yqvbyi+6iSG4Z/GmLQv10=",
-   "module": "sha256-dtbg1OksUQE/kx5cjtisyEFO9SWJFbcQ82Pam1TSEE0=",
-   "pom": "sha256-xtqlT4TvVMpvXPIxYVYeDuTGuzlTQRRoUbb3nEzL1mM="
+   "module": "sha256-IcuEW/fqYobV54d/EC3x3YXAt/cxDf8zoZoWHiyoACU=",
+   "pom": "sha256-i2KFpV7Cj07Tat90i0+3iuXf6MN+deMAIh3r8epraFg="
   },
   "io/ktor#ktor-utils-jvm/3.4.3": {
    "jar": "sha256-5Iuc5Rhw9BDHq1wEDI5tAmlIJ+v9/ForhPCGrQSbtWE=",
    "module": "sha256-OxfQWvPm0mTnYqh9wor5ipRcvXIJtqbu0/KrXIH5Xx4=",
    "pom": "sha256-M0ozEdk/iJ0R9D4Mt5/jq8TZjaYVTTt/z7oXbbmDS6w="
   },
-  "io/ktor#ktor-utils-jvm/3.5.2": {
-   "jar": "sha256-XLnAQNKQqjHOXkkw2CXdpdJWJahgMHSymUPFGdWwIrs=",
-   "module": "sha256-/492fEhLgLlIwSn/qGhQdMk/FJRg7Q6QE7QqOi2kSQU=",
-   "pom": "sha256-I7hLPLfAFfRYlIZ7Y5IzCJRnqty7NZ8WoCHjo5OFnHE="
+  "io/ktor#ktor-utils-jvm/3.6.0": {
+   "jar": "sha256-BWmOI8BTnHBCZ2qYVX4zWOd+Ge+p+k/CFF8grYchrvw=",
+   "module": "sha256-YP9L30fCBWwqToc27R7ANIxkuXumpOnIrUQpSQjLgzA=",
+   "pom": "sha256-OSLeZ0akYniPo+3Pc5LxPCXcXBg3dy3/iGnP0QIUsGc="
   },
   "io/ktor#ktor-utils/3.4.3": {
    "module": "sha256-NRoL9TGXRIj0tH82hNfiMJK4+epGwWDw7TCl89NQgQE=",
    "pom": "sha256-nKnA3GjHIk2iLx4uM7LvPmXLBOtL8SaJwZcLX3JIzbs="
   },
-  "io/ktor#ktor-utils/3.5.2": {
-   "jar": "sha256-1syTBOx3QJllHiDG0y3kpn9t04FvkefJllN4PJKQ9Xo=",
-   "module": "sha256-wRMwbaxsKoNXqJVnkoneB+aXDkUiYxwz2Cdt/jNkKa8=",
-   "pom": "sha256-ouwaroolZFKfkrtiUOjoDO3xech04+YJMoaghYalIFQ="
+  "io/ktor#ktor-utils/3.6.0": {
+   "jar": "sha256-WsqTKocrc1tK83rPx0t5kyynO5Ic72YXrSgAHa77c6U=",
+   "module": "sha256-EY4KzWPWL1+osrE8OKog/4gLzMP50Let7Sv0kH0uv/o=",
+   "pom": "sha256-wmHKMgGpnz00tP7o2hOT38tPMs91CIx0Qh4T6v/YVEk="
   },
   "io/ktor#ktor-websocket-serialization-jvm/3.4.3": {
    "jar": "sha256-2ZmnuQs9mtLvDRF8Ss5isQvXrBNFzRxqdoCkP/++DtA=",
    "module": "sha256-aA7NoHNJxf+3FzVwVRd7fehIpu690bXIhvlzzzpwgDg=",
    "pom": "sha256-uFOTESsUbe6LlrdxuoyiCjY9bmtO8W5T1ZP1bgXPcnU="
   },
-  "io/ktor#ktor-websocket-serialization-jvm/3.5.2": {
-   "jar": "sha256-f/ysftPXI+C9M7IZuePfbVlT5bgQ9mxMjmhvVx9djmw=",
-   "module": "sha256-fk4SIFNfNJWTzoOln4M2pu5vXcuiFz9Xqgx1MgvQU7M=",
-   "pom": "sha256-O7qGgLJLeszwxTJkGX7rCkK81vOZH9bXCPwbtUul9s0="
+  "io/ktor#ktor-websocket-serialization-jvm/3.6.0": {
+   "jar": "sha256-yH/jcMF4aNyMEBlHRSv4qGIjY89Ng6NCM0Zmu0b+Yns=",
+   "module": "sha256-JoBIiQWG93S6ApI5Pe2WsjrJ5EOVOfA+s11PDwCOgDw=",
+   "pom": "sha256-anGj61IRVOPs5J+aIuWu8CeMUJAJeaJBL4C/MQxMC7Y="
   },
   "io/ktor#ktor-websocket-serialization/3.4.3": {
    "module": "sha256-13WjyEC6DDt9WOtQZ33kG0OtZbBsrVlBAhF+XlxRXZc=",
    "pom": "sha256-QSPdZhKyV50uomw1TwhNJyxDkZw0ansWvUNedYK4hNA="
   },
-  "io/ktor#ktor-websocket-serialization/3.5.2": {
+  "io/ktor#ktor-websocket-serialization/3.6.0": {
    "jar": "sha256-t0VVWddBP5wLMIiSCfgkQBokNNj1zF6grTiLSFQ7dTs=",
-   "module": "sha256-8hzBBuoyBD/+XLSdODYRhZcgwFnJT7yXrlqljxbNerc=",
-   "pom": "sha256-seZOSnbwA6zcS27vILICFNefKrCtvJW7DYMrjSp5xpE="
+   "module": "sha256-VKQ0Y/aVGDQFq/ylHpwguyEgD0kKk3RZXL1otfb9sbA=",
+   "pom": "sha256-BY6NVt9XTcdkN77o1/xfATLbw5dY5P4pfwbMdfyL3Os="
   },
   "io/ktor#ktor-websockets-jvm/3.4.3": {
    "jar": "sha256-7S+/uB0wKc8FpirHttRbOKhzoC+O5gsErmU0btUpnuQ=",
    "module": "sha256-eXohs+3Xxgs6GiMKYbEfkoEAJVD9LwCnmB73XUblJkc=",
    "pom": "sha256-k2UZSibMt2zh5QG+UngqZRULt0XdzUibgcFHwL6r44U="
   },
-  "io/ktor#ktor-websockets-jvm/3.5.2": {
-   "jar": "sha256-9a605u4QjoFWQ+LPBlgNTKGtxSn2z00waom2n7SIC0s=",
-   "module": "sha256-npwn+fyA26Ln3wjz2GeqJC96qA+5NFZZsX57odAZKkY=",
-   "pom": "sha256-KwD0ZZUWuc5A2s0oXxgLEZdjbvgOdPxZxErEpf6URvw="
+  "io/ktor#ktor-websockets-jvm/3.6.0": {
+   "jar": "sha256-Pvi11UTcf5vQQaJFu4wv9mR9D9HhEaZbe+VJd0dqVGQ=",
+   "module": "sha256-hkYQGw/Oz5WcXp4uHL0ogsikmkrEOhCZgCnoY99hn9U=",
+   "pom": "sha256-YYl04z1dlRNz1AGMymJajtrs7NIzZ8sG+5eRz+N75oM="
   },
   "io/ktor#ktor-websockets/3.4.3": {
    "module": "sha256-xTwREBNT5YY31k9EevyRPGVUHbgDOeB+q7PeWiGD8BI=",
    "pom": "sha256-UWoi9aLNpSqE9e4WFcfKtvKABy9GqYNY5bRjS2zh/mQ="
   },
-  "io/ktor#ktor-websockets/3.5.2": {
-   "jar": "sha256-jQ/RtZ6wqspCLhmvHLid0I5l+Y1mhL4gkJYcTyG+qd4=",
-   "module": "sha256-IDcC1X3F44A0gwdDp0HmghRYC1b3KKLiwTlLWfBr3qo=",
-   "pom": "sha256-GAZwy/stapHbc6Kb70B0wA6/EnRmy8DWaFK99dZZNO0="
+  "io/ktor#ktor-websockets/3.6.0": {
+   "jar": "sha256-5jkUCw2w0A0n9kN/6LQ4dDAztCTkOhqb5h+RZDyfEtA=",
+   "module": "sha256-zVTcgJ+EeXS6m8ywmEjIHvcdA8n+tjaa6XTAnX0uKxE=",
+   "pom": "sha256-R7xJ3MHXpqJZTlSSstvvQplgpkS2rnI3fFQVRB5ASuI="
   },
   "io/modelcontextprotocol#kotlin-sdk-core-jvm/0.13.0": {
    "jar": "sha256-hT1iH4gmbDHtIcN0OvzVSR3dKjS5tabAixixpuoSXls=",
@@ -3178,37 +3450,55 @@
    "module": "sha256-5Z+aDYcs4zt44W18XqY2lgRuYXKTSozo1Cdyawd5GTQ=",
    "pom": "sha256-+01/UV0FOzQ9G+gAao4Ehw3SFbi1L89/DJvIv+7WgMY="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.12.0": {
-   "jar": "sha256-9arQfpl+5iaL0jrO6yKsjnuUXBNQRcRCplpwGu7r1Dc=",
-   "module": "sha256-m2E8A2tL/SEQ9vQsRP7N2ia/5F0fLfa3eNfknW2ZS20=",
-   "pom": "sha256-NsrjngL4fuJAe4wCaz5c3aqu3IQgQ2Uu1XLLYkHBvbQ="
+  "org/jetbrains/compose#compose-gradle-plugin/1.12.1": {
+   "jar": "sha256-8CRFlB/FDH/d6f5tpwm3kxmcfcl+4IzxX+5umcy03Mo=",
+   "module": "sha256-EcxCn2sCqaR6vUEhX6NSM27ab8mxauCMetvCxkRq2/c=",
+   "pom": "sha256-H4MtgF98JIvBR0ItWsX58BZ2oFp+H4EkKdhjKtfyUiw="
   },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.12.0": {
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.12.1": {
    "jar": "sha256-DPpNXbRz8w+PJRd/owHEaBz4WxS4VwLX7KbNXas06KE=",
-   "module": "sha256-Cqn1xtjN8fQNT7cdoTb4EbP7+pbZE9QWPgxFXilgqIo=",
-   "pom": "sha256-/ymONHxQK6GGxtxMjOLVrNEbI+rE7frCDwiKbOrJeGY="
+   "module": "sha256-D+XiJ7/lbpz4YiZCw2Fn/I21PahbN/+7VJYQp8XNLaM=",
+   "pom": "sha256-5sExDNhXBVxCOrOiGXbVR0BMEGKZ8rQ/HnS/zohbDYI="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.0": {
-   "pom": "sha256-WKkv0EckV+97q/qPIgLWKw0ZOTzZDCMGvENDeuSgt2A="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.1": {
+   "pom": "sha256-GvBkt9sNpKcUQcRrBZ/JfBdyaY/pYcSi791I2A6fIxQ="
   },
   "org/jetbrains/compose/animation#animation-android/1.12.0": {
    "module": "sha256-cgkq9CDgX4Y957gWka2rxTy+qU3VAxh/qsGMB/nmNbo=",
    "pom": "sha256-zDXlERc8H16V1VLCP3fQwFb1NWA87lo2avOgJ8EUR3s="
   },
+  "org/jetbrains/compose/animation#animation-android/1.12.1": {
+   "module": "sha256-TGNlu+6mgfAvXu8zukf8ZCyxezjFMQNP72mfFx59vmY=",
+   "pom": "sha256-KG2ZI9jMN7oLocWhphal42/BCKzh9aMPBFHIfk4ejME="
+  },
   "org/jetbrains/compose/animation#animation-core-android/1.12.0": {
    "module": "sha256-UkvJou50VjTWsjKMGPp00T5pZiYN6qQhONBp/KU0+ew=",
    "pom": "sha256-w9b83k9sWPGq3eFWUJLrAIgAuycezdZKFwJPRgSj70s="
   },
+  "org/jetbrains/compose/animation#animation-core-android/1.12.1": {
+   "module": "sha256-U2ZWdgJo/feQ6XpaumSo7cFPsh81HnHObZspkE6551Y=",
+   "pom": "sha256-2vbJHgU/Pd6Wkr0UMghVKy72D7MHL6arsOMComJQ/tc="
+  },
   "org/jetbrains/compose/animation#animation-core-desktop/1.12.0": {
    "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
    "module": "sha256-fDlzLX6/uIKboTyVOvGAvgAp41ywtoYyoJc34kq9ZHU=",
    "pom": "sha256-MzFDl3jak7ZpBw0kcwts3DMcT5X+LS8kG6/cMg2HMRk="
   },
+  "org/jetbrains/compose/animation#animation-core-desktop/1.12.1": {
+   "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
+   "module": "sha256-oH4BfIPyrUEAY/8q16JU6MKGKlLSeXSIu1XbykDSnHE=",
+   "pom": "sha256-APCHi4OC1SPBqZNO5HsOwW+rFG9HZx7wwuUwmVD0pUU="
+  },
   "org/jetbrains/compose/animation#animation-core/1.12.0": {
    "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
    "module": "sha256-ZNCqPidqf17oKvDBy+mGku+MrgU7KCOhduBY6nzJdnk=",
    "pom": "sha256-Zt3g0waSVBjuLkalTk0uZUVLpGuaML22qnUJ+NBDi8g="
   },
+  "org/jetbrains/compose/animation#animation-core/1.12.1": {
+   "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
+   "module": "sha256-5xPA0HS+PEWOX2N+Fw9K8gooh4b+iWZ3IKuIEYKeYN8=",
+   "pom": "sha256-twMArK2z1ytlQvoqhygjcMqdgGku8lSE6DpvDp5UkUI="
+  },
   "org/jetbrains/compose/animation#animation-core/1.9.1": {
    "module": "sha256-sLNcaXIN2EWqMr9DTUyMalYOE4elIAh0jvlGeJSOoyQ=",
    "pom": "sha256-u3hZBa0EmVIiHZzNxcJFY5ri9TfiEICldU/YZ0UhvK0="
@@ -3218,17 +3508,33 @@
    "module": "sha256-v/+hjw/jS5jOY+bwcgz9fnpT0r9+RQNk2AR6OdEJHLQ=",
    "pom": "sha256-NHLwfo9HcZtDZZFPCySuWijB6PuTw6sdq1dea0K+s1k="
   },
+  "org/jetbrains/compose/animation#animation-desktop/1.12.1": {
+   "jar": "sha256-dVyoF2TVquevstX3LjJTpEocycD4kNHcwxnw648Ac2s=",
+   "module": "sha256-GOS+FLXA1Pn9mf7BHpMZXJECvU81G6tebuRHrpH29RI=",
+   "pom": "sha256-Eq7t3Num9MHdSDHmi0NtiSTei3MElAXWsZ2q3GLZbls="
+  },
   "org/jetbrains/compose/animation#animation/1.12.0": {
    "jar": "sha256-2bXIupRzYi/l6KHGrlYWXh/AFKVX1foyuE+rPh8Trbw=",
    "module": "sha256-uGsOz1aQUlxtRgZZfyWRomrIyjMyfDbMzn8sh2IXUe0=",
    "pom": "sha256-ecfR2s56Y1SdgzrWD5ZX5ZDxGamYLE9Y8gP/onhEnc4="
   },
+  "org/jetbrains/compose/animation#animation/1.12.1": {
+   "jar": "sha256-fj0ChPLrEhlnlb36aATiRuq1Fm+MeJFQi0YNvJyyIfw=",
+   "module": "sha256-AGHGh9Q+BXX24UmN4rigQBm5i/5dNTn+5tgZKQO2BsQ=",
+   "pom": "sha256-t1j3X22AXIUYwKoXRedL8TXVhpOsgCOj2yr3+FPQlsQ="
+  },
   "org/jetbrains/compose/animation/animation-android/1.12.0/animation-android-1.12.0": {
    "aar": "sha256-0TpPETt2e2LVal9beO0B5WgxxjTEETW9ibS7mR3HUK0="
   },
+  "org/jetbrains/compose/animation/animation-android/1.12.1/animation-android-1.12.1": {
+   "aar": "sha256-0TpPETt2e2LVal9beO0B5WgxxjTEETW9ibS7mR3HUK0="
+  },
   "org/jetbrains/compose/animation/animation-core-android/1.12.0/animation-core-android-1.12.0": {
    "aar": "sha256-2yYgHXyz1Ae7mHduk3oP7b6fPVZCXzoGHQ523eECOKY="
   },
+  "org/jetbrains/compose/animation/animation-core-android/1.12.1/animation-core-android-1.12.1": {
+   "aar": "sha256-2yYgHXyz1Ae7mHduk3oP7b6fPVZCXzoGHQ523eECOKY="
+  },
   "org/jetbrains/compose/annotation-internal#annotation/1.10.0": {
    "jar": "sha256-WaDpt3s+H2HT4/Dfj5ntKhKxaN7YCeo55v117v+UvhI=",
    "module": "sha256-HL+uQT2AyKFYOzNP9XnvvC8oDLcj2RHA4kFEfzS142w=",
@@ -3247,62 +3553,85 @@
    "module": "sha256-Zr648cP02SBn/9YViufb8WeZlOB1RM6NNMSpD3fZsfA=",
    "pom": "sha256-Pt165cmCi3TPEev8QyhpdWSiDIcELs9u+/SbSJfaVMc="
   },
-  "org/jetbrains/compose/components#components-resources-android/1.12.0": {
-   "module": "sha256-P8c5gSRcwg6h1N+6cfCwHExmM4GT5nuFjZHlVutVYU4=",
-   "pom": "sha256-pn8fpP3M86vlenqFpCqxGzzWy+0RAS0VaFg7TvJTG+c="
+  "org/jetbrains/compose/components#components-resources-android/1.12.1": {
+   "module": "sha256-LNa5Q24xIBZ4utBcb0OzqNQy/NaKautRVPqO7yGNkPo=",
+   "pom": "sha256-Um1SiUyH7kn5GQzPP0pehWpHOnoFpSHjxBa3oXYWhfg="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.12.0": {
+  "org/jetbrains/compose/components#components-resources-desktop/1.12.1": {
    "jar": "sha256-nVrQfQgv/8GccoUW6H1R0+Q5wACHzAZ/ghoRbyfosp4=",
-   "module": "sha256-PJCPbH4VMHUTbA6oisktXtBkmFtMQlRVHN0TEKa5/xU=",
-   "pom": "sha256-+UeYz4QuXsZ8VfGrqCje4fi2bUFKcImwRhk2fFaaR/U="
+   "module": "sha256-PpHxqlZgLcEz+j7lxzw76RmmxF+LuRHa1YnlRmAb5/Y=",
+   "pom": "sha256-/+YGNkq17XmC7J2FI0RyTgN/4z8tDCW7CW9oILW5ZIo="
   },
-  "org/jetbrains/compose/components#components-resources/1.12.0": {
+  "org/jetbrains/compose/components#components-resources/1.12.1": {
    "jar": "sha256-+o6gv03BQllsOmWHXWELEv7W+JltPxhjzfOdP7vQywg=",
-   "module": "sha256-lzPgtGSX6oaPZl/e58YKT+40CGUxXvaY9U6I+Yce7uE=",
-   "pom": "sha256-uwn5HGZ+96+JUylvDP9c9Z6dVsrkZjpHa++dDR3dQBQ="
+   "module": "sha256-NHqrxKubdDr3MgDBBV0HgZ3DvHADwgiaXWLuAEW+rFc=",
+   "pom": "sha256-pnYL6yi0KJcWuLeUlVkSVlnIhpjsLGbCkLg9BkWMwDQ="
   },
-  "org/jetbrains/compose/components/components-resources-android/1.12.0/components-resources-android-1.12.0": {
+  "org/jetbrains/compose/components/components-resources-android/1.12.1/components-resources-android-1.12.1": {
    "aar": "sha256-BIEv/xjBks1kFcuxVYlN4GCT6fQplZUTnOzjLjyTLyA="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.0": {
-   "pom": "sha256-WcADAVwoT/4tBaKlsL2AEVVhdNAEB3oxq6nXx59g0oE="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.1": {
+   "pom": "sha256-UJOgkYaho+YlhH7qOrO+GB53dxrJMey7OZ+ndvD9Zjs="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.9.0": {
    "pom": "sha256-JiGp36CoFnnMhSVjEflgjoMQj5zRlDvQa1F/fblo1kw="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.12.0": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.12.1": {
    "jar": "sha256-ra6m7GMEIHEtz9UqNWtGrvYDEpyn92y6IEVpES+oDhw=",
-   "module": "sha256-WVpd1lji/3TyPmf0HzlW2XVi3zYe+IcTMB55jA4gSr8=",
-   "pom": "sha256-f1q0Cb/t7XoaZfAUsE4xBO8HfG/5fJa0xqaKr30v31g="
+   "module": "sha256-Q6Un+zE9gsDGoOPJaUEHbKxH4raIQ2Ojzh7N32x3aT0=",
+   "pom": "sha256-RwFb5RNCAkCgqO0LUgYmDvXC1y/zDqKRAYJ5Ze+Rysw="
   },
-  "org/jetbrains/compose/desktop#desktop/1.12.0": {
+  "org/jetbrains/compose/desktop#desktop/1.12.1": {
    "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
-   "module": "sha256-ujXZ/qXXhCWjKSvNKOvPwRgtdPoIxzt/vXYbM6P/0DU=",
-   "pom": "sha256-Isupzi3TKsvY1GhBumW7ZJieeP7VbOLCEdm3+yWMwbQ="
+   "module": "sha256-x7uWoE778/gtxLtlTiOIY1zJWrGiaYa1bMIOtS0Q3Mw=",
+   "pom": "sha256-sG1mGN76Cwr7cck/IOAh2MBvLTFzAweqCUYO5SCSCvE="
   },
   "org/jetbrains/compose/foundation#foundation-android/1.12.0": {
    "module": "sha256-cPiaprRSybMSwlnBiiWmUl89dCUWMcv4jIi0EsdlFrQ=",
    "pom": "sha256-wvcUPtR2uuZYU4sx7int4YS7RXIv9OXCZlRXr9WOQAA="
   },
+  "org/jetbrains/compose/foundation#foundation-android/1.12.1": {
+   "module": "sha256-A53TU5gcRSphoId/KyBAThUUkiGIySTIvJuXy3eqXlE=",
+   "pom": "sha256-taArQb87ucFemE78+WevL9RouTJKrDcvTfKmCpumtBA="
+  },
   "org/jetbrains/compose/foundation#foundation-desktop/1.12.0": {
    "jar": "sha256-F9OfyBgqtGHX71LNmGGLSJ6XCzpIpJs81oRBqCnhMx4=",
    "module": "sha256-LL6ec3Xe2n7AveQicba7lzukCFa0cPyyUWuLkApgfhw=",
    "pom": "sha256-c+xgmEm3EZ662nq3Z73x8CcMsqDhCokXG1HRSkF3LRo="
   },
+  "org/jetbrains/compose/foundation#foundation-desktop/1.12.1": {
+   "jar": "sha256-4dwpzZ3i8WKKdBhmoRLu3GL+xDvFSNDk9DS/MSB/0eM=",
+   "module": "sha256-Ci6wxihIS+7pjkzEuxqoj7yehtdnPEDKo4eQ04H9n/0=",
+   "pom": "sha256-2tzWJC76bNm3knwVHdSxf/DzAQH7JYtEE808F5ZgGy8="
+  },
   "org/jetbrains/compose/foundation#foundation-layout-android/1.12.0": {
    "module": "sha256-OtxrVuLSJJFS3YkiHuexSCGNC2U1o/HXMVi4b2yFlRk=",
    "pom": "sha256-Qf+ixnJexWX965aftSvufpm5BJ1QAuGeZBilpwmj+Xc="
   },
+  "org/jetbrains/compose/foundation#foundation-layout-android/1.12.1": {
+   "module": "sha256-DjuCXYN4xFlHP5mTxgP+XA2uTggzJPA5cDtrabHSFmA=",
+   "pom": "sha256-QGUBycRPN5+RRGScHjpTWmqn3uuTcWZuxIMuDyTgWTI="
+  },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.0": {
    "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
    "module": "sha256-+GryM9Ia/afYyUmaX8Ure/C/TsFVo+euPj8KHUszM1Y=",
    "pom": "sha256-yltG/+ySt6PJBUoR4XexCYSChJzRkpvYjh3aoMMcFnI="
   },
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.1": {
+   "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
+   "module": "sha256-Z4WbSqRkZi65qUIyloDTxT02wGrvl4eIbk9fSA7OGkE=",
+   "pom": "sha256-dUbcU+Y7BsvBfgxNyYceAdbvpoDQzpzaDoLgNr7DRVU="
+  },
   "org/jetbrains/compose/foundation#foundation-layout/1.12.0": {
    "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
    "module": "sha256-4Q6LXy4fMfFbVvIfq+BmeYmfUwBjTGNCuRqpw1ufjXM=",
    "pom": "sha256-uJSJTTaB2NVwr8GvTxA3VJS0OvGGozmXZmEKuwIzpLY="
   },
+  "org/jetbrains/compose/foundation#foundation-layout/1.12.1": {
+   "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
+   "module": "sha256-+yMQYYs5nt2WnMSr9dB1GaigwlZD1rk/UHLDmbzkXr4=",
+   "pom": "sha256-uLH+rbcUIy4NVGnlgEDHlL4Wc/EW8xBeoPrC/Fc/zf4="
+  },
   "org/jetbrains/compose/foundation#foundation-layout/1.9.1": {
    "module": "sha256-5I4B2ii6BVQk8sorcbbU5Ez9k8Dx70iTqlvZH6A1lHE=",
    "pom": "sha256-vN0xuwnu/6wZOkaTYYLs1Yeaqje4UMEactSPRY4SHZY="
@@ -3312,12 +3641,23 @@
    "module": "sha256-4QS4UpojxfGhx6qaIxc5yo96uNz7l7gxF3Fns1fZk/o=",
    "pom": "sha256-KGZfdVewOZNJzhb+5tXngbUhJWUJnfIMi+AY1jklTQk="
   },
+  "org/jetbrains/compose/foundation#foundation/1.12.1": {
+   "jar": "sha256-AgX105OWfDejYKGEDptjC81hSfNzDOiDB4muYtBJ1Ok=",
+   "module": "sha256-D6CvPjPMWGB2aYtvQIeqC4rIL07qZ4hip4W14HXxNWQ=",
+   "pom": "sha256-Uhi526xTvbTwZVL5nOhxrRVyef02HzoFP7/mYaMFpXU="
+  },
   "org/jetbrains/compose/foundation/foundation-android/1.12.0/foundation-android-1.12.0": {
    "aar": "sha256-F8RGbKdTps5o3PQzNnTgk00VyCRrIjZT0Y9duu8PbBA="
   },
+  "org/jetbrains/compose/foundation/foundation-android/1.12.1/foundation-android-1.12.1": {
+   "aar": "sha256-F8RGbKdTps5o3PQzNnTgk00VyCRrIjZT0Y9duu8PbBA="
+  },
   "org/jetbrains/compose/foundation/foundation-layout-android/1.12.0/foundation-layout-android-1.12.0": {
    "aar": "sha256-o7zlCfNBK4ACx+sghPRgXh+NBKjv9CC3sWXRo5b2Ed8="
   },
+  "org/jetbrains/compose/foundation/foundation-layout-android/1.12.1/foundation-layout-android-1.12.1": {
+   "aar": "sha256-o7zlCfNBK4ACx+sghPRgXh+NBKjv9CC3sWXRo5b2Ed8="
+  },
   "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.2.0": {
    "jar": "sha256-9QbjmAxn+HbJUUvgIJW8rTvv969P3tu/WXlD2G3wcPM=",
    "module": "sha256-6sJ2wzw36l8ryd3C3bzTHxSpT9QzM9W9CwoaNhbaHIQ=",
@@ -3371,14 +3711,14 @@
   "org/jetbrains/compose/hot-reload#org.jetbrains.compose.hot-reload.gradle.plugin/1.2.0": {
    "pom": "sha256-Ae30mDrgQozANk50CsjkdARLGV9fLPXJdflR8x1461c="
   },
-  "org/jetbrains/compose/material#material-android/1.12.0": {
-   "module": "sha256-MM2V5A8yH8ICnaifXgBGaLKRyl2vrxzmXXfc0MoHRuk=",
-   "pom": "sha256-tj9ijCkKKtSLmlGtTzl0pzpD8YMHlKSa8Nd6eq3GCw0="
+  "org/jetbrains/compose/material#material-android/1.12.1": {
+   "module": "sha256-hfVsIg6nge3GavJ7LlZ26IguxQgY8GRJnYMLIBldqos=",
+   "pom": "sha256-AEvRsD/JmNYVuiIW9VT7rn0x+PY5Pz342we1xT1ESqU="
   },
-  "org/jetbrains/compose/material#material-desktop/1.12.0": {
+  "org/jetbrains/compose/material#material-desktop/1.12.1": {
    "jar": "sha256-DB3Tl7RafNgwI03fMNJTtYYlnnJqXNgWzKLnkRmkf6I=",
-   "module": "sha256-jGPbcHwdj62OLi7cG4S5mazeD/T16dj/EdQ7F5gUJgQ=",
-   "pom": "sha256-VYNYgnZaJtDFLpxJB26oDIvac0Bx7FfsedKBwOLDcKQ="
+   "module": "sha256-mn0nTPQLUUxGsZb0Q+n+P1PaH2iixBpnEA6t2f3ewFs=",
+   "pom": "sha256-ozIunHrOyLNRN+9YoxQnWqMg6gk54ydIFG7ddDE2tLY="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
@@ -3400,33 +3740,33 @@
    "module": "sha256-sfqa12veAdmGn5uwxxKc0rByeU8jfgTRXj73yKZqSHI=",
    "pom": "sha256-3NyiJy7t6vlAZmO5s4zMl8cXnoWqHKeJMuxhIuVZlYw="
   },
-  "org/jetbrains/compose/material#material-ripple-android/1.12.0": {
-   "module": "sha256-JMIlSYM9HVqhYNy3xjq1yrY5V6+QnHx5dZhMv3oX014=",
-   "pom": "sha256-rgyMLQfo2+gIOTJJFlGufSeplvPvKhJWW9xCRusqDZ4="
+  "org/jetbrains/compose/material#material-ripple-android/1.12.1": {
+   "module": "sha256-Me/M1codh41YmXr9ie1Yh31f3I/FDnhCW5thR8c/HU8=",
+   "pom": "sha256-QNpJNfmVs3TqKZ3qbJPcJnBWznLKLaywshL8k3Ri+zo="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.12.0": {
+  "org/jetbrains/compose/material#material-ripple-desktop/1.12.1": {
    "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
-   "module": "sha256-6NeLr4jmEsa10zAnVswKrHIoolReAsVgqIx/xBZ4RZc=",
-   "pom": "sha256-qipw4gNTKSRSKMhRtE+5ekWHw1X0aCVRtsqR6ahsk4I="
+   "module": "sha256-abqVKUvF6TIXgFgdrGiGqRxrsaZ89FMdMaPousITuKE=",
+   "pom": "sha256-sqq0NEfstDJM2/gYb0ExGYBFIk8mDz59u9AGL8Lcloo="
   },
-  "org/jetbrains/compose/material#material-ripple/1.12.0": {
+  "org/jetbrains/compose/material#material-ripple/1.12.1": {
    "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
-   "module": "sha256-Hw6QDjDWu6b4GM8o6EoxikJjyHJqPsGgCxJkULSiLII=",
-   "pom": "sha256-mBSB31+ITXEGK0zcUcirPR9ecN5jCzkwycgA+KcZfUE="
+   "module": "sha256-7jcU5mzdKp9AIZa5QxAwZyQ7bviOGkuTBhPZojSHg3k=",
+   "pom": "sha256-qJ+Ny+IXV05gMYqE4reBD4E58TfFqUUneC1hCayz0vk="
   },
   "org/jetbrains/compose/material#material-ripple/1.9.1": {
    "module": "sha256-iY2+mg5iyco5GzdewaJ7SZZXQ7dKBq2F9ucQoLu0o9o=",
    "pom": "sha256-9S84Kui5GL5SNnYUELp9jdEuC2rJkjB5fFOyQLoaMeg="
   },
-  "org/jetbrains/compose/material#material/1.12.0": {
+  "org/jetbrains/compose/material#material/1.12.1": {
    "jar": "sha256-3PFkEq/mObT6V9adUaX8I4P5IyJz6DYcwHl/e9MDKEo=",
-   "module": "sha256-wbr4lLUWxqSo2tFyx1qTvxRAfUI5rOgymTRWJWwohdw=",
-   "pom": "sha256-1yOwRG4NCF0JRW9TSndMCF1/7hVu1zEkLrxrBadyv8U="
+   "module": "sha256-2bTifFkiESkhPzPddDMRsuvBBv7X5Lb3s70S+nVcCWI=",
+   "pom": "sha256-8RjufHrBegAE7gHRCwE3JXX+HK/Bp2FI4efr2weuSDg="
   },
-  "org/jetbrains/compose/material/material-android/1.12.0/material-android-1.12.0": {
+  "org/jetbrains/compose/material/material-android/1.12.1/material-android-1.12.1": {
    "aar": "sha256-kLvn6jvpOSY0fi6EF1ODfzKSgNGuB8FzIcr+HE5nyfg="
   },
-  "org/jetbrains/compose/material/material-ripple-android/1.12.0/material-ripple-android-1.12.0": {
+  "org/jetbrains/compose/material/material-ripple-android/1.12.1/material-ripple-android-1.12.1": {
    "aar": "sha256-qQA84k8r0KesDJRHyk9g/S6aSdfsMm1n4qng5q37thc="
   },
   "org/jetbrains/compose/material3#material3-desktop/1.9.0": {
@@ -3443,30 +3783,58 @@
    "module": "sha256-F1GArm/ak/44Z9E0bfsXJEwZLIbB98Sm48NfXPwLc5w=",
    "pom": "sha256-Bk8YFF/KbCQuztCGURg3Gx2p6JbPfg2z8YZCwfmiSdE="
   },
+  "org/jetbrains/compose/runtime#runtime-android/1.12.1": {
+   "module": "sha256-LKAiuvM7qtcNQTCFF39z+kViUdw84IfcsMCU8LUhmG8=",
+   "pom": "sha256-z+dFXYtawF/K5IumTsGH+DaGpDNnhdf2qL8ERflmvl4="
+  },
   "org/jetbrains/compose/runtime#runtime-desktop/1.12.0": {
    "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
    "module": "sha256-xk18vgZmy1KdIBsdlCWl926O7TVhweG9IM9uh2qQt8k=",
    "pom": "sha256-fHIXgoco1xFyk1iQSCL35cSmMgB6zgFy0w1L9ZR5aAA="
   },
+  "org/jetbrains/compose/runtime#runtime-desktop/1.12.1": {
+   "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
+   "module": "sha256-IZTG6sfolCsGCpVyHXbuFkmwQ7Uvsx8xbgpjNdv4STs=",
+   "pom": "sha256-pTX6Kx8l5+mHLwIhrcrm6uKzMN9bd0VQvVsizm/KHhg="
+  },
   "org/jetbrains/compose/runtime#runtime-saveable-android/1.12.0": {
    "module": "sha256-G9uk+wr8oCQn5e8XSjDobJcTwyfZXFzJD21n1HCrBMg=",
    "pom": "sha256-YOyqJeeShtCsdWkpA9S43M3V031StmXSwjoENVSqgU4="
   },
+  "org/jetbrains/compose/runtime#runtime-saveable-android/1.12.1": {
+   "module": "sha256-F+KDY4ZMHoGs+rQOo9xF9SRtbAwFm9q3SapR1vKVFwQ=",
+   "pom": "sha256-ArRB03y+voL9HYiCJD5qrG376ru4qDQH3BY94JADt38="
+  },
   "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.0": {
    "jar": "sha256-2Blz3O0iPWrqe/n21OrShUlMZW6gA7WQcrq+/SVHDHs=",
    "module": "sha256-/PQhLsFpRK3lQRQ9I8pSXgSpDYSrrB78atM9gXfcVoc=",
    "pom": "sha256-v2ncefGd2aaBZYTsEYB7ldrJ1IUVZtW9tNFV7QDkvfo="
   },
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.1": {
+   "jar": "sha256-2Blz3O0iPWrqe/n21OrShUlMZW6gA7WQcrq+/SVHDHs=",
+   "module": "sha256-2O41EjFmjOg8kMvhvB1o+tVxZGrLJmp9FD28E9vZ9WQ=",
+   "pom": "sha256-PXS3Mip0u0077KZpJrha2vrxnYB2Y5dhpn7GXaoFb2c="
+  },
   "org/jetbrains/compose/runtime#runtime-saveable/1.12.0": {
    "jar": "sha256-33BvOcsMzqsbWAwywLh9hVIkdY36wtmN3WJD4rpiijY=",
    "module": "sha256-YLdw5lhQJ+AhPaE2fHUn0aWP0p6T1ShAOAz0geDQ4Sk=",
    "pom": "sha256-Hg9BohKR/5w/mP4WwSBylamcYg5C2tkZoRRdPnBNIXY="
   },
+  "org/jetbrains/compose/runtime#runtime-saveable/1.12.1": {
+   "jar": "sha256-33BvOcsMzqsbWAwywLh9hVIkdY36wtmN3WJD4rpiijY=",
+   "module": "sha256-/sYXZPuNu/ZCBDAKuCpXFEP0nCeJ/X1RW/45oo0TO5g=",
+   "pom": "sha256-Z0bjAScya6kiTrJnZZJ1QOqHIu7ZqoxfNtjc55wxYrY="
+  },
   "org/jetbrains/compose/runtime#runtime/1.12.0": {
    "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
    "module": "sha256-i6PyMZ3JMinlnQhcLR02yq+ct9/7IP7v1PqW5tlFDf8=",
    "pom": "sha256-rwAnxfY0PIzH/82TkmYA0xZnGdpfsF1/Ggvz+HbVNzw="
   },
+  "org/jetbrains/compose/runtime#runtime/1.12.1": {
+   "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
+   "module": "sha256-0j5T+rpXp6M3vYNOfSBJCg/GHopJqw5t5xsYW2RaKb8=",
+   "pom": "sha256-lyvtNcuf+VNhClDGGTlWqxEU63Y8w6i1QPxq3+roAuI="
+  },
   "org/jetbrains/compose/runtime#runtime/1.9.3": {
    "module": "sha256-RoPOYaDjW2fnQuNTqNRlcXglAxwQgc+7+zojate9s9o=",
    "pom": "sha256-4yJMwKXBCThxJVp+fmcbXoXsxKLloEg1Q7o3Tc9awq4="
@@ -3474,35 +3842,50 @@
   "org/jetbrains/compose/runtime/runtime-android/1.12.0/runtime-android-1.12.0": {
    "aar": "sha256-VzK1m8IUuUxaDCwpQQ7abKiijFK8V7oglk8CWZEL2f4="
   },
+  "org/jetbrains/compose/runtime/runtime-android/1.12.1/runtime-android-1.12.1": {
+   "aar": "sha256-VzK1m8IUuUxaDCwpQQ7abKiijFK8V7oglk8CWZEL2f4="
+  },
   "org/jetbrains/compose/runtime/runtime-saveable-android/1.12.0/runtime-saveable-android-1.12.0": {
    "aar": "sha256-rCYNRZ+C9lS3M2vBjJ+DXJ8NKyrcUJbfxymq04bqxcU="
   },
+  "org/jetbrains/compose/runtime/runtime-saveable-android/1.12.1/runtime-saveable-android-1.12.1": {
+   "aar": "sha256-rCYNRZ+C9lS3M2vBjJ+DXJ8NKyrcUJbfxymq04bqxcU="
+  },
   "org/jetbrains/compose/ui#ui-android/1.12.0": {
    "module": "sha256-qk6Tt6Z9qeg9e94YdKUSaxcI2MItFendoxjxQbME2OU=",
    "pom": "sha256-eRfsLrUGYghav/4UCeW074Tuha7IXFlXpvCXG1NRMDE="
   },
+  "org/jetbrains/compose/ui#ui-android/1.12.1": {
+   "module": "sha256-3/QjhSF0d51a8eRdf5tK9KQdyamdZLV9FUZGTR6LmTc=",
+   "pom": "sha256-9a0HWD8m/oKcZoNhbwueOPt0sxh1bYZQKa6gzcIJrJ8="
+  },
   "org/jetbrains/compose/ui#ui-backhandler-android-debug/1.9.1": {
    "module": "sha256-19K/nVe3u0l2A4khAQPy49mvhs93P4IVgfffsTix3HM=",
    "pom": "sha256-MddXn+UHZyPpN4ZrlXpEncv4TvYhYGlAUnmVTJRQcsk="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-android/1.12.0": {
-   "module": "sha256-ygKV9AWnpwmnBfkRaXgNQU9haelcw/PRx4A58b6Jctc=",
-   "pom": "sha256-ljvqEukRXxdZHEOdqOXrvJrxBwq5G83LukQeme76woA="
+  "org/jetbrains/compose/ui#ui-backhandler-android/1.12.1": {
+   "module": "sha256-dCoInSiQa+37KVpsR9hjxd+ACvomjkSQH7Y639kCURo=",
+   "pom": "sha256-AC2/UlL16hT2l9D/g0n7kpQvVUlwHwErACQS7t7libY="
   },
   "org/jetbrains/compose/ui#ui-backhandler-android/1.9.1": {
    "module": "sha256-wm5ZfRh4NgAA2PZvCW4XTnsqEEIY0v/gfhrg2xMkW+8=",
    "pom": "sha256-KJdxsgWQBooM6fHuSRonOoA+9ayDWUyKVQN+A94iQr8="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.0": {
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.1": {
    "jar": "sha256-C8AhrMxhbCqZr+DDnKHsKQgvp4p7mYaO0SLRYuq4KL0=",
-   "module": "sha256-vzpW0ppjrkOr6GJ7iaWgbscKGybqc7seB4tnfXjMWFw=",
-   "pom": "sha256-dFWOcRWXhOM820SuuYM57kxRzvhP2KVdUZaFk75+pl8="
+   "module": "sha256-OOHQ5d93FxepRPOOW0ch/eQQOOp84kp6wSVgqXDSVAs=",
+   "pom": "sha256-a/oySF3RiGmW8sbmaIOAoG/7nQRT7aQFal9Dwk0P3Nw="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.12.0": {
    "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
    "module": "sha256-1DtfgVJ3Wya+xNgHoYc9iWT5ZfyrbKke2xOEGvUiDoY=",
    "pom": "sha256-KfWF7zbsjP3AdtNONQ9lPfI1oI9FnuscbVVlOBRhcmg="
   },
+  "org/jetbrains/compose/ui#ui-backhandler/1.12.1": {
+   "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
+   "module": "sha256-6Sb3CgOP/QmFA41wog7VxKQvn0ey8gLKf/hIbYP7tmw=",
+   "pom": "sha256-ViE3HCEiBxN+7l5MFQVfV+GbplPzEAKhdY+spAedoLA="
+  },
   "org/jetbrains/compose/ui#ui-backhandler/1.9.1": {
    "module": "sha256-Md+hhs1xs1XLG+eGB//VJW3Mg8/xFaJg6k1pdJIJJYI=",
    "pom": "sha256-jKkBhNsSyAgoKenTNle2BzBOI6o2nTbfy7sQjib+DuI="
@@ -3512,20 +3895,39 @@
    "module": "sha256-lUMDJhj5RO/lu51Prup+7TJYpGBf2y7RgLuyUzHMztA=",
    "pom": "sha256-1FR7SK4mJ82XeL2fNE3Y6yWRiWByckp5lYn1x6J6W6M="
   },
+  "org/jetbrains/compose/ui#ui-desktop/1.12.1": {
+   "jar": "sha256-6u5CgSyBzx8aklCIvX6EejQ97Lw8yxaC8A8gMSOlGhc=",
+   "module": "sha256-WyrMUdfERdAHROqtEJ0SLhTagTnyXmt0JtQ+6gG6g9A=",
+   "pom": "sha256-yHmB4REXF8b+o01VW0qkkfOw/eDvcz1GvUfnJEyqkMg="
+  },
   "org/jetbrains/compose/ui#ui-geometry-android/1.12.0": {
    "module": "sha256-mqdcteQ8DaG0s2ZvlKELWpzvp2QeJqLVt6sEkwhtQH0=",
    "pom": "sha256-D+I3eg3vZHHsLOIYMra+7AZqUFuYfIeMm4wzzqaTYdA="
   },
+  "org/jetbrains/compose/ui#ui-geometry-android/1.12.1": {
+   "module": "sha256-H4Py4wKpkthNoQ4k0QYMOH4H3H/PzDGB/ScnliD2LVE=",
+   "pom": "sha256-BqOPBQVAzcJfTWel26P2GjJWF9K8Od4AA7o0YjoDIg4="
+  },
   "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.0": {
    "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
    "module": "sha256-swm/AauCX1edFAZPYMF8EWnN23kX5t/4sqJt4kydH28=",
    "pom": "sha256-BcQGn5TsS1XNIwY1YKyuNNRTsW9RIXJZ1bFS8cKm1lk="
   },
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.1": {
+   "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
+   "module": "sha256-Mf3/qYYbgPOrsm06N1gup5xw3wJnmIRxiO6E8nIZQFg=",
+   "pom": "sha256-/Rgj0xRjY3mriUHhPCwyKDuJu8wsQHEO6zYZE5Isp5k="
+  },
   "org/jetbrains/compose/ui#ui-geometry/1.12.0": {
    "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
    "module": "sha256-08YOIP3otK8HWQVGSXzRV2IVK/wdGBFVuef4h4JrEZo=",
    "pom": "sha256-sGuKaHGSSC7mh1WDB4Uj7XrGoyyEFgwjO8tsXXLXsIg="
   },
+  "org/jetbrains/compose/ui#ui-geometry/1.12.1": {
+   "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
+   "module": "sha256-AOCS+FRmCNqNNm302HpQf7IQM8reeXfnS28p98aOG2Q=",
+   "pom": "sha256-dzXRLjVpg4IYHYEDG59J7i2lppql+OzDiR+Px1H99Ds="
+  },
   "org/jetbrains/compose/ui#ui-geometry/1.9.1": {
    "module": "sha256-KmiD64OLC34LSJ9kXayTRm8LRgItm1TL6E1EKw69JDQ=",
    "pom": "sha256-bnEYtitqW2nPZexVdsC7UXEbpMxK98jNTx957qylTQA="
@@ -3534,16 +3936,30 @@
    "module": "sha256-Gjn42XQzHTaTxC5UDQfUdRSnl2MZlX9jo7r/j2BctV4=",
    "pom": "sha256-OElk32DLBrGqLhu8oAg1Gj3MywJiylsoNvVJJvd/wtE="
   },
+  "org/jetbrains/compose/ui#ui-graphics-android/1.12.1": {
+   "module": "sha256-E0WBbUDa0Gb9JwM02F+B5TKmWLF6za1ubxinsrBuWGg=",
+   "pom": "sha256-qbdu0LLh9b4o87Cjvw7B0pLitaH1LrtCoxgDT5eOM/0="
+  },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.0": {
    "jar": "sha256-WuBG8HReT0hPOaAgLlVFuP/dGTDFUKYNdvbBypU06v8=",
    "module": "sha256-v96Ea8eY9OmrET5P55jBDUCSrilYttOm+7Yv1DRmhrE=",
    "pom": "sha256-PTL4mL+FNFSJbwSu/QuVNoEH7tH5g+OJawYJXmYcetM="
   },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.1": {
+   "jar": "sha256-kv3ddgnXeoA/cIOxt91aZRy6EL4nwQU2Gl0LOJSTIIU=",
+   "module": "sha256-E5fK/VD/kO3q5gr0npkYvBCDy6OSJuqh1qbrm8ipC+4=",
+   "pom": "sha256-KB1qJoQKlKB4uTXT9mzHy9qT7REaXc6maR6eNm4xCnQ="
+  },
   "org/jetbrains/compose/ui#ui-graphics/1.12.0": {
    "jar": "sha256-xmrKI1Z3cOAnnyTpDXBXv70SgnMSExvHxmTcwQB0iNY=",
    "module": "sha256-c7ylZZNsrGhXDTMC2v25sF1iGQnFkFjm6wctQCfbyR4=",
    "pom": "sha256-mBjJdgYpLiI4enJsU8vfJZRsClP9aUbrwgDZLQVrF1o="
   },
+  "org/jetbrains/compose/ui#ui-graphics/1.12.1": {
+   "jar": "sha256-FoB7K4GsCh0o8MgrbA2rHOWc5AOpeqfSbJznvVI6Jwo=",
+   "module": "sha256-1NLcHR1Y6VLlGbuywBEkGFkX0UM7dkJu91iWTx16Ooo=",
+   "pom": "sha256-DIA1xAkLWxESHALwbufeXoa8On5mG6ZDLSIS1rK4Q4A="
+  },
   "org/jetbrains/compose/ui#ui-graphics/1.9.1": {
    "module": "sha256-ttJkrI5cSN1PbxPZ/YGQeA8aOG5KEL2Qw7sFVlLUdAE=",
    "pom": "sha256-Fg1bjrRrnNaYMU32OM+sNDC5aC3fm1RAG3kWxjd7z6c="
@@ -3552,53 +3968,86 @@
    "module": "sha256-PJnqLA+1Es3ncmCGR3Dl0DAJ5Dxrsge3NtaEKdGUu9Q=",
    "pom": "sha256-4uhfXV7uwnyk2X01HVTkdAt1wRDOww02/9kGBR+kHT0="
   },
+  "org/jetbrains/compose/ui#ui-text-android/1.12.1": {
+   "module": "sha256-TNVrHs2L7LdQOdlXtcv4knCu+mS5V07z6Q5Rzs/16/k=",
+   "pom": "sha256-P8pha5yYok9PYbT6yQ2s8n0dRHsiPI7407j9Ylx0xWg="
+  },
   "org/jetbrains/compose/ui#ui-text-desktop/1.12.0": {
    "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
    "module": "sha256-NGbKmpnff5KTpG8Pd6HkQzofmY4uVaC+gsXF5VVJIO4=",
    "pom": "sha256-1zVXJHV+bUtQuF5HXtxsQRM+5ALv/gLnYuZhT7gW6tI="
   },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.12.1": {
+   "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
+   "module": "sha256-iZxWfM+suBQ9/nQzQrle9bVljVjbM1XHVE5auwkZdhE=",
+   "pom": "sha256-c9Z2J0Q4DWxj5hcb4M619eHxahxXSjwxgoC0PYJPv24="
+  },
   "org/jetbrains/compose/ui#ui-text/1.12.0": {
    "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
    "module": "sha256-iEUbAkBaT3HcxzAHyfRYG5H/J1TALHUJ/w0sduQ0Ihg=",
    "pom": "sha256-1PkHMpz71CDcesoe2J/eln8UpyuCaQD2SWaiBdhNGTY="
   },
+  "org/jetbrains/compose/ui#ui-text/1.12.1": {
+   "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
+   "module": "sha256-+f+ab8DUrZs9yYRB9jesKKHeRHekHbQ14BFVTE612kU=",
+   "pom": "sha256-1XZL326sYOpMcQAckCx+4Uzd130SbMsfK1CaJiRb51I="
+  },
   "org/jetbrains/compose/ui#ui-text/1.9.1": {
    "module": "sha256-lEvw4Xg0uVarRga3jgXG90MxqSVAcnYJ0Qq1cjd6F9k=",
    "pom": "sha256-jEFrj59tZfdBvaLWzwySOJjfJyA99Q2alHSiLNDhQig="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-android/1.12.0": {
-   "module": "sha256-jqylqIZKQQnqQrwnjt8OE0J7g0t2huOcOxO1luXFe5A=",
-   "pom": "sha256-g4ZgewT6TZktlg+KVWIsoN+hW0rirmtgjoLtxc/Dm+E="
+  "org/jetbrains/compose/ui#ui-tooling-preview-android/1.12.1": {
+   "module": "sha256-jTTGUvJGlVA9g+oWvVFs2kgFLfuohiqnx+bcA2OTv4A=",
+   "pom": "sha256-7LFknq7kSU2X1Vlp7Ti2vu4Qhz0hWRgJNvKiSPjrw4E="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.0": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.1": {
    "jar": "sha256-GfUAW6on378/Q1/u1E37qck4ujhqxnU9AKZ6JwzXIjE=",
-   "module": "sha256-m2PJakk5pSgK9KmXrZed8b82lZRuOQyeSa2LVgk4aaM=",
-   "pom": "sha256-EMl3r01SOEas+5zfJB7CqqJRltG90K3VN5dQ9eGKYbo="
+   "module": "sha256-efa6lKNIrj0YllydtImKnTSLvUu3YwHXDL3TTx/h1O4=",
+   "pom": "sha256-91ynOPi6wbfYkZSagbnKoHUG5PpM9UG+RTwe4kepqDs="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.0": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.1": {
    "jar": "sha256-2aTqcrJIW80TSYOl/AtcoQ9sj0u3pC+dVWxoMlS/Egk=",
-   "module": "sha256-W5laAPLZQXwzQZ1dWxHK1TP8vU60wSJe9ehHI3QLRlk=",
-   "pom": "sha256-LjLWQjdPRaBPABsjQBSQ6uvTSlNhsgrdVqpH926VPLY="
+   "module": "sha256-GTkf0xSggVYQ6GS9/TXl8GQUn8pKc248K0z03mrZmx8=",
+   "pom": "sha256-amV5oH4V4er02ncUUllMoQXcBelN9h5QK1z7Lov5EHQ="
   },
   "org/jetbrains/compose/ui#ui-uikit/1.12.0": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
    "module": "sha256-aeQIzHZJcv/hk3xlVzcmU8/5vJXxAdqGKTniqvljfIE=",
    "pom": "sha256-LkVaUzv8+s4MAKBQPEWAFg/39SIYX6SPeye7Gi3m3HQ="
   },
+  "org/jetbrains/compose/ui#ui-uikit/1.12.1": {
+   "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
+   "module": "sha256-4cO5iZH3cwL4H40tN+k3jpGarqWgLU1kJZwBmcPyJ5w=",
+   "pom": "sha256-5YAPv7pWs6Xil/t3wOXUyDaAZjK5JpqjhhgPQoZRwhU="
+  },
   "org/jetbrains/compose/ui#ui-unit-android/1.12.0": {
    "module": "sha256-AdJcEJ08Zq/dnHdWG5AZYNhvISlVz3cepiodODPvCv0=",
    "pom": "sha256-q1jxXm97YKIYRjyjF/A5flsTdB0TN/8FPqe3RReVDVw="
   },
+  "org/jetbrains/compose/ui#ui-unit-android/1.12.1": {
+   "module": "sha256-Z3HReDOjkX12YLV8Z77shDdNyp12QRmlWfLs+5wnY7Q=",
+   "pom": "sha256-ZrbDh1eFIgsld+P31LWlbT+WLrmPzcYqrzMtzcJUygI="
+  },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.12.0": {
    "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
    "module": "sha256-9qujSD1o4uSFdFe784YByX6W3/JDSTB9u2dQSntXtkc=",
    "pom": "sha256-wQ9jPN7fULG/ef/ohvgWuADaKWy9ipyrnLw/jkMeuuU="
   },
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.1": {
+   "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
+   "module": "sha256-seunpNVBYfwryFzw0l3kBUUGLk3VDxmdHPJifVJ/Ulg=",
+   "pom": "sha256-UqC2lhleLdW+oKt48EKgkZYcH5eZFJ0mxeBrbBUDyfY="
+  },
   "org/jetbrains/compose/ui#ui-unit/1.12.0": {
    "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
    "module": "sha256-oK82aL/9pLwNYDcll2/2PoRNXjcLCu5dblnpE7xgTSM=",
    "pom": "sha256-Ya7sl8VU/33WCiHNsAAbBPKLHXeyrtW1We4ufGJpXxw="
   },
+  "org/jetbrains/compose/ui#ui-unit/1.12.1": {
+   "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
+   "module": "sha256-zvX65Vr7dMR34FK+t9a1HGLoZ+1egNiT1Kc92LwM5gY=",
+   "pom": "sha256-5Unvz04Ue26T1fzVkdsjmbDaVzCAYSzOrTxwLGruG44="
+  },
   "org/jetbrains/compose/ui#ui-unit/1.9.1": {
    "module": "sha256-FlmolCDFHiAbVIr/NelCYi1hhV88cs8ee+5clIiBBT8=",
    "pom": "sha256-hjFuu4wXKvHU9vTIzTJfoP5s1ojiWkm4hYw+lfiaXeA="
@@ -3607,16 +4056,30 @@
    "module": "sha256-L8vR3XJkhMF++auXTmU93aTTBuc5FZWqkmxIfmmjf28=",
    "pom": "sha256-hAop6rur6hyAn+6F4Sn+4wOuzWMrPPzXd+QQOMfhjJ4="
   },
+  "org/jetbrains/compose/ui#ui-util-android/1.12.1": {
+   "module": "sha256-9HfJEIre2hG/TiCzkLMaeoyT9/FgyEK/4lybIp6djqc=",
+   "pom": "sha256-ZpsboDsC9u9CukhVgrDJ3tCbBDN8Gm/OiPPh3KQqo24="
+  },
   "org/jetbrains/compose/ui#ui-util-desktop/1.12.0": {
    "jar": "sha256-u4HpdIybyt6uuZurZH4hRC5i4lOjpJeiE8aOBAyys4U=",
    "module": "sha256-fJezf6ZGc+Z926WEV7pt94UcHIJ6uIxOtZv9QOjqdjg=",
    "pom": "sha256-+o3KnB6XWnz6rkseXAeeYLdCblK60h07SW1nreJA2GY="
   },
+  "org/jetbrains/compose/ui#ui-util-desktop/1.12.1": {
+   "jar": "sha256-u4HpdIybyt6uuZurZH4hRC5i4lOjpJeiE8aOBAyys4U=",
+   "module": "sha256-D1veh/vYrn+xyWCXSGJMCnfpF+6BeikWibgRB39J5B4=",
+   "pom": "sha256-ZVHa4Iti9u/yn69962U1jkNNy6Ft+OGmyrc5Eh7CQyE="
+  },
   "org/jetbrains/compose/ui#ui-util/1.12.0": {
    "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
    "module": "sha256-yCpm8gXLksPjvUTp5TLwxU6G7J61xOUle5FklXIYJLo=",
    "pom": "sha256-/4VTcqjWfQvb8Rsjqq6t66zdgNjfCgceea2Z5iyCluM="
   },
+  "org/jetbrains/compose/ui#ui-util/1.12.1": {
+   "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
+   "module": "sha256-E2v+rGFIBFwPCGKEu2JkHaijpvPjkHE7P8O/HiloCWQ=",
+   "pom": "sha256-sZlMEcOUu0UpnlhlVN7hifZlKcTQqTYF25y/yPM81TM="
+  },
   "org/jetbrains/compose/ui#ui-util/1.9.1": {
    "module": "sha256-gDfPzZEt7zCRG0ZBHuKNE1WmRX4FER1DVND+wzOq/Hc=",
    "pom": "sha256-klJCPEXmq6j3BO3hbdC/CB4HemYXELrephPtNyks1bg="
@@ -3626,43 +4089,66 @@
    "module": "sha256-4SY8Ztrr2rlHntzFqgsT4bv1t7EeREyIE1z3eImHmd0=",
    "pom": "sha256-04muUHpKblpkqqJ0HU7uoU7BV6YoBoFz5EvS3NZLgQY="
   },
+  "org/jetbrains/compose/ui#ui/1.12.1": {
+   "jar": "sha256-tr7Kzb2S6oOIUaC/DZVSvHTw3zsrrTlOdtxUehzkEKc=",
+   "module": "sha256-5RdM/kc0R80110Lzu7hwPATO/5al38K46hgmAW5vZt4=",
+   "pom": "sha256-/dvxAamvtlPwP+uzwx4RN7uuyGko0pkmyrswGxmfkqo="
+  },
   "org/jetbrains/compose/ui/ui-android/1.12.0/ui-android-1.12.0": {
    "aar": "sha256-irrkFr6Ntb9YYbdwWh4bsDNppF0lPw5U1CFbnoCsftg="
   },
-  "org/jetbrains/compose/ui/ui-backhandler-android/1.12.0/ui-backhandler-android-1.12.0": {
+  "org/jetbrains/compose/ui/ui-android/1.12.1/ui-android-1.12.1": {
+   "aar": "sha256-irrkFr6Ntb9YYbdwWh4bsDNppF0lPw5U1CFbnoCsftg="
+  },
+  "org/jetbrains/compose/ui/ui-backhandler-android/1.12.1/ui-backhandler-android-1.12.1": {
    "aar": "sha256-ZjqKIHI3mj3kRl19C/XsbQ0+CuHyGpFOA38clrVTZ0o="
   },
   "org/jetbrains/compose/ui/ui-geometry-android/1.12.0/ui-geometry-android-1.12.0": {
    "aar": "sha256-Dvpq+Nn/nI0okw3qvp7emETOLYzqtVLZ4jfKCEEuQSA="
   },
+  "org/jetbrains/compose/ui/ui-geometry-android/1.12.1/ui-geometry-android-1.12.1": {
+   "aar": "sha256-Dvpq+Nn/nI0okw3qvp7emETOLYzqtVLZ4jfKCEEuQSA="
+  },
   "org/jetbrains/compose/ui/ui-graphics-android/1.12.0/ui-graphics-android-1.12.0": {
    "aar": "sha256-dV7fB0/CpFWtfDUwgEj7dt4XNqYgw31/6MPeFIbnSr4="
   },
+  "org/jetbrains/compose/ui/ui-graphics-android/1.12.1/ui-graphics-android-1.12.1": {
+   "aar": "sha256-dV7fB0/CpFWtfDUwgEj7dt4XNqYgw31/6MPeFIbnSr4="
+  },
   "org/jetbrains/compose/ui/ui-text-android/1.12.0/ui-text-android-1.12.0": {
    "aar": "sha256-BuylwmP6wPfUA+jA08LrHWg3I81nGQHVg/FnW9GZN+U="
   },
-  "org/jetbrains/compose/ui/ui-tooling-preview-android/1.12.0/ui-tooling-preview-android-1.12.0": {
+  "org/jetbrains/compose/ui/ui-text-android/1.12.1/ui-text-android-1.12.1": {
+   "aar": "sha256-BuylwmP6wPfUA+jA08LrHWg3I81nGQHVg/FnW9GZN+U="
+  },
+  "org/jetbrains/compose/ui/ui-tooling-preview-android/1.12.1/ui-tooling-preview-android-1.12.1": {
    "aar": "sha256-NddSRJn0EQJJ8h8U5RrtfKw2O7qWQBA5WJtMlPIIkWw="
   },
   "org/jetbrains/compose/ui/ui-unit-android/1.12.0/ui-unit-android-1.12.0": {
    "aar": "sha256-NHip0IGP3n3kG4RRJSHUuLVTbkCr7zNMEFsHyQP4ZsM="
   },
+  "org/jetbrains/compose/ui/ui-unit-android/1.12.1/ui-unit-android-1.12.1": {
+   "aar": "sha256-NHip0IGP3n3kG4RRJSHUuLVTbkCr7zNMEFsHyQP4ZsM="
+  },
   "org/jetbrains/compose/ui/ui-util-android/1.12.0/ui-util-android-1.12.0": {
    "aar": "sha256-dtNZuHTY8M1PAXF8vv58s8wx6galDcptTZpTaOOkLHs="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.10": {
-   "module": "sha256-ex+asAI2BHlhjuCapscAWgKCw55wXlYSUPNYaoKDcpY=",
-   "pom": "sha256-yQrVB/LaHKtZSj7Z/kPLZeuK6+y68uxWDkzo9t6VDm0="
+  "org/jetbrains/compose/ui/ui-util-android/1.12.1/ui-util-android-1.12.1": {
+   "aar": "sha256-dtNZuHTY8M1PAXF8vv58s8wx6galDcptTZpTaOOkLHs="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.10/gradle813": {
-   "jar": "sha256-uC9WR9gdOsloj2PUUZJHKoLGmTZhjmu6HNKw/fqGFTM="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.20": {
+   "module": "sha256-bj08jSo3U5PWQ5WIKsgMnDpE6QAIgBo0/ZmhPLzJa/0=",
+   "pom": "sha256-Rta8ERO77oHS2fef2vR8KEHiWeqNWUJ1YHNJMY4LxoU="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.10": {
-   "module": "sha256-jtWvXG2kojPK2J8L7az8z9PvDhk5agILuXTi/tviPpc=",
-   "pom": "sha256-Cifo09QsTnMJBOQ1C9SpTgUrC1OBOXUHz9VVIle7spQ="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.20/gradle96": {
+   "jar": "sha256-iqxYnvPHre0G3eZbhIBBrZEP0r/tR7BjxJ5DozUZJks="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.10/gradle813": {
-   "jar": "sha256-0xLrfWmo1axTd8cSVGZlyblKY8qPyc3TFUMfEGcugJE="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.20": {
+   "module": "sha256-z+b7GvP32gFCjvS/Tjjhx2Y39OEIrCLxXf5Mcz30CNQ=",
+   "pom": "sha256-hNf44VqoBKyjrKzueQYGbj9n2YwI/QJ9Eh8QLociBtY="
+  },
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.20/gradle96": {
+   "jar": "sha256-DAUIJdZWVNCsj2upQJ+6gk+HEA3wDnYwAkKr/pobmJ8="
   },
   "org/jetbrains/kotlin#kotlin-android-extensions-runtime/1.9.23": {
    "jar": "sha256-8Gn4ePD840pbgRFk67PAaiDRWxBhFZPSnVtLDoVeAt8=",
@@ -3672,12 +4158,9 @@
    "jar": "sha256-+RXIRRlfxd7f6JMFfPpsuAalgZ9Gz8pAir70g4F/Ov0=",
    "pom": "sha256-ymWInSprXzNgNcNFj1fL23PTAJWPJqa/UL/zELWRi+8="
   },
-  "org/jetbrains/kotlin#kotlin-bom/2.4.10": {
-   "pom": "sha256-O6/jfBQqdSfxEHgjrWQ66y84kz2yBZR7n/IdXdMSjow="
-  },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.10": {
-   "jar": "sha256-uidItn+3sk7hQB7s/uMutn3QVchaWaV0IYj3lUd6Ecw=",
-   "pom": "sha256-AcwyrTsRJ0REk50GQky/Q6PiB+h3aD0chRGWyhkIisE="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.20": {
+   "jar": "sha256-kQrJB92873sAvipydV4k3rRGRqr8T0jtaZFu5bBiZ8s=",
+   "pom": "sha256-GEr5rBqvaNDJaHVGXp05iSZYbYMRmrv+G+WXk5i4kW8="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.0": {
    "jar": "sha256-ZpFzNUl/mrdaNsNLPZC60ryNwlbDSyQT7NDJRn/PWX0=",
@@ -3687,10 +4170,18 @@
    "jar": "sha256-OVPSg+dxDJkGcuQDqH3zk9lyapvz4XIZTrtcM+Bi/LA=",
    "pom": "sha256-eCQqlED5JADq89+NIQitcG9mmlMSWEWn0x0998TeRDk="
   },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.20": {
+   "jar": "sha256-R6Yi3OcjGxkWM0tpoAvBCUrfZXfmSS+fBrPZwkUP5Fk=",
+   "pom": "sha256-6M2f/X0IhroaF5XL9KNKBmgfGEqlDyVobv/u+zwfVvU="
+  },
   "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.10": {
    "jar": "sha256-zcxQ2AFvQlDn3GGCLyjyJ7qam30/nrVQPDFesSGI2VI=",
    "pom": "sha256-oIGnlvgormRLWZUPByzQC9ZKx08SsS6DA5najeLk+jQ="
   },
+  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.20": {
+   "jar": "sha256-k30pYfwLlXpQw9haFPzBvQWF8iKRZBNolbYjaRZgybQ=",
+   "pom": "sha256-+On2R6AL+8I3493/OJGy1OSpR2EblJKBZY+Dbe8wQAI="
+  },
   "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.0": {
    "jar": "sha256-UWi4ZpRfasH/y21MiM9YJJcklGnC5KTq/AvNNbWiZKk=",
    "pom": "sha256-hW1ZOVSJJ26T7bQ5DJk5feg+INJ1csUjjFbtIeQ0M9o="
@@ -3699,6 +4190,10 @@
    "jar": "sha256-eByVoo8FPe0tGDuBi9rpjbPW0V68BVXOz2SAD+oAOzs=",
    "pom": "sha256-rabst8tUTvL87nPiUsMfgMjjQsO9tRu5mZ/lf+wEH9I="
   },
+  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.20": {
+   "jar": "sha256-J30qzI99vvNk3KM/d3uc7q9f2APwdlLCvaFOFV+DB28=",
+   "pom": "sha256-ivUu+ohu7UXFTVaLaS4zm3Ddx8dovumrnC0vlu2LsOE="
+  },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.0": {
    "jar": "sha256-B2wKf4TTA/HjkHdEEMhni4tYT6o/ZCQ1+T0uToHavnw=",
    "pom": "sha256-SFyj1RGqOEIH21cG4HQdx5rORdQOBIn57ylzGq+xT3w="
@@ -3707,6 +4202,10 @@
    "jar": "sha256-SjL2NSLvRyavve4Xg/BWmEmavHpeyt46bK+j5AdFYu4=",
    "pom": "sha256-8bQxw3cX8NRyzQU9yB2JMgTLWSgPgDXWNvU0vHxdjbQ="
   },
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.20": {
+   "jar": "sha256-aPtvJmpmRjobo925m5bl6yAqsZpcpOO1ba1e7GJkHH0=",
+   "pom": "sha256-ehOrLYGKXekq+iMASqm67ZlnG7SFU7cJjPkg+nhcM1E="
+  },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.0": {
    "jar": "sha256-wrJejByT7EFrpDJ/XjHq7A8MiEckG5NT4pS4253OVk8=",
    "pom": "sha256-9deFQBCOe7yRYiU85SxCUH6tLlMJRSE90qO3k7WQxTw="
@@ -3715,6 +4214,10 @@
    "jar": "sha256-kwljii7gPmvenvS3REBVqUuEq5BlY2ddcf+a7LZNqRM=",
    "pom": "sha256-w6209m+/qoQ8AZtALSx+XwiA0ylWvY3YQCKUYXclEQI="
   },
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.20": {
+   "jar": "sha256-z5cWFDBoP7mvltxqcBf/rh/oc3uA0S7uEfL+Pnb43tg=",
+   "pom": "sha256-Jp2YzExoZwwR5K60BOHHxvMbeCMhkI1yaLolzSNtWbI="
+  },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.0": {
    "jar": "sha256-rZYIFSdA6S2Uoni0/yyoLEv1/47yGSIOPAeutVRjjO4=",
    "pom": "sha256-Xh7RVsuNOLYeLMxUbb2LK953g2frKY+Idb2CD7/QsPI="
@@ -3723,9 +4226,13 @@
    "jar": "sha256-noadZlBFcoUvQhvLFiXA1WTCs8jOy/bNX+9+fzPgAT4=",
    "pom": "sha256-GAc4diyJQcTjDXF0qSBxlVvYaVhzMteF5hORFnyCvFo="
   },
-  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.4.10": {
-   "jar": "sha256-B+3/lsYZbFNUyqJ1t0hhZ5TMiIOvAuOA0JHSIfAr3IA=",
-   "pom": "sha256-3LrrzWOOrqKt4Uzq81Xy0YN1cKA4sNZdMtf44+Z6co4="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.20": {
+   "jar": "sha256-zEZ8W2Pap0Qda/ty89VZ1og2zmHNv5/I4eOnbsSIPS4=",
+   "pom": "sha256-RWaUYoCXH+jWeZDug0gK9IDoRlkPMlpAlR9iZX4mpAo="
+  },
+  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.4.20": {
+   "jar": "sha256-5vwQH9C4WSkR3lf5anWwngthWOrMvHHd1sqC4F4DhqI=",
+   "pom": "sha256-QTvHy4LUnQIOP8ovbLnpBZVLUySoa7lBuRE92DvXdnM="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.4.0": {
    "jar": "sha256-9Ubws2mcSYTzIN0DCA3gXK1hBkIIuo833w0/j0p/0Uo=",
@@ -3735,6 +4242,10 @@
    "jar": "sha256-o9GlhU/ZJ2beHKN/8AOoItPaIDmQIAg4TdH3N189XPk=",
    "pom": "sha256-9t6eOg6JrdjgQ/p2hm2aL/EPuHljsTljd7uwDCKf3m4="
   },
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.20": {
+   "jar": "sha256-iVMnVvwlj73hd88WVDg/FRJ8BI0XUlFBySLpqglp2Zc=",
+   "pom": "sha256-N8/2auNMkk8Pc4EG7rcjTnrOiA8ZneM2Lpk/SYcCWtw="
+  },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.0": {
    "jar": "sha256-ODCTr14HhDW2AEPRm/qD62GRvg9NE6KPscig86sk/mY=",
    "pom": "sha256-yzbngPyznuCaq245j5vV6if5grtuGTKXQqIOsuvcKTY="
@@ -3743,64 +4254,72 @@
    "jar": "sha256-VH2Wmi6rYC/gvf2fyxtWOlxtMAmdM1E5TWQn66gohGc=",
    "pom": "sha256-RO0aSQpLZGMT/AvCaDiXoerE2Ma1fAgl0+gfp8o3bTU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.10": {
-   "jar": "sha256-FcO5jxjIdLmsW+JWXzcks+r2xs9X3HhNc1FqIqnkcM8=",
-   "pom": "sha256-RPxaCnEckt8W8A01ddDyxKJk9Dqy9YjkVbPGBDEk/VM="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.20": {
+   "jar": "sha256-7vcs+PF+bZjTPlt8fhyrMaHPX8NAhN1eVj57Hz71NDU=",
+   "pom": "sha256-ymMc58fMKo7LR9NGK0KQBMHNNIhDez9znjXq/qIDO/s="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.10": {
-   "module": "sha256-reKOGDGyIuFh4AwSDVydVvnU/jsKq+2eVJEtcatu6Ms=",
-   "pom": "sha256-3nNT1znWscbH0KnwKrsXL/zEJbEws4xWfTdm1pvvm64="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.20": {
+   "jar": "sha256-/UANc/Y17YOHXnUJPEClh4QNSvOZ3PaTEjm6j+Rp74U=",
+   "pom": "sha256-2QPhsbYzzdfIXlV6RCawx7hYQGWkb+YmgmpNo3kPlF0="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.10/gradle813": {
-   "jar": "sha256-dMTk99A36FC6tmbbEskKSeBl2Ulf0t/ap7w53ZYwg9Y="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.20": {
+   "module": "sha256-S+o4mdraVBweSCJGslc2eOrt9hGvfxZ0zgoX1cPv/cA=",
+   "pom": "sha256-Jyo5y/E/uBX8BQlDeIy7g7k4rqVNgagdavhhudwTomw="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.10": {
-   "jar": "sha256-NVrFZv90100jD3y21V4u1QFYtMKPwYb8jYJo6P6YaPQ=",
-   "pom": "sha256-B07g3UCN5UKo5Lcm2q2CncM6nlbdtPQ6AOubn2ev8X8="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.20/gradle96": {
+   "jar": "sha256-/J4Y+E8aWAVTKTL1KT7BESF2kmOzlmQfd557Z/tCUKY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.10": {
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.20": {
+   "jar": "sha256-o6VTUoeTBCjsvUoybLnX18R36fGoHpVzw8lzlAyPFHc=",
+   "pom": "sha256-0Fnazm5282gIzpToWIpgMyRxbQd2e8h0IGA2eUujvQU="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.20": {
    "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
-   "module": "sha256-fog/v+nSyc7UqPqZIXqN1BO7FKfqky7bvaNdXpGlEZo=",
-   "pom": "sha256-lg7wg2JqdGbqFgeWuUAEeqO9tr2598vQ1bi3TqNw5mE="
+   "module": "sha256-eoyNEoeCtPRrXYMcftolE9hx0yGkg6Q6rb53+XIky2Q=",
+   "pom": "sha256-mUlQhQWs3AmtK2eyR+O1i1dJ86nOh/mSBqXkyPCi+cg="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.10": {
-   "module": "sha256-DncT2EYF2gvuA4tXjzF5WILM1yEiCnnMNnNqya+ctBI=",
-   "pom": "sha256-W/jyYC561MeHXyp08HNgxBY+SAPgcz7ci2nyDRBJWgs="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.20": {
+   "module": "sha256-iojPUt5fucgpcwsPWuwfzTVjPml4ceJWIw8JkDx03UM=",
+   "pom": "sha256-k026epd6F8AI2sbIZwyMhlGakc7bdZuaj3cEAAXpXcU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.10/gradle813": {
-   "jar": "sha256-E+Ishp3zly25SWtHvygV+8+2HgQ5+Wy9jWrrkStIE3U="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.20/gradle96": {
+   "jar": "sha256-b0lojyxnFdYPXcUtTBramSzkvtYFPRvW5XnJOS17oO0="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.10": {
-   "module": "sha256-SOtHVihNHX6iRjnSKGHxX/DLaFoVMxpsajZ0/0S68Ck=",
-   "pom": "sha256-cz/M2gOuNHc+e1yF0OJ4yJffKDNwBZyzmCX3wDgeSbY="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.20": {
+   "module": "sha256-bfp9/aYZrSSOQTzzE8MTcF2wqg28QQs6jg2SKs+oLJQ=",
+   "pom": "sha256-cLBx3EB0mVB2yXx0l5Lrz/afEOY20eLyxo3g3gI+Ajk="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.10": {
-   "jar": "sha256-lxu5aLSvEJMrzBjzOVch7kjMFmWXtQkmcxru/zNAhto=",
-   "pom": "sha256-E5s86NZVgH62ikV5jwQyl2CyEGZpqzMtKsEIhD11iyk="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.20": {
+   "jar": "sha256-4TyA8vlq/ON9d253roovXE08cvSwUmJxaUs2eG8n0zE=",
+   "pom": "sha256-se21AYPUVJrQ+0SUmFNatBhtSR2GrTFeAYe8ufnHSW0="
   },
   "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.10": {
    "jar": "sha256-xeVDQS+Boy/0YRqIbhg5n6WvoVx34+8v3A+qOXrYq84=",
    "pom": "sha256-vr3VthFajTd+3Y0A6MHUz8rL8rwL27ckjUPFx6Gbr6s="
   },
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.20": {
+   "jar": "sha256-ICUjHsgskytWElkWsdTkEWPTLTwFgW3ZVGFpoQTX3T8=",
+   "pom": "sha256-J7G4fUY/7MfyfrhZNmya/Rn9ek3A2H/PcLfPPNg8ynk="
+  },
   "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.20": {
    "jar": "sha256-FyZLlpD+7TSqi459VW+y55UfaABGLxFyQ/upYgEBT30=",
    "pom": "sha256-DF/7/5dG1Ca56GasBWviiSizGKJc3FaDkIHsRJspzZc="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.4.10": {
-   "jar": "sha256-duxV+Wfcj1dIGiez54aMyXyzKWTW0oVReu8xDD11SkQ=",
-   "pom": "sha256-m5HjjPyE6qNBgxQBksMH3caPSkxgNfVUxMIuFfM5Fsc="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.4.20": {
+   "jar": "sha256-dhP6L3vPqJMQIEH/pXVn+zmMMaCFg0owBDwJ5SIuIzQ=",
+   "pom": "sha256-RTugcciRZcvfyHfKczpPOMAfwvSJTpolnXZR8Rds2Aw="
   },
-  "org/jetbrains/kotlin#kotlin-parcelize-compiler/2.4.10": {
-   "jar": "sha256-chkekq5ZtM6xYzxNZL8nYFkF1kxuxg5S+uNK7Sawio4=",
-   "pom": "sha256-r6T3x5+asRg/7omLcKvEHu/XMGo0fM9VTEzhjc9ppr0="
+  "org/jetbrains/kotlin#kotlin-parcelize-compiler/2.4.20": {
+   "jar": "sha256-LjVgyrgzNEUVxBob5v5iHkEU03BBxlLzU231cWYujxE=",
+   "pom": "sha256-4OH4iwcF2g7mJwnXAOGst/QnupKZXqLbLXerN22IOJc="
   },
   "org/jetbrains/kotlin#kotlin-parcelize-runtime/1.9.23": {
    "jar": "sha256-0IGHmZPtWS2zMynDLbMJHf5oQbJY2rd7ggXaaVGjfGk=",
    "pom": "sha256-b6RjynGl3woQPHEYUQKuT/wBMWWES5H9JhgB0Qv4H34="
   },
-  "org/jetbrains/kotlin#kotlin-parcelize-runtime/2.4.10": {
-   "jar": "sha256-dBK/a6/FXAVuS/iH/jT9prCzvDNHh2LEH1UtuOatNzQ=",
-   "pom": "sha256-IktN41lqeJR+DQYixG1juI3AGo0VnyZa3Zr71AFOSOY="
+  "org/jetbrains/kotlin#kotlin-parcelize-runtime/2.4.20": {
+   "jar": "sha256-z4r/+eCQGBb6i6cDwe9m2Njx0xqcTuQRwvZLL+5pEGw=",
+   "pom": "sha256-BfEV0SAszpOeZmcU0a9M6vU5ktpcMtpj60s8VfQCn70="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -3834,32 +4353,52 @@
    "jar": "sha256-9KWzDC/fvjhrCXEBt5idvuo3Q8BjlhNmZHhOCOFcaJk=",
    "pom": "sha256-7c8OLNcJZGxOWUW+DwpJIKDz9BfzKHVnRqKdkrI7FZM="
   },
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.20": {
+   "jar": "sha256-/FoZ33i+RF2E6DUuDQEJimqBgTJKpQxve/hQM46B4bQ=",
+   "pom": "sha256-3Q44RrYabWQTAJWMxS5Gk817R70dYmUF84Oy+dI63g4="
+  },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.4.10": {
    "jar": "sha256-1TmZgs2/WZT386cxr6z7xcIbeX2X/9cyi2LOpnAQMHY=",
    "pom": "sha256-GFY2qRwY8J+K+H+H6heIwtVfcqaIAhCgNlpaakTWGDM="
   },
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.20": {
+   "jar": "sha256-M4X38FmEpkiICbAVcn7KmuunmY3FmV2HtK5dycjUEks=",
+   "pom": "sha256-LPlaPK2QeLHmFh0rfOEUmd/rZMibdV7wqJsDgIuvK9U="
+  },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.10": {
    "jar": "sha256-FWxo/4FiUcnSl8kNd+fo5RPqrVlCd87lCjb67dvoiTU=",
    "pom": "sha256-B9mROoMxfCjKdwS+DBCaFCmidiNuQ76LmPh9vU0Cr60="
   },
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.20": {
+   "jar": "sha256-brjOHXO4kQeASzvfKVeR9SwDlMvhi837kBA67pVeocU=",
+   "pom": "sha256-VP5K9jrcx89PVn62ci4FGC9jdEOiY5T6Lvj/tkGQazU="
+  },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.10": {
    "jar": "sha256-Hc/FSV2MdJZvy705JAqcD4qza7T6rS6l/8AAxdd4UXE=",
    "pom": "sha256-qAtGPcTj3ldVXE4bbnNljUCsIVsniPTBk/VskbNJTKk="
   },
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.20": {
+   "jar": "sha256-2JWxgsTHvb1ojvs2Col/IYJ3TZHmxXp6y+styPE/X/I=",
+   "pom": "sha256-D6mJEAu1S5TOqSISqaHOtD741HhuJAWxel3NWQC8Wv4="
+  },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.10": {
    "jar": "sha256-C3UYIZ2mm0J+Cz+EDxPigNueYag5x9P/CU3kYw3byfU=",
    "pom": "sha256-QDoSkR3HG0+kwuPcMFzZjg7z/qH6vOctCmVtz4kLN3U="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.4.10": {
-   "jar": "sha256-sUZ7UVx92LJKeb1AKkGsfSwgjGvpa1tT0h+BR9ZWb14=",
-   "pom": "sha256-WRqT+XWZVNJPolbKuVGCMFl7hrfyGOrTxZqie5H4ZU8="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.20": {
+   "jar": "sha256-K+Q+Vr2vONsw+HNHrU9C6c1pyoQz5Xl4AUN5GTOwH6w=",
+   "pom": "sha256-4cUZl/TFETt09v24ermsIAjG0Z3WyrCYYXDP6rKx/ZA="
+  },
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.4.20": {
+   "jar": "sha256-IiHseMT41zZ9+am9QxDJFsXvcBUPtJ7qzyOPB082i1I=",
+   "pom": "sha256-CjT4ZvMeabCvgfzep0bLuX3MPZ/6/DPHKCKwvYHMc8k="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.4.10": {
-   "module": "sha256-7vr5lYCYil0SDiLDDr61XPa07kZJRlcaQb+8vL34Sb0=",
-   "pom": "sha256-tuUt3Qrzzrww/d+nwPyFWNe+6xJBWCuzv6MsclWejHU="
+  "org/jetbrains/kotlin#kotlin-serialization/2.4.20": {
+   "module": "sha256-ow0xg9UaqLMfCHuEzvkfOnTWsaJQkPNw32oTgNVQeuA=",
+   "pom": "sha256-Q4qZ+c1E/neWobiUswe14JRRNMgk/nTj9jvA9SWeiAk="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.4.10/gradle813": {
-   "jar": "sha256-4OaeExlPOkj+csXh0MGHTQbWmjtLmmHwqSubufRQAVc="
+  "org/jetbrains/kotlin#kotlin-serialization/2.4.20/gradle96": {
+   "jar": "sha256-6NAk+H5cwK9AKrJLaaxfQUPW6Dgts8CMx/inJCVErN0="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/1.8.22": {
    "pom": "sha256-pysR3wi1Mi16Xo5iB4nuPkz+846GxDDn0RO/qeVMWB4="
@@ -3868,9 +4407,9 @@
    "module": "sha256-6Y6oxE+zaCDQG7iwAxaOI6IhtAHLQyVtcjo/C3fWFsI=",
    "pom": "sha256-XZfiDNWGLoR6aYF1uTno3Fxr11vtmZ1vPU6ghIESFsA="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.10": {
-   "module": "sha256-Xa9+3NbWMF0LASG+WXqdUElrq/0pkL32sI/XACWpTdE=",
-   "pom": "sha256-AG6dbnsq+nfK5w4W2Ak1yeaqv1r/WUOClXrgcV8tNoc="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.20": {
+   "module": "sha256-FSGIFpfttF1z8iPVPlFk2lJ0IPHtEvuqwVvxgbZtXpI=",
+   "pom": "sha256-LEyUjLJqnIdHUPevqFau6vB45dmNpaKl+FJFjlMxVoE="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.21": {
    "jar": "sha256-M9FI2w4R3r0NkGd9KCQrztkH+cd3MAAP1ZeGcIkDnYY=",
@@ -3880,10 +4419,6 @@
    "jar": "sha256-z5XszGzHhN/0ed7guINPNYS5MpLMXZGXLoL117nhPjs=",
    "pom": "sha256-vklJB+DhnHi7ghFUr6F3bVrXoFi0qzAJD3Q1Sw4TON4="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.4.10": {
-   "jar": "sha256-56j+fKzzucg49rP8sm391B+ERVGjumf9P5WaDZ1cC+8=",
-   "pom": "sha256-kk1NXVO8CbyNA8JiMZ3QG3/YdtQfTP4wlvWFxC/2qkg="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
    "jar": "sha256-PbdSowB08G7mxXmEqm8n2kT00rvH9UQmUfaYjxyyt9c=",
    "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
@@ -3892,10 +4427,6 @@
    "jar": "sha256-iXS/3Qix2BhD/o0R8HKatuWzwfiNZx6+DABjWBKc4Uk=",
    "pom": "sha256-JWnPWpgHJPFAFXUB2zbf+rkZzQ1EPS4UtaNaL5b4T6w="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.4.10": {
-   "jar": "sha256-CDRrf0z7pAwRORYcnzC2gZn0Jc7PO2PeZ4OAY/NKBcc=",
-   "pom": "sha256-O0/XwE1zlcr+fh4d7oSSYb/gPGjQVFlBjLNWBXUM2ic="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.1.21": {
    "jar": "sha256-JjvcZ54fYgEtt7CReWJ5ttcc829Hl6mP8azgWDXyAcg=",
    "module": "sha256-DTc1BD1ot6WvtE0n3mX4Cp0rIIRicJwu27SP1bOVrYo=",
@@ -3926,52 +4457,61 @@
    "module": "sha256-HASpjxIAyHBdAV3wiXchFYnuy8h88cTG0oqSaC/oRG4=",
    "pom": "sha256-n4HyXpa5GRUzkt7VO9MyFudmJJCc/QgKPtsnjUT8NPA="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.4.10/all": {
-   "jar": "sha256-0OSdYm1Dxmd8nduTluiLSK/uSyG0CCsPtx2JSy+gbA8="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.20": {
+   "jar": "sha256-IibeRj0wnUpVAKSBMgs96lFaaYHcrh3vUx+8FYiE4l8=",
+   "module": "sha256-r7KAUqxsPWBcD2YYFuplPgc+sDloL+01v6bNxwTAkRw=",
+   "pom": "sha256-vWmzgtuo4reuOEY3XrLxOJAX65CJhydwUa5OOs7IyTg="
   },
-  "org/jetbrains/kotlin#kotlin-test-junit/2.4.10": {
-   "jar": "sha256-GXy3pC/3c+sMdv10fyWd0VWJeQNk0VWf8tOOCY1QZAE=",
-   "module": "sha256-RoI0PpsHXgra8Yn8E1PoXIXcxyGvsc7IwBtC85aNuII=",
-   "pom": "sha256-VCECbc+PhpxxnZzuv0byWcgttZ5SQsR6PS4XtDK7fgM="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.20/all": {
+   "jar": "sha256-dNnXzxErvz0UYSu5+4Z0VqCuNjmNMw34F48N5Cph9HY="
   },
-  "org/jetbrains/kotlin#kotlin-test/2.4.10": {
-   "jar": "sha256-XTNKexfOmyI+TbNeNV8AgvsFUdNsBCSlmb81aGuiq3s=",
-   "module": "sha256-r8t4FGk9lNPmJDO0e0N9dvwBuEL1ixraRCKgRNKc1PA=",
-   "pom": "sha256-bKZpz366HDJ8TR0xLfH2JfpNKQXzlsTloVxTmaGY9S8="
+  "org/jetbrains/kotlin#kotlin-test-junit/2.4.20": {
+   "jar": "sha256-ilxJj6PMBPRRSYzU/51dgcxunwjWtascs59tsJ6mnR4=",
+   "module": "sha256-LuOa0kMH4HRctITGtFgu/nIGY1GdFUyoZxdGXz4g1So=",
+   "pom": "sha256-MpSdereZ8BlCZcK743Cge5aOt7IuUnsf3Z9dthjzfsE="
   },
-  "org/jetbrains/kotlin#kotlin-test/2.4.10/all": {
-   "jar": "sha256-V2DVLudpZBnA/Z9zrrs4Z7yGLMpxbtkgtHCyd2fLx4Q="
+  "org/jetbrains/kotlin#kotlin-test/2.4.20": {
+   "jar": "sha256-+igdZXiYo09rDHOD83TwoBYeYbbOoAlfE12RdyHWPyI=",
+   "module": "sha256-DTAI7vPikxUkMI4h9A74ihzVS+HV/c/AKkzfJZn+LQw=",
+   "pom": "sha256-GssrszBMcGZSXZLbB9j19e1baUucm4EEpviddcyu+Tc="
+  },
+  "org/jetbrains/kotlin#kotlin-test/2.4.20/all": {
+   "jar": "sha256-UdIWB5O90UU5CCmlug3OtF9eApJL5KrGccORLkr8jJI="
   },
   "org/jetbrains/kotlin#kotlin-tooling-core/2.4.10": {
    "jar": "sha256-WeowU3LjordBd2Tc/s9kUGag2bF5KrQK/RXBzIU1tYo=",
    "pom": "sha256-WQJIMoqGPY8ADvBjrA7otEg/UtPiL6UcokPOf2p4x1w="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.4.10": {
-   "jar": "sha256-Bqmg+JiEwcGoa6qWJgI42Sf7AnB3ume7XSlYr2/Xdtc=",
-   "pom": "sha256-PJykPr/4Q2bn/yh0K3R1VTYZxfD4rMLXqXmm9LQ3yBo="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.20": {
+   "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
+   "pom": "sha256-Kd157SvB5k9r/VzPDBM2xrbBHuKmngxYXj+tL0W1Ml0="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.10": {
-   "jar": "sha256-+bDMM1QsU9gwBKtK7/b2UV1QnSbhTnj0IO6uKkWfSSc=",
-   "pom": "sha256-YG9w2HiKI/mwFwORB9AFJI0Ih0gfCBXmKEupppM6e3s="
+  "org/jetbrains/kotlin#kotlin-util-io/2.4.20": {
+   "jar": "sha256-lE7b7A9EOLQJmegYcvawWwYEq6xu0R1ywnhG0Zg18kw=",
+   "pom": "sha256-hA+IjzYPQ5XAln4XYguW2LDPUYDv4qIU/avU1mZ3Zls="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.4.10": {
-   "jar": "sha256-QI070W4PUTrC9PBKeIcXAZJINggcLMd0qis/c5J45DA=",
-   "pom": "sha256-Yx2/78467+od41c9jcHlSRm+mviMFCUF0zUhJ9hKu4Q="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.20": {
+   "jar": "sha256-dQJ/0FOllKsf9kqjYMsdbRPpp+N3VYNQi0gR4DM4I9g=",
+   "pom": "sha256-kMXICSlVpgGJjHT32uOUX7DQQdUZHQCbq0HVMPhAL08="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.4.10": {
-   "pom": "sha256-IC7H9YxuI/vsopOD6jPOyaToVHgm5wrIeAA3THh7P4A="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.4.20": {
+   "jar": "sha256-Olj5qCN44T6lBFJm3iwJqOWgXETdkhMcSoN5T9PRzso=",
+   "pom": "sha256-f7BR9Hu+AfMYofQ04qftYaRG/Mek08y1pEwrUQWw/Ws="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.4.10": {
-   "pom": "sha256-gjDYT7eB0WFCSJtYWWymc1mJOdooe1Vs9gEq7Qq4EsY="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.4.20": {
+   "pom": "sha256-87J5EARcHh4hy0jWin4XfqGko92kZ+VGwVwwucCYGHw="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.4.10": {
-   "pom": "sha256-o0zV1432lv0PnCmjfC/3AN98IJURev3+DEfEGyFaL0w="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.4.20": {
+   "pom": "sha256-d4zJfOdj1Bfhp3kCcpPThtdWRURg3emmBSeiD0DOMoU="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.4.10": {
-   "pom": "sha256-OZZNut4E3dUFjQ48L33YnzKYnCNlylfxRU1dtcxuU/A="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.4.20": {
+   "pom": "sha256-ntGwSpnTgkOhWkKzfU3EuoTKd/Ndd8CBp8IgjUOeEiA="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.10": {
-   "pom": "sha256-PuZ5adgb3vNw+DHx1T7Z9jjR/q0DL8ZAX98Bg8pR2vU="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.4.20": {
+   "pom": "sha256-GWSbjGKuLkOQ0Iv3Ymj/+zBiKN2f2DfnK5eolX47sKw="
+  },
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.20": {
+   "pom": "sha256-ENzTzOnxT/+2TcHmdGtv+8tYEWbpQE/CFUkYYhj5kWE="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.28.0": {
    "jar": "sha256-OVduxGuDQS/3opCdJMzLupBADpH5qmeyUDCbwIcuz1I=",
@@ -4025,10 +4565,6 @@
    "module": "sha256-0aJ1eve+TxlBdp8i4DqIE2F1dNYc9scDBXd+tZSolTE=",
    "pom": "sha256-RfbcW0x89GJyVXjCl9ejXJt6oIpGKEhXzK/pjqu8BvE="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.6.4": {
-   "module": "sha256-aFFlWeb4SmIbl4PNiSpkYwzNeHWENYjds/BQFCXjPxU=",
-   "pom": "sha256-SffjJHTWQ5bs4sAU29wiBNZlz6j9c+aaahs/qxOBmLc="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-android/1.9.0": {
    "jar": "sha256-vXg6zS+XOIRdWDgPRvRbXN6V0MsDAn1WclM4smv8TXI=",
    "module": "sha256-ffHgTXfwzEEYkNmZqUSbDjvNTxWaRsMGCxECBMpgfUM=",
@@ -4040,9 +4576,6 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.11.0": {
    "pom": "sha256-9lhgvOWKK/rfBf3FFtODM0IfDjh/74fiREnAOUyA0lQ="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
-   "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
   },
@@ -4376,15 +4909,15 @@
    "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
    "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
   },
-  "org/slf4j#slf4j-api/2.0.18": {
-   "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
-   "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
+  "org/slf4j#slf4j-api/2.0.19": {
+   "jar": "sha256-6R/21yBgnnoZT/51jD7VyE55hheuB7Cg9qT+IpdBtLs=",
+   "pom": "sha256-sEpIQ+qimWaAfMlQip8lE/pWPQ0HlMsO3WqNLI9GINA="
   },
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
-  "org/slf4j#slf4j-bom/2.0.18": {
-   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
+  "org/slf4j#slf4j-bom/2.0.19": {
+   "pom": "sha256-4UqasYD2AkfzR942m3pEzNWR0MR/TZa8ZEBWxPg7UaA="
   },
   "org/slf4j#slf4j-parent/1.7.30": {
    "pom": "sha256-EWR5VuSKDFv7OsM/bafoPzQQAraFfv0zWlBbaHvjS3U="
@@ -4392,8 +4925,8 @@
   "org/slf4j#slf4j-parent/2.0.17": {
    "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
-  "org/slf4j#slf4j-parent/2.0.18": {
-   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
+  "org/slf4j#slf4j-parent/2.0.19": {
+   "pom": "sha256-RSgx75b76+ZNhV3VyY7GCG10eKnlaEIsg0PG2gCydQ0="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
index 150738c3366e..c11b1bccc86d 100644
--- a/pkgs/by-name/sc/schildi-revenge/package.nix
+++ b/pkgs/by-name/sc/schildi-revenge/package.nix
@@ -14,20 +14,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schildi-revenge";
-  version = "26.09.12";
+  version = "26.10.01";
 
   src = fetchFromGitHub {
     owner = "SchildiChat";
     repo = "schildi-revenge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8bI2cysknSHohBJky17rHPV+BO3bsTM1rjbTIRRmUQQ=";
+    hash = "sha256-5AOxfJ41/9MIvhbmUXdU2fGBT48h8dBAm77P4xlWei8=";
     fetchSubmodules = true;
   };
 
   cargoRoot = "matrix-rust-sdk";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src cargoRoot;
-    hash = "sha256-cR+0Y13VJgevuwz7LlhQuLuRx50FYycj0dUnrOCgAbk=";
+    hash = "sha256-6v5VqUwiIfkGhByoZN9hVm4zANAgTWHpPBdVHGFmGNc=";
   };
 
   nativeBuildInputs = [
@@ -38,23 +38,18 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     rustPlatform.cargoSetupHook
   ];
-  #broken entry unused entry in Cargo.toml, can probably be removed with next update
-  postUnpack = ''
-    substituteInPlace ./source/matrix-rust-sdk/Cargo.toml --replace-fail \
-      "ruma = { git = \"https://github.com/matrix-org/ruma\", rev = \"bf21677a8fcba04fd01e341809eb5991908441a2\" }" \
-      ""
-  '';
+
+  # Workaround for a Vergen related build failure
+  env = {
+    VERGEN_GIT_SHA = "0000000000000000000000000000000000000000";
+  };
 
   gradleBuildTask = "createReleaseDistributable";
 
   gradleUpdateScript = ''
     runHook preBuild
 
-    gradle composeApp:dependencies composeApp:checkRuntime composeApp:kspCommonMainKotlinMetadata --write-verification-metadata sha256
-    ##### Fallback
-    ## If the update script starts missing dependencies after an update this should still work.
-    ## Unfortunately it also unnecessarily builds the entire rust crate
-    #gradle createReleaseDistributable --write-verification-metadata sha256
+    gradle createReleaseDistributable composeApp:kspCommonMainKotlinMetadata --write-verification-metadata sha256
   '';
 
   mitmCache = gradle_9.fetchDeps {
