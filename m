From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: 0.14.9 -> 0.14.10
Date: Thu, 12 Nov 2026 19:05:51 +0000
Message-ID: <587313.patch.b55ce579950c@nixpkgs.nixlore.dev>
In-Reply-To: <587313@nixpkgs.nixlore.dev>
References: <587313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587313/commits/b55ce579950caf43b400d456fb2553a9dbd9fdde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-cli/deps.json         | 191 +++++++++----------
 pkgs/by-name/si/signal-cli/libsignal-jni.nix |   6 +-
 pkgs/by-name/si/signal-cli/package.nix       |   4 +-
 3 files changed, 93 insertions(+), 108 deletions(-)

diff --git a/pkgs/by-name/si/signal-cli/deps.json b/pkgs/by-name/si/signal-cli/deps.json
index 87fd70d7fb5c..eeb88ff418c2 100644
--- a/pkgs/by-name/si/signal-cli/deps.json
+++ b/pkgs/by-name/si/signal-cli/deps.json
@@ -2,10 +2,10 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://build-artifacts.signal.org": {
-  "libraries/maven/org/signal#libsignal-client/0.103.0": {
-   "jar": "sha256-+GCCBd4mmruI2P/tTAHPS8F7caVPBHA/q7Vm0WCnnes=",
-   "module": "sha256-dxo74wLj3V9uG93KL9M4igG68i5BqK4U3mOqhifZWAk=",
-   "pom": "sha256-Bl66iO7GFVLxKPoVwxtshniGY+tmzPubA2VNxgFLyKw="
+  "libraries/maven/org/signal#libsignal-client/0.106.1": {
+   "jar": "sha256-ii2pawuueuQx+4ceqGTpIZv3146ss+EcflmGrX9nInQ=",
+   "module": "sha256-HVmM7oqfiDlGUbuywvGfrnqwD6zsjen4MZfcnEiJDTk=",
+   "pom": "sha256-cLkgZmfBd+HfmDIcVzG2TIHyWmm5EOMbmxXBJOa5Dp4="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -27,23 +27,23 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.14": {
+  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.18": {
    "jar": "sha256-aCpHXQmzrBFSZysvcGyI9UtgSPbIijOmll973yTagEo=",
-   "module": "sha256-021TUaJMfAhrcJsfhtTzakIPVHb8siRqrPacB8pPbFI=",
-   "pom": "sha256-ZnAtqFEuQhBR5mXSo3K2o+d5MsORAt4ardAiBR8OR6g="
+   "module": "sha256-igcnWxkn+JfDxI0CSXkn0Ojqr6fPH0lWebA2dhjQ+x4=",
+   "pom": "sha256-B+vh+L2cK4sxiAWjjuHdaemjq/Spx7WmU12ytBYVj8U="
   },
-  "org/graalvm/buildtools#native-gradle-plugin/1.1.14": {
-   "jar": "sha256-UU81p2yOq+LA7GZoNR+QNgYn9kJYyoKkc/4zCzagQW0=",
-   "module": "sha256-/d1eJP7GYLqbrlD2x8VGb9QABrzWnuM8ON3nGsS+AlY=",
-   "pom": "sha256-pTjnmsPBRmjBed9HlzyvAnc80sL5WAm84UheZHXwXxY="
+  "org/graalvm/buildtools#native-gradle-plugin/1.1.18": {
+   "jar": "sha256-F2rV+VO3iBYjtAvTkKXW3EVKzsKt2InxYLXnhMnjQzI=",
+   "module": "sha256-2WB2YscluNOWVXlUejcz1VoPkMW0/zFUaSNh+z8h8Eg=",
+   "pom": "sha256-KgB+0WwjWB1QGwgOXlYyagoAg6LdSO6LmzNL64qfylY="
   },
-  "org/graalvm/buildtools#utils/1.1.14": {
-   "jar": "sha256-3TsYAlSpCQ/PfRqvMHQ4iWRe4FeUhG5j2nx6ob2ykqk=",
-   "module": "sha256-Gvfsl5H5ksekoJgytz7rPyAoNg+MaFqA/3cdwwEIOgw=",
-   "pom": "sha256-IFgf1ZYpKMeMBz0VQsGR9DGCPEUaWfiYklsSGdIkWxo="
+  "org/graalvm/buildtools#utils/1.1.18": {
+   "jar": "sha256-2rU7EyHO5Obe7lBTIcNuQVOJBcoenRW+xT9EqJ5riME=",
+   "module": "sha256-ddsST9mIggyY91uqNDlC/qujd3/+B8JNRuxthl3WRtw=",
+   "pom": "sha256-1VbcJ+tBLt8s0IA4110Xmc8uE9NILXmC+JbMuH6F1Jw="
   },
-  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.14": {
-   "pom": "sha256-nYnPhoXsdozTtq2Si5ANI1TTrcCLyW2Noa5Dv1FTWbw="
+  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.18": {
+   "pom": "sha256-K4OeczkxmShx9eJDhucUw4yT/WwTkyvBcSJrq0bwh1s="
   },
   "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.7.6": {
    "jar": "sha256-Jfnf6D/ujRJAisqUyLWW0uvbczFzD62BXVRwzLkqrrA=",
@@ -164,16 +164,16 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ch/qos/logback#logback-classic/1.6.5": {
-   "jar": "sha256-LoxzqtrVJehUrxrJV5OvPcdezt1TwBDqI4neRMCOcps=",
-   "pom": "sha256-q1hVz9DE7eRmvUtE/5X+8OGr3A5Ronlk9DPG4gehc04="
+  "ch/qos/logback#logback-classic/1.6.6": {
+   "jar": "sha256-UjAhfMunqdMd2h3YeOVgYDenlyKCx9P46sHvqA6UY9k=",
+   "pom": "sha256-48FKClq3bLD/69CO0ZpXZpZMUhle3hW91UCHBxQtnME="
   },
-  "ch/qos/logback#logback-core/1.6.5": {
-   "jar": "sha256-A9y/BTtAFmhJuOsKMMveQMBKRIgg6adYnEsKLsOp22M=",
-   "pom": "sha256-XV5fd9ikB6PHbhoFDnUZNrG0g5U9kPPoEcMDt88+h0Q="
+  "ch/qos/logback#logback-core/1.6.6": {
+   "jar": "sha256-VFhBXV1YqXq2cGMvmyvawtb34OEUVbRd1OZOkNEmcKs=",
+   "pom": "sha256-dBVFvxxTetT5Mo/5bN28U+mg8dqEdmVVkLoHGi8f4oQ="
   },
-  "ch/qos/logback#logback-parent/1.6.5": {
-   "pom": "sha256-oDOKgW7TEgYlF5adrQseVabswK0rVvV0kaJgptRW/BU="
+  "ch/qos/logback#logback-parent/1.6.6": {
+   "pom": "sha256-buKa2JJH3fKsKsx/IBWl//bPwk386tpHT+wCnS+UFvw="
   },
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
@@ -181,14 +181,14 @@
   "com/fasterxml/jackson#jackson-base/2.22.1": {
    "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
   },
-  "com/fasterxml/jackson#jackson-base/2.22.3": {
-   "pom": "sha256-GZH/NYhbOJ6ynCOuMYyOymZWKRUgW97qU8cipb0bO8s="
+  "com/fasterxml/jackson#jackson-base/2.22.4": {
+   "pom": "sha256-UbXMV9949QpDIQ5XcHX2g5njHd5xUEVeF50knmN1gqE="
   },
   "com/fasterxml/jackson#jackson-bom/2.22.1": {
    "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
   },
-  "com/fasterxml/jackson#jackson-bom/2.22.3": {
-   "pom": "sha256-j0mcaowBe7mHoac7kfcFwi/iTsJ3fnBVx6KpE/FLVEA="
+  "com/fasterxml/jackson#jackson-bom/2.22.4": {
+   "pom": "sha256-o8AGiKe/jhKEURN7aPkNkTeVejcnVgg9dFVaRyQdFjY="
   },
   "com/fasterxml/jackson#jackson-parent/2.22": {
    "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
@@ -198,24 +198,24 @@
    "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
    "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.22.3": {
-   "jar": "sha256-ilARJqOFslhBkV2DlQj4pm4qDbyKZwnQVe87PoUrCUw=",
-   "module": "sha256-Wb6ia6QiWSDtkhIj0agzZkf5Uj94Cq72NP+bKKxs4ic=",
-   "pom": "sha256-vHTBiyTz67/UJ0Hysps37KmyXlEub6et139pc87lC/E="
+  "com/fasterxml/jackson/core#jackson-core/2.22.4": {
+   "jar": "sha256-LTDDdc3eqWV6Hh75dUeiaUtmOzVfrLTeU6CXeCsxLRo=",
+   "module": "sha256-9IozAFtJUPkK8K7XNcKcnn5D354qTWSdt6LcLpDOlvU=",
+   "pom": "sha256-NxtoWbWMP8HAgj/mbh5tarJRupmyb33OiDu7fEOQbCE="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.22.3": {
-   "jar": "sha256-VW21Q54gYRQ0YEP2jSAEl9yWoLymKjYKgXhAkuvQ4Kk=",
-   "module": "sha256-HoaGa0IAavelXx8YCM/LuHo6KSoi85ChXTn4//uwsK0=",
-   "pom": "sha256-J6XGZXuVXQiNr1hvK+l2kiTjNhirT0RoKhs27Zj3uQQ="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.4": {
+   "jar": "sha256-1Mv4lHCH8wWGmCaAGROr3FBzWh+rIHShmT57xnypdKM=",
+   "module": "sha256-/fYppFUne4aWoOeVM9mVMb6n9fXtr2yrOGRmCLjLucM=",
+   "pom": "sha256-gYZ8PJnA4BTRM1VPLTDNrXjsWM8bVghwiCBOHl6zS6o="
   },
   "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.1": {
    "module": "sha256-rns4eVe3uijAj/o8WcxFnZJLzPeSOXAjjP18kYuWm9k=",
    "pom": "sha256-29Z6PXkQYU/4Q3ANlMuR+vc+rjMB+rfUuoO0leWvyfA="
   },
-  "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.3": {
-   "jar": "sha256-vKEJqe26mr1j/mN+n204iKPW8xTwo4HzlqnoK56xpJI=",
-   "module": "sha256-9MfeRDIoaS5D3QDsXYMGu7JvoSr/Q525qU9zrrjeKVo=",
-   "pom": "sha256-uNcgQDrlY6T3A6E3IlPEcV8E5AXawqQGrcOlOKkXNAA="
+  "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.4": {
+   "jar": "sha256-LbVnGBxhQFwCWlIJ0RU7z0lH6Hb9KiWSvHFjTTZzebM=",
+   "module": "sha256-2N9nkYjmy6n5ePbf2jaVoQgxTyEMPvLLxOxete7U288=",
+   "pom": "sha256-qpyfl0B56OLn3u8zWnjNUC7C64JoRY5oscOOqedDC/U="
   },
   "com/github/hypfvieh#dbus-java-core/5.0.0": {
    "jar": "sha256-rZddGhfTd43evWMePZ1TNylKqRW8Zf3m6Qh9kHKbu0U=",
@@ -239,35 +239,30 @@
    "jar": "sha256-TLCXwINEJ5OcAfQWndC6sgBoZzkTNBxbbbJ74adEUJg=",
    "pom": "sha256-Tyrko3hDDkXKlRxwb+fwi3mjzIs33RUelMjU72iW/vY="
   },
-  "com/github/turasa#core-network/2.15.3_unofficial_154": {
-   "jar": "sha256-tcnXbZL44/pdRKRiePDOo3IS1u561siFy2k2H/uei/I=",
-   "module": "sha256-rgqSZTaugRVMvwJx925Vj3l6BTtcJ6uGS61vrcdhXvE=",
-   "pom": "sha256-YtmrUgZxjsLXYmm8D/6dHpsQnuKZcQOq1uzRmVh5F4c="
+  "com/github/turasa#core-network/2.15.3_unofficial_157": {
+   "jar": "sha256-26vp8AyjLdbLI0ECvbynNtfReXFK07V457d77cn7s7M=",
+   "module": "sha256-sPObmwlWwBuCb2o/L5lwaKL9HtD+t3Cqhveo8SswcTM=",
+   "pom": "sha256-D0UrULwBsXYqhTJs0H6ly2j+8O/j/+syUwnGyPYdEHY="
   },
-  "com/github/turasa#models-jvm/2.15.3_unofficial_154": {
-   "jar": "sha256-vF5Z5YUT+R/sFpRbUyREyXrtdMLl4/6bL/71UF0zhJ8=",
-   "module": "sha256-fq373J2PPuDI4yYJ+Da0sUNmfinyOA/ofvEOGAmeVxg=",
-   "pom": "sha256-KlGgmHNCi3E3gAPF+Gi3H413cnuuKkVnqfWuSvdfl8M="
-  },
-  "com/github/turasa#serialization/2.15.3_unofficial_154": {
+  "com/github/turasa#serialization/2.15.3_unofficial_157": {
    "jar": "sha256-kbWnLoWYHjtpm/EXAgzU6i/nVDUtxVfL1STghEdaPdI=",
-   "module": "sha256-gpyPdnKrRBYXIAlIs+uiY7QWH6/7mQ/k7qaeg6a8OFs=",
-   "pom": "sha256-rTlliQr6EKb0dJeVC2cZr12JMTvKojpe2UWB4q4wEHg="
+   "module": "sha256-IQDSrhG+HvFYRxl9KCNA3IAIC2z+mMZThrtTvvL289M=",
+   "pom": "sha256-YeTjyutrZ8F6l77V15hHnKRt4i0eY0CsYdMxt6qJ4cQ="
   },
-  "com/github/turasa#signal-network/2.15.3_unofficial_154": {
-   "jar": "sha256-huQ4s4g1hyRFK9XR759tKHV92Qo13zfBCAnmCsjXnqs=",
-   "module": "sha256-VEyE7dtbD67/hW/ekzWeEwrRhUD7doTsNNEvs9y3Amg=",
-   "pom": "sha256-hwWB+JDciPxRPWCiRi+Mc5a0Y8ZOw4ecfnY1qGyosC4="
+  "com/github/turasa#signal-network/2.15.3_unofficial_157": {
+   "jar": "sha256-AQilt15eMUI38hZ6CMYTB9+j7oKtb2WiOQ74Llv003Q=",
+   "module": "sha256-KRk3HX4EmoRpZy2E6GnM6vgWXv+ykN9f+ii5a16DwcE=",
+   "pom": "sha256-s8OeDs5UchO6DVsSzMEV+vMUhZrVOJgIRtZHNjsQQnE="
   },
-  "com/github/turasa#signal-service-java/2.15.3_unofficial_154": {
-   "jar": "sha256-KjXfj0fPMJ8kWJfnRkiheHi/YcqBiCnsRnCz9UtNoJs=",
-   "module": "sha256-V/TQeCPy5qemQ7ZeziWf6hxVhEXQHKPkkKGWDikBfnQ=",
-   "pom": "sha256-uWiUa4oArcWKdJZn9hj/AlebgSEXiMr7bgxCxxZ12EQ="
+  "com/github/turasa#signal-service-java/2.15.3_unofficial_157": {
+   "jar": "sha256-pOTaBgTmJCDbIMksP/aDeRoOv/fuZumkKNi2/3E0ZUs=",
+   "module": "sha256-7RSKQIRLgk4V3RNtJ+cBPRHI9pYLHAH0cEdRB/M3Ing=",
+   "pom": "sha256-rQu9qv9hwQKLGQ2/oAJZ0fzN3kxwIz4YTzQjSuMnvJs="
   },
-  "com/github/turasa#util-jvm/2.15.3_unofficial_154": {
-   "jar": "sha256-qBWCunhehLXNgHGgYQVsuRmAV6oFPYeYwWpHdsbBos4=",
-   "module": "sha256-jO9pdvi031ut5nN9l73Cf5QnMp0L8rNGarhekQ2A5sU=",
-   "pom": "sha256-bPGSXdhKvLu4OBX1F/E9/6E2iERV6+VJhOnhl0qzJYM="
+  "com/github/turasa#util-jvm/2.15.3_unofficial_157": {
+   "jar": "sha256-sSdVa6D7fzTEKNg/5FjmqFldXIc8H5AYSO+ye4Xr0e0=",
+   "module": "sha256-iusQzLaUdrE+r7n5xD9WQCm3YPKCW4aeK2O0qh+naZ0=",
+   "pom": "sha256-tvsVjK2BOzWDff9tLGzVwoaZgBbQk7NYJkgeCxlaWc0="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
@@ -280,12 +275,12 @@
   "com/google/zxing#zxing-parent/3.5.4": {
    "pom": "sha256-kTPzIthhAcXEeMCOo9ZzTcN2Qjk33asaoqBqriT8hck="
   },
-  "com/googlecode/libphonenumber#libphonenumber-parent/9.0.29": {
-   "pom": "sha256-amuQI9baLP2WrZ0ugPWmkOfNDMHMYbWHMiUQyvnovRY="
+  "com/googlecode/libphonenumber#libphonenumber-parent/9.0.41": {
+   "pom": "sha256-DPVy/quE1UrytyOeGDrUWOU0W0g1xSVxGHtrRX99FC8="
   },
-  "com/googlecode/libphonenumber#libphonenumber/9.0.29": {
-   "jar": "sha256-iXojv+gJRWucprYCUCVyqEtJvllmyx/YTlzwYaQc8T8=",
-   "pom": "sha256-4qEa8ABS0pGPgasf+JwEGZFZeDfK4gwJ1eTfn0Hrzwo="
+  "com/googlecode/libphonenumber#libphonenumber/9.0.41": {
+   "jar": "sha256-ye/mc5Y2MIkw7NLT8oIXPn2Yp8B1ktvKRmwC34SU9Kg=",
+   "pom": "sha256-OJM6XTItjqYNMfELGmIdvtqz2zSW2ebkejV3bAlFxvI="
   },
   "com/squareup/okhttp3#okhttp-coroutines/5.3.2": {
    "jar": "sha256-RDcQkamlgh9YzIFJeB9figVpHcVi+j+Wd19DEOaqJ34=",
@@ -359,10 +354,10 @@
    "module": "sha256-r62Oft9NktlM2UgFTzLjR7u5iX9p7rL2aaU4vkHfjIc=",
    "pom": "sha256-Aot7flSQbazNShygcX9VJ7OO7PVwkYcvomNtOalY/yE="
   },
-  "io/micronaut#micronaut-aop/5.2.14": {
-   "jar": "sha256-8EZmKhXaAFWU7jWfRtD8cNDkDyNqNdJt/o1vJsBLr+g=",
-   "module": "sha256-iuuIhi7VZTnEvKkQmF6D35XEHmreOZsZovQSt7dvFj8=",
-   "pom": "sha256-kMl3b1PgSuUb/fscP+CxoQJ4fc1dZhmiEkl1f/x3SfU="
+  "io/micronaut#micronaut-aop/5.2.12": {
+   "jar": "sha256-iPp8ZhpiKJfigMD3hFl/aJfTTpWdWfNsNMDwncgn7gw=",
+   "module": "sha256-v1/uiLEuTBfquLVKs3l++UFrySzN4CTZ3XGFAAZ494w=",
+   "pom": "sha256-V1lU3TVvocaAPB22KEKTG3162nb0EzzvN6qBPFHJV/I="
   },
   "io/micronaut#micronaut-context-propagation/5.2.12": {
    "jar": "sha256-3YkNW7Wa7TDkxABodSgrZ9FMOEAaKcxJkUNGHFHpaSM=",
@@ -382,50 +377,36 @@
    "module": "sha256-BbkNHQFTskF2NhqWl6P7akLPHor+4hyjD4bV3b54/1I=",
    "pom": "sha256-7Zx3xUDebwh2GAD2hY2tE9ZWPKAJ1xJoTM/bzkz9UI0="
   },
-  "io/micronaut#micronaut-core-processor/5.2.14": {
-   "jar": "sha256-au8tS1yLSsojFIxLbihxIsGCMcWTAjA0KWgqiTKwTdA=",
-   "module": "sha256-+RTTL/Fp56kV1cXj1xz1WrdRnVsJGRCmCb7oK+3vTNE=",
-   "pom": "sha256-t4D4M2F8RlgCRumvAsxHZL9i77AHlsE0TNd947JzHqw="
+  "io/micronaut#micronaut-core-processor/5.2.12": {
+   "jar": "sha256-4KneFwdcZCI4L84lUGZuPTu31+ehQ4fLTy+JvKX95vg=",
+   "module": "sha256-2qK+rZTfHnhPBlz8hhcLYoeBf2zW5QmHyQVGiy4rwdc=",
+   "pom": "sha256-U8OX4n1Dha06bvfuK/tv+tJRcd6frQMCzbdZpH6lIsQ="
   },
   "io/micronaut#micronaut-core-reactive/5.2.12": {
+   "jar": "sha256-Uq9c6D90zpu5f9wfUYM7F6r1K4MwloOl8CaNW9ikRx4=",
    "module": "sha256-vHNngyTxImFRAsGKSStZ7iXfccaU+NeCeNsG/IK17oE=",
    "pom": "sha256-gsiqqGBIfDIsyU/3HIerL6qq8Sgc5KJJA+EjitLjGq4="
   },
-  "io/micronaut#micronaut-core-reactive/5.2.14": {
-   "jar": "sha256-ZxhjsCjF2lFlIYi41YCfivjV8XQ+mF9VS+qtF3cf6i4=",
-   "module": "sha256-vGaDZ7YCvck6N5dwr1ABeRwO2HjVe/znVfkXNUyDDY4=",
-   "pom": "sha256-JiIIuwPDKDY9KVM7NYuurXC/wVSJ2+1VmqjRTMO9zbw="
-  },
   "io/micronaut#micronaut-core/5.2.12": {
    "jar": "sha256-36hpRDAxSrl3tsfhvAA8dyK7TMaqjBTL+Quss3voLSw=",
    "module": "sha256-1QpwRE9RGO9PYNPxXMD3JXe8tBMhck2D7oFzvhcIhb4=",
    "pom": "sha256-kyOiywWbcjHd8Bp9v1xH3i4bnGMSxj68CIf8W1b7Kd0="
   },
-  "io/micronaut#micronaut-core/5.2.14": {
-   "jar": "sha256-+lq9wQNGbHiADaMW/vU+h21K6Wmm0MR86Zpmh0w0LV8=",
-   "module": "sha256-Vogp24+vvXd8MNHpDhbBPtl13SmqvWJ8NklNDW8U1jU=",
-   "pom": "sha256-DZQlsyn252/fyOxTo5bd0Dtwgqa7iCETcDbHDMcDqzk="
-  },
   "io/micronaut#micronaut-http/5.2.12": {
    "jar": "sha256-lhoNMtPNH6yoLlxN+l6bAnpQ3lLu9ypXZI3GZ1OVctA=",
    "module": "sha256-KdxZFh0iT8A3Veu4Gsg7/lyTYhFK8RGJf0nYbWJUYlE=",
    "pom": "sha256-o0o/5vaGJegPzstT9iSBdKJqKtfUSjhVvII8Bgefjao="
   },
-  "io/micronaut#micronaut-inject-java/5.2.14": {
-   "jar": "sha256-GGNNXON39/Cu4OfNUPa0DsxANepc+lc9cLwtDBn0rno=",
-   "module": "sha256-ZmH9r/YOo8n0MU1nWIlRFGZ4k4pzE4z5Rnxv2UbL12g=",
-   "pom": "sha256-CS3gqPnyPkKgII97Z/Dhxo+nKD35ryjaCtrrNhhyuGA="
+  "io/micronaut#micronaut-inject-java/5.2.12": {
+   "jar": "sha256-/NJoHW7DWhM+9xM9l/weoWCPkklbiH8qW58vfLMynkQ=",
+   "module": "sha256-9Cuo3i1JIVa/0AFOOVpe3Sbnjf7ewEcFHEtGzAeDKXo=",
+   "pom": "sha256-mASCjYSZhQ7k4h5Pqr3M8lY1kdGVnCG5EcX0n+hA85o="
   },
   "io/micronaut#micronaut-inject/5.2.12": {
    "jar": "sha256-/ICr+GibZ/vKHfrbESdB/5ct8Yx8G7zyQjEHjO186Xg=",
    "module": "sha256-13909iuWcNs5oYjrOcbdSdse003p6ZoFg3D9m8hgYZ8=",
    "pom": "sha256-EudqacAu6xyNNa13FmvrrEbXWrF7f+yrPsuNkU/m494="
   },
-  "io/micronaut#micronaut-inject/5.2.14": {
-   "jar": "sha256-j5XhrkyMkBXpIO+Od97XCQGbfggWr8n6a8P7Mqz18Jk=",
-   "module": "sha256-FzBYQ0KCW1lhN+mgISGNGfa2ARAG/r5wCprglIt/Myg=",
-   "pom": "sha256-fy+cP1Zewm46KUZMBWdbsda42WOaQWtjIJFVAvO5xrM="
-  },
   "io/micronaut/jsonschema#micronaut-json-schema-annotations/2.3.1": {
    "jar": "sha256-910XKHbzWgwXHwtSNDT2bbcXCBv7iweY9seAla9WYIU=",
    "module": "sha256-Z8A0tap9Wyfjq2y7x9BiNqJYMXPKGssGr3kpkbwp+1Y=",
@@ -487,6 +468,10 @@
    "jar": "sha256-99yYBi/M8UEmq7dRtk+rEsMSVm6MvchINZi//OqTr3w=",
    "pom": "sha256-5/1yMuljB6V1sklMk2fWjPQ+yYJEqs48zCPhdz/6b9o="
   },
+  "javax/inject#javax.inject/1": {
+   "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
+   "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
+  },
   "net/sourceforge/argparse4j#argparse4j-root/0.9.0": {
    "pom": "sha256-DI3Upx1v56PEi8TZZZSOEiYNIe1ld+6lnINZ7UTQqq0="
   },
@@ -522,10 +507,10 @@
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
-  "org/graalvm/buildtools#junit-platform-native/1.1.14": {
+  "org/graalvm/buildtools#junit-platform-native/1.1.18": {
    "jar": "sha256-yVE40BS7nCXHCRPwmC1dKfwIgcln7upCKFwx1kd01lc=",
-   "module": "sha256-Z2fXicUeof4u1FEzRxADZmGivThu7D/5sjcbDJ8Zwbo=",
-   "pom": "sha256-IddoCNSlUIcxlKY+IJcUOOaJkJ4i8ILIaOCfch60+dA="
+   "module": "sha256-UWBLsppdBzqEUvKS3YcVmm0/wNSrN+UeJUH0AgvagIU=",
+   "pom": "sha256-dhHgSAogMWQ6OafDK/KGuJvqLvVCaou2waJz1XIpx7o="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
@@ -843,9 +828,9 @@
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
   },
-  "org/xerial#sqlite-jdbc/3.53.4.0": {
-   "jar": "sha256-vLH1Hjb5QIZ+gzQvnvv1lorESmvvTTl7tK97F7Rc0vs=",
-   "pom": "sha256-/1iFVroGqmilaAYvLLnSQ93h9jHq/SAQz+8jyrBqerk="
+  "org/xerial#sqlite-jdbc/3.54.1.0": {
+   "jar": "sha256-+NzkIKYBYnhJf08FYPZWArnbhY3hQbVBz5GkZE6+Rjk=",
+   "pom": "sha256-fGlmsiWu3wEQsRpozL5dBTpFB05PRaouk6SJAeMdZ34="
   },
   "tools/jackson#jackson-base/3.2.3": {
    "pom": "sha256-j3znOrVg+1LFRcRIdq5gLxjrq9GCF6snRvF/Zay22ik="
diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
index 7fc6067ca31e..51fb3bc9eea4 100644
--- a/pkgs/by-name/si/signal-cli/libsignal-jni.nix
+++ b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-jni";
-  version = "0.103.0";
+  version = "0.106.1";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0I0xo8nKs53b69vARtbb/7VRJFXrJqwsfZl9P+1N9LM=";
+    hash = "sha256-oNpdzlRf8T+wheiZLM3kfxeC7YGlg5mxOlON3S9E4CY=";
   };
 
-  cargoHash = "sha256-LvRGjukdpkHFBXLqlnDTi0+pVOVgg3bpFDLVFjzRGlE=";
+  cargoHash = "sha256-bKUfnHyhmX9ee/Bgwos+GOSy0ra7KsdKsIyUUAz7PAw=";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index 812448b4fa7f..207292e19db2 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "signal-cli";
-  version = "0.14.9";
+  version = "0.14.10";
 
   src = fetchFromGitHub {
     owner = "AsamK";
     repo = "signal-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8asdvlExwF4oGzwUmbqyL165FG7/irZOmINOnesQybc=";
+    hash = "sha256-Lv/rbpfPEDPY3MtVawM/gTIraoj7iO3pUWLixuEH/0Q=";
   };
 
   nativeBuildInputs = [
