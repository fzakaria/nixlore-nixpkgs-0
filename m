From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyguard: 1.14.1 -> 1.15.0
Date: Wed, 24 Sep 2025 12:04:44 +0000
Message-ID: <445775.patch.8ae27512510a@nixpkgs.nixlore.dev>
In-Reply-To: <445775@nixpkgs.nixlore.dev>
References: <445775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445775/commits/8ae27512510a350da8b16adb2ddd18e1ef5f260b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AChep/keyguard-app/compare/r20250830...r20250915

Changelog: https://github.com/AChep/keyguard-app/releases/tag/r20250915
---
 pkgs/by-name/ke/keyguard/deps.json   | 2169 +++++++++++++-------------
 pkgs/by-name/ke/keyguard/package.nix |    6 +-
 2 files changed, 1056 insertions(+), 1119 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index 332c257f380c..7640def133e9 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -2,17 +2,13 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://dl.google.com/dl/android/maven2": {
-  "androidx/activity#activity-compose/1.10.1": {
-   "module": "sha256-HtE6UO27iFlidR4by1uKQgeiDLeA6iSP+mU6qz+xD+k=",
-   "pom": "sha256-5k22txJvtRI5S8PPQzKjiCgAnaqN1W7L5sDHMAshJ/U="
+  "androidx/activity#activity-compose/1.11.0": {
+   "module": "sha256-4b8f6HPuGSGxdXuZR7pk3+S7behdrzEa2geSenV1SFU=",
+   "pom": "sha256-1BVqZJiWLEK9frOJzNP34ANtpfet0shK3PvLWUrSZws="
   },
-  "androidx/activity#activity-ktx/1.10.1": {
-   "module": "sha256-fBg4lRiaJ/16pZ/c9QKfpk+tKOnTkSmpyzDkC15CZ64=",
-   "pom": "sha256-QhNJDkzitXUOREUkbf6d5PZlXCEjwEp5qCSMyIk+K/Q="
-  },
-  "androidx/activity#activity/1.10.1": {
-   "module": "sha256-iTtzpLFtGcAzhnWtC5+lEi2cacRPYRhxvYxAfTviOmg=",
-   "pom": "sha256-CuTeiIl09c75gmYJAOwyoz8QlodQ23r6lDja7Bg/FOc="
+  "androidx/activity#activity/1.11.0": {
+   "module": "sha256-wZtxWS2QoktvaZbSwbeKJP8FyzgiULscZwYX/WBcqic=",
+   "pom": "sha256-qS0TGb1prAsIhgWSjeVEVC00Lw+0QCJn4nsTZK51SWA="
   },
   "androidx/annotation#annotation-experimental/1.4.1": {
    "module": "sha256-KsL3EG4S8mNCW0pN/ICYlEf7iVZ1/pAthnWap0/RK30=",
@@ -44,6 +40,9 @@
    "module": "sha256-i78WeSyBzC3Qg2gXg6U4L1cwB+7oFXGCky8bRU4rfwQ=",
    "pom": "sha256-H3mRDMIN4Zis84Z7HpP57VndtkNYWy6cKO5VUYrxvAA="
   },
+  "androidx/arch/core#core-common/2.1.0": {
+   "pom": "sha256-g7uzlg6qvGAKw2bJTLWUFORBUyodaqk4iwuL/6zlzwE="
+  },
   "androidx/arch/core#core-common/2.2.0": {
    "jar": "sha256-ZTCKBrHADuGGy54ZMhOD8EO5k4E/FSLEf0o+MwO9ukE=",
    "module": "sha256-7fQgDP3C2UYjIlLJnl3LnGG7kJ61RQsmE9HU/cl0uYE=",
@@ -73,33 +72,29 @@
    "module": "sha256-v/9LDjPLqtkw2ftaMObNNcPSrb24Rt8uuceKADhBB4c=",
    "pom": "sha256-SaDxmRPra1qLygAXrWN5qth88KA9qJcjPf5jgOSEhdc="
   },
-  "androidx/camera#camera-camera2/1.4.2": {
-   "module": "sha256-IHVsvblTbn+26fh24F4xXOojtobhDSaihQZ2n60DgeY=",
-   "pom": "sha256-t62OrYXd3BDXM/pCZ6fB3zIU4ER4U/D7+FANz/vL2/k="
+  "androidx/camera#camera-camera2/1.5.0": {
+   "module": "sha256-StvaXdLIWPaqdwbXwFRPJBAoq5yrmyUQCONkoPIZwjY=",
+   "pom": "sha256-+CIkWUqfqYlfvKV6ASL+/En8kqugpSX6tU871H9C6A8="
   },
-  "androidx/camera#camera-core/1.4.2": {
-   "module": "sha256-TKzezv22nnb8t88rI69mCnppDr0ML8utjI637SIcbfo=",
-   "pom": "sha256-6oILeHSvoQR9KIwp1tu0yXlbcL8S0+IpI1r0570IwHI="
+  "androidx/camera#camera-core/1.5.0": {
+   "module": "sha256-ZxCsDaRGtCfRELPZ1upnLsy8OzYGezxekYo1bTYeNeg=",
+   "pom": "sha256-/JsXA3EglocTq02LO9AkwOMbU7hujALnf36hou+P400="
   },
-  "androidx/camera#camera-extensions/1.4.2": {
-   "module": "sha256-YHq7sSifYlhrfQBRvhtmOXYLcvgA+NapMsObV8Wwqd0=",
-   "pom": "sha256-DtX9PPolzoV7Vr8u1YA3g8xcz4+C1e5VjmsCn2DeYh4="
+  "androidx/camera#camera-extensions/1.5.0": {
+   "module": "sha256-W21hDyb/bUFfNDesNuWYItGyqeajvwGAVEULmZ4+dN8=",
+   "pom": "sha256-1ByoKhizZbfBJaCCLr6mL8Gj0ufF9SNrh9/TYL/HRD4="
   },
-  "androidx/camera#camera-lifecycle/1.4.2": {
-   "module": "sha256-y3yi6p7a+kQXNOdT5dbHys+pxC9ThQIfMrGFFQD7Bc8=",
-   "pom": "sha256-GEo2OZluR5Tc0OQJroIUXPcKH08tZNi9EE4JA/j6R0M="
+  "androidx/camera#camera-lifecycle/1.5.0": {
+   "module": "sha256-zL45MyYXpKicQYDrKzAroYvj3dVwPPFLLZXeymQLv1I=",
+   "pom": "sha256-E9zMtqSAIGjoo/JCYaISt8njL6xBFekkgWVsgQphZSQ="
   },
-  "androidx/camera#camera-video/1.4.2": {
-   "module": "sha256-ET1S2ScM9NGrbKptH7QrNw+2zSjRi0x0vutYAmHv6ns=",
-   "pom": "sha256-Nb2GjG5COtPqUVGR6sseQQu7LoZL8v5OegPMFS7sWrs="
+  "androidx/camera#camera-video/1.5.0": {
+   "module": "sha256-JvFs2wWQyVq4IGXtVC/h1QSI8dqft+wr3pNv6BESD64=",
+   "pom": "sha256-LSOulM85qIm65wyT5xC/jZWtzIALe6RXtFaDP/z0JIM="
   },
-  "androidx/camera#camera-view/1.4.2": {
-   "module": "sha256-yNV5Wi3fHaqfVxq6ZnkBVtp6c4HxkN/vaP4AnNwx2TY=",
-   "pom": "sha256-qBkc1ByQB9/MaXcrl0SaZqyerHlmRBO/J9vrFrkDVPg="
-  },
-  "androidx/collection#collection-jvm/1.4.2": {
-   "module": "sha256-qtazU2wPDlcKpzPVFB1w+mubOt03D3OjEcpMpd7iVEg=",
-   "pom": "sha256-rbs3nisWDwjmPjQa0Eu8xwM/bYaOxRrBHkM0ZCpOOe8="
+  "androidx/camera#camera-view/1.5.0": {
+   "module": "sha256-ZLCvr/+u/yq15/qKrWtRgnXEcl/2f4rbRtVN3lt0200=",
+   "pom": "sha256-+/UNGGNU20tyBevPlKHPnsvDA88Yp5lVHr+ue6WYTFQ="
   },
   "androidx/collection#collection-jvm/1.5.0": {
    "jar": "sha256-cLNZJOS6vN/6N9Dlde4DnFai2XEjNCYkxItgMjNwQ0E=",
@@ -109,9 +104,8 @@
   "androidx/collection#collection/1.0.0": {
    "pom": "sha256-p5E6UnWtaOVV0mEuvowUw2exU+FMpIoYcqZImQIOVO8="
   },
-  "androidx/collection#collection/1.4.2": {
-   "module": "sha256-AybSz1rb5ZIxKBDKH3HGwMww91PEPwfHQCNht4ineEw=",
-   "pom": "sha256-TyYVoXrqz+EraCmCFKGfKhnGjGbVkAdb27+2WevOK38="
+  "androidx/collection#collection/1.1.0": {
+   "pom": "sha256-Z+kGbKSs/cbjzFCCk8MboDmAV/8Rjk9wseGBPJo0VtE="
   },
   "androidx/collection#collection/1.5.0": {
    "jar": "sha256-9f+49GHEtdbyiDoscEeXd3OzHVsj7wMMBXUUwMns60c=",
@@ -121,44 +115,41 @@
   "androidx/compose#compose-bom/2023.10.01": {
    "pom": "sha256-brBsrckwx2qUp+PRzAYIkCdbYUJ7lpM9YFT09kHrGeE="
   },
-  "androidx/compose#compose-bom/2025.08.00": {
-   "pom": "sha256-+sb2/Y/ARuPaRFSUmDd06HRrVxk5JUsWbPi0u1AHXm0="
-  },
-  "androidx/compose/animation#animation-android/1.9.0": {
-   "module": "sha256-rEBAoAP5w5+e++8m7y9vqfXVOmSymdKCcRSdbpD+OyM=",
-   "pom": "sha256-++2hTrXh08XBL9Ej/Sgk3LaepVMGLiCc0/3pBCPXLTI="
+  "androidx/compose/animation#animation-android/1.10.0-alpha02": {
+   "module": "sha256-UxtYTSo4nmOLcW7ly/OlNtInBxMgaz8fLqM8tXkM4PQ=",
+   "pom": "sha256-wc8B8wV5eOz5LGxu/XVI2Ko3t+eH3v4nv6nDYGQQBcU="
   },
-  "androidx/compose/animation#animation-core-android/1.9.0": {
-   "module": "sha256-j0lju+1WvrjfiV5x6InCPCWINRi2ziGSqJXDDp0voDI=",
-   "pom": "sha256-/xIFXkW6nEBKgBPTv8O5uZOjBxWRO+ywiFUHSOyKTlU="
+  "androidx/compose/animation#animation-core-android/1.10.0-alpha02": {
+   "module": "sha256-56x3twE6vkluM69NsR0x5aZoBpUx/GINiQDa2wz/1g8=",
+   "pom": "sha256-J3IJnsalg4SxoZ5l+3vSBwTS1AsLjel6NTZmMMXObEA="
   },
-  "androidx/compose/animation#animation-core/1.9.0": {
-   "module": "sha256-TGyOqOV3NJnuq0hzNsCD9r2WaZdSCyCPBWkf1wCwUqw=",
-   "pom": "sha256-q+kWiYWRTtlN/zos2X/yWKHE0yalM8Cgv3hv1pZ9RjI="
+  "androidx/compose/animation#animation-core/1.10.0-alpha02": {
+   "module": "sha256-xSfNN9DK5C9TR/v5X6WQf28fxL++JBwFirFFo3OxTWo=",
+   "pom": "sha256-iNzlxUyc3QkqGKY/hOFLe1IQDdfE+tooMKluXZd77TU="
   },
-  "androidx/compose/animation#animation/1.9.0": {
-   "module": "sha256-G+NKFCc2IYbQtasv7vgF+xUjJ9Jj7cJ/QKHmN3wE7O8=",
-   "pom": "sha256-6f9yAbWa5pa4p6hnGwYzxHssrmnyQQjkR5wawe3tQhI="
+  "androidx/compose/animation#animation/1.10.0-alpha02": {
+   "module": "sha256-46iluWMsusArlWHw/Rlol1qriV4jJFGGaGdJKl8z924=",
+   "pom": "sha256-qCFXJ6fkhXUT10cwvNmOWQbv8kZt1EMTB4JTc7JxONs="
   },
-  "androidx/compose/foundation#foundation-android/1.9.0": {
-   "module": "sha256-K3zjyvaZuBaEZKw1t3zoinCL7kpuVJ7SvDzI/jNCsBk=",
-   "pom": "sha256-hB5aj58cRwB45sspo2RTPC4SW+rmrmK9ZKYALBkOiNQ="
+  "androidx/compose/foundation#foundation-android/1.10.0-alpha02": {
+   "module": "sha256-PP+CuYcrzSh6MulLSP5j64UBNIvYgsIv+4WQQKTT78I=",
+   "pom": "sha256-JPMOIfPRBRz018YgsdEpcdkV0idBnNTrJNFLcnoPoys="
   },
-  "androidx/compose/foundation#foundation-layout-android/1.9.0": {
-   "module": "sha256-754krRSjMooEnUrD3ipxefs5Z9Df3oD9ZAlU7OZUxgU=",
-   "pom": "sha256-Igpy8lD8ofWiOs4oEGTvOJLfwKa+TebwWk8nOUy8jOk="
+  "androidx/compose/foundation#foundation-layout-android/1.10.0-alpha02": {
+   "module": "sha256-ogvU9pFPwOfIPPDp2j7uJPUaqXiAGZzKoZnkE/wpsEI=",
+   "pom": "sha256-0AKgdknK8hR0SrQ3Twa+F64pjL4VIjLlfmE0gPALd5k="
   },
-  "androidx/compose/foundation#foundation-layout/1.9.0": {
-   "module": "sha256-hUa6IaFTI3QY4P8IB+SnzCCpOPJwCRhlcgg+a1x8xM8=",
-   "pom": "sha256-0VX3Oiu490VAfCn3q6vMPLOd7N7JWIbsV4ukLW6RsX0="
+  "androidx/compose/foundation#foundation-layout/1.10.0-alpha02": {
+   "module": "sha256-BKn+fcV0JLJjx05pkFSrPySdAN9Whcc6tZgosILMF9A=",
+   "pom": "sha256-+GtY2UVcAKyUfA/vAPxZx/3waiFZyMtDvgECc5h99jQ="
   },
-  "androidx/compose/foundation#foundation/1.9.0": {
-   "module": "sha256-AKGusxFEb9AE8/ZvwyBJtTzm9rNTSThautPnuBEgYLM=",
-   "pom": "sha256-p0ATLUDh6YmepIlAH6+vwtoiFurfnbjWQLrekHwS0hI="
+  "androidx/compose/foundation#foundation/1.10.0-alpha02": {
+   "module": "sha256-6dm7XVcXNvIv+Oe7Dsc0cTqQTA3InB2tCl4RI//mb+A=",
+   "pom": "sha256-Dw/N8UWc8Holop9aypV6bI9zuuDOacqDdJ9DdZns/Zo="
   },
-  "androidx/compose/material#material-android/1.9.0": {
-   "module": "sha256-vvM9qwB3ZG2D9ltCZCqavA97UsZQu6+DYs2vK8D4ncE=",
-   "pom": "sha256-ET31kfqjlXHDSik5SQJDpyEMUD9Hy80a5wMPEgScjn0="
+  "androidx/compose/material#material-android/1.10.0-alpha02": {
+   "module": "sha256-O1Yx3h9BZwc3RfX5KSnt3C6xEGDU6thsevZmMIRqtSA=",
+   "pom": "sha256-CpXrOVhrZYcvigEdGrWeSqPsMhTBfk0Q8tFfbG5ujHs="
   },
   "androidx/compose/material#material-icons-core-android/1.7.6": {
    "module": "sha256-eietGojQmSEqfhomiis0BXeFUrAtAgvl8Gprn2o+yUI=",
@@ -176,145 +167,151 @@
    "module": "sha256-7NczNuE23rRe267g3qEPelSQHh54FcS9FicJeXmJN4M=",
    "pom": "sha256-rFSvA/qAXWNsC/pFi+Fqw1mL+7NtvsGA9loGGFA/o70="
   },
-  "androidx/compose/material#material-ripple-android/1.9.0": {
-   "module": "sha256-6N51S2+MPtoeDDoo8DOTmI8AhBAs5G9ixymCFmoNRQ8=",
-   "pom": "sha256-aHsLj0Rt6PuuAlQnd4fHmS97Jx0q8L6quIWhw63mFuo="
+  "androidx/compose/material#material-ripple-android/1.10.0-alpha02": {
+   "module": "sha256-6EjsDGBn938s6+yIWUHLK1tvoGue5QoAvyDcghr3nhM=",
+   "pom": "sha256-7xa/zXOnqj4BFO5ifw//A8WUkDrGUPy9U4HbzCl09Ik="
   },
-  "androidx/compose/material#material-ripple/1.9.0": {
-   "module": "sha256-oKgJz8sq1meHWg+xp9WiR6LHmL4hmmE9bTgPkQmRfWs=",
-   "pom": "sha256-94el5l5DOSH6n94ubC0YLplZPvbri1ZzeXdz0EeGYPo="
+  "androidx/compose/material#material-ripple/1.10.0-alpha02": {
+   "module": "sha256-wCm5JfQzftLqOZNRJqQGq9/t4XjSNByRF7p5MRW3HLs=",
+   "pom": "sha256-mdpvCUPWCPH7+qCjK1lIdkz4Eo9LN0yVyr/AcQooZN0="
   },
-  "androidx/compose/material#material/1.9.0": {
-   "module": "sha256-O/jQkNeWTPSqdv0zaSqB6ugCELhqj0TbC0nu0XqINZI=",
-   "pom": "sha256-YQBLeEFnNuezrjOpOGHfwnDGlgzHjIfsDydWMDhq/u4="
+  "androidx/compose/material#material/1.10.0-alpha02": {
+   "module": "sha256-Sqv/gBKfR8sUndL3CHqtFUL/Bi+rE92KMi5nX0lPYNA=",
+   "pom": "sha256-g0y2xrZg4ZUewQEcCLjXP4G7/vEDMEBH1WatkotAIrg="
   },
-  "androidx/compose/material3#material3-android/1.4.0-alpha17": {
-   "module": "sha256-g84IgsczKm9ZhI7eugrJEuGR9ls2ShDI/d4eqNL19Vg=",
-   "pom": "sha256-yKojUtckPGMkVzZio8KCgc+WI3DMnkK6+tLUl/3hHDo="
+  "androidx/compose/material3#material3-android/1.5.0-alpha03": {
+   "module": "sha256-ehUkTDklXh3NjpLZQl0VEai+D75mv+iEF437/g7uaBo=",
+   "pom": "sha256-OZcb9pqD3bZfTWgEShiiaObEoqXaGIydXeXym1/zlYk="
   },
-  "androidx/compose/material3#material3/1.4.0-alpha17": {
-   "module": "sha256-BpS+LERvPJt8guEHHRU9y1DX+3D/dcx3RRhv/jmQcJ8=",
-   "pom": "sha256-gAEEDxO2I+xq76UuDFHQRhPiJei3icp7Wchc6ZfOr9k="
+  "androidx/compose/material3#material3/1.5.0-alpha03": {
+   "module": "sha256-XbyzztGdDT4somU/Ovc91N7NpEybIHAaauOElhEeE5E=",
+   "pom": "sha256-DQwIPGshVKzETJ+qOn8hSjIjDDfelDhOl4c7p3e1pEE="
   },
-  "androidx/compose/runtime#runtime-android/1.9.0": {
-   "module": "sha256-FFNfuuNuQ2nFTviGqKoRKnFDQ3gnuPV+pSYtLjBAOn4=",
-   "pom": "sha256-Eool4qfv2S15nef/DucSXp2Phr3bFh2CD8r23uwS9YA="
+  "androidx/compose/runtime#runtime-android/1.10.0-alpha02": {
+   "module": "sha256-jeIbMCYbxd7uaXKV30trqvG94vSZO1jvOW8J2v7vnxs=",
+   "pom": "sha256-QSWMFUOPXCWiDfhHvtA9W2/xOMqU9CjuJ3M3E9Qd4oM="
   },
-  "androidx/compose/runtime#runtime-annotation-android/1.9.0": {
-   "module": "sha256-ZfeU3+3Gv7BaddkgIuYj2bYmYWu6+togy4VOyR1wBMU=",
-   "pom": "sha256-wtjL2Oy+/f0ZPNPcaKPQMIZUQ1TFhLgMgUjJfxMGg4M="
+  "androidx/compose/runtime#runtime-annotation-android/1.10.0-alpha02": {
+   "module": "sha256-TcwCcSeT+XhBZSymj360C1m4mGVAVkM8vEwKfYScoqE=",
+   "pom": "sha256-Wy6AVIHF1EcIObuUSrekPSSxoGFJcxXfQwldFzf0seM="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.9.0": {
-   "jar": "sha256-mJstoov1unlmwIyi2z9IpgfmhOSrT/DegOnNXsZjwHY=",
-   "module": "sha256-BwRUw9jx/YX9sCztcMXdVbnJUGqfHJYwmVrWtUhbweY=",
-   "pom": "sha256-kTdIOF0hz/MrNeJZUR7w4mo4lt9+4P8Sv2rGEOreq2A="
+  "androidx/compose/runtime#runtime-annotation-jvm/1.10.0-alpha02": {
+   "jar": "sha256-+J3ai81zh20PwWVohEsr15RD7nymKBCHTSXH3Ko5S9Y=",
+   "module": "sha256-mwZCtAAy0N67h6yT2xkDq1ZKGKRV88D6Grs5HkjbjoY=",
+   "pom": "sha256-ixa8HqG8h7r1MyX6XjrpHTwd05OXhNbnibmK67Q02I0="
   },
-  "androidx/compose/runtime#runtime-annotation/1.9.0": {
-   "jar": "sha256-pK1OsROagHN3VbPdt9qZNpf3WPZVVIbW6q5Zy43KGdI=",
-   "module": "sha256-aI/PepDHx6su4gF+reuc2inzWuF+aq3sct/QdA8C5iQ=",
-   "pom": "sha256-0Vin/5qk2CFOCF+dXHndAAKjLRgWoCOqn6omucRtg6c="
+  "androidx/compose/runtime#runtime-annotation/1.10.0-alpha02": {
+   "jar": "sha256-3Ul5tuLsjxreVWN5Zdh17TkOq+EdEXoKDJlT3EWopUs=",
+   "module": "sha256-WaLtLSbXaW/VB4jw18YJ2RaQYWGKJCXqHD2u2LJCuUw=",
+   "pom": "sha256-4pkcGu67hSz2y5WHMKpoo2zH8wzOfQk1I7BdQozk8kc="
   },
-  "androidx/compose/runtime#runtime-desktop/1.9.0": {
-   "jar": "sha256-rmV+QzL7cvobQ3zlyqSGxrSl4XWIqu8CZ6qSkYu6dFg=",
-   "module": "sha256-vVE7iwcDHUB2Y2i/ILOSanNAU3lGxuhXJK1pknOn+g8=",
-   "pom": "sha256-4ybvc2sUSnnTBXjuMcSiY0F1U5tcMyZPBcmrxvpl0fo="
+  "androidx/compose/runtime#runtime-desktop/1.10.0-alpha02": {
+   "jar": "sha256-Y/LJX8tkqQNw0GTS/DLn2zbgRLbDlHbFGaNXnId65zQ=",
+   "module": "sha256-QGXTTzm9BY6f+NNzEOUyqWoKlW/JVpxUbXgfW2KYs6U=",
+   "pom": "sha256-z3uBraGleRqLkJ5QePgi2PzvjgEA9Tnd7/yQUM4ZmoU="
+  },
+  "androidx/compose/runtime#runtime-saveable-android/1.10.0-alpha02": {
+   "module": "sha256-41uYLJKlgAwj4TEEb9ytXx2/+BsPHwtU/Wna2C0DK/o=",
+   "pom": "sha256-r1T88YT6a4S3qs0K1KzI1/GUCOd6nU2sSgogO+EHHgw="
   },
   "androidx/compose/runtime#runtime-saveable-android/1.7.0": {
    "module": "sha256-FPU88sgBBcde61vxmQRDmtXfpDJ93ZRIKdy3KDraCWA=",
    "pom": "sha256-NB5w5ZLSQyjAvfAz9nk5Wz1r6Ps/T/hh2GBkvUrZw3E="
   },
-  "androidx/compose/runtime#runtime-saveable-android/1.9.0": {
-   "module": "sha256-l01ZfsLMOoKXuML/1fng9OaGDQ65YlhitgVZiKXOoFU=",
-   "pom": "sha256-1e/W0nL2Bq1SPqNbgexBKoDgqiBiqzEYGwGAt6zNrrA="
+  "androidx/compose/runtime#runtime-saveable-desktop/1.10.0-alpha02": {
+   "jar": "sha256-7ftTKziJlbUUeTa5NCk21PICyLtwsQIrYlHTZWgMeQk=",
+   "module": "sha256-PX4ULbHGSQT7UGlT4ArdaXH9tShzqihB4+M4UWdW4AM=",
+   "pom": "sha256-0YzoLuFr/Tax0JJG2RVvpDIZ8GY30OmDV74JKZfQjRQ="
+  },
+  "androidx/compose/runtime#runtime-saveable/1.10.0-alpha02": {
+   "jar": "sha256-vvpS7a+Zhwd7Z8JgQJSKis0+g1JvKuL2k799+/MJxe4=",
+   "module": "sha256-USvslcRIDPAQPMBwKMuZFWpiXXAyO/Y3K6OBCgDjhZ0=",
+   "pom": "sha256-XXF4SBMwKhU9j2hOq75AEdSX0bGikbjM4umUidvLxn4="
   },
   "androidx/compose/runtime#runtime-saveable/1.7.0": {
    "module": "sha256-V096AtKqST7Zo0pfOFZyJm6XS77qNQMnRU6gCL3S7Zc=",
    "pom": "sha256-UG3TGS4UUkxsHClvNFl7hGoyZPqtF820AuHszCJNDko="
   },
-  "androidx/compose/runtime#runtime-saveable/1.9.0": {
-   "module": "sha256-dWS0MU7dgdDxwPp2MH9HPDl7Y0hWIdPO4KKRiwUvJS4=",
-   "pom": "sha256-hqVscAR77b6wjyPOhtoJ3LR38J+MUjnvp5CV4uzgYLM="
+  "androidx/compose/runtime#runtime/1.10.0-alpha02": {
+   "jar": "sha256-ffWuaiFMSn8Px0JR81QOUS3cmM+FCc9jTFETAuctXl0=",
+   "module": "sha256-Xp/T4NnGgg77cy6cgrwVeUaM/Az/UHyz5bCqJBTMZJs=",
+   "pom": "sha256-e9GQE39x3fhf/ntB2Eu58wykX07LDx7tM3k8pd6T/Xo="
   },
   "androidx/compose/runtime#runtime/1.7.0": {
    "module": "sha256-e5NRsP9t+SdtAtQPEnZa5Vv1xt+4/430x338oTj7n8E=",
    "pom": "sha256-eUHY/NaDVXGG0vU8gXPDX3GqrJ1OZI6a6x7cS5L702E="
   },
-  "androidx/compose/runtime#runtime/1.7.1": {
-   "module": "sha256-vm5K+8Xjvo8ktfHWAsu9OvRt4mKT1ievVsQg+kQN0KM=",
-   "pom": "sha256-AZRQeUquDM7bwmE95QF6n0Q/h2IjogGsSvDcU44bD58="
-  },
   "androidx/compose/runtime#runtime/1.9.0": {
-   "jar": "sha256-U49WTk7EjPsbe/Iid+RV3Zhfo+7rkicTPavyHNdLA98=",
    "module": "sha256-sR6bZBtlR39obhm0mdqkNbr0INE7t56Y2wXsAYktsi4=",
    "pom": "sha256-0vrrNhehR8vOsH6B2tI8+wHi/QiJ3hO5kJWQChpe030="
   },
-  "androidx/compose/ui#ui-android/1.9.0": {
-   "module": "sha256-HfKPt6GgXvAJYa88aH7cO+2kVo16XUM0U/zUboWmlpY=",
-   "pom": "sha256-53Zwewv+BWhnw6iLmta5Q5QjTco4XO25oVfuvF4Awi4="
+  "androidx/compose/ui#ui-android/1.10.0-alpha02": {
+   "module": "sha256-ioRgDzx8bEj/ZTExiQK47X4wyfKyo4FrnrwA/4GczYE=",
+   "pom": "sha256-wRyk3UZVAsRi015EUaq99HIj2LU4v2xU5oFaAqYINVU="
   },
-  "androidx/compose/ui#ui-geometry-android/1.9.0": {
-   "module": "sha256-aZZQtgRwbSzX8J3zdcAYGxGtwPsXDBOfgoc0tN2n+aM=",
-   "pom": "sha256-f3omF3CXHBCJyE6r45Du96rzjYRMJrBoZbQmhrKxj5I="
+  "androidx/compose/ui#ui-geometry-android/1.10.0-alpha02": {
+   "module": "sha256-E9IFjD8A2H5du2p2NjmTxrgE+phUudGqOPvOobfrQdk=",
+   "pom": "sha256-mQmSuCki+TkllBMFk7F7h/aSN4Zqij1zqciDbRVVy+8="
   },
   "androidx/compose/ui#ui-geometry/1.0.1": {
    "module": "sha256-4v6ktWj/k+NAvEsYyKPCqbr98+EhDZ7TADbB2YiL42k=",
    "pom": "sha256-a8eueqmlaUSxbzq4pWXDMtMHt5ZHH2wPUepXvtq7wgg="
   },
-  "androidx/compose/ui#ui-geometry/1.9.0": {
-   "module": "sha256-Ol2oKNXBCPqmPNstY4hQ9+mp4PsAcbLWtSmOdvuWzp4=",
-   "pom": "sha256-mzsyxQeXyvOBV2LDEVTMzTBGBVFVkB9wAIkP+iJMq+0="
+  "androidx/compose/ui#ui-geometry/1.10.0-alpha02": {
+   "module": "sha256-AiPXNmXlDW6hB+9ioA1Tf4pe3nwydNq68W14pGdeFG0=",
+   "pom": "sha256-Yak0lTT1DQ2VEF+PoAl5YVAdB30p8+r0SIflaa+wQW8="
   },
-  "androidx/compose/ui#ui-graphics-android/1.9.0": {
-   "module": "sha256-rUtsPnHtVnj0eiEUGx7i7hTLunqBJT8eYzq5nrazz98=",
-   "pom": "sha256-ATUdq9Dp8ZdXhv4B4tFnnJwp3nvSmuztSGTi6Br1OK8="
+  "androidx/compose/ui#ui-graphics-android/1.10.0-alpha02": {
+   "module": "sha256-4H9+cqYkjNAc4M3RP8Qjf8PuDD3Y8kNxzBOYFOiSX6o=",
+   "pom": "sha256-hy2jlkECSph/OJxFLBlJohXSbzQuP04ErBFxuxJ926I="
   },
   "androidx/compose/ui#ui-graphics/1.0.1": {
    "module": "sha256-rZzkDe7HIbiYjEOrhH2APQC+6Ixnz8g43uVlaR8125U=",
    "pom": "sha256-GONZWSUbahn/IUhSZDDJtpPpDm2Zv6ebCEm9lJ1e5VY="
   },
-  "androidx/compose/ui#ui-graphics/1.9.0": {
-   "module": "sha256-P/Cv0TWZSKgT5FzbWaQt6c+upUvuczNaa3fk0m8Bmdo=",
-   "pom": "sha256-Xkbru9aLu/zs2TAo54TODb9vX2giQ18AjK6SUcAuKAQ="
+  "androidx/compose/ui#ui-graphics/1.10.0-alpha02": {
+   "module": "sha256-vzk/zu/8gIlTyqfE0/kIMrA5CXmESYN7OVkYimzkeyM=",
+   "pom": "sha256-C4+t2rogzASzPoTTK49Cn5/nqIPXp2Niq75fjZ+aTn0="
   },
-  "androidx/compose/ui#ui-text-android/1.9.0": {
-   "module": "sha256-w+Mv1wEVXq9qNr5D2nT6ixw6jSAWWrIGrjfjg6/o40w=",
-   "pom": "sha256-eAanxWj2+1dtbWpW/fyh1TPUKt6AErab0T7JoeSiNV8="
+  "androidx/compose/ui#ui-text-android/1.10.0-alpha02": {
+   "module": "sha256-OUDJtZQ98+nGrIfEKlxZNx2yK7gugoJC/tDf+vaZe8k=",
+   "pom": "sha256-l5zjUjgcA3mGneQtTb/MHKj5EPZueaKG64OF7x68HDM="
   },
   "androidx/compose/ui#ui-text/1.0.1": {
    "module": "sha256-Q6HslNPOzF870g8cU1UasDoLpyivGHGnS/I5xBh5Xxs=",
    "pom": "sha256-sclCzOWe1DTUcgZ7yUk4f7XLxgJ/dAsCWQzrjggKgbw="
   },
-  "androidx/compose/ui#ui-text/1.9.0": {
-   "module": "sha256-h83CaiLKMA5JPvaDPxNLTox11RnZceSiYJD/Xxh5Z4o=",
-   "pom": "sha256-hUeyu5QacsvjW3UCb5d8KEwaekjwL+21fLmw9xJKrhw="
+  "androidx/compose/ui#ui-text/1.10.0-alpha02": {
+   "module": "sha256-afLb3eGGlPoKe0FtUKhmv7jqg536eRLHitfCO0/miBE=",
+   "pom": "sha256-osaDJugjuhY17VLjxqSrwU8bWd7/Gp8hLcpuEzZ6xd8="
   },
-  "androidx/compose/ui#ui-unit-android/1.9.0": {
-   "module": "sha256-8+6abl0/tTi/WVPkVtk+9V4GDnCtSt14UTGcPlK+tG0=",
-   "pom": "sha256-nODolEkBGGZ6qJH3i+NwUrs5rhLP6irv3YNxBl0aGRc="
+  "androidx/compose/ui#ui-unit-android/1.10.0-alpha02": {
+   "module": "sha256-YEhGgwKdoYR8hM4qD/ISsFzSovXmLhQXkK4q/Nb7/sE=",
+   "pom": "sha256-sQy/QACT3QfDwobTX6jqCjxyZZS0D5EqHt/vF2IPAyY="
   },
   "androidx/compose/ui#ui-unit/1.0.1": {
    "module": "sha256-PbEuW0fW9tqR7Ub+uQL+URKCyEbk7xr/u5FHefprEII=",
    "pom": "sha256-jrCYEDVgGvGhTFv4p/Ae99S0702VciEhxhF/o9CO7lk="
   },
-  "androidx/compose/ui#ui-unit/1.9.0": {
-   "module": "sha256-Rkp5SVWGKHDK348R/uxSFZm5Zbfr467dqckITMCQros=",
-   "pom": "sha256-J80XLbz+/pI2nS+yT9IjDHega/0BqZ4RGv0RU9DXW9w="
+  "androidx/compose/ui#ui-unit/1.10.0-alpha02": {
+   "module": "sha256-Lewkic3jdHZlTkkic1znn41gAtIQY9xIrwfon2nVtU4=",
+   "pom": "sha256-ZHSoy+z1Tw3HZ42GGuG2JfVP3/HH9NhfgFtm8bvFq9s="
   },
-  "androidx/compose/ui#ui-util-android/1.9.0": {
-   "module": "sha256-ZhPddnDOooqCkhI3SiQ8OJqRSlcYPh8vnZ3kewgOF/0=",
-   "pom": "sha256-Uja6w+dKIPwyrNceSc3TIiZIPXL5NnJtjKZJtsDHfwI="
+  "androidx/compose/ui#ui-util-android/1.10.0-alpha02": {
+   "module": "sha256-kxRoXMOZNt44j9gxWnP/N7mL3FqExkCGbvSodSLmUn8=",
+   "pom": "sha256-cduQysKr0wq3G0BmGm6vkADSzUqeJWzhZFo43zHhvXQ="
   },
-  "androidx/compose/ui#ui-util/1.9.0": {
-   "module": "sha256-oxq1OSFs/lYIYB28LiX4Oo4RBFbbDimOydbu0jfVSkk=",
-   "pom": "sha256-OQljCYjXL5lJLQYjuh7a3Ecr2qBRagglzo9Kb0qtYoQ="
+  "androidx/compose/ui#ui-util/1.10.0-alpha02": {
+   "module": "sha256-dUnqGMMoqMiLslVIjcTRDULgIrkfFCKBYuAyrhZMj7g=",
+   "pom": "sha256-5YqbQ/Bdn8b8mAsKfWHw4zkZGsRUhDPeqfKDKc3MeD4="
   },
   "androidx/compose/ui#ui/1.0.1": {
    "module": "sha256-VwMaasm2DltWeS6/XN5uFoEv9WbtkZDL0YiwC0bBN3k=",
    "pom": "sha256-IfZaw0n3m8YNhGbQ64DNBj8YUvRMrKShyfN8GandvWY="
   },
-  "androidx/compose/ui#ui/1.9.0": {
-   "module": "sha256-g2Do9FmCAXSCn/5YV6pF2tQpeGpgEo+DwsQH9eWCDOA=",
-   "pom": "sha256-uSP2kBIm0XSl5TmJOkw4WEdKTrOkpujz6WbL1H/iSgM="
+  "androidx/compose/ui#ui/1.10.0-alpha02": {
+   "module": "sha256-K8VXkfA40ZvJ6YwfYM9Ir5ardwlH+0CKMBP3VHIGLKI=",
+   "pom": "sha256-fODnc905COpkPfxK+iqETH4y4p2SVipIbYx871M/eyM="
   },
   "androidx/core#core-google-shortcuts/1.1.0": {
    "module": "sha256-UOPdyUI2kQ5hRYijrCmm/XZbg526DMWDmkmNMYKX+I8=",
@@ -350,13 +347,13 @@
   "androidx/customview#customview/1.0.0": {
    "pom": "sha256-zp5HuHGE9b1eE56b7NWyZHbULXjDG/L97cN6y0G5rUk="
   },
-  "androidx/databinding#databinding-common/8.12.1": {
+  "androidx/databinding#databinding-common/8.12.2": {
    "jar": "sha256-Zsq4JjnawPbCQzRkwJOwdNYIxLuIfsOKm4vErJgSZzI=",
-   "pom": "sha256-I3cyzgBWzFr4YSA9p50Nx1brCcEK14UzGyuVRGUJFmE="
+   "pom": "sha256-IxqdnVoiRxDb976WreteT5OftUso/4dAEIBqRY67tmo="
   },
-  "androidx/databinding#databinding-compiler-common/8.12.1": {
-   "jar": "sha256-o+dFbIJsd0oAoT6zbpcBjhUD42wWdNBWgTeyf32bDus=",
-   "pom": "sha256-q8tozWMbz7Xglf0QFcuuEwwGiD1Flx7zJjVDrvMJSNc="
+  "androidx/databinding#databinding-compiler-common/8.12.2": {
+   "jar": "sha256-WEfXDfMxTN6jNCKHnfp/hUTdtLL4grlJQkkgaUa/jDY=",
+   "pom": "sha256-ix1W2wKuLkeXMlNldjvURiw2g/UJD8wySLWi/OivszA="
   },
   "androidx/datastore#datastore-android/1.1.7": {
    "module": "sha256-Zp8mla3Vm6tgTcUJCoeeQWPd/1UO91oSmMTsIlDIN/k=",
@@ -408,30 +405,26 @@
   "androidx/drawerlayout#drawerlayout/1.0.0": {
    "pom": "sha256-2mczQlqD9c6FCHj6cgEII0X+18Zo3VhVD90ZwDlsb6Q="
   },
-  "androidx/exifinterface#exifinterface/1.3.6": {
-   "module": "sha256-Xp/YTKP9O3cG9oVvpDgxB96Gdr98QrfUuBCJSUFNYgE=",
-   "pom": "sha256-Wc/lvZhQbCdhe3eBQ+sJprmGpUF6CxsP2Lh16qjbS6s="
+  "androidx/exifinterface#exifinterface/1.0.0": {
+   "pom": "sha256-7hXMtzn6ircuSGSeU6Pe8O4tWhEHNgGOeB3wBDf78rM="
   },
   "androidx/fragment#fragment/1.5.4": {
    "module": "sha256-rzJggI3OtlMu/C1yFb5Fhywkppna2n13v/c4zjuFp/A=",
    "pom": "sha256-+MoYd8ZuZCxVSQfhzlpJOol8opJwyxniu21CS6Q7bJg="
   },
-  "androidx/fragment#fragment/1.6.1": {
-   "module": "sha256-bXthnLEipKiiCSCHHbaohvOIQ/adLqqVISccLAi2NqA=",
-   "pom": "sha256-p7ITPxYF5+mMFRg27BYoyPBki4FWt3Yx8vIZbiTNOzA="
-  },
-  "androidx/graphics#graphics-shapes-android/1.0.1": {
-   "module": "sha256-mlUIyvAtePzycpOU6X57J6Q3hic+F8y2W/jhsApZgyQ=",
-   "pom": "sha256-gd57zIVJCE0QTVrzOxIPk+ENRUJKFaRUz6HyQwSqTRE="
+  "androidx/graphics#graphics-shapes-android/1.1.0-beta01": {
+   "module": "sha256-617XHLgErDer6jTJUEkC4ka4JiVEYDRBfUXT+kYyx64=",
+   "pom": "sha256-/fmlS/QuQDfMEdQfL9/ab0vbkC3UZFl15h27qqo86fU="
   },
-  "androidx/graphics#graphics-shapes-desktop/1.0.1": {
-   "jar": "sha256-8wXB4aw+t9IOVFUPSOB7VqlpUUc90/57uJE+0M06XpE=",
-   "module": "sha256-0lI9c6u+Lx54cQatTh96zuMKfGI3D4W7TXgnAPD9BwE=",
-   "pom": "sha256-8cK2TcpMcwYnX0QhdnEnQOsCG3ivD4oxbFd75j3rxuc="
+  "androidx/graphics#graphics-shapes-desktop/1.1.0-beta01": {
+   "jar": "sha256-0SkQ2pDIFlDkv4iTRkUuPPtBnYfIRG8q2xIprRfzXxA=",
+   "module": "sha256-00zRNxS3g+FiwL94MuEXJ8mBvHp7pjKgbfnx4qBzygA=",
+   "pom": "sha256-FT1DaZpouHwbU02IR37GQ3ayrCEFHNxIeTiSV1nS86g="
   },
-  "androidx/graphics#graphics-shapes/1.0.1": {
-   "module": "sha256-LX9tVQQimfnE+EeKoJS8QJmjRpAnef8wkf7R38K2L1M=",
-   "pom": "sha256-drUM5mT6RKSxZUIIHgiJkc8xaubnI6pM0BpicZ8aiic="
+  "androidx/graphics#graphics-shapes/1.1.0-beta01": {
+   "jar": "sha256-Hf8xezsVvYb5AwOIOmWzxVtLHk8TYPfYB4QUkWMWpHE=",
+   "module": "sha256-qlt4/UMD9X7vCUvcOA7mlQDq/aBiXMHi2MuMFMPiBrk=",
+   "pom": "sha256-rHcW+lOL15LZHsGqbL2npQlCUL+r4xk9h2JM+iqitYg="
   },
   "androidx/interpolator#interpolator/1.0.0": {
    "pom": "sha256-DdwHzDlpn0js2eyJS1gwwPCeIugpWSlO3zchciTIi3s="
@@ -439,107 +432,187 @@
   "androidx/legacy#legacy-support-core-utils/1.0.0": {
    "pom": "sha256-j9CTAIs+58BuUseNoq+YCntHtpuWf6kdrXr0ZvegCjg="
   },
-  "androidx/lifecycle#lifecycle-common-jvm/2.9.2": {
-   "jar": "sha256-N9ibIQHwdKxsJgkX2rsYVgdkXuIAqjAYx8W95w7c8YQ=",
-   "module": "sha256-cjad+SZiA6QqezjE5J9n5ueWL55I4ihiftfvRmsFFIE=",
-   "pom": "sha256-jQ3Ks2SXw0q09G3Hm+cCWsQDWdDUK/SL1pqaa6FzQnI="
-  },
-  "androidx/lifecycle#lifecycle-common/2.9.2": {
-   "jar": "sha256-x6boNdoHEtFe/q4Nct+R5mMQQt9Pzw+cIM7KdAY4xoU=",
-   "module": "sha256-SDP4jjmhvSZO1eoYciAj6+UedLGaBBEkaqPXQOFukIE=",
-   "pom": "sha256-bLkiyxFc6PYeffjRkl4tHTDvPP0I2G7Tl66qc32V+S8="
-  },
-  "androidx/lifecycle#lifecycle-livedata-core-ktx/2.9.2": {
-   "module": "sha256-ZApi77nfhfLeAtdH86Xd/QAUO3aLsBpsystkaV/4+f0=",
-   "pom": "sha256-0dHPDKaLTd9SZ/W84NSjmdrkw8NsWzscq2UPrqmloY4="
-  },
-  "androidx/lifecycle#lifecycle-livedata-core/2.9.2": {
-   "module": "sha256-2UWsrRwE0xqEYbIPipugShrUYHw0FNOvKrR3qdSB3QA=",
-   "pom": "sha256-4cKZ/fWjnbpVX6Z3hRnMnQAXrsGfwVYKjKsCqzrmEsU="
-  },
-  "androidx/lifecycle#lifecycle-livedata-ktx/2.9.2": {
-   "module": "sha256-TzGcyCdaTHzV2rEfiAmee/u1gwNr1QSwXv+pWpFv97k=",
-   "pom": "sha256-uTHD28nYnwHIFTbAjJwiJKrimt9Tc4dNh1rwB7ZBlIc="
-  },
-  "androidx/lifecycle#lifecycle-livedata/2.9.2": {
-   "module": "sha256-KXXzp121pVX+0Ku3o8ZgbjC+BZeEqHCyVLMqYqvZvpg=",
-   "pom": "sha256-Br/AH3BfSw+aOxDUXSMD8/V++gNO37uRG6uACJK62Ps="
-  },
-  "androidx/lifecycle#lifecycle-process/2.9.2": {
-   "module": "sha256-sLST7Nw14vme9f3lNAYMPQqe70YGocxMeMY+p5Nje0U=",
-   "pom": "sha256-Q0y5BeqcHXkoyHKoXddkfoh0WfdYo+mPIoExXu8f0yk="
-  },
-  "androidx/lifecycle#lifecycle-runtime-android/2.9.2": {
-   "module": "sha256-Q6WFnbJfEuIKRFa3SRBCVFNV/iONfDbHqfvsQLK6Fdk=",
-   "pom": "sha256-IjoKshxi6SEBQzSZFIWbh+131Zu0C9k5/wBf/8XTYSM="
-  },
-  "androidx/lifecycle#lifecycle-runtime-compose-android/2.9.2": {
-   "module": "sha256-6qrHlY2rziZczYeMz36qD9k3fCg+eWfE/DQIWh24tjo=",
-   "pom": "sha256-BGestEch6jhyHCPkTWKAipyUAGqt2++L1oGYgbo+2U8="
-  },
-  "androidx/lifecycle#lifecycle-runtime-compose-jvmstubs/2.9.2": {
-   "jar": "sha256-lGc2Hy/d8Nzdw8HijjynmeecqjDzV5mDrElQNCH08zA=",
-   "module": "sha256-y51ZYktXr4j9730nw07Z6izlmzX1/vGogobsqVOZDd8=",
-   "pom": "sha256-iRJXDYgHiAXRWuCa4x0BxjW2mk5FSQMu4owlD7cikpE="
-  },
-  "androidx/lifecycle#lifecycle-runtime-compose/2.9.2": {
-   "jar": "sha256-LK4GZDOqqUnxrHA3YdWovlP7x0e4LQtZ1SlFFE6KjjU=",
-   "module": "sha256-0ZcgheKUrMEJwvw0v72UQH/udqhIoaj3/im40+/VEx8=",
-   "pom": "sha256-qCjG5xfj7AwANCLhYcEFQnk8wLvAVxxDrVy4Rg2Dnbk="
-  },
-  "androidx/lifecycle#lifecycle-runtime-desktop/2.9.2": {
-   "jar": "sha256-L7SfdtECF5L7NZ4KkkbBUJ8vW1VfCkZZHSTVjetovVw=",
-   "module": "sha256-LlSqpZmBsgH4wWFd8SOPcCXy/z82H+FNwOcJJhaJOu4=",
-   "pom": "sha256-mSJ0JPvUDXx17N+uiOXDVuDEuWVAtKui88RAyFnOU1s="
-  },
-  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.9.2": {
-   "module": "sha256-KPcpdIYWOB1J6Qm9oChWH6LRURMTUuXQ6YZM88+zhfU=",
-   "pom": "sha256-iTPlGLVeqBwWux9fYnqnFy5VpCRmgfWM2U7x1/n1V7Y="
-  },
-  "androidx/lifecycle#lifecycle-runtime-ktx/2.9.2": {
-   "module": "sha256-/edqfOymbbSbEwD6rX0iIHYGJAWSJpCeq7/tHvTNeKQ=",
-   "pom": "sha256-d/i5UFhMLiAK1hUNRrLK8Cqu7CZuv172Xnzl0aa+FQc="
-  },
-  "androidx/lifecycle#lifecycle-runtime/2.9.2": {
-   "jar": "sha256-ulZtD0bcAcIWl3jScjh4ns66oAZVZC4Cwk5Og+fcWQU=",
-   "module": "sha256-Tt2F+xoXbKfoOxW0dltc7hqTSqMX5BcQ+grBM0HXODo=",
-   "pom": "sha256-C7WGx+arw98w0Xnqn72uhnREwnmoF6IQHAzJQ/ks79w="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-android/2.9.2": {
-   "module": "sha256-07Z5p/JqSFVh7VhXP/euCBD8YW7pVvie5I5JpQzNjdw=",
-   "pom": "sha256-1d6EHGGIsb7oEBDd7qi2Z/1FhiCgbVka30CS/Opbvbg="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-desktop/2.9.2": {
-   "jar": "sha256-mPgWvmhpQHyH1GBYdW+XeA+mxs9hrNupchb0E3Ma8V0=",
-   "module": "sha256-EDoC/VlNnhlqMQF7rZ69in05EOKKt5Shi2CvS4F18s8=",
-   "pom": "sha256-AZqq8EgWPVXoTyiQpYWpVQGn1KqbbhSByOWPcXsvDJ0="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-ktx/2.9.2": {
-   "module": "sha256-y4SLtnJXBWOSmoa6bINhgfSoqIQrE4+mdo6+AS9YJeY=",
-   "pom": "sha256-kVzYQ90QvT1aPgrNUQ99tZN/8U9oHb6GrePjBORoMGU="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.9.2": {
-   "module": "sha256-Pdf7u7jbGuyG6pLzHDbU6/5R2HiMprZqb9pEGTad0P4=",
-   "pom": "sha256-EFyoASTeqUKvw1W8uoQdMRsM4AytZLh85lcp98JIDE8="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate-desktop/2.9.2": {
-   "jar": "sha256-PgtE4lFOr91pONVFfZ9G5HhQd8RdO0NktcI8TcuT79M=",
-   "module": "sha256-lIcA/BG62P5o4na+85NOzf889H12tSMRrtMMunDB3Dw=",
-   "pom": "sha256-SB3uYNMEYo+2QdsKJ3dGBi4D0eIIefF5AgLQaydM6ws="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.2": {
-   "jar": "sha256-wMw+Mfw1hIbZbwJw3+Kw9E+YXwyrDvp3OipWfVX3YaU=",
-   "module": "sha256-wXhdcTP8/hFpz0tPbxgER3wdpv/XmtVg9M7brfFsHo4=",
-   "pom": "sha256-8no6SPJjUb0t4pEq7j9zarJufDfXj4fz9VR18piHIKc="
+  "androidx/lifecycle#lifecycle-common-jvm/2.10.0-alpha03": {
+   "jar": "sha256-7jfXkn26bP/RZ8YkT8M+SD8rbUB974k5XIophrwlBMU=",
+   "module": "sha256-6EyeX15TyEqEuznrzIn3ujFSZd0ImctE11TxJRpXIG8=",
+   "pom": "sha256-eABif42hzhI4LLFEuUipgwDNRqF0VZ6xNdetBUaijCI="
+  },
+  "androidx/lifecycle#lifecycle-common-jvm/2.9.3": {
+   "module": "sha256-BTrPIisnXEBKWjd2noyFksNIziZpAo1405Wc6BC3KhQ=",
+   "pom": "sha256-MlZpzqLT8ojoJ1Nq3agfXWRAnY2qOiJlDLlj9nCj8V8="
+  },
+  "androidx/lifecycle#lifecycle-common/2.10.0-alpha03": {
+   "jar": "sha256-9Aw/g1Mop096LJ+cTGifAt41/AJQw1t9QuMCcD6c/to=",
+   "module": "sha256-4DmZitdlw7LZyy+fDo+WHFo9A3OXBB7jsFqS2e3Idzw=",
+   "pom": "sha256-dxUXSQ/RIcw8L52myDJzNg+t5ThgrMMzJMDug/Dzhjc="
+  },
+  "androidx/lifecycle#lifecycle-common/2.9.3": {
+   "module": "sha256-INbEkwFRH5NpeeXmzviKR4ZvJueAVq13r5IXBVT32TY=",
+   "pom": "sha256-i6r/AMafruqvg6aKhts+0VDR0hw2dATHm/r7XsFX60E="
+  },
+  "androidx/lifecycle#lifecycle-livedata-core-ktx/2.10.0-alpha03": {
+   "module": "sha256-C0v5kIrAvnf1tBBDmvCf9+XmoNzvds5F7WmRAxNVzA8=",
+   "pom": "sha256-tkO9GMnJSaAKe0CklSLX7VRC1aieTkSxMXNahF1CdsI="
+  },
+  "androidx/lifecycle#lifecycle-livedata-core-ktx/2.9.3": {
+   "module": "sha256-dxJ/nwfWkBlYhDG40UCJ2lbn2rikSoEsoxzIK5l+Wws=",
+   "pom": "sha256-jKpxgGk628Fc1iw7z4Q9VXGx4P1PWomeRGYgnN0VCME="
+  },
+  "androidx/lifecycle#lifecycle-livedata-core/2.10.0-alpha03": {
+   "module": "sha256-YECi5btak+iLA5+h+ZpSIr0WPqRhCijpFn10aYukm0s=",
+   "pom": "sha256-721sA7IMhYNiPftUlhDm1OcExKGz9hiI8I1D31jgmPE="
+  },
+  "androidx/lifecycle#lifecycle-livedata-core/2.9.3": {
+   "module": "sha256-4ZzD9Ayp0Aa54IP875wzO8zwNrD3Xc+eM9j7TnBapqc=",
+   "pom": "sha256-IlndOt0whV8zwdoMvNoYmp72LOOAZ7cRVXBfwhGKZGw="
+  },
+  "androidx/lifecycle#lifecycle-livedata-ktx/2.10.0-alpha03": {
+   "module": "sha256-CCrnlFqKvq21jfDNiUFFNIZzlenKI7/jZ8Q2Mu3Boug=",
+   "pom": "sha256-LkQF9//IWJSoAx83IANKnrBazFZrOuy8fwvxSGU2oE8="
+  },
+  "androidx/lifecycle#lifecycle-livedata-ktx/2.9.3": {
+   "module": "sha256-SrJaYe9Bk+lGxNv2xBvjDcZWgIUNKZA9Y2FsjYDZ+l4=",
+   "pom": "sha256-lROxQKnMt5uiCAhYAi4hity9j3M97Ft76NrNb/utIyM="
+  },
+  "androidx/lifecycle#lifecycle-livedata/2.10.0-alpha03": {
+   "module": "sha256-saElC2MWrdo0C5359n/eRbz/ju0904E1NB+tfJN6epM=",
+   "pom": "sha256-1gd7OLUwmxNjQtePQgbJtBclzx+ZYFdSKrkYQVLejjs="
+  },
+  "androidx/lifecycle#lifecycle-livedata/2.9.3": {
+   "module": "sha256-6O+sU9wU6DAxKMjxlG1HVhN2giVHnpGqx0lav89Lm+M=",
+   "pom": "sha256-NL4mulpUEkTTL/aroKYQD92oq88QtpShE7irt21t/w8="
+  },
+  "androidx/lifecycle#lifecycle-process/2.10.0-alpha03": {
+   "module": "sha256-qSdjI4qVU6G8Wc47uWrPVUO2vW1ZgHJFZaegWo6TXQg=",
+   "pom": "sha256-t5Duu5wW3FE87MXnF+XPsOVHQBZg17iEJn3IRSjHeUI="
+  },
+  "androidx/lifecycle#lifecycle-process/2.9.3": {
+   "module": "sha256-aeOLP3ts7p7PdCpLXM2NPeQPYa5RMNerbVwl/tc2lwQ=",
+   "pom": "sha256-FgLld0M2Yp0l2f2HuIPj/jlelm/KKvrj+Kf/BtDPSMY="
+  },
+  "androidx/lifecycle#lifecycle-runtime-android/2.10.0-alpha03": {
+   "module": "sha256-L5B4r1zcnxi5hgslwSsqMPr6kk0MrRjAuhXWBa1FOYA=",
+   "pom": "sha256-VMdpjyH8CrJx1+OZMuSYTteLaqE0uJE8FIqIjDjmMlc="
+  },
+  "androidx/lifecycle#lifecycle-runtime-android/2.9.3": {
+   "module": "sha256-Ve9QMQb6MZhH8mTsemgLCkvNz4YI1vIc7L6BGH3UYQA=",
+   "pom": "sha256-JlmNQTqxtS/K4Dpf8jfSEtd8GruwHpgWwi+YK9CX4Zg="
+  },
+  "androidx/lifecycle#lifecycle-runtime-compose-android/2.10.0-alpha03": {
+   "module": "sha256-TJybOTT2fc3//ZeL8yMpDSrGzvd/w1R0g1MqWnFmG38=",
+   "pom": "sha256-Z3Bs7ll+/APZCjr3SC5/hn6xdzfQu27i/GmfNd0k978="
+  },
+  "androidx/lifecycle#lifecycle-runtime-compose-android/2.9.3": {
+   "module": "sha256-328iVji5hk7ee7tDsaTRAV08oLzQXhsTLaZgnavehQg=",
+   "pom": "sha256-H9EBcPOPFQb8dhQ3PcsWJ2MN098EXocIoBeFZ2Yn97E="
+  },
+  "androidx/lifecycle#lifecycle-runtime-compose-desktop/2.10.0-alpha03": {
+   "jar": "sha256-6Uu/kf+11xW4x1kpCVHWONc+74/RJIopoDK73JplB8A=",
+   "module": "sha256-8vtzYhkWLMJK+9sgHE9dd5cEi8D4BJHYMTQxnZm7j9Y=",
+   "pom": "sha256-yP+XB6k8l6P4MDmQsrblzgB3Qm/jxNX/kTFt4ip5Vjs="
+  },
+  "androidx/lifecycle#lifecycle-runtime-compose-desktop/2.9.3": {
+   "module": "sha256-eOEg3V830EDGn4LTSH/Gg7OuDdnwekug+oLRHFTf2a0=",
+   "pom": "sha256-nOBChB5p/lOw9+8eD0tHw0242gsXhzVazzw+PfUOq10="
+  },
+  "androidx/lifecycle#lifecycle-runtime-compose/2.10.0-alpha03": {
+   "jar": "sha256-wa/ToXNOVM/lRrKIf/FIP5OKeBz2UCd1/s29Jy8xAus=",
+   "module": "sha256-5bnEZYB+HnigjIy2pCId/PxWTcwnuEx4BlXnXmB6MUk=",
+   "pom": "sha256-mSZv06UcUnAO0GO8QU3cN5zKeHWyl78fN8yMo35NGoI="
+  },
+  "androidx/lifecycle#lifecycle-runtime-compose/2.9.3": {
+   "module": "sha256-QuaIkDRDuXiRjEwITswvP/QEHavm6n9ktAWe3JZk9wE=",
+   "pom": "sha256-kPK956ZpcwBI940mcLWlT6h1j8d5QAs+z5deLqmQyoY="
+  },
+  "androidx/lifecycle#lifecycle-runtime-desktop/2.10.0-alpha03": {
+   "jar": "sha256-cGNK21T5JoaF5FIm44ap84VqJWjfw94ttJtrTHXIMf4=",
+   "module": "sha256-KsVvtUjKH13FLvgVCTf+34O+XpTffL4Z+ySekEadKyA=",
+   "pom": "sha256-5Rc1QvFA8mAXGP4aEmyUjYS2VX+EacLIYqFzwSxOums="
+  },
+  "androidx/lifecycle#lifecycle-runtime-desktop/2.9.3": {
+   "module": "sha256-3UFUS/iXVaA/aO8b7AX7JYZt53OblCfleQ+wQxX9WxQ=",
+   "pom": "sha256-9zBbQJMF5xr9+2h/oZlvMyBqkrymsB3beswY8BRs9BM="
+  },
+  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.10.0-alpha03": {
+   "module": "sha256-V2/QOYzka+RHnVnMunEhsVs+Wr3uPK1QhLMudfGXGog=",
+   "pom": "sha256-2gdoAoW0WENIsC3Svoe+fqQI83meR5/tytHh++e6Ujg="
+  },
+  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.9.3": {
+   "module": "sha256-HLGb8KcCKnx2Lup31n4Xx213B5xizEkJBbugguy7tTI=",
+   "pom": "sha256-/5GSeW1jYkZYg2YKdEKuyN0aMInW8c3/u+R6eXM4xDE="
+  },
+  "androidx/lifecycle#lifecycle-runtime-ktx/2.10.0-alpha03": {
+   "module": "sha256-rcfKibJ51lwI4XoWjnbAC/oB2YDKA49RcH17/hpp/uk=",
+   "pom": "sha256-xNYYvSK4wN543EIUuWiCeQc6kWtaC+nsgBCpCMLzAU4="
+  },
+  "androidx/lifecycle#lifecycle-runtime-ktx/2.9.3": {
+   "module": "sha256-T2R57QpJim2edJYUyse7AnbRN2aMgOLu8RDfqRqs7Hs=",
+   "pom": "sha256-Wb7iKF5Lg6HlB5gKdIvSHcS6nWVWMj7FVK0d7I4kN4E="
+  },
+  "androidx/lifecycle#lifecycle-runtime/2.10.0-alpha03": {
+   "jar": "sha256-CWmuMnsH/RT+e3C30otMeJbTAPrJEgh0iBfsbXeTDm4=",
+   "module": "sha256-ILtX4EtuwV1Tq/q4+jalOSKJe5irBAAYIfYiKP3P9/E=",
+   "pom": "sha256-qtOvaN4u5hCf0n7kTZh0j/09OJTmNA+uCRSl++55vPs="
+  },
+  "androidx/lifecycle#lifecycle-runtime/2.9.3": {
+   "module": "sha256-xXqxMlFmXAxcDeKRkrVoEpd6L0IjD8l+UYhZ3M8WT2w=",
+   "pom": "sha256-unHGwCDGi5P8LAijYJgTHvr97SH1Etb1gRGd4I7WSpM="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-android/2.10.0-alpha03": {
+   "module": "sha256-XI6N7+Y+aAzjhpFudzIuaqLebKpIAxTLVWxT3Pm4FcU=",
+   "pom": "sha256-oX39M0WiXWfEKYTV1IqucU6MMPEJcYpaWHKLxmd/aXc="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-android/2.9.3": {
+   "module": "sha256-uJy+zsp+AhSlFwxwLzAXLmvgjTWlvUBzxBObLtBH+o0=",
+   "pom": "sha256-EaY+STtnVnCjNP/W+TFIppwqznuXHiCtuac5cN+kdAQ="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-desktop/2.10.0-alpha03": {
+   "jar": "sha256-Ko+E7nm5Efq1LKmwXOnCm+DVSRkBBNdsD/hy+8NZc8I=",
+   "module": "sha256-ksx0Y3xgNT7TruusVgkqZ60KONX/LBv3dlPN3buIXS0=",
+   "pom": "sha256-+FP+d71ihk2HIeN3OK4XEy2Xota0EIzBWKm4EeANbD0="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-ktx/2.10.0-alpha03": {
+   "module": "sha256-hJDGKM+HFEAsr/xpo752Z4aHTKCxcJQmK5EPToZd8Bk=",
+   "pom": "sha256-rCVPrczDERR4kUz0l5xaEGVVb7z+ODSOv/Jh8bWKwAw="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-ktx/2.9.3": {
+   "module": "sha256-kxNRMwxKTkMFuKYf7cnGM2hcTAChiKFD/FTpKsY+ibQ=",
+   "pom": "sha256-pRn0AWYwur9QbcrEBG9A0rclmJuN7kst/iY0WNBlr6g="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.10.0-alpha03": {
+   "module": "sha256-TWM1PORKxWXMH4uZkXO9UEHkUh89hawH/E3PR4z7qpk=",
+   "pom": "sha256-AoBStX6BrGKTFLCuawKcl+GWEebAIrLuujdjim+g850="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.9.3": {
+   "module": "sha256-bYWIVNR349xVhE+zJ0YOa9Bi2vgUtOOkTKbGLY7LSsE=",
+   "pom": "sha256-lRnfPH7AVlZpfkRap3uBGDBEVDGgo5qsp5pwPg9igEQ="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate-desktop/2.10.0-alpha03": {
+   "jar": "sha256-izuiKL+tkB+E0+2NpTiWdzIDjAgus8qs6dwKTibztxA=",
+   "module": "sha256-pI4cQXs4eZAxtw/Qykjda8Wrg13Lhgcdg8VTj2/774M=",
+   "pom": "sha256-iUacXXyk7kuwy0W9inXErptJczX2wmR3ovgJmMYtopk="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.10.0-alpha03": {
+   "jar": "sha256-0oMZT9wT9IBALeHRK4SNxUIPS1/2kQe9lTg+9GLdCxs=",
+   "module": "sha256-gmjHfJimEBRekKRSognZiydw7TuKm9sJx+QApYIMs/8=",
+   "pom": "sha256-0Wwt1zFVZBigBtx8yfckfYuuHwe/f2kZdhDTTqGv2VE="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.3": {
+   "module": "sha256-rhGM8uwQatHH/5Rl8Knhlz9/Km2cplWgXlEOsY9HVI8=",
+   "pom": "sha256-e11wxo6SyjDWDo6F85tdFL74veqJCTHQuufIWmgIDng="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel/2.10.0-alpha03": {
+   "jar": "sha256-B9MnR0ZgpgClLBniKtEhaJFw/y4S8yZeB1LvbuSIkNE=",
+   "module": "sha256-YuHgnuehkqk045/VVgYUVJk6sNrqirB+JzbXar37XqA=",
+   "pom": "sha256-6ZDo7vdS22NN+ZP3k5QQiCFgvg3cOJ31OjC4YQPlGqU="
   },
   "androidx/lifecycle#lifecycle-viewmodel/2.6.1": {
    "module": "sha256-K0BvrqXBLyuN9LemCTH4RmSPLh9NeDYeGY0RhPGaR5c=",
    "pom": "sha256-3C6OZdtT0hZZon7ZO5Zt7jNsHC6OhyhhZ3OJqZuLkTQ="
   },
-  "androidx/lifecycle#lifecycle-viewmodel/2.9.2": {
-   "jar": "sha256-VBDN/cPyW8y1pNvYEhpdN2sTeQQc7Gsdol+ZZ8oJ8Bk=",
-   "module": "sha256-uBT8ApPfHqN+GfIGrRg3A/+bslTdbarvXl59H4V/4Yw=",
-   "pom": "sha256-qsFQVEEJtWQoOeo5u2P7e5B6jSK3wXEWmD7YpaI0unw="
+  "androidx/lifecycle#lifecycle-viewmodel/2.9.3": {
+   "module": "sha256-Ywe5ajCBs1yUy3N4dZPQ3tl8uKVJJBkDq/fJ2cDMcsQ=",
+   "pom": "sha256-a0OCCMHuACQZao4uViHpKgHXLK2hHfIe0XnXlmf5siA="
   },
   "androidx/loader#loader/1.0.0": {
    "pom": "sha256-yXjVUICLR0NKpJpjFkEQpQtVsLzGFgqTouN9URDfjF4="
@@ -562,54 +635,56 @@
    "module": "sha256-bxHPZeS/hESZXMc+WqP4GwgtZucgwFkrxfyA0/c4UPc=",
    "pom": "sha256-bd5DgntAU15AU9HFLUsiekEVVsKJ5lQAyaHMYeK0HOM="
   },
-  "androidx/room#room-common-jvm/2.7.2": {
-   "module": "sha256-12TR77Nc3uUXFS8DEteDl9k6wVfuGueC4X9P77/2W7s=",
-   "pom": "sha256-DN+bNebfSZqgUnKa9P6vk6Iy+9n5qcd/b3ySLyoiA1g="
+  "androidx/room#room-common-jvm/2.8.0": {
+   "module": "sha256-zIDEiEDdGJEqyMkNsenzCGytsu0rKMZg20v7kgwAQt0=",
+   "pom": "sha256-P6E0bLvchquVvvzyAU0dNR+phAnmUSu6ZP3aJChOftE="
   },
-  "androidx/room#room-common/2.7.2": {
-   "module": "sha256-niKYEu4zhQrZmiYh3KIAxiCFSI3cWfZeBjokSdeXQfA=",
-   "pom": "sha256-/oNiHhzORV/W/7jYv3JbVPwXwzmet+KTaAceJO6D044="
+  "androidx/room#room-common/2.8.0": {
+   "module": "sha256-+a6gL4cJLvlJqCi9Fm9IDY5d9X/OXMkFNz4Ucu2sdBY=",
+   "pom": "sha256-JbI52g+pxxUzC+unyP2APuojjvPmc1+IL1KfpuRgksM="
   },
-  "androidx/room#room-ktx/2.7.2": {
-   "module": "sha256-DZGY55rqSD+lZBWoLnsplfv7Om47mdpe3xKNpt4CHOQ=",
-   "pom": "sha256-OU+k0nWfFgmDtbBl5+jK2N8vu50iHVyHZHGe8nP2Azg="
+  "androidx/room#room-ktx/2.8.0": {
+   "module": "sha256-/mmGjzUZGZQF49WECN4lTp7AR47pV5hGIwUOB9LsgAQ=",
+   "pom": "sha256-mN4ADDDxBBcoFP+YD5d2YCEmSNbbVrnvgMP/lRoyjMM="
   },
-  "androidx/room#room-runtime-android/2.7.2": {
-   "module": "sha256-IOfX9Hd3/zAV3hz3/tcfKYxjF1FkZV2MKyKQTZK7nsI=",
-   "pom": "sha256-mUaaAzqvTl98dESiWhG57QLQAx49Bi336D9JRvJghks="
+  "androidx/room#room-runtime-android/2.8.0": {
+   "module": "sha256-4Jgndv635lp2Vm6jGOAwMb/VILEfz3C7ESkCl3C+lVs=",
+   "pom": "sha256-c72CS3XDS49F0+u4a4LQ4pF4HZzSZUq3iJF+FFR4xfU="
   },
-  "androidx/room#room-runtime/2.7.2": {
-   "module": "sha256-4czL0QnkPBcNlFO693Jzg/IQPJ8yNWug3rPHbpKZgic=",
-   "pom": "sha256-Z01xo7k8jv4lLom7+8t2dzXOcz8uz0Zz3AgYIe0Fe7I="
+  "androidx/room#room-runtime/2.8.0": {
+   "module": "sha256-+gGKmBNKzYoEc7hPu3JsyMpAj7VcdyfH5K557lNwq9U=",
+   "pom": "sha256-zFfvQfgjZkrEdoOKZEd4yRg+zjq/c6/1pFpO05tOL0Q="
   },
   "androidx/savedstate#savedstate-android/1.3.1": {
    "module": "sha256-6ZSZTH3vYMBxFxko7cRaAeOwfjaSYcZp9QgtMGobiF8=",
    "pom": "sha256-jZu80vbC0Z5MSBeOubvqX/IAk8gjY/uyUQtx/q+OUNE="
   },
-  "androidx/savedstate#savedstate-compose-android/1.3.1": {
-   "module": "sha256-QLtNjciEeURymieqZobXzmWrIzfc8hpazdhj9wwoN9U=",
-   "pom": "sha256-KP4ZGZ3GkZARvUxidRiRhn5pFx5f8QQfLQDzdA08YDM="
+  "androidx/savedstate#savedstate-android/1.4.0-alpha03": {
+   "module": "sha256-FsZ/DMUelT5snMcnYcqbWNKP5ZRfawqInM78NjDDpJ4=",
+   "pom": "sha256-DQG4g6Fc5Qq1iP6fEku4ZpqjuswJgq/TgoKh6KTzRO4="
+  },
+  "androidx/savedstate#savedstate-compose-android/1.4.0-alpha03": {
+   "module": "sha256-BdANjFB6UX0QKsILUw5Nzi3OGVCsbbILFIJ506EpkxM=",
+   "pom": "sha256-Bkg8/h0wFy82X448gQDv//CIWmARDpkm/vB/UH/LeUg="
+  },
+  "androidx/savedstate#savedstate-compose-desktop/1.4.0-alpha03": {
+   "jar": "sha256-wCqYsMKzXN3iRcC/5uf/RTx7bQal64aB0lt/VLh06kg=",
+   "module": "sha256-XJrc/BVYX9nOHzNuk3RdzGtSGHMv3LewdsIWO5Xryn4=",
+   "pom": "sha256-PaCAT8q72cqpHstxyar6otlVA0Gb9S8AmC8ByBtM07o="
   },
   "androidx/savedstate#savedstate-compose/1.3.0": {
    "module": "sha256-FaB6D9uO1YpIyiHpgdOKtysrv9lkY8M6cFDfHCdpmnU=",
    "pom": "sha256-3g1au6p2vBLitADSqFaxVl7mo8L/242umV5fDYgTIpY="
   },
-  "androidx/savedstate#savedstate-compose/1.3.1": {
-   "module": "sha256-I8H6RVmg/LWb6rZOTnCte+RZMGB+Di9PJ1FSm40zccc=",
-   "pom": "sha256-BluruKWnLNBLPemiuGZ5p9VYRQpJ+SN5sYZh9C69CbU="
-  },
-  "androidx/savedstate#savedstate-desktop/1.3.1": {
-   "jar": "sha256-xciQYrqEArj4ZX79VNsf8ZL5HKlfrlnDtBj7xHfD4+o=",
-   "module": "sha256-ojpT27hho7dWpXwBrJXnD6zUEC9SbAIFFR8fJ+YeoaE=",
-   "pom": "sha256-kEAj2DEYw/jOLa5imbljIWCRTOjsZf7MS2lnZOTsPlU="
+  "androidx/savedstate#savedstate-compose/1.4.0-alpha03": {
+   "jar": "sha256-9lxnOmIN8EOzxOM2rr5jOKI/r0LKyMMkZiHoq5wy5dw=",
+   "module": "sha256-411Mbnf4L0DJtJdruXaUk8QHkuCpv0McyxPpPZUgGMY=",
+   "pom": "sha256-J7XjRCmuIca4ZI39hM91xJWHfOALB25meus0T2ztLTg="
   },
-  "androidx/savedstate#savedstate-ktx/1.2.1": {
-   "module": "sha256-lDWRhLK6UcD0mKK5BV03s3IjHvm8xUpJcqyZ8DA6//E=",
-   "pom": "sha256-0JVTIR9nA7Ga79YI1gB8dxMtJ6KBVWqOaJ2Sdk7CfTs="
-  },
-  "androidx/savedstate#savedstate-ktx/1.3.1": {
-   "module": "sha256-WQB9jTPPFm/f0am/Vsz9IS6YIsBLOnQZZvrOWRhhBlU=",
-   "pom": "sha256-FM7JH3Pd5NTHoR7GYLbF0IPd3zDvQSz2oXQ9wQpipbg="
+  "androidx/savedstate#savedstate-desktop/1.4.0-alpha03": {
+   "jar": "sha256-Th31+yVTPsTrVLOq+80gZ4L6jHYz/9m1qsRAhY6S9TE=",
+   "module": "sha256-s/Z63gHGXto5rgavz9cItgTcwhYe9fAr+VkYmy6JOJ0=",
+   "pom": "sha256-lcNnBR3n8if/Ts6AMQPqI6qhAOesQVHYuDrxIclb62w="
   },
   "androidx/savedstate#savedstate/1.2.1": {
    "module": "sha256-W7ZW/HYNnjmWtTUWDLtBBgM8n3NukInm706wxml4UGY=",
@@ -620,10 +695,14 @@
    "pom": "sha256-Ef9nMkmCADvCHHui44422EwMWI1R2wF3VjQvOL5G3gk="
   },
   "androidx/savedstate#savedstate/1.3.1": {
-   "jar": "sha256-hKe3x1o77Zb1sTRSR6ege+vvtQFo5M7WVL8pDZkOF7c=",
    "module": "sha256-f0RPZf6XnogYNnLa1arxvTn5HYDKyXFtPYTgZkyVkz4=",
    "pom": "sha256-GhLo7FM8a1UtSX37R/rRo5zQuZY5e3S5YDeo4breW1k="
   },
+  "androidx/savedstate#savedstate/1.4.0-alpha03": {
+   "jar": "sha256-TTKdPi5OeDddfdn8zu04mIDi981BNVl9ZZTaQmn6Bb8=",
+   "module": "sha256-3n7Nsr6OHv5ypgilF3jDc62ASVlscDONFQUHASceVS0=",
+   "pom": "sha256-QKTw+JpbUapPtwtbstOz74CouVJOVQX7kr/C5/CLXk4="
+  },
   "androidx/security#security-crypto-ktx/1.1.0": {
    "module": "sha256-J7p2L3zg8dPvHcx1gfu0P2N7ZpfBY/m7/2eZLHLBWw4=",
    "pom": "sha256-YKkV9J82jrouGvBHv8RzzG/bQEVom9dFnwDVnxmp6P0="
@@ -632,30 +711,30 @@
    "module": "sha256-KgT3+X9h0gGuOECCywFqPNWOE+NJawUf5zXA9ozY+0k=",
    "pom": "sha256-cM3r5V6n+E/2O6f9ttxxhkdtp6CAZTHLj4WblIZvFe8="
   },
-  "androidx/sqlite#sqlite-android/2.5.1": {
-   "module": "sha256-xQPDagvPZuHfq0VnpeP2gC0tNko1FOJRjLEvW+PIkN4=",
-   "pom": "sha256-nkDcIl/y5vKTpRWO6k5HdLE8eLOBF98eZJASU0pouic="
+  "androidx/sqlite#sqlite-android/2.6.0": {
+   "module": "sha256-nP/qFcMIz/PxwUf1hdAhrGygXAqfAsXCPf6vmEWvg5Q=",
+   "pom": "sha256-4bt02kYfDYP0w2dS/UT64AkJsabgS2p5xxYayEkunAM="
   },
-  "androidx/sqlite#sqlite-framework-android/2.5.1": {
-   "module": "sha256-ZI1TN/XKPmc5AOkBruHqLO7urlXwqEj4paTqIRp7/n0=",
-   "pom": "sha256-2WSBmYWTAX9wpb7mWvPZPlNw5zT1Di05wD+FQNysEPA="
+  "androidx/sqlite#sqlite-framework-android/2.6.0": {
+   "module": "sha256-0VOpLvWmJwvF9uPX3zg/xbyEP9L75kRJlr6l6ThTQg0=",
+   "pom": "sha256-PT9Bd+Ddjd6KkgSYymk1eX+5+NOLLenPqybj4lUjGuc="
   },
-  "androidx/sqlite#sqlite-framework/2.5.1": {
-   "module": "sha256-tdhtLN2FGEDzgD15ZZLmWmE+fFHiD/JNJv/RkspsIv0=",
-   "pom": "sha256-BP5dtTQjaEm/2NrP97gzneiExQGsS9O6uA6LzSUP7Nw="
+  "androidx/sqlite#sqlite-framework/2.6.0": {
+   "module": "sha256-VhP2MPZL2HO5nN4eDk435Mt2vVXwCZM6DVd73VtIya8=",
+   "pom": "sha256-CseQXgPVUx/EAg4Rr7S+EMnB00TlRBWEEx/tSHWM/rA="
   },
   "androidx/sqlite#sqlite/2.5.1": {
    "module": "sha256-xzNKsVReRLXpm1gtD9WeblkX5vPaBURS5d3kUILMgbk=",
    "pom": "sha256-/M1BJDQ9r/vVzcyQVmvEtk5Cpf0VBz6V9l79EWQvYSQ="
   },
+  "androidx/sqlite#sqlite/2.6.0": {
+   "module": "sha256-qUNrvTfAwea2ZCNhFu3YDslCat+NQ9+ybS2M0UQpVjI=",
+   "pom": "sha256-vdVzhO3A/p3KIm6hAmCDNvq5VVs9Mccg4JiV+rzSR60="
+  },
   "androidx/startup#startup-runtime/1.1.1": {
    "module": "sha256-z9ls9kUMbitpdZiSRymtmgSVxaT89Ovufi+BsH5BWGU=",
    "pom": "sha256-9BFLXGhZuxvDyvKBy21vJZmPp/cpLGTOrqdKkyEOdGs="
   },
-  "androidx/tracing#tracing/1.0.0": {
-   "module": "sha256-/Ish6+X6OnyW7gmLzc0A8HfrznPyQ/qFjisGcWFfddg=",
-   "pom": "sha256-zQKZqQ1HINePHPtf91BfTbwacNBf4j/Z9NS3fqWcoF4="
-  },
   "androidx/vectordrawable#vectordrawable-animated/1.1.0": {
    "pom": "sha256-J2ogEWtwX7dbkAPulJbFb2/TsyN1+yMkcoEeumCgQL0="
   },
@@ -668,24 +747,24 @@
   "androidx/viewpager#viewpager/1.0.0": {
    "pom": "sha256-H3L4NjOdA8brAT9lB152yocHWld1eOtPlfdKOl0lMSg="
   },
-  "androidx/work#work-runtime-ktx/2.10.3": {
-   "module": "sha256-JUj3Ure+k6x5KWSH9eTPz/dNjNHTRipmLOKeAMnDJDI=",
-   "pom": "sha256-yljZ3/3ZvCeaa3OgeybjFzZUgIIZmlNB9A9HWClRACY="
+  "androidx/work#work-runtime-ktx/2.10.4": {
+   "module": "sha256-d/g5/j3aNO3mNcfWp/wfgaswXHuHCkFV957v29J5Sr4=",
+   "pom": "sha256-T4uXLStgCkzXR34FprzwzA7rBIUfSoreuFsBe+C3Ltk="
   },
-  "androidx/work#work-runtime/2.10.3": {
-   "module": "sha256-96vDtojhHHPQvhqU0pzMLQc2l5tlEnboUR8v1VcvShw=",
-   "pom": "sha256-ubEc5U6wzFVDd2l9CaC9BvKyHhpNCzLhdGm6zWLqKyM="
+  "androidx/work#work-runtime/2.10.4": {
+   "module": "sha256-nuQEgMzABO6BdBqjYIr3MDLVM3Suo0V45wHrMqicJPk=",
+   "pom": "sha256-c7goZnT/QK60c+iZTGrZ7e2s9kzHuwTQeidKGfUWAFg="
   },
-  "com/android#signflinger/8.12.1": {
+  "com/android#signflinger/8.12.2": {
    "jar": "sha256-wdyixoNjTuGilCmPnHF5V4r2qG4IC9xA+WGRW8XIFC8=",
-   "pom": "sha256-VjNRzWyTQ5ytodxM+n9/jPuCmPFBKjvnRgsGFjN92EA="
+   "pom": "sha256-jvfIytYx4s7HUbUzTmGP4gY4fovjRJZ+mMhwuV3NGEo="
   },
-  "com/android#zipflinger/8.12.1": {
+  "com/android#zipflinger/8.12.2": {
    "jar": "sha256-pqaPA+jZ+JRGiMNsbRbCU+gaYlkwrx0OteWSvSstqeg=",
-   "pom": "sha256-2k1Wz8vKWtcAcWjNzSQJMBfnAATsgQJY8BC0Jzx3EdI="
+   "pom": "sha256-SJQsdkXk8p1L346ylPIvccymg9E0CC8C+rVvOSplSUE="
   },
-  "com/android/application#com.android.application.gradle.plugin/8.12.1": {
-   "pom": "sha256-hcT5GyILcXvgVb4qaqGSKJyn0l7AIKrOsO24Uex8TWQ="
+  "com/android/application#com.android.application.gradle.plugin/8.12.2": {
+   "pom": "sha256-IsFtJP2mi7GRVW/9JuwZsEduHzCr4ZsHcbaZroZBHCg="
   },
   "com/android/billingclient#billing-ktx/8.0.0": {
    "pom": "sha256-bY5SjXTw+txT5tMroHb7Cc/Udp7jiUVtos2HfuDU1CQ="
@@ -693,112 +772,112 @@
   "com/android/billingclient#billing/8.0.0": {
    "pom": "sha256-JZBM85r1BfZHCZSiFrYveNVWxj858Wyh/WkuJhC8alI="
   },
-  "com/android/databinding#baseLibrary/8.12.1": {
+  "com/android/databinding#baseLibrary/8.12.2": {
    "jar": "sha256-eUETcJ2rIbBsJis3lec8twj7rK5hcV80Nh4a9iN6GHA=",
-   "pom": "sha256-OA+8rqlMeTfPQl64S9GuJC1e6MOmC9SwANgH46n04Gw="
+   "pom": "sha256-WEoXo34gxK9hKcSYf2ezPZudcOyzXnUPvXR+nCEUuhY="
   },
-  "com/android/library#com.android.library.gradle.plugin/8.12.1": {
-   "pom": "sha256-uThAdxRlMjhkwk9yQC5+Ztsx8p3t4CNpqEDtlrKqzQ4="
+  "com/android/library#com.android.library.gradle.plugin/8.12.2": {
+   "pom": "sha256-XXcbrIpxzlnv68cWwmNBXKboIY1VS1YykZf+2Hz6hiM="
   },
-  "com/android/test#com.android.test.gradle.plugin/8.12.1": {
-   "pom": "sha256-OlI1b82+4RCxt17VTcEV5INn05fXJRz6u5u2fdVTqv4="
+  "com/android/test#com.android.test.gradle.plugin/8.12.2": {
+   "pom": "sha256-pB5tqwhyKoGKeLSQ/NTJjUXqwAsCggWQsJzvxsf1HA8="
   },
-  "com/android/tools#annotations/31.12.1": {
+  "com/android/tools#annotations/31.12.2": {
    "jar": "sha256-O0u5YgwX0Z5b2RrBmICAVTVztMO3Of3ZJBb0Ly2vPng=",
-   "pom": "sha256-9QjsqPu8MBIacOxR0NUuhlrpNSX/r4i6NKIKiWeH518="
+   "pom": "sha256-ObXIvo8kZfvGwdBt0TP9aoCMpMWW6ENhr62tT/KHPsM="
   },
-  "com/android/tools#common/31.12.1": {
-   "jar": "sha256-MOqI208aimlE/Ic44MjyGMxdOFuVTRXtf6zBWOix2o0=",
-   "pom": "sha256-HE1hspEE0sldxzfSDyOZ/+8Dy9OUtd6SJPMWJgxNzQ8="
+  "com/android/tools#common/31.12.2": {
+   "jar": "sha256-htXsstt2asnhKxj7D9ieIgzHwjhZrzED3O0Oij9ae74=",
+   "pom": "sha256-c0ZKsU4r4I9NQ0/oagCET3deBxFj3roP8xJHcUTWY0U="
   },
-  "com/android/tools#dvlib/31.12.1": {
+  "com/android/tools#dvlib/31.12.2": {
    "jar": "sha256-488/3JR3iN7o1bqnbLcqZlcRdLxHQe3w47q5enypDhs=",
-   "pom": "sha256-TCztlm4vEbJ+MV2ii71Yn9FmEw6PWcj0GZZC0zJmesQ="
+   "pom": "sha256-2L1WAzbtLy3luxORDu7n2XISUDx1mApxLB8gjt3cpm0="
   },
-  "com/android/tools#repository/31.12.1": {
+  "com/android/tools#repository/31.12.2": {
    "jar": "sha256-Tt49yWVrpMuHpVfwBzRnr4KSYiaJuoUJH/tI7I4Gw/k=",
-   "pom": "sha256-hihn9gmg4q7HGeOUa16/mmS7R4pQsx10vmQIQG43v1s="
+   "pom": "sha256-NE3dukO3zA/ptBFJVf+dj56Ke8W/2qWOqwtnuHyF7fQ="
   },
-  "com/android/tools#sdk-common/31.12.1": {
+  "com/android/tools#sdk-common/31.12.2": {
    "jar": "sha256-RruNPkkpFFavjrqg79LtIhCLvhgcPQn2eEuADu0wvio=",
-   "pom": "sha256-3O9DipRQczxiuXy0DjwdNJJXNMdzP05sr8Tm1Z7IyjQ="
+   "pom": "sha256-PnP1faxcrugAo/344VYISrsy9ZHcFNHZKhTTNHHfxyM="
   },
-  "com/android/tools#sdklib/31.12.1": {
+  "com/android/tools#sdklib/31.12.2": {
    "jar": "sha256-Qxgd0eHBM/lIlbjgdQ+NO29klo9fIRJKnwDaI120Avs=",
-   "pom": "sha256-hlR+L98/xgkLYo7Oks3uYRudq+SbvkkPWrwIL9YR3yA="
+   "pom": "sha256-oB8p3uu2t5ErH6dN2AMCghrZqeBN5frp+Fb1Ox3+D10="
   },
-  "com/android/tools/analytics-library#crash/31.12.1": {
+  "com/android/tools/analytics-library#crash/31.12.2": {
    "jar": "sha256-zKl6wpoTKb0xCj6DK25X9GIn5QGqUpwApj3yF8XX30E=",
-   "pom": "sha256-fgf8uExqX5QzTd9r7q6bJNVERGwbt3l2bBySEhTQ6l4="
+   "pom": "sha256-z8UFx6ELhFJmV+Y4/FEnXJ+NVNF6+jmhlBjbRHOnpNw="
   },
-  "com/android/tools/analytics-library#protos/31.12.1": {
+  "com/android/tools/analytics-library#protos/31.12.2": {
    "jar": "sha256-ZzdqAWqteYTsEjpNDnKmHCUiQPUWSDeHpDZNjm+3WZs=",
-   "pom": "sha256-R+PwGeyR0NFloz5F4Rc5UGj6GLQpjEVaiNSZed1fkDY="
+   "pom": "sha256-wNOyEYMFhsaIetOo0dJmFb1fJxVauxl/N4fDtocMf4g="
   },
-  "com/android/tools/analytics-library#shared/31.12.1": {
+  "com/android/tools/analytics-library#shared/31.12.2": {
    "jar": "sha256-CMNOCfkG2EW0/Ndef6hlrbgYNDrrtbNYGmIxvcYls08=",
-   "pom": "sha256-z4TX/tUy0pfIWO+OPblyE4jFzUBZItzp/ya57XTqzJI="
+   "pom": "sha256-4TyuEtBxW85TuPlU2Xzra0C6fbLDdi/F8tfR1SPGu9o="
   },
-  "com/android/tools/analytics-library#tracker/31.12.1": {
+  "com/android/tools/analytics-library#tracker/31.12.2": {
    "jar": "sha256-oOL6G81oJbwcOVTgogbYgIP0a7FhxlD+fImA6xOvwII=",
-   "pom": "sha256-fNFOZBSwI6lDVu/OuJn+nX9BsDVSMHndA6k3sfIqOg4="
+   "pom": "sha256-m572bId95ykq1W1SENqHyCNT3AmtLw33Wad/BmUdDOY="
   },
-  "com/android/tools/build#aapt2-proto/8.12.1-13700139": {
-   "jar": "sha256-xz9ZFEfE2QD7wLCU4mneFj2V2+URSdLh74ePRwNmzis=",
-   "module": "sha256-AO3iTp+iuEK63Byd5yU3VyRXxUsumIFQOU3dRo7tmGI=",
-   "pom": "sha256-ZpLCC11D12wovSXWoK7RJWHXDv/vG5vkQJKzaj/z224="
+  "com/android/tools/build#aapt2-proto/8.12.2-13700139": {
+   "jar": "sha256-lSzf/IalP2+ZTAmhCit4psU9qnEd/hK5w9Oc/fo/oSc=",
+   "module": "sha256-ERAFSpY+XR1JzzCzXSbBsvNMN2G3UCGEWaT1vcwKT1k=",
+   "pom": "sha256-UEj/Fg7NHw9NqEKmgJcLuWiW8OU8rljtau18NrNPEN8="
   },
-  "com/android/tools/build#aaptcompiler/8.12.1": {
-   "jar": "sha256-G1MPOQyK+2XdU3/QX8zf14AGPH/ZiXBCBkQwGJ/1p8k=",
-   "module": "sha256-JhH91WLaymecG2GC4yOi0sEe/KWi0S5Xnv3WNmHUSNE=",
-   "pom": "sha256-BAKFUXZOn4PDvE9xHLk38eNcqNN6Wd+piUmZsyXE+4Y="
+  "com/android/tools/build#aaptcompiler/8.12.2": {
+   "jar": "sha256-JFOAy9CSlgBKWROPK507c/RW/2ERzBK/mCC2flKbBag=",
+   "module": "sha256-t8UuuX0tugik2rkoHo2FShzYOI19W7cMPh17rvkxU3A=",
+   "pom": "sha256-p8xd74Ds+iAye1HOQnTLR75eoGIlXlGfSY8ypAKsRCQ="
   },
-  "com/android/tools/build#apksig/8.12.1": {
+  "com/android/tools/build#apksig/8.12.2": {
    "jar": "sha256-wHDtE5RinXRkGqCQb2Cy/6Hud+Y2ah+TQ39ZcXsa64k=",
-   "pom": "sha256-WJgWeGJfk/8P6JWyCSD1deMowd9IUhW4YTpl8P9g8uI="
+   "pom": "sha256-Lx5y91ARJAzkBrGLESjlLuBSwUkiQ3bxIESpAfJHYJU="
   },
-  "com/android/tools/build#apkzlib/8.12.1": {
+  "com/android/tools/build#apkzlib/8.12.2": {
    "jar": "sha256-KQkclFclL5l93+r7M91lo3OtRYQBKPlFgy2Or9kRhWE=",
-   "pom": "sha256-34UqrcBXJttxaoUJAX1rv/BKEEL2ensGugTMPkq7loI="
+   "pom": "sha256-fFntTsu1V6S/0u2pF/TVRM8A0Xk0M/YnOU1+0ffSvWM="
   },
-  "com/android/tools/build#builder-model/8.12.1": {
-   "jar": "sha256-tczLw9MVL4HvxLmH5xMTZtHgb1WVcykZ61adI8Dkpzk=",
-   "module": "sha256-RkfjtjsUuM+VjWTZjsIRIziIVweE9vRJpBlePbDYxyU=",
-   "pom": "sha256-Z5zJ3/JkLGPShI0JD1mACBX0giiJzNoRprzaUTSnmzM="
+  "com/android/tools/build#builder-model/8.12.2": {
+   "jar": "sha256-gysZ32FL2hgFn3x736oHVgWd0oZt+ysw2ysAucMN9vM=",
+   "module": "sha256-a40Qb1uuAWAmbVe8qgVOZef57GXAF6tl6Osncdz1qD8=",
+   "pom": "sha256-MYe886Bszmep0tC4A18APEc5Wge2TJy9h4/KHF+KsHk="
   },
-  "com/android/tools/build#builder-test-api/8.12.1": {
-   "jar": "sha256-rZmVwtqzKvY/smbxugGgJeC2F+7WYBce8fkCLq1WVLE=",
-   "module": "sha256-RlfxRcMl/rs8u+P3lPu3ASaet2fBaqHmpxX9rMwVvK0=",
-   "pom": "sha256-MY4tdFgSeYg2QrJHz8NZRmonxI+9OytJ4B1c/hIafHg="
+  "com/android/tools/build#builder-test-api/8.12.2": {
+   "jar": "sha256-td3dZQDYKn86R68IaVnlByie+z98Aeoy7T0gGcmxSxw=",
+   "module": "sha256-lyKVUV/3pt59O3lFIwRfuWwuVLRO9Ul6vvjvW80IqzI=",
+   "pom": "sha256-ZT91moP1SyJjDCYTH6m1BlEFFGVetUskIP5rTDQ8Mp0="
   },
-  "com/android/tools/build#builder/8.12.1": {
-   "jar": "sha256-oB+qzJqVojWm0CKcyS0igWOJpzfvZwUTvvxnoRRhEWw=",
-   "module": "sha256-fCWvbjrkHw8U0P/i5gChcGXfj7dEHcBwrCATccTdoQM=",
-   "pom": "sha256-Z40x5AQ0Y+0s1pJpkjc2yLknuHcdGs4mrF5+In4uJeU="
+  "com/android/tools/build#builder/8.12.2": {
+   "jar": "sha256-KcobRrEALeFmYHERTbcI7I7Y+B3Drs10Njl/WLkknWo=",
+   "module": "sha256-iM6yuaNDrt3kl7t3eIuKLfK7ev3KrSVCOg3+OgZeZ9Q=",
+   "pom": "sha256-SXqD1DfTeyCcKu/hXPGRKf6+olFgYKABHCKL4h+kC0s="
   },
   "com/android/tools/build#bundletool/1.18.1": {
    "jar": "sha256-pzNBp5RavLDmuJccexsoAb12UAZEfKDSQ3pCYNVyzqw=",
    "pom": "sha256-XE33suMfF/IOS429YqK3hloJpJof0pMaNZ/TlOy5taU="
   },
-  "com/android/tools/build#gradle-api/8.12.1": {
-   "jar": "sha256-uktVMsNqF4fmjlIk8jcKzTlpQSNLfn/+gqX0eI2J7fE=",
-   "module": "sha256-lxUl1mFonEjEjfg4NkZtgnysiu7k0ZX31btq+cQYRzU=",
-   "pom": "sha256-Sxrkb7JoHdbuSmO7VRH5OdtcfVw8Nft4vqbZC6CCE+I="
+  "com/android/tools/build#gradle-api/8.12.2": {
+   "jar": "sha256-K5MM5un9RRZ7voH4OxDHX3/qY7hqY0zRxWw41kvzBAY=",
+   "module": "sha256-h0Yo72qH0fKsxosJuuKRm80u/BmtYFYJ+jv//c1Rjkk=",
+   "pom": "sha256-jG6hUGkPLkcSVrPZUQhnELqow7+uoauB5WGiQl7B3iw="
   },
-  "com/android/tools/build#gradle-settings-api/8.12.1": {
-   "jar": "sha256-FGGlj+ZyPiyv4twoOKyNlhOF5jnM4/9a9FdU1V0GvE4=",
-   "module": "sha256-EyLPQN0TCYmfmmrdPvVUK1MVV3p2Fe0pkcyOEY6SeFA=",
-   "pom": "sha256-bwzGlXpRe8zh24qtQg3qaieKa0Jyvd0pJtmHSXTQs3k="
+  "com/android/tools/build#gradle-settings-api/8.12.2": {
+   "jar": "sha256-I9tWoKmUM/eR0FQnO+rYhld9FMdencBfF90wetzuwL8=",
+   "module": "sha256-2W+XlUqQToch1sFE9RK707Rv5hoixewN+4CZ4s1xfHc=",
+   "pom": "sha256-JCxRxZnZLqEtDrWoOhjKdfw+CaGmfpy23y94Gp/rFUg="
   },
-  "com/android/tools/build#gradle/8.12.1": {
-   "jar": "sha256-v3A+jZLFmKc3ZKTOmgb2Cg3d2YNP+QqM4eXhMItQo3o=",
-   "module": "sha256-LueWKT4bwBpajNs/PXcSEAj3IApVtXfn1dwLRokh6Pc=",
-   "pom": "sha256-sH0ZIEaLuH9Z+LLAMHEffzF4y/stzoC6JMtvwz2VD6A="
+  "com/android/tools/build#gradle/8.12.2": {
+   "jar": "sha256-9S7F9SNPqgFiDQ4g2KbJqKDJtalnwKq1aET+rN6zZLo=",
+   "module": "sha256-MIidFofwG1W2gejsNmqb7wKE1BhddY8QeVSPRAWoExU=",
+   "pom": "sha256-urkhJ6OjOz+DTcp27giWe/JQUHuk6KpX65x0dcNgIPU="
   },
-  "com/android/tools/build#manifest-merger/31.12.1": {
-   "jar": "sha256-kLwm0BRTWbA9fJQWP0ZSrwo35NuPsvq/M47YbKT75hM=",
-   "module": "sha256-6rDO383GGX0YWidjm+YmgQ222ALREZzjvfAiMQBOX/M=",
-   "pom": "sha256-a0NqmJzjcGY1aouwjWrwhUHNUHUIrjiIi76DEM2dNs4="
+  "com/android/tools/build#manifest-merger/31.12.2": {
+   "jar": "sha256-ZOvXCrbMZbUH9AA1i9LujJSsJgZ5MHlG/a6HYx30Myw=",
+   "module": "sha256-D2pAzsRp2UcBwgrZD5/u9Kvr0jfyiehsyFjupTlaQa8=",
+   "pom": "sha256-+uqUpS+WJF1IJWjpIKKOwNt1+kNvZGc93AtiuRnxRtI="
   },
   "com/android/tools/build#transform-api/2.0.0-deprecated-use-gradle-api": {
    "jar": "sha256-TeSj0F4cU0wtueRYi/NAgrsr0jLYq7lyfEMCkM4iV0A=",
@@ -814,57 +893,57 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/31.12.1": {
+  "com/android/tools/ddms#ddmlib/31.12.2": {
    "jar": "sha256-g5lX+WEQBxPqDu1iioaEzDmqR5Yxw2JJeT5t9+DNY9g=",
-   "pom": "sha256-4lyGu63q8UZyqtVhiiLzxrUJg9jN5Eo/PDkBJdfFRrw="
+   "pom": "sha256-ueS//swhMjz4Lhjl1UfXRfOseYTuxuuOsjWsASZR8Eg="
   },
-  "com/android/tools/layoutlib#layoutlib-api/31.12.1": {
+  "com/android/tools/layoutlib#layoutlib-api/31.12.2": {
    "jar": "sha256-0GvGUCR2MqSk5llrhzEgGfRekAJnxUdsR6W/puP9MTI=",
-   "pom": "sha256-dk21CpI1rQiW4HQDSPz29vh4u6TlaMHPB/DTu7KIjcw="
+   "pom": "sha256-itbrIcRft4bTnS15b5HHgajCmbYYD5o6FMdaFnSUc/o="
   },
-  "com/android/tools/lint#lint-model/31.12.1": {
+  "com/android/tools/lint#lint-model/31.12.2": {
    "jar": "sha256-hDZKm/DyNFQdZo1CMYIhUW/Tpyc0Jb7i7huzZ0yOdyM=",
-   "pom": "sha256-ruSt1ZuF2rghi7Aleu4Yfx3RNf8J8zrodqTpMvUJgY4="
+   "pom": "sha256-gCraRiBnxNrRvTVkK01lgXGamBCVeqirbrfKIksSi+c="
   },
-  "com/android/tools/lint#lint-typedef-remover/31.12.1": {
+  "com/android/tools/lint#lint-typedef-remover/31.12.2": {
    "jar": "sha256-Sjujur/Xnm/Ge872R/tOz+r1m0gbEI98LrpNHFxt6o4=",
-   "pom": "sha256-EsF1c6mJnN0vJFMPOabaRM2RUqlV2rPPYKPZ3sCEQPI="
+   "pom": "sha256-35xbR24xm97zDAw4vT8m8LJL+yMoTGl7Pf4zMUWc510="
   },
-  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.12.1": {
+  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.12.2": {
    "jar": "sha256-BHrs3WbhBhN/d6UsRC8bg9t9boSWiZgAJR8gbH853mU=",
-   "pom": "sha256-rHjCekD4xs97ah+A3yQ4fQNbtMbQ6XG0xiAuih3Qk1g="
+   "pom": "sha256-2emcAoBswncd2gEcyqR/85EwdCT9AOtQxL2hQyc/3mA="
   },
-  "com/android/tools/utp#android-device-provider-gradle-proto/31.12.1": {
+  "com/android/tools/utp#android-device-provider-gradle-proto/31.12.2": {
    "jar": "sha256-ZagpFgS/3h9vdcqFMqOBQ57IH9lY8yeCqwBH+2HZp6E=",
-   "pom": "sha256-vCeYaBVZPkje+BX9j5619/geQFdAL45nMdjFsYoVF14="
+   "pom": "sha256-XU09I5T/e0gXDtOHn2K/a2nplUzzyQBB8XWxZoZOnKg="
   },
-  "com/android/tools/utp#android-device-provider-profile-proto/31.12.1": {
+  "com/android/tools/utp#android-device-provider-profile-proto/31.12.2": {
    "jar": "sha256-PnsJj24+yuMbb3kJw0O07AmqGNion0G/kgd7pLBW9FM=",
-   "pom": "sha256-bQScpUJnsph9kUZNZ3cZn1wcUJxcM3NagRHx/S87HUE="
+   "pom": "sha256-EKFpqvMg+4M+7zb2nTxpwIj+x5mVBy4bQsc5YIPxpkg="
   },
-  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.12.1": {
+  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.12.2": {
    "jar": "sha256-a6fmrCII10wbtfHRRkq6/GpF2HELIEVaLcAq34cmvIM=",
-   "pom": "sha256-lzjKw8yrlOqfvA9+Z9bdDZdUYFHKv5i9/FAKTmxWmhY="
+   "pom": "sha256-I4ljrSn5Ky6zelV35wxdsTe1qn63TcjrqXUDZCxnH6c="
   },
-  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.12.1": {
+  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.12.2": {
    "jar": "sha256-TythBULpGjWjlrBDaKeEA25CuHhwIUYFULmjSVu4JFs=",
-   "pom": "sha256-0X7hfQ2l34nQbinLSmMZJfqRzpOYWdsrwx1YiSoYU0A="
+   "pom": "sha256-FIHYFeK8r8HyoW2nlHjTAN5RYWgvbi+/IUeTFbplOLk="
   },
-  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.12.1": {
+  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.12.2": {
    "jar": "sha256-+oZxmj3F3kZffgwCMYRBTCf4/VOjT9VXKJwL9t80AkQ=",
-   "pom": "sha256-zn009lghOuGfOQJXUL2r4ufcW6xH/Fu+hrlZtbjv4L4="
+   "pom": "sha256-RSwcC1x0SnppXYuGNvosGumsmAT+dC0Dw/qUHnm1X4Q="
   },
-  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.12.1": {
+  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.12.2": {
    "jar": "sha256-pPNKrg+f+gJtv3FRQ23XrlO+y3JiK0DyxHnKyJQ9kxk=",
-   "pom": "sha256-VYK27fk7nEWHvDQahq0gpRKTFrlnEiZbdLBLSLPs6Q8="
+   "pom": "sha256-Bud8RLjOe05eUXEkb7wzMfe00C/AennB3xw9vRoZW5Y="
   },
-  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.12.1": {
+  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.12.2": {
    "jar": "sha256-wfbrus2tVZtu/k6qKVYVUrMxVjlfBpzZcD/aCcRi3qY=",
-   "pom": "sha256-5CZoQl9SbfmVdbMcWL8UPOQ+wtXsfkLV6DIKbHvkO5k="
+   "pom": "sha256-/TMGgIC5JPVN6pbV/i7v6r966F5PIdVjrO0KaNvBm7I="
   },
-  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.12.1": {
+  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.12.2": {
    "jar": "sha256-1Cm5MS3/oFAzgdHuGxipmb2QHnRWYSsvtIxqXVosr4g=",
-   "pom": "sha256-iIWcDrlrH/lFNvM/mJ/UFZb+Kz+0Em4DCcVFuu2LQH0="
+   "pom": "sha256-YJulJcBE6+Em0Q3nWNiZnG31wUEGUnOSU1jmR0lU5pQ="
   },
   "com/google/android/datatransport#transport-api/3.0.0": {
    "pom": "sha256-FTe+vUTaLrfjvnP8QlnhEW8qaKUwX0/iPGzqmm+E95E="
@@ -878,14 +957,14 @@
   "com/google/android/gms#play-services-ads-identifier/18.0.0": {
    "pom": "sha256-T7byzYsik6Sujlx1It7Qg4Dsj0/KYP5Fg4f1qvTUhGo="
   },
-  "com/google/android/gms#play-services-base/18.7.2": {
-   "pom": "sha256-gyO6xQTEJbanm4DM+nKjandXfnVOQBr81mpGQlj7rxs="
+  "com/google/android/gms#play-services-base/18.8.0": {
+   "pom": "sha256-+K6Gpqgh8bqQ/kg9Q9VPHwNF78n1EkD0ZdZQ99cAvyk="
   },
   "com/google/android/gms#play-services-basement/18.4.0": {
    "pom": "sha256-Bcp8Cs4NYmCTH5ftMsYM5ZgHH/Vg0/pE9J5vBpXStoc="
   },
-  "com/google/android/gms#play-services-basement/18.7.1": {
-   "pom": "sha256-Bz9zJctDBQonNnp0A0i9sqR9WpHCBaBwAmeWWP3CJGg="
+  "com/google/android/gms#play-services-basement/18.8.0": {
+   "pom": "sha256-eOf/c/x9fOkTDwcLRb6dMLXnVRvC8sp1yavgsbf3DKI="
   },
   "com/google/android/gms#play-services-location/19.0.0": {
    "pom": "sha256-zOYKDEJQ5b5tM/RlBbpyaQSKaNR4hiyHv3Ycae+E2j4="
@@ -920,8 +999,8 @@
   "com/google/android/gms#play-services-tasks/18.2.0": {
    "pom": "sha256-a5nEioldFV5Yq87mbMIhRtuDq9XYTK9sj3oq6psbzSE="
   },
-  "com/google/android/gms#play-services-tasks/18.3.2": {
-   "pom": "sha256-KOUpZpypFrcRhKfaWC12GephFqayhz0rGiPC89neHNo="
+  "com/google/android/gms#play-services-tasks/18.4.0": {
+   "pom": "sha256-XiYxNAyiqLhf5Kko/X8nKqE1J8dWVLISMsFHY8FPDrM="
   },
   "com/google/android/gms#strict-version-matcher-plugin/1.2.4": {
    "jar": "sha256-3xtItno8X+pyZ+nlHSDeR1eBi26O1XZITHTJbqKVEgA=",
@@ -947,8 +1026,8 @@
    "module": "sha256-Z19xdCWZ2MpuhuILly/DQ5dVpMYDEI2FUl8qrPrbIzc=",
    "pom": "sha256-eskt/D+7321oyAaO38R1BejHN/7liUZ4jPFBSMF/dtI="
   },
-  "com/google/firebase#firebase-bom/34.1.0": {
-   "pom": "sha256-oyhReVY6oPd+hY7rBbvv6Ll2+90MqkCp5cd7q5PXRms="
+  "com/google/firebase#firebase-bom/34.2.0": {
+   "pom": "sha256-UKlfS0dxOBCAKp+XAGWB1ytZ7ELGVYpCqMwU8c5mRuM="
   },
   "com/google/firebase#firebase-common/22.0.0": {
    "pom": "sha256-MV2rQ18HKsavNjye/9HpjbFoPS+HpgfwDVA8As2Eexs="
@@ -972,8 +1051,8 @@
    "module": "sha256-Vx/qTssBMKrx7Fxw7OTFGkI8w3WIIig0z6DpExMBjdY=",
    "pom": "sha256-bffzlGPH47rIU6TDnrajmc8gTeGDM7VEk741v2ygvmI="
   },
-  "com/google/firebase#firebase-crashlytics/20.0.0": {
-   "pom": "sha256-qi2TNchYPgBv6cA1GJNZrXJ2JQG4M6S7IETi5FOCweo="
+  "com/google/firebase#firebase-crashlytics/20.0.1": {
+   "pom": "sha256-xpF8S65K0Gzx9z7V2HYdHZ983jE+8lLUn1aoB6VIGKM="
   },
   "com/google/firebase#firebase-encoders-json/17.1.0": {
    "pom": "sha256-yCPL7XoOdb8w/tu6Qv8cDIdS49wW7cz30PLl1stpx6g="
@@ -996,8 +1075,8 @@
   "com/google/firebase#firebase-measurement-connector/20.0.1": {
    "pom": "sha256-exiY9N12nBHKu6lwJUbWiAEV6B191v8ra+JI7hVtyLw="
   },
-  "com/google/firebase#firebase-sessions/3.0.0": {
-   "pom": "sha256-UfvrbFOxJBDN7JBAARdh73Aj0EbK0BmW3adOx8GGhqE="
+  "com/google/firebase#firebase-sessions/3.0.1": {
+   "pom": "sha256-OIMBaxVg+JFVP5bvcCHJPNFSS+/rUw+cY7uo1h6LabQ="
   },
   "com/google/firebase/crashlytics#com.google.firebase.crashlytics.gradle.plugin/3.0.6": {
    "pom": "sha256-TcBqs+b+SzIGnYHDWGN3AFOKK8f6Z45TDpNS3VqCkB4="
@@ -1088,8 +1167,8 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.9.0-rc01": {
-   "pom": "sha256-8oCiSG0FETN2v+hnUEuQ2VEkL9DFwBi2UcC+tcTa6eA="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.10.0-alpha01": {
+   "pom": "sha256-S6pDCUYcfJwMRovMUU8bSC87x6mF27OY80fiOM3hujM="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
@@ -1453,19 +1532,6 @@
    "module": "sha256-ujmAw4GOCFgtyLsMoPk7VhW/k9lWTL40Vm+ZP3T0Ni4=",
    "pom": "sha256-41EWXbe3va3HmtEc+uKLld3wZnaeimKvU0V39Q2eqWE="
   },
-  "com/github/bumptech/glide#annotations/5.0.0-rc01": {
-   "module": "sha256-pf5zlSZUrdVw3EuE5w0KeoQK5QZyqENfmFFs9WqWexE=",
-   "pom": "sha256-g+AAH5lPJWhjyc4wzYMlf7qjQEayclcfyGQ0O8x43TQ="
-  },
-  "com/github/bumptech/glide#disklrucache/5.0.0-rc01": {
-   "pom": "sha256-rTCxr8Od/ObYsLN/OXXMI1iY4bM67RBfEUoqgPlH9zM="
-  },
-  "com/github/bumptech/glide#gifdecoder/5.0.0-rc01": {
-   "pom": "sha256-bWon0m4DSok1jGLEO7/aF+vyDM4I5GItBHhFUrnEXrY="
-  },
-  "com/github/bumptech/glide#glide/5.0.0-rc01": {
-   "pom": "sha256-t4B6qZ0o2S98YxD/gOEo36btXUzZsH7sQKuU2Bi2kQE="
-  },
   "com/github/hypfvieh#dbus-java-core/5.1.1": {
    "jar": "sha256-fSBud79i3+AOwgR2bsnMP1d8Q7V5DV8G4y0z+DSQtA4=",
    "pom": "sha256-Mc5TzmTFMUe9rMPnCbwf4V42DaWHMfGGmX1OuR+qMGQ="
@@ -1520,26 +1586,6 @@
    "jar": "sha256-OfNnW5EObpuTgl+ChL7J9K0wRM0gpvfI/54vhpXr8h4=",
    "pom": "sha256-6oYs472WzLjKNrjp57rvLaP7v73CVrrqqMioc5EQdOc="
   },
-  "com/github/skydoves#landscapist-android/2.5.2": {
-   "module": "sha256-YmhywJ3EQF8lcmjDNv5Av8kCXPJg6o6o63+qXojeZMQ=",
-   "pom": "sha256-6BGYAvQ/brkd73zZY4sYL+YNpcRrOqN/r2hLCjNFzeA="
-  },
-  "com/github/skydoves#landscapist-glide/2.5.2": {
-   "module": "sha256-7aEVo6/E9HRwA6b1bET0lDXFaBg/hIgj7sVEFs0BTrs=",
-   "pom": "sha256-oVjPl7LVUBMQYJ3qw3zsm04It4IUSysqLNst64S74g8="
-  },
-  "com/github/skydoves#landscapist-placeholder-android/2.5.2": {
-   "module": "sha256-3SfqI2M5gt9CqHmUy2U7CIdwUdWbfs+ZZSTBQpuVfss=",
-   "pom": "sha256-4T/Dd6jCSu1UHP+sl9xa3rfSio2M/MnGO8rLuVxderY="
-  },
-  "com/github/skydoves#landscapist-placeholder/2.5.2": {
-   "module": "sha256-GSVaQhRwSXRyzvF4S4G96XisPmXth+8zrUdqhQnNlW0=",
-   "pom": "sha256-XEJKYl8bpNzYxyBus931KNMIfvHTwkrhJadxS7AfTMk="
-  },
-  "com/github/skydoves#landscapist/2.5.2": {
-   "module": "sha256-nQ0g+QS4LvpYYW3O9Ioyw3HKwE/x9LuGYfgMFRMYTfI=",
-   "pom": "sha256-E5Rx6eHau+k0lPp8g++zzlIrC2ZvZ0HemFVMNWDh6Ko="
-  },
   "com/google/accompanist#accompanist-drawablepainter/0.37.3": {
    "module": "sha256-M/O1/0mKSsp0U3Nccx7zo+X3FBkdEjKijeg/dtNC1VY=",
    "pom": "sha256-ambPsAooHoQHAXIlSRPvIKN/W4QR0i69BLyAWnHk0t8="
@@ -1880,16 +1926,6 @@
    "module": "sha256-sulz7WEYTDMNpU5+YuW6STQLZkh1x8PiLfjvSWB8TXA=",
    "pom": "sha256-aNCp1oSYz/jQM+gJUKihDamZiE6Y07RMiNDpsAUd4nA="
   },
-  "com/squareup/okhttp3#okhttp-sse/4.12.0": {
-   "jar": "sha256-v/T7yu96rC2RDU/0ba+qTm0V2hJ99rrJchbaRpQ6fUw=",
-   "module": "sha256-c+RIzK9gfU9gO4tuZmGHKk/6PCZBGTyLvE1r2h5Ww0I=",
-   "pom": "sha256-lKunzO96e5DcolIFhb8LEjNtyO+U1ZGWPu2sV3lnkzw="
-  },
-  "com/squareup/okhttp3#okhttp-sse/5.1.0": {
-   "jar": "sha256-OQcuhhe1MnqVEJBZmbnb0w5Mx/EOQ5kb9uuvpviGVu0=",
-   "module": "sha256-DUDRBjDOEGtUKMCqzyJHbEyRL9neROdeMgczJJ0iYqQ=",
-   "pom": "sha256-fsiVbKQHXbrRJmkkCCYgcnSLZetJUfR98okD2siiaI0="
-  },
   "com/squareup/okhttp3#okhttp/4.12.0": {
    "jar": "sha256-sQUAgbFLt6On5VpNPvAbXc+rxFO0VzpPwBl2cZHV9OA=",
    "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
@@ -1899,29 +1935,25 @@
    "module": "sha256-9Lg+E7Rr8Q9cccDL82M54X4ttXZwDaNElfulX063g24=",
    "pom": "sha256-hwO2W8qKgsj6H3DHt4FTtAx5FrKQUS/PmA5/IaZQpzc="
   },
-  "com/squareup/okio#okio-jvm/3.12.0": {
-   "jar": "sha256-tfXygLtijp9Y+L0557zSsJGdxm2Q8FuA06qyLxuZy+o=",
-   "module": "sha256-uN1osQceSgX6MRt25UGlSstzlewqYumMORr0zXE4umE=",
-   "pom": "sha256-pAbwPoSUEoYrTDCfayOjrbSQPK6Hg2+A8I8hOCVYNGg="
-  },
-  "com/squareup/okio#okio-jvm/3.15.0": {
-   "jar": "sha256-SD3Dg7EEnSIIkjIqDWpDCEJfCbsFtIxD1Oqp/4KxzRY=",
-   "module": "sha256-mJRUqUrvvClwMoiPE1rNoUqf+0aWDn2EYDkl0mkkHuc=",
-   "pom": "sha256-B45C9oykYT/yWX+8VUHFzleM3MSIOdqJ2nynYFGL+3k="
+  "com/squareup/okio#okio-jvm/3.16.0": {
+   "jar": "sha256-xzfANcpnUYe/EaZ925WBlUvw1cqfPgSOg4syZ88ytcM=",
+   "module": "sha256-h5N9uN2s/m54G1UOVcRgEvRtuvEggD2phbshf0eXWJA=",
+   "pom": "sha256-UZpRemxp4bmF6BsNm3XT3kWjg4aI46CUjnpTYeVHOPM="
   },
   "com/squareup/okio#okio-jvm/3.6.0": {
    "jar": "sha256-Z1Q/Bzb8QirpJ+0OUEuYvF4mn9oNNQBXkzfLcT2ihBI=",
    "module": "sha256-scIZnhwMyWnvYcu+SvLsr5sGQRvd4By69vyRNN/gToo=",
    "pom": "sha256-YbTXxRWgiU/62SX9cFJiDBQlqGQz/TURO1+rDeiQpX8="
   },
-  "com/squareup/okio#okio/3.12.0": {
-   "module": "sha256-LNVdKix2ILnLJdBBuXHv9JUdC/gusaRYzkIwsXNuzBM=",
-   "pom": "sha256-3gtsdWazZJTDnl3+5OWjcHzAYCHyBqbYo4VRLfOYDNk="
-  },
   "com/squareup/okio#okio/3.15.0": {
+   "jar": "sha256-DtQSXgSMhq9+zkRtZU8rqLzF500K4fTePF3ArZqXXi0=",
    "module": "sha256-EWgmBmzrTTM2p05xcqM3UWF+w0S8UKNPmbDSSVmko50=",
    "pom": "sha256-LXN4VBFATurDLwRzouB6sVFrmFCpKAzGGgi0eXkMzPg="
   },
+  "com/squareup/okio#okio/3.16.0": {
+   "module": "sha256-tm9psUrhT7xq1d5d8i5OHJT7wgglcq64fFIL4USco0A=",
+   "pom": "sha256-tJcqa4qGXc5rxH+v5ti5P+aSiWMf5z34e7S0XDdcHOY="
+  },
   "com/squareup/okio#okio/3.4.0": {
    "module": "sha256-aRc2CEF6IRPm+mr+t7RUCyDfcM/aP6Fsc6qk+nAv+tM=",
    "pom": "sha256-QOr9s+epasxcFR3pzL7BKFDy37XL53Ph90zrU2JVggM="
@@ -1966,13 +1998,13 @@
   "com/sun/xml/fastinfoset#fastinfoset-project/1.2.16": {
    "pom": "sha256-kFgkJa3B9AtBNi2vuVFzkxIlrKpeeWINXmvVL2Rikro="
   },
-  "com/yubico/yubikit#android/2.8.2": {
-   "module": "sha256-IBJwMeoIEt2rL+RNs3+jLRWkBZjfHBmmcI7v/5gg+QQ=",
-   "pom": "sha256-vPC8sTd+GEEk8AmNlrBTs54kyYayV9t75Yrfi9M+c5Y="
+  "com/yubico/yubikit#android/2.9.0": {
+   "module": "sha256-HDolmNPEyaCCh/OhQHpEr5UzMEsg4pfICtJ5rR1prWo=",
+   "pom": "sha256-y1pb0vasa22arPH3C9ptuj+ftdq7meigBV/pblFVk24="
   },
-  "com/yubico/yubikit#core/2.8.2": {
-   "module": "sha256-g2HwADkr+c44YJEEavnFsPMayjn18tJ2L+v6vsKr53o=",
-   "pom": "sha256-dhjMXs2kZBokAkgrZztCmRgVvx1O6pjp7X8Mg1uXfxU="
+  "com/yubico/yubikit#core/2.9.0": {
+   "module": "sha256-wkGvn3JT+XgsKV5tAl/pf/6Y1ogPkOlqkkt8jgG6Bkc=",
+   "pom": "sha256-TpILTO9UFS+cDFN2c7AXtIm4EU3zD7hOQY1qfZrswqo="
   },
   "commons-codec#commons-codec/1.11": {
    "jar": "sha256-5ZnVMY6Xqkj0ITaikn5t+k6Igd/w5sjjEJ3bv/Ude30=",
@@ -2107,6 +2139,90 @@
    "module": "sha256-H98y9GIf2USKQ5qH/C0PsdjqGNKqxHmz5WLsTUimixY=",
    "pom": "sha256-o2hdlhu7LJT6mvm1oIPzFK2VMJ75awWZItaBQVoKn5Q="
   },
+  "io/coil-kt/coil3#coil-android/3.3.0": {
+   "module": "sha256-CnnwQL5OtVIApOhmZPEcQ2pFnUwYYNvV7+QwwqoYp9Q=",
+   "pom": "sha256-t1CMn/pl59zaAzCZl4v+g6mMZSoWVaQCtPVEQK86mzs="
+  },
+  "io/coil-kt/coil3#coil-compose-android/3.3.0": {
+   "module": "sha256-MagPQEUiRuiw6owLKDNAB7xhiUOajyElEU/oQezOLyw=",
+   "pom": "sha256-RZvN+N9QJJHOsFZ7ffCJr+Xf/rSKc0+z0SUyd36SnGs="
+  },
+  "io/coil-kt/coil3#coil-compose-core-android/3.3.0": {
+   "module": "sha256-P2B1E8op8bCRQNKZelJr5x0weAE5FdjDDeeo7rFkwhc=",
+   "pom": "sha256-UGnYqoEzIP0ngn63BSdfZXY5/DWIwXzqBB4eB8cOgQs="
+  },
+  "io/coil-kt/coil3#coil-compose-core-jvm/3.3.0": {
+   "jar": "sha256-2YHAj9qk+8qXVJkplCP5UAWGZrQR6uLgPHkVFIPcxh4=",
+   "module": "sha256-2szxqDpzzjc+Fj377+rqQxYvljSGYFjIiM4seQjqwKg=",
+   "pom": "sha256-V/rJ/UPPbLCr0B4fuzQuhlQNkOS9OcgMt8SoTD3kS9s="
+  },
+  "io/coil-kt/coil3#coil-compose-core/3.3.0": {
+   "jar": "sha256-FD/TxmqNFLufVnfGpGMqfqWqSHlffjTBac9rkq0amiU=",
+   "module": "sha256-IobTVf1atg8jI54FbaOH7ZHTDxc0OryszJx6vVkvTb0=",
+   "pom": "sha256-3Zza6ne8JqYFWAo67Jg9AozLIRK6Yhe2eeG1fSQ0RDk="
+  },
+  "io/coil-kt/coil3#coil-compose-jvm/3.3.0": {
+   "jar": "sha256-/iw/e9bW5FqyWCvSPvOiEyjU+K8m0ec87e7cH1WvkIo=",
+   "module": "sha256-XeSjnyda0YtndUiHIts8YZ53DHEOAyjYbXSUkevi1bM=",
+   "pom": "sha256-CJfwAdr+kM5SdnKcT9tmNiV8Y57mKD02pPvWJUh6jDE="
+  },
+  "io/coil-kt/coil3#coil-compose/3.3.0": {
+   "jar": "sha256-QRGHLQ+qiCf/RqPSExVMB8fi4VWJ4lobVZFPtMc+DCs=",
+   "module": "sha256-zEfkZ/z3jkvu/cd7JCOFwuRH2OsI033XzKh924BvUKA=",
+   "pom": "sha256-3evuGExa6a2fGVjUH62IG/TKX42OKzLa1IKlMOps9Gs="
+  },
+  "io/coil-kt/coil3#coil-core-android/3.3.0": {
+   "module": "sha256-bA5LeQNyRd+zcLaIF6YTcY6xXKLGbTc80boq0duNc80=",
+   "pom": "sha256-zWJ6/T5NSmDwTHp4IWjVf+5HDGrnqodAjxpkT0FyUW8="
+  },
+  "io/coil-kt/coil3#coil-core-jvm/3.3.0": {
+   "jar": "sha256-RUyCXvUqPOvNTsNHPmtTMj6io0YIar1Y4bofdlEaSNo=",
+   "module": "sha256-KSOw/zMRPqXMuxYacmUr5SrFJ1YlzS6z96mF3jHqkmM=",
+   "pom": "sha256-wvdy8Kt0fdQcH6qr+UMqUo7mAD0U1NMO06VRfaxreUc="
+  },
+  "io/coil-kt/coil3#coil-core/3.3.0": {
+   "jar": "sha256-sUdN4K9sMvAV00KzBQ6wg0UcsIK3PoDnWrHmDXhf/DA=",
+   "module": "sha256-c2KNSDYGhdQCraxXHzBtXtTyjEwgPa+RIkCTHt1g0qQ=",
+   "pom": "sha256-0L6GTehC01zkI5tC+zvsD+WORAQ8R41HMYub0naIQTE="
+  },
+  "io/coil-kt/coil3#coil-jvm/3.3.0": {
+   "jar": "sha256-vKRiPkNo3/33E20SNs+7EHBV0VezxMbYkJCXZVGOvLQ=",
+   "module": "sha256-rtY1IAqw6aecSdQGP9kWh3fwjPHjkLurXQwWYtkGbUo=",
+   "pom": "sha256-oQYNOHHthLXqJOLAPCtATETvBIiH11yQvkd7wVpy6ug="
+  },
+  "io/coil-kt/coil3#coil-network-core-android/3.3.0": {
+   "module": "sha256-GshlLsiIXkojJoJS6QZeLOBsNO8f3+V4s2Vfl26J1GU=",
+   "pom": "sha256-6xIs6/G97tXkMuMBrBJ491hq4IlyQiA8VpnnWnJ+5b8="
+  },
+  "io/coil-kt/coil3#coil-network-core-jvm/3.3.0": {
+   "jar": "sha256-hT4wBQPUnX3y0dj6ja7Rmigu+YbzL/neF8+ec26cRD4=",
+   "module": "sha256-HQpgFH/Wh3hFnVALRSqbigax3IEHerZCXjVU5MDARjU=",
+   "pom": "sha256-hFWDjPEvKjGZEzEpyWt2le4KAFwwNmZDqvDRQYCG1AQ="
+  },
+  "io/coil-kt/coil3#coil-network-core/3.3.0": {
+   "jar": "sha256-37nyRUWBHiLH7ri7xUmqZe9WnskDKK2oV4DGjcCtUMw=",
+   "module": "sha256-brQ3m6xJ/tocXBqLqmTfFhgjZN7b3hedyWJ48efqzPQ=",
+   "pom": "sha256-xUCmNHex+Sjq/9pASnDQibR3/q/ecqli+PBiIYLh4bw="
+  },
+  "io/coil-kt/coil3#coil-network-ktor3-android/3.3.0": {
+   "module": "sha256-RULeqiiD8JsXytf5Iy4vBVD5mIqJ3KaPQiw0uNh5fhA=",
+   "pom": "sha256-XlzZuYiBFeGJGwqfE9JK7OB1cxdJn8JEpmmIAb2Pw8I="
+  },
+  "io/coil-kt/coil3#coil-network-ktor3-jvm/3.3.0": {
+   "jar": "sha256-NCvHUF/GFjAW6dfIeI93ZzHnfPkMdCfXftGi41k2yuY=",
+   "module": "sha256-PaNky2vtjbS+jCV6uhqAehyy6nvtPIbcVaDgMGCVqpM=",
+   "pom": "sha256-4W9gwjKY0VHAobNwDPBm21zzUQudRSV/bRvptE4dQKY="
+  },
+  "io/coil-kt/coil3#coil-network-ktor3/3.3.0": {
+   "jar": "sha256-VXfr9eAOrZa9AuOtrZ2SRNyFsIGngYQHRrFdVh/zRBg=",
+   "module": "sha256-hP7CAksmRPHG3ct2CJrh1gB9TfF+aZX/WGGhvNAk2Wk=",
+   "pom": "sha256-gJYhLGTiqYnTAKqKHuXYOmyC3RYZ19lbFDTEGPBhTtw="
+  },
+  "io/coil-kt/coil3#coil/3.3.0": {
+   "jar": "sha256-KtJdjAQtkRdHpIYIWIbhQ3GDTPKvzwKHpCPXlckaYlA=",
+   "module": "sha256-4CIocRU3cyeBEx4o2ej7ixD2GWoFDEFv8gtWdlJMows=",
+   "pom": "sha256-U8IQKP+BBqdUQbw8bdnlefd9qCRaOhcqNrwdPIpJxR4="
+  },
   "io/github/osipxd#encrypted-datastore-bom/1.1.1-beta03": {
    "module": "sha256-GBor/eTN+9+f93hUMI+MTRb8AdlXlmZGt9C3uIUV27A=",
    "pom": "sha256-reYGV+QHTK0UFv+kvexfP0O3zL8m7G7lcbADwKlrq5Q="
@@ -2119,14 +2235,6 @@
    "module": "sha256-jD8ePehOFcwUKb4ZlnBqMrMRs5GeINdZgxFQSQkyaPk=",
    "pom": "sha256-WMAz1/rb9gj20GhvBqOFmNTTR5uFnLUyBbMLK3bcAfA="
   },
-  "io/github/pdvrieze/xmlutil#core/0.91.1": {
-   "module": "sha256-ml0JULR4s+Hx+Pg4HKBt8u7P4mbIOh9sZFG1I+Z+tCI=",
-   "pom": "sha256-uiWQIiFBRKD/rLYsNqCQAs38gpzsQ8f2bRDFD1Ac0KY="
-  },
-  "io/github/pdvrieze/xmlutil#serialization/0.91.1": {
-   "module": "sha256-Y2E+8kbACKXn7vIN5pTnupH3NvuyuPKrk5phJ3eeXBA=",
-   "pom": "sha256-F5plNVCk6MvEubBClLhtWdV0dptRHQaNDDAz8IR9mzw="
-  },
   "io/github/reactivecircus/cache4k#cache4k-jvm/0.14.0": {
    "jar": "sha256-AFawtCFJsLOuEFDFCmqddyw+66sPyIs6AOgHsqGgBms=",
    "module": "sha256-xPewTXNix7g61pgLtO0AyhYTiS/9kZ3CexwtNeZRV+s=",
@@ -2137,32 +2245,32 @@
    "module": "sha256-0w1VvLHRtgjT13QBNIipFT8J4KUZpZzqiT2JWzRBtNM=",
    "pom": "sha256-0rcanG8PxQPNnr5u5KjxEFcQI3CQOHxH0/Fnc7xSXfo="
   },
-  "io/github/vinceglb#filekit-core-jvm/0.10.0": {
-   "jar": "sha256-B+C9sdlv+YchT26retqIEevZOliCbsZuJxq7ktwYlNE=",
-   "module": "sha256-T/nu6KRSva2VHO5fT/0N1iuqkXSzTyBnBvftA621vvI=",
-   "pom": "sha256-AwfNkDUTDLJBYwmk2Ry6xYeaZbUCTvS0QrWJ14A4bVE="
+  "io/github/vinceglb#filekit-core-jvm/0.11.0": {
+   "jar": "sha256-oE3ErfkqLsu956S+S7cEKezG11SOX81V3p5K+2yMPtU=",
+   "module": "sha256-3vJAzN83paUQ2VcSv6w5zzYXOWrDP4swn3X9/cE5raU=",
+   "pom": "sha256-Ela4VXv6asdGaLu2f4O8VDAquYtQoCPbOqDixGqimfw="
   },
-  "io/github/vinceglb#filekit-core/0.10.0": {
-   "module": "sha256-CFv9zVJQ9CBD9WI680J1zEgq1lkYxBCSAw2kHQYvtJc=",
-   "pom": "sha256-ANX56u2GG1jhkq6Dee//xNrtVkK2EeBVGHUGpa0djGU="
+  "io/github/vinceglb#filekit-core/0.11.0": {
+   "module": "sha256-qCGFmc3q46fuT/67AVceI5qQSIoPdtHEfCcJ6oBvjtc=",
+   "pom": "sha256-SZeleyQSV3BIgZS6OlqbBwSV8Yv7LOfeukmIhqM2B1k="
   },
-  "io/github/vinceglb#filekit-dialogs-compose-jvm/0.10.0": {
+  "io/github/vinceglb#filekit-dialogs-compose-jvm/0.11.0": {
    "jar": "sha256-LTc5xKYBv+oH8oVH0iEZ+He/W+YeWQD3hiPvjC2JurY=",
-   "module": "sha256-PFKXCjf6DUsxVGlhzJeUym7kfLJ8rj/17TgsWzJN2/w=",
-   "pom": "sha256-F/j5Oi1JB/Sn6U2nk4SVu5hdNNBKQEvcKkcvpT3sDJU="
+   "module": "sha256-OcDMGLOwOfgCQr6iWRYkYtyN9/gQxnakf+vogrw2Em4=",
+   "pom": "sha256-W4BoNeoJLhawxczrciFAbOBdwjWJxq2s6M5vzi/mvXs="
   },
-  "io/github/vinceglb#filekit-dialogs-compose/0.10.0": {
-   "module": "sha256-ApecZYFvmuMtds8xxzRKyQ6Pv94+FNaIz/7m9WQy3V4=",
-   "pom": "sha256-qInktya0ValjoW5fXnEq6LvKMVkzCoE2JsSiMxLSDWc="
+  "io/github/vinceglb#filekit-dialogs-compose/0.11.0": {
+   "module": "sha256-uS7vHd67+EkGsnrKn7epb5aU0VxMNfX5/dzR9XIYHOQ=",
+   "pom": "sha256-/4vLN2D+xTAaUC9BPKcwjXr9nBmP2z0hipBNij7SRW4="
   },
-  "io/github/vinceglb#filekit-dialogs-jvm/0.10.0": {
-   "jar": "sha256-WJN6BwwsCgOHNOkqtRYikxz00BxFqvPm/oxWfNpgsgo=",
-   "module": "sha256-JwK74lE55HooRgxl/cy6gvF58ePhSG/Or1kbfFZSxW4=",
-   "pom": "sha256-D/lmImWspNOCdK5ZzxFM5FIcKlYC9xmgHn+sEw8yjdc="
+  "io/github/vinceglb#filekit-dialogs-jvm/0.11.0": {
+   "jar": "sha256-n+Rbw1z6aIWFs/3uxEYOtNnzEGNBK5ewpfuOo1K4Oj0=",
+   "module": "sha256-cuXgr8rfZFJl+4XdAeublqOZiYO7IU/E0ecefDmt8FI=",
+   "pom": "sha256-kfuFAuirR7MsKBBaWrlDFn7n2kAD4spo7qfb29C+UCM="
   },
-  "io/github/vinceglb#filekit-dialogs/0.10.0": {
-   "module": "sha256-w77vxub7r5psgoTHbdXC7MmVJnvHoHGauqWeZ+ja3Kk=",
-   "pom": "sha256-VAe+r5Hx5nKmuyQHz40X2/zcqE3DFcFaSe4OC6NJL+8="
+  "io/github/vinceglb#filekit-dialogs/0.11.0": {
+   "module": "sha256-IkZFJr5cRp59zC7yzSU5CqpvMLI0QcPhsasrzwOd1s8=",
+   "pom": "sha256-bdMtQ4xyC8w8qxQdnJ0H0rttpJEJTZxKKi4d86VDIb4="
   },
   "io/github/willena#sqlite-jdbc/3.50.1.0": {
    "jar": "sha256-OEuIC9rwojorMvIKrs3KrWiTiWK7Vf3PrLSVJl+g3IE=",
@@ -2204,189 +2312,163 @@
    "jar": "sha256-3Vl71nXqoELz41eGSNkFDIE8RZXF3mhp753btEkAYDE=",
    "pom": "sha256-0g00aMt01WvlXtPUb2PKOO5LygkY2arXJ3pEj24HpbQ="
   },
-  "io/ktor#ktor-client-cio-jvm/3.2.1": {
-   "jar": "sha256-9OKHKOYX2631cE8lyeEDHWvQV7bUxGkP5M/5MTGbZNM=",
-   "module": "sha256-eAcHGpM2IyAd7Ko/PEAC1+YDiQt6H8DAXm+gpcwuC5g=",
-   "pom": "sha256-GK/9Fl1yoVy/DG9aJ+kD0lXYTSWNHPd+OXu5u0ZOgJM="
-  },
-  "io/ktor#ktor-client-cio/3.2.1": {
-   "module": "sha256-CGArPc8ZxG1gpVAC+CZ5pgxxL70Y7ycjDwCakPl0OUs=",
-   "pom": "sha256-eoIAFkAyn+uRre7KBvOx9Ntmb7mbXVC7lq8rNSRPUAQ="
-  },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.2.3": {
-   "jar": "sha256-wOk4xRcaAMPoo2F9BzZzJdoz+OMVCb1I6lpY8xxGQQ4=",
-   "module": "sha256-Z0ZsqQQm4gUq+yJfktRBNa+r0k+FF2yD0faokOmVeZ4=",
-   "pom": "sha256-aBIUWXb7jKDjzXBwyrhmOtSIHAzZ7fItw3uDBnc082s="
-  },
-  "io/ktor#ktor-client-content-negotiation/3.2.3": {
-   "jar": "sha256-LxptI4eDqkopfe4QSTpaszhJw7GoWTPxHCcPaSGWiSo=",
-   "module": "sha256-GgoBfCIaWPi1VAFiUsCX+qkiIcdchTzPheEAj4O/snU=",
-   "pom": "sha256-7ArhYCMcP7aWJXuNsJ8FxPMcWl3otARb2bG7s2V4zac="
-  },
-  "io/ktor#ktor-client-core-jvm/3.2.3": {
-   "jar": "sha256-3w8qPeIkXvswUwHeuusWnY2s8wTBlS+NaDQ7TWdH7hU=",
-   "module": "sha256-y+SKv9Hi8T0b9jFj4ahIlAesW1nKi2+gxy4LnHMagKw=",
-   "pom": "sha256-A8TSXImAZu4Wmyv/PIhl8X0J0M8S+drx2RgfF+7+U9Q="
-  },
-  "io/ktor#ktor-client-core/3.2.3": {
-   "jar": "sha256-NN+8BT8xrQwxi5C7HAEsHRT+WlLdfmVn34xrTH7zrLo=",
-   "module": "sha256-gDCDZMubXzfkfBtPZrZxdKpQrzT1eqqZ/Quqt7uK1q4=",
-   "pom": "sha256-nH9OPK6DF4DLi6T16dXwVRbJIjyku+BAdTvMirMZXik="
-  },
-  "io/ktor#ktor-client-darwin/3.2.1": {
-   "module": "sha256-BLoSg4rPiEkr3z5n3+zFxHrwMzQ0A+cNIXYpWU+EpDU=",
-   "pom": "sha256-KpY5iKi4zNnf3jJw/+olHQeKZx1RK6MvkZWOQLd/IwQ="
-  },
-  "io/ktor#ktor-client-logging-jvm/3.2.3": {
-   "jar": "sha256-aef7r47suAspV6e6vHV2JNYNueNXtxVbiO82S968nDc=",
-   "module": "sha256-t7EcUxr+OYes1+YAWNxaeaQY3tkaBmr9xAgKtNod7IY=",
-   "pom": "sha256-dSEliWanPyIkE/aqgHnWG8njK3/I2jiDv957GfzpDTA="
-  },
-  "io/ktor#ktor-client-logging/3.2.3": {
-   "jar": "sha256-yZ1JZTztN7x1HJw9vkr98ALfD2O4X8+pFUK0viluXZM=",
-   "module": "sha256-L34IeMZuUGtXT270k70Zv41yWCISas011/IuturcoCI=",
-   "pom": "sha256-sdNWJP6tkO03i1nAi5Zni/qVfbao56at53W6r7XcU7w="
-  },
-  "io/ktor#ktor-client-okhttp-jvm/3.2.3": {
-   "jar": "sha256-tfcsp1OU4BL5DttbzG+Frmazfycqo5b1ZSrU+QSs+LQ=",
-   "module": "sha256-8/OLQN3O6S+8hkooDJMi+4oHmLDM3tl+9ONqhK1L3+E=",
-   "pom": "sha256-E/gG1gjTGDBDPe3bukyVMLZ2AOuNFLVR2i5RzxPc3Bk="
-  },
-  "io/ktor#ktor-client-okhttp/3.2.3": {
-   "module": "sha256-9riqyqWjOuT/vPWVk9bTTK1IYTqs1eikgkHH6UA8kI8=",
-   "pom": "sha256-QsWNeqdKprFwBr/P2o4znS2EoAH2eZCzw/VP5tzs9nY="
-  },
-  "io/ktor#ktor-client-websockets-jvm/3.2.3": {
-   "jar": "sha256-q0h8E4ZObwjb2As3jNbB4YHEIhcoD/DmfsCnPlEZWP4=",
-   "module": "sha256-p9L+qBvWen6VMG0IqDPjtIuEnwlX/RRMQQedXEijix8=",
-   "pom": "sha256-AfIR1rRD+S8b19Z0zUrQ+mEvtODgdBtg5FkpGQWNY9E="
-  },
-  "io/ktor#ktor-client-websockets/3.2.3": {
-   "jar": "sha256-oWXFYzA4xJndmTG6YultPtBhJoKjba7qz4hbFthqC78=",
-   "module": "sha256-RBvKVMaTS50Y+0F2Fd3l9KBu6za7m1O8MEDXCqXNQGU=",
-   "pom": "sha256-tm/hcPzMqyeIh1uh+XNyx/+cUYifDkKlY4iLXkn6xZA="
-  },
-  "io/ktor#ktor-events-jvm/3.2.3": {
-   "jar": "sha256-glzrZ/fNkA3hBWG5Q7Y13lFRvghB3SGl+YaJbUK+898=",
-   "module": "sha256-Gt7aw68ILkhJOTIKVYkJUfAEh1BU4VPvhXuXShTjcO4=",
-   "pom": "sha256-LpjFng/rdJBrnXb980B91GpyigNVcY5fK+MUHk8yiDM="
-  },
-  "io/ktor#ktor-events/3.2.3": {
-   "jar": "sha256-RNGble5oTCaIntVgCM1w+P4szzE/ZnbGU9DjZtUaCd4=",
-   "module": "sha256-NjnGkDzmbBh6U1YDaG57ui5DV51Y6Jt/lNLb7cP3pgc=",
-   "pom": "sha256-tCKt6liEZnCtRLb9PWoeXxoCEodkdvvdHLpi9J9dm/c="
-  },
-  "io/ktor#ktor-http-cio-jvm/3.2.3": {
-   "jar": "sha256-bwu5H6YB+NScctNH/k1W46UuXcQf0lZm4YfLq5SkVkU=",
-   "module": "sha256-Ta4BEgf8e5XCYf7GOBFfttQk2mYPgwZjkIP70KV92Xg=",
-   "pom": "sha256-51n19bi/bpMh7uDfwzmCBHQMi9uh7MtQ22wiAd3gokc="
-  },
-  "io/ktor#ktor-http-cio/3.2.3": {
-   "jar": "sha256-1b7WTQERStzCuwtMiVPhREUR1lLC5DdSWNHFa1unAf8=",
-   "module": "sha256-iRZ0zz684HTi5ogTXomApTD6YLRikK5UMyuZ0zn40ls=",
-   "pom": "sha256-iI/OYohyl/DhTNdHhFGB5+khfkdWeH8O6m2C+3ez30A="
-  },
-  "io/ktor#ktor-http-jvm/3.2.3": {
-   "jar": "sha256-KfevHrbjUH5rmsrab3lmTLAvmcBQsBNoS2ZLl954zmY=",
-   "module": "sha256-e/Ec/3p8oZ5vtkXaGqf8f1V+Hy1pgqXdpN40mSq9PwY=",
-   "pom": "sha256-izf/ET+zQPxv2BQWtwhxUPj1w8TriVlbNGp9SqHFRVA="
-  },
-  "io/ktor#ktor-http/3.2.3": {
-   "jar": "sha256-x3/cJqXTGYbHzfp9hzQou3WqGFiH3hZwzuVNHQL0E/o=",
-   "module": "sha256-MbHdY9iYOZSJnGXaubg3Kw7poCpjdx/fmYWgKzKQz6M=",
-   "pom": "sha256-JeHVt/xVCXcFosSMvv3ncwcU7ZMeDLcx46gZHcGYTA0="
-  },
-  "io/ktor#ktor-io-jvm/3.2.3": {
-   "jar": "sha256-MraE+2yW9I4YoPQYThm7HLfSdTHwSNiIx+0TdP+dfMo=",
-   "module": "sha256-P5I4nG9SxuXHJiGnboME/WY5tznlYxrt7ZemFdF+iI4=",
-   "pom": "sha256-DdPxJPyvEPxWbOkaXG5VUrFuUzjGcqu6MG262Fpcw4s="
-  },
-  "io/ktor#ktor-io/3.2.3": {
-   "jar": "sha256-D8DTgLacMG+LqytwHIFLRjoBmH+JjhSUnPmyaNo2GFs=",
-   "module": "sha256-m5hOGq7etcf7F16M8q4lqP24yGi5H4g2CKDGvhBO7nM=",
-   "pom": "sha256-V/8clI4crk7eAbLmAfcKR4QMdA+ZiC8LGx3pnOvLtQQ="
-  },
-  "io/ktor#ktor-network-jvm/3.2.3": {
-   "jar": "sha256-iFRnMhoFbq+LtWLnOdNYYEujHpeztpAT3k5PYUVwPO0=",
-   "module": "sha256-cba/HBklacZm8sfuBlZ90f4oHlW4mMjENAn/AqQ4nfM=",
-   "pom": "sha256-k6PhLcih8BbdaNhWzq3Ur77cpqk3R9ombdrEb5ux074="
-  },
-  "io/ktor#ktor-network-tls-jvm/3.2.1": {
-   "jar": "sha256-ysIy2fZw5gpZHmblxaRAo7+niYwq25CJXunyTgc+RCE=",
-   "module": "sha256-WXCC5t8bncYhwcEDoHjiTmskqTefofeDn+zjBkVSAGo=",
-   "pom": "sha256-Wj95AtDhiawvoHxq6P6fwbVi1wRaOykZfgIjsVLVyZY="
-  },
-  "io/ktor#ktor-network-tls/3.2.1": {
-   "module": "sha256-jB5JUHzuqeh82FApg+g/4dVwrmjoZ8kehpQTI6Z5B+0=",
-   "pom": "sha256-X0eKpXJScypB/XAJuYmfWx5yRYU5NZNonYj3cz4YxVs="
-  },
-  "io/ktor#ktor-network/3.2.1": {
-   "module": "sha256-xr+czwCWvErz5m1zIpVhlFrHUzHDR+fGsz76UhX5e6s=",
-   "pom": "sha256-S2Qkr4/SG+AuPBvw59kJte/RYQhPOIOVQINmY1GBeIw="
-  },
-  "io/ktor#ktor-network/3.2.3": {
-   "module": "sha256-Zhr2MX9Vmx3MK+c34kV534EtZDs1/99KdUR0Tl5H5ms=",
-   "pom": "sha256-2sBuNQnO2a9k9E0lYg1YlvCCUKEyGli1n91qJsgjYew="
-  },
-  "io/ktor#ktor-serialization-jvm/3.2.3": {
-   "jar": "sha256-vva+Uo3zqLtYS71jGUakbECy0iHvASH067S8F/Nb7nM=",
-   "module": "sha256-ci01sc8mYTIccMUJCohwZm+Tu0bPSbmF6lwqx0K76YE=",
-   "pom": "sha256-/Dt8q9BtH4z0bMqSA1QqcZ6rEh50art7kOwDGOSJadw="
-  },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.2.3": {
-   "jar": "sha256-JbV1lcOymK4/rBGmIE1evkHW7SfZuLObk9T0V3nD5bQ=",
-   "module": "sha256-mZLrukTMaYwDvhiyiERcAQGgoFTxR/AWqzhPvQ86euo=",
-   "pom": "sha256-rOHmALhR7LGRJZ7+tUYjmxmwKioECHIw6ig/Eft7RNA="
-  },
-  "io/ktor#ktor-serialization-kotlinx/3.2.3": {
-   "jar": "sha256-VFjF3RTrUGLufH+u2FZfQIlvnRQ/JNqa2S17u3AjmGc=",
-   "module": "sha256-64t6hmuhn5cRsuiSrOyc/Xk9vrphFK5YBoZt+Vg3+LA=",
-   "pom": "sha256-HMxuxZBvYNUd4Pq8wEsBRKv0a6Z7lGunBYaiEKDiQ2g="
-  },
-  "io/ktor#ktor-serialization/3.2.3": {
-   "jar": "sha256-z86bpgDZCbhyIYQP8mcmhdkczac4vWJ6fHExj3Muo7M=",
-   "module": "sha256-RyPlaOzdRmewojyhLetlCAArXhDgx1jGAxl2zNhXtps=",
-   "pom": "sha256-j57KKp2qdmA+xx0QPegpOLrTigkXN6rfxZayjbySn4k="
-  },
-  "io/ktor#ktor-sse-jvm/3.2.3": {
-   "jar": "sha256-iNZ+NsEgg9VXvTnirzz11h2/GNHZ/mXiyEBHurgV3ok=",
-   "module": "sha256-QHveEwI30SrYD2NNtxJ8oqLTfm6dyiO5u++8qPz7AbA=",
-   "pom": "sha256-4e4BdECvN+r7BI8SSUFSr0EmZ0f5lwkZ0sVjw5CoS8s="
-  },
-  "io/ktor#ktor-sse/3.2.3": {
-   "jar": "sha256-v9hOEB0EWPlspi7NUPfSf1tkRBqAey/BBfNHccOEHg4=",
-   "module": "sha256-5Se+i4AACL4MEWx5Mef+dUvS7PGTB9y4teE6a5Ll1bE=",
-   "pom": "sha256-ogw2EZXBmOfBVG7sm7qkpaX6clOLh5E0kID43o3Yuss="
-  },
-  "io/ktor#ktor-utils-jvm/3.2.3": {
-   "jar": "sha256-UM2PfITl0NM3WcScOLkgpCF8Vwvx3SK5BwZc6tHZdDo=",
-   "module": "sha256-HyTK4coloQjwfH84Lz0l4xYh8YO18VNHK4/hEJYCWNM=",
-   "pom": "sha256-vX/XqrN3QoCAHUfwtQnYP5n1SIumSCn57hbTplbMZDA="
-  },
-  "io/ktor#ktor-utils/3.2.3": {
-   "jar": "sha256-HlWv1H3xXDylUn2CUhdM5s9dccSvdCukqBQsZ8YsrvM=",
-   "module": "sha256-eAav+kVPrf388Vur+934BW+CP8hVqevIHxBqEEXmZwM=",
-   "pom": "sha256-ruj4EZTVhtWm5kOb+Wk3jrRi83WB5FwHHE9gPOmIHI0="
-  },
-  "io/ktor#ktor-websocket-serialization-jvm/3.2.3": {
-   "jar": "sha256-ZVNsfjWbD2Z5gfUWOSzO+BiT7V1sQpz31Y84FB2Zsu0=",
-   "module": "sha256-xo/mmsi+h35Nt6v9eSIyWCjaBipTy/XKBppyqjwVALE=",
-   "pom": "sha256-IcCYA80Tn+qdGM0fE5WAMj/IFfrJ313/mFMit3ff3zw="
-  },
-  "io/ktor#ktor-websocket-serialization/3.2.3": {
-   "jar": "sha256-jtZhH/yJ1u4+0/TcFz8D/u2F8GHcKKNEHRlYyC7+5bQ=",
-   "module": "sha256-W5JtCN36dLfIlo8xtbuuM0dm92QpNR7N0zyXrkuK8DU=",
-   "pom": "sha256-EY2YxBXB9YKCug+/gf1JCOyFFHnqArwgCzxpjKfDiCc="
-  },
-  "io/ktor#ktor-websockets-jvm/3.2.3": {
-   "jar": "sha256-0FFZjkqL0dM+OwvTOWaKQ7yPZoPR8CQOekbtrnqgKvM=",
-   "module": "sha256-qetx7b3i46O81NiqDqaJi5VuwoLMlog4SxG56vu1IE8=",
-   "pom": "sha256-s4EaAh/HPYpo85KReQKqOdBrvpK3TaS3HAX0jIisRyc="
-  },
-  "io/ktor#ktor-websockets/3.2.3": {
-   "jar": "sha256-gqld25uvFj5ANu4tZuaKKDFcX9Lu65fqoh2ApF8CTog=",
-   "module": "sha256-RHymLZzr6nFMHHZjTzOjUCre03MthPdA/krNWqIyWv8=",
-   "pom": "sha256-2KXN4Z3BNv5rr4nhbvqiwUO7Ezu2dknfSg+oUxYQShw="
+  "io/ktor#ktor-client-content-negotiation-jvm/3.3.0": {
+   "jar": "sha256-N5QN+KrS225jFFRPU+IXuJGPjVgkygBqx7RM7TqqCWQ=",
+   "module": "sha256-Hvor6ucII4AZriDBRZ2InJkTOBBAuMOHkwj5kpJJiSI=",
+   "pom": "sha256-MCqitCg8H64JMLxqfZ0fdwTxmQ3q7zXILgtRMT/6FJM="
+  },
+  "io/ktor#ktor-client-content-negotiation/3.3.0": {
+   "jar": "sha256-zWnC7/9qFIWB0e8v5+UCX0jAsN5C21W9jx0ey5C2SJ0=",
+   "module": "sha256-GVhVIxoy0ErNEcE36HNSF3sfcqPpZYMuPHpJVsVj+Pc=",
+   "pom": "sha256-X8+d6d3XsHAWONmw06chAHSOFI6ui992U02ekAuMA/4="
+  },
+  "io/ktor#ktor-client-core-jvm/3.3.0": {
+   "jar": "sha256-N2CTOGBvDfcJKXSu7uJk3D7PSrfO82GLyugs6Zgspos=",
+   "module": "sha256-6cR2uv1Q6ik5CeKjDvE1vtU8S1FRsVDVab8QkVEwGss=",
+   "pom": "sha256-hhvqUGQIgIq4SfxbxbPBAmWBOG3U5izQXu2fTaLt30k="
+  },
+  "io/ktor#ktor-client-core/3.3.0": {
+   "jar": "sha256-c/fYfFipnmuZsCAjky7pI3PuPQFOadGLJXGgbZqnvG0=",
+   "module": "sha256-N7M9GBesacWMqp8m+bTNaziyyv3n6leTubJlgBVvC6M=",
+   "pom": "sha256-B7GUYwxeVNzZu3za0iH5Tza/gq16hiPF2YL5ZxCp16k="
+  },
+  "io/ktor#ktor-client-logging-jvm/3.3.0": {
+   "jar": "sha256-1eOVAqMPzloJqV6bDQjw/0j1KRWVTvpJN7wrHdZ1vqU=",
+   "module": "sha256-pz3OrD+umX/kONA9ap6qZFMTBVabRNxtSViyKeMwblk=",
+   "pom": "sha256-FV1Z+7XO6C6KpCmljzl2AQU//F+XW0HNP4+zy5Yp+Mw="
+  },
+  "io/ktor#ktor-client-logging/3.3.0": {
+   "jar": "sha256-B5PzGO09y148C2Aart1qzXe0F57jiKFAhQsz80b7StA=",
+   "module": "sha256-/nXSAHdl2zeaHbpIvJ12kvGTE1PE+BZ15LGpO1pwLHE=",
+   "pom": "sha256-8nyd4e5teDS1xoW5dj3cdqDff38BaYeU/pXycNUn3Qo="
+  },
+  "io/ktor#ktor-client-okhttp-jvm/3.3.0": {
+   "jar": "sha256-6Ca62AiF1/EQqGiix21BV9aP9EwCIf1JfDszNHpvPKU=",
+   "module": "sha256-P9Fm0JDUDDjVVQElKl8cmmjOrYG1YD0bT6rZhSOI4S8=",
+   "pom": "sha256-HhfAFuVKB+IzSRKrlqus6vq4Pd53vA7UmtjTQ5t7Y1Q="
+  },
+  "io/ktor#ktor-client-okhttp/3.3.0": {
+   "module": "sha256-ua5NbbxVNIMe8lGOZ18xap+4fRPtMivMWOrJ0TDiwPE=",
+   "pom": "sha256-ZTp9J73sBHN4WMvSzdd1sj0dEvjpwxonwCd3FMj5XXM="
+  },
+  "io/ktor#ktor-client-websockets-jvm/3.3.0": {
+   "jar": "sha256-yszzCoRzOEz7WAOZRKdv1goe1UGm2hDLuPoVMp49P0I=",
+   "module": "sha256-QDlpi6borraPRhOcamjKhG+zMlQ2VgVm2EprA/25Das=",
+   "pom": "sha256-AO0oUPudsbovan8rpyv+anwR5J5Komd4ZEn3HaC3GtU="
+  },
+  "io/ktor#ktor-client-websockets/3.3.0": {
+   "jar": "sha256-YLinUJrzBqcNgbTCm2g5EAJcnVQHhEm/hdSQNGE8DHk=",
+   "module": "sha256-Jv2FC7y3W9/BPIaQtUP0VqvK+bg9HstQQV17Xcg4yG0=",
+   "pom": "sha256-EtGtYmDL1+gU5W2e+qwv5Hye40VarqzNVxgZ+lnReNA="
+  },
+  "io/ktor#ktor-events-jvm/3.3.0": {
+   "jar": "sha256-e4dx4ukBa7IZ0fYLQ52H6NCGg3WJyKx1qsFIdEFbxd0=",
+   "module": "sha256-Ln2klZHk7BiLmCJ55wKgY1O52i/SqsCQ1qZhmpFp2Iw=",
+   "pom": "sha256-v/eX3Ocw7tWklHEZbN4G2B68Bn38UtWJK6ut1XvemC8="
+  },
+  "io/ktor#ktor-events/3.3.0": {
+   "jar": "sha256-CoGLXY40jvmW2IiZM5+ddElHB9GVh3LyFosZ5KQdj+I=",
+   "module": "sha256-wC/JOCCIcGRuXGPx2Wk/K6iiGuu5Dk7tH5F3TfzN0Ns=",
+   "pom": "sha256-NEAV/+TAhMTlYMMf93LeLSQOIaTs9GKrTQcP3tpNOuk="
+  },
+  "io/ktor#ktor-http-cio-jvm/3.3.0": {
+   "jar": "sha256-+G65onhLXmoj36k7aW/7Bu/smCxQteAvzPkRlk1cdeU=",
+   "module": "sha256-2uT4N2PFAszdUPKlqC2HnYuyECXna/IHu4iGME6UtVU=",
+   "pom": "sha256-/xSfgIdaXKAwm5z5xjOSEhHHfmqwzd25DrTgGN37/74="
+  },
+  "io/ktor#ktor-http-cio/3.3.0": {
+   "jar": "sha256-quAp6NzMaY99OYTr5WATw/AqNYBLeFKe5VgKhFWkyCU=",
+   "module": "sha256-OfTx348QZvbDyyOf2aC9IIjOnEwpVDaRAEfJp6YGHSI=",
+   "pom": "sha256-Qb9poHwTd9E3gQR3ohhAcMDMjyEsD5mVzvhPmQJu0aw="
+  },
+  "io/ktor#ktor-http-jvm/3.3.0": {
+   "jar": "sha256-XHAaQf8bxbO8gCulhVsutdtJZJL4x7MtbuJO3eRKx1A=",
+   "module": "sha256-qYgb3j0FmxxAFBYSaU6zBXaZdFMu6AFaGLE/kb782qU=",
+   "pom": "sha256-bqurF2ki6Ouj3a5kk4GtOBLZFwixANbxESZEkzqvdKg="
+  },
+  "io/ktor#ktor-http/3.3.0": {
+   "jar": "sha256-RVEAVRp3jSdfrNeOjGJqkF4/5VXLjiNY+GUns9sA/84=",
+   "module": "sha256-61+I4maxBXPlVlIcBRyb2OcBcvBnkrfdoIpYi8LWeo4=",
+   "pom": "sha256-e0evZjPWxQTqPNwBHcDWCBsbQmkloQcwqs3+8mjXnf0="
+  },
+  "io/ktor#ktor-io-jvm/3.3.0": {
+   "jar": "sha256-s5kAzamjk6EQJe9ROxxj2UrGrBZSaxzoBTg8pX9OZVk=",
+   "module": "sha256-4vt1UIDoEk9oBXoHIIDcy56r+D3Le/rqX3m9aRrbQ9w=",
+   "pom": "sha256-Fm4Gvd96+P0/vqqqQWQhPOWr1Z5BYY6sHy8x7PXaDog="
+  },
+  "io/ktor#ktor-io/3.3.0": {
+   "jar": "sha256-SR3Qri+JPa5zTZWVs7bnUOD1CFrYU9JVmGAB7sE1oBQ=",
+   "module": "sha256-+NIBwxhsWLHZnLNpTP2MKFykHcB+3zDkpVcjS3DTcL8=",
+   "pom": "sha256-TT7cmpjL2rUAGMDLYB88EuE711veG/Qx9YwmmRDNrss="
+  },
+  "io/ktor#ktor-network-jvm/3.3.0": {
+   "jar": "sha256-tQ8Nt9/3IEV1VGo4xBNnKWcnh0Isyq4XXjIOuhxFt44=",
+   "module": "sha256-qobzxSqSANaP9wGfQqF2sgQku8Oxf/AaenqMN9Rsiuc=",
+   "pom": "sha256-QpfBDEn3TekHZXOkhOhxw6N9GLSYhADLku03Jj3hf9A="
+  },
+  "io/ktor#ktor-network/3.3.0": {
+   "module": "sha256-EXKNvoFKyu+U2K35WzSXHIXtpAeY7wt7J0DqtrwkGa0=",
+   "pom": "sha256-zw2mXkmGO7ANPuzaH45G47PaLhOcJPINrRNFCRGdgGU="
+  },
+  "io/ktor#ktor-serialization-jvm/3.3.0": {
+   "jar": "sha256-ogKNyxHbGyuNO8kP/3+OY/8lgMWQrYCVMjcxEtwhB8U=",
+   "module": "sha256-1Js1UoLXjPXXddEwJuMKMpGA8deyZ4rIanrWbfwXLJg=",
+   "pom": "sha256-Ic/fSD0K+hBuT2h+mwSk+KFW1ywXFRvXgBe1+jiM4Sw="
+  },
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.3.0": {
+   "jar": "sha256-yE9EuSEDaKbmHZCoc8Gsz0dcEoVGkRHLmSIgd71qFkI=",
+   "module": "sha256-Eko2uATh4Q7Zn4VY/w3vKvytCYMxLXjLQDsL3L61nSc=",
+   "pom": "sha256-X3MTATsHWdO22NFBzXUYH++nXeZgec3wMWdDNSzAOkw="
+  },
+  "io/ktor#ktor-serialization-kotlinx/3.3.0": {
+   "jar": "sha256-9+ecH8L4vCdsbEWzb+OoZMfQHC43D/mzhCK9w4LEv6Q=",
+   "module": "sha256-f0Rvu0BZUu3mll7tzR/xCYz+ScMEldWQ2aIYria+0ec=",
+   "pom": "sha256-Nm1dGglEKwXWVyP2+9sEck9PYMxD5pILn9DYZYLoVE4="
+  },
+  "io/ktor#ktor-serialization/3.3.0": {
+   "jar": "sha256-CizQ86nXAgOpXIYTIEW76rdYSIIqpTAQ6Hzaq2IWQAU=",
+   "module": "sha256-XEvsA2384Au4Msv1jp/NoOMGPr4H5tr7kjJyC/mSn0E=",
+   "pom": "sha256-tyOsyMwZeTfL141UyI8YCpzVlPhsc+FAuaPecLM9Qxw="
+  },
+  "io/ktor#ktor-sse-jvm/3.3.0": {
+   "jar": "sha256-IJktN3YsT6IJLZu0U6vqVMj02fPAg54/XlTaekxUMz8=",
+   "module": "sha256-FJtgCgmDekZO7FwQlkhvmsLphUP5LIcb0QMXi+p3YR0=",
+   "pom": "sha256-jLHLTaCI0lkvmCF84US/A53yX93khv87qxmADq7/1fA="
+  },
+  "io/ktor#ktor-sse/3.3.0": {
+   "jar": "sha256-yUxVNTrbZVkpJbnCJcX3uEZGwNkAtIqELeFBZswgqXA=",
+   "module": "sha256-dmpGWlIANDFsnGLYQ5rFyGyqMpFciwi+3RYcQqsG2V8=",
+   "pom": "sha256-JmFjXCs/jaHrmtwVlyck2b/WKXWWQWMeU0tSTHW7fTs="
+  },
+  "io/ktor#ktor-utils-jvm/3.3.0": {
+   "jar": "sha256-1p73Pnv1pgAH9y3paqNOJH8WCDoYuExplDbC8EOsZCM=",
+   "module": "sha256-7W36BONdlIVRwwWqYEe55h95gmD62gMyHvtvKWhbasA=",
+   "pom": "sha256-gddinhmMMdoD6ThBOiicjXzC0k2pEft3FJjrSVG4oPw="
+  },
+  "io/ktor#ktor-utils/3.3.0": {
+   "jar": "sha256-d5KaNdg4LH+ZGX65frTyEvx5WWFJ259AfJK8k+AhLUE=",
+   "module": "sha256-P2YNT/kn9sQdbrPE0po7vnZ+dUeTgW6fCEUm+itxVyM=",
+   "pom": "sha256-6Txjc6IDVuYXvlPTAGm9hYbalbWz0R88Q7HZjLomBxE="
+  },
+  "io/ktor#ktor-websocket-serialization-jvm/3.3.0": {
+   "jar": "sha256-j0R0SCBqUNnVGdpPO2gC49t1uJPfaIl+JXD281Vy2yk=",
+   "module": "sha256-p0t5ZnNdYIzoWiry4ciJRU562/ubEvfi5st0Vot453g=",
+   "pom": "sha256-1yCRKAplfuErPYWQFdtmbct7urgn45W9/qXSZD1/SWU="
+  },
+  "io/ktor#ktor-websocket-serialization/3.3.0": {
+   "jar": "sha256-TrFfA9XQHjSeEVu/WVit34RC1VshFObqw7Ksm3dsuaM=",
+   "module": "sha256-AbtTXiFZXh0TY5nKMBi1UILZWpS6cO+dBHJgBSHl6vg=",
+   "pom": "sha256-pGU2zf49Ha0xL9D+Ko+hFTfjjf3CWd8v5EMWEjLd4DE="
+  },
+  "io/ktor#ktor-websockets-jvm/3.3.0": {
+   "jar": "sha256-mlc08H7DkNpvPUIVlMZlbJe0StUjdluj73RYDIU3gzs=",
+   "module": "sha256-FfA7eEguknXgS+h+J5jb1sdc7pLQopfxSz7HghZXdIA=",
+   "pom": "sha256-RdNBgQ83uMg4xTmoAcNO/hWH6LhK7uwn5etOitA4Sw0="
+  },
+  "io/ktor#ktor-websockets/3.3.0": {
+   "jar": "sha256-mi6ZnLQBLBzVqr8V8T8RpRRxkOZIFsTUxejE7Ss8R+U=",
+   "module": "sha256-xl7SOIBZ1v6fl5RYmNATPKOs/b/RtAoCbzLkYT65tBc=",
+   "pom": "sha256-WUGzeqav1vtbq8yPq8I2TmU3yia2mTdFSGu7TGAavbA="
   },
   "io/netty#netty-buffer/4.1.110.Final": {
    "jar": "sha256-RtdOeRJarMBVwx8YFS/cXUpWmqjWAJEgPQuqgzlzrDw=",
@@ -2464,78 +2546,6 @@
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
   },
-  "media/kamel#kamel-core-desktop/1.0.7": {
-   "jar": "sha256-Yg4cS5FTDy3+8yfDs9cKhjzQZS8apujNsfSeRvXDmzk=",
-   "module": "sha256-YeSKKX/iEgKCF+civK5yJbFiPUR9axwzNB3EZxlJCx4=",
-   "pom": "sha256-ynupzdbr+YXJ/UJbu0lQUOPw1GnB5AqA3klUv0dEJwY="
-  },
-  "media/kamel#kamel-core/1.0.7": {
-   "module": "sha256-0C4cd3afMfG5MYfBq3v4tz+pto3p3Hm25aSG3GR3G9Q=",
-   "pom": "sha256-pxujQdPkjk9OSmiRs+nA8hs557Ttb/OO3wZTWi/rAhs="
-  },
-  "media/kamel#kamel-decoder-animated-image-jvm/1.0.7": {
-   "jar": "sha256-uFFeyWH79TrqircXANoT7G6JjUuPmr/19jKf8tLS72c=",
-   "module": "sha256-eQ2SY9ILYiRzbxVJZ4JqSmCX4CPhO5vvNhq7K/hCGF4=",
-   "pom": "sha256-JBzOh2aWWCUt5n2qlgGXAeO7MTmS5H+Ky/bRdDgU4OQ="
-  },
-  "media/kamel#kamel-decoder-animated-image/1.0.7": {
-   "module": "sha256-0SCRZyll+Kz6swjAooLUs9WEghboBZa9t4IbYyu2rEE=",
-   "pom": "sha256-1Lcr/PV5Sr0L4Cu73GgIyAc1uS3lG3YE9svlo/GrdMo="
-  },
-  "media/kamel#kamel-decoder-image-bitmap-jvm/1.0.7": {
-   "jar": "sha256-gMHMbEUjUPdt7pWNqJs+ljvqtZZWLo5aixuncMWKwj4=",
-   "module": "sha256-umagCCgvTqlufVf5OMlnDnMcWrTJNbN4rY0YgD+WP8U=",
-   "pom": "sha256-XMyGNWy4R56xYVOPYauRFyXaNCY/MQoE4iIrm1Zfwww="
-  },
-  "media/kamel#kamel-decoder-image-bitmap/1.0.7": {
-   "module": "sha256-y2mAWkcCQdz8kgJiAxcB2q5Q1FJX70a6S4DFBVJw2vo=",
-   "pom": "sha256-QteKSjFw58AoCyeSqDhAw9LjlJi3s5QfeEDFWrnzwBA="
-  },
-  "media/kamel#kamel-decoder-image-vector-jvm/1.0.7": {
-   "jar": "sha256-I4CLp/AnTA6NKD7QCY8trbGPcoWuxli2IT8rdYY5CQc=",
-   "module": "sha256-G6JcTAmTyhomY/oLwv08iJiNztHwhmocM2SrDyobH+Q=",
-   "pom": "sha256-tkvT9a5An09j/ZXAsrtOtPZDJAPLX1ExrVdFUQwSYAc="
-  },
-  "media/kamel#kamel-decoder-image-vector/1.0.7": {
-   "module": "sha256-Os07rIwyWuwU9okLq+T+IZL0EURU3SzSZzriT2o+bLE=",
-   "pom": "sha256-WOfIK/cHSM46Mg4p+YLQYhYTJ42nkSEpzVlAjAanG8g="
-  },
-  "media/kamel#kamel-decoder-svg-std-jvm/1.0.7": {
-   "jar": "sha256-EK316jKn1c7DgbpaTd3T2nwnYt7+V3Qe0GH8/+wyxbc=",
-   "module": "sha256-zpC7sj9S15vIIg9bXxcGC9BVvmj0c7+mCPSUxeoRdDg=",
-   "pom": "sha256-UuFbO32UjYXGZR/N6LUEIxFQnzME5su95rSUkQ0az8s="
-  },
-  "media/kamel#kamel-decoder-svg-std/1.0.7": {
-   "module": "sha256-4Rh+vEibBLJNgSkSFvofwcPuYSuOUCdFLiLhffm0S3Y=",
-   "pom": "sha256-VH386nVfHXs1/mniS7mbnzDhMkaSXsSUgzMZ5dhzsoY="
-  },
-  "media/kamel#kamel-fetcher-resources-jvm-jvm/1.0.7": {
-   "jar": "sha256-ZZqjLlpOMVQuuNCQRoHUv1YBF6q43hrv39r2CStmbHw=",
-   "module": "sha256-qCtom4Xk45RixEIgs3vqpHW2Xv6H6Rdu0a8Qg8j5En0=",
-   "pom": "sha256-gy87wrWehOfkbJtY3TzewiQikPmxhhO5PzUmb6ryRs0="
-  },
-  "media/kamel#kamel-fetcher-resources-jvm/1.0.7": {
-   "module": "sha256-KezbHH+4RrNPUrts3CuJqp/UjEpJKolFBhWbqHtF4NE=",
-   "pom": "sha256-0wv02dzfeqp6iaNRhA2DSImP/YRhUap9mpjQ40q7Loc="
-  },
-  "media/kamel#kamel-image-default-jvm/1.0.7": {
-   "jar": "sha256-w3zdJUxB73y9yTf6yg4A3BQzrfxjy6z8FDQpSfmDu6U=",
-   "module": "sha256-qHFUPAKn0mwzJuLg/j3VZBo7GJGIqUMkFiG0f/DMaVI=",
-   "pom": "sha256-PUQ5V8Y5KtFw7WfaBHSoRWw24WIL9Cb6ldJXw/92wYo="
-  },
-  "media/kamel#kamel-image-default/1.0.7": {
-   "module": "sha256-DXTcOZBFm5d/Gompgq3npl0CcXZu/zuOh99BpqQ2FWQ=",
-   "pom": "sha256-UsI+AYAqZLTgLsTQhI9BTDwUi63gmKJQrrKaAK4ec0M="
-  },
-  "media/kamel#kamel-image-desktopjvm/1.0.7": {
-   "jar": "sha256-apJePBHRSMzruRriER5Y3Jk+lNw2bVRw8KjpHnWC3ks=",
-   "module": "sha256-kmMbFbErrYaon3GdfC8QOoliLKOxy2haACuz+oshm8k=",
-   "pom": "sha256-yqwqaxo4j6Exw1drJhuB+KciP4MS8PYuuDYXLP5cQhk="
-  },
-  "media/kamel#kamel-image/1.0.7": {
-   "module": "sha256-cPHPFVyNSLnCOZJKfIAW+9XLmQH3YZ4fd6NCpZY7v6U=",
-   "pom": "sha256-dp7aUt+NchkrcaBXx/yw0li+6qwL0bPIU3DJ+ibVp1Y="
-  },
   "net/harawata#appdirs/1.4.0": {
    "jar": "sha256-5ImfxeiiZ9P4LUl+4BtIEKSxUCPnqBrwqlR5HFe8bBE=",
    "pom": "sha256-CRqldjaf1HheU2S2BqFS3Mp4x/e3hMuMxwyWwzDk44s="
@@ -2748,8 +2758,8 @@
   "org/bouncycastle/bcutil-jdk18on/maven-metadata": {
    "xml": {
     "groupId": "org.bouncycastle",
-    "lastUpdated": "20250604080934",
-    "release": "1.81"
+    "lastUpdated": "20250917070135",
+    "release": "1.82"
    }
   },
   "org/checkerframework#checker-qual/2.5.8": {
@@ -2843,34 +2853,29 @@
    "jar": "sha256-ew8ZckCCy/y8ZuWr6iubySzwih6hHhkZM+1DgB6zzQU=",
    "pom": "sha256-yUkPZVEyMo3yz7z990P1P8ORbWwdEENxdabKbjpndxw="
   },
-  "org/jetbrains/androidx/graphics#graphics-shapes/1.0.0-alpha09": {
-   "jar": "sha256-eeMfiHRZtrfRmoPBOHgjwtvxW6TLMX7EPOBTjnt9sVg=",
-   "module": "sha256-mb11vC32pOPtvAp3L9zJmy0vH8o8KmbELshoqeBYwIg=",
-   "pom": "sha256-jphmdV90HX4T29YFgCF0sTt0QImfDf2cBjOp61QObAU="
+  "org/jetbrains/androidx/lifecycle#lifecycle-common/2.10.0-alpha01": {
+   "jar": "sha256-8W71xVgtomdvAExffy5zsfFBVc9azDZarmjTMN6F2KM=",
+   "module": "sha256-NHRgKQ4D6dxNeuS32lIh+fv5KRAgmq8MDotPrIB1JsI=",
+   "pom": "sha256-LB3rSlGSF2hn58H8B1/HAqpgfbvrhh+LL4VWwhrg66Q="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-common/2.9.0-alpha07": {
    "module": "sha256-JSQodP/N+XImI4vyCkkBbDugM+0nzr8hVTyx4r2VQqc=",
    "pom": "sha256-Eyk9XaBexAvYTGIVtKh/D3lpgv1ys3r2UoaaXx7P0kY="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-common/2.9.3": {
-   "jar": "sha256-shoUn+KMzMfs43tVCY0QAnq6PS4Nsx0S083JB97SNoo=",
-   "module": "sha256-udS+g7s45A9Gpl/Md5LNXpFUnT3UhZBoxzT8s0gcTQM=",
-   "pom": "sha256-7Rtqapg9bdMkhkv347+Xvog+C/OkYbE+/wc3vnXK8U8="
-  },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose-desktop/2.9.3": {
-   "jar": "sha256-oHi0QUV+wOEAB9zRY/+fLAQ3+bNfvJ7Gzq2C+OmFiU0=",
-   "module": "sha256-7CnWyd32NhS///QFC3W7/2RdzspYTAZ+xkGl0NKuLuo=",
-   "pom": "sha256-KzfOUlzjiFjClukcb9X0oDi5GyAyuQXwclqHwda/GP4="
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose-desktop/2.10.0-alpha01": {
+   "jar": "sha256-McPEtt6jjweMRoKd7ixDq7or+HV7fuig9mDzEhc2SJg=",
+   "module": "sha256-YLxlyOiak1mwIyO2rEp8ZxXZVu6I/z86aUs2bO4hW4w=",
+   "pom": "sha256-yBjjKHLQNNPoSkPtN4wyL0fwTMRkzUt0QgCZL3CTXLU="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.9.3": {
-   "jar": "sha256-eAu+niVntidEIisqARx7cG8eZD0ssC/uD19IbphmptQ=",
-   "module": "sha256-9waQMltDiE7N2tJNv8U52FWiRk8TFgYx+3hwA75jT6Q=",
-   "pom": "sha256-P2OX8IC3eNkb/SVhW/5S6ObERaNlAj1ZOuZ7U4/2w5Y="
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.10.0-alpha01": {
+   "jar": "sha256-NMS8Xh24q8nuUwasUWUD1Rp+wBI8JGu+lqekfk3wgQw=",
+   "module": "sha256-s1Er12vlhNDqZS28bUqCJR2+eIfqO+XgKaAHu6nHHkk=",
+   "pom": "sha256-xAm+35u3+5fm+jipMl6W9xf5skJm5saGrB2vozMK5dI="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.9.3": {
-   "jar": "sha256-ogx5laTNwqpuG1dr7SMmFvx3ydhNK578uznPLlSlV3A=",
-   "module": "sha256-5nOwadQMglzYZIUTa24O8vcTTmzyN/k5KnETWvnAiuU=",
-   "pom": "sha256-uUxH7Pbm36BOVcBgEmu4J3l3ZJZ7QePHhmpBfmTMwfc="
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.10.0-alpha01": {
+   "jar": "sha256-B/10MP7CRQLV8J+ntWbmEwgn1mu48R5YoYSvdv/Ro7I=",
+   "module": "sha256-iS9RvoRE1KUjyre60I4s/a+cXAjjZHJIyMmik3syq3s=",
+   "pom": "sha256-qjXNap20CH6Bc5KAM6Uko61y3g27SPkBsD9UM6hiLwI="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-compose-desktop/2.9.0-alpha07": {
    "jar": "sha256-vkeGqLdCblmyj1KvZPQ6diQpTVnLFYoM4t6DCxz5w2U=",
@@ -2882,139 +2887,139 @@
    "module": "sha256-cnUGOAapb1j7hbikWDM2ylF9jHf7o97VBVRmvpXAjRk=",
    "pom": "sha256-8qSUC7uXLJPgQd8sLYE9t6wcRoyO6Aqm4q5aXKIiDgs="
   },
+  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-savedstate/2.10.0-alpha01": {
+   "jar": "sha256-2iC+QADdP3uY3iVsXeOWRuJ3rVsGGC7KRE8Xh4YLj7I=",
+   "module": "sha256-8j5tQbBIKBnnSRzKmTDwLZc1/e58yRSIRTDgs52hAP0=",
+   "pom": "sha256-IQjEZ7YVI5r7xuwH7tNB2N5rsMm+KQzEA0RqfV6eBDw="
+  },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.0-alpha07": {
    "module": "sha256-IhSBsiLN5Z8D/vG1BApj7DCAUCslM4XPY2kYc0egdLc=",
    "pom": "sha256-6PPn/FQM6/R0hW+mUl86X5ZLBafDgj1J3V6m0vVEBHY="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.3": {
-   "jar": "sha256-JrCC/VHwloa2kE9iZJ/LxuEtlRC2tYlkrFmkrzqVdpE=",
-   "module": "sha256-bAl5vBNyhJXzWcuqjIi0HsaMLZZOQj8dVCXhlRwrCCY=",
-   "pom": "sha256-p4YOa5TVEIJnyRpScphQO/jQgAHY2mNX3hsOqR9eBpo="
+  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.10.0-alpha01": {
+   "jar": "sha256-0MlJ8ylqIYoQKFGHiLOzubkrkQQjorQiyp10soUFmyA=",
+   "module": "sha256-jysvPU2dwbAlMX3wuj8y5HWwFC3zv3voNhSJDmBd9F8=",
+   "pom": "sha256-D/lmoQGjmB8mcVvqgPH/1/YqV/2mn4R1yGZWcJk9SEI="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.9.0-alpha07": {
    "module": "sha256-ogKf+yqg35isaSjr4jAquLtMAyeECgVTs7tOzXScX+M=",
    "pom": "sha256-97MFxfdgLXWiNLhbl//+ybLpUOqzjOinW5x04tfA8ms="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.9.3": {
-   "jar": "sha256-ns0rxhNl+0+j9vKEq6khSNv9PRrKOGYq1UvOysKrVUY=",
-   "module": "sha256-NBI6Ep3zf3FkulRH/BpXxc0x0R6p1NJKGeXjEumozqM=",
-   "pom": "sha256-nced8Pwa1DbF4ZsEk0Q1kYbT6UB7so1BIyjUqk50b7k="
-  },
-  "org/jetbrains/androidx/savedstate#savedstate-compose-desktop/1.3.3": {
-   "jar": "sha256-UijQcyEoARdHyNVvZRVlBaCy0psADTmMbxl5vA70IRM=",
-   "module": "sha256-4IZE/hJMXQnSIYwhgUg9oGT48jFqXdPwOD2jL198Dtg=",
-   "pom": "sha256-udiiFRffiLsXnWMDj6diAUmzSp5+/pPXrf0uDwJz6gw="
+  "org/jetbrains/androidx/savedstate#savedstate-compose-desktop/1.4.0-alpha01": {
+   "jar": "sha256-Dz0EXF/X4TAatsOM0HeAZ7BITPOaysEjO+cacjpqgHU=",
+   "module": "sha256-4vKHoF0Bkb7oZHVXv2X+DaHeEnW5PlgjogTdJ1DXMq0=",
+   "pom": "sha256-drF9uhEiK+vKCMqKqHUwA/bM6k/nGLK2eswcDg8zDHU="
   },
-  "org/jetbrains/androidx/savedstate#savedstate-compose/1.3.3": {
-   "jar": "sha256-WL3GXW+eQsq2sw0gy5I3EZOHXHHxtW+EaaKtVFtJPko=",
-   "module": "sha256-Z8M5WP5thMS+oqxLKuWgsI/mQJqYOLGnOqUa2VKO0Zk=",
-   "pom": "sha256-Ls7xBzwUJUfOMOhYms15fugAzG+BcINEksrwhNww6B8="
+  "org/jetbrains/androidx/savedstate#savedstate-compose/1.4.0-alpha01": {
+   "jar": "sha256-VKbvTZ/HPqmdKFCOQokGNURs+I7cIdSVT4o3bFt0Jow=",
+   "module": "sha256-CC+Bq+ywnpg46X7O8qG8nLpWCldn57+B3ZU49N59OLM=",
+   "pom": "sha256-6pyodoNNC3aa0W+qaUPpmIIVO2EDH2pfTP9sT7wsfqc="
   },
   "org/jetbrains/androidx/savedstate#savedstate/1.3.0-alpha07": {
    "module": "sha256-cpaL/Cb6AotpCQc5zbZUJ0mWdNz9PnugwwVtATp2Ad8=",
    "pom": "sha256-g97jMHoGE1PdIJ+2g9hEBdlDN5caUcik+AxskVJnjmY="
   },
-  "org/jetbrains/androidx/savedstate#savedstate/1.3.3": {
-   "jar": "sha256-Pvh1iZismEb/1ftUz9bJjfMQrD3uHKmmI1SUGnYiLkU=",
-   "module": "sha256-rHan+1uyxqJPtRU2dPCsFraRv1FSANX3SFiY/zzaenQ=",
-   "pom": "sha256-Fsh3uoaj3ecWcsE2Fx3E9z5EjtBtG5u5qKSTEt1RpiU="
-  },
-  "org/jetbrains/compose#compose-gradle-plugin/1.9.0-rc01": {
-   "jar": "sha256-bpsGIl4Ea7v3VOdGUUzkkdryIjE6yHh3YBf1wRZ+tVE=",
-   "module": "sha256-EAn6PQMEj3hlfmiQ0PDMxSyyyVPxeMlp30EjyZuM13g=",
-   "pom": "sha256-EspFhs1PoewF+SGVFshoVh41lMt1eO3LydSKoGGEjII="
-  },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.9.0-rc01": {
-   "jar": "sha256-hst3gjxVIPoFzXRaFhb+sz7OsiGWwOx1UhvJAoK7e6Q=",
-   "module": "sha256-S+BA9zzsdWc39Dw5vc+Sgq07u1epPCY91KjCQJwdKq8=",
-   "pom": "sha256-4SglRPI9e+/vUsV3uoksJ6nW1qsK1bpFTjWVBFm/7l4="
-  },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.9.0-rc01": {
-   "pom": "sha256-sCvqNXH1s41noeo+ffjHlIYwtmbZR+2WI1/j1enPgnU="
-  },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.9.0-rc01": {
-   "jar": "sha256-ds9NCbUxL5qeRugKJwx2pxV6k4GUk/63B2+cjJhhBgU=",
-   "module": "sha256-sP6TQwH8JoC0Kt6eTO3M1h2XS+dyqnQ9BF1j5qGHZUQ=",
-   "pom": "sha256-tAPHF7X16SApkN61CJfAam9bn7KQeUj1HzVOShUAQvA="
-  },
-  "org/jetbrains/compose/animation#animation-core/1.9.0-rc01": {
-   "jar": "sha256-1+4Cj1mMGH9IebX29ma7CHJyIzPPbrlM5zcc0xO3c1I=",
-   "module": "sha256-O5zpdqH1AbeVMiapgatVdKZD627AJE4Sk7uf8QZ3mjQ=",
-   "pom": "sha256-sX6T7ERbKy2ZQ79RgxViYJ89P4Rrp2QHlAvnW7juPrU="
-  },
-  "org/jetbrains/compose/animation#animation-desktop/1.9.0-rc01": {
-   "jar": "sha256-+LkLWR0fjCyLVHzd2uo3CpmJsLLHG0IDi2f9so8SC30=",
-   "module": "sha256-LCk4R36csy7fNbYqjFhevf1xmFSpyfiVillfM+yhfKo=",
-   "pom": "sha256-NOurXZZ96jXtn58NcNin2EZy+BpiLHad6EKftvHqA88="
-  },
-  "org/jetbrains/compose/animation#animation/1.9.0-rc01": {
-   "jar": "sha256-N4ELMtWUSn5XoVTVi+IMKVpuEJjdvxTLimPLWFJIbIw=",
-   "module": "sha256-tcQGGdfeAhWsRzCdkBcSqddemnqHEiEzsvo0p9ttPQM=",
-   "pom": "sha256-oonMYM+7TLR9feAnbgprLakc/4xuq9GQF3+820J85Qo="
-  },
-  "org/jetbrains/compose/annotation-internal#annotation/1.9.0-rc01": {
-   "jar": "sha256-WXuJPt69fsPuZvPGPJHjwjcz+JZ0XRe8cq72YYpHpo8=",
-   "module": "sha256-8eoJ9hhGWDPK8ZD5F+8UPLU9LLg8HrZfuIJciZXDDRQ=",
-   "pom": "sha256-J0szWLglRkeXP+4YtteNtyGnJOiPhfVGf/xbhseWlZU="
-  },
-  "org/jetbrains/compose/collection-internal#collection/1.9.0-rc01": {
-   "jar": "sha256-UiD2N5L8aOAASzO4i3Domh1dRqlKA2zrTsj1OrSz9B4=",
-   "module": "sha256-aQnU0LjMtdjGuJgdHOmWar9S7VpHWDi85p3oNMTus2w=",
-   "pom": "sha256-0csqK/OjVnO5ClejszvsIUhNQIp9MEb80jvd65d380M="
-  },
-  "org/jetbrains/compose/components#components-resources-android/1.9.0-rc01": {
-   "module": "sha256-d8NwtqiuiBO0BTGQatlbZpuzg8JdhOGJjqSqXJ33xhQ=",
-   "pom": "sha256-JR93qPKfDKZ9JtUBcTT3yg8sbQrUbH0LR7QVWTOErM4="
-  },
-  "org/jetbrains/compose/components#components-resources-desktop/1.9.0-rc01": {
-   "jar": "sha256-87jzMba7QxKnTtFte7NlRCfPpzcopYF63b/2TG533+w=",
-   "module": "sha256-4I4SMz4ll24sJI67zDBibJXvGUlj6m5yPS/AMOYlBMA=",
-   "pom": "sha256-8wXN+2Rg3ktkt/itFTgO4cVkriETmXU9AQ79VM9SuoY="
-  },
-  "org/jetbrains/compose/components#components-resources/1.9.0-rc01": {
-   "jar": "sha256-VYiUp4nWocZriEXkcaA/AbwI3c/iD++P/uklo2iB7OQ=",
-   "module": "sha256-45BnSM9Yum+26VDutaHfnWSNMV4rD100xtiUNOWL0U8=",
-   "pom": "sha256-1jRySJyOHRc8cl7KCOsp3pEPSNKtjyFUHiYEfha0nWA="
-  },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.9.0-rc01": {
-   "pom": "sha256-e09tu81j3LKZImj28yO90KfpNcWNX1tdOeH7S8eI5Xc="
+  "org/jetbrains/androidx/savedstate#savedstate/1.4.0-alpha01": {
+   "jar": "sha256-DnlxNblHdgZa9eK/Apz0lBZezfIuorJ8WaF88g3QB2o=",
+   "module": "sha256-O3u6xN1aGwAMMfXxvvLORtFtWYBKM0z+oNfyOmdHkik=",
+   "pom": "sha256-Sq5T5rBbH+zzLQuMpByzSu5p//PaYInPzSko3J2jbHc="
+  },
+  "org/jetbrains/compose#compose-gradle-plugin/1.10.0-alpha01": {
+   "jar": "sha256-x+DQ3VS5sudEiW7ZjprzIOLSfFA5uMriHm0iKAldYzY=",
+   "module": "sha256-51ZDXYJj7wVEmx1IgHNPOvswUIi/BmDpoADO5hA++/s=",
+   "pom": "sha256-uJw5FZOYs2Oywnilj1rIvHnCZCyvGqbBARL3QIQC0Ho="
+  },
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.10.0-alpha01": {
+   "jar": "sha256-qR13KFRN3G5H+37j3EjAqdy9RSJo/U/uLamHf7Li5tQ=",
+   "module": "sha256-A5YqM5I/v5+9+qwTzrfmZ0T+2Q5GvW8RamYKxIle9yY=",
+   "pom": "sha256-wYSbTagFzcKZCJM/bSOOmo+fh76kOeJ8jubmlNlG1rA="
+  },
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.10.0-alpha01": {
+   "pom": "sha256-QEESHtrOVWKSe+Y3qBXOx20T6Z36sP3mJ31z+sZD6jA="
+  },
+  "org/jetbrains/compose/animation#animation-core-desktop/1.10.0-alpha01": {
+   "jar": "sha256-SBnZHTPHce9nUvSx/2T90cK5xts/W7i6/DffXCsDMd8=",
+   "module": "sha256-oXtfT8UqApji11YjS5T3LpKIN1nuJCOTTUIMdwUwRQc=",
+   "pom": "sha256-ylEtPUgfjjNe77kVCr+pIsKb7sqaOcd6Y6NYVu7gf+w="
+  },
+  "org/jetbrains/compose/animation#animation-core/1.10.0-alpha01": {
+   "jar": "sha256-WPI49gkW7A1rSDXjh1FxId56YPTV/xt41cOrNp1fKE8=",
+   "module": "sha256-eVCbmNfEP4Gt9ZH99RIcuZmMcPyCbND8vFhlsGxxEQU=",
+   "pom": "sha256-30jhXVrqlfciIMrZxi5MUcEvkZkPSj5l0vwesnWtc8s="
+  },
+  "org/jetbrains/compose/animation#animation-desktop/1.10.0-alpha01": {
+   "jar": "sha256-ouB+n9LqGv9a7Li0t97UpSzuI3GIy2SDC4RZfJ9K8yI=",
+   "module": "sha256-w7z86bTiI0ykBVtK+lVzViDGNcrr8q6R2Sx65sY5MsY=",
+   "pom": "sha256-DuvwfCN/gVXR0kCXrYfERWY0zOSAiOWUN7+q7vGdw/M="
+  },
+  "org/jetbrains/compose/animation#animation/1.10.0-alpha01": {
+   "jar": "sha256-BiIyV+0yrx/ZEo52FpLc/+XZIZzKxFJxHh+IE9N8TK4=",
+   "module": "sha256-0I7uj9/m3Jx3m2GGlpO6IkWQpQepHw0J/U7nQWm3txI=",
+   "pom": "sha256-9KG0qoUxyYGMYjv3x3gRacVYeRKOHaFIh6cDDOQoNKA="
+  },
+  "org/jetbrains/compose/annotation-internal#annotation/1.10.0-alpha01": {
+   "jar": "sha256-LRvU3BWbdGYQneNUmwcELGfKvoplNgU6ms8Q5Qy6bcE=",
+   "module": "sha256-+u74B7w53ktJpdIyTwkHll6HIOa+F/S0L8rKIUiQYy4=",
+   "pom": "sha256-GBDsOboUQDeZdagRa9QDhHDklrQVb/cjgq5bdkYt8BA="
+  },
+  "org/jetbrains/compose/collection-internal#collection/1.10.0-alpha01": {
+   "jar": "sha256-Hy+g39pz+HZFAAq5upwNnjr5lWzEXeIxYBMM8k07mAM=",
+   "module": "sha256-l8ZZfDktQUy/r4gLxCx//wIhFEMqVZ5C9C/Y/NL23Kc=",
+   "pom": "sha256-oaPNKcwhjKLoTbfE83F2SgLRv0VkEStlmgXi1NGlVE4="
+  },
+  "org/jetbrains/compose/components#components-resources-android/1.10.0-alpha01": {
+   "module": "sha256-4NM/GIo/71N8dVh2r/JyDZFEbzw66x0AmpoPxfvS0EE=",
+   "pom": "sha256-cpEo3vyHH3mRqy/iDZgyIgs1yr8uJEaf9Y5xsTBcaB8="
+  },
+  "org/jetbrains/compose/components#components-resources-desktop/1.10.0-alpha01": {
+   "jar": "sha256-791NtB5XuqXNUNZ5vloUHd+Kue11+Z/a+dtydzQ+PZY=",
+   "module": "sha256-4/1y80KQDJx6pY0s7wfjlnVMwz9r3X4hbg6r3KjAouw=",
+   "pom": "sha256-UNKUU/LKBGiMAyU59DixaRwrhlJhLlRRi0mzlav88Eg="
+  },
+  "org/jetbrains/compose/components#components-resources/1.10.0-alpha01": {
+   "jar": "sha256-de02HKu57UkcANrdB4TTKepkM8OdgkDfBid4wxtQm9s=",
+   "module": "sha256-/C+z/7FKNVMsesayP3V8WBRDpVazO2hX5gF2ZU00rWk=",
+   "pom": "sha256-0Rft8t759wSDor+kz5eF0F0j1lHBMdlvmsdKs8uQHws="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.10.0-alpha01": {
+   "pom": "sha256-z/keLG8RTFwJQ18qs4xUqSRxNNn5W66oJs/bw//iIeM="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.8.2": {
    "pom": "sha256-S290UtIXCU0UQhfHocanMKEPZ2oLfu/nhdcmMuotNMQ="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.9.0-rc01": {
-   "jar": "sha256-winFLJW0xNc5hMiPQPhHXAfRPSkI003wKeQktroambI=",
-   "module": "sha256-8D2XeXpufZot43A5itH7RY+rQVV3QxS1gC7rNQWY9BM=",
-   "pom": "sha256-MQmRqVjPI9ecO0igRrjB0oIURD2JHYY/X4yHeVZb3AA="
+  "org/jetbrains/compose/desktop#desktop-jvm/1.10.0-alpha01": {
+   "jar": "sha256-AH9N+1aY923+/6ml6OQPByMMpl45RPGE6gPcC/+5vhM=",
+   "module": "sha256-CI3Ths31R0lrDuyoz51EyFeNTOiYPOfYimqG9yr1bO0=",
+   "pom": "sha256-rEd26p8VjLqBG8Drg+B9mA+RdJO/2uiT9M2BJP6d72o="
   },
-  "org/jetbrains/compose/desktop#desktop/1.9.0-rc01": {
-   "module": "sha256-+iekkYeYjKXJVvdN7NJkfpscg6Vw/fSkg5UkSvUeXg4=",
-   "pom": "sha256-3iF4kg6OWJ4rRbrKWztZQ2DWVk5iQNvcEFKfI+o89GU="
+  "org/jetbrains/compose/desktop#desktop/1.10.0-alpha01": {
+   "module": "sha256-/NTKI6RcWcAVZVnvsuDYuMRoGR1UvP6P4QASvT9+KTo=",
+   "pom": "sha256-gx8bOiYK3Aem/SfiP/rD+hDmEToXs82HvepgJgzkJEU="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.9.0-rc01": {
-   "jar": "sha256-CzobXwhb5sDOlTVKRzmzXp6oLgD3kEl8H1PHLqUTQvk=",
-   "module": "sha256-lV+b5aMJMX1jg1pW2OCEP5pXgUb79lScmu0++vMn9SE=",
-   "pom": "sha256-aUCkgZ8T5rvMIl+vleGuQhPAa23tjHHkOHmDZs7nUrk="
+  "org/jetbrains/compose/foundation#foundation-desktop/1.10.0-alpha01": {
+   "jar": "sha256-uA1HkwgmsvLWjdmKoyCTShJy94iC32AscH9zbji/Wg8=",
+   "module": "sha256-uvIJhZujFyZpLuKUj28ppgZhhVdMPOLNPqDYdWMlBYQ=",
+   "pom": "sha256-39tjEXr1Ihqs1n5HRxCM+JkB8liHbuzoRcMqI0CgnP0="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.9.0-rc01": {
-   "jar": "sha256-WVDOHhAlmuIZikbhaB2Vnxa81k2LXQKJ4XxQhjrz+O0=",
-   "module": "sha256-juG3ZPhT1VTpjcFjGVUbUUGM9kdOm5+oAa7g9yKlmfQ=",
-   "pom": "sha256-y7jMJvAu2bszo78UAqOQ6A/GAguAB+K1nx0FH2zGP3I="
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.10.0-alpha01": {
+   "jar": "sha256-zP7qm3UO71tCIK/bsQth7tB0BHql83fN6fq44R3Mqrg=",
+   "module": "sha256-2h6v79ct8JGkQE+9YBtNh1ojmwn2WS9VQZMQaZJuyGw=",
+   "pom": "sha256-kc+yhctD3FHqz0XSxz0ha1+9/zwjxPZFIs3KsCZf0ig="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.9.0-rc01": {
-   "jar": "sha256-ekZUzdQju97+qRPRrTefmq5vcgEzK4N6p0QxJrQrH1o=",
-   "module": "sha256-USCSHraB+16Tdj8je5MYZT8eZ1n9zNv6sKIxp5y7lIQ=",
-   "pom": "sha256-PJdXgmZKWiGTvThofVQtY10ZfFS6gS2UB09RfEj7Hms="
+  "org/jetbrains/compose/foundation#foundation-layout/1.10.0-alpha01": {
+   "jar": "sha256-8UM2pWdceTFZYMDtCljlqDqCRZWvzfw6PTPVaPN8dsM=",
+   "module": "sha256-8gZGA/QPDpgYCs2xwnrto5CjwWC7futStakG4DUpyjw=",
+   "pom": "sha256-6FWiqxGgEJGVsjfIxoioaGWlPHB1Hq01Zq57urTCXjM="
   },
-  "org/jetbrains/compose/foundation#foundation/1.9.0-rc01": {
-   "jar": "sha256-Hy1AHQbalz+WrTjL4r5Ao/O039MqniWhK+yMq+ImLoY=",
-   "module": "sha256-/STOgbdc1HUvKERN208+qN7+87JKT0hqUhbOqeKMeqQ=",
-   "pom": "sha256-CpFvHsTns64WMvd1//ekrbcqFb9943Oo4y8W+StyhEI="
+  "org/jetbrains/compose/foundation#foundation/1.10.0-alpha01": {
+   "jar": "sha256-HiNM5yRnMLVd5wvfx5fl3FX5JU2+xqP4nebFAhYPeik=",
+   "module": "sha256-39LdGMG9GT1g5my/clqOZlovcAsQ7IvONPB4xtLKZfM=",
+   "pom": "sha256-9dnLpY6NH1A7vNw4yFzfN9qdAlLHdg9b37Ez/yLPGUc="
   },
-  "org/jetbrains/compose/material#material-desktop/1.9.0-rc01": {
-   "jar": "sha256-WgTR4pWWAj/dXK/e20UQpKb6ZRIuhBm1ogSlFtyJR4c=",
-   "module": "sha256-KkIiGEoAN4cnvZ5TqFXwXP22+7lY7ySx3+oWkIiGHvU=",
-   "pom": "sha256-80mF2i6Bg86A4rd8oK7IYbfw2a194hKOCFPF08LMtYU="
+  "org/jetbrains/compose/material#material-desktop/1.10.0-alpha01": {
+   "jar": "sha256-ixOSMZqCuxzMhyMSY22Ofx/MMmFkmNMWDCSCZ6oNc54=",
+   "module": "sha256-/gRDH4DiKejyhYcxq8/D4vlN7G5OHN8HNo/56aRFirA=",
+   "pom": "sha256-8iHVv19VmvYAF/C4bl/PdOhOjhHhn1cgcLI1HV1o3pw="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
@@ -3036,179 +3041,138 @@
    "module": "sha256-sfqa12veAdmGn5uwxxKc0rByeU8jfgTRXj73yKZqSHI=",
    "pom": "sha256-3NyiJy7t6vlAZmO5s4zMl8cXnoWqHKeJMuxhIuVZlYw="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.9.0-rc01": {
-   "jar": "sha256-JAfZ6Dxv2EuQsSPMeuYpH6ehi7QJOK0hD2deTIZCXIs=",
-   "module": "sha256-hAP9CaSvZbXTbeKmXOQUQShvEhFFYXj+UWbma+rZHPg=",
-   "pom": "sha256-pBgWpgwhS+X353wXYozkyEZRQBzjp6h3ShlYucPYEoo="
-  },
-  "org/jetbrains/compose/material#material-ripple/1.9.0-rc01": {
-   "jar": "sha256-KS0rP7u8wkuzJvP2QtrJqM1V4Y1bUYNlusbayiOlz3Q=",
-   "module": "sha256-meGMP8uJkPW4GAMgIMkHnsul8yoBAvHiNBf/PWANzpM=",
-   "pom": "sha256-4QQj1qoWFI5o5PV3IXEzmNYddQworCTW2+6b2CaxNag="
-  },
-  "org/jetbrains/compose/material#material/1.9.0-rc01": {
-   "jar": "sha256-fHw/pFknMO3F1G1mDGwyUF8QG3O5w3/fJT2pToyCfuY=",
-   "module": "sha256-4xjDrIRj75sEr/82e+irprigZgt2L6V9BjA6rVeOkIw=",
-   "pom": "sha256-Wb9dHmKsTjibe9Dy5nmRsUqsWyaPYPPb1180vzJBQX0="
-  },
-  "org/jetbrains/compose/material3#material3-desktop/1.8.2": {
-   "jar": "sha256-PgFota97rNusxB6dNv9PbTmouYn9Y7aOOzBftqTSq1g=",
-   "module": "sha256-00fR/8tIGIzQgLUdIaRbyTi7wRaKoFhXqmUvnujPoZY=",
-   "pom": "sha256-WdF4UbuYtEfu+CrRrR0TPSvNfAVqDlQ4SKcqqteSbH4="
-  },
-  "org/jetbrains/compose/material3#material3-desktop/1.9.0-alpha04": {
-   "jar": "sha256-QagptJ9udH/FHz655sMhzvQwf/cE9wrKyg7d9WPrv00=",
-   "module": "sha256-U7gKXKldmQyIM5VCXB80mSuEL/HoD+LDC9xrfl7PBB0=",
-   "pom": "sha256-1gKNbX734J2J5kuPAvKeS5xi5MT2qa8i5AHm5+w4Hlo="
-  },
-  "org/jetbrains/compose/material3#material3/1.8.2": {
-   "module": "sha256-ecEjW2d12MzzwJkrYDrBUPkMkmUyLAwg7rHCKTSCZVM=",
-   "pom": "sha256-BcrLqe9FofHCyT3MhTbmvl/p4Wo2s2PIqqpjraSZrWc="
-  },
-  "org/jetbrains/compose/material3#material3/1.9.0-alpha04": {
-   "jar": "sha256-Ebss5lrkxzFa5HtJXbiAJzdd71FyMFmegiXkQH0l04E=",
-   "module": "sha256-fKOAMs9gicolcofHRatPRJHoK2Io5uZRQ0A+KowfJ74=",
-   "pom": "sha256-+05EyJltSGwlJL0fbQFBXQiJXPLuAs37xx88X6xWpA0="
-  },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.9.0-rc01": {
+  "org/jetbrains/compose/material#material-ripple-desktop/1.10.0-alpha01": {
+   "jar": "sha256-PFSyGNhg6CA0bIYQ6crA5MBiiNRP5FbdfXLZY6ElnSQ=",
+   "module": "sha256-Kj0ogsn9lQFJ/Lo/cxifl9pYhiK1buIkEmxo5Ql3gsA=",
+   "pom": "sha256-TJ5/1kvGeUAS6io7iy5bDhyFfFHwyNeSJUpo6ueU8Y4="
+  },
+  "org/jetbrains/compose/material#material-ripple/1.10.0-alpha01": {
+   "jar": "sha256-yZ/VGwBF7+Bn6xflsaqtVWJ1i4+dWhYzepH6PsusNU8=",
+   "module": "sha256-3BWrD1i6qOimCWZ86+7LRNHV7B5Ju0UYRde+fuW6HbQ=",
+   "pom": "sha256-lMjpddaBTj9B7+H0Gtc9caNyT/20QfSkNkhr/UV9EOA="
+  },
+  "org/jetbrains/compose/material#material/1.10.0-alpha01": {
+   "jar": "sha256-RcNoBPCclnJDgfJWVTD1JKbh/3qltES0u+GzYnoZRe4=",
+   "module": "sha256-jX1x9Lv9lIyUZCYzLPsDBvfP6W+QM9cUs/Syuj8CdAg=",
+   "pom": "sha256-L/t/q0F2wbbZrHuZN9qH/qgi8baCjWi0qSqwLnJVRE0="
+  },
+  "org/jetbrains/compose/material3#material3-desktop/1.10.0-alpha01": {
+   "jar": "sha256-+Lf2j++CLTSyU5/G4wXorhSNDt7RaymlAKwdyx8wes4=",
+   "module": "sha256-l5KsE27DISOB+ZBZIleTmwCFQN0yHoLR+72nzLM4tsk=",
+   "pom": "sha256-sAiq4yLLe9W83Yvf1kAs/BjbmIEjl/W2Zt7y9jganRI="
+  },
+  "org/jetbrains/compose/material3#material3/1.10.0-alpha01": {
+   "jar": "sha256-z+XVprpP7jjT6+ifP/v3ixUn5qtLMvFynkt3+k7LMck=",
+   "module": "sha256-aN22859ZHgC9DL8DDQRBDtEqMzPhNBKPbVsJt+2xckA=",
+   "pom": "sha256-mU620l3F0mnlfUvWR0j6bFjxFcD/KK+AMEFK4YwkL0I="
+  },
+  "org/jetbrains/compose/runtime#runtime-desktop/1.10.0-alpha01": {
    "jar": "sha256-BfVXDAp+qK3db+lQenDyk++n8UUNi5sW3DyP7iHMYSc=",
-   "module": "sha256-6yuobdys/TUoe/l1uQu7Yt0S36UsV98S0657bEmXAps=",
-   "pom": "sha256-ujhVnCPbSwWB+RLgOU0szcrUV8QulKeWjmdNmtBA1Rc="
+   "module": "sha256-FFaPofXTfnRkDfed3b/uN8fsQ/f/LaXirRRXa1erM68=",
+   "pom": "sha256-QXUcr3gWuaeMmk/IWPmzVX6Zxtkph7gNy8T+hI8HEkc="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.9.0-rc01": {
-   "jar": "sha256-lgpiL9h17cPFmPJpIQHm+STvePuvvpQR50nRhK+49i8=",
-   "module": "sha256-x/bQT9rJfBLH0T+905bNcsc5/uo3Wu9mTvwzI18akzM=",
-   "pom": "sha256-W+/P+sku44lAJTvDS2w6lL79oKGtF7N78UqyxyDUN9s="
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.10.0-alpha01": {
+   "jar": "sha256-63EytV3isJE3Nv3/RwUCKAPkVYEPAY7+zJ6zIwk2Ugo=",
+   "module": "sha256-GZUavL0WE7RNai1XJuku2WsTRL15w2xVVEo0EpOWM8Y=",
+   "pom": "sha256-F+KRhFmNmdhnHBcZbjk16iUmewadwrpE6MFz2VBXBVc="
+  },
+  "org/jetbrains/compose/runtime#runtime-saveable/1.10.0-alpha01": {
+   "jar": "sha256-PkAsK++buCl9IgDxHBRbCmfEQnJ6LpqjqoJAljVmTWE=",
+   "module": "sha256-NtIj/p5vNFliq+8ur5xPBKAXZBeUadOImixwOxvv5Tw=",
+   "pom": "sha256-lM7HFc70MuDDlXRnN+GD0UZZvHXTPxiyzcaHQtW8yTU="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.8.0-rc01": {
    "module": "sha256-omkTSIkqQd6WrRyMiJg5nBjBjoIqw7/9wzf8Z/oSV+k=",
    "pom": "sha256-qo6egoMD5MH1T5/EDz0Q9++ZFulL/qOYL99XbAOyGos="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.9.0-rc01": {
-   "jar": "sha256-yCH0JcECYF+7CDcYFXoEqh6PswLxHAbxztfnbXd2Ga0=",
-   "module": "sha256-xR4lsFdsRsNKEX3B4C3f8NbrUj62c8II8wAV/cVuNz8=",
-   "pom": "sha256-VgWOemIATCUJmadJC3dG6v1bj/4YI9mUu8GKXxCrycA="
-  },
-  "org/jetbrains/compose/runtime#runtime/1.9.0-rc01": {
-   "jar": "sha256-tdAKPSINLPYvisb3oEZZfnmVljYE8Blv53fdL/ImFWo=",
-   "module": "sha256-JK+ZvXN1A1PF6q08/slRjSJ/V+O+yjH+lr/pvZ2lcJw=",
-   "pom": "sha256-ixrB9Og3soT7o0C+dh6QLVr3WLLYOs5+oxx4sR1wM1Q="
-  },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.9.0-rc01": {
-   "jar": "sha256-N9Npc3xo770nsUuDXOKIzK5FaTzBUCy161gxo09Eo9A=",
-   "module": "sha256-gr+gZZP792HQ8NcsVCiZiCN2aAsRCQxsO67JMYl3ohI=",
-   "pom": "sha256-jDR/g24eYP1glQ1HpuDs8I1v2rnhtyEF8aShXVAZIr8="
-  },
-  "org/jetbrains/compose/ui#ui-backhandler/1.8.1": {
-   "module": "sha256-YqpVDszXiMXuiQVR2rd5uz8ncrXBywMQTU7zpBAtsI8=",
-   "pom": "sha256-rprTOa5BXBozKwyLI8/FWKLKMSj66D3pdyipFNSSgqw="
-  },
-  "org/jetbrains/compose/ui#ui-backhandler/1.9.0-rc01": {
-   "jar": "sha256-VwXXAFPXlwM+nV0G3Olul20ENCwafyBHpwVuo9Tsrxw=",
-   "module": "sha256-bzJ7ST0iKcxWjmjd6+uFN8JRDqYKdm0d00aTStIEYPg=",
-   "pom": "sha256-n6cQ1KNQ9yC4tZ6D9w2CXcqV4uqA5h2ejH/eR9/oXRk="
-  },
-  "org/jetbrains/compose/ui#ui-desktop/1.9.0-rc01": {
-   "jar": "sha256-c5clOZPo1RLGE7dyOeIOUFLaghj2sLZMzeLDexS1QNw=",
-   "module": "sha256-K8dMyONqCU+TspbdCyEF7aAc8OwNp61a4JR1qEzsy2w=",
-   "pom": "sha256-49JyW0sVC5h2C6a61EDQ4js1Z8jQDaVe5PhafwBuFfs="
-  },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.9.0-rc01": {
-   "jar": "sha256-3qD2dSTkNJY3yYXg+iIE/zVJIvOMZcyPgQZJ0Njp+uo=",
-   "module": "sha256-t0DuDHuLMP/5f8uK7KczuIsRT9WTtHloHRi9ZS6OT4c=",
-   "pom": "sha256-/oXeFoLfIHL+pf+xLINMvhazUANeFCaK9saEZpVPvDQ="
-  },
-  "org/jetbrains/compose/ui#ui-geometry/1.9.0-rc01": {
-   "jar": "sha256-BI/7fplRkB+wvzk0UAEodIfoWhlbKU19R9MRP7GUXTM=",
-   "module": "sha256-3WleckM0eTKOuhE2cVlpfuBnVKSOp4CSF4H8iulvScA=",
-   "pom": "sha256-LqGWEuAvdVsTlZuCyjJVYPV/fSwpPY2PEN2Y/bREhKE="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.7.3": {
-   "module": "sha256-mkUUyustRiJHaaj8jZ0CgvAV8qz/Z8OzkJ857e3FvE4=",
-   "pom": "sha256-q6uhwoYnhBmyjJLdMl08uw5b/zolvd3Ylw0G7vighcs="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.8.1": {
-   "module": "sha256-10fh8k6ZGHpWH9f01g0sNwG5tqFClNVQJInzpkUodOg=",
-   "pom": "sha256-wQFTGOOQi644STxMpKFcc21va27R6csez3FN0R5W55Q="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.8.2": {
-   "module": "sha256-VKdWGvFbAenj1reymZfgvN5/VhMgTzwWaaYhBdZ5b4s=",
-   "pom": "sha256-Q8xiGyDTZPIimJ4bva2fkSoice/WjDX5SJlczGX6emo="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.9.0-rc01": {
-   "jar": "sha256-D4vlJjaE3TrgPCPoIhoejmlypQjsmuzXd/iYR5jxUfg=",
-   "module": "sha256-kWVR0OkXgzpUopt/pf807wFoCOf5D15Ygda3I2Kjyw8=",
-   "pom": "sha256-AeUjVGsRJEQ9K8ZZHj0pv2GDsaO7rB4fe0FTxztqg18="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.7.3": {
-   "module": "sha256-dMm43c/QPjFGCJ5dreV3iQiby4hIzYuWp7MBOjNFt48=",
-   "pom": "sha256-5IDn7ysq5YcxdCcrd/hjAySc2v6fmmiPobN71RFgnTA="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.8.1": {
-   "module": "sha256-/JzRAPnnp8t8vAElAFyqY3qnYitVykg+82eF55IT9IY=",
-   "pom": "sha256-iAy52I3mMELOvd3u6+n4TKqpdriVMIhWR3H79pGCkxA="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.8.2": {
-   "module": "sha256-ah9EbiXhhsXFXUOG42zKGnadejS0QSN6vWxmSrPrPiU=",
-   "pom": "sha256-x7BcaNcE2k5LXbxB9z2f17jwZRjHgjcQqHuohM20JU0="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.9.0-rc01": {
-   "jar": "sha256-eQCYIJWc7udtaf6sPE5Agi87x3iyxWhMpd7Y06QnBAE=",
-   "module": "sha256-zgHCA0tKjwGS9PNUqGhib7g+Zmvrmhq5CsayXaPVKfw=",
-   "pom": "sha256-I3r2RjYINyszvN0imIoGczi2BJueBW88dfEcbvm+a14="
-  },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.9.0-rc01": {
-   "jar": "sha256-M3cgBxAUajU1hOtz6/6t19ZBANNWuvW/hgh24Rgij0I=",
-   "module": "sha256-y2orkvwXJkOWs1atIN4K076p/14N0fZZfw1EuvV3L5I=",
-   "pom": "sha256-hqONR7WpHtO9zfDOPRwpEVzgnurV/tqkGPlYP9AWAnE="
-  },
-  "org/jetbrains/compose/ui#ui-text/1.9.0-rc01": {
-   "jar": "sha256-C8OAZ+mOUkO/1EPkx7iy/IPCC8JWv9thtFp9fh4FWtA=",
-   "module": "sha256-tk2edbFzWSr+PwLWI1Uz+FBpqwy6rbCHuc0ZifPS/K0=",
-   "pom": "sha256-G0MRiG2jsSD/PuAbL32izc5vXBkXbM47ERqFRbxwbgw="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.9.0-rc01": {
+  "org/jetbrains/compose/runtime#runtime/1.10.0-alpha01": {
+   "jar": "sha256-HR5hIGNYi8HyaITzslal+mFlLK4qDj4OuVz2gcXYXws=",
+   "module": "sha256-IEotxyKzdEkGr9FqnvLnffmNAHEghNuy2RKNfG01zTY=",
+   "pom": "sha256-s5CHE1OaQYKuB5giOTPOMF7852XXDEpjSfmY2PRgg5w="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.10.0-alpha01": {
+   "jar": "sha256-1KnXIPGUBS/8xk4GERXN7mDZIhbshypLiK+wB7gn+W8=",
+   "module": "sha256-bNpF2IOfaj8BWBrGwqtz4tYco7C3ndT/Qd6qg4VyHM8=",
+   "pom": "sha256-0j2UPCxehcxkUWPq4U0zJ7OwKlVJb9n7Hp+Qut3KPXY="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler/1.10.0-alpha01": {
+   "jar": "sha256-l0JsPP/XfIzZ86KIe7qfdW/MjR245GYJ+EF7tODSQQI=",
+   "module": "sha256-bQ+xXwB2qEiaF2LbB6Xgusts6DhKuKEp3tzeN0VMlhI=",
+   "pom": "sha256-tREFMifIDrp5Uxw79Yg8VUTXnlkdZXo4UITrJGvgQ6w="
+  },
+  "org/jetbrains/compose/ui#ui-desktop/1.10.0-alpha01": {
+   "jar": "sha256-2GEvpuMFdAXGA3al2Cw/IZYVrEtTZqAVAH5iUMkH3cU=",
+   "module": "sha256-Xw66OXUYQxThoACt9uVjDjttkbtFczVg30nhd96nSPA=",
+   "pom": "sha256-hY7b2ptQcIdz/eA4Jps0/kCFxlodVSD75M+KXpC2U/U="
+  },
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.10.0-alpha01": {
+   "jar": "sha256-BEaJWwrfsGXIdOZ/UnIKMlU8NmRB13vnkoiQAp2vtXU=",
+   "module": "sha256-iOsu3FzajoJsMp2wRqfIMTAJ6BH0rhkLYqXP+H8ccjI=",
+   "pom": "sha256-ub5pD4eTLpVxIiL25KaiP5bGGGUXN1nLnenkfN8lVwY="
+  },
+  "org/jetbrains/compose/ui#ui-geometry/1.10.0-alpha01": {
+   "jar": "sha256-S6gf6n+gz3e4T2jLEiCGnf5Xf51PQCPiakDTfdG2DzU=",
+   "module": "sha256-Nn1aFzOUpTsxqw8KzxyWZEkJ9aaCmNTL+nXEmG4jdQM=",
+   "pom": "sha256-5TERYCEWAaEPdLeFDOxiKN6ebVdyxoolBMmlNexDD4U="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.10.0-alpha01": {
+   "jar": "sha256-JukabNi5Q0UdLowEA4b8BgRvD+gag+0FlSFWDjtKIWI=",
+   "module": "sha256-ht1BZR9hEALSs/MVbJOSjp1OCS9ng6YRFkOevwSgxWM=",
+   "pom": "sha256-+znYYezKMc0nRK5dlxyB9F+wtn0MJs/0Vmh8woBJh5M="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.10.0-alpha01": {
+   "jar": "sha256-W4UMAALB/yWjpLuzCXez5JHgedRp9E4eNUKnldKdxt0=",
+   "module": "sha256-iSd7Pvi9vbym0k/Cz1nG4PEZFfM39C6CjVBBJmWKqhQ=",
+   "pom": "sha256-0ObHcHHUVLIf9XQR4ak4GhuMZ7UOb1H8/gQeRBWyPLs="
+  },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.10.0-alpha01": {
+   "jar": "sha256-jZswqlxcoJtRtZiSNDyThybSuGBfp0jkGNS+rb7cFgs=",
+   "module": "sha256-aZbjmUbAC7dvrUa3nriiAmVowGNcfsHe72js+WQnvJ8=",
+   "pom": "sha256-MbgNyhgG57J7gEBo2efVRSE7tSC2Y5N+5Qzl9Zb+48k="
+  },
+  "org/jetbrains/compose/ui#ui-text/1.10.0-alpha01": {
+   "jar": "sha256-PN6nHFjI9E4fuRjFugp/ABYQ+ObMWs3bXoXWvoJEMFc=",
+   "module": "sha256-wwKLmN/y2LSHvtJEKTvDLvcM5YY49FBniiDyEZlTdNU=",
+   "pom": "sha256-Chmweybl81KKP8uSwC9s/WOiqsq8YFeU0eRnxpthncM="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.10.0-alpha01": {
    "jar": "sha256-qyghEVDLh8RtZzfiyGyb9E2sZCqV7SbbLCAKDi2vJQ0=",
-   "module": "sha256-+NjkZ2CtaVpBTeA4NfSOGgOQA/ugV5wMXQGA09e0WMQ=",
-   "pom": "sha256-w6yojAQHxqX+IOSj4Wf5zMiyRZsnWRyQx6uvGDtJec4="
+   "module": "sha256-mDGOfGI61NV2P9LWZ0pcKlkfYxYGMLB0iqQutefRIhM=",
+   "pom": "sha256-Y4j50XCvkD6CXNjMWeU4T3RkZ4CrxZ750kqF2kw+eEQ="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.9.0-rc01": {
-   "module": "sha256-lys61ccGdQTMF6FVU04GuETCruLs641DglpYtH19OLE=",
-   "pom": "sha256-MX1QnHoasVYfmuMxZqyknlxOt+ul6iTkcdnKWJzuKTk="
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.10.0-alpha01": {
+   "module": "sha256-6wZY6l+CEF3X9xpB9rPdnl5D12JeFekdehR8IuyGe9s=",
+   "pom": "sha256-Xqh1BRnQqznhqGeaPoteAw+dlSvabYtBHK9UK6EXMQo="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.9.0-rc01": {
+  "org/jetbrains/compose/ui#ui-uikit/1.10.0-alpha01": {
    "jar": "sha256-GhOzmt860nZ/ln92S6Cg0u0qLQnu8xDyLSwDBNe9pss=",
-   "module": "sha256-EpLCGcXBDeux0T1FFKBX8hYX8vdPQPMB99vqnTVSmK0=",
-   "pom": "sha256-Cd41vA4VwLPmwJSnwYvRwDdaVc1JwUORtYRoW0dMuCg="
-  },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.9.0-rc01": {
-   "jar": "sha256-EV99ATZ/4ddX9G8+WIJXzBLTmiIiprOXVIfKDuqGFuY=",
-   "module": "sha256-iwghFopf4cjiFmPSAv2wc7kPL6VZQYZgI2jjZ0KzIco=",
-   "pom": "sha256-UpmUKC+2m9AiJG1aNKOYu9Xc9+Hkp+tEjwkAfwfo1Qo="
-  },
-  "org/jetbrains/compose/ui#ui-unit/1.9.0-rc01": {
-   "jar": "sha256-jdPYcS1ATiQtxaDU9CozatE9oeLvo0Y2IevYMT4O/8s=",
-   "module": "sha256-R8ro1fPSgQ7PC8t+U8QkRyhimvqQJmZEBzG2aCGg+HE=",
-   "pom": "sha256-HEBoxsAZbszfPtE6TOVkFpfxEiGMUjzGg1PEqnuuvIY="
-  },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.9.0-rc01": {
-   "jar": "sha256-nLACuJI3L6IDCX6hHSFz3z4nEPZAzPeK2NBfPprx9xY=",
-   "module": "sha256-suG7xpnqZeJ+ocLuV1JeKctx5AAcvhaa5HMEafy+HP8=",
-   "pom": "sha256-nyvVYALF3yxDyAxlU/jPgupk1uWduM35B/SpmsBKDtU="
-  },
-  "org/jetbrains/compose/ui#ui-util/1.9.0-rc01": {
-   "jar": "sha256-aUd5BWjrlAMSejcowWlRrHxzWlUN1+pVZGDgtXmsTBM=",
-   "module": "sha256-I3sAzNeI4V9PjJZbS2yq0ur74QXThxN76g50oOOOh6U=",
-   "pom": "sha256-9k3thQlcEPpzl7GgDMawzEUxqmvTp/nk3IyMe/7Lb7s="
-  },
-  "org/jetbrains/compose/ui#ui/1.8.2": {
-   "module": "sha256-fI8CBQvAcwJreqZQYw1y7xyaluJrzmABgnvemem28PE=",
-   "pom": "sha256-rmWkRWgrtqPr5k5NdVwwQHvXXUtakfBJH5u5wcBy4c4="
-  },
-  "org/jetbrains/compose/ui#ui/1.9.0-rc01": {
-   "jar": "sha256-+jbf2t7Jf9avlQhCDwDRJ+LpXYvj8vUA4RxmtQq2c2Y=",
-   "module": "sha256-WgEx2RHeA+4EfdtupAYzp8eCzIVpYsB4jtDuqttL4Ic=",
-   "pom": "sha256-a1eP77jqXQIyjIsqTrCKFPbMYu7fhv6ivC7MFzhwgNY="
+   "module": "sha256-rrRrVTgdb5y8OHgxPqpHmhhUkcSRbhAr5LZsV4L+ho0=",
+   "pom": "sha256-+m5FswwFBPzLmUKXYXaoPyMUCQXZUO4pGjmUs+FXJD8="
+  },
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.10.0-alpha01": {
+   "jar": "sha256-aJyC+qKlMqqS/lrAQBMCEl+lP0RkyA1rz9naq+d2CW0=",
+   "module": "sha256-baApD3M+DfhS579AmbNYH/Mm3pRKBW82JRdBJJXO/Is=",
+   "pom": "sha256-jtqpTK/67D+PgX/Iw4f7iLELDded55dF+wgkpEJxnzQ="
+  },
+  "org/jetbrains/compose/ui#ui-unit/1.10.0-alpha01": {
+   "jar": "sha256-z+YC6oo5swaZ6aiWLWcvuiukEY/cRnp6r7J55N1Deco=",
+   "module": "sha256-XTbAScasnbyYnAgG4zOpv74qlsPXJDc2wTLRzZEit6w=",
+   "pom": "sha256-ZzZ5hnvyBgVXBB9KdttdDfWpoLsZypXGSLwYcy0C0Jc="
+  },
+  "org/jetbrains/compose/ui#ui-util-desktop/1.10.0-alpha01": {
+   "jar": "sha256-bARuOkFDfu9nhWpKKWTUFYQB8oSejlDvT5tuPm2DQ9U=",
+   "module": "sha256-bRiYwEJA6XPKsurC3YrvXL/fOLDIDplAq215S1CXtAA=",
+   "pom": "sha256-NzRhFhfbcDFx7YZ/x3J6WSpLRnk7O25W8EJhu/usdI0="
+  },
+  "org/jetbrains/compose/ui#ui-util/1.10.0-alpha01": {
+   "jar": "sha256-Ir9YRLoZUKrgToypMjKJAeEvkOFWLHYSJqW1s+HKGH0=",
+   "module": "sha256-XngYNQpBwwXt9cKH5M0nFN+LJY+v27eBkAyNG0jbXbg=",
+   "pom": "sha256-Ybl9LiMA8bCkxPhns3WSb1cmfNjuLAgctlnVCJtnnLg="
+  },
+  "org/jetbrains/compose/ui#ui/1.10.0-alpha01": {
+   "jar": "sha256-nxgPM+tFcK/thv9mFKphsL+CLzwSoSAMVZFk5oniOE0=",
+   "module": "sha256-MQft4KGvh/lg5ew2BJR3br/YuyRDPXllGqqsVymgokM=",
+   "pom": "sha256-7WDjMN1fPF6K4v7umwYBXnVjNcmUfk1gez0bNszzFPs="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
@@ -3429,17 +3393,13 @@
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.20": {
    "pom": "sha256-NiLRBleM3cwKnsIPjOgV9/Sf9UL2QCKNIUH8r4BhawY="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.21": {
-   "jar": "sha256-M9FI2w4R3r0NkGd9KCQrztkH+cd3MAAP1ZeGcIkDnYY=",
-   "pom": "sha256-m7EH1dXjkwvFl38AekPNILfSTZGxweUo6m7g8kjxTTY="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.1.20": {
    "jar": "sha256-U0O/eVeDky5fpTiwvKBa+BC7ByE+25uqdwx4QGj1eGc=",
    "pom": "sha256-3PPeG6Uzk6RJx4nx5RX5qojGA6bTVqSA6kL/fUqYtzc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.1.21": {
-   "jar": "sha256-lmhGFy4QUstbNNezRkemR5mzP22oFlCfeCXFb1WJUjQ=",
-   "pom": "sha256-Dm8fi7CjxJxFYamSMAl0c4g/1bL121k5bQ5VGfJ2xDA="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.2.10": {
+   "jar": "sha256-z5XszGzHhN/0ed7guINPNYS5MpLMXZGXLoL117nhPjs=",
+   "pom": "sha256-vklJB+DhnHi7ghFUr6F3bVrXoFi0qzAJD3Q1Sw4TON4="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.5.10": {
    "pom": "sha256-BtEZ8p4iMjNxAX2mfRDHShVrFfINnIIRalf+4UVMbGg="
@@ -3454,17 +3414,13 @@
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.20": {
    "pom": "sha256-OkYiFKM26ZVod2lTGx43sMgdjhDJlJzV6nrh14A6AjI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
-   "jar": "sha256-PbdSowB08G7mxXmEqm8n2kT00rvH9UQmUfaYjxyyt9c=",
-   "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.1.20": {
    "jar": "sha256-7SIhe13AlAoGjYvpRAu+L3+fUcRmzdEYXiOFzewZ8jg=",
    "pom": "sha256-5VDFII038AtTOMefcivvkwaR2gWE8tPgfYPTOk2kBuk="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.1.21": {
-   "jar": "sha256-h7T5Vt4nQBRGIn5HSsejGs/w0KgIcWDFQojB5vRqZ+Y=",
-   "pom": "sha256-9KkWH2LpUq9Q/WKhomCB8413f+zWlH/YQD8UR/hmnao="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.2.10": {
+   "jar": "sha256-iXS/3Qix2BhD/o0R8HKatuWzwfiNZx6+DABjWBKc4Uk=",
+   "pom": "sha256-JWnPWpgHJPFAFXUB2zbf+rkZzQ1EPS4UtaNaL5b4T6w="
   },
   "org/jetbrains/kotlin#kotlin-stdlib/2.0.20": {
    "jar": "sha256-+xaVlmWaUYNXxLLBb0PcdascSYBWXtS0oxegUOXjkAY=",
@@ -3540,14 +3496,6 @@
    "module": "sha256-zi6Gt1JxP/5nAUvdHhLvKQxwLom/rLh6sn+/3X4Tusk=",
    "pom": "sha256-WyUzVczAbyUcuFKuBHKkLV+9TQKZWebXgj6dE56gPZk="
   },
-  "org/jetbrains/kotlinx#atomicfu/0.17.0": {
-   "module": "sha256-EugosSaWFLLlCt+vDYNMmLpbungrk/0VfOHgo15gzAs=",
-   "pom": "sha256-YI1xyZe/TBF/MplV62BJ72liXF+HEQzyDz7YSH3rQNc="
-  },
-  "org/jetbrains/kotlinx#atomicfu/0.23.1": {
-   "module": "sha256-Pokf5ja1UQgZIQD884saObzRwlM+I8Ri/AdkTur8sg8=",
-   "pom": "sha256-aIt5ABn0F87APmldZWexc7o7skGJVBZi8U/2ZEG1Pas="
-  },
   "org/jetbrains/kotlinx#atomicfu/0.23.2": {
    "module": "sha256-UVMN4oSWehXiEcmFY8qdI1aJm4yzMXBFYLBkWt6sbcA=",
    "pom": "sha256-QlA7zusRzeFIh3T7DE+chWM6juD6XSLTNyYMLfUKkrY="
@@ -3636,42 +3584,31 @@
    "module": "sha256-Z9HcRg78U5nv5IcpK32V8vIY4kmAamOO/FxJrqptU+I=",
    "pom": "sha256-iBoHz8YixkJPjy675W0bZLzLqjqLs43i5MCbTpcR/8g="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.7.0": {
-   "module": "sha256-D852CxW6wLkL7xvZDJfi0V+sQ6ZtwSCbSq7Jadk0Nv8=",
-   "pom": "sha256-mhfWfOIxynIhqWkS1WVtjRZ1gJ5FI/LDmupvs+o6bV8="
-  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.8.0": {
    "jar": "sha256-PagF6dov88sRn3RNzRHeahjjKluTNRjxdBi6V5XPp3U=",
    "module": "sha256-LQKSG80vxBFFHMHvS8M46niUgzhq9D0fY7KYzpFP6aY=",
    "pom": "sha256-HOhkNWaxjNIWBwGyYa5DIJoyoqsOmAcQJm+RQPJW8iI="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.7.0": {
-   "module": "sha256-3NfGKkJ9279ezgt5jcEqD41VcSN/UScFEKUHIotjM3k=",
-   "pom": "sha256-b+eWaxTo7fC/rO+FfIiUpr9EtmFsbwK/7UoJMU7+0Zw="
-  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.8.0": {
    "jar": "sha256-g0mATPWbsOhVOZ0C972+oRBKQo4zd36XG/MdG70lDT8=",
    "module": "sha256-Nw3ClkvQ6ajt1xFYBBEJ07c4e9hqtoTEXsR+a+iYDxY=",
    "pom": "sha256-tQDMgM5ypof7aYWm2Z0ahw3ikW7SoAgpUl5PtWBmOkE="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.7.0": {
-   "module": "sha256-dDDspoloWorXVm2MgIIUpylQsdbwNjQd+MTYKah3Bsg=",
-   "pom": "sha256-I4nhfLeFp854BZ7v7yv5fpGCbCe4PMzhkbTkLtlfiBo="
-  },
   "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.8.0": {
    "jar": "sha256-YQdwzIVe3xxX2fzXxp/QQK9Xra+INFBfkYBd5oB4PRM=",
    "module": "sha256-iwARgP4DhhHnx8R3y+psA1vod1U68IC8nXcXvtx8clg=",
    "pom": "sha256-lxbMNmw5CB2vEU/KHNLzkUzhB4mgG2rK8Hrb//YTbC8="
   },
-  "org/jetbrains/kotlinx#kotlinx-io-core/0.7.0": {
-   "module": "sha256-gTKXY+sZquO3OGcb7DFrkESEkcO/Unj24Q6kxwKS4iQ=",
-   "pom": "sha256-fu4E9DS9OmrRjhQFT0SH9DvKyQwDabBFA7FltzG+3Mo="
-  },
   "org/jetbrains/kotlinx#kotlinx-io-core/0.8.0": {
    "jar": "sha256-KAA+vl98bQrGW53+o0RziH498p991fkEpF2WxCELZ8I=",
    "module": "sha256-m5KKLT5wpVBAcOFrHgW9wkdDdEyzxtXBegfOMS/R6q0=",
    "pom": "sha256-Kan8XPxgjhJBdvbJmzLL5HhBj3ypws2SRgFNLDKaql0="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-okio/0.8.0": {
+   "jar": "sha256-00FhmMBP4ikvd0oCE8ZybRuW2XAbFQzu6igHjlYR5HE=",
+   "module": "sha256-WxIHIWG6Z73bgp28/qneMEBQmZHj8gmSSnJruX6t2TE=",
+   "pom": "sha256-aZ8bfS3LKZQyfr8HLpkxubZ6d3RstrSTarj7QMmYz6E="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.6.2": {
    "pom": "sha256-ew4dde6GIUmc+VQwyhL9qjL0p/kg1cMBv+lfoYfyczc="
   },
@@ -3768,23 +3705,23 @@
    "jar": "sha256-ZX7efX+OF1yQmyPKoQ/NTUpREwT9k4qpzIRXtDeJUNU=",
    "pom": "sha256-/jziiqT0Ga0GcErRyoIzTQ6HFmfKWxE8UVfnUXzhMh4="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.9.22": {
-   "jar": "sha256-aAk1UCKKFPG58Ake5xNYpLt6h3En8D9a+4egB/xaBNI=",
-   "pom": "sha256-uSU+Qn4MSZDFQ8+o0IfIv0sFXKVsVimH6BuFuSBKsVw="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.9.24": {
+   "jar": "sha256-ZkuW2kLSLxpjppvDLkPG0eX+nGL5VES7Xx9TWlwRqAI=",
+   "pom": "sha256-k4MjXDsckFvkgEtVEzOCITOQh1nZT+XVzGsBX45c6Po="
   },
   "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.9.4.2": {
    "jar": "sha256-bi6GlwC5lL5fRjFIDmdTNXmXETE0iyrlUjbddNJyIWE=",
    "pom": "sha256-k6Jnui8eKqWK/PvEZXpogmQnbXPYBOI1pzhcO1lEVMk="
   },
-  "org/jetbrains/skiko#skiko-awt/0.9.22": {
-   "jar": "sha256-xKlxNiYDD3OPrb/7ekWN5FvGKeL0Ax/zT3o40dajce4=",
-   "module": "sha256-pi5LnVV1dmhGJqSiVBBpcUeLfZOCSzFna2LAl1L2EAo=",
-   "pom": "sha256-6UYBwLv1snxEQ4gZqrxkhJ0Dzerc8qKFEXpRlv/FMhw="
+  "org/jetbrains/skiko#skiko-awt/0.9.24": {
+   "jar": "sha256-Jz0g9h/gdbpDSyIMXziliv4rnx4MctKWt7rCNE1Jl2E=",
+   "module": "sha256-Zoand2Y8hMVGI61AXe2IxbEEleb3nL2plWrYgjw9Ots=",
+   "pom": "sha256-J2a/Cv//Ey4UbKy3RI0EblCjyA5F4XHFbViNhLD883E="
   },
-  "org/jetbrains/skiko#skiko/0.9.22": {
-   "jar": "sha256-yvbr+MUmnYjDyDq7LNP3hzCLOH6eb3iSwuv7XtNxTGo=",
-   "module": "sha256-I/6GSYVyxPJ2q5JL4rGNoL/CHGK+CDxUAJ4ZIEmB3AE=",
-   "pom": "sha256-2DDjbzP+hH/q7frjMWAk72KMQXroLPzEr2kWvZ5uo1Y="
+  "org/jetbrains/skiko#skiko/0.9.24": {
+   "jar": "sha256-NW0x3BR16WuGDutmas9UvqyXPNbgFF0iCpVobU+OIPM=",
+   "module": "sha256-QzMQ1bCc736xK3QzSHPO3WhkOQaFFyDqorulB4JKnU0=",
+   "pom": "sha256-nSDhzuQGlPeEdheYnPn7Nz3fIwOJ3sDpqYQRsPLcR8Y="
   },
   "org/jgrapht#jgrapht-core/1.5.2": {
    "jar": "sha256-36WW6fDQg48bXoHdDNYOOnbCwpCsJaCgKf/eWM9eTBQ=",
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 40db2aaa0be7..cfd46dbb20b6 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "1.14.1";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20250830";
-    hash = "sha256-m52oXJ+6tfTP8KE0+g5D67B7C0HVJRg65GWp7Vx2OQc=";
+    tag = "r20250915";
+    hash = "sha256-WAD8cZkaZbv3tyzKYEBH25g7x7xmdIWAnvMxnNKYpME=";
   };
 
   postPatch = ''
