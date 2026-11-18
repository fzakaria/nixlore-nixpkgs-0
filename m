From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-lyrics: 7.2.0 -> 7.5.1
Date: Wed, 18 Nov 2026 08:40:14 +0000
Message-ID: <589817.patch.ae3507d201ad@nixpkgs.nixlore.dev>
In-Reply-To: <589817@nixpkgs.nixlore.dev>
References: <589817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589817/commits/ae3507d201adcb6462306b6225e5ceaadbeedd05
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rush-lyrics/deps.json         | 1738 ++++++++++-------
 pkgs/by-name/ru/rush-lyrics/package.nix       |   10 +-
 .../ru/rush-lyrics/remove-android.patch       |   32 +-
 3 files changed, 1074 insertions(+), 706 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/deps.json b/pkgs/by-name/ru/rush-lyrics/deps.json
index 563c2a204b78..0b63f4ef01f5 100644
--- a/pkgs/by-name/ru/rush-lyrics/deps.json
+++ b/pkgs/by-name/ru/rush-lyrics/deps.json
@@ -32,102 +32,107 @@
    "module": "sha256-3eheKSUJIxtUcbsJG1dQmdT0MWHrKB6HOFA4oBYQcuY=",
    "pom": "sha256-EcQVhk00AvYdQm5nIQFY3OGwRoBBJSaplPGCPs08s4g="
   },
+  "androidx/collection#collection-jvm/1.6.0": {
+   "jar": "sha256-g5/OwUdwRhGiIhWfqE4+Bi9o7ugMqlSd3RIi1SEKE98=",
+   "module": "sha256-KNiK7lXBtcAmQM/NoTSnk+LO5A6oFVYd2PYXTeiD3Fk=",
+   "pom": "sha256-h6lLs+i2oUcvOw3cF3qfEh73GqAeHjBJHRoGW1fXBxI="
+  },
   "androidx/collection#collection/1.5.0": {
-   "jar": "sha256-9f+49GHEtdbyiDoscEeXd3OzHVsj7wMMBXUUwMns60c=",
    "module": "sha256-v+t72E8/fdp71ztnCdSh9h9aN/hDcouuCKBn49+aCu8=",
    "pom": "sha256-LWXI0LNtS0+q3ESv+breI9hx1xWe7fKz8C2AKzS3elc="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.12.1": {
-   "jar": "sha256-4pGmrgGrcaf0ilaOyXRMa/mz9G73L7zesow0B65THF4=",
-   "module": "sha256-pvjxdQ6cqIGxbIgjAI98UWfrlV598072kYdMu9IiHo0=",
-   "pom": "sha256-C5QzsQzurcR1FgkJsmVHZCsuZqhdHr+K4CVLQEgW0l4="
-  },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.9.0": {
-   "module": "sha256-BwRUw9jx/YX9sCztcMXdVbnJUGqfHJYwmVrWtUhbweY=",
-   "pom": "sha256-kTdIOF0hz/MrNeJZUR7w4mo4lt9+4P8Sv2rGEOreq2A="
-  },
-  "androidx/compose/runtime#runtime-annotation/1.12.1": {
-   "jar": "sha256-GQ42On8pUXlPW08JhtpFTzmkJbh3mbLVksKniXLRdd8=",
-   "module": "sha256-Q7y1qXqlys4KtdmBqPcGGKh17DW2Bx57sY1V0+oSfY0=",
-   "pom": "sha256-fmUoGzM6uBr3Nt68Gajk6oare26C6xzXpLPoxsppXI8="
-  },
-  "androidx/compose/runtime#runtime-annotation/1.9.0": {
-   "module": "sha256-aI/PepDHx6su4gF+reuc2inzWuF+aq3sct/QdA8C5iQ=",
-   "pom": "sha256-0Vin/5qk2CFOCF+dXHndAAKjLRgWoCOqn6omucRtg6c="
-  },
-  "androidx/compose/runtime#runtime-desktop/1.12.1": {
-   "jar": "sha256-7TkNe/e9upUTWdEn9MHd0iP1NfWmpjB4xcWsa2kk6wg=",
-   "module": "sha256-KSDthTRAbRIG5A+qpzNSGozqfCApk97F5JsTLr+J2KQ=",
-   "pom": "sha256-kZ9ZZI7uVxRLcLPYwXCYi0uxmHuSzBBZIfNLhKiVyaE="
-  },
-  "androidx/compose/runtime#runtime-desktop/1.9.5": {
-   "module": "sha256-0uaVpFhXzQa/Z3AZUdOjzt2ERj9oWXl/ih7bx/JnGa8=",
-   "pom": "sha256-TenpMz1cOCgcND5Uf7DSdIikLlCKSVu7tOc4IqR/tmI="
-  },
-  "androidx/compose/runtime#runtime-retain-desktop/1.12.1": {
+  "androidx/collection#collection/1.6.0": {
+   "jar": "sha256-3VsoQ5S1HpT+b26ZsWiniR0vDnjVlLcls2xFvRuWnfU=",
+   "module": "sha256-LK2Tl78czhYvFHMrPPzvo2CBtCLjWhe2w8nA1hfsUjs=",
+   "pom": "sha256-DhL8UVsz7elC8uCIGWCp02/UOSrT5ai4IRjlQwZxMjQ="
+  },
+  "androidx/compose/runtime#runtime-annotation-jvm/1.11.2": {
+   "jar": "sha256-4oaoUgcJ173GZIHCcmYMKo0msSdA92ECVDzkVwQ3A5Y=",
+   "module": "sha256-mAOREpmtfxBJH7AM7QZ3H0dLv7UNLLk0sExeV79pFZA=",
+   "pom": "sha256-Wn8tmNFKL4YHDqKdhJDiYpn0jwhQtpG3lU0293kQ5T8="
+  },
+  "androidx/compose/runtime#runtime-annotation-jvm/1.13.0-beta02": {
+   "jar": "sha256-1a+8UJkZSS3fu33d1ICg+8te0eZBosP7UtF9F4mSG4k=",
+   "module": "sha256-rS5xp3Q9lKudb33r+8eFO8wIIesxBtziglVlvXs+PR0=",
+   "pom": "sha256-NrPRu4cnMM0ST36U+lOLi8cc7phpYzmfKb3+G5PypTQ="
+  },
+  "androidx/compose/runtime#runtime-annotation/1.11.2": {
+   "module": "sha256-NhSpP6QePns7dSfjf64wXhswojyyKF+s428wXbuC9Fk=",
+   "pom": "sha256-Smd2+thKJeT9sP3AaLiAilcuXMDpvscSsilMHjmsCTY="
+  },
+  "androidx/compose/runtime#runtime-annotation/1.13.0-beta02": {
+   "jar": "sha256-PR3IYU0Jv04IRSckS873oO61VteB05tT6Y+evMg1424=",
+   "module": "sha256-rnIoIRrDKoA95DKYPUoMq+cWptmJvkML3nD/kqA8x7g=",
+   "pom": "sha256-KVU61FBBfmiBcNHo9LQFh8a0AnRNYHKn871vSY5ojKc="
+  },
+  "androidx/compose/runtime#runtime-desktop/1.11.2": {
+   "jar": "sha256-aVUa7o+SEUkhgW89mqpmBiEE2yKO1XEKZmb3rb36/jw=",
+   "module": "sha256-b5bQGrIJuGKdS8crPLYqzT/hKshtjg/0349RsopLKkQ=",
+   "pom": "sha256-EtXDwmN11h2Sv/Bn09S8gJ5H3KE/I9H2BuVUcBJ80Do="
+  },
+  "androidx/compose/runtime#runtime-desktop/1.13.0-beta02": {
+   "jar": "sha256-tAxuYmaannQIGD1/NIVTHFHoc82M373m35SUCX8nwW0=",
+   "module": "sha256-SVq4i66C938pPoSr9HxM67CAi5r9tij4xfMN5qIBPX0=",
+   "pom": "sha256-Xzk80+FKzOL8N49n9nuytVw7StNx6VAUB+FbTq/uSuU="
+  },
+  "androidx/compose/runtime#runtime-retain-desktop/1.11.2": {
    "jar": "sha256-m35ip98zPDPv+eGm1sJQik2P5LekN3gHVTj+PaS8RIU=",
-   "module": "sha256-AtNaHpTY2IIQtLDe5WwPUZk/Xevdvw57LkLAf3lpc6U=",
-   "pom": "sha256-YmtHT1gvfw4U0Tmk48dMKq/sx3OHkyUE6CGefLieX2Y="
-  },
-  "androidx/compose/runtime#runtime-retain/1.12.0-beta01": {
-   "module": "sha256-S2+uFBsB0C/REgOKv4sR6mYNg8pTbPfF9JK4mlrxpgo=",
-   "pom": "sha256-rO5rSf4jJN6l7RzKwx1A5+b/s7U7Y0+ctnFqCpGgqYs="
-  },
-  "androidx/compose/runtime#runtime-retain/1.12.1": {
-   "jar": "sha256-o2qxCWSG9aiFkeqG9u1S8RLD+E8b+cM0PcGS00EOhCo=",
-   "module": "sha256-xvitHVRQu05kezkra9uneVux054XzmJ6LIMTCyCH6UY=",
-   "pom": "sha256-eXAXJVCuDp8+erCFmeSdi378tpbGywHitTyF+5AHpOw="
-  },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.10.0": {
-   "module": "sha256-MljlZxBp1oUtJ1CR+ZrpsWp8yL/jQmkGsi6zEDQBqIM=",
-   "pom": "sha256-JI4r3g3cdk8m91WegRTy139e35IGddXXvXk1VD2N8sg="
-  },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.12.1": {
-   "jar": "sha256-BplJZnQJq23iEFP5/b/whpriofcKchLNuJ59QJ/SVSw=",
-   "module": "sha256-P4QAKDgHZOGzNByPSLj4kkfV9j5gwWhkprSqalxb3iA=",
-   "pom": "sha256-aB7lAn7gp2zjc3kavELR240SZLDiDTDYNoXpoQvycY4="
-  },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.9.5": {
-   "module": "sha256-mbDLMWye4TS4llXWhVMNT7LEYuflQSxx9VHJ2Qz/7mQ=",
-   "pom": "sha256-ECQS9QZxdiVSHLsR/IdrDPiG2GVkAuLQWLrQYx/5KRY="
-  },
-  "androidx/compose/runtime#runtime-saveable/1.10.0": {
-   "module": "sha256-g1iXF06+4evPAQAGYfbPzIrtyh2/TRfLdiRaU0e48Cg=",
-   "pom": "sha256-E6DoMiUeWD1rRcrCBUZZBsJFlZR3z1W+u4N//gma7qw="
-  },
-  "androidx/compose/runtime#runtime-saveable/1.11.0": {
-   "module": "sha256-O4vx5dcHURL4v1ItPOTGeJ5chS7h2JMooDSLeglBet8=",
-   "pom": "sha256-oPibpep6iKH60V2JT1kgig5Gha1uzdtPVz1SBcVk4p0="
-  },
-  "androidx/compose/runtime#runtime-saveable/1.12.0-beta01": {
-   "module": "sha256-QlglWLnMDYPdrk1H3kgCY2MW2D00MUK3Onp70hShg9k=",
-   "pom": "sha256-ZxMoU1HdtBSu0i61Bq5PJc0yS7TY2GKN0yGv2moSuNw="
-  },
-  "androidx/compose/runtime#runtime-saveable/1.12.1": {
-   "jar": "sha256-16wwfVhrLKq/C97ElJohyPSaZT+miOZi2fSn6y2UdW4=",
-   "module": "sha256-fyNQzb5L64oY+xaKdaLZgMPq4+4KyA7uAjl5POPoZxw=",
-   "pom": "sha256-vCpTxgHh0xCgZ/2ct994AoM4nh9YhWkMKM4zNj+lIe4="
+   "module": "sha256-jnF2lFlOIuU+IBhrzSS9g6J/QcAQP1sr3LPsRXNCQn0=",
+   "pom": "sha256-x7EjehNSlhZPkgt+FUwmSyv9rQVSVQBDdhV4cA6jNdA="
+  },
+  "androidx/compose/runtime#runtime-retain-desktop/1.13.0-beta02": {
+   "jar": "sha256-e9yl1Pte64lA7yEF2jOj5QYk5KFGDif3iwTNnZgmHyg=",
+   "module": "sha256-Nenmjw5Dm94gD9OpkziDSwtIvlwPpLPMp5sJVj5fzfE=",
+   "pom": "sha256-mWxcmJ/JJcer4ZsGXELbzKmfbwfU3PLDzgLnWNxwhrc="
+  },
+  "androidx/compose/runtime#runtime-retain/1.11.2": {
+   "module": "sha256-zetoCiKgEn2QY9hj1syYoi6BIXIeGHCZYdU9EpytGHI=",
+   "pom": "sha256-H9Opc9dmUGpvO9tc80BY7xISKV3219XNeSPWtkXPoZw="
+  },
+  "androidx/compose/runtime#runtime-retain/1.13.0-beta02": {
+   "jar": "sha256-wKcgkLEPUBCqdAe/gN+ZVss59tId+povfXlVUjc6Gww=",
+   "module": "sha256-tnIQgugQxEXdTja7pO1d/uZ8VrVXBex8+XALIbaLEOw=",
+   "pom": "sha256-8TyZp25U33Ss0ouLSjp/N7nt1dlP3brA2wbXRYgSMz0="
+  },
+  "androidx/compose/runtime#runtime-saveable-desktop/1.11.2": {
+   "jar": "sha256-saF+bCJt67Qsoif1gEWdnZ3qYtQqqOaF71bNfOdwsaE=",
+   "module": "sha256-qRjbULEcx/dEJhf9My0a3Ut72bIqIOpMfYHfAeZNe1g=",
+   "pom": "sha256-nUKDfFDNQ3n/5QKT55cT1APh4+73w4HEES6XX24TtDk="
+  },
+  "androidx/compose/runtime#runtime-saveable-desktop/1.13.0-beta02": {
+   "jar": "sha256-njxbF8mTsQvAgsJ3xQdLYy5XcBy+wuqLiqxqmIlr96o=",
+   "module": "sha256-Ksn+lkCmRikqf9YxYIkazzfMst6qj88CvLPiXCebdjc=",
+   "pom": "sha256-TtjAG3AYFMZS6gdFHXlJcNpWowcDu+b3TbQExq1oVaM="
+  },
+  "androidx/compose/runtime#runtime-saveable/1.11.2": {
+   "module": "sha256-L0uS8+cbpnQ5rVI2sge9WWYmzNVb7nDYEfLU1+CApk0=",
+   "pom": "sha256-70hZYCbjOYhPNdacUpiMQqyWb0vINRa/X3zyEyh8oic="
+  },
+  "androidx/compose/runtime#runtime-saveable/1.13.0-beta02": {
+   "jar": "sha256-HHfXf/qqBwSsxd1hnfrNiDLv6kNWvk7+TfmJA2uB884=",
+   "module": "sha256-lbgmE6RQWmmi0POkor19wbCTjSqF66lzknYBCGEYltw=",
+   "pom": "sha256-MmQu2lPkeFS+tek+jRdIkZ+afB2whQnmDqDPbcEM+3Q="
   },
   "androidx/compose/runtime#runtime-saveable/1.9.5": {
    "module": "sha256-U27v7Z1ajxdLteMIqJ1tDpO9S/y5eEjqNZZORVtww1o=",
    "pom": "sha256-JPLaWMTm+Gj5naF/bYQQHUcQ/JCUDIL8Jy4QPg7pRnU="
   },
-  "androidx/compose/runtime#runtime/1.12.1": {
-   "jar": "sha256-Uw3Kz0MR3smRhm/mzppi0Xvg4RBxk4t/sfmbLqdtcLQ=",
-   "module": "sha256-YinEbnQ9KEFVuaDT27yeYexs7WpPvb74XOJhmJXfvK4=",
-   "pom": "sha256-C8tmwbEjp0If0IjSYg7gTS5WITu10snEJ6axpBpof8s="
+  "androidx/compose/runtime#runtime/1.11.2": {
+   "module": "sha256-aLriuaUArmOAm45H/xSZcnvBSkJASOBVMum55WOqoG0=",
+   "pom": "sha256-Zqsry2Myf6uC84jtBvgW/CIyfhdSEaibFIPN5CmLgAo="
   },
-  "androidx/compose/runtime#runtime/1.9.5": {
-   "module": "sha256-I9rsvdWexb/rQmWRtBtSaqjWlj58xU8i0sIjktld50I=",
-   "pom": "sha256-UeXUZwzRCtjGC9vD3cMHMFo7l+mh+ntAXI52QJa6CxU="
+  "androidx/compose/runtime#runtime/1.13.0-beta02": {
+   "jar": "sha256-BT/eHT9uZFfQ4x+XBDSbgiPC4/rXBtBn1nYKWojUsFE=",
+   "module": "sha256-0AssbLxaqHaOtz1Yri+nYlg15yQHBRAuMnQ8PFSjiCQ=",
+   "pom": "sha256-8QNYpjjqf1FSaaUbypzezm0GYXs0+SSnPuxONP+2cRo="
   },
-  "androidx/databinding#databinding-common/9.4.1": {
+  "androidx/databinding#databinding-common/9.5.1": {
    "jar": "sha256-goFjgqKp3sTwqxfHnO8IqeT+S5fYlqwg1/IVtt14ixg=",
-   "pom": "sha256-bkNybcuXbwOvJ4GSKuohM/NDBELxvgcxZKq5fjUNj7U="
+   "pom": "sha256-QL6T2G1dWA+Bes5O9IqhaXIgaUAhP9INvTxIuX7UKvs="
   },
-  "androidx/databinding#databinding-compiler-common/9.4.1": {
-   "jar": "sha256-uVW2IBhn8A2/w294GAHpCKxgGWVUf0eZcPMgY5tBt34=",
-   "pom": "sha256-N9Abr28IafCZ69xvs58909Jn8X8kdT0lh8zEO8RWhaE="
+  "androidx/databinding#databinding-compiler-common/9.5.1": {
+   "jar": "sha256-2ptaApfX0NOPooIrAdD9In5B6WiDy995zN3U5a9XL8k=",
+   "pom": "sha256-haW7TyLJDc9w6tMlcFkyV87Dfnfa6ncas2qeAKebsIE="
   },
   "androidx/datastore#datastore-core-jvm/1.3.0": {
    "jar": "sha256-ICnB/Pxt/grMJEvP4QsF4zopFbY4RDG0/D8ABexzqRU=",
@@ -314,56 +319,45 @@
    "module": "sha256-lk1p1rh3KW6Lead7uCbvX7GGrsqnoaf/d2+yJQyZMAY=",
    "pom": "sha256-BU22+S2SMBA7OsqLDavMDWPeJuRA/5jrWxmiVV0+sDc="
   },
-  "androidx/navigation3#navigation3-runtime-desktop/1.1.7": {
-   "jar": "sha256-a1qxeDHu9pzWSS2/3bJeW3WXjci/NMKrilI3zv690X4=",
-   "module": "sha256-7/4kf3Q6r5unb247W71SxtJv0OvzGXtCf3yJPNDaAGQ=",
-   "pom": "sha256-tm1N4CySnZzdy0pq82mSHOrmZG0v6KPPuWCLQbcEYZU="
+  "androidx/navigation3#navigation3-runtime-desktop/1.2.0": {
+   "jar": "sha256-Qw/IzP2Vn1B5AJkhrVBSMg+snZPn61KvnNwhVipvxEI=",
+   "module": "sha256-tGURgh4QNHRfS0RvBDem+i3xdSS99a9Xi8c8PZ9UvHs=",
+   "pom": "sha256-zvuaZchS51g8Ne4j5NYHcsISNnd5HwFMHxmHUAWkfvs="
   },
-  "androidx/navigation3#navigation3-runtime/1.1.7": {
-   "jar": "sha256-GLJs8+Zdv3yCysxQRym0WM9uwkkaBYGfqX4C8ar4+KU=",
-   "module": "sha256-raQNU0ydz/tQ+y6lfDbcJ7eHlF6ASJO6QxjombtUPAs=",
-   "pom": "sha256-C57TFkWc/iTLHHg9kZOvPTNq0Saaq5nMKU0a3Ch8/Mc="
+  "androidx/navigation3#navigation3-runtime/1.2.0": {
+   "jar": "sha256-cIN0nPW/sz7eD52kECybSg6CB1Jla9poBDT82hZlMqg=",
+   "module": "sha256-/xREK/SJdou9ISZTaSGk0Ae98tEXssBFG+Z81Y62aiE=",
+   "pom": "sha256-8a+diQI5dgoGGoYuR2Com6AuL2VDy63yr314WnNjcIc="
   },
   "androidx/navigationevent#navigationevent-compose-desktop/1.1.1": {
    "jar": "sha256-HX0g14JqLMY6zphizd2KcIWhGj6iz/JYwos9WOV/FDs=",
    "module": "sha256-PyUHjvoV94YPFsnQOEzqAJ13qDkhODfIk7euVL/TU1Y=",
    "pom": "sha256-uBODgunrV5Puxp6WdD0vifnYsS6z2ljaY3aWd3YylF8="
   },
-  "androidx/navigationevent#navigationevent-compose-desktop/1.1.2": {
-   "jar": "sha256-HX0g14JqLMY6zphizd2KcIWhGj6iz/JYwos9WOV/FDs=",
-   "module": "sha256-tEcqHv7EdmPcznzuZUaZEHgetUEp4QqsjtFhonIf9BE=",
-   "pom": "sha256-gkDFuY90Bn1EJiVFMIeYhu/Ju91zPDO6lrsSixF3Jl4="
-  },
   "androidx/navigationevent#navigationevent-compose/1.1.1": {
    "jar": "sha256-8Rs8jRsdDiytTJGwS2YeRhA/q9xifnjOGbqpMsoBz+w=",
    "module": "sha256-mRHHq8Ii1rIamHtkmiyaTmfxVKQxM7MmHVe1nouXYak=",
    "pom": "sha256-BCd9nXEA5zapG3d6G+uYxLXFkSeV9fvsUajG+zOnWo0="
   },
-  "androidx/navigationevent#navigationevent-compose/1.1.2": {
-   "jar": "sha256-8Rs8jRsdDiytTJGwS2YeRhA/q9xifnjOGbqpMsoBz+w=",
-   "module": "sha256-NzbGmnP+K3OJrbBVKd/hXpgI6x4RBs+8LVUlvBWh8dM=",
-   "pom": "sha256-TRbGha4Ca3kFds6B+BSQl3axEmNLhNQxclSsU1cU3Nk="
+  "androidx/navigationevent#navigationevent-desktop/1.0.1": {
+   "jar": "sha256-Q97rV3T9c3+pReCaR/k7bxpQjRf6yPO2XxyGPn99BmA=",
+   "module": "sha256-kJ46U7h2B1HXmu9YZfS/SRoWCV2eGvvfueSKxovR/Gg=",
+   "pom": "sha256-MluouGydEyyXeA53cbo8k51iLIfAxYcHlen0OCmd93E="
   },
   "androidx/navigationevent#navigationevent-desktop/1.1.1": {
    "jar": "sha256-TJJQjUvTucr7J4XoIRBX057YRltSlmAiOGShliXO21s=",
    "module": "sha256-/x/yta0QMV/qKZTr+VYx1h1uB8m/P4nSTdIJbMADIJQ=",
    "pom": "sha256-0SRvQmBMp1ImrIQPOQNR9Pg20P18gcepj/OabU/NsHY="
   },
-  "androidx/navigationevent#navigationevent-desktop/1.1.2": {
-   "jar": "sha256-TJJQjUvTucr7J4XoIRBX057YRltSlmAiOGShliXO21s=",
-   "module": "sha256-ZqKKrQ8vKohlC8ijc+kSN1UJ4H7qvSOEnwvrm/v40DY=",
-   "pom": "sha256-Bs3YUgrpf7R2qDGZ11jj5eRDldUSFh3R9C4f1gcdRFI="
+  "androidx/navigationevent#navigationevent/1.0.1": {
+   "module": "sha256-NrRI1xJsSW2bEryrKNzWguxI7IP6x+VizS5LZSeB7xE=",
+   "pom": "sha256-h9uD3BBM9BeKnov3Wy44nbkXa1iDoTuNeiqEEGkG99k="
   },
   "androidx/navigationevent#navigationevent/1.1.1": {
    "jar": "sha256-rb1XGqesdfrcwx+hoh/NNxilwPi263mqP4I/9hBVAns=",
    "module": "sha256-7YnWBP05Hd0YMzf2S4b/ApCSk9dR6rLbyvWNIKM/kw8=",
    "pom": "sha256-nc0ZmUWCIEQj5D3H8zVswiJdzA9ttBMPkH+Kynck8Vw="
   },
-  "androidx/navigationevent#navigationevent/1.1.2": {
-   "jar": "sha256-rb1XGqesdfrcwx+hoh/NNxilwPi263mqP4I/9hBVAns=",
-   "module": "sha256-noxa0cf4Df7IJLfr4hllSIhRWoK8JuDSzGebcLNQ/+k=",
-   "pom": "sha256-xivpqvw4xHnj4yprGT6oFkBRBmEZfF1vAcWeQrL9pWA="
-  },
   "androidx/room3#androidx.room3.gradle.plugin/3.0.3": {
    "pom": "sha256-IR3DSpcK0m1GUliW9CkiRfpyPFPDQJ8E6wzKI5ZYWgs="
   },
@@ -421,21 +415,47 @@
    "module": "sha256-gI/3I6FTrM4WBImlvEtYyh1wM/6EqQYPUtF9sifqpM0=",
    "pom": "sha256-U+fXiRm8heHIjh5rDinQrjvGaT16jsVzGnJQRMdhdGE="
   },
+  "androidx/savedstate#savedstate-compose-desktop/1.5.0": {
+   "jar": "sha256-Z76PKUmUOCb2UsK1tpEKGvCHLxRX5ZRFqyJ8mQI/9Cs=",
+   "module": "sha256-aTppGlrlum06HkzeaqNmV0H/XZlOfFVp2ZC0LukWukM=",
+   "pom": "sha256-xqc50Ze4Uinvj2PcJvj9W/m+irDrJ/vwKDi6CuxFYcU="
+  },
   "androidx/savedstate#savedstate-compose/1.4.0": {
-   "jar": "sha256-hk0ggwlx+wjC7Q/E+QKwX9AuOO8wvLZaQ7DJkQqsOIw=",
    "module": "sha256-cnUhGQGgfuOXPkCjRV6K0SlV0dI03CSJ+Ghvz8gguKg=",
    "pom": "sha256-sV9HtCWFRCybap1BavwweCxp2/mldgosNxdfACTw0X4="
   },
+  "androidx/savedstate#savedstate-compose/1.5.0": {
+   "jar": "sha256-Bt+cfmJRSugIrvhXCa15Blnh5qK2xvJZ3gNxfcgbrUU=",
+   "module": "sha256-pgmPTrihC7LXUTZlV7TAEXQdLGfRLpcF/JRbUZQqxbM=",
+   "pom": "sha256-I+HR80xqgLBnM3448S0EdKHN0ify2ojoZtDAviqdTcY="
+  },
+  "androidx/savedstate#savedstate-desktop/1.3.3": {
+   "module": "sha256-lF88cTqx84ltshbRmfkkRBRTlh7iu9dLtHrokZ2691k=",
+   "pom": "sha256-LY28tvROMSS4n/WUGmZ9HRSLkOViPkfb9Rw5ve0L4j4="
+  },
   "androidx/savedstate#savedstate-desktop/1.4.0": {
    "jar": "sha256-6WXtegEb6DonGsfYIkmndjaEee46KweUjDRFtR1kCFY=",
    "module": "sha256-5z8s+IGOzjR9i13/mQ0Ntjmn37j8yF7uyyYYOD9+zvc=",
    "pom": "sha256-jxFKQnNTWta9y+0Zhs/dmNlV6804oyqP7k7n3I4hH14="
   },
+  "androidx/savedstate#savedstate-desktop/1.5.0": {
+   "jar": "sha256-WBmMbJeaQA/Hgx8cpR2MqpcsoLH7499eRptTz1UjMrU=",
+   "module": "sha256-ByBeWel5HeVulM/OZMmfR+pQEtnYWOeli747K86m5/A=",
+   "pom": "sha256-rnEB9ZBFTVQqiH4GixB5YzZUp2HHWiy8zG3bZ0D7lcY="
+  },
+  "androidx/savedstate#savedstate/1.3.3": {
+   "module": "sha256-qeIZivqGIswgPVx697gdUa8YVoM2Pv2xK5TnV2oNdP8=",
+   "pom": "sha256-arxTGFGx2bQG9tuXdMKWNT5rFN0oF60YFGPux//jO2Q="
+  },
   "androidx/savedstate#savedstate/1.4.0": {
-   "jar": "sha256-CYWWyN+6K+9EvgN/PT+JzdARWHUF7YL6Yl8qg6ItZBU=",
    "module": "sha256-oPKsWgdgY/DIE891pG37eAvVpaLIZ3JAvKhVFVTaj9I=",
    "pom": "sha256-0raKLQzHbyPOvG1Oqbvy1j+1Nv/ZTgVRStnabF9TBJI="
   },
+  "androidx/savedstate#savedstate/1.5.0": {
+   "jar": "sha256-ryCyzzobj14vvPWhEVjmkI217IVrda/AZEHx0bUAGrY=",
+   "module": "sha256-lrC6wQl5r7A4uyn2wEfUeKzwNu8Sxa6mXe08n0MneV0=",
+   "pom": "sha256-OTWNOsqEOmLxh1boiwmounZAX8f+pV4NI/lTTz6QRW4="
+  },
   "androidx/sqlite#sqlite-async-jvm/2.7.1": {
    "jar": "sha256-2nsEV0TrL5tUYtixpUVXqmoU1J3P7pc5nv0VukV2BdM=",
    "module": "sha256-jpZPGSsmXrRH+LjMsERXBhSh8h4k+iLA0CcwRynEN6o=",
@@ -485,128 +505,128 @@
    "module": "sha256-WVYE8FWhJQjsPHdPLZDF5WQUumJGx1QXLZyVyKAOwE8=",
    "pom": "sha256-44ow/pqcy1dVMbJl/sjiMge9qYGJd6rklfP+dLnJ4fM="
   },
-  "com/android#signflinger/9.4.1": {
+  "com/android#signflinger/9.5.1": {
    "jar": "sha256-fYISbJSDtUAXOmWwNU/ifwZ+yFyOZGdnlYc2QKBrKI0=",
-   "pom": "sha256-lwtQBV5nTTAvDRH24oipGCpC7OPsGS58aZ+lSJXUb9g="
+   "pom": "sha256-2lffPHwoZcjv89C+8THCSAI6aZjT8iP8z7wIJ9x0qO4="
   },
-  "com/android#zipflinger/9.4.1": {
+  "com/android#zipflinger/9.5.1": {
    "jar": "sha256-ChmE0UzIBw9zTdzFqUfxIt/uNkzb4YWVr7aRqoA4kOA=",
-   "pom": "sha256-t2VRyXfcCrCeW0xLY5fkmUSxe7RY7tFT9GgJ/3Qtn9M="
+   "pom": "sha256-CRK5Pa+PbGhJQpcvXf+D2RAXKyRB0PIcvm4BdeBF2ow="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.4.1": {
-   "pom": "sha256-Dkt/BdqP+i8CUVvR1MCQVDIZqTqxr4vJFctysOUdvXY="
+  "com/android/application#com.android.application.gradle.plugin/9.5.1": {
+   "pom": "sha256-ZHrqxcU0f1juLaATou9qI4MB2k9qnUKMGhLT6JVnB2Y="
   },
-  "com/android/databinding#baseLibrary/9.4.1": {
+  "com/android/databinding#baseLibrary/9.5.1": {
    "jar": "sha256-lroqXwAIRtMXrN2Q3mp0KXAaxWVz3izMhCPSukBEb9k=",
-   "pom": "sha256-VI6CmqMVp2rKKXIJHFf53YBusvHAivNf9MSfx7IVgxs="
+   "pom": "sha256-F858NVJ0bhzrTTeyd0xxx/sNsYFSTRaWnFicO8Hw8wc="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.4.1": {
-   "pom": "sha256-xEP4YkfLBZiNKdGE0vPsqttN5tE45agPBySglwCF8jw="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.5.1": {
+   "pom": "sha256-h7ifxaKqDOFN2ox/FD15etsgZb6XEbcpDyBH06smla4="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.4.1": {
-   "pom": "sha256-HiOKfPfUtc1yyLJnLpTwL+ISnVP0bnukEwF+8n6Eu8I="
+  "com/android/library#com.android.library.gradle.plugin/9.5.1": {
+   "pom": "sha256-WtOdWym7C8Eu50PdFp8XT1i4KwQv5vkNZPSRH5PULrQ="
   },
-  "com/android/tools#annotations/32.4.1": {
-   "jar": "sha256-MukCJq5Me1ntYbBmia6DVrqwgM159laUVf2SklQ5ozk=",
-   "pom": "sha256-T+bVyKRDJxq+mKDIAu3WmgKHZSa/lr55pM3ePinx5gw="
+  "com/android/tools#annotations/32.5.1": {
+   "jar": "sha256-wsivrpCqcs8blONF95P0fkxGM28e1bBQOvxhMmA1Fjo=",
+   "pom": "sha256-muFk6+t0qAl1IHpXinw5ItzTkzwZ7F7v6qY4Vr5zasI="
   },
-  "com/android/tools#common/32.4.1": {
-   "jar": "sha256-ys5bKPI0IRn+Gi21uqNvi9M5GghniOBPuDJrtw1sSYk=",
-   "pom": "sha256-nQRWozh8chVwSaQ9GifMc8hZr+TS0E2sHmc4sKhuSik="
+  "com/android/tools#common/32.5.1": {
+   "jar": "sha256-z5wp6qHDkL4/I1oIlj30edD3ywJ9T+kzR2LBvVTBmhY=",
+   "pom": "sha256-Glo5+rv+I/vkCNenCj0xuMn2Ddv+9IPCJQIIaV9M0qQ="
   },
-  "com/android/tools#dvlib/32.4.1": {
+  "com/android/tools#dvlib/32.5.1": {
    "jar": "sha256-/5EKc0m8fyLtJgHuSK0npsW9J7WfgsRhChLQpMRov0U=",
-   "pom": "sha256-xY3d/0YCrfx61D9p/P2xBXCgty2HB56a4ZtrLlP+Ooo="
+   "pom": "sha256-kQ2DnWpLT4PLr/RB7G/LiFKS4EWD56YSB8/yDUSxS6A="
   },
-  "com/android/tools#repository/32.4.1": {
-   "jar": "sha256-n9QZ8zB75jOq97ArUoMlIcEwDUv5BYzug7sRE5mQp/k=",
-   "pom": "sha256-hsiHrd+NRBLGKyzrQib9nwUfMEraR9JCvJHDbQ3bsi8="
+  "com/android/tools#repository/32.5.1": {
+   "jar": "sha256-+kdvyZRWEHjKB7LSLXIKmOWKa75PsZThABj++fFwUj8=",
+   "pom": "sha256-Pj29Tjnsma/hM0cdl16cZkFSvumbrCK5LbyeMOFaLDQ="
   },
-  "com/android/tools#sdk-common/32.4.1": {
-   "jar": "sha256-Dvg/XyEvL86DAKFnuiVtHNgeTNpq3IaPcCWo290q4U8=",
-   "pom": "sha256-VoJUyLMYjIxw6Nh+kgcaj/RhL0OtfKpXlLNWY8Cs64g="
+  "com/android/tools#sdk-common/32.5.1": {
+   "jar": "sha256-HDGuTa1f0i1sq8k4y9JKSELBM80kUvna+MoySJyQmwk=",
+   "pom": "sha256-WoiScu0/XNpeTaPKWVilVgENmBaytFJCenbu0dQKV1w="
   },
-  "com/android/tools#sdklib/32.4.1": {
-   "jar": "sha256-0Lvg4DFVp73ZusA1Z7ayZ5f4GnePVdXq3D5x56CidDQ=",
-   "pom": "sha256-DFfgkLY/3KRpRkrqV0FfVPqbMBNF7OGIgB1v+eTE9dI="
+  "com/android/tools#sdklib/32.5.1": {
+   "jar": "sha256-SezFIi7VLjZTGRNYCJMtfyeaIhkEquxcz6dSk3NIctQ=",
+   "pom": "sha256-UfuF5+NPbMi/l6wD/TsUx/6DZUf8GQBqBiVPmxx65iA="
   },
-  "com/android/tools/analytics-library#crash/32.4.1": {
+  "com/android/tools/analytics-library#crash/32.5.1": {
    "jar": "sha256-ecDn1TMmMbutPABYaF6QJwpMLjB8twTZMfr8DY+wOtg=",
-   "pom": "sha256-vrdE+y1OvpHoVaNTTYbPJTlBarVDxDgPWGDiLS6ydys="
+   "pom": "sha256-g3RJCKLkQFvnStSDSuVcnAXUvykM0GLB0iNGHug6S9c="
   },
-  "com/android/tools/analytics-library#protos/32.4.1": {
-   "jar": "sha256-VKky4VWeO0po39DVLyK89DaALwY/72yzIAP5HH3UPGA=",
-   "pom": "sha256-N0kPbtTY7gwJBIGItlU9wXmNcmbT2B+ztsnt/+QVnEg="
+  "com/android/tools/analytics-library#protos/32.5.1": {
+   "jar": "sha256-FPjVgAdFSxk/8YnzrGdDNz44TbOzJlnpMU3WjZLReHY=",
+   "pom": "sha256-2+uEj1ArEwGOQLFOzB3bbmDlDVIs1P88r74lFoecpNQ="
   },
-  "com/android/tools/analytics-library#shared/32.4.1": {
-   "jar": "sha256-bR6f5D0n/BqpnleSKFkFx/jQgdlnR6rbHnbMCN/9tT0=",
-   "pom": "sha256-4+OipBhorclGL5zmPFZY4WFZ+1ZtPVz7BD0rhaY0GjY="
+  "com/android/tools/analytics-library#shared/32.5.1": {
+   "jar": "sha256-JC35EJ3gius2+8d6sm2y7ka5sCKsTvU/GrnLCPf0F44=",
+   "pom": "sha256-UEMDVu0HBICfa8VySqAFRNOZ2wPeKPyzss5dFQf2GZE="
   },
-  "com/android/tools/analytics-library#tracker/32.4.1": {
-   "jar": "sha256-qbAtqsMtD1kIpepi+9FA+dOmulE61xhn2+77suK/3RM=",
-   "pom": "sha256-yFmnQnQGs1z2vMzgpBSR9s9VxZe4sanbyErXnh+/HaE="
+  "com/android/tools/analytics-library#tracker/32.5.1": {
+   "jar": "sha256-lZIMdprRdc0Q9TS3bpWc5kZijd70gJ0VHCD6IL1aauo=",
+   "pom": "sha256-rrZUU7PglYIePv3XEEdwvFI4WGnLT2LinzWSmyzGsWg="
   },
-  "com/android/tools/build#aapt2-proto/9.4.1-15978811": {
-   "jar": "sha256-W83XH954Y8aMZ+5Kac+GIG+9Oi3mb1o+RiXOX7Tq0rU=",
-   "module": "sha256-WgW/lm5byqJG7IEQgadcmqrYJvtuwmW4MZswpxzeQpU=",
-   "pom": "sha256-C4QT3t9c16H65tjwrjJF/9YDVHeNdi3+fWcKrbo8+Aw="
+  "com/android/tools/build#aapt2-proto/9.5.1-16666295": {
+   "jar": "sha256-sYMakQD660aqNTusWxRFGLrqbraRYmWJaeIuYp9fj1Q=",
+   "module": "sha256-WYhcdDGoFUPXwIWGKzoibX3oa0/EMWyCcPYNZBKJBgU=",
+   "pom": "sha256-ayXbj1P3G/5VKuj6fPBfLsI8E2czCAzl02dg8nuxEKc="
   },
-  "com/android/tools/build#aaptcompiler/9.4.1": {
-   "jar": "sha256-4q2jI2kkULb93bPpe9ZZXAONelgIN3scDwtjrieS0t0=",
-   "module": "sha256-kMsHgHWkdR4DAWLCYAF8L+tFYb52TB3M1lUaQynDTHE=",
-   "pom": "sha256-g/tZDdsTpqxHuQJYUotNxlNhXqdaYDPE42C+Av9ogOM="
+  "com/android/tools/build#aaptcompiler/9.5.1": {
+   "jar": "sha256-A5lt82CC8Q8cce5X/XU9RZNbyTUuYpUpS0cq3v/rNcg=",
+   "module": "sha256-ONruelafLeq0iPWQ7dfB3Sp6RWjNRkeD0Zem6IrrYL4=",
+   "pom": "sha256-6bH8TkVeLY+A42qiQRCcuEQH9mb+pclV2pZxoK4hxRQ="
   },
-  "com/android/tools/build#apksig/9.4.1": {
+  "com/android/tools/build#apksig/9.5.1": {
    "jar": "sha256-euLlmAx32FPjUTB07nyCK73NzeFmiInRf6p/6LyKqCE=",
-   "pom": "sha256-1R/l0d7EqHPc+0oyzz98Ex1bIYOSa2sdmsbIeO4ir6M="
+   "pom": "sha256-IMrCrXWj86IV3nJf3rwMmHAxexHctDCRRCzlyo1/cJY="
   },
-  "com/android/tools/build#apkzlib/9.4.1": {
-   "jar": "sha256-SxYYnuYKY6srBN363k6FHIWX+tkXkjxNsUBsEFckEH4=",
-   "pom": "sha256-5k/iNg/XMcVJ4IrrIcEKD2bRArgtKSyf1GX6lih6zLM="
+  "com/android/tools/build#apkzlib/9.5.1": {
+   "jar": "sha256-Znounf/1br0ttE2HRZ1mGFhXnp6WY2XH74+GHbPWMbI=",
+   "pom": "sha256-QHdKxruf8yesa4MLwYnfD7xmoJ/ZwJZo66RQEdMXUoI="
   },
-  "com/android/tools/build#builder-model/9.4.1": {
-   "jar": "sha256-b8rjzzj6BsSy1eq+VhbI4PXJ2oZRLLmx77tpsvgBm2A=",
-   "module": "sha256-rldEzRgAdknd3VuqfWNxZ7TnCpVAY3k/xNeH+tKZBOQ=",
-   "pom": "sha256-fs4Xw6eDwZux3SnUmQPxthMjPU4zRWPPgID2B0CEdsE="
+  "com/android/tools/build#builder-model/9.5.1": {
+   "jar": "sha256-d/qYSOniVISdd2BVvOLd7vPrl0bvk/Fkn5bLwahMdSg=",
+   "module": "sha256-pReY/4eZyxaq1SbHLny76cBYE7GTCAvdfr7x7V4hnDs=",
+   "pom": "sha256-SsAcjdPXFuvlz+o0YAISVrFNymfy3ZXglSkgrxEFVMA="
   },
-  "com/android/tools/build#builder-test-api/9.4.1": {
+  "com/android/tools/build#builder-test-api/9.5.1": {
    "jar": "sha256-PN8Mr4sqEE62I51Oo+labCC6Lnb6CtETTI6T53V71DI=",
-   "module": "sha256-JCe72KS+D9sWWcC1NF74qiZK5tcXzMQygDFFPKtNx/c=",
-   "pom": "sha256-0qVFgWblyBCmGspUUKEpV2twMj6mEt+p6ydPE6pehZk="
+   "module": "sha256-Q3XpQjlaqcK5c97spQlH2rtbuqOfRgFGvlPIru6Xh9g=",
+   "pom": "sha256-vwSj/1Jp52h8qnPoMxbaq5xxUDDMHDo+Ld8JJRB39ic="
   },
-  "com/android/tools/build#builder/9.4.1": {
-   "jar": "sha256-OsbM6OmqpCaD1mzzsNELC7ROQPnepKTbUSSB6FgZe3U=",
-   "module": "sha256-9cCZD4Y5df6hXpbPmKifXOP593NS466ME3GTEEOsPmI=",
-   "pom": "sha256-f7/NGEuOqdVTi7q4e12X3KUpGH4w6FN8Tg569kjiWsg="
+  "com/android/tools/build#builder/9.5.1": {
+   "jar": "sha256-lmMoDcqn9M/Gl7lNbuD/XZ9NELx23wguT3NtpLCQyF0=",
+   "module": "sha256-lWN3j5ramrHrQs4MtIWxDDgAXgePWSBhPOpAP5KfWus=",
+   "pom": "sha256-p9pRphOsOlyZC/q50oYg5MZW5dy/Xy4LpOOIDumeSVI="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.4.1": {
-   "jar": "sha256-8plsFBwrNt2KAgdTlferw9KnpkjWsI+GdwC6iNKbGOg=",
-   "module": "sha256-4zN+XNuV6Pakfx77I7avIWtR+9fHA2y90dvCohRZ/FE=",
-   "pom": "sha256-50rozh9btpie2qmX9LcGkW234lorOz5pk3mWagR5aog="
+  "com/android/tools/build#gradle-api/9.5.1": {
+   "jar": "sha256-4VOSQknSM6VxrGtDLCScVjnR/MucrMWJ9Dz/611OE/g=",
+   "module": "sha256-M+i04AU39x5VroczamjecaPBcW4m8D0Rbl+XpqOQWWs=",
+   "pom": "sha256-UuUagMdZEPocNC9/b7URsX+M/86Wx2aCSFRSBiAw270="
   },
-  "com/android/tools/build#gradle-common-api/9.4.1": {
-   "jar": "sha256-X4zrFzgDdwfRZvebE73gUgJKY/xSuK0RrSy8eA77uNI=",
-   "module": "sha256-P+zcaqlKnGC0g2wCKa3wIMRP48q4j4AVtqv3nfUOBxs=",
-   "pom": "sha256-9wm1iXxEMriAxEKybXQjzYvjNyFCch2Eo16dubjNqCA="
+  "com/android/tools/build#gradle-common-api/9.5.1": {
+   "jar": "sha256-TQugeyV4dcpjgTFv9GOnb+6q1vs52BC6J9tt/okGZ6M=",
+   "module": "sha256-Kk6r2c6OE2ac29ahMC+hzt8rt2UDqBJhnwssWheWpl0=",
+   "pom": "sha256-GoObddx6a8NUKwPM+K1KyqzxZFl1EEiAssKJwdagIhc="
   },
-  "com/android/tools/build#gradle-settings-api/9.4.1": {
+  "com/android/tools/build#gradle-settings-api/9.5.1": {
    "jar": "sha256-IoR+ifElKUwwHVHuW2Ab9UGk4MU4MM3P6oMARs3GImc=",
-   "module": "sha256-B31CYHz5YbSU3XLzAEbRN6EBj6jyOka0Agdc8Oia6FU=",
-   "pom": "sha256-olFwzvg4EIwwCTNGMUlf12Nf60EVO1zdL7HLM1lz9QE="
+   "module": "sha256-+eVgcMSJd6vtZgIMrl3lR/ZfYByRopeT3+cuudn2qOI=",
+   "pom": "sha256-5Rg7qcQ5/Jch93Ko96UtZYbhSMZmrxJNL73eXb9Fu9Y="
   },
-  "com/android/tools/build#gradle/9.4.1": {
-   "jar": "sha256-QCH6bqdrb6wHbdC9rLs+G3bDHzO2w5LhpJouQgchlr8=",
-   "module": "sha256-zLmbwAVhI7YU4aN2x6eE5pWx1QJc2pA84VGsIsPeHa8=",
-   "pom": "sha256-7n0p59Qcs4ncZbAlGP+oyAbFIspWVRBpTrjuja1/k4o="
+  "com/android/tools/build#gradle/9.5.1": {
+   "jar": "sha256-n1A7T9tOIjTRg+VsJallma8dnfR/IXGqYcxZVQ3zVP8=",
+   "module": "sha256-NpZhkzy37iz8gM8krOvr0kjuDLKKJwILU1c8weiy8AI=",
+   "pom": "sha256-J/ecVIkNhwiTI5aW9hNqQCYAG1xZvWur8s1ukMD1Ow0="
   },
-  "com/android/tools/build#manifest-merger/32.4.1": {
-   "jar": "sha256-qK3hNSPM8yif20lG/PI4MdLqyK2LIW9jp0hQ1GzcjdQ=",
-   "module": "sha256-g4KF2Jsl22Up2JSwMRLxFEF9H4qwEISCsfnYjy+KFqA=",
-   "pom": "sha256-DDVP3Y5U0h37Tro+kDNgcUSPVa8sfocBp2qeK5m6Lz4="
+  "com/android/tools/build#manifest-merger/32.5.1": {
+   "jar": "sha256-12qEpW5N0eXSnjhipaYDqNWyng9/CfjiLKXueBHZUV0=",
+   "module": "sha256-l1yXFhuwvPIdOymjf1vpkRP1JLoY5Z8ndMjs68eMwPQ=",
+   "pom": "sha256-3TCq299HEhMtqaoMmYxGQZwh9sM1eGVXr2Neor7hn60="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -618,26 +638,26 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.4.1": {
-   "jar": "sha256-rXtJ/AfKNB0gX7frF80GEKGM0WeOVba0qGm73uP78OM=",
-   "pom": "sha256-GwF4+jcw9nQeNwqz+oM8zMHSjnE65J/Cym13kmFznig="
+  "com/android/tools/ddms#ddmlib/32.5.1": {
+   "jar": "sha256-qBbVuxIHf8syDJSc9GlWqD5o++uRVYGGO3fw8lInHWU=",
+   "pom": "sha256-wpBXOIvNe4jwPIcB3JqtzZaMEX81XXpp20/8Yu9Yxyg="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.4.1": {
+  "com/android/tools/layoutlib#layoutlib-api/32.5.1": {
    "jar": "sha256-JNnQh3qVbr1uWGZAFHvGvVLOkE8OardAvgiZJx41RUM=",
-   "pom": "sha256-hdAcQuiqZjNM4DQ8ZJ8HNloNRHxncqhgihE6evlCQM0="
+   "pom": "sha256-7Zk961UJthcI432sTWdsKVv+D8AG87E35LCxMoamMS4="
   },
-  "com/android/tools/lint#lint-model/32.4.1": {
+  "com/android/tools/lint#lint-model/32.5.1": {
    "jar": "sha256-gawfA/OQ8KqDCNOJqLvkI4+b2EP/cFVW9oVk9u4lfPE=",
-   "pom": "sha256-oQdgrn2waG1ZqpZDupazHRRz746IfK3OhRFd4KpoUK4="
+   "pom": "sha256-eKHoy8pwxL55uSc+fmhg+y3n9avtM2fOYmUYKQn2tjA="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.4.1": {
+  "com/android/tools/lint#lint-typedef-remover/32.5.1": {
    "jar": "sha256-4oHpCm/8gxgA5kUXvo8bIwpjZ77CJvGwzhqA1Fc96t4=",
-   "pom": "sha256-gSWj98hDAtVGGNVnByzmrNe7KCUbPXuz2T+Afyb/WrU="
+   "pom": "sha256-0WVEqnVvHBMU0HXmverGfWNm2LQVghMO4SPzsPzNI7c="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.4.1": {
-   "jar": "sha256-1HBWbNGp+v/OiPtCnHNcLcKlHQi7YyPKjs+gKmgo0q8=",
-   "module": "sha256-vLS2tocjv4z0Y1zw8fbKVrK3Zjgojyj/0jAzaPg31kc=",
-   "pom": "sha256-hHhB9gu2WQYGXXjdmeGX9HYYUtRdRyd7qIs+bu+zE7c="
+  "com/android/tools/utp#gradle-work-action-api/32.5.1": {
+   "jar": "sha256-9JtoaFMUH1i/NGUdSS78zEq6xd4EmrrB+ZEHuHRyPCA=",
+   "module": "sha256-+s7JadZ+TaIguQu0JNhQ77tRGhh8ryME4XYsaoijCBc=",
+   "pom": "sha256-fOmIXZQEWQdGtLJRJIHcK6x3MxZtyx/A3EdfVPgyBlY="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -715,23 +735,23 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.10.4": {
-   "pom": "sha256-N6Qo4i6DJxkh8NyH4p4bXONK9mW7GOQDil9SbL0m5Oc="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.11.0": {
+   "pom": "sha256-8EXZL/AWG2VO5rlZFIw/xz4YiZvNg7T05+vHxlGV1Lw="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.10.4": {
+  "com/diffplug/spotless#spotless-lib-extra/4.11.0": {
    "jar": "sha256-g4Tzj28x/ZAq7K33iIdxENa0AxzVwn4GYESx5zg7Chs=",
-   "module": "sha256-6VdqrcAroD0RHkMszQ26olc1cfEEwYHPAqzSsI7lXgk=",
-   "pom": "sha256-oGe1iOL5eXSyXlsZb3mEev984twFH9aVTGdxRVVxm6w="
+   "module": "sha256-oTu/fH2Bnqyd7UqCPHirXzL5qENbMPGlaDAIcZojbl0=",
+   "pom": "sha256-nSWQcXEbVB1oaqIndKwmF9Xg7UXGaMc+IAY+iPwry54="
   },
-  "com/diffplug/spotless#spotless-lib/4.10.4": {
-   "jar": "sha256-79Qo+eT98YfcDsoK7gINY5h0zYObRY85VmvxBfYVAqo=",
-   "module": "sha256-dhZnqdIEKkcep6TuLH7O/M94dXcb/U+nT6tytY5LGXI=",
-   "pom": "sha256-dfbXLrWG4Ys0TJRf3s+QuXeTOkgYr/CiLxN9zYvzhiY="
+  "com/diffplug/spotless#spotless-lib/4.11.0": {
+   "jar": "sha256-2qdiRhwk/u95D4Pp6fKiSISyq1ydJVNxnN/kjxvRXDY=",
+   "module": "sha256-YrkGppV4epuXHFxNF7bjoTt8viyVUwek5wYMyP5+mp8=",
+   "pom": "sha256-zKE+UxAqiEJY79BuB8Ucf+LLU6uqCnF6+Y+VYuUWkEA="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.10.4": {
-   "jar": "sha256-+rQVJxTGCH42/WdsWK0Vpb6vcdrqVXs+AhlQcjKEzNc=",
-   "module": "sha256-A9d5bq+otLpVHuI7Ot+nIM1hfxOR9zMKAlOgvBxW30k=",
-   "pom": "sha256-3mpDIdJYIIZgV01kaR+ym0Qjrv/0weE9BO+cP19HMZM="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.11.0": {
+   "jar": "sha256-NxtekPO/cNmyUTwhp4lLYaW7DptmOZVyiPhn7dYOht8=",
+   "module": "sha256-RpBf+awtCM9+NM4PYcG5oFmVFH6wsNuTyB5gPAHHHz8=",
+   "pom": "sha256-8DOvCdEDMbk8WZ+h4S0vaOM1YHjeD7Wa/EBSlG9sP7w="
   },
   "com/fleeksoft/charset#charset-jvm/0.0.8": {
    "jar": "sha256-DjFsMXYnKAwlM3LhwrxfA3CZLzz6omt2bu11ckOdnjs=",
@@ -781,16 +801,16 @@
    "module": "sha256-sdLhqqhUgJqHuB3XROcNm83tIgebmOM4YcMpwqld1/k=",
    "pom": "sha256-U7WXNikqL2F/pPn/VRFw6/k2v4JZGpQnbvrSuGdgKM8="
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
   "com/github/skydoves#colorpicker-compose-desktop/1.3.0": {
    "jar": "sha256-bEoQWWt9AnU5FUZiQRefao34H0Z0h5Yljv04xxpUWQo=",
@@ -1194,6 +1214,11 @@
    "module": "sha256-nso3rHYuKcikmjUwbfl7ssU28QaeBDV62RGSYgLCe7w=",
    "pom": "sha256-5y6nJheJqRtaYJIMj9Luhg0FhHZard4klUjC7R26RjE="
   },
+  "com/squareup/okhttp3#okhttp-jvm/5.5.1": {
+   "jar": "sha256-QDlSe9Hy5Atm4gsOUsaJz1YHS5OOoCZ4FBSV9RYPEEc=",
+   "module": "sha256-cFDin/tjNzIsHHPykQXO9nIhwCNOvqhpoSc2KiO+UCM=",
+   "pom": "sha256-FGI009NVRwncd+mdJdzXTG4dwA2aM6pVAQCQtWanv9I="
+  },
   "com/squareup/okhttp3#okhttp/4.12.0": {
    "jar": "sha256-sQUAgbFLt6On5VpNPvAbXc+rxFO0VzpPwBl2cZHV9OA=",
    "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
@@ -1203,6 +1228,10 @@
    "module": "sha256-HWZ9cNfEmUknr9RthA4x5KRUk1+ljww0KaJrQl3Aq+A=",
    "pom": "sha256-HlKZ2XPRmiJddBeV0oxkKYEF//4uBg8HKC0rJKSh2jc="
   },
+  "com/squareup/okhttp3#okhttp/5.5.1": {
+   "module": "sha256-HFsIN6RtE67ESTuXBmyJbw+PJuXGs1Nb7ENVvOKo4bs=",
+   "pom": "sha256-qDSo8Cy8qvajlotDlZbhTVKKMhYNSyNdlfKrURY7vy8="
+  },
   "com/squareup/okio#okio-jvm/3.18.2": {
    "jar": "sha256-aB/tVJ0dLGNxD0LJ6rQz1kLHGvd4ur1nA1xQ+MQlqv8=",
    "module": "sha256-1OzufC5XvTFVvvCia9Lv9JttfbwQjuMhtMe+YGKHMNQ=",
@@ -1362,35 +1391,35 @@
    "module": "sha256-r47Cbzag83hN4HfkIUgh96EVS1RuFZEba3YZmzNqPIM=",
    "pom": "sha256-ybI+IQltbdj+K3ATr0SlejCwIm+xAtwvGWNF02vc+Ng="
   },
-  "io/github/vinceglb#filekit-core-jvm/0.16.0": {
-   "jar": "sha256-Vb0lEm8Q36bDtTdrhvXFCJY3qlHqmBNKkfeXFB25nuQ=",
-   "module": "sha256-A77KawlMlnecRY6Lu+OO2G9mL3BE360wjY76PhzNynk=",
-   "pom": "sha256-6u+/hqB5iUs6W2ihBuzjDkgcgUMjzuDqwQa7eKmeD4g="
+  "io/github/vinceglb#filekit-core-jvm/0.17.0": {
+   "jar": "sha256-01ocRLR7ZWZxLo9uc0B3jDu29JthSWFS2bxkElOH6ZI=",
+   "module": "sha256-FsHGiEthYB/mNuzecatqfqPqvtYjzYgbF1dN5JoSfrc=",
+   "pom": "sha256-nI6nXasmQvX20ucUOoAoYYuUy91aot0Vu/4Gnzpk+9E="
   },
-  "io/github/vinceglb#filekit-core/0.16.0": {
-   "jar": "sha256-Vpttxcge8m8tUEnBc7y/bd1KTHVVhUZPzrBXdWaGBcQ=",
-   "module": "sha256-kynsp43kys7PsWRF5XDT7SxOCnf/CIwdHrkeobVmKX0=",
-   "pom": "sha256-UMvzosa9F0KICuQ1XducK79Ga6/RS/aUQxt5f2Kstzw="
+  "io/github/vinceglb#filekit-core/0.17.0": {
+   "jar": "sha256-1+gKEGaz/+j8iOl7YIo30KO68LuTEkmG5UXAsa0Fq5s=",
+   "module": "sha256-svglvFQix9Y2+UwwaWSnKaRUD8ocRaJ9WSfcPLAW4M8=",
+   "pom": "sha256-y8k5XFvO/NR/yJL0/AWcmyhqu134w8ur28IvxxeLWv4="
   },
-  "io/github/vinceglb#filekit-dialogs-compose-jvm/0.16.0": {
+  "io/github/vinceglb#filekit-dialogs-compose-jvm/0.17.0": {
    "jar": "sha256-3LxLoltJP1UBrgj4ajnhwptRhX9Xr6Z+Z2g/r/Ksj20=",
-   "module": "sha256-EbwPc6OdNulJICOCgKJIq9AsITqjfo2HQcJFu7ogpQM=",
-   "pom": "sha256-D7VHWLA/n8JTKFZnEGenylntpTI8JQcNMACHHc7pg0o="
+   "module": "sha256-5Rdhn0WfZ6+hxAwTwpkxFpERv79aqKsvFgWR/gp3TYI=",
+   "pom": "sha256-N/Sf2UvTIbE4zsoDSTnkT09NsgBlMMr4REVFPi1JzJ8="
   },
-  "io/github/vinceglb#filekit-dialogs-compose/0.16.0": {
-   "jar": "sha256-fAr/II42Ad9dkA/Y3Ht7Efr/n5ecKxKyTgzipInaXhw=",
-   "module": "sha256-mDfqe6GSgA0HpQFHUb6EVOnuusbNBW8GDalq+RUh4HU=",
-   "pom": "sha256-pM7XImzs+51JtxDCBYYnLeI6AQCckxKlvzhrxy+nvig="
+  "io/github/vinceglb#filekit-dialogs-compose/0.17.0": {
+   "jar": "sha256-9+Xk9oF5IlvpZNiUqud1jTKH1l3AB6GbFy4Ad/7QLsc=",
+   "module": "sha256-PYY4m1yeEbwmymFcE22MR1Kz4NEz0AKYyV1OepVuZHA=",
+   "pom": "sha256-WAaJ4ArGHvJRMM7psPT2Zjwk+pfg41jLAijmV4iXgzw="
   },
-  "io/github/vinceglb#filekit-dialogs-jvm/0.16.0": {
+  "io/github/vinceglb#filekit-dialogs-jvm/0.17.0": {
    "jar": "sha256-HCr6gAGpzF8TbCWlOFZXPGUzTN19I1KmyNqL2RqYNVc=",
-   "module": "sha256-oXimsaz/zAIkfLEAx9MC0omV50mboSn6Rgc1NwWfbaM=",
-   "pom": "sha256-xRBXCF9NMp0qvbdQ75vPPqean8N+7z1t1epg9ZHVLNw="
+   "module": "sha256-mqaNJgvJ80yCQmJIZpuqqy/BSC2wmaW3EwCeO6q2v0E=",
+   "pom": "sha256-ennu7D9vZO7YBCvOfq02XeFaayD5nR/vpir9LLwp1Es="
   },
-  "io/github/vinceglb#filekit-dialogs/0.16.0": {
-   "jar": "sha256-8FdKNEmVSOmziUYCsnBsXRx9K3iHycBerUfWjBaENZc=",
-   "module": "sha256-XVCV0rlR6wqfXCIBYzpkNGMNg0puLQlGMhhQWa+sj7E=",
-   "pom": "sha256-GENTZz3YdxFg61JkcpAMdTFb8NLanEnjc0rPSPiUuVk="
+  "io/github/vinceglb#filekit-dialogs/0.17.0": {
+   "jar": "sha256-s8pZeq+rgxhKjd5XNuWMcJ1n9KBuLE5mrY2qLOcNjas=",
+   "module": "sha256-SZiRJpmcwwksw8uhm8RbrLlHP0N1OZnt/eVpY19rLHQ=",
+   "pom": "sha256-EN1+KRgIZu9vs19meE4I6HT4IfW5oD8VV7aXNyVmvPk="
   },
   "io/insert-koin#koin-annotations-jvm/4.2.2": {
    "jar": "sha256-P20bANPgfW3F1m989CzdtSVhB4tKMFENUhtONhcwdXM=",
@@ -1402,15 +1431,15 @@
    "module": "sha256-2cXzDOE5EMq7unsobKnsELBBcyAy8TVHjHkg4Tdu7Jo=",
    "pom": "sha256-FtLTdAfQ91OyZajNnvacr3f+d4ZDUdplKji9ksJAL2g="
   },
-  "io/insert-koin#koin-compiler-gradle-plugin/1.2.1": {
-   "jar": "sha256-a9A8SbzZrBmwT/7HMbTGCVkN0IyVQUmYQjBQr9pmQmY=",
-   "module": "sha256-lNHPanxvCSEpYtChYJp8RG8v2FSBFX8ShPdh5tVhEoU=",
-   "pom": "sha256-3YZYgN2j06rCaOIc7v+9dNQ0P9VepGLfuPylyo1Njkc="
+  "io/insert-koin#koin-compiler-gradle-plugin/1.2.3": {
+   "jar": "sha256-rca8bteK/JSweK+etkTgzOU67P7sCAw9kidXfvoZdgQ=",
+   "module": "sha256-/xFsKYbVtfOwg02gudVZ034MevuG+5zJC4nMu4OCQzI=",
+   "pom": "sha256-uZ42HgkVL2seeCxFnlbkCTJI2Aq/ZPHjU386gu8S+Fo="
   },
-  "io/insert-koin#koin-compiler-plugin/1.2.1": {
-   "jar": "sha256-WbjX+sNfIzBu9pPPz2DWgFMeg3JMp7eznoxAairsvjQ=",
-   "module": "sha256-NZcmLLvHVd6p6cEbNemXe4xRVJNdAoyKSRTEU4/eeRg=",
-   "pom": "sha256-lxT27++Huvtir32YT+D6lojb1JiDnz6wkwePCmu6o2w="
+  "io/insert-koin#koin-compiler-plugin/1.2.3": {
+   "jar": "sha256-7f1jnB9N77LXwdgODzdBe2lgzjD/XAszUbGJ02/cqU0=",
+   "module": "sha256-pdJV9+wu4nrAlbUSQjoGLjUpAMKds59KTwFxcMKP4P0=",
+   "pom": "sha256-AjKogKJ8G9Mt1UVp2v5l0M3FAe0RPeYQK3swjt2WbsE="
   },
   "io/insert-koin#koin-compose-jvm/4.2.2": {
    "jar": "sha256-O1x76W0z/ss3czczPI/5E9pjbFBtZu8MeXagvXJpSxw=",
@@ -1472,64 +1501,84 @@
    "module": "sha256-GCBqnfd/y+Hnx3gz3vxIEhHwz8ECQMyhJ7ea60Om2cg=",
    "pom": "sha256-avcxON4sYbBzgB+zxgPfD+CLISXBJYSol6O3pQ95jGU="
   },
-  "io/insert-koin/compiler/plugin#io.insert-koin.compiler.plugin.gradle.plugin/1.2.1": {
-   "pom": "sha256-rzHBeWGvaS+pGXo02tE4BmJJhDLfHa2+ACOe3qg2SHA="
+  "io/insert-koin/compiler/plugin#io.insert-koin.compiler.plugin.gradle.plugin/1.2.3": {
+   "pom": "sha256-bnitGypVCzdcXIpVS/pAjfDpm/pyfM3WwCapwS/UISg="
   },
-  "io/ktor#ktor-client-auth-jvm/3.6.0": {
-   "jar": "sha256-3PSUIOr/D+dMeNVpwSJRBy+i1tfCVLoAy8kA4Qs9olU=",
-   "module": "sha256-f1ZUFfkR3gelaaRuOtGIVECQMHpTFyk++bUfUIBRNzU=",
-   "pom": "sha256-mCe1yNVjS3HQLmja+bXUF/SSRVEbokwrHgQ/a+x0qJk="
+  "io/ktor#ktor-client-auth-jvm/3.6.1": {
+   "jar": "sha256-79zN+K6yKaYTWVTceuAOGHtmbHbl+8AreC/u5ioYMhk=",
+   "module": "sha256-ktuzUTDKUQO5mDFqBQrnoj/w3zPA76owje70PWIhg6E=",
+   "pom": "sha256-knWOhTFMq9pWHdGp2T3AeQLvQY4i0VwFJ429rLFrAps="
   },
-  "io/ktor#ktor-client-auth/3.6.0": {
+  "io/ktor#ktor-client-auth/3.6.1": {
    "jar": "sha256-KuJTCgYa0g60lzPcp8o6KgQZDCgBkoRMNP8yjhdBhJM=",
-   "module": "sha256-6CiDGPIsD6zRCQxYBdUxbuKHTuI5nrL4Ne+ophUDJiY=",
-   "pom": "sha256-tKtENSj4/+JPx+EJW6oGjPVXhhkAZD4eI+T5kXMOmtg="
+   "module": "sha256-3AFI2BjVV+TwlGHrlxT83pdbaWjHeYKt3QJhxs1Jh7c=",
+   "pom": "sha256-K6KQ//eVA9xDxACTpS/2EyOuNKljlqmZQkH/TkfriGM="
   },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.6.0": {
-   "jar": "sha256-NJi0JTnrpAiDYNm+K+wb3OwKhrBmQosdnvulPpN4piI=",
-   "module": "sha256-uM/G1EhSKfUceIQ7/DgOo0dJMkh77LbiaOI4PCUUIJg=",
-   "pom": "sha256-WSA9G/W8dBd5vHgyIkCqoVUeD6K8BG0dUs0vKe8vrmc="
+  "io/ktor#ktor-client-content-negotiation-jvm/3.6.1": {
+   "jar": "sha256-6pc+x/vS+kEy8GoA2+bTULbf6Fx4/J5sWU/DJP+pqA4=",
+   "module": "sha256-ZHh5Ge7kgBtrthddb7zRgdxql1KZD+1tq3EEJabIF34=",
+   "pom": "sha256-JDsEe3fUExNF0cC1vNuKRAuslhsDF7MMeUegy44WEkA="
   },
-  "io/ktor#ktor-client-content-negotiation/3.6.0": {
+  "io/ktor#ktor-client-content-negotiation/3.6.1": {
    "jar": "sha256-AkN6cOeF4FWNytFrMMXEHrNDlmTeal1Bant1r3K/o1s=",
-   "module": "sha256-D0imTUW2M7DO2NsZ9dwfWHXkfItQ3bCAB7WA2UN78n0=",
-   "pom": "sha256-dmu8SfQAji6JX86clguQJrF6saHni3V8DT3n8BlrAzw="
+   "module": "sha256-bhF9z9FMxMaI4DnZnFDZ8b3F6w8FznAyKyyjWsjU/Bk=",
+   "pom": "sha256-wjuno0axKp8elr2XjG4JXjvWYdbNdxaboqylyEK31U8="
   },
   "io/ktor#ktor-client-core-jvm/3.6.0": {
    "jar": "sha256-fcmjx2v0P2cugzGq0eywaGT2n0ZKsVF8JO2KOMhvgS8=",
    "module": "sha256-6hn2X9eEEesDBZIVnuK9JCcMW8GYqmhuuABnL5YZB3g=",
    "pom": "sha256-tdFO8HInNj20ARABVlVFuFH9XPJZtjUXdWINjG2wv2Y="
   },
+  "io/ktor#ktor-client-core-jvm/3.6.1": {
+   "jar": "sha256-OiiLTXWlLTskYHZQZ8L8A1vNGP/KoKIpb0uZg80vBB8=",
+   "module": "sha256-Qk4vN0hocsnN8C06tFJCcTYnX+Tn3e6CuT1iVsBSAp4=",
+   "pom": "sha256-FP4WjBPHUc922dkj5CuDPY0yiwqQZ3tvD9GAVoskFNo="
+  },
   "io/ktor#ktor-client-core/3.6.0": {
    "jar": "sha256-UMyt4eV02UZgNAe+cAuIuUqGX0cxHtgzdOeiTlf2elc=",
    "module": "sha256-0qI3nsPfiQIuw8Q4FhENH8VZ1jV6pTMXSS1m2VNlj44=",
    "pom": "sha256-4VXLLxrZC24jGKqKznGGAPia/xc1a7kExCdzcvg7Nso="
   },
+  "io/ktor#ktor-client-core/3.6.1": {
+   "jar": "sha256-wPIKHFhKjCO91btK/OSaT/BhejcfHn8f3bJtIhm52r4=",
+   "module": "sha256-fA9jPIH07eDCR4OKCvQA0LKalrBjifXDokaCZUdisbI=",
+   "pom": "sha256-yJC5dAgtpN+kQPRUPLpTCVZs4spe2mLqwbll6GxPu4Y="
+  },
   "io/ktor#ktor-client-darwin/3.6.0": {
    "jar": "sha256-j8Zucfr1HjpVI6C8XNgH+conVWaK9awQcVHBg+s7484=",
    "module": "sha256-ykJDdkw+9UWhmgG2CwBShCEMg0UA4ZBQmHAf1iyuwy4=",
    "pom": "sha256-E5Vz8lTv1Vf6SVQzAtXawko4NzWuiHCQqth2jjRFGjo="
   },
-  "io/ktor#ktor-client-logging-jvm/3.6.0": {
-   "jar": "sha256-NsoQWmd2WCplYbB36//s4sYaFWROJsTkkHOAlmvT5Y0=",
-   "module": "sha256-74RBo5x8uy3kby7mGbt/QEv2lHEPyglKoPSoEXCFciY=",
-   "pom": "sha256-7ItggSzDgkwrYkzRp/PJwNpxWy4/9DW41RD7pDAWChE="
+  "io/ktor#ktor-client-logging-jvm/3.6.1": {
+   "jar": "sha256-c4ChWKZl+GhL+pTQxnRBJW+VfiGAmI1rexNspwQcTKg=",
+   "module": "sha256-ewFBi3sFbyxO17Fnv/ecok5Wr8tkUFouhkbupXUpxGM=",
+   "pom": "sha256-/x9WIP7DeclBXEsnS1pxgFghfNK1Fd8tX8i95LI81N4="
   },
-  "io/ktor#ktor-client-logging/3.6.0": {
+  "io/ktor#ktor-client-logging/3.6.1": {
    "jar": "sha256-KE6tMrhZM4oLvLVIbX+oQc+PsPn8VhfpsDtyZMApAw0=",
-   "module": "sha256-Hu+OJu54L7CZMk14VxHoqpUJJ6fXjZnLVSamcNQN69o=",
-   "pom": "sha256-WC32itRWzoeKEQxSTebNFMzjN1MJpeOkuJTFbBs8oms="
+   "module": "sha256-EEAMqS5SAx1gBaIudCJbdzNkTElghk6a3BCVHip+mb0=",
+   "pom": "sha256-ExqEtHLmRG0ABj3p3Zkii9Xcvo0zrkeS7o2asGaF2Ro="
   },
   "io/ktor#ktor-client-okhttp-jvm/3.6.0": {
    "jar": "sha256-QO5yFm6vLDz4aPyHvXjoPXnaCz0NQ9FrOJ4h8s0sVsM=",
    "module": "sha256-IGdaL3EbXfWRC10kDyi1c7oWd9f9NsCwGk1VGP1PP3k=",
    "pom": "sha256-Dhg34IQbhX3gamb7c9NcY2S7tORbhg8VVyGQkmnT6HU="
   },
+  "io/ktor#ktor-client-okhttp-jvm/3.6.1": {
+   "jar": "sha256-l2RTFPb2vnv5TUdf5bBSKFeWN2seKrjSdVNqD2FUqB0=",
+   "module": "sha256-nhuPX7m2B3qapwGICKyN9JWGa+sFmi5ZsqiHnTYhiio=",
+   "pom": "sha256-+h72gedxkFpkZd916ZYj2zqPAEuBAo4Fd9mON+p8Glw="
+  },
   "io/ktor#ktor-client-okhttp/3.6.0": {
    "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
    "module": "sha256-6by8gZYJk2d27ohwHWKcE1FXxIiiIKBYFKZqcnk8EBE=",
    "pom": "sha256-IqWrjplP5z6uS3DoSwVCkJAeCDTgkF2YnbDSFN3oTf8="
   },
+  "io/ktor#ktor-client-okhttp/3.6.1": {
+   "jar": "sha256-CJ4kQXv59sNO7Fcg7rssvMguooVezvkBM+sX4QedWGg=",
+   "module": "sha256-wnPm1P+m1KzhfRcQ8gVJXJAY9kK4xNBkdFGCWgmcSqU=",
+   "pom": "sha256-uahqt0egIvqm6VyLYHsmSpqROYXLO6tDlFqI4aZKzy0="
+  },
   "io/ktor#ktor-events-jvm/3.4.3": {
    "jar": "sha256-DwShuDgBMaFOlwW/HcvJ3yMvEkFTP8W40avYMHR93KQ=",
    "module": "sha256-eeEIV/SWgUg1Pei+2HDfZqifPr8d6K4LaM9ff2T2+Gg=",
@@ -1540,6 +1589,11 @@
    "module": "sha256-r/Qp2SSQvt7j6gk5FBO0IO7qPfAeUtPzhUF9SxmCwO0=",
    "pom": "sha256-8NKgRA+lMlSezEMyekrdLu3tUUsUzWJQzY7WX2nTrnk="
   },
+  "io/ktor#ktor-events-jvm/3.6.1": {
+   "jar": "sha256-l1nQ453LhoJHnFMDYlGAuQuc/5TXClyveAgboz940VQ=",
+   "module": "sha256-/26Q6hPJBjaktCNVJX/QkEzC7ZMWrdHqiFmMMb9iamM=",
+   "pom": "sha256-ULrD0ME5tj2AGi7CZvUEmjO6DlYaVRUnIktB9OTPuDc="
+  },
   "io/ktor#ktor-events/3.4.3": {
    "module": "sha256-iFOMVNRUJlYsI/dtPg0Xh5dQu2dJla0gERa4UrAIhdU=",
    "pom": "sha256-AMiqw04HLRxxjWn5e7Xaejg0YvaNiOoMHFp+3kd95+k="
@@ -1549,6 +1603,11 @@
    "module": "sha256-6tOLuZiwqO/X8aNt1xeF6Quo7Rz30sNcEVEuOcggoSA=",
    "pom": "sha256-2pmoEJEbbVQ3qd84B9t/hpbXserTkJtQMZgOfzcPwc0="
   },
+  "io/ktor#ktor-events/3.6.1": {
+   "jar": "sha256-y2t/GV/ZyDsXJxL7E2i7me5gHCM66+/7nt8XK2oQKkA=",
+   "module": "sha256-WG8T2/27U6R1mLUKxL2DDX5ET1NXwHbGYBEoYRiGhr0=",
+   "pom": "sha256-wBlg5WcaYRFRHoV+ckbUxwrLEP+qFl3eSy1UUTmVpag="
+  },
   "io/ktor#ktor-http-cio-jvm/3.4.3": {
    "jar": "sha256-8ElYQSa29Nouk9fUMzYpYxLiqI1dUmPx0dJPG41m/zo=",
    "module": "sha256-ySfYy+G12KCFyJRlS4rLwJoHkn0cGhxjW1VtN+NBTFQ=",
@@ -1559,6 +1618,11 @@
    "module": "sha256-ZBrgsYjxZJnJQh29JCJd5mrTK8XZUPqrhXvRVAe+/Hc=",
    "pom": "sha256-YW25swlvmctXkOl2CtTWZX2YkFJxYM38yx6sgrXEWy4="
   },
+  "io/ktor#ktor-http-cio-jvm/3.6.1": {
+   "jar": "sha256-zvLE9pOT7qOTe/Pe7KRiKgSJUbdvOPaZ6h1wbvX107c=",
+   "module": "sha256-seRdtpYrNvtf8TwOzCed/LNAX8f5DwxqxiRfc5Fhw6M=",
+   "pom": "sha256-y39hU9G48iN1OUlxntxofbw/iTufCf4cGCGB8OdaMsQ="
+  },
   "io/ktor#ktor-http-cio/3.4.3": {
    "module": "sha256-bJGF/f35izzYbLpwez4NoUr7ihTePe20hccafwPMyuU=",
    "pom": "sha256-62gfWQOGEvNs8oXWt6bpyuWDBCTwrPmaAWUUu8nYjp8="
@@ -1568,6 +1632,11 @@
    "module": "sha256-y0fGq7js7y6z8gZNmFYHOQjMfBO38fSYFGBV16c8ZOo=",
    "pom": "sha256-TGV4ALzCILP0I5LOhY599dqSRfbuoADHJnqExHR/8Ww="
   },
+  "io/ktor#ktor-http-cio/3.6.1": {
+   "jar": "sha256-7Ee9uaYQiijB2WXmtlanV8vZUzY2N5NnfRYh7oXyNiU=",
+   "module": "sha256-KEnU3OnUn55dwaKMIp4rkjKOa3hR9JIERNt6KXA3McY=",
+   "pom": "sha256-EG7qoqp7OOlJNKS9D8qI/uTr5TjoH9D/y5s6OjnEQcs="
+  },
   "io/ktor#ktor-http-jvm/3.4.3": {
    "jar": "sha256-sxNMLGxJvMl0ekJCeNByPtuiSiU7NkUOq8x/pWLirak=",
    "module": "sha256-gq5sIoutescyEwStMduZdvPP0zOPOazWtPNIKEAkvpo=",
@@ -1578,6 +1647,11 @@
    "module": "sha256-hYeosEhOMMa8BbQp62GFxrkh2kuYcQBNYWlWKQ7OdTA=",
    "pom": "sha256-yK2wycb4uDVjxQm96F8OVTvpwpkWR5wN69LxtTs7pQs="
   },
+  "io/ktor#ktor-http-jvm/3.6.1": {
+   "jar": "sha256-d7zS+SvpwibCQ0vNoEyV7cXUB/w9Gzd0pkAbjZW39nE=",
+   "module": "sha256-X+Pni671qrqYU7PjSpY6hPEo71nyQxaPcv5/MSIRsqs=",
+   "pom": "sha256-sxEJFutFiFR6hyHAO58LusmbZ8jCQOnaLAG9NM4McK8="
+  },
   "io/ktor#ktor-http/3.4.3": {
    "module": "sha256-N0VSChyPVCRmCovRJ34JlqH/Ehp1aVJmqR7PEti5/iM=",
    "pom": "sha256-TRz1iMxd+vLlf1+yrnMjxA3pY22q2/5lLofqmPW8VkM="
@@ -1587,6 +1661,11 @@
    "module": "sha256-ldziJMBreLbVjtrzSfxJAaTiQnVmueg/S0LbcaF5cf8=",
    "pom": "sha256-wV6O4Ahi4Nc3M30pMFMCRw+ZyQC5EvxtpmLeF/Hi6yk="
   },
+  "io/ktor#ktor-http/3.6.1": {
+   "jar": "sha256-3IzYSwpZLvYJwJzWUjUWxMbSxqbySVTMKkHt0Xjd4Dc=",
+   "module": "sha256-VIXVjYM4qTU1rS2SZIOBqtb9cJz8Cplk8Ar4NoRqOw0=",
+   "pom": "sha256-I3zFrz1HGm4i7p7IHeIB+HTfa1OmlFGMDKix/gQoZ+I="
+  },
   "io/ktor#ktor-io-jvm/3.4.3": {
    "jar": "sha256-RdpGKS4cKwWAxIfrp2fX28tQRg3y1uiTf0PoddkrRN8=",
    "module": "sha256-nc98up0ZHkVwxE1EP5TWCyhJiIkc40feWWBXocNsppE=",
@@ -1597,6 +1676,11 @@
    "module": "sha256-TWHr+VLuthUAxMEuEqXyKMWM6z0cD3q/OjHFBk24aMg=",
    "pom": "sha256-Wz6P+zwhuyomzLbIexbjDKEeiGgA4kM9IhDVU5MS13U="
   },
+  "io/ktor#ktor-io-jvm/3.6.1": {
+   "jar": "sha256-lJNNlrN8OPF919+q+cUM2cAlW+pa5g/UzSR2g4vVJdg=",
+   "module": "sha256-NUUy4xM4TA98YFpRHMrbeq8zmz/J3322eCjNDzlUtU0=",
+   "pom": "sha256-jI7UFuxFMDepXtizJLi0TXJoxkWv61jN4elulqPa8NY="
+  },
   "io/ktor#ktor-io/3.4.3": {
    "module": "sha256-//2lHn3hMeIpcl+0IVMSi++p5rkRNAmxD4gZ0ehhdi0=",
    "pom": "sha256-vqyeo/zmS0cuMVI2afPLIX0xnqs8qd5LHq26ZBZV1Jo="
@@ -1606,6 +1690,11 @@
    "module": "sha256-DtHquU0NkqvbxIW6IkDuiN55VFivPIEjH4otHuiBLsk=",
    "pom": "sha256-QZTAodMp5NT4/TATas1s1ese8Qt8aUrdYq27a667zAU="
   },
+  "io/ktor#ktor-io/3.6.1": {
+   "jar": "sha256-tZh0dDMyb8Ztzbusy3MJgU61ruqaTDGUEatkU8niEvg=",
+   "module": "sha256-fvTgF+GcK/8X2svOaVWd4llq5whO/9yUadiNMK81wlU=",
+   "pom": "sha256-SUfmkzVkbocH3Rctu/D7Lix/DkaEZBSAHKLBt2n8Pxo="
+  },
   "io/ktor#ktor-network-jvm/3.4.3": {
    "jar": "sha256-pro+Kta7OKI7CPCO3DLjpgBArZUsbDqeCIctXZbdi0U=",
    "module": "sha256-3wYcaZ9FR9LhGCepP0+I/lEfDK6/hXNOAU32gIkiqKA=",
@@ -1616,6 +1705,11 @@
    "module": "sha256-5+lnPIRuOAZm8eHBb+DnI9gda01BBILka+ksCqx3E/I=",
    "pom": "sha256-nvyfr3K7WXnKVSoBEbvr3pOzZfHo1yMMdrCZm1VI+aQ="
   },
+  "io/ktor#ktor-network-jvm/3.6.1": {
+   "jar": "sha256-PRyNugfi2JOQFf24Q24tKPPHRl5Xirk4+f9ny6Wk9TU=",
+   "module": "sha256-ViF/3b4JaVnvvbZz4jcUqGFp3sM3CSwu/bWFkIUGzlY=",
+   "pom": "sha256-7PFpD+gqAy99nnm/LGoEvkIQwMO8ik9ijbr7NvPWs14="
+  },
   "io/ktor#ktor-network-tls/3.6.0": {
    "jar": "sha256-cu3Fh6DlhtyA9w2ipr9P4EGV9O4PgClpMF4quKQHVsk=",
    "module": "sha256-zwB8YMe0KDake4MeYd82Zr3ZuYA+8Om/hcTfvMeDxX0=",
@@ -1630,15 +1724,19 @@
    "module": "sha256-1Hbx5Zd4/TNYSRc9sy2QJ+qvOJPoXNsNh/WwYF3hJpo=",
    "pom": "sha256-7CfyNTYgzsYkszhtYS9YHdP0yZ3p0jC9tsbolNz8+pY="
   },
-  "io/ktor#ktor-openapi-schema-jvm/3.6.0": {
-   "jar": "sha256-taKQs+nOuaG0hby0gT0drOwo9+iDU/MXCAud3bKpydE=",
-   "module": "sha256-STyOGFlbGrBe2S5luOhqRHcx3LjRRGsoe3XZXXZYYsA=",
-   "pom": "sha256-O7CvEL6Rsu2S6lvXqqfsKSQTh9AGkjOeBoPcPNntuX8="
+  "io/ktor#ktor-network/3.6.1": {
+   "module": "sha256-3E0BEsdRgZ+om1nDzywoudVhblWaLan5HYGH8kW/k9k=",
+   "pom": "sha256-58GHPyLKl+08C9FDZ0VocVfaKSq/aKVF3gj96dFFiCc="
   },
-  "io/ktor#ktor-openapi-schema/3.6.0": {
-   "jar": "sha256-MvFKtpIYDQMxyy7GchxN1EubCr/+7BppSd0zNon7WRw=",
-   "module": "sha256-10tRAZ+xAY/h3SCFWr0WTn0p8a7J792z1uzjqOkA7EM=",
-   "pom": "sha256-KHnGz1gvPTcz9HYn63SHL9/Mx8Jcvn3x+FLf/1CvHC8="
+  "io/ktor#ktor-openapi-schema-jvm/3.6.1": {
+   "jar": "sha256-bVQxmLBFTb5tbWcfLGpcQaS703fXPhcBit06Ba5FA38=",
+   "module": "sha256-KnWv1gmquMh+j+cJ9WnPewI1aTAcZgoDzaoC86n8IF0=",
+   "pom": "sha256-XQQQKIPto1iQDLdHgmLWef6Yw+gQtDcNPE99xldpFf4="
+  },
+  "io/ktor#ktor-openapi-schema/3.6.1": {
+   "jar": "sha256-kYLiVX9sHy3Y2Y3rdG/Ba1rJOEqWexkJZkI2nU/pKCc=",
+   "module": "sha256-zNxyQV5jOa0O1ylwvvNAu1YgB6QdLR6PHRjzvdZcTTA=",
+   "pom": "sha256-M+Eg6zx7afw7Q7dmqVeD4EfF6DBWNaRMU4RFGoI9acs="
   },
   "io/ktor#ktor-serialization-jvm/3.4.3": {
    "jar": "sha256-WH37qUYnL2W0El/QpoJCxC2E3jn/wrguN7q/N+QtaRk=",
@@ -1650,43 +1748,48 @@
    "module": "sha256-G2L1VqjjrwAlYauPo3GBOf6HuqU+t94yPWShJWBjMe8=",
    "pom": "sha256-J6YoU9d4/MAtM+zmHhKzfNuwrqZZZ7IPZSpHTKD9gMs="
   },
+  "io/ktor#ktor-serialization-jvm/3.6.1": {
+   "jar": "sha256-xFPqXFNFbBCwzKTIZHcZCIUELP2SxoWWvTbjSDLaTlc=",
+   "module": "sha256-Kd6mfgB+FOwIi33tKXxc1T3pEJ36O+qAZDCbanHVvrw=",
+   "pom": "sha256-yKgEu4gOdHKuYZRkBDnL7t3Ya+ckWH+awvU/tUtkbu4="
+  },
   "io/ktor#ktor-serialization-kotlinx-json-jvm/3.4.3": {
    "jar": "sha256-MoonKE5M3A0VVCFrfkrPhZ/jsM/UIcwgdcQ8E+PHYSc=",
    "module": "sha256-MdS+vO4zLw0wYFg5TSRmeyJ/TIqR2+8JCL1yFUsyUME=",
    "pom": "sha256-kPf60Llek/bdfZjmul/GPUdf4SXY1hK7toJ5/vBqaoE="
   },
-  "io/ktor#ktor-serialization-kotlinx-json-jvm/3.6.0": {
-   "jar": "sha256-2T9+G/g426DVsqFVPw4LNXn54o+m+YxKM0AwdpnD2W8=",
-   "module": "sha256-Bqa6bG7VBgw/iR+XPxHjLhCOcMFasKKhlteBrWuytRk=",
-   "pom": "sha256-heMwkogQhjIqKWMwm3HbBlNnLGNCN/rV3NgVvVwDMBs="
+  "io/ktor#ktor-serialization-kotlinx-json-jvm/3.6.1": {
+   "jar": "sha256-c+Jwllm/gObipNTsxSCPTYrPjc2MFCZnaL8lXq11sjM=",
+   "module": "sha256-h0F8Ud6pMgPZYDjpLgkDYwROXGo3E8KbWrBQFaKHKOU=",
+   "pom": "sha256-QlIShF1qZC7bX/JDfIDRTlPwhmAl2U01CPPgcgyHp7o="
   },
   "io/ktor#ktor-serialization-kotlinx-json/3.4.3": {
    "module": "sha256-Xqf6YGi9FiHHZD2ol3LT8yp6262XbVjEF9kZMFFV/3k=",
    "pom": "sha256-LsmwRLkeBitK8sMaEGnV619KanUo/JihjcU/u6wvWc8="
   },
-  "io/ktor#ktor-serialization-kotlinx-json/3.6.0": {
+  "io/ktor#ktor-serialization-kotlinx-json/3.6.1": {
    "jar": "sha256-3JdvaEhMDh7VkOrEWyEQJFSVyYVQSZB6w0F7qaZ62WA=",
-   "module": "sha256-wBj1ATvFfz81f/rvdEx5Vo6Fxb6+N4KC5U0jZrTYHsE=",
-   "pom": "sha256-y3aHTnklKyQmgfhJIbCejadeojPDIANg28d2fpZpTsA="
+   "module": "sha256-vhUbL9zgtm4qD/0lbALoygQptdhmGNyLOy/6V6kW6Fg=",
+   "pom": "sha256-3PpdcXfDeJHh0sZ6zIb/sw78EXQLl0493tQ/gDrAYX0="
   },
   "io/ktor#ktor-serialization-kotlinx-jvm/3.4.3": {
    "jar": "sha256-ofFrLcd4EpTbX0zKqM6Xr5QwUbXzwG7fYbr7ftGKmzE=",
    "module": "sha256-dqXUFXviiYYZgXlxQWrCi76gNEEkQCOKkthhxm+6RWQ=",
    "pom": "sha256-4MYuxs0qofFW3fSkagT6PSWNHLslNJOxf65ingatqP4="
   },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.6.0": {
-   "jar": "sha256-u1ynfEoi75xgakQS4dgTp1TDmLe9vVQ8W5RB8W5rzdc=",
-   "module": "sha256-VpVQAJdyZwIv+cJzdoFdtVBTWO/0jtWmi3ob5SyrbeQ=",
-   "pom": "sha256-EZtXv2oYXsuSomUgLEpR7REix9MmhusQYXEXA98kbFk="
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.6.1": {
+   "jar": "sha256-ahY/rTkLpLyT7P3itXBwgGX5BP4q0k3UN4QzXgZBi0Q=",
+   "module": "sha256-zkmKR29fR9renY/AUzuw6giopQvZlGdfh/jqtaojJ0U=",
+   "pom": "sha256-QUoI0sA+l2qibG/+J3IMEJJR1OKDEcYtamDgrekexn0="
   },
   "io/ktor#ktor-serialization-kotlinx/3.4.3": {
    "module": "sha256-fDOe4//LBDkZfupS10VHibKG1ZF4YSmKSku29KREqho=",
    "pom": "sha256-JCJ5T8Q0kE78K13kB9X6EADvW7phQM3jMDtIxQ5skqY="
   },
-  "io/ktor#ktor-serialization-kotlinx/3.6.0": {
+  "io/ktor#ktor-serialization-kotlinx/3.6.1": {
    "jar": "sha256-6Q1eAayWVhAv6BHjkyXz3ghA+mAvLWbdTQUdS+iaCPY=",
-   "module": "sha256-xlG+cVON/zYDivNCwvQEgblWPI/urq7jRcg3NxWLCq4=",
-   "pom": "sha256-VhDAmwGeZeloK9iWThInopaFRQy7I7v2BDL9E4ugcDo="
+   "module": "sha256-rOyqewu1//SvNpSAihBNtbsj0URG7H9W5AQ22IOcNe4=",
+   "pom": "sha256-FU4S4W53RXvshy/bzcLvvkH39p2OlnNNWoZCJkBK4HI="
   },
   "io/ktor#ktor-serialization/3.4.3": {
    "module": "sha256-T+4wl1yw6S4NYqMkioF0sfB7uI62DF1laKNRJedWCPs=",
@@ -1697,6 +1800,11 @@
    "module": "sha256-1Q3ElMVhGi6yG6Fgm0vo0S1V7ZNO03yrVzgtrHnNbNU=",
    "pom": "sha256-LI/AnyrwxtIBa6Q99o7Ziz6kXIz16tl3AU6UWib2jRo="
   },
+  "io/ktor#ktor-serialization/3.6.1": {
+   "jar": "sha256-/SrvFQlzPKSOhMeVPMdy52gWhCiVyTc6ctQqzPbBDlY=",
+   "module": "sha256-VDRe67xtgG7IBsOV1uihbx9eK2rB7i362Cqedspi7pw=",
+   "pom": "sha256-llIILv4MKrLBt1boghVMiPSPI/3aCHc+1B+s44S4fPc="
+  },
   "io/ktor#ktor-server-content-negotiation-jvm/3.4.3": {
    "jar": "sha256-oEuI4lcu/C5+85bZ3kpDzwdeBt6iXhk7mS4SR4tCHBw=",
    "module": "sha256-5cvT1+ct2QH8nj9djQ+kIZ5FNLSQHkTnPiItMP0xbWw=",
@@ -1743,6 +1851,11 @@
    "module": "sha256-tNwrJ0u2nGKpDheD73eAszSl9Krk2lZ4JXEEu5RBRjI=",
    "pom": "sha256-q9G0oUeyntgtc0pnjTwI1nItLWYLRLDphKzKBTqjB04="
   },
+  "io/ktor#ktor-sse-jvm/3.6.1": {
+   "jar": "sha256-Nl9U2VcIHeOnxNF5N6ns4nrYzDFArjWl6BWeoBlQhEU=",
+   "module": "sha256-/0/cLgJ10Jt6ZUj1mCtSl3M5jFd0gpmpf7dWP/WEDmA=",
+   "pom": "sha256-VAzmqYysfCDt+LDO7I9gq+Iv2vU+H5iyy80mphxf6qU="
+  },
   "io/ktor#ktor-sse/3.4.3": {
    "module": "sha256-44dTyTiU/6SGb2ftjhDjd9xwCdJPdsJ3aIsu6dEsTMs=",
    "pom": "sha256-iZfzk4e1n8qxvvFcfuQ7eymDJOs5U+MXOfDJ7hDDn4Q="
@@ -1752,6 +1865,11 @@
    "module": "sha256-IcuEW/fqYobV54d/EC3x3YXAt/cxDf8zoZoWHiyoACU=",
    "pom": "sha256-i2KFpV7Cj07Tat90i0+3iuXf6MN+deMAIh3r8epraFg="
   },
+  "io/ktor#ktor-sse/3.6.1": {
+   "jar": "sha256-H0g43bfVfoS905E69LQGJ2Yqvbyi+6iSG4Z/GmLQv10=",
+   "module": "sha256-xuajgMdVuM+689Wbm/gA312N9Y/6P4lPGI2WU4aVJtA=",
+   "pom": "sha256-U1YkrPy3MQ0t5xtNHrxzxXXUhlLFJVQqrNc6AMBkM2E="
+  },
   "io/ktor#ktor-utils-jvm/3.4.3": {
    "jar": "sha256-5Iuc5Rhw9BDHq1wEDI5tAmlIJ+v9/ForhPCGrQSbtWE=",
    "module": "sha256-OxfQWvPm0mTnYqh9wor5ipRcvXIJtqbu0/KrXIH5Xx4=",
@@ -1762,6 +1880,11 @@
    "module": "sha256-YP9L30fCBWwqToc27R7ANIxkuXumpOnIrUQpSQjLgzA=",
    "pom": "sha256-OSLeZ0akYniPo+3Pc5LxPCXcXBg3dy3/iGnP0QIUsGc="
   },
+  "io/ktor#ktor-utils-jvm/3.6.1": {
+   "jar": "sha256-DfIo9NE0+s1JIYpaMJ+yChb/U3WdvN9ScUtxKVcr6vw=",
+   "module": "sha256-1IfxQnmntHVDf1rwm78P3JuRfCS0npK3MUbr4bOYcL4=",
+   "pom": "sha256-6onk7/P6rk2D5H1NPwuQl/mzQ5jUJS0tK2OcRG6O2wo="
+  },
   "io/ktor#ktor-utils/3.4.3": {
    "module": "sha256-NRoL9TGXRIj0tH82hNfiMJK4+epGwWDw7TCl89NQgQE=",
    "pom": "sha256-nKnA3GjHIk2iLx4uM7LvPmXLBOtL8SaJwZcLX3JIzbs="
@@ -1771,6 +1894,11 @@
    "module": "sha256-EY4KzWPWL1+osrE8OKog/4gLzMP50Let7Sv0kH0uv/o=",
    "pom": "sha256-wmHKMgGpnz00tP7o2hOT38tPMs91CIx0Qh4T6v/YVEk="
   },
+  "io/ktor#ktor-utils/3.6.1": {
+   "jar": "sha256-WsqTKocrc1tK83rPx0t5kyynO5Ic72YXrSgAHa77c6U=",
+   "module": "sha256-HiTEbG7XCJL2wsUDKWGAWWqalGc8FExHV8wl5M3UqKA=",
+   "pom": "sha256-Y34x9KBJlmcEscgqS/fSXrrGBlLc8OPbp630Xc0muWY="
+  },
   "io/ktor#ktor-websocket-serialization-jvm/3.4.3": {
    "jar": "sha256-2ZmnuQs9mtLvDRF8Ss5isQvXrBNFzRxqdoCkP/++DtA=",
    "module": "sha256-aA7NoHNJxf+3FzVwVRd7fehIpu690bXIhvlzzzpwgDg=",
@@ -1781,6 +1909,11 @@
    "module": "sha256-JoBIiQWG93S6ApI5Pe2WsjrJ5EOVOfA+s11PDwCOgDw=",
    "pom": "sha256-anGj61IRVOPs5J+aIuWu8CeMUJAJeaJBL4C/MQxMC7Y="
   },
+  "io/ktor#ktor-websocket-serialization-jvm/3.6.1": {
+   "jar": "sha256-2N0y7XIM1vlA7133Sp8IGkLGxTfmsKN2K8efaHMNho4=",
+   "module": "sha256-b6KrMpDy7AP/w28R0nKLyG7Uc9tlHAxtu51EHjIbmMM=",
+   "pom": "sha256-s7mSp/jvTZqBzx2fNUD8oRFNQVuFXqo4t3xIRCQnolM="
+  },
   "io/ktor#ktor-websocket-serialization/3.4.3": {
    "module": "sha256-13WjyEC6DDt9WOtQZ33kG0OtZbBsrVlBAhF+XlxRXZc=",
    "pom": "sha256-QSPdZhKyV50uomw1TwhNJyxDkZw0ansWvUNedYK4hNA="
@@ -1790,6 +1923,11 @@
    "module": "sha256-VKQ0Y/aVGDQFq/ylHpwguyEgD0kKk3RZXL1otfb9sbA=",
    "pom": "sha256-BY6NVt9XTcdkN77o1/xfATLbw5dY5P4pfwbMdfyL3Os="
   },
+  "io/ktor#ktor-websocket-serialization/3.6.1": {
+   "jar": "sha256-t0VVWddBP5wLMIiSCfgkQBokNNj1zF6grTiLSFQ7dTs=",
+   "module": "sha256-L/nQV/rmL/72WIU1ZwqJ2CQ7Mb+WImTyIat/A9iVNDw=",
+   "pom": "sha256-TqKcg9YTXSSRhOnryUySJ/b9iHMNFVvsxWbLF71pZsI="
+  },
   "io/ktor#ktor-websockets-jvm/3.4.3": {
    "jar": "sha256-7S+/uB0wKc8FpirHttRbOKhzoC+O5gsErmU0btUpnuQ=",
    "module": "sha256-eXohs+3Xxgs6GiMKYbEfkoEAJVD9LwCnmB73XUblJkc=",
@@ -1800,6 +1938,11 @@
    "module": "sha256-hkYQGw/Oz5WcXp4uHL0ogsikmkrEOhCZgCnoY99hn9U=",
    "pom": "sha256-YYl04z1dlRNz1AGMymJajtrs7NIzZ8sG+5eRz+N75oM="
   },
+  "io/ktor#ktor-websockets-jvm/3.6.1": {
+   "jar": "sha256-WKO4h9PyIL/PHmQFOGQJ28jszFBy/5ux51xwz2OI+y0=",
+   "module": "sha256-GI6muRSIwG6sCxVYR1kRa+feCoKKwDKCGM9mIADUXBA=",
+   "pom": "sha256-2vSIzh2NWYl8KsS2SV5tBlsiFJgMclw08ir+nBXoR/I="
+  },
   "io/ktor#ktor-websockets/3.4.3": {
    "module": "sha256-xTwREBNT5YY31k9EevyRPGVUHbgDOeB+q7PeWiGD8BI=",
    "pom": "sha256-UWoi9aLNpSqE9e4WFcfKtvKABy9GqYNY5bRjS2zh/mQ="
@@ -1809,6 +1952,11 @@
    "module": "sha256-zVTcgJ+EeXS6m8ywmEjIHvcdA8n+tjaa6XTAnX0uKxE=",
    "pom": "sha256-R7xJ3MHXpqJZTlSSstvvQplgpkS2rnI3fFQVRB5ASuI="
   },
+  "io/ktor#ktor-websockets/3.6.1": {
+   "jar": "sha256-5jkUCw2w0A0n9kN/6LQ4dDAztCTkOhqb5h+RZDyfEtA=",
+   "module": "sha256-PQE3bjJLXSj527HVkm4AiwIhKg1Uxo/DKSqjUCAsNoo=",
+   "pom": "sha256-zn0+95yKc76QMol2q5jZAPFa4fPdbqHskE0WZIPeqek="
+  },
   "io/modelcontextprotocol#kotlin-sdk-core-jvm/0.13.0": {
    "jar": "sha256-hT1iH4gmbDHtIcN0OvzVSR3dKjS5tabAixixpuoSXls=",
    "module": "sha256-+lwU3A5qQASE0jmiidUmZz4KF2Zz3bQD0wq6NJ1KLmY=",
@@ -1827,6 +1975,24 @@
    "module": "sha256-2auRGosY8R3/V+OqjgpuPeli7tFcnQvsOwc2yagHmvI=",
    "pom": "sha256-YwAYy6jHAcr8goiZ7JrLLcBEVGB0NHUO2b4hUknx2Zg="
   },
+  "io/sellmair#evas-compose-jvm/1.4.0": {
+   "jar": "sha256-ypj18fxTvCTWXWErAt3+fPdATfrWrXtn4HyKuifSxOM=",
+   "module": "sha256-HrLmLPfw82c/u3EPMfmkUKxnNwZL+UxHTsCBLQZAeLY=",
+   "pom": "sha256-5MK+nqmcSZiYS4IcIfMs1ysnaJCSlxrxnbgeW0HaGGA="
+  },
+  "io/sellmair#evas-compose/1.4.0": {
+   "module": "sha256-d0mkxJ9EQsvDqo7GN+gN3OpzWWSYFLZYilGmMwYdo2w=",
+   "pom": "sha256-0gvu3NEfORVngyhilH6s0Sf3vihXDPWiSYYLmqgjDm0="
+  },
+  "io/sellmair#evas-jvm/1.4.0": {
+   "jar": "sha256-/cP83u3UIq2bqr99fVzkpsLyYRJ3bivYBn5Zp4Dymwg=",
+   "module": "sha256-MnSl+DV20P3LIuh1Lwij+lel5VAsWUvMGevMNBKddQI=",
+   "pom": "sha256-KTK3GP5W7jLyNzJnU7GGl+aj9TFKK6TJNRocFn7l1nM="
+  },
+  "io/sellmair#evas/1.4.0": {
+   "module": "sha256-ce9Dvc89NSNqpCAv8mJqsUVGta4zOJt1YL3G7XF+JKk=",
+   "pom": "sha256-nYSZ3O5L80tgpIZcwslmbdk0sVN++fhqHfH1fbs6i9o="
+  },
   "it/krzeminski#snakeyaml-engine-kmp-jvm/3.1.1": {
    "jar": "sha256-cz4TR+PskJ6KfuGZ5Ipk0BgFaUYbO8CMimuxM19c4b0=",
    "module": "sha256-VinJEJbLsJhiOjW/33wTmjDp0jcHg8L+yQ/sAB7abqs=",
@@ -2063,6 +2229,10 @@
    "jar": "sha256-gI+zFm8+Z9rZgRwzECmrFoEkL9Urc1vD8z8oEWf8xy4=",
    "pom": "sha256-utAkGAobRpy9lOXy2xKEG8rFRD2VRWB/Zzz95nfB2HI="
   },
+  "org/bouncycastle#bc-jdk18on-bom/1.80.2": {
+   "module": "sha256-3WUvejFB3YrYFAauXvyevrR8mcCrE2kx0c0Ie8zYBHQ=",
+   "pom": "sha256-X1nMUbIdkt3AjMk7SImD6kPdIR/o2VAzXvMbzdexW0c="
+  },
   "org/bouncycastle#bcpkix-jdk18on/1.80.2": {
    "jar": "sha256-1DusrLVX5+ndbgPwPKViEyFKZGzuWE4sZXsOCw20o/U=",
    "pom": "sha256-KyXM81mWZJeDvHjCn0d44UDjP3zvOWXD3KwNtUFHQ0A="
@@ -2130,6 +2300,10 @@
   "org/hamcrest#hamcrest-parent/1.3": {
    "pom": "sha256-bVNflO+2Y722gsnyelAzU5RogAlkK6epZ3UEvBvkEps="
   },
+  "org/javassist#javassist/3.30.2-GA": {
+   "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
+   "pom": "sha256-QieFHLcOQ/c6zti//mkt465EEsSmLc3/BV5RPuPYAaM="
+  },
   "org/jdom#jdom2/2.0.6": {
    "jar": "sha256-E0XxG6YG0VYD1nQFUajCGUfAIVZAdw7GcnH+eL6pfPU=",
    "pom": "sha256-R7I6ef4za3QbgkNMbgSdaBZSVuQF51wQkh/XL6imXY0="
@@ -2316,15 +2490,15 @@
    "module": "sha256-uLziAf1EkSDTkgn27U8VsCI9p/KrwE8KBbYxE6uNzvY=",
    "pom": "sha256-Bj/lP1VK+ZQv4zl/idB2eA3I7Bd5DlSZ55W30+7QVOI="
   },
-  "org/jetbrains/androidx/navigation3#navigation3-ui-desktop/1.1.2": {
-   "jar": "sha256-t0ABiFuIr2h+B5W0pMyApfvX9P+tIHerQVIgr8dQIag=",
-   "module": "sha256-qnZVbnCjmQsHkCFHcdf1O+EXxgaeNanE4H9AB2LW498=",
-   "pom": "sha256-QP9yQVB0eSsZ54wM12qGr0Y1LVudyqr6K/0HgYs8eNQ="
+  "org/jetbrains/androidx/navigation3#navigation3-ui-desktop/1.2.0": {
+   "jar": "sha256-52tim+ShqXq4PjQTEqO7SstTeRGM4/nxarCMvO3o7c0=",
+   "module": "sha256-Ilb6SYiKumukEHNGjHUNs6dhZQwySEMkqaqE6qhhHx8=",
+   "pom": "sha256-sKV/TBIf1RHC21zlY/H4lljaFqCt5K+wAJxQMr4oJrk="
   },
-  "org/jetbrains/androidx/navigation3#navigation3-ui/1.1.2": {
-   "jar": "sha256-WpBD5y6qH87iGwFQ/LraV0DiCkrURo3sg9fBMkpzqqE=",
-   "module": "sha256-tgqa9F5HieLHU1J9rFONxTmwmkkDTU0J3lMHupqN9nw=",
-   "pom": "sha256-8VcywurxX/dmKquY0FJCh6/xDCxLaMkdc+oYNSakjXA="
+  "org/jetbrains/androidx/navigation3#navigation3-ui/1.2.0": {
+   "jar": "sha256-oIglOiSXhMKHjYn+gtZlDFv/N46wzh68RJvJAl5HDEE=",
+   "module": "sha256-sPiXvCOXkPBWfdm2wp856vavwFR3IcTJIZXLvQ7P+TE=",
+   "pom": "sha256-gbOTvJJ+SwUknXyeVVP61fh6iHWekdxl71+FMHx+ByU="
   },
   "org/jetbrains/androidx/navigationevent#navigationevent-compose-desktop/1.1.0": {
    "jar": "sha256-BRT11cFN47QixIpOrx2d0s4mUEEznkxRzjDbjaFpCHQ=",
@@ -2380,75 +2554,77 @@
    "module": "sha256-EDr/lxeZ5f39CnwbfP+nh14AeCiVbZI4jY2klAunJpg=",
    "pom": "sha256-arVn4TxkQp/Nf640T5m8TIEAVEAwkHWe1afQLloJu9c="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.12.2": {
-   "jar": "sha256-Z25HrHZk3dnKW+jIDeKn9ms24Fo/gIf36VCrMrHWxUo=",
-   "module": "sha256-GjdKzp0H61gbhTsgMi1XFUWoSxLD3WahMGeiDeDzLfE=",
-   "pom": "sha256-sdPfq/BPKy//W2gvzbaXoI8rN4ZX1QVN3BCfElNxazs="
+  "org/jetbrains/compose#compose-gradle-plugin/1.13.0-beta02": {
+   "jar": "sha256-W16DgMp9PPdPChnakCxDH3CZrncu1d1d+kR9wch4Dv8=",
+   "module": "sha256-PBHq3q3C64SpyraSdqAOzZZ4r9vR0YQxKLdnA09m/UA=",
+   "pom": "sha256-fOuuJk45tqsiAlLgF47CklhQCPvGAWgCr7Ahq6hFXss="
   },
   "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.10.0": {
    "jar": "sha256-xJox16AUlF1BzaY8zpfbvbn+FOPScaTKfalmhKliDTY=",
    "module": "sha256-eoAK9PgqA9hgqpGo/7A7tqcK+1drO5hViYDYrS2PhZ0=",
    "pom": "sha256-L5XgUVmwXnU3x6doAaena/TqatKAlSc1KXtSWvAGtfc="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.2": {
-   "pom": "sha256-Z/srNmeysGlpLGLa93zM5nCzzvuKNTkt51SiksDZCkg="
-  },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.10.0": {
-   "module": "sha256-LfYlAI/0oZQVU5lSH/slEwODLHlOB8vSro9mh9wMYRE=",
-   "pom": "sha256-CS5YM0AVEX1402gyHtKjP8fla9MaIsV8GbAfDWAjOdE="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.13.0-beta02": {
+   "pom": "sha256-S2KTwAL+a6RyQpGUVlwS8Maekzi+FoNYbxDd461w8mo="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.10.2": {
    "jar": "sha256-QcAiDdvFXLiX/rDVgWt0j5wRFiFx8SdDwEtQ0NhNtig=",
    "module": "sha256-WudDzo3osmZZ0YvBaFZQA9UBfCm3jCKDZR6hYO4fR80=",
    "pom": "sha256-MtID6VdKp0VLUPvhCsZeWrpIIYu+E1FmCCZMEzCs/qs="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.12.0-beta01": {
-   "module": "sha256-Rph/TL1iXppweU70V5TDaS6KL6xOrxzJOSa9jg/t1i0=",
-   "pom": "sha256-cWWFXBJR8MnoSRECCH5K54CALp31g6XJDfHx5AmDN7E="
+  "org/jetbrains/compose/animation#animation-core-desktop/1.11.1": {
+   "jar": "sha256-Gzr40gYnsBEB2Cf3LibbrczI0hLA/8DAL/Km/JZ6bKg=",
+   "module": "sha256-RcYWgKu7S0Pjeu6AGADn+McNYQVsbhHNOAZhSiMEHmQ=",
+   "pom": "sha256-z3Gjr4mGYDoAyTVLm3Ql8zAfGfm4Q2C4xPsQCQ4NXW8="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.12.2": {
-   "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
-   "module": "sha256-OURPQ/+IXibnL81p7lXg6b+SsPORB+AtgWuQVwvzvJE=",
-   "pom": "sha256-6b+Gh/D/1zSL4SOvsVmqRXrPdRdsNweHmZKTZ4SBPAk="
+  "org/jetbrains/compose/animation#animation-core-desktop/1.13.0-beta02": {
+   "jar": "sha256-WBNzTVlr/0NM4tQ1Cv7TCHDXCKQj6YceC/Y+SEkeQ0Q=",
+   "module": "sha256-ex6a0WDG/IrvB245NEzEfmnynE4i2hqUQoF4V56CAzY=",
+   "pom": "sha256-lT8AjtXR3rsnDCaiBSXVdyImuR1M/OET+jp0XqRnjX0="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.8.2": {
    "module": "sha256-qxOVOtDhVv+Au9EXooS4EVYN46LMXQKvjWGDKM5xbIg=",
    "pom": "sha256-5BZ9JA37PUEKkRee2wCWUkkSqkdZLOk/SqbirF0g6uY="
   },
-  "org/jetbrains/compose/animation#animation-core/1.10.0": {
-   "module": "sha256-Ra/IUkPrfCOjjXvn/Hrwgh/jqcLsmTmgl/lvob74xv4=",
-   "pom": "sha256-djnc6cfucwJ/bSERGRz+6WzoxwJKaO6tf0+8oIxtLAg="
+  "org/jetbrains/compose/animation#animation-core-desktop/1.9.1": {
+   "module": "sha256-hgdAqi8Icj+Iq5y9pDwTI/0Dbvfdw11tURa0ZDnAROc=",
+   "pom": "sha256-1VVL+PdDa479M8WdaENtV8T0woD2wK+oqBRDrGtGV78="
   },
   "org/jetbrains/compose/animation#animation-core/1.10.2": {
    "module": "sha256-0m08JhoRUO1MBv+iwrtBbZDNdlFtYx8QY1k/3HG4JEA=",
    "pom": "sha256-non1Hu5lhJ7xUtA7bLlOagLIZqgpRwxPmn5/WXhIcB0="
   },
-  "org/jetbrains/compose/animation#animation-core/1.12.0-beta01": {
-   "module": "sha256-UjXClMvph99Nuij0S8HfZY8R42FNTf/vsoSAN3xmOHg=",
-   "pom": "sha256-MSxoDMiKNSbVmM/XK49Ic7rEv+sCyCrGxkgIIpEecpM="
+  "org/jetbrains/compose/animation#animation-core/1.11.1": {
+   "module": "sha256-PNhXR4ESEdkz69mwnAZ47QoTdEJUTUWXfH+0y7xpYeg=",
+   "pom": "sha256-WZd8s6w6nSmzcDTmf7HB0OpggME41inpqaQ3XzlBvio="
   },
-  "org/jetbrains/compose/animation#animation-core/1.12.2": {
-   "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
-   "module": "sha256-kSYfSyMzvogRqXAZz0Mj9xdVhOOSfoAlusGS+D8pGos=",
-   "pom": "sha256-oA0LyjVKxO4eCFgMca5z1IGrjsJa5Xm0Qt4hFNzpyTQ="
+  "org/jetbrains/compose/animation#animation-core/1.13.0-beta02": {
+   "jar": "sha256-8VfDdquxgMbIZLaFf1cA1Dig+ZZTV1tiSqE/beZlJbU=",
+   "module": "sha256-YkeG23XD0ZdgDJBG8cl9rl4XjtvDDrMWnDM91AVTkB0=",
+   "pom": "sha256-THDWmyDSiLW2YVPCQ+aky8fyJ7yg+V+M6vWI/nDam9s="
   },
   "org/jetbrains/compose/animation#animation-core/1.8.2": {
    "module": "sha256-tRGby7/TKMDcD8yKRynXk6g3vz4naSP1bRCtvifGSMk=",
    "pom": "sha256-RSX5/0gQEwHIPf84HI+Hre+IYuIAdmLUQwgDBG8tOkA="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.10.0": {
-   "module": "sha256-bIQLvCYBpYlCl8Nfgwn4WJ3DZScwUaAp4trx0vvhMPI=",
-   "pom": "sha256-NCHb5LvxdBY/RiSZBEdEk8FCj98y7Lv8/m6C4W/QWJE="
+  "org/jetbrains/compose/animation#animation-core/1.9.1": {
+   "module": "sha256-sLNcaXIN2EWqMr9DTUyMalYOE4elIAh0jvlGeJSOoyQ=",
+   "pom": "sha256-u3hZBa0EmVIiHZzNxcJFY5ri9TfiEICldU/YZ0UhvK0="
   },
   "org/jetbrains/compose/animation#animation-desktop/1.10.2": {
    "jar": "sha256-GIHFV1RABV1UpnlBj3rX6GwDSXQziTYL7Q9qNq8WujQ=",
    "module": "sha256-DEoL9Is7hj1v8jzT73kS97SpqHb3F3TPwiQKJ1YxKrg=",
    "pom": "sha256-o95ZtfTcd97jt5+shtFQ9gDiLORGcjj7WCIpX4UWKV8="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.12.2": {
-   "jar": "sha256-dVyoF2TVquevstX3LjJTpEocycD4kNHcwxnw648Ac2s=",
-   "module": "sha256-JjyQuotiNde7rqjLhGN6LqbwIsNoazYsspZIPMqnG8A=",
-   "pom": "sha256-X2mNBZWxeI8GtCPsRcZteWJGIT/GmECqq83mCSirXHU="
+  "org/jetbrains/compose/animation#animation-desktop/1.11.1": {
+   "jar": "sha256-u0HGxVCkccaMURhcO7BFhIKk6APuB0vyFa3Igy4gB+E=",
+   "module": "sha256-Xspxyb3gALsU4gUE5VfMPUzoVZdEpiowMTTdCyImKsU=",
+   "pom": "sha256-1cmnfoKnK6vZ+nAcHGdj76d5LFvxdIo2QCT9r8ooOXo="
+  },
+  "org/jetbrains/compose/animation#animation-desktop/1.13.0-beta02": {
+   "jar": "sha256-Uo9iZwrCRM1zZ3vHvEmbGFpsT+ZzWMS0DlzgaZqUwqA=",
+   "module": "sha256-k3eTswMI2hoH/gzBFi0hNtSlnVcduz/bfNyxzxftZQc=",
+   "pom": "sha256-S0kAYe2Y9UgZRFH5J4uD1i7GdLJ5sp7N/019bP89qbI="
   },
   "org/jetbrains/compose/animation#animation-desktop/1.8.2": {
    "module": "sha256-vPH6Ul9Vl5pujum2UCMjOhSnfrY/4byJQwiTZTJm2I0=",
@@ -2462,14 +2638,14 @@
    "module": "sha256-+iKKI8T5Q7ofGF6xToAI0hWA/nrj9WoC2Vz5+Qt2ScM=",
    "pom": "sha256-31BKS/NoUN9sxyz5OhMh0d0eBh4ye36jKm5YiWP/YzU="
   },
-  "org/jetbrains/compose/animation#animation/1.12.0-beta01": {
-   "module": "sha256-ulAXgUxeI6owCHJZRKVCCvJKikD7cJJ7AEwcif01xX8=",
-   "pom": "sha256-P5ZN3fZBLtcGUwp7bUfo2BS1dAL+kcMFvbRN+gPo+nk="
+  "org/jetbrains/compose/animation#animation/1.11.1": {
+   "module": "sha256-hddIC1HSPOPPHTVqZMIzXWdXZxVOXvlsfzLq+o8OsIs=",
+   "pom": "sha256-d50b/Qi0HKFp+g7M4fRQthYgM7eAZ0vlgRfhgBxRqz0="
   },
-  "org/jetbrains/compose/animation#animation/1.12.2": {
-   "jar": "sha256-fj0ChPLrEhlnlb36aATiRuq1Fm+MeJFQi0YNvJyyIfw=",
-   "module": "sha256-FAHZ8xnXyms0mFHVz8ZN/R4am0SS4JOovxroqfW//Jg=",
-   "pom": "sha256-UZR2s4hMke1m9DaJFVlh7xqMQJndPIlKH7Nifg9SMEY="
+  "org/jetbrains/compose/animation#animation/1.13.0-beta02": {
+   "jar": "sha256-+mYKVtUE6MmapREj7rzJsajSMKNv+6jEn0YwKGMKf7M=",
+   "module": "sha256-5ib7vkgr8RuHURzPVxSlP6Lw8W1PJ9FwsUPeTFwwV6k=",
+   "pom": "sha256-2gCteuKp7drtIWZ41zqzkY/Pp3JbjcWTct7fZA+vpAk="
   },
   "org/jetbrains/compose/animation#animation/1.8.2": {
    "module": "sha256-7RvWvOaffnnQdwZqUo1qKbH89/lh8CxTR5HrMl+BRmE=",
@@ -2480,229 +2656,324 @@
    "module": "sha256-HL+uQT2AyKFYOzNP9XnvvC8oDLcj2RHA4kFEfzS142w=",
    "pom": "sha256-f+e1+/Oz3SH1HP3NSVXqto9Aug/BnVd5irryB3dZtDA="
   },
+  "org/jetbrains/compose/annotation-internal#annotation/1.9.1": {
+   "module": "sha256-RsknnlfVlOv57yHCfGM8wgy86ypFIIMrlOgaejaJCpg=",
+   "pom": "sha256-im42jvSXI4fcZZrftOgJkK9mi4q6k/ZPwURQM7byuR4="
+  },
   "org/jetbrains/compose/collection-internal#collection/1.10.0": {
    "jar": "sha256-NnuOooSW3AJFMaD+l1dt12hkuwZv+gm6IUH3PHm/PD0=",
    "module": "sha256-C6k3s06FAnNf+ds1y0RpAs8RooVgyGqmSDNlu9/548I=",
    "pom": "sha256-5FdZGCjqC+2jhllNlNsB49nX3XcypgY4eZrlkxzyNqM="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.12.2": {
-   "jar": "sha256-nVrQfQgv/8GccoUW6H1R0+Q5wACHzAZ/ghoRbyfosp4=",
-   "module": "sha256-zhSyfhfdIuUue3kA0yeq4aCgB1W+X1cf4+ReHtxrVDE=",
-   "pom": "sha256-URB7HFWhwixN3J+1gRui40jXPcUN1bY+RXpjG5JOei4="
+  "org/jetbrains/compose/collection-internal#collection/1.9.1": {
+   "module": "sha256-Zr648cP02SBn/9YViufb8WeZlOB1RM6NNMSpD3fZsfA=",
+   "pom": "sha256-Pt165cmCi3TPEev8QyhpdWSiDIcELs9u+/SbSJfaVMc="
+  },
+  "org/jetbrains/compose/components#components-resources-desktop/1.11.1": {
+   "jar": "sha256-BeHK13yO3nkwrSEiO4GZMrcNetlp6/75fd8nL8GnvDk=",
+   "module": "sha256-wg/4XvLT1WWTJUY5RD+AXD3gGygz4nsWcZ35SwQzUXU=",
+   "pom": "sha256-B2F/aMr/i7Q5yzuD48EjjBSquPUmHsTDv7bPCE4Khzg="
   },
-  "org/jetbrains/compose/components#components-resources/1.12.2": {
-   "jar": "sha256-+o6gv03BQllsOmWHXWELEv7W+JltPxhjzfOdP7vQywg=",
-   "module": "sha256-3zW5Zva1/oIl8cUBVpiNmF+VMbedp5w9woMTZfOnz7c=",
-   "pom": "sha256-X/911srHlPZX4x8g9/FZpsrTWNlrQHdVgLhkg9vgO5I="
+  "org/jetbrains/compose/components#components-resources-desktop/1.13.0-beta02": {
+   "jar": "sha256-UCUEE7kd0Tk9lWLkV4xmwIv3gC1Uu4Fb3FvwJ0qbY54=",
+   "module": "sha256-Yb4GN7a8GZTtsFNN963nReu10LW6RHFY84gVZwL1d58=",
+   "pom": "sha256-NdVoB1qRxB7l6k6DXkOalSmMgQ5GmkuOxBc0Xls+TaQ="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.12.2": {
-   "pom": "sha256-GYc9tPTe+ZxHQYkyd5r8+FdiI75Q8RQm2UxiHbdObzs="
+  "org/jetbrains/compose/components#components-resources/1.11.1": {
+   "module": "sha256-FY0UPT9BXVsn8nHRP4waqwbfl3ZeCTfyMO8H3Z1L8zo=",
+   "pom": "sha256-cSuuPBIodvYHy1kelwhZtLfoCscNiahBgimEPY7fv/c="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.2": {
-   "pom": "sha256-6w9IWBfPXIqS7fac9XNGacRvAXei7Co0XJ7m+IqGMhM="
+  "org/jetbrains/compose/components#components-resources/1.13.0-beta02": {
+   "jar": "sha256-Y8d3aZ3ChlYlgCSuPSbgLfWr2R+MATyMZldke5EZRSU=",
+   "module": "sha256-py7agyKTCKtRPOK68b9dLMtKM1jU4LtNqwTaqjcdMQU=",
+   "pom": "sha256-qEwsaEBfFwTwCHPg4XoQdvMk/Qvmn6v0kP8Jim6RSms="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.12.2": {
-   "jar": "sha256-ra6m7GMEIHEtz9UqNWtGrvYDEpyn92y6IEVpES+oDhw=",
-   "module": "sha256-t53Jp5b0L9tGNKvddYZBR6DzCkBTvpqOHlKOfLRTgKA=",
-   "pom": "sha256-S+yjOcbJnqE3H4PVTx0lluWmHzyXRooBesaWKvsZ84U="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.1": {
+   "pom": "sha256-H9Q2XorYZZKgFLJ/TF0JdLiY5dVwjf2tFwon3D74u2A="
   },
-  "org/jetbrains/compose/desktop#desktop/1.12.2": {
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.13.0-beta02": {
+   "pom": "sha256-tfHZOA8q75eRd82ZCPI1+Wwbx9E+LeJC91pnLq67gwY="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm/1.11.1": {
+   "jar": "sha256-nz0iHhrM1sfGSsKg18gFNTe8f0lZLETXK3ZkNN/OdEA=",
+   "module": "sha256-L1zMciy73iVgOeMSEsAm9zGL5IU9/MnF3U4fwtxgOMU=",
+   "pom": "sha256-lfOCogMYZh6K4DpAdHjqUKaRYI0nQtOnEPxqeR7O1yk="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm/1.13.0-beta02": {
+   "jar": "sha256-zPdNYNbUirfYnsoozyh67MQF6dU2vsh3x25BY3maT1A=",
+   "module": "sha256-Ogv36kcckmoQIuOb7ZMR8YyJtXOeAIGDJ+5b8MiX7u8=",
+   "pom": "sha256-PkvAk0lbFQtFQnYsS4KRLQE9UyhdulHWJUt7XhaNNDw="
+  },
+  "org/jetbrains/compose/desktop#desktop/1.11.1": {
+   "module": "sha256-91Hc17faBt+lcbSQJQ5+johwxpmegVieo4OjjrWb300=",
+   "pom": "sha256-DTBaW5mD5ygF1YrGVHuDn4SkwIbC5cN2JvBQgz0rwD8="
+  },
+  "org/jetbrains/compose/desktop#desktop/1.13.0-beta02": {
    "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
-   "module": "sha256-2AVog6CLeA642qOG2rSOyRqT0zmcx2rQXbgxS8DYkz4=",
-   "pom": "sha256-nn/Xg+Uk/crBgVB4/XdkAm0oxluuVPFpfURHhDe6Otg="
+   "module": "sha256-R1DkAVQ/1DHGG7pRWWA/OFKvc8BGcCAcPeVUlBOoYWg=",
+   "pom": "sha256-9ot1p2q+gHNxWKM5GZSSscMVrLcvEoWpSwnEHa4vuyA="
   },
   "org/jetbrains/compose/foundation#foundation-desktop/1.10.2": {
    "jar": "sha256-Opt7+ucvGpKoEj0ykLt9f2HZLlzeh3r1Nzw+XCys6ys=",
    "module": "sha256-GtcRJ3IxUcgIKERF6k1V9p70QzHjgZnL6R3L3wqG1VU=",
    "pom": "sha256-SaIiA9UP7LqMhyzyjIQm2MjcsUXA/pyrUdqjXbJNGHY="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.12.0-beta01": {
-   "module": "sha256-0WjpPqO2A7KWO68telm06t7EPhy5ME+4Sga18Ttloc8=",
-   "pom": "sha256-bh8LZjBjHF+l60Wd75khISStYcF9jZMokOmiHB+docQ="
+  "org/jetbrains/compose/foundation#foundation-desktop/1.11.1": {
+   "jar": "sha256-MmAWU2N+R8xEL6d8nl3ZWlV6BTOlMEulIAzHLFZfB0o=",
+   "module": "sha256-MYn6H3Eb30h5ewnt7DbxxEYDG21s/HiULXJY3wFH7bI=",
+   "pom": "sha256-OkA9BQm/hR0p7LqSdJW1wmn+sQCYXBcfdjWF7uIAtWk="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.12.2": {
-   "jar": "sha256-4dwpzZ3i8WKKdBhmoRLu3GL+xDvFSNDk9DS/MSB/0eM=",
-   "module": "sha256-x0S5SsBzzi6VSZhWIWPXJ3Lo34/EsiKUIKovhVIXn9o=",
-   "pom": "sha256-IBL1+WInOANSXYGK7YaXPjxyGyuWFTEvBjG6gf5nx6g="
+  "org/jetbrains/compose/foundation#foundation-desktop/1.13.0-beta02": {
+   "jar": "sha256-5ESIo9qJyo17tBg+2Zwm2eh2oLrxbqIErc9ItMvDBzU=",
+   "module": "sha256-mXj127AXWm9awzKfFFGbl7wI8MFyUdwl4C2iXoGOZmM=",
+   "pom": "sha256-PYclIYr0NbO32TMfnu7gaRqiYCFFoZMoRHpkWcMaITo="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.10.2": {
    "jar": "sha256-jY4ABiqDoUdAn0L5F5g5TDwiHSKHeVPv99CoF2e10Pw=",
    "module": "sha256-Fam90mZVDBithCo+tNEtM0yW6JMZgxcJiPSYqj9V8bY=",
    "pom": "sha256-gZvxKbJiBFQpL8KMAspBLbAO7gCwGga3JVM+Lnx6jBk="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.0-beta01": {
-   "module": "sha256-pjOF4Z6L3JjB2V6Ovs6fYSd/erhFpjf7aTGEQQDorww=",
-   "pom": "sha256-r51GM5B0KNs/wJTV8YrAH9hI/doadraNuJxQ8aKRzRk="
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.11.1": {
+   "jar": "sha256-15kptFUh3/DHfTGEQSAHs7lpV1XIsZM9X/nk8ek/oTE=",
+   "module": "sha256-0o6VTq2HvE4cIg0Tm8FJVUHBjdEWbK9U7cj+Au/OeVk=",
+   "pom": "sha256-eQO2y+HHwzMm1B+6pWm5G60IKPCTeQNArkzQERkqhe0="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.13.0-beta02": {
+   "jar": "sha256-Q9pJuVILG6S29LYI4v9o4t3f7uhyH6HEly9EihKo/Es=",
+   "module": "sha256-Go+UizbvkoWNvNsB5XJntKq+o7+mWXunfX1dXJUud2g=",
+   "pom": "sha256-YP6S3eyxEnR1tGRkqwFfGKn8RiAteGHcCsml+vElmCY="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.2": {
-   "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
-   "module": "sha256-soE78IwHR6kIzOEompV2X/wDkkFmF6Cr5mDb3qEC3XI=",
-   "pom": "sha256-s83zsAQ8G9YUhYvDBNzJFbg1Ya68YLGZtQu9Rfq6riQ="
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.9.1": {
+   "module": "sha256-FU1HM5lj37fwIQFaFKC/ko49n4QLNINuByTwtWgUmGE=",
+   "pom": "sha256-Af5xkvnXuA6PGpuHC8aLWXFLMGqwvuenFjyzdJ5zc1I="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.10.2": {
    "module": "sha256-z9jjcq0V1Wccv6bOg9DEDDiceJUNIZ66hYYRSrBXzig=",
    "pom": "sha256-QEqj1YahXNZU8q4eA8zTRILYl3kpFJOjmRRlBLpCfko="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.12.0-beta01": {
-   "module": "sha256-NEBGaZgZCwkMu6/5vsjgPcLu7k24BzooUhRZof5VIGE=",
-   "pom": "sha256-FD3fSVUx1ispchkn1o1R6xkUSYPnJ+53UQ2BIg+7+Wo="
+  "org/jetbrains/compose/foundation#foundation-layout/1.11.1": {
+   "module": "sha256-QuPM5CdYs9tRHynzfhhoD0wsPKbY/Zr/Pbar2Z7BJQk=",
+   "pom": "sha256-1EJsKsBwAIzN/MPV/NGtBbC9xMu9+ysFRVWDnQHV9Kc="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout/1.13.0-beta02": {
+   "jar": "sha256-nQwcDtSqpIo/H53B0UzJ2QaAYGrXyEMLtQ0IJZTV7fY=",
+   "module": "sha256-HtF1juWWCu84Set7IVguDKTtALskUODavVDY0ufRUsQ=",
+   "pom": "sha256-IUas9IL9fO8nxmRXcVB/iuq0pNnxC/97mtb6N4iao6U="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.12.2": {
-   "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
-   "module": "sha256-pExZVVUOD1ofXoxXBIahTDt9xzEwHd1K0d/jaQkeiys=",
-   "pom": "sha256-Db7KVYv7FIGRaT6DfEx5q0lNLbIEN2v9S4rB4OAVmdA="
+  "org/jetbrains/compose/foundation#foundation-layout/1.9.1": {
+   "module": "sha256-5I4B2ii6BVQk8sorcbbU5Ez9k8Dx70iTqlvZH6A1lHE=",
+   "pom": "sha256-vN0xuwnu/6wZOkaTYYLs1Yeaqje4UMEactSPRY4SHZY="
   },
   "org/jetbrains/compose/foundation#foundation/1.10.2": {
    "module": "sha256-Smr5jULzXCALfuumMz1YBIrS/Y6tmWt6lPRe9Y99rZg=",
    "pom": "sha256-12Fnv8j9fjSfHMX3nIkDC39Q0rbQWIKhKTsTBKBvmtQ="
   },
-  "org/jetbrains/compose/foundation#foundation/1.12.0-beta01": {
-   "module": "sha256-rDHX0W1aWSsRZMlyFgWcEdIYrpcAMvrXb56Rs1cZ3pE=",
-   "pom": "sha256-qNVdTiO5tH5XLRC5LHVfnIXHpleKnYRlgJ2ev4YV6pw="
+  "org/jetbrains/compose/foundation#foundation/1.11.1": {
+   "module": "sha256-6/fS6fGq7hC1sUyJpTPIB/Di9YJl5mZlD3cq4eEM7JM=",
+   "pom": "sha256-M7AOmYx1WEw3v5OSfg45iXySV2LBNVoDl3T6+4Ly7dA="
   },
-  "org/jetbrains/compose/foundation#foundation/1.12.2": {
-   "jar": "sha256-AgX105OWfDejYKGEDptjC81hSfNzDOiDB4muYtBJ1Ok=",
-   "module": "sha256-VXl/RwS4QNo3HrtRa8sqi8mLsKfFvUsVsBNwvhv+8qY=",
-   "pom": "sha256-ExuTCn1LKHJyk21ZQCRXWzV81V9pIwqqSdxUjXGpLR4="
+  "org/jetbrains/compose/foundation#foundation/1.13.0-beta02": {
+   "jar": "sha256-VE6QXygoQhu7ZtEbZNROpQcpbMF2+DTz7KhDPST91tE=",
+   "module": "sha256-lUVh94CAMquq4FBnPhBEeumHNlATOXy9UbppGc4Lsb0=",
+   "pom": "sha256-ZlzrAL3byZeMvfKp4V2TZxjnZy4aGaciPyp/qNlCW24="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.2.0": {
+  "org/jetbrains/compose/hot-reload#hot-reload-agent/1.3.0-beta02": {
+   "jar": "sha256-FUIbXlqMXMeOjSRI+lEIjlAS6iDpY0EAStanSU2XQsc=",
+   "module": "sha256-jYuKjR42pTRIt8eb7WEQ5qAuVJfBAl2lJrNX8Siv61k=",
+   "pom": "sha256-Ik+qwd4otVOls08G5Iq8j3dEjWYMGMjBm2dy9iXqr38="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-analysis/1.3.0-beta02": {
+   "jar": "sha256-admnHiYwvIZ9bFomcgLw5kDmL2aSNMOifHaezg4Qovo=",
+   "module": "sha256-rgEsG0d3tRfXg2fwbLfI6y7gmaFItK70eKT0x7MOJ/8=",
+   "pom": "sha256-r/5SHWBu3qKb451QzGRaKtdsf6fEB7ktgSzGhsuFFGE="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.3.0-beta02": {
    "jar": "sha256-9QbjmAxn+HbJUUvgIJW8rTvv969P3tu/WXlD2G3wcPM=",
-   "module": "sha256-6sJ2wzw36l8ryd3C3bzTHxSpT9QzM9W9CwoaNhbaHIQ=",
-   "pom": "sha256-/PfOyVwOTkFo5tDemdIcAGlrPeo6guQYstJ2qaIPJhU="
+   "module": "sha256-lEW9NIFks8ZbJNOQ2TinUdmI+bjEzISt3zzsg7O+vgI=",
+   "pom": "sha256-iYxCXlOByrG41AyMNjFX4W5kDonnbG1pfexh+Z9S1Yk="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-annotations/1.2.0": {
+  "org/jetbrains/compose/hot-reload#hot-reload-annotations/1.3.0-beta02": {
    "jar": "sha256-pegeEYe6ut0xH5a8FJtMNqK013MTrA5+kTybmRR3wOk=",
-   "module": "sha256-LUoAHzWEnstTT5x9cqtMn3Onli6rs1f/cu2BHuo4Ml0=",
-   "pom": "sha256-5ABj8Go0vxpxFo9q0Ge+Zp4Ctls96xkXyKB9m/s5lzA="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-core/1.2.0": {
-   "jar": "sha256-6EhM7WBD8HZK5FohzdMu6TPGtCF9jtO8Rp5QXzpJvmY=",
-   "module": "sha256-JfmU/zdung5SuZ453BFybIFpB+H/sj0fw06GbibJLxk=",
-   "pom": "sha256-d5QCtwAArpDEP5KUWRjxkFD4Arg+JdPmohSqY3lNIbU="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-devtools-api/1.2.0": {
-   "jar": "sha256-SQUmsczjRIpyz5N+jRxWamZn5RQKIdBTgFQP0U7heYM=",
-   "module": "sha256-71E906rmOcKiShpXMHPT+wjztmo7V3tFRQYfy5CMgw4=",
-   "pom": "sha256-fiELxVbDR7dDSxB2yZ+hLnLrzMWcMx8QW9aDBeThn+w="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.2.0": {
-   "jar": "sha256-uVVQAfLcOguleam0zSBD4eQPR0r9tZj1QrU4x0vibyM=",
-   "module": "sha256-+6znweobGoMG9gzn/CazY/pOaJlWUPWkmGe6v76K5C8=",
-   "pom": "sha256-aeFs/NHgVN74Y0M4ySomi56z/bDjau2V3celF9UmQ/o="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-mcp/1.2.0": {
-   "jar": "sha256-Mn5fZ1DuYY0TPV2Uj4Ik/g8ndlvmnaEy1EhAvAlcuQE=",
-   "module": "sha256-4mVvZEhRQ0foW8u8dAwYEK5rQ57tDmFQhBdbPVBsoJg=",
-   "pom": "sha256-BtoASnaBMf9OGd7i/hmTxgE5qZoiP0ZUi8B0vMCiAG8="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-orchestration/1.2.0": {
-   "jar": "sha256-yOZtSk3a1ZdAj5MzyaMXyxGW8FH0SN46q8ykaCnIvtM=",
-   "module": "sha256-8gQ2e9dpVVrR5Sx6PmM8u3j0CTnN8v3cwZlGbopkmlg=",
-   "pom": "sha256-Om6GL2CmAfucgwxnpYNJ1b90C/vUrjl9NyHI/56La1I="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api-jvm/1.2.0": {
+   "module": "sha256-Ag55/EKte6o+1iMXyvabc1ckbINXT9y02/PUpiAnje4=",
+   "pom": "sha256-I3MOn1XHpw3T9gkytzEmTr5O+jGrWfxO4qVzYDBjsaw="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-core/1.3.0-beta02": {
+   "jar": "sha256-IGPbpAWCobZsj2tbOmS3QPllzYjx/RgNzYB/Nc1aJ8E=",
+   "module": "sha256-agxsrhqvGIwzfK4z/8I18lEW7nmkPBpGy0onAqAAGMc=",
+   "pom": "sha256-4cAesoHVUbiXAslehn3wAWEn91Vum8XsAzBeHLwyrfU="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-devtools-api/1.3.0-beta02": {
+   "jar": "sha256-8VTtSAeU9Ytd0JggCeza0TwPRVzpjQUQyik7FYWcMc0=",
+   "module": "sha256-33RvDp/JrIq1ha45/BXJDjQdBSpOondgFihO580TJko=",
+   "pom": "sha256-DonIp6WXnk2rPFt/TjVwetf+hM+C7qJTeRK7t5guhdQ="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-devtools/1.3.0-beta02": {
+   "jar": "sha256-7UrhSzO4P2/Iks4MMIseCsoHQTtHwuwr6YNTjkJY8X0=",
+   "module": "sha256-JzJ2Dgjd0ZGY5fThusEA900jZBFYVpO5MEY/NbUMxlI=",
+   "pom": "sha256-qy7CEwNCQRpe7NceKmqH1PyNcbDIq+HyoSrNjwJ3X5Y="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.3.0-beta02": {
+   "jar": "sha256-wfYAM1PSw+nDCy+mvfOWdlfGeM4A7osaKL0Eoox/Rio=",
+   "module": "sha256-e4enmPrnoqc9oZu2TXOkGdfs4t3cfacBo/UReOATLq4=",
+   "pom": "sha256-bZR2IlmiNo5Hzi6fP/xXTHO6yXDwdnQMH7aOXOAtVcc="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-mcp/1.3.0-beta02": {
+   "jar": "sha256-M7/WCyRkbMVV3YrRJi48Vg505jbchZtWFQKDDsLde9w=",
+   "module": "sha256-CZPyEr2zD+YY5WjU4r38+uPL3Lxvt4jXkVKIFlBBuvc=",
+   "pom": "sha256-pg85CKLYXIGvZONC7MKHrY615yAbtLEC2wgnEyyIy6k="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-orchestration/1.3.0-beta02": {
+   "jar": "sha256-seGKW4pYbCcEFFZfJnXd5G9AnZUkB4PI/SUZ8KlZ/P4=",
+   "module": "sha256-9c1r0Cr/MdcYs6S+6w9VmsMBsBx4QOltgny42U2Gks4=",
+   "pom": "sha256-vxs3eKx7gtUt2TA5zOaXZkW+K4/sDidlyfWQ9HTSNAs="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api-jvm/1.3.0-beta02": {
    "jar": "sha256-VZULFPN7q8+qofWwGuOnuSICaK5Qdz3C6yYGp5NFx8g=",
-   "module": "sha256-TW2/LEowtnxpSByeCqZ9uH+Rs3P03SuSGOfKVyZBqjk=",
-   "pom": "sha256-NE43XfoZK00COp3gB/+b3zx6ZjD6MNSCElmRb9NjDD4="
+   "module": "sha256-8Q5gVv6pntXFbWuJPgTva28u4DpvzMACB8WsSWabRxA=",
+   "pom": "sha256-FDkKRJzIrtpT00d9uhSc510R3p3AwB5I1o1ZYqlVE5w="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api/1.2.0": {
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-api/1.3.0-beta02": {
    "jar": "sha256-EbyT08rBkVwpgax6pBAFkrW9DqAD26CxRHh7ykirStY=",
-   "module": "sha256-MRRA+i1+dGIXzNkBzEmvjJpi2AptjIDv4S4Ia+iXeWs=",
-   "pom": "sha256-u3tY5TCAOzadUFZLkUYl4Nd2r5rdeMcaq3THLTmeK0c="
+   "module": "sha256-JytVGJCGebi5wBiHHal4fWTi7m7RAwzrjyklfwbCeLE=",
+   "pom": "sha256-vLdZAhPfn3+1WLwj1fnYQJw0CMI2ry/NomPu2JUdB4I="
   },
-  "org/jetbrains/compose/hot-reload#hot-reload-runtime-jvm/1.2.0": {
-   "jar": "sha256-cNtM0mJe/MisFe9bcV3MokvXH9hi0hvyS7EqJC3K6vY=",
-   "module": "sha256-nmudX05fD2FLZCe/DCxhPHGFB5iFCTfF3cHntsEzhT4=",
-   "pom": "sha256-f9znrEgz78W88ZBXQFJwlaFf3PPPOQ0MsFaBrMDd5sc="
+  "org/jetbrains/compose/hot-reload#hot-reload-runtime-jvm/1.3.0-beta02": {
+   "jar": "sha256-1s5ciR/G+UhuaTvxXmUALwZihL7dtf21zwxiftKpZVs=",
+   "module": "sha256-c1EeH/FSmyT6l3STZq2qPzacitRpgrc5Vrh/chxjt7k=",
+   "pom": "sha256-4V7QRglgLF5JRfInuj82bkTsTUztHKXT9wrlMMbtE14="
   },
-  "org/jetbrains/compose/material#material-desktop/1.12.2": {
-   "jar": "sha256-DB3Tl7RafNgwI03fMNJTtYYlnnJqXNgWzKLnkRmkf6I=",
-   "module": "sha256-ryLZCjrGO3kF9oTKKpLnp+tebUwtA0d9OWIagW1cfA4=",
-   "pom": "sha256-CPWwgD9QMM5lCYBYNcDjTse7XN42T6rmNHQm5NREmlg="
+  "org/jetbrains/compose/material#material-desktop/1.11.1": {
+   "jar": "sha256-/NiBITYov1Cx4niSXbiS9VLCO9Y7x+25m5aHkMngl/g=",
+   "module": "sha256-eP9qdfrxc7Vef3T7jy78/lUf/yqcARZd4d7jXtkuPNw=",
+   "pom": "sha256-FHmRJK0j4aKzEb8bcDUhns561uU2w89JMnwMmc11fYk="
+  },
+  "org/jetbrains/compose/material#material-desktop/1.13.0-beta02": {
+   "jar": "sha256-K3oRhdxDwJwlQ4xjYgGr/Ug93Urhz/bsgcUcFI9R98A=",
+   "module": "sha256-awfr6dYSNgcBb2px8QvfiSQ8fRDEAzMBXY/+cNZ/wKY=",
+   "pom": "sha256-eokDRT0no1CTbEfV+GpBtTsQ44VQwF3s1lIlzxNFjA4="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.5.12": {
    "jar": "sha256-7jqTNDei3XlJ4NnFcTh8wpdtYaen9ZhJDblUVu2P8B8=",
    "module": "sha256-kYI3T4zW8l2ufPH9WWH0gAfJ+85dnOvo1mGosZ6TBB4=",
    "pom": "sha256-WyRVrqT13SrJjAHgtWpd6x8VMborM9wDgPsedQgT6RQ="
   },
+  "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
+   "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
+   "module": "sha256-e0EAWgTkVmrpU/c4diAmlt7sVBJ+ATzce8P7c0ZwNOM=",
+   "pom": "sha256-KPX/59+P3dmEwytjUP1xGPxkcPinV2ocaS8zZq72QKY="
+  },
   "org/jetbrains/compose/material#material-icons-core/1.5.12": {
    "jar": "sha256-sddTBP83QvWcWmUudIRKZv7zYWmwIgXeOkb8qARZG6g=",
    "module": "sha256-Wq4w90BYBhKzBM6uXKPbPbjPuluin8kouBwtBek9mRI=",
    "pom": "sha256-BkwQeC12ZYVL955idKrelmMbulsw1ZjWbNgpbotsN84="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.12.0-beta01": {
-   "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
-   "module": "sha256-ihekSQIUm1I1ZRbxt4Ve+bmRtS5KsZJCdmxvJpgLxtg=",
-   "pom": "sha256-moAEr4TjtQbC0bnnqPOeounvYlwKWAzOpDWrgVmZm1E="
+  "org/jetbrains/compose/material#material-icons-core/1.7.3": {
+   "module": "sha256-bzMObQpiopITWjDBxT6lGWrXrrBIZ5r2Hk/JKmYukHY=",
+   "pom": "sha256-wDviSkFlDR3YN/+tAA7Mf8y+y2EAoOj0gDmEcMQqhGo="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.12.2": {
-   "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
-   "module": "sha256-lRCn3Nv6jDdNLkauWzahu6ZQcw79lpNeYHLRQ0rwYgs=",
-   "pom": "sha256-6gIi6CaY0M91ic6E8Yxh8WllnANlnKeWVbA2w9Df7eg="
+  "org/jetbrains/compose/material#material-ripple-desktop/1.11.1": {
+   "jar": "sha256-4k7Qp0BDhQjMg+s8sH3FXYOwouJfIz9I/8KgeCpy4Ac=",
+   "module": "sha256-VIlnE1bPlsJY+xLEmuYL33TtHYW3CxLpv+1ASkVLKhA=",
+   "pom": "sha256-9B1CZZeqEaa2HiYVkhzylupzSobj1mQnKTuAGzWMOZs="
+  },
+  "org/jetbrains/compose/material#material-ripple-desktop/1.13.0-beta02": {
+   "jar": "sha256-OR3c0OjEkcvtprzgBCOpZYOBjN498PmIQFwDfFW4SnQ=",
+   "module": "sha256-mU/KtJW7N536NPWXTs4C6JBy3rWVnaMB4fqfgxYta3E=",
+   "pom": "sha256-CTrGSvydUow5oIKFPNhM+4O1DEZ6lX6qeUOEPRcOoo0="
   },
   "org/jetbrains/compose/material#material-ripple-desktop/1.5.12": {
    "jar": "sha256-alADYML/sY6CmLKPuRJwoFyyQ8X1CUf1dOZc+Nk9Jok=",
    "module": "sha256-8hvvfxINj2loiao1E3FnKQyCqNBuXCV6eceraF+psC0=",
    "pom": "sha256-bkX6I3O5CYthyvxjX0nLakcoMsU2aCSmvABM9EERN7M="
   },
-  "org/jetbrains/compose/material#material-ripple/1.12.0-beta01": {
-   "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
-   "module": "sha256-GgBmeKLPSpdGfXommv8BGbGuLnMnYhOcPTRb8v4p5Fo=",
-   "pom": "sha256-kVWgu/MfSK5IRDowYVYEWdIyrjOhBM1XJTWCvHI2gpM="
+  "org/jetbrains/compose/material#material-ripple-desktop/1.9.1": {
+   "module": "sha256-BlaiK1iKg5uADqwoWqPrTQNd89VSIccGxdNfpil+bYk=",
+   "pom": "sha256-T5wpVlxWK/sQxbeoEGzHkuJZp2z3iJnemi71R4cADBM="
+  },
+  "org/jetbrains/compose/material#material-ripple/1.11.1": {
+   "module": "sha256-4cXp8ji+k3PPrs17nYPvvpU/zFzheZYrr6PyIAWJIlg=",
+   "pom": "sha256-8S2WkwTwAJJVQoC6ah+0rpuZ9LAa5FjpI12aIEXXrJc="
   },
-  "org/jetbrains/compose/material#material-ripple/1.12.2": {
-   "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
-   "module": "sha256-eUYT8czdaWyUBj3GJ2ZvPHyaL/zoI0lYsrr5+SINRPY=",
-   "pom": "sha256-Wlvm/VfflUla9NpUgVLUGt3e0ygwWMSeTCMS73BM0O8="
+  "org/jetbrains/compose/material#material-ripple/1.13.0-beta02": {
+   "jar": "sha256-biWeD1DgiJpYnxIHrl/a8cY2x5Faj5dMRIOQLLz/mPU=",
+   "module": "sha256-8Hfu/lcOBaRb3nfWSfOSq6d9bG6Dkhfkd9/i/lThOX4=",
+   "pom": "sha256-U/xblIj4bVg1FFnbxYWUDuui1YnZ3SNKvbaNaxmIuKI="
   },
   "org/jetbrains/compose/material#material-ripple/1.5.12": {
    "jar": "sha256-Y5HHORvwp+3X+QTKYiejB1F8csO7/KkuAANJ3RQhgQ8=",
    "module": "sha256-tlOm3j7g82ISgi0YtWTQ64tKb/bTh46FsOaxYTOoBUE=",
    "pom": "sha256-p9j9rHGRd39PxygiOT7GNytZstNv3WOf+8lAFtWnDaw="
   },
-  "org/jetbrains/compose/material#material/1.12.2": {
-   "jar": "sha256-3PFkEq/mObT6V9adUaX8I4P5IyJz6DYcwHl/e9MDKEo=",
-   "module": "sha256-Ko9eFrH23cWKk1yV3EYcMMNCxLbELvUj4ghxYm10q/Q=",
-   "pom": "sha256-VC2aqYdwPB/v0Q+Q5VQAIDgGSBtRBQpdRZBt0P2YRA0="
+  "org/jetbrains/compose/material#material-ripple/1.9.1": {
+   "module": "sha256-iY2+mg5iyco5GzdewaJ7SZZXQ7dKBq2F9ucQoLu0o9o=",
+   "pom": "sha256-9S84Kui5GL5SNnYUELp9jdEuC2rJkjB5fFOyQLoaMeg="
+  },
+  "org/jetbrains/compose/material#material/1.11.1": {
+   "module": "sha256-zRVOaYXpFUjuCLjIQBdJk3lFDotRHstXL1n4rMJASeQ=",
+   "pom": "sha256-L9p0J+ElR+kEUII0E6WGjo3SMSvmROY6pjPtojWn8WI="
   },
-  "org/jetbrains/compose/material3#material3-desktop/1.12.0-alpha03": {
-   "jar": "sha256-J6yA2hw/ZbZzEb+uV9efEwt9TQrI4cW+HKfOiwS30Nc=",
-   "module": "sha256-7q4s/MTUkl4QFTlegRmRKnZJEDoclR7vBdrzg0/XqO8=",
-   "pom": "sha256-l9MukN0VvyufyQXn1T7A9gymdSnEYKx6ICs4e4ORrwo="
+  "org/jetbrains/compose/material#material/1.13.0-beta02": {
+   "jar": "sha256-y7nqDmry/e5bomNRVyz1DsZSfm+ceP1JOgq2s2R1Zmw=",
+   "module": "sha256-Mc/7C/wWeMNYXgbz65obKejd3tPC+2nuSDN93FIy2IA=",
+   "pom": "sha256-mGOdK7RpnlP8zg7Eg90yBNWgLZXdPSAJSp/0tL8INIc="
+  },
+  "org/jetbrains/compose/material3#material3-desktop/1.13.0-beta02": {
+   "jar": "sha256-H1c8bfRGEJgkVKeN/uBzrfcA0jHPSNZNUmX7wOuJbaM=",
+   "module": "sha256-RekNdKRm6FMgahOtBr7G4sGX5/6rPd6FdORP74YAzhw=",
+   "pom": "sha256-0TQ1CqeRfzcLyGRDTsQtVfItaNNFyLe6+HdoiwKvrYw="
   },
   "org/jetbrains/compose/material3#material3-desktop/1.5.12": {
    "jar": "sha256-YT5NtlCh397WcQq1SzMWYdrcMjhM3lVkHCGrSJJGKn0=",
    "module": "sha256-u0BsZLQ4mdU418PRj89juxa/Y35fA6cCL+THpgKs6lA=",
    "pom": "sha256-qXsqB8rVaeQDXfE2lNsw9CV4KhgsCd6LtAwV0+rAS/M="
   },
-  "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.12.0-alpha03": {
-   "jar": "sha256-qEiEZbstZStHW4UYe7vQGRmoBl/FkoEgabR+L6HgUb0=",
-   "module": "sha256-H7bNE9j6zGA/kWvap3mraIl1Zv6QRbYSPFNFGtYvmIs=",
-   "pom": "sha256-LljwevbeG5NpOv871F53XdYL1+8SWQxCMCM52TUqeuM="
+  "org/jetbrains/compose/material3#material3-desktop/1.9.0": {
+   "jar": "sha256-ePB4ehxtIPmyRgo4f1Hs9VTiEdPIdLItZlMKVAOQuBE=",
+   "module": "sha256-8k6gvUIXSQX9Mq+I84qKTRXYBlQ8qxiyT/5mnxjnWY0=",
+   "pom": "sha256-2uS4gKerRfs4sPOijcOSbbWiOdGxfn6i5xY3+WMLtUw="
+  },
+  "org/jetbrains/compose/material3#material3-ripple-desktop/1.13.0-beta02": {
+   "jar": "sha256-zge+QZs/662RtInR2pKYIfCX/0jn6E1sn2kjYBRuPb0=",
+   "module": "sha256-JJmIe2V5eUK5uOyV/TnP7iNE3OhmspzM84GAgG1Xm+g=",
+   "pom": "sha256-IEuU7v+3JKzbpNn7yMqt84lKZGxALfDWaEyJK6IU6xs="
+  },
+  "org/jetbrains/compose/material3#material3-ripple/1.13.0-beta02": {
+   "jar": "sha256-nVh+ht/5uis+1IFqvS/gmTFYvLnqQ/8M72YGv4Fe5ys=",
+   "module": "sha256-7ZpUS7cfF4m9Qala4Kd73lZF7MDrX4DhffTgsbdxJbo=",
+   "pom": "sha256-Agp3oFrauV+r7L+vi5cafcZTURy9tXuXKQ9H37tDkU4="
+  },
+  "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.13.0-beta02": {
+   "jar": "sha256-CxXLmNCNh2xnMWvE+Ku3AwRm9rYxDYbWZ+ai/hThr2c=",
+   "module": "sha256-Qh7UbSZGB2VfpkLzm6MqCEdhED9GK0crfCaufNy3wIQ=",
+   "pom": "sha256-h8m+l2LSnRYh0EveiJb+fvy2G8xu1HtMyYnT7Z/7WBU="
   },
   "org/jetbrains/compose/material3#material3-window-size-class-desktop/1.9.0": {
    "module": "sha256-Dw2e+OGQcrcTxEoxFvKmjLni3v5CAi5YqgR6OE2iYtA=",
    "pom": "sha256-sEJTXJeaMudgRf54ZOBGslR8Wx01MbtVMG+vheYJGZc="
   },
-  "org/jetbrains/compose/material3#material3-window-size-class/1.12.0-alpha03": {
-   "jar": "sha256-sN9PQU5gPNBzS9v8TaT7sx6z12QPEgrYbBizaC5tmj0=",
-   "module": "sha256-0jRUM93JzwIY99XaOXnKhKiFe/dWroRKdcDQaKBu57k=",
-   "pom": "sha256-+OhR7KDGkLuOyt9luDpEwcGGcCjvhcJKCuSyCVtVEHM="
+  "org/jetbrains/compose/material3#material3-window-size-class/1.13.0-beta02": {
+   "jar": "sha256-rTeESZ8x2AYIDVHFJa21gfeXucX8qVhicwsj1xyHJV8=",
+   "module": "sha256-X6rFvFKjP96iH5OB5NCZJsNOgANtQgaVXKrACI/A2Hc=",
+   "pom": "sha256-iGXs14+tLTg9rYSXyrd3MNf6aUSWeynkFfyw0pMYs7I="
   },
   "org/jetbrains/compose/material3#material3-window-size-class/1.9.0": {
    "module": "sha256-sN1j2FHQRRRxildclAPMXz+A7qVfnIyX+I+7tlYeaQ8=",
    "pom": "sha256-gIhqZZEWv/fvkx96bNC3s3SmF9VAPBduA5JG9k536dE="
   },
-  "org/jetbrains/compose/material3#material3/1.12.0-alpha03": {
-   "jar": "sha256-GeB4VioaUIRiKt+UgmH5++0F9814PzrmPsn5oqaeLFg=",
-   "module": "sha256-BwRodclMc8XmOG+IQDKuPREGzK5pd7pP9v057jxjk6M=",
-   "pom": "sha256-5HSnSkAHWPFpduyUGLqG6pwBfJsXO55xaF2dWpj4HDA="
+  "org/jetbrains/compose/material3#material3/1.13.0-beta02": {
+   "jar": "sha256-J6fs+lop6/Hwj9W95BVDF+l/wLm2jBbi/xJtkokOBcs=",
+   "module": "sha256-hfdECkfUc72mRYrY1O5xIk5hUNZtm0v4Hwbou4ShwYo=",
+   "pom": "sha256-p8o3tIi50NSTNbymErUyRmLWPLeavyUj9TaooAwU5+U="
   },
   "org/jetbrains/compose/material3#material3/1.5.12": {
    "jar": "sha256-dVydwSBBwa0MVBZPRnhkSiHIAxdx2gZ+TttR2hezeYU=",
    "module": "sha256-L2PkS5fRmBI2ro1KqHW0Rjo9K2XhrojDDtBZHx/7xb8=",
    "pom": "sha256-PEZxQHcBk2pYlRUW1zLaZTKaVWajFiMSuwd+DQHVsac="
   },
+  "org/jetbrains/compose/material3#material3/1.9.0": {
+   "module": "sha256-+np0XfkXBZHZjzdzMDvPU4KTE6z7Q8csGqT4+5m6RaQ=",
+   "pom": "sha256-lyjwhwOCTgT6yPhOZuHn8obuQwiQ8yf/ix51Qx3fGto="
+  },
   "org/jetbrains/compose/material3/adaptive#adaptive-desktop/1.3.0": {
    "jar": "sha256-xxmMNnxLzyOSg5pxKlZZ65gDqObso8UWdwowxq1SWwg=",
    "module": "sha256-/JIlmI13XtOzaMPrFUMghb+2HQq54VI38STB3r3lMv4=",
@@ -2747,190 +3018,254 @@
    "module": "sha256-oaKNowIUkoW1jRVCJP1QXiop6FNh8/u91dWHgns7wS8=",
    "pom": "sha256-jZnPVbQT89n+PiMDcnTfkr02QqHc4YuMc4YmD6ZeC3w="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.12.0-beta01": {
-   "module": "sha256-VN/axM8YPGpjtg6jcT4RNnlGqcsET4QH+yHNdA8/7OM=",
-   "pom": "sha256-5uRZg/PpGIa2P1BLiM/VdiZdp6yzR/VyZ149sKVXGTY="
+  "org/jetbrains/compose/runtime#runtime-desktop/1.11.1": {
+   "jar": "sha256-vOssUG5CCZNL4BrA9FMysMEreIbuANw5DHu9+/WPQhc=",
+   "module": "sha256-IqGKlVggz4zIxmQPUf2+feRncV6suiXMU4aIPZQrzWo=",
+   "pom": "sha256-+B5PSD8GxVjXclg/KNig9bPrpZZw7phPluQOEf7lmOk="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.12.2": {
-   "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
-   "module": "sha256-A3rVk8FCgnsjQDVZ5+gd+T5IMhImmhUSI3eGpCdPCpI=",
-   "pom": "sha256-7nalr6tYt3Z8xkM08iM8q8OsZ2DMpSP7/ls1LPNOPzY="
+  "org/jetbrains/compose/runtime#runtime-desktop/1.13.0-beta02": {
+   "jar": "sha256-s05AUOPmC7EoUdcuyn6MNvFVes0YPedoHLrddPKJwfU=",
+   "module": "sha256-oUU+mqnkSfaUkdX3Qyjh3sjHQ2jGB6upY/Bbtg7eczg=",
+   "pom": "sha256-DtomMrjZN+4sX6MMpZFiA0otSCsS04ys/UfcuV5w4zU="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.10.0": {
-   "module": "sha256-4y7c2cx6vAe/yA/F67aDp5uA2NhdRcWJUM7FvL8EZyU=",
-   "pom": "sha256-7OTe747w7AS3p5VdQi8LOGFoId6ExWq+USc6xq3BcI8="
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.11.1": {
+   "jar": "sha256-dpbBXdI94BQNgVDxEV9Z0qIRMx47qiQ/QYR0R36Ylxw=",
+   "module": "sha256-nT3r1HAKUl7E4JspOOwX/mkw+AccE0/FTVqmiOkHB5Q=",
+   "pom": "sha256-90MTqloWvsPZAbjYKYHNKgci/dwqxqji5Psne/hTTOI="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.2": {
-   "jar": "sha256-2Blz3O0iPWrqe/n21OrShUlMZW6gA7WQcrq+/SVHDHs=",
-   "module": "sha256-wZbKiNvxGvjEjDb9SYn22CmaF8ENp/bkxY6BWhfe9GI=",
-   "pom": "sha256-N+P+/+9YcobMWPxlQEP1re29vsHGDM9cEY8p/WoDVgw="
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.13.0-beta02": {
+   "jar": "sha256-VYMNpnuyHKZ2ad63XaM3tetZcZj3/EwwldqgvOP6bDo=",
+   "module": "sha256-oSlvUItbkgny84J8K81NRFvF6MY6VXvrapSjbFbQ6b0=",
+   "pom": "sha256-+ELwQLO7eRvLPZXDJDCLcoIU9931dPLXrOWRUCdavGo="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.10.0": {
    "module": "sha256-arj+tNQ/o5qZMoaY5NFHk+iu6nCcWmYc4bDfYkkbY+E=",
    "pom": "sha256-2aoJbEhWOhPKXTFsdvVHhgtk95prjz87NbDTOhBsjGo="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.12.0-beta01": {
-   "module": "sha256-A+ogrbSZX1clbMnGiwmnXjpB3DAjBHexhJKQ+2otUac=",
-   "pom": "sha256-ERJhRxTk/r2QxLb7insKkStP93aA1by5gfSJWtvrk00="
+  "org/jetbrains/compose/runtime#runtime-saveable/1.11.1": {
+   "module": "sha256-cG31drzu1+6WQLpyHHWZwitc5Il23mW+vYXFaSfGtaU=",
+   "pom": "sha256-oE+rRUIsu/z5rnu8/DT4dIpbIev067rua1NAOQE5TnY="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.12.2": {
-   "jar": "sha256-33BvOcsMzqsbWAwywLh9hVIkdY36wtmN3WJD4rpiijY=",
-   "module": "sha256-jgKh+W3zNP9EiSoThFcfgXm9FhTLuLjlR6rWf1/ches=",
-   "pom": "sha256-vxRkBMUcS15aAVoKfpl8AMN928WNDpZCsv30WrVlvhc="
+  "org/jetbrains/compose/runtime#runtime-saveable/1.13.0-beta02": {
+   "jar": "sha256-AQHAWhGbOixJ2e9M4NDcMJBpPtE2DSK7gluKY7lDhgc=",
+   "module": "sha256-KVzDl+mI3ShbT4xNNTVzheON2vxhzGudmDS2KoX1Z9w=",
+   "pom": "sha256-uVgpd63WbpiO7PwcC38pqyszo8oD/2/3zJ2OBSL9mbE="
   },
   "org/jetbrains/compose/runtime#runtime/1.10.2": {
    "module": "sha256-YVvm9uNuWeiDhCSGqspbi1NTFq+r8ltTi3nlyy74is8=",
    "pom": "sha256-sF8oFym4GxiwX0jHBRlWKPPEDIV1XsbTkeJNXLbp8us="
   },
-  "org/jetbrains/compose/runtime#runtime/1.12.0-beta01": {
-   "module": "sha256-z9v1ZLTFXzLe4p+m+1v04zA+xdSwhcNoZ6Uz0l42ZEU=",
-   "pom": "sha256-BI/26pMhJhvIUkUVOMImkjkCXZSiZDZSoeUB0qyI624="
-  },
-  "org/jetbrains/compose/runtime#runtime/1.12.2": {
-   "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
-   "module": "sha256-BSKd6rf1vp+NGl/9K7UKJDKBQWMQZxq8fU3ylb5B+qo=",
-   "pom": "sha256-Wsd+esJVn9tHqEua15wY2MUttsEWOOcU3CYkLe/IJek="
-  },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.2": {
-   "jar": "sha256-C8AhrMxhbCqZr+DDnKHsKQgvp4p7mYaO0SLRYuq4KL0=",
-   "module": "sha256-iLQg8WaE+rLDN+TvOa/+MafTQ/EF0bpsdmpLOYc9bRo=",
-   "pom": "sha256-ziDmF9o6m18CRupMH6lLRwCXfOoE16Ux07dI+qpoMpg="
-  },
-  "org/jetbrains/compose/ui#ui-backhandler/1.12.0-beta01": {
-   "module": "sha256-rxf4q7HNblwauAh28AzAFRJSsJKY+DmUDHIQySkB0sA=",
-   "pom": "sha256-AqHIShqJBflEPUWloyalRv6QwOEVtgkLqeJwdyIhKig="
-  },
-  "org/jetbrains/compose/ui#ui-backhandler/1.12.2": {
-   "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
-   "module": "sha256-EsEJVcCSlan7bWLnX+hnC1YVvwKkP2CgBwje5yFmEI4=",
-   "pom": "sha256-U78eF9yQWrIPah4Nzpo4kCBiqswz7dAvTpK782vYMwQ="
-  },
-  "org/jetbrains/compose/ui#ui-desktop/1.12.0-beta01": {
-   "module": "sha256-Zy56ti3kJXNMKiWlv2lfPZv47mP0ymAarbXsaZtuXGM=",
-   "pom": "sha256-mEyG5WpR1xWTqvneamY014eXVGMCHQHL6NtifxOMUvw="
-  },
-  "org/jetbrains/compose/ui#ui-desktop/1.12.2": {
-   "jar": "sha256-6u5CgSyBzx8aklCIvX6EejQ97Lw8yxaC8A8gMSOlGhc=",
-   "module": "sha256-lgXzYa6rfstXuHhZC5PtZXszIWdSBlxsf9644l2ZXX0=",
-   "pom": "sha256-u264DEsY/mjOfmYpZOl5ujsG3JuSD5SUmSUMgVYdicA="
-  },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.0-beta01": {
-   "module": "sha256-KyLCtcbUa8viZZ4KAyfItoJwadXBzEbC7wvIkI1lyLg=",
-   "pom": "sha256-nXrRyo2h9zlBb5CPy176aNkCogMVPqlA7BZfMNabCfw="
-  },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.2": {
-   "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
-   "module": "sha256-ssR5/6jQfIogFpKLOiVHkIIe+3yEyd6XRhHCJdlhbD0=",
-   "pom": "sha256-+bXjbZXfiHywNzBLnB4f06oohiT2uDixZQQfw3u6/oI="
-  },
-  "org/jetbrains/compose/ui#ui-geometry/1.12.0-beta01": {
-   "module": "sha256-aTXNXPQDzd0zdQbAc+CIvlmoAgyXRecCXwiN7YqNmfA=",
-   "pom": "sha256-CRxaM9qCv3xmJnA+RKGDBw9hwbn5WhRU3zFPdGJFQNs="
-  },
-  "org/jetbrains/compose/ui#ui-geometry/1.12.2": {
-   "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
-   "module": "sha256-Jy70iCU+MaLWO852rRc1CyPlcvuZaE5Q3/pOcQulOS8=",
-   "pom": "sha256-IxTTrKE+WaGTa9YRgQ4Zpn0UDgpEtg5aK0HZUOgOcys="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.0-beta01": {
-   "module": "sha256-X7WbjlbhiJH0MYHHeeZObtRof0pbIXwJt5LmH9SmKKs=",
-   "pom": "sha256-Ulu9afB4WGYIHCTpptUloTAYTXo0j94Z8peO3jjVg+M="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.2": {
-   "jar": "sha256-kv3ddgnXeoA/cIOxt91aZRy6EL4nwQU2Gl0LOJSTIIU=",
-   "module": "sha256-bnlCO+176c5W2S2LQTuP8Pqf9c9bEHEWTfWoUmOQGw4=",
-   "pom": "sha256-yXhIzIQQpulJSc9yiXfkT7z3DQ7/z9NVt06EzURa3xE="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.12.0-beta01": {
-   "module": "sha256-D79TptfH8DerHxyf1eJqCuQoIQlzo+yCpglnxhqnP2o=",
-   "pom": "sha256-FwSF9Frqv3isLsnWS45+7vAmJcwMUNeU0hr8aAl7qZQ="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.12.2": {
-   "jar": "sha256-FoB7K4GsCh0o8MgrbA2rHOWc5AOpeqfSbJznvVI6Jwo=",
-   "module": "sha256-VHKFUfkdvmU0RpJbEfrcfuO5mMeiZtUivA8hBa0TMoQ=",
-   "pom": "sha256-gPck/GktydhedHAn6W4QMFM60cd29o1A35y58snh9ZU="
-  },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.12.0-beta01": {
-   "module": "sha256-Z3KdxoPm+WnVRZsXujSp4mIXuJEGGHWNGAEhUv/vH0k=",
-   "pom": "sha256-uz6Vwfiy8QVK7ZbYb1DyVFwd2h+fbCCMbc62fIgZR6w="
-  },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.12.2": {
-   "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
-   "module": "sha256-kx7Y9SoLnKTe89fwiBFaLJ5KZRgNkFc4GR85cfXWWHg=",
-   "pom": "sha256-SSnPn11U3OVONf2ntcnEcYW9qpdyd3f+/y0aD+JAh7w="
-  },
-  "org/jetbrains/compose/ui#ui-text/1.12.0-beta01": {
-   "module": "sha256-Q4UDw04lOzclHdBtiPABn0l7OHxIVNqIEdAbSqZM+W0=",
-   "pom": "sha256-QFcPHSyBei3VaRzFAh4ai/1Zcd26dcI5/fUhdECtbXk="
-  },
-  "org/jetbrains/compose/ui#ui-text/1.12.2": {
-   "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
-   "module": "sha256-vsGt1GKGJBeg3IOvLWyaSUBVRiV6enEvZgYss9mdtLI=",
-   "pom": "sha256-MzIRvGv0BoH6IxsnaJcwW0F7eaJUX1cAHuVbgEJQD7Q="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.2": {
-   "jar": "sha256-GfUAW6on378/Q1/u1E37qck4ujhqxnU9AKZ6JwzXIjE=",
-   "module": "sha256-H+cO3tJiuYL5wbWpnn7+TtMpY7ahgfBNgcWQf7fR7Os=",
-   "pom": "sha256-bkmveFfr8xpBXY4w5iS99i7msZTVWCVwO2JnjDC9jNE="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.2": {
-   "jar": "sha256-2aTqcrJIW80TSYOl/AtcoQ9sj0u3pC+dVWxoMlS/Egk=",
-   "module": "sha256-VF1SM6D5uK87Oog2/8Dgk2wltTqapTbc3fsf3Wht634=",
-   "pom": "sha256-tZJ/00a0qJj3uBEVFQCEUNYHFsGV5dOOEaLBrTFps1E="
-  },
-  "org/jetbrains/compose/ui#ui-uikit/1.12.0-beta01": {
-   "module": "sha256-Yzvk3sc5gf+RuIcTf8f6my6IOgubH5VQs1lgqOlcyyw=",
-   "pom": "sha256-b1cPK7lGljKfZkr6hd8O9tswEkI9aqlop81IiMSnY48="
-  },
-  "org/jetbrains/compose/ui#ui-uikit/1.12.2": {
+  "org/jetbrains/compose/runtime#runtime/1.11.1": {
+   "module": "sha256-K16b4y2ouXH+yhrdU/OfXGb/rKuBCzFfXmJzPe2wEF4=",
+   "pom": "sha256-ZiHJEdYlb9Em5YpDnSjnIWnD+XYJ2CGOeUbirgCf+Us="
+  },
+  "org/jetbrains/compose/runtime#runtime/1.13.0-beta02": {
+   "jar": "sha256-3oSmrBw/JYMX8nMNmlZ98BpGlqavyBCZzgUfBZpaars=",
+   "module": "sha256-ZjF6u+AO4pQWHPZLa4tIC/T6bIZvEGpzBhdA/l6Ew6U=",
+   "pom": "sha256-HdM8AEqq8RdZUiIiabalrcqw1jwSpo6H63rAH2iK4LY="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.11.1": {
+   "jar": "sha256-AH+5qD+kBbi/4d2+/vPdkp3qK+QpU+ZRDORvhf9jXjA=",
+   "module": "sha256-0QGxD3yuXegOFJdTyNg7lRaSLm79BCJaM5wJvdrEVGk=",
+   "pom": "sha256-KopUqbkj11gjfd/ZXm57NxJ2gIYDJOWN0gjlqGGH+5Q="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.13.0-beta02": {
+   "jar": "sha256-oZ9aSV9j27lQYhOxfYKf9mjqJuFmh7nZnRsNanc1G1U=",
+   "module": "sha256-qqYfxJKHtLBhXE1vhGg+ffBEdpWLPfsR1VFHniHLG3A=",
+   "pom": "sha256-CzDGdSZ8h2zZLo9PM+RLVuqcWC3l8dlIEFPdOjB9/mI="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.9.1": {
+   "module": "sha256-B/5T7nWjaQIwmn4TUcls5lDMyFJ0D28QMgevNPR9QV8=",
+   "pom": "sha256-dtph5+enc3L6viH+i6yj5QrxHNzOsoLPjKXSkHQ0m7c="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler/1.11.1": {
+   "module": "sha256-TDymAUhUKkHYT5IkioExCUqgXOad7SLB4KkL5kIbGt4=",
+   "pom": "sha256-ro3VqyhA7HVN3PsFy4H4erLHf/NkFkA+7MWWr1PwDXQ="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler/1.13.0-beta02": {
+   "jar": "sha256-zZlrzbjBfIAV6y0GHHQhYAsq+4VDVfL6Rg5QoKhA0OA=",
+   "module": "sha256-Stu+l++qxbcRfYH0l0ooZ6/C07MpgQ+LpmNCP89bvFE=",
+   "pom": "sha256-A/uFO5M8t5qkdrYdWP/dyr2yUx147dPRoCZv8pglxfA="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler/1.9.1": {
+   "module": "sha256-Md+hhs1xs1XLG+eGB//VJW3Mg8/xFaJg6k1pdJIJJYI=",
+   "pom": "sha256-jKkBhNsSyAgoKenTNle2BzBOI6o2nTbfy7sQjib+DuI="
+  },
+  "org/jetbrains/compose/ui#ui-desktop/1.11.1": {
+   "jar": "sha256-RC1KLw2VBURTtoGRME3KmVJn5y/Ny7wKY5l7/03N+Uk=",
+   "module": "sha256-J26MT45zVFyDgdA1SQcvu7hsO5j0fzqS5N3mO3hwGt4=",
+   "pom": "sha256-OBBx4nN56euSbGNATHbtIm+4+CEQ+PJkMANFYkzQwtQ="
+  },
+  "org/jetbrains/compose/ui#ui-desktop/1.13.0-beta02": {
+   "jar": "sha256-HEO3Sq82ut7ZLh6lMMRL/3WcIgO1KRvwCL+UDGKSAyA=",
+   "module": "sha256-NvSvort7TT1qOXj0E6wDRiBU5Kltf+mpXFv6Kt+AUJg=",
+   "pom": "sha256-pNlAk1ZWJK/7fqv1TeHIAuWrv0GNhdgyBDozPN2hdYY="
+  },
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.11.1": {
+   "jar": "sha256-rW1VV1cnCKzuvxqmJsWQDo/OYfBAptXZcbGtylhpq4w=",
+   "module": "sha256-nkZ3Rd+KER895SD6pftnlFFEdTCrmbak58QnyEww0ig=",
+   "pom": "sha256-4TnWipls4mpydKoJrfPl9yGtjse0gnVzz7N6Bn8rMAs="
+  },
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.13.0-beta02": {
+   "jar": "sha256-Lo+r1JZgynKDVnm2InzDJXyyzLTTphHhdJzgDto5krs=",
+   "module": "sha256-TEBLuDiwyxhql47xrun3HW14wjRCsJKrahO7zYPbceA=",
+   "pom": "sha256-fTmT2FLnw9SlO+2r+pudy347Ts1qIkK10mTKJR9On6E="
+  },
+  "org/jetbrains/compose/ui#ui-geometry/1.11.1": {
+   "module": "sha256-8frXRcmYYY5Tgm+iSVfYjhwKFueCs/ctNxYAA78MerQ=",
+   "pom": "sha256-uhc2rmi4+mQZMdUpkwXoPRCpzn0cZOWIbUyfou+AJEU="
+  },
+  "org/jetbrains/compose/ui#ui-geometry/1.13.0-beta02": {
+   "jar": "sha256-4F9wjhpYkCgWE7StP0ZmLbxstOdzm0evi8IfXqK/3sA=",
+   "module": "sha256-xLTWGvjSVub9F5TmzvzOHShw23Hmb6DFWfLUfGnwjOM=",
+   "pom": "sha256-q1o1e6r9jS3HyJ+XdWniXHp8R1uVqlKjtnw6UBL+HnU="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.11.1": {
+   "jar": "sha256-x9diDHjw5kBS8fKN9UqWmzbPSRjnlltWaHWFVWk0blk=",
+   "module": "sha256-eMKnTI0R9NfIxAE9ksmqkhML4wYloE7VvyK7UkziRcM=",
+   "pom": "sha256-sbg9CWCygnJssIXQPwsmx2CvmcQ1mgeuiIqmAOwZ+8U="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.13.0-beta02": {
+   "jar": "sha256-8Hc18EB/8cMgsMRwuGpk9zZ7Ptw8G2nk7aXlMTQQK9M=",
+   "module": "sha256-Tl1ckYB/B+l1Ay5qtQith0offWDtvCDlJAeCe9jNdSU=",
+   "pom": "sha256-9hnwD4oA4qrJo61dsZJ9n/F0RWyFJPxEmlqkcSJfRKg="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.9.1": {
+   "module": "sha256-tpQ8gMILb9kA87BdGA9sM57hr/lwzCwkBynffqLVrcM=",
+   "pom": "sha256-viVG3yJSbHlBYGA8xjebffDlMd4Hf4UQNB4AT90WkS8="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.11.1": {
+   "module": "sha256-26V/jt8uDPbelpKYFQXGi+Tnj+7yhS7c2s/JFfs68Sc=",
+   "pom": "sha256-d6XkNSQTllS293GgVBAofQEc7sjnq3roZCcE/Up5L2o="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.13.0-beta02": {
+   "jar": "sha256-5toGO+SQenMW1QDxDHX6Krzurr9C9dFU6W+SyHxJGew=",
+   "module": "sha256-mIBtSjcCjPn0Q5Ag0IprAPC8o/OhSN9Y0ScQGGtwMaQ=",
+   "pom": "sha256-FWJ9JEA+fJ98bl5D01H2zGYVgjmo4XISjM16N/jmPDY="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.9.1": {
+   "module": "sha256-ttJkrI5cSN1PbxPZ/YGQeA8aOG5KEL2Qw7sFVlLUdAE=",
+   "pom": "sha256-Fg1bjrRrnNaYMU32OM+sNDC5aC3fm1RAG3kWxjd7z6c="
+  },
+  "org/jetbrains/compose/ui#ui-skiko-desktop/1.13.0-beta02": {
+   "jar": "sha256-JOD9xARd4negvtqrbuG6xlfaBkYUffIhxqn84OpYkqk=",
+   "module": "sha256-VKbGgdrOSqknVqR16k9+YyjgoqMSOIYhaG1vV9P7xi0=",
+   "pom": "sha256-uzlIex0CFdDFKTG7Uz2KpWHztgdQ3tAUsmD3ynIq3+I="
+  },
+  "org/jetbrains/compose/ui#ui-skiko/1.13.0-beta02": {
+   "jar": "sha256-mV0E5SIdEbMt6tjPaZvNvgpSYBahtFZQzPyp0G5Psqo=",
+   "module": "sha256-A3BREOKQVjwZY58ecn1NRag+z4pYtS3X26mePkEYy4c=",
+   "pom": "sha256-3ny4Jkf+ifZa2NoTGqYd02Cw8PWzDx5ezXx6wNfXW70="
+  },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.11.1": {
+   "jar": "sha256-wajOseh1xvG7LmfsqHePwEAn3WGPMaafiGNoy9017uw=",
+   "module": "sha256-9scak1ko0uAWzsZveE52qtzUKhnXaKyBrXpFUXSgt1I=",
+   "pom": "sha256-hcEWmHvTA0hEYx1kLTP9goNcuZqc7J2bZ94s4wNDQNE="
+  },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.13.0-beta02": {
+   "jar": "sha256-Y/qNv/tjX6QyNqBuFjV/aY3sToviumCj4xbc5rSoLb8=",
+   "module": "sha256-abTBEarh4YcZ8c4cyAAAQavwEcG9iCJ5TJpp27NEkAw=",
+   "pom": "sha256-dLNx27DCigWW3dnYlQHd3398Tyo+i6hriNNQFgj0mqA="
+  },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.9.1": {
+   "module": "sha256-g3cBvn0yU8FDn4EYNZMj5dH1oR/2oaIXoERAfl7arxM=",
+   "pom": "sha256-9nwTgtZYwqjMJ3HfGLWRZr5YUZXF2maEnRMMP/rEL1E="
+  },
+  "org/jetbrains/compose/ui#ui-text/1.11.1": {
+   "module": "sha256-YymeOu/iaYtpeI/e/NDyz6C41ybk/Uxw0119qvexek0=",
+   "pom": "sha256-LoyJ7XELS9uTjWgqHFaY+ubFVMleMoRCAchw1mAEpNQ="
+  },
+  "org/jetbrains/compose/ui#ui-text/1.13.0-beta02": {
+   "jar": "sha256-S8HpUbuRKu92cSWCFk3g9qM/yML8z3yzL/SCSplNeZI=",
+   "module": "sha256-L5TMbuBicxsXRxgOrzLa7rwYs+kDyxk11FnpqKoOnbc=",
+   "pom": "sha256-Z3r0AW2G21z8D0+Uct8pFPj7+ebQCZp+uNwG7FUD5+Q="
+  },
+  "org/jetbrains/compose/ui#ui-text/1.9.1": {
+   "module": "sha256-lEvw4Xg0uVarRga3jgXG90MxqSVAcnYJ0Qq1cjd6F9k=",
+   "pom": "sha256-jEFrj59tZfdBvaLWzwySOJjfJyA99Q2alHSiLNDhQig="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.11.1": {
+   "jar": "sha256-YNOpE+VQpAdiSNYhBc0Ki1xsgHzwnF3nLLr0KI3FKpA=",
+   "module": "sha256-EtH9xNyF1SIYoD3GzD4QHchll8+PW9APQvBYmUqHVXE=",
+   "pom": "sha256-tTgw2EyCDGaI3pFSDEL2l3dQ00gqJKLfOQWS86F3/9A="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.13.0-beta02": {
+   "jar": "sha256-jwGsS+MBqY21xKI5mAHNoPcZyjRNtvM8ZZK+ogGSxU0=",
+   "module": "sha256-Eij6qDxB3eQKL9RsMXBPqp2+DYVIIVLXkk/Jms0GCSQ=",
+   "pom": "sha256-WoxAtdarrXhJo1O4FCQg0zX4U7HurIiid6lPPbCRrhs="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.11.1": {
+   "module": "sha256-eI6dM0RECTpSX6AYmyTJak3yVxX5NhV11yxzuVAyttI=",
+   "pom": "sha256-n+vWaCE0Zl/E6ucbMa3AtpZcHO6nOaBH1PoovUdi06o="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.13.0-beta02": {
+   "jar": "sha256-WGn9hORaM0l4ttHVk4wZJnLPEEI8xSwdRPQG8MrPGmw=",
+   "module": "sha256-lKHDrGXpz3XDAdFvrUU9IM6StIVtVEqVLTrwGCsuJ7s=",
+   "pom": "sha256-GXTU+Ih1dWnxLyLrhV3aZsOiLOu1KeqQ8oQ4+9Sf4Pk="
+  },
+  "org/jetbrains/compose/ui#ui-uikit/1.13.0-beta02": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
-   "module": "sha256-9yYCMvMOY8nS3l/Fl+yD6HYCkpXAYcxkOKoc8qp8qF4=",
-   "pom": "sha256-EQ6F6CZqG2mMTJBv9LMCGzKH314kO3GgrnVSzPf9LqI="
+   "module": "sha256-2t0gqfjwGx4rG0XBYYidGMzipP4iEW1v9U5wSCSWpik=",
+   "pom": "sha256-fuBRWNv+eB3O6wgXfjC6uAbztIYYD9pY7ADPo6Rzwro="
+  },
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.11.1": {
+   "jar": "sha256-nJGGiwvZZ9ZPcm7cMZyJXjWYcaRO9+ddxp/wytRqwNo=",
+   "module": "sha256-mmIUrNREcxfb9da5Xj7DopDK15Gca8W7p/n2ETT/LzY=",
+   "pom": "sha256-QWbnNxm2rjaMRwE8mTjZ032FOOmST2YhsxRj92gg83s="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.0-beta01": {
-   "module": "sha256-Zj6TGKv2xIlu/B5PA6A/bLF2xnd4d3wzrF+qBc+vAYw=",
-   "pom": "sha256-OiwSj77Y7m8INI7PQE2lE5D1zAE/nh3v6li+sMx/6NI="
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.13.0-beta02": {
+   "jar": "sha256-GK7QBlvJ42EAzZinE6yVR5lOM0+34AFvRmMdhUvT0BU=",
+   "module": "sha256-ghN6X+w2v1b5QnnVlniAXxSVPd4xGw8dPt5wNds+ifc=",
+   "pom": "sha256-ljtlNA1dDkryESB0STuWnnshTbifj1DtIPSTbLOfxXw="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.2": {
-   "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
-   "module": "sha256-BS7Sv+fMRfQHeCPWv6XVjVUBCpI4821yxhBSGtUCacY=",
-   "pom": "sha256-YGbMdFtqB/wxBrdtSYe3GZlPBSSPxtXG6v+xfXQyhlc="
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.7.3": {
+   "module": "sha256-Tscp7nc71qd6x6bKCayPqPUFejgJjclUnYSm44ml7pw=",
+   "pom": "sha256-n/eV5ZtaFbFZMYar9pUyNlEbMkb6s9lAhURyUxTDcKs="
   },
   "org/jetbrains/compose/ui#ui-unit/1.10.0": {
    "module": "sha256-PODKlwhqnA3bqCKx7Q7M/n5AcNZCrQANU67aPbQWoPQ=",
    "pom": "sha256-0P7QBw5chUstacDAV99eaV7sXOkfq0upfBEJqwEjuYA="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.12.0-beta01": {
-   "module": "sha256-wMCx9bjzo8pK8AibCxQLKDoDsdMkdiJXKw6Ef6/IRmE=",
-   "pom": "sha256-itG8VmgcM+0dKRRRP2Ewt3WB73BziPGUHEbBap8hEt0="
+  "org/jetbrains/compose/ui#ui-unit/1.11.1": {
+   "module": "sha256-zR8anUPkHHrlt9gVAEbd4BPjxlayx62fol4c3gI2gLg=",
+   "pom": "sha256-4CbxFkMTGn+jwtZzTgP4JX4+NS6eHxJpxDUh80EwiWs="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.12.2": {
-   "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
-   "module": "sha256-lucj9L7Yf0FlEiHPO6sBbd83VbH0mFMhTwxUn1zEwu8=",
-   "pom": "sha256-aYmREP9jrwJR0I8shJ4yigZt7RINOk04ka/WSJez7Qg="
+  "org/jetbrains/compose/ui#ui-unit/1.13.0-beta02": {
+   "jar": "sha256-6iKhmCvwtzSD662xL4dgAj+Ts5tf0goiwYMvU9Ej4s8=",
+   "module": "sha256-f975MaBV/ON9sRdEJAe8/vE1aZKG2FP/2/Hj2+FBkfQ=",
+   "pom": "sha256-hfNtSklgrIfz3E0yrHS6RR1qqDj87/V9yquS/pXvUBk="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.12.2": {
-   "jar": "sha256-u4HpdIybyt6uuZurZH4hRC5i4lOjpJeiE8aOBAyys4U=",
-   "module": "sha256-qYU+AvVyht0EilPP4zyHPFTSgWNzKpVTAVBdm6gOlic=",
-   "pom": "sha256-7LiyakNxGNhoAh/pU0AeNBBdZeTKs29trJSk5viUUhs="
+  "org/jetbrains/compose/ui#ui-unit/1.7.3": {
+   "module": "sha256-12BSTnbgmCj0oa3tvG89ZGZ+g4GP9A2G8MXOANlIrWg=",
+   "pom": "sha256-DA7+AYbpUYP+JYBBmDJNLy8xdwSEV0qQlrmLrAzZ/9E="
   },
-  "org/jetbrains/compose/ui#ui-util/1.12.0-beta01": {
-   "module": "sha256-rhZw/wJQBWGnKswB42vKd7OhBcJLNCgY9m2vbXqv7O0=",
-   "pom": "sha256-qwvHRsIUcr0Zq6utorC9+HaP7W2BQFaMyYloPhiMLY4="
+  "org/jetbrains/compose/ui#ui-util-desktop/1.11.1": {
+   "jar": "sha256-c9BJMKkfuaIETywZjsbj8dphaWzLWaKI0f8KFbqwju0=",
+   "module": "sha256-Y/eRvdSFrp2hu+mhKs192NlJRUi3rSxih7OCfgh99yM=",
+   "pom": "sha256-x1kLUwQm1IyRQ+KYivDfHuWzWuIPm5kjrILdiJw4L8w="
   },
-  "org/jetbrains/compose/ui#ui-util/1.12.2": {
-   "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
-   "module": "sha256-ALK8uE/wCyKJEtdaT0FVcgkMyoIDE85vDDEIHwEhsws=",
-   "pom": "sha256-MNntos0gSXsxGpPQyo+HBjU/uMugmHQOt/o23uN6n+E="
+  "org/jetbrains/compose/ui#ui-util-desktop/1.13.0-beta02": {
+   "jar": "sha256-JINTJJkugOOV1EhEqzwEyrSMqKb+wTLz3hgJbZTbbow=",
+   "module": "sha256-m/lDX6lfxGmI78CfQnU565UZUF7MfRX4GuVkfj+hPJg=",
+   "pom": "sha256-eRv6NW68vJgPgFmQXqpy89zOcDDVroDTjUA5FHJOuSM="
   },
-  "org/jetbrains/compose/ui#ui/1.12.0-beta01": {
-   "module": "sha256-1U5ydKZzOy3GIRllYHOaOLCaDKsxA240VDTMf37DrII=",
-   "pom": "sha256-5tThIvP6CJX4mevRiYhWi+cNYQB1dL3SVg7Q03u1nx0="
+  "org/jetbrains/compose/ui#ui-util/1.11.1": {
+   "module": "sha256-j488kSfdGBmN9aMoBH7vbum/UU9aMNo9MD8D52ryrQg=",
+   "pom": "sha256-adivGuv/w0tIRdaGyLuam1IJwDhhDFDDeBO6Az5dJhg="
   },
-  "org/jetbrains/compose/ui#ui/1.12.2": {
-   "jar": "sha256-ACaZtn/Zhem6+2eqQyL0sgNL8KmZjH69xISqYdCxrCw=",
-   "module": "sha256-eWTWladEhGpnseYRLFAglh/kkBBSvL+iU6VdQv+mQF0=",
-   "pom": "sha256-cdwDDaJff6W56oG/8Sp/jZ9eNgpo9ABUuCi8NsXoWe4="
+  "org/jetbrains/compose/ui#ui-util/1.13.0-beta02": {
+   "jar": "sha256-wohdCaf7ROFYCFsf3hVwKzGC/ux32V57oG+N88MnLLo=",
+   "module": "sha256-GmFCc2J+Fc8GtA5HudiBC/3HvGRhicZfnpE1chxh1K0=",
+   "pom": "sha256-f4FLs4FkeSNfmEHaCjoihiLPZXQ8t6dhXpRV86+NwI8="
+  },
+  "org/jetbrains/compose/ui#ui/1.11.1": {
+   "module": "sha256-jOjNcE6cjIFg87/k3Ks2hqSNJUzQTMoyBHDn6HKifdI=",
+   "pom": "sha256-XcGk1dMXvlIA7gRZYzaxb75Jl8MDNPwhzxvfn0xDETw="
+  },
+  "org/jetbrains/compose/ui#ui/1.13.0-beta02": {
+   "jar": "sha256-0FDfHLbk5XxarvdWLJgZl374oVkqecqMlGHRvbjOxDs=",
+   "module": "sha256-DepIXtjozLVz27o39eRZ94/X+pmf+tfb9Yt7EtJsQF0=",
+   "pom": "sha256-y8lm5UQ8IQJi7U1WTFczxOi11AP6loy2hPvp6tfc8I4="
   },
   "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.21": {
    "module": "sha256-57xh2r1DgfSo9Tx74wv7XMzZca8n1Vt8ObCjeyi+8k0=",
@@ -3112,6 +3447,14 @@
   "org/jetbrains/kotlin#kotlin-serialization/2.4.21/gradle96": {
    "jar": "sha256-9bb1/fZOx65XFoFunne6qe2mrnYpHKF7OP5CQemarTw="
   },
+  "org/jetbrains/kotlin#kotlin-stdlib-common/1.9.24": {
+   "module": "sha256-6Y6oxE+zaCDQG7iwAxaOI6IhtAHLQyVtcjo/C3fWFsI=",
+   "pom": "sha256-XZfiDNWGLoR6aYF1uTno3Fxr11vtmZ1vPU6ghIESFsA="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.3.20": {
+   "module": "sha256-fV4z3nFM3ddQeGQgmMvL7pfBg5jQNLd9MrSwdLlQOTk=",
+   "pom": "sha256-/Xtj7fb31urrwWoYVgu7koszQlYepcnR92kZiw/puYg="
+  },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.21": {
    "module": "sha256-rq5PJGiOHdfr7mSKsrEr5oXL4z6ccrwUOXMKeU1uLVs=",
    "pom": "sha256-YCAuh/OAVQGHZZTDStpja30zekYlFu3BOEKKbOEpbBU="
@@ -3137,6 +3480,10 @@
    "module": "sha256-DTc1BD1ot6WvtE0n3mX4Cp0rIIRicJwu27SP1bOVrYo=",
    "pom": "sha256-xVJAhso+SaZ5ht+P3M1mA3uvXzxaNYt2+d1gm+57tjg="
   },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.2.20": {
+   "module": "sha256-yRj1IU0CGnLjdn8nVul9EDpSbgTxQj2jZj79+1hH25U=",
+   "pom": "sha256-SosIbmQxvPYjY39Ssv8ZLhrbkTg4dC5cDupwqN7kKcQ="
+  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.3.20": {
    "jar": "sha256-CuElBKUEDrrzdwOQhINCDRpWJN0dk/NXZl+Md8hIoB4=",
    "module": "sha256-9Os0T8TR46KK4WwIbsPkL1I3O0ZtQwgYL7OG45LA76M=",
@@ -3201,6 +3548,10 @@
   "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.4.21": {
    "pom": "sha256-hCCudAU0KAqg0OuFlb7HfdDvA+SPwdBEqk1FRykwtyU="
   },
+  "org/jetbrains/kotlinx#atomicfu-jvm/0.23.2": {
+   "module": "sha256-9frJHDc6AJjlzK5iIeibtxoUkM9qiUnuNI1G7hyo06Y=",
+   "pom": "sha256-WTrWZUvtuP1m4DrQfQxIZ6x3WjgPTiYOFI6p26pTRU4="
+  },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.28.0": {
    "jar": "sha256-OVduxGuDQS/3opCdJMzLupBADpH5qmeyUDCbwIcuz1I=",
    "module": "sha256-NLYjr5wlyn8uUkBvEElcRub0EINdegWMYLo2kj1oljU=",
@@ -3211,6 +3562,10 @@
    "module": "sha256-Pokf5ja1UQgZIQD884saObzRwlM+I8Ri/AdkTur8sg8=",
    "pom": "sha256-aIt5ABn0F87APmldZWexc7o7skGJVBZi8U/2ZEG1Pas="
   },
+  "org/jetbrains/kotlinx#atomicfu/0.23.2": {
+   "module": "sha256-UVMN4oSWehXiEcmFY8qdI1aJm4yzMXBFYLBkWt6sbcA=",
+   "pom": "sha256-QlA7zusRzeFIh3T7DE+chWM6juD6XSLTNyYMLfUKkrY="
+  },
   "org/jetbrains/kotlinx#atomicfu/0.28.0": {
    "jar": "sha256-09oifhoGwZVcEQFM3vpZlpqwygUHqB6ooP0Fq2xNvJw=",
    "module": "sha256-U1VoySkaPadwXEtAU16s7fhrJI31cKxSZpyQfUu4VYs=",
@@ -3267,12 +3622,7 @@
    "module": "sha256-Hhl4XTRyi3Ul16d/8y6tRUfVHMekXUrETU3mCBabDA0=",
    "pom": "sha256-QbbnjBsNEbyZ3nlTkN+eTs5k3BE/SC1uMI8bekIcHTA="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.8.0": {
-   "module": "sha256-FE7s1TZd4+MNe0YibAWAUeOZVbXBieMfpMfP+5nWILo=",
-   "pom": "sha256-yglaS/iLR0+trOgzLBCXC3nLgBu/XfBHo5Ov4Ql28yE="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.9.0": {
-   "jar": "sha256-cInDPBRYZQIHYNPbyl5GNBM8w91/65Jugw9t5u3iisY=",
    "module": "sha256-rVNANKlTtOEsvuuHTGat+LHKFN8V/g0uZUeqNOht/so=",
    "pom": "sha256-dw8nk9BeKwJ7nHmZOOwdLU7xQc5YGceAwyw5lcrbCkc="
   },
@@ -3305,6 +3655,11 @@
    "module": "sha256-2iG17aY2QqSURWXCqMhEzkj17+c0cDrFkYKglBusino=",
    "pom": "sha256-inUEl+cFy/5Ljqu2IN1MG4woTs6taqjmMKWXefQ4l10="
   },
+  "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.8.0": {
+   "jar": "sha256-7kS1H4l3wvUdV1KZpPxngqs3AOukz8f61UjM7RVDk2o=",
+   "module": "sha256-X+Uto4d86+Pq52X53qh1gAmolNJEHN1uisb7pTjxcec=",
+   "pom": "sha256-ZqScb1N5kQZRonMqtzhY+IimhqVpybHL8vYAoDRYKCc="
+  },
   "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.8.0-0.6.x-compat": {
    "jar": "sha256-x2TLSIK7MKW0J54HMk72DtT4LyOnu0IO5iVQJm0PYWI=",
    "module": "sha256-EdGdej6TeSRItAOw58PAEA/4FempYUcyEuxMYbP0g5U=",
@@ -3319,6 +3674,10 @@
    "module": "sha256-R0gD1qR3t8OV7otCw0zK52ZftdIx/bBa0I7TCFwk03o=",
    "pom": "sha256-yiZ2PuBih00KtdOBzB0jBKjLm/VKUoI6wE7PA5oaMfw="
   },
+  "org/jetbrains/kotlinx#kotlinx-datetime/0.8.0": {
+   "module": "sha256-NHk8CZGv1NbNDfhzfVw4D7hNoJcUfHDs7BodaLBszGM=",
+   "pom": "sha256-80wfr0blQG5y5jyzjqPkPujf7THCv0FmDBLyW0Z4tak="
+  },
   "org/jetbrains/kotlinx#kotlinx-datetime/0.8.0-0.6.x-compat": {
    "jar": "sha256-0wctuTcMB3ReUbuwdkZfjCJJy5pmXaQSFWhOnTHN3Ig=",
    "module": "sha256-RQuWXET8wf0EnOwaHsuNDC2djjdyvWC0Taz2SzkfziQ=",
@@ -3378,8 +3737,8 @@
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.11.0": {
    "pom": "sha256-O+IhttqG3NpRysbEskBLielasJzI0GoFaJvi7zZzXew="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.12.0": {
-   "pom": "sha256-kj0sPZPO1Es9RUUVC8QogIvN4IavVvu8YRhTxCT+7zk="
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.13.0": {
+   "pom": "sha256-T45VujEvPqk3I+Izej8sOy0npm5xXSJfoe1VIPLwvtA="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.6.2": {
    "pom": "sha256-ew4dde6GIUmc+VQwyhL9qjL0p/kg1cMBv+lfoYfyczc="
@@ -3398,10 +3757,10 @@
    "module": "sha256-2L7m6KUdfBab1gYKu8ay1Oe8QZomXNcF1HgkuD8b0LY=",
    "pom": "sha256-gwOThZdv3ElCQfRXJVihNueyERbXJ5sm2vM1R4v6y1c="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.12.0": {
-   "jar": "sha256-vP3crHYVkFi6CVOvBZOMFxEdI4zUG+cZGHRlZFTWLxo=",
-   "module": "sha256-7XZtUdfjqpBSurKPJpj0uHj5uWMWsTuIT3vis71i93Q=",
-   "pom": "sha256-Fkg8Z27eNE4Jrd/stLIoI4qo69ER7vIBu+nkkMDG44Q="
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.13.0": {
+   "jar": "sha256-2y65j1haQIlwznJq+d+6zL3+XfSYzNnbqZGNIIl0MC0=",
+   "module": "sha256-JliXa4dAjyHuAXu5n7v69ipp/JSjQPyS3jKr0ICX6HI=",
+   "pom": "sha256-IUXtynpQZznkFmIqh+iGSZrH7gKvkTOCloZD5KR74Fk="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.7.3": {
    "jar": "sha256-8K3eRYZBREdThc9Kp+C3/rJ/Yfz5RyZl7ZjMlxsGses=",
@@ -3417,10 +3776,10 @@
    "module": "sha256-TgEUBvLCKFpam6jDtkcawWj26Cr4KxqTtxoHMdJwNk4=",
    "pom": "sha256-MTN3P7z5gip/Ol6FqxmUHme9KJv1/DGC2dtNHKuG6yI="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.12.0": {
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.13.0": {
    "jar": "sha256-5NSyQxji3W1v/4vyqS6TJwI3Q41sqX0TVCzBv9HrejQ=",
-   "module": "sha256-DnS6Wt0R8W0+bRMQsGDFt2He8f/0S7MjpktL/MZnRHw=",
-   "pom": "sha256-+0qfFr2bb27F9b1VJBU/rBWAwt0NE5BDO1CR4n49Zks="
+   "module": "sha256-JYWSVZbRWWcvp9d7fy3dshhOtoFLoKUJ3qsJCe4FSeo=",
+   "pom": "sha256-Gsv4qztDGLAgQCBCX5PoydVTzdBw9Rdc2PfSan5sGHg="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-core/1.6.2": {
    "module": "sha256-arz0gTrJTfA3AS4xZzaKNEUHD9+OqyHQjYhtTtnC+2c=",
@@ -3440,10 +3799,10 @@
    "module": "sha256-093oGAZbawtfOhC491ivJ5bgqcdceZ1TRCWz2W4hi2Y=",
    "pom": "sha256-YcFU4V9lVKvdDb6jwvLPvp47o/66HhK0VvIWxQVN6gA="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.12.0": {
-   "jar": "sha256-AfYFsXEm9OT5f5QjTNfGv2gzvRmCyhICGNcYZ40cYrQ=",
-   "module": "sha256-Z4ID/jFhV4OnOgyMaWEtlCBWT85dbmVMatHP1ueUk0w=",
-   "pom": "sha256-66SLljX6dfjlTJadt8mdIWkBGtfLt5rBO+0eHvmkMXQ="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.13.0": {
+   "jar": "sha256-gwpevIg30Qwmp1e6RHi0dmhkXyqVCfCHUsXKgEhbzoM=",
+   "module": "sha256-QQDkvxqObfcE5WfLGdWm//jb8ZaQoBpQ6n3ZvfiAZR8=",
+   "pom": "sha256-F04OMxYfFOtwbMwU3rEM0WPAFoMPGISo3+RfYb7rgNg="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.9.0": {
    "module": "sha256-Ulyljv7R1umPyqpU1SVREZDtF7uOVnP4TSiZnwi8Zbc=",
@@ -3454,9 +3813,9 @@
    "module": "sha256-Cvkom1or0Ta3Ornv574l0idSrz+Y5uCWHQJkc4h0NJI=",
    "pom": "sha256-ry9Wp7NqXl0GuHomr1phiv9nlZX0UjMSwJ7uj4zvfho="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json-io/1.12.0": {
-   "module": "sha256-rj3i6wwaz/WtJ2C2KZwd73UJKUUg0xdRYmxrV3dYodA=",
-   "pom": "sha256-OxBnJEw9oJiEiry4sBMxeHrxXk3nv1Ov3Nf8XFv1xYc="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-io/1.13.0": {
+   "module": "sha256-8Dz3zoTriiwa4x9lbxszuoDQ7VZnWQJ3t49YJv6pM7s=",
+   "pom": "sha256-Xq+CKRxW/uVyaaHJ/zxwc1sWcMgV0ItiIXJCuK7f69s="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-io/1.9.0": {
    "module": "sha256-vcVd2t2bARaFIanBk+KDkkGLOdZKalVdDbw163Jpltk=",
@@ -3467,10 +3826,10 @@
    "module": "sha256-RM5rdW+TyQrD2nPzXtCrA29Dtz9X81Y8ysnhUvQRJy0=",
    "pom": "sha256-3G/845DzKNm8p0CmO5EJKv0J9Ec6HyqA131ks8W1BdM="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.12.0": {
-   "jar": "sha256-h563PkbLYyU6sPp8ykRI9clryhoW/zd6vLceurYOBjE=",
-   "module": "sha256-ptj9ezX6fw83R721EqgxZn3BeBzvJu333n6Pb0WsZPw=",
-   "pom": "sha256-SWUALXvHH3otsgHwfTDFef8S8goFD3swfT4qKxLT3tc="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.13.0": {
+   "jar": "sha256-OJsN2bS5UtuInBYKJHixy+VGgIBPUxV1YQg4nb6d8lE=",
+   "module": "sha256-M68FlUDXiDfqS3jnyR9oC36o07NsldBaw0cH9axeoSo=",
+   "pom": "sha256-y3aeXFdyeYbL4wBCujSW3qJKEg5hkJ5D3qnV+JK7WQ4="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.8.1": {
    "jar": "sha256-h2nlZHVX43AJGcMtUI9cXa1TxdgjTNEIRjVPvP8UqiQ=",
@@ -3481,10 +3840,10 @@
    "module": "sha256-kxa2Th0N4KjHQTS0YJFtz20Z5ieUG0xO62PgfpBxEa8=",
    "pom": "sha256-K9jF550v7oGDpF7YaQJOHXRXGTaWCxgSXWA7Bxj1NuM="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.12.0": {
-   "jar": "sha256-i6SpEbdOnnOxrxvci7mEMtjOQh83jbU1YW4u+sTJ3K4=",
-   "module": "sha256-n0Q5LQ8iQxeWCpQ7g7zsDYxDj8AWT2wLIahHSYvQYSE=",
-   "pom": "sha256-v43NNri4Pm840WXTkf/bXXdDrNnLoHb8AxjnM9h4mF8="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.13.0": {
+   "jar": "sha256-tAoNiTu1u667xX8gJmzXSVH84Ii4rSHB6Bm0GXMRmn0=",
+   "module": "sha256-tWPfhhkGCmSACoUkfL4jYwceblOF0UVgQ5Qy6WcRfnY=",
+   "pom": "sha256-I7QmA32j/xhYh1uGGctktePif5yK9bxITEJYlp2aeqQ="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json/1.8.1": {
    "module": "sha256-f33wBUM932BPUqq9avsh65YJMZfLS90Hk8SEydPEtnU=",
@@ -3502,31 +3861,32 @@
    "jar": "sha256-fjcoTjO1swTuYXTcqpLblJslfMTImRyoZefa9RE9gnk=",
    "pom": "sha256-M7lsUL7ccqirVffzfSN8X+MwugWvMRZHeKGpgP1N3E8="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-arm64/0.150.2": {
-   "jar": "sha256-qhJAV8blC96p4N606FZJ8MPXjs1m47G1dRvL4lHfulk=",
-   "pom": "sha256-jYO3KbLUf15PeP1Oj9TxgmE68dkuB2Y63bH7KVhzmLs="
+  "org/jetbrains/skiko#skiko-awt-runtime-all/0.156.1": {
+   "jar": "sha256-qNJ3dobG3nrXhV6He3uVtZOwufMducQW8YDyTQFlnrk=",
+   "pom": "sha256-FKJdU9knh3120SgV7FgZ4KEscvL5kc1T6kKCqiyyB7Y="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.150.2": {
-   "jar": "sha256-xsH5+jdGT9C8ym5Iams1MHtuJDYZnenQCfh3Eh3hxcI=",
-   "pom": "sha256-D34HCl4fUKQOoLAIh03VSNwD1kIU72W6B5sUGnZslzI="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.144.6": {
+   "jar": "sha256-PtFr43PMu6f73Kms13R/8u09RBdkrAcKogaCyEdkpnE=",
+   "pom": "sha256-QnxTZkt/qBWscS6xKF/ZNrz2mxJE2vs0gqxm3+iSJhU="
   },
-  "org/jetbrains/skiko#skiko-awt/0.150.0": {
-   "module": "sha256-WNooensExfxs+cZeGehpbrfwcd+cRTEiWeg+3UaX6MY=",
-   "pom": "sha256-D2hNEEMXEnat1NaKZiGZ4X8pCNYy1JCKvjJ7XXEF+5E="
+  "org/jetbrains/skiko#skiko-awt/0.144.6": {
+   "jar": "sha256-V0IBIu0B/vBc20lBV2yY6mIlxSXzc4DCFqPARrK1Up0=",
+   "module": "sha256-+HxTqxf2SfK4U8c7UkTsyUMSimXTCRczRV5j3HXt1Gw=",
+   "pom": "sha256-hYumSDgVeq/Oe0lvNq3HPyLLjfk4W4Rw3G6UYp7Ckos="
   },
-  "org/jetbrains/skiko#skiko-awt/0.150.2": {
-   "jar": "sha256-azap2akx9bSu3Dcirp52nRPpRajxi9SANA5iXqEOAXE=",
-   "module": "sha256-5XdN+f2zldms9u4k1hYiJnX5cy4I/Wpqliw5IKvwzhE=",
-   "pom": "sha256-iuwJebalJB2bZXetURncX5FipZLy2kPODw6EmKs+4fA="
+  "org/jetbrains/skiko#skiko-awt/0.156.1": {
+   "jar": "sha256-eoaktkkSfJRKDjEXuRFfX/JWFiuEp2gBlmW7rBqjgyI=",
+   "module": "sha256-grHPH0NAEkFiAxhFf5xAfJx5LSUP8TJ2DkBE721ik7Y=",
+   "pom": "sha256-fxQXVor3XCgEx8qqOQ57H6IbTn9xvVW63kLAfouvemQ="
   },
-  "org/jetbrains/skiko#skiko/0.150.0": {
-   "module": "sha256-LSQqhSVtX2xk1xqlgFHmp/e8xyxW0ApoG9p6yggBh9o=",
-   "pom": "sha256-aqkllp4vPtBNoa/tqoXy98loHXaiWiitINKTTHHMGU8="
+  "org/jetbrains/skiko#skiko/0.144.6": {
+   "module": "sha256-WERq+5TVVDcMFmDrn7aM1G0X3jlfrSyClHcXvU8H0q0=",
+   "pom": "sha256-VMhrNiyMumSLoJ0bRgaqgamX1hK+dnMVKeqMWkA4xzE="
   },
-  "org/jetbrains/skiko#skiko/0.150.2": {
-   "jar": "sha256-f1EAu0qsmf9LiW3fWlnoxzz+TA+DxZUXYqCPhIVlqKg=",
-   "module": "sha256-yQ1wmadSo8btP2mbGZrpd8niKrrlgbfBpcRDcpMXX3U=",
-   "pom": "sha256-SLvV34G10o2rVs0WYRPu9hZavhrC2P6iE8KN+26SDKw="
+  "org/jetbrains/skiko#skiko/0.156.1": {
+   "jar": "sha256-+aGxDdkwd3WkiVP182t02vcplmpNYqApYczPbrMZTu4=",
+   "module": "sha256-kvxkdmcE7XZEXFsKEauU9BXIKTYfD9b7xdbe3rxGv60=",
+   "pom": "sha256-kMEClhjTE8oIvUboy5XRaoyWV6kaEoN22OSR6z+Dv8o="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -3579,6 +3939,10 @@
    "jar": "sha256-2y9vJhULvnwSZga0oRUYNrzCKh4FpCOzWFaYvs6ZX/g=",
    "pom": "sha256-GKXT7xN351RLPKMhDyYTlrmH9gEO9ZHThyra5jEZ7kM="
   },
+  "org/ow2/asm#asm-tree/9.10.1": {
+   "jar": "sha256-PfsNW2oQbNQLWyUOOZNfvy+Sf0R3VGpTaaOsYJzwUGs=",
+   "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
+  },
   "org/ow2/asm#asm-tree/9.9": {
    "jar": "sha256-QhePN3XJxj+eXhRGdH0ptOyk2RvW515cQ8+jcqR9OMY=",
    "pom": "sha256-0BeI7Y5ujiSsr2y0p73MJzNBYlL6oAIylZ4+Lp3xv0Q="
@@ -3587,6 +3951,10 @@
    "jar": "sha256-OELhPP4yTumrfNxJFL6ZQ1QerTl8F+JtrwuKdVvt5xc=",
    "pom": "sha256-qYWT/aHFOp5w12YPQWcg4wjSTbjhxFb6F+drp40nK2s="
   },
+  "org/ow2/asm#asm/9.10.1": {
+   "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
+   "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
+  },
   "org/ow2/asm#asm/9.9": {
    "jar": "sha256-A9madK0e5ccTNO9nQ39O9P40iMqnyW2GRavHPI4gF9Q=",
    "pom": "sha256-z4Ye8edF1XFUr3muFN80DtU0Hl3NAVfO/NLrfxqgXFc="
diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index 4c10f52cfd4d..22cb7cded4de 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -35,25 +35,19 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "7.2.0";
+  version = "7.5.1";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-pCcf2TmTTiHA/cTy2RD9Y1s7c3TEje7wgPIH5XzmzOg=";
+    hash = "sha256-nstiiamUqvH7usKo5JCLPDfWGEqUvXnPelqN9NxBFAs=";
   };
 
   patches = [
     ./remove-android.patch
   ];
 
-  postPatch = ''
-    substituteInPlace desktopApp/build.gradle.kts \
-      --replace-fail 'implementation(compose.desktop.currentOs)' \
-                     $'implementation(compose.desktop.linux_x64)\n            implementation(compose.desktop.linux_arm64)'
-  '';
-
   nativeBuildInputs = [
     gradle_9
     makeWrapper
diff --git a/pkgs/by-name/ru/rush-lyrics/remove-android.patch b/pkgs/by-name/ru/rush-lyrics/remove-android.patch
index 17a94917e6a3..c0ce2000fd35 100644
--- a/pkgs/by-name/ru/rush-lyrics/remove-android.patch
+++ b/pkgs/by-name/ru/rush-lyrics/remove-android.patch
@@ -12,7 +12,7 @@ index 1535716..ccca9fb 100644
 -
  include(":desktopApp")
 diff --git a/shared/core/build.gradle.kts b/shared/core/build.gradle.kts
-index 0ecc538..393c4bd 100644
+index c937f2f..393c4bd 100644
 --- a/shared/core/build.gradle.kts
 +++ b/shared/core/build.gradle.kts
 @@ -17,7 +17,6 @@
@@ -23,13 +23,15 @@ index 0ecc538..393c4bd 100644
  }
  
  kotlin {
-@@ -26,13 +25,6 @@ kotlin {
+@@ -26,15 +25,6 @@ kotlin {
          freeCompilerArgs.add("-Xexpect-actual-classes")
      }
  
 -    android {
 -        namespace = "com.shub39.rush.shared.core"
--        compileSdk { version = release(libs.versions.compileSdk.get().toInt()) }
+-        compileSdk {
+-            version = release(libs.versions.compileSdk.get().toInt()) { minorApiLevel = 2 }
+-        }
 -        minSdk { version = release(libs.versions.minSdk.get().toInt()) }
 -        withHostTest {}
 -    }
@@ -38,7 +40,7 @@ index 0ecc538..393c4bd 100644
  
      //    listOf(iosArm64(), iosSimulatorArm64()).forEach { iosTarget ->
 diff --git a/shared/logic/build.gradle.kts b/shared/logic/build.gradle.kts
-index e155ad7..91b351e 100644
+index 578a81d..91b351e 100644
 --- a/shared/logic/build.gradle.kts
 +++ b/shared/logic/build.gradle.kts
 @@ -19,7 +19,6 @@ import java.util.Properties
@@ -49,13 +51,15 @@ index e155ad7..91b351e 100644
      alias(libs.plugins.compose.multiplatform)
      alias(libs.plugins.compose.compiler)
      alias(libs.plugins.build.config)
-@@ -35,15 +34,6 @@ kotlin {
+@@ -35,17 +34,6 @@ kotlin {
          freeCompilerArgs.add("-Xexpect-actual-classes")
      }
  
 -    android {
 -        namespace = "com.shub39.rush.shared.logic"
--        compileSdk { version = release(libs.versions.compileSdk.get().toInt()) }
+-        compileSdk {
+-            version = release(libs.versions.compileSdk.get().toInt()) { minorApiLevel = 2 }
+-        }
 -        minSdk { version = release(libs.versions.minSdk.get().toInt()) }
 -        withHostTest {}
 -
@@ -65,7 +69,7 @@ index e155ad7..91b351e 100644
      //    listOf(iosArm64(), iosSimulatorArm64()).forEach { iosTarget ->
      //        iosTarget.binaries.framework {
      //            baseName = "SharedLogic"
-@@ -81,10 +71,6 @@ kotlin {
+@@ -83,10 +71,6 @@ kotlin {
          //            implementation(libs.ktor.client.darwin)
          //            implementation(libs.androidx.sqlite.bundled)
          //        }
@@ -76,7 +80,7 @@ index e155ad7..91b351e 100644
          jvmMain.dependencies {
              implementation(libs.ktor.client.okhttp)
              implementation(libs.androidx.sqlite.bundled)
-@@ -120,7 +106,6 @@ room3 { schemaDirectory("$projectDir/schemas") }
+@@ -122,7 +106,6 @@ room3 { schemaDirectory("$projectDir/schemas") }
  
  dependencies {
      add("kspJvm", libs.androidx.room.compiler)
@@ -85,7 +89,7 @@ index e155ad7..91b351e 100644
      //    add("kspIosArm64", libs.androidx.room.compiler)
  }
 diff --git a/shared/ui/build.gradle.kts b/shared/ui/build.gradle.kts
-index 6b0585a..d9f4811 100644
+index 305fa65..d9f4811 100644
 --- a/shared/ui/build.gradle.kts
 +++ b/shared/ui/build.gradle.kts
 @@ -18,7 +18,6 @@
@@ -96,13 +100,15 @@ index 6b0585a..d9f4811 100644
      alias(libs.plugins.compose.multiplatform)
      alias(libs.plugins.compose.compiler)
      alias(libs.plugins.koin.compiler)
-@@ -42,13 +41,6 @@ kotlin {
+@@ -42,15 +41,6 @@ kotlin {
          )
      }
  
 -    android {
 -        namespace = "com.shub39.rush.shared.ui"
--        compileSdk { version = release(libs.versions.compileSdk.get().toInt()) }
+-        compileSdk {
+-            version = release(libs.versions.compileSdk.get().toInt()) { minorApiLevel = 2 }
+-        }
 -        minSdk { version = release(libs.versions.minSdk.get().toInt()) }
 -        androidResources { enable = true }
 -    }
@@ -110,7 +116,7 @@ index 6b0585a..d9f4811 100644
      jvm()
  
      sourceSets {
-@@ -81,10 +73,6 @@ kotlin {
+@@ -83,10 +73,6 @@ kotlin {
              implementation(libs.koin.compose.viewmodel.navigation)
              implementation(libs.koin.annotations)
          }
@@ -121,7 +127,7 @@ index 6b0585a..d9f4811 100644
          commonTest.dependencies {
              implementation(kotlin("test"))
              implementation(libs.kotlinx.coroutines.test)
-@@ -93,12 +81,5 @@ kotlin {
+@@ -95,12 +81,5 @@ kotlin {
  }
  
  dependencies {
