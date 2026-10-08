From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: 0.14.8 -> 0.14.9
Date: Thu, 08 Oct 2026 19:49:44 +0000
Message-ID: <571846.patch.682771091ec3@nixpkgs.nixlore.dev>
In-Reply-To: <571846@nixpkgs.nixlore.dev>
References: <571846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571846/commits/682771091ec3ad103f641bab68e053d058cb9dac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-cli/deps.json         | 389 +++++++++----------
 pkgs/by-name/si/signal-cli/libsignal-jni.nix |   6 +-
 pkgs/by-name/si/signal-cli/package.nix       |   4 +-
 3 files changed, 195 insertions(+), 204 deletions(-)

diff --git a/pkgs/by-name/si/signal-cli/deps.json b/pkgs/by-name/si/signal-cli/deps.json
index 79ce1172a019..87fd70d7fb5c 100644
--- a/pkgs/by-name/si/signal-cli/deps.json
+++ b/pkgs/by-name/si/signal-cli/deps.json
@@ -2,10 +2,10 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://build-artifacts.signal.org": {
-  "libraries/maven/org/signal#libsignal-client/0.102.1": {
-   "jar": "sha256-BFSCFVg3kkyh+0JfMb0L7pRQw0QnZE29m1rbuMrtQUc=",
-   "module": "sha256-m9WH/jcLLo0eyLQfT9b4GLz0ApSVt1G9o+qMtVIB5JA=",
-   "pom": "sha256-jEQr5kW9rhEz8ccnhOrtBW8mECmKgGSzw2pkeUmEyzg="
+  "libraries/maven/org/signal#libsignal-client/0.103.0": {
+   "jar": "sha256-+GCCBd4mmruI2P/tTAHPS8F7caVPBHA/q7Vm0WCnnes=",
+   "module": "sha256-dxo74wLj3V9uG93KL9M4igG68i5BqK4U3mOqhifZWAk=",
+   "pom": "sha256-Bl66iO7GFVLxKPoVwxtshniGY+tmzPubA2VNxgFLyKw="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -27,23 +27,23 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.12": {
+  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.14": {
    "jar": "sha256-aCpHXQmzrBFSZysvcGyI9UtgSPbIijOmll973yTagEo=",
-   "module": "sha256-Y8TOXCDCB+Fb+Z9bO0WPQ9LqR4HJqLcX+uZfexTXoKo=",
-   "pom": "sha256-wDCCgPIuSxnfUOHg9YIfhLugoV2soPIbpIUM/8vQFFE="
+   "module": "sha256-021TUaJMfAhrcJsfhtTzakIPVHb8siRqrPacB8pPbFI=",
+   "pom": "sha256-ZnAtqFEuQhBR5mXSo3K2o+d5MsORAt4ardAiBR8OR6g="
   },
-  "org/graalvm/buildtools#native-gradle-plugin/1.1.12": {
-   "jar": "sha256-T9tDEKF1ubCPEj/zlzVFLkikTNLs0Tj4yt/wjBagOSE=",
-   "module": "sha256-TabguvAGbkaUD1sJpt/R1Y2SkL4K2VU0Jxk8v7Rem+8=",
-   "pom": "sha256-EqxzdBSzkQGpc/WmKeO+iCmJWkH8kJKQeLYKwkrqZCI="
+  "org/graalvm/buildtools#native-gradle-plugin/1.1.14": {
+   "jar": "sha256-UU81p2yOq+LA7GZoNR+QNgYn9kJYyoKkc/4zCzagQW0=",
+   "module": "sha256-/d1eJP7GYLqbrlD2x8VGb9QABrzWnuM8ON3nGsS+AlY=",
+   "pom": "sha256-pTjnmsPBRmjBed9HlzyvAnc80sL5WAm84UheZHXwXxY="
   },
-  "org/graalvm/buildtools#utils/1.1.12": {
-   "jar": "sha256-3peZ2sK6c3e3Iy+BM8HxSEfSQmer8p2WpIujjKPGfEM=",
-   "module": "sha256-13obicfUwns5ceyPjYraBY0Bfm8BOBj1dfTjTlkv3E8=",
-   "pom": "sha256-dvQ4fCLGJ5orrjSdCQsxGDtbo/TINnLzFvPfVrDxtRY="
+  "org/graalvm/buildtools#utils/1.1.14": {
+   "jar": "sha256-3TsYAlSpCQ/PfRqvMHQ4iWRe4FeUhG5j2nx6ob2ykqk=",
+   "module": "sha256-Gvfsl5H5ksekoJgytz7rPyAoNg+MaFqA/3cdwwEIOgw=",
+   "pom": "sha256-IFgf1ZYpKMeMBz0VQsGR9DGCPEUaWfiYklsSGdIkWxo="
   },
-  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.12": {
-   "pom": "sha256-BKoljgt2JdV4VHwIOd8+vBAg38uUHx/liY5x32CE8mk="
+  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.14": {
+   "pom": "sha256-nYnPhoXsdozTtq2Si5ANI1TTrcCLyW2Noa5Dv1FTWbw="
   },
   "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.7.6": {
    "jar": "sha256-Jfnf6D/ujRJAisqUyLWW0uvbczFzD62BXVRwzLkqrrA=",
@@ -164,19 +164,16 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ch/qos/logback#logback-classic/1.6.3": {
-   "jar": "sha256-vuvt6NsGX+G3KQnsxmu0ms2mGJAWNdhsJfzhSlkV434=",
-   "pom": "sha256-cDOrt4SsvFzBXo3X4vYAQbNYeHJFZkotLxiUgp0hCBs="
+  "ch/qos/logback#logback-classic/1.6.5": {
+   "jar": "sha256-LoxzqtrVJehUrxrJV5OvPcdezt1TwBDqI4neRMCOcps=",
+   "pom": "sha256-q1hVz9DE7eRmvUtE/5X+8OGr3A5Ronlk9DPG4gehc04="
   },
-  "ch/qos/logback#logback-core/1.6.3": {
-   "jar": "sha256-ppZ6KMiwht7nWmlNL2+4gwxxFTU5hm19ivBlybbfkeA=",
-   "pom": "sha256-728buuLq1LJVgwwIOi27MyJLCqtQ3BFIx+TnEInPhgs="
+  "ch/qos/logback#logback-core/1.6.5": {
+   "jar": "sha256-A9y/BTtAFmhJuOsKMMveQMBKRIgg6adYnEsKLsOp22M=",
+   "pom": "sha256-XV5fd9ikB6PHbhoFDnUZNrG0g5U9kPPoEcMDt88+h0Q="
   },
-  "ch/qos/logback#logback-parent/1.6.3": {
-   "pom": "sha256-3t3tUkV5VVL8LYEFM/M6+NAmK6/LCGV5esWLkdprVK0="
-  },
-  "com/fasterxml#oss-parent/75": {
-   "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
+  "ch/qos/logback#logback-parent/1.6.5": {
+   "pom": "sha256-oDOKgW7TEgYlF5adrQseVabswK0rVvV0kaJgptRW/BU="
   },
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
@@ -184,49 +181,41 @@
   "com/fasterxml/jackson#jackson-base/2.22.1": {
    "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
   },
-  "com/fasterxml/jackson#jackson-base/2.22.2": {
-   "pom": "sha256-qMgpgr3NZOW3zIV1oEWeq1PVNagwnWlmJ0yTU241QjQ="
+  "com/fasterxml/jackson#jackson-base/2.22.3": {
+   "pom": "sha256-GZH/NYhbOJ6ynCOuMYyOymZWKRUgW97qU8cipb0bO8s="
   },
   "com/fasterxml/jackson#jackson-bom/2.22.1": {
    "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
   },
-  "com/fasterxml/jackson#jackson-bom/2.22.2": {
-   "pom": "sha256-qTrVuEYvjVkgsShkepufI2NCtP1OcSh9qfcYf9hkLwI="
-  },
-  "com/fasterxml/jackson#jackson-parent/2.21": {
-   "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
+  "com/fasterxml/jackson#jackson-bom/2.22.3": {
+   "pom": "sha256-j0mcaowBe7mHoac7kfcFwi/iTsJ3fnBVx6KpE/FLVEA="
   },
   "com/fasterxml/jackson#jackson-parent/2.22": {
    "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
-   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
-   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
-   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
-  },
   "com/fasterxml/jackson/core#jackson-annotations/2.22": {
    "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
    "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
    "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.22.2": {
-   "jar": "sha256-/xZ6Yxe+FYlXBsJmaPRbiY7+QKuHgJcGWCEP4Tk9UqY=",
-   "module": "sha256-iH14W/9vlkxVSzOb8PDaAI4GGM0grePD5Wxo7SxnTp0=",
-   "pom": "sha256-0oKc/vTDDSAOBNf2UAm0sRKkY4Kq30U0ow3X+QyxZOU="
+  "com/fasterxml/jackson/core#jackson-core/2.22.3": {
+   "jar": "sha256-ilARJqOFslhBkV2DlQj4pm4qDbyKZwnQVe87PoUrCUw=",
+   "module": "sha256-Wb6ia6QiWSDtkhIj0agzZkf5Uj94Cq72NP+bKKxs4ic=",
+   "pom": "sha256-vHTBiyTz67/UJ0Hysps37KmyXlEub6et139pc87lC/E="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.22.2": {
-   "jar": "sha256-0NoUwSsWtdVHGaoXLYO1Qv9Kvriw+320dv3ozuznYMo=",
-   "module": "sha256-oewlrdzD9dWqro9wK9cpJqtXUxcOiksdnJAkzpAkAKI=",
-   "pom": "sha256-qQOqxCIXJXgzQcjH0wzO5DwbWvZ/8BMl0sW8iG0AlB8="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.3": {
+   "jar": "sha256-VW21Q54gYRQ0YEP2jSAEl9yWoLymKjYKgXhAkuvQ4Kk=",
+   "module": "sha256-HoaGa0IAavelXx8YCM/LuHo6KSoi85ChXTn4//uwsK0=",
+   "pom": "sha256-J6XGZXuVXQiNr1hvK+l2kiTjNhirT0RoKhs27Zj3uQQ="
   },
   "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.1": {
    "module": "sha256-rns4eVe3uijAj/o8WcxFnZJLzPeSOXAjjP18kYuWm9k=",
    "pom": "sha256-29Z6PXkQYU/4Q3ANlMuR+vc+rjMB+rfUuoO0leWvyfA="
   },
-  "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.2": {
-   "jar": "sha256-F06RfqZMBVnfgk6SMXeCqS66cnjeSI1KEd8LhZd5GHQ=",
-   "module": "sha256-StxbmdUNGBBFMWQ2LAKvfFjG21vvNEpqmsz23h3WG/M=",
-   "pom": "sha256-RD/gkZIo1P2r/7c7DfiyzGI2xdJArvR6AyaXGgKNQCA="
+  "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.3": {
+   "jar": "sha256-vKEJqe26mr1j/mN+n204iKPW8xTwo4HzlqnoK56xpJI=",
+   "module": "sha256-9MfeRDIoaS5D3QDsXYMGu7JvoSr/Q525qU9zrrjeKVo=",
+   "pom": "sha256-uNcgQDrlY6T3A6E3IlPEcV8E5AXawqQGrcOlOKkXNAA="
   },
   "com/github/hypfvieh#dbus-java-core/5.0.0": {
    "jar": "sha256-rZddGhfTd43evWMePZ1TNylKqRW8Zf3m6Qh9kHKbu0U=",
@@ -250,35 +239,35 @@
    "jar": "sha256-TLCXwINEJ5OcAfQWndC6sgBoZzkTNBxbbbJ74adEUJg=",
    "pom": "sha256-Tyrko3hDDkXKlRxwb+fwi3mjzIs33RUelMjU72iW/vY="
   },
-  "com/github/turasa#core-network/2.15.3_unofficial_153": {
-   "jar": "sha256-p+OIiK/+7U7p0YpZji7JycU7Og+RJrHcluMCQ39922g=",
-   "module": "sha256-T7sZ5vpO7hjsVNbOaVCmO5oeZZI5ouaUO8HSWcHi6jg=",
-   "pom": "sha256-m8t/HFetYfVs6k5R4DBsmQGVO54C9bQwBz3KqeM+C44="
+  "com/github/turasa#core-network/2.15.3_unofficial_154": {
+   "jar": "sha256-tcnXbZL44/pdRKRiePDOo3IS1u561siFy2k2H/uei/I=",
+   "module": "sha256-rgqSZTaugRVMvwJx925Vj3l6BTtcJ6uGS61vrcdhXvE=",
+   "pom": "sha256-YtmrUgZxjsLXYmm8D/6dHpsQnuKZcQOq1uzRmVh5F4c="
   },
-  "com/github/turasa#models-jvm/2.15.3_unofficial_153": {
-   "jar": "sha256-yV3+jIv1k0OgOZC6aaNpyyCHky+9SjkFCkOzNyd59Sk=",
-   "module": "sha256-nFV7hp4qzdMMUz0+LtmBfqLvnaKT2oTdWES/lcQeQCc=",
-   "pom": "sha256-Y0BRqIu2/8DAZH0A5Ngb/zs6N92PdCi31VKvLRBtPoo="
+  "com/github/turasa#models-jvm/2.15.3_unofficial_154": {
+   "jar": "sha256-vF5Z5YUT+R/sFpRbUyREyXrtdMLl4/6bL/71UF0zhJ8=",
+   "module": "sha256-fq373J2PPuDI4yYJ+Da0sUNmfinyOA/ofvEOGAmeVxg=",
+   "pom": "sha256-KlGgmHNCi3E3gAPF+Gi3H413cnuuKkVnqfWuSvdfl8M="
   },
-  "com/github/turasa#serialization/2.15.3_unofficial_153": {
-   "jar": "sha256-ba2raorU1th0TuggSQlUpX8hs3VPFVor/xS6+o+RGfM=",
-   "module": "sha256-lqYUk3N29MmeuDG3K0hPU6kTe4ompxDPVqmEqFzUq1g=",
-   "pom": "sha256-80ACeC1wjFjf7LhSH734ahATdZaWr2P16Vd5AiUo6uI="
+  "com/github/turasa#serialization/2.15.3_unofficial_154": {
+   "jar": "sha256-kbWnLoWYHjtpm/EXAgzU6i/nVDUtxVfL1STghEdaPdI=",
+   "module": "sha256-gpyPdnKrRBYXIAlIs+uiY7QWH6/7mQ/k7qaeg6a8OFs=",
+   "pom": "sha256-rTlliQr6EKb0dJeVC2cZr12JMTvKojpe2UWB4q4wEHg="
   },
-  "com/github/turasa#signal-network/2.15.3_unofficial_153": {
-   "jar": "sha256-kDVgsRUvzKpGVexImRWs/MLVWnEwVOXV1TH7ats3CHE=",
-   "module": "sha256-6Rmj0rLv3bDXZPyQSs0yXgjyq4XV4abQpujoB91ZmsA=",
-   "pom": "sha256-Hur2Vtpv5ma3u+3v+AosjfqFg3WD9YVOkOCKjx9+dNw="
+  "com/github/turasa#signal-network/2.15.3_unofficial_154": {
+   "jar": "sha256-huQ4s4g1hyRFK9XR759tKHV92Qo13zfBCAnmCsjXnqs=",
+   "module": "sha256-VEyE7dtbD67/hW/ekzWeEwrRhUD7doTsNNEvs9y3Amg=",
+   "pom": "sha256-hwWB+JDciPxRPWCiRi+Mc5a0Y8ZOw4ecfnY1qGyosC4="
   },
-  "com/github/turasa#signal-service-java/2.15.3_unofficial_153": {
-   "jar": "sha256-XU7NGH7UvJfUEHgW9ZGu0431ixgDz2IanveE2fXPClw=",
-   "module": "sha256-cU6RsGWdYhfBsFcFiTBpd+NfBgxU23BjCDfhO5CARKg=",
-   "pom": "sha256-x8P0fDepuNjsDXyZhTT0oashY6dWbXCVFI9fsIWuceg="
+  "com/github/turasa#signal-service-java/2.15.3_unofficial_154": {
+   "jar": "sha256-KjXfj0fPMJ8kWJfnRkiheHi/YcqBiCnsRnCz9UtNoJs=",
+   "module": "sha256-V/TQeCPy5qemQ7ZeziWf6hxVhEXQHKPkkKGWDikBfnQ=",
+   "pom": "sha256-uWiUa4oArcWKdJZn9hj/AlebgSEXiMr7bgxCxxZ12EQ="
   },
-  "com/github/turasa#util-jvm/2.15.3_unofficial_153": {
-   "jar": "sha256-SG43Vev6ITrsh2sNklIyraeg/PxhiSK4Fjb3CeP+dWY=",
-   "module": "sha256-xfGT1JAPWKG4woATinYg2Sit2F8g6FgAZCETjX1a91o=",
-   "pom": "sha256-ggXz1ruPfGWqptwonpGf4EyUvxXuwUEEtZos8GvUL9Y="
+  "com/github/turasa#util-jvm/2.15.3_unofficial_154": {
+   "jar": "sha256-qBWCunhehLXNgHGgYQVsuRmAV6oFPYeYwWpHdsbBos4=",
+   "module": "sha256-jO9pdvi031ut5nN9l73Cf5QnMp0L8rNGarhekQ2A5sU=",
+   "pom": "sha256-bPGSXdhKvLu4OBX1F/E9/6E2iERV6+VJhOnhl0qzJYM="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
@@ -370,92 +359,96 @@
    "module": "sha256-r62Oft9NktlM2UgFTzLjR7u5iX9p7rL2aaU4vkHfjIc=",
    "pom": "sha256-Aot7flSQbazNShygcX9VJ7OO7PVwkYcvomNtOalY/yE="
   },
-  "io/micronaut#micronaut-aop/5.2.0": {
-   "jar": "sha256-Gv2T/VzU7nc9x8n/rN+gRiifyYQ7aIlVYPzllY6AYMM=",
-   "module": "sha256-NmGCjPlt97pTzzC5dtaHlTL30Ra/k7jmPsp94fy6TN4=",
-   "pom": "sha256-JzO+JYd6/EIUygC2xjPliwPCTG3rgHNngH5QiVLCMZo="
+  "io/micronaut#micronaut-aop/5.2.14": {
+   "jar": "sha256-8EZmKhXaAFWU7jWfRtD8cNDkDyNqNdJt/o1vJsBLr+g=",
+   "module": "sha256-iuuIhi7VZTnEvKkQmF6D35XEHmreOZsZovQSt7dvFj8=",
+   "pom": "sha256-kMl3b1PgSuUb/fscP+CxoQJ4fc1dZhmiEkl1f/x3SfU="
   },
-  "io/micronaut#micronaut-context-propagation/5.1.11": {
-   "jar": "sha256-keEp3XnstsBqnH9d4Vz9vIltfKLmf5j2VZDqh8ygZ0U=",
-   "module": "sha256-DYGnSllk41j/9eD50KGcBd2mJpFBotgGELJem79c4xQ=",
-   "pom": "sha256-jLF5tPlIRMIGSNGlrBfC9rTSs2MS7mMC4jiXhRkM7kY="
+  "io/micronaut#micronaut-context-propagation/5.2.12": {
+   "jar": "sha256-3YkNW7Wa7TDkxABodSgrZ9FMOEAaKcxJkUNGHFHpaSM=",
+   "module": "sha256-AwHNP8BgOKRePpW0kBB8tD03iRLk6VRTmhzUjPwQ5IY=",
+   "pom": "sha256-pzkjOfyLivRQ0ZqUYTLYMMJ44WecncB7Rtj7bt+DzgU="
   },
-  "io/micronaut#micronaut-context/5.1.11": {
-   "jar": "sha256-buMbutTA3HYiTqC1cPibLKMawzxRlcjnAGBCpCzXn30=",
-   "module": "sha256-TVUvvlEE2WEZQYkC5WdeGw2XXjieCAyJDNLILKMfhJY=",
-   "pom": "sha256-kggKwkkal09fbVjrZYhWUfyisSNH3s4GKB7S4A/mY04="
+  "io/micronaut#micronaut-context/5.2.12": {
+   "jar": "sha256-ujNkHVcTjF1/Dj1RbPH8oSWnWPLyW9ZcN9WLoba67go=",
+   "module": "sha256-0eI2ip/+GQBmdkn88sop8aisehHp+BpKiBqeQwi82hk=",
+   "pom": "sha256-vAwNttEEj7i4okNhS9DXBkEAxlD8nqFiv+oY/McyIUs="
   },
   "io/micronaut#micronaut-core-bom/5.1.1": {
    "module": "sha256-ZMk29cfu9C99aAlOMM5DHn/OIJH0wUikOXrlF1xeVSk=",
    "pom": "sha256-tGFcYeICIzZi6wsDZyVnboTJ0mNy1msgMO+dPHANhOA="
   },
-  "io/micronaut#micronaut-core-bom/5.1.11": {
-   "module": "sha256-jQlp13M02Eb2l6PUXK3FC1hl5ss+O2RpmlH4xkPwUFs=",
-   "pom": "sha256-gV99zPo1EJy96NmWgLQ+fEHiDQL6uqHUU7jjEpJ3h2U="
-  },
-  "io/micronaut#micronaut-core-processor/5.2.0": {
-   "jar": "sha256-Emw4ACT7oKP8yh3bkVYGPlR3CmlNx+IXULNMXLdmhrI=",
-   "module": "sha256-PzIaKGp/euevv4gFiI7OjnCR1+dMeCcOuQrR9ZAcUVE=",
-   "pom": "sha256-8oLWuCQ5kH2yN7Sqlpx0s/LtAGKhh3P08HKstiz/P7g="
-  },
-  "io/micronaut#micronaut-core-reactive/5.1.11": {
-   "module": "sha256-nSWE6t6e7/S3kyhplzbogEvu2+vBgrzKuV2kRvj+pMQ=",
-   "pom": "sha256-9YG2E5FTcdSjYNxH09FIjknN/yrcpK74gxwyp8l669E="
-  },
-  "io/micronaut#micronaut-core-reactive/5.2.0": {
-   "jar": "sha256-Wk2W7+S8Yy2+8LhXkcrDpAQmAb5sC1JOS+r+488/EYI=",
-   "module": "sha256-YszVKmrAwK73Ea6cDsw0oQzK0X9X8K5omFfILnnQaFc=",
-   "pom": "sha256-ZJPlfPrNhcRWjz1bs2IM6Yk9C2N4BkZhcU907G39zqE="
-  },
-  "io/micronaut#micronaut-core/5.1.11": {
-   "jar": "sha256-nv22Jcd5AyblSFAvvHrzTkcFnkd1ROpmR9x/6AvzAs4=",
-   "module": "sha256-RkBdzPzEiBcM0S+TuCCMXARkCRycBSgyc+hayYRAllE=",
-   "pom": "sha256-RSrpiHd0fXSmSnj1mu/GoXq0yRKqDRueiP/iuzqd7oo="
-  },
-  "io/micronaut#micronaut-core/5.2.0": {
-   "jar": "sha256-DTau5nMdEWUDB7sh7hVh1iZT0AHvGH2oDFpxZ74Klko=",
-   "module": "sha256-V6VIDQdrZ2q7coDl0Lxr3W2dj4d/P2rrbheDNhoL9kU=",
-   "pom": "sha256-EwNlAhT1Z9gEO/3MZeMulmLf2wEILERGVuPfxcGm2xE="
-  },
-  "io/micronaut#micronaut-http/5.1.11": {
-   "jar": "sha256-m++NTMyOXMe/BwzEnG9CNoIoftvKuPQAK0Vg6VrwFRI=",
-   "module": "sha256-7b+4eyEqI2l1ITrMwRc9gAdOqdtOqsu+8Vs1PZlDZSA=",
-   "pom": "sha256-hln5W8owXr6s4rRgvzRTQrmoex9htDti8ylDXqRyjcQ="
-  },
-  "io/micronaut#micronaut-inject-java/5.2.0": {
-   "jar": "sha256-ooRlrd0Yk1/1p9+VbRbPuEcP73yQnivj7CPGqIRQ5vo=",
-   "module": "sha256-VjTrTJe7VI+8pSmhMhf227ERLSEiuAPM2MsSwBfh9dc=",
-   "pom": "sha256-Kur7zt7HsR6N8TahZZLC7wTxKqaP/NOpKIegkkNasXY="
-  },
-  "io/micronaut#micronaut-inject/5.1.11": {
-   "jar": "sha256-Xi7KAxSo464LfACsSoXyhRWk84hSZ3Zxpa+zp9xStJM=",
-   "module": "sha256-41PW22Zlljv1R0T8Y3vnUcgWypfE/uS2LkhE1iAof4E=",
-   "pom": "sha256-e8wj0j6x+0r+zH5KkVJMeOWNBgEzSrCGqc0y+dBP5Co="
-  },
-  "io/micronaut#micronaut-inject/5.2.0": {
-   "jar": "sha256-TY8z1zdtPdyZ/X+WkUYm6Wn12NW7L5bNpAzEsmZECGM=",
-   "module": "sha256-NmRv6iHRK73xCB0V5Rj+hXlBAWAZU9UV5TpZHi3xn0I=",
-   "pom": "sha256-SxBMbaFkQS6gWRVMK3VGA2+CLMElMRBFE/S8JDBZ64U="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-annotations/2.2.0": {
-   "jar": "sha256-Z5m6Xgm/LGEPO9XTE/HroR7/CgktucYVYCDjAfv8tT8=",
-   "module": "sha256-qeZqtOz9naeO3LGNJm4W/1q8DToalJ/P3E3S/32ZEXQ=",
-   "pom": "sha256-udsRJHXg8RT+RklSgbJjQH+MWWC1sTDKeOwCgANyysg="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-common/2.2.0": {
-   "jar": "sha256-0tIcYW3ehorDWT3hgqXwnAntRH4wGDXWaNdGJ/pbRGA=",
-   "module": "sha256-wE8IJNXHpSkMNqS/qSgfQPE9MfNzizcaxAY+YP2QkPI=",
-   "pom": "sha256-1vUZMoJe3OKhXUnmYBhsx4/yM+sSjCpgK5zGeAX5+9o="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-processor/2.2.0": {
-   "jar": "sha256-Qti488NJqgOkcVDximdE5R7CjnR/AcouAxheZ265dnk=",
-   "module": "sha256-Mk8P0PrenSprSxZJewOHwHvl7f08ZCoCeMRJg2yeKRc=",
-   "pom": "sha256-CYQkT9c0MvmR7eR60Fi9HIMxOmEpSwuwboY1Acy3Hgs="
+  "io/micronaut#micronaut-core-bom/5.2.12": {
+   "module": "sha256-BbkNHQFTskF2NhqWl6P7akLPHor+4hyjD4bV3b54/1I=",
+   "pom": "sha256-7Zx3xUDebwh2GAD2hY2tE9ZWPKAJ1xJoTM/bzkz9UI0="
+  },
+  "io/micronaut#micronaut-core-processor/5.2.14": {
+   "jar": "sha256-au8tS1yLSsojFIxLbihxIsGCMcWTAjA0KWgqiTKwTdA=",
+   "module": "sha256-+RTTL/Fp56kV1cXj1xz1WrdRnVsJGRCmCb7oK+3vTNE=",
+   "pom": "sha256-t4D4M2F8RlgCRumvAsxHZL9i77AHlsE0TNd947JzHqw="
+  },
+  "io/micronaut#micronaut-core-reactive/5.2.12": {
+   "module": "sha256-vHNngyTxImFRAsGKSStZ7iXfccaU+NeCeNsG/IK17oE=",
+   "pom": "sha256-gsiqqGBIfDIsyU/3HIerL6qq8Sgc5KJJA+EjitLjGq4="
+  },
+  "io/micronaut#micronaut-core-reactive/5.2.14": {
+   "jar": "sha256-ZxhjsCjF2lFlIYi41YCfivjV8XQ+mF9VS+qtF3cf6i4=",
+   "module": "sha256-vGaDZ7YCvck6N5dwr1ABeRwO2HjVe/znVfkXNUyDDY4=",
+   "pom": "sha256-JiIIuwPDKDY9KVM7NYuurXC/wVSJ2+1VmqjRTMO9zbw="
+  },
+  "io/micronaut#micronaut-core/5.2.12": {
+   "jar": "sha256-36hpRDAxSrl3tsfhvAA8dyK7TMaqjBTL+Quss3voLSw=",
+   "module": "sha256-1QpwRE9RGO9PYNPxXMD3JXe8tBMhck2D7oFzvhcIhb4=",
+   "pom": "sha256-kyOiywWbcjHd8Bp9v1xH3i4bnGMSxj68CIf8W1b7Kd0="
+  },
+  "io/micronaut#micronaut-core/5.2.14": {
+   "jar": "sha256-+lq9wQNGbHiADaMW/vU+h21K6Wmm0MR86Zpmh0w0LV8=",
+   "module": "sha256-Vogp24+vvXd8MNHpDhbBPtl13SmqvWJ8NklNDW8U1jU=",
+   "pom": "sha256-DZQlsyn252/fyOxTo5bd0Dtwgqa7iCETcDbHDMcDqzk="
+  },
+  "io/micronaut#micronaut-http/5.2.12": {
+   "jar": "sha256-lhoNMtPNH6yoLlxN+l6bAnpQ3lLu9ypXZI3GZ1OVctA=",
+   "module": "sha256-KdxZFh0iT8A3Veu4Gsg7/lyTYhFK8RGJf0nYbWJUYlE=",
+   "pom": "sha256-o0o/5vaGJegPzstT9iSBdKJqKtfUSjhVvII8Bgefjao="
+  },
+  "io/micronaut#micronaut-inject-java/5.2.14": {
+   "jar": "sha256-GGNNXON39/Cu4OfNUPa0DsxANepc+lc9cLwtDBn0rno=",
+   "module": "sha256-ZmH9r/YOo8n0MU1nWIlRFGZ4k4pzE4z5Rnxv2UbL12g=",
+   "pom": "sha256-CS3gqPnyPkKgII97Z/Dhxo+nKD35ryjaCtrrNhhyuGA="
+  },
+  "io/micronaut#micronaut-inject/5.2.12": {
+   "jar": "sha256-/ICr+GibZ/vKHfrbESdB/5ct8Yx8G7zyQjEHjO186Xg=",
+   "module": "sha256-13909iuWcNs5oYjrOcbdSdse003p6ZoFg3D9m8hgYZ8=",
+   "pom": "sha256-EudqacAu6xyNNa13FmvrrEbXWrF7f+yrPsuNkU/m494="
+  },
+  "io/micronaut#micronaut-inject/5.2.14": {
+   "jar": "sha256-j5XhrkyMkBXpIO+Od97XCQGbfggWr8n6a8P7Mqz18Jk=",
+   "module": "sha256-FzBYQ0KCW1lhN+mgISGNGfa2ARAG/r5wCprglIt/Myg=",
+   "pom": "sha256-fy+cP1Zewm46KUZMBWdbsda42WOaQWtjIJFVAvO5xrM="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-annotations/2.3.1": {
+   "jar": "sha256-910XKHbzWgwXHwtSNDT2bbcXCBv7iweY9seAla9WYIU=",
+   "module": "sha256-Z8A0tap9Wyfjq2y7x9BiNqJYMXPKGssGr3kpkbwp+1Y=",
+   "pom": "sha256-vfaC550PyRMM6n2ikD+/XUDVET9o9smapNErNGRT9N4="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-common/2.3.1": {
+   "jar": "sha256-JgkPF63qBRUOETP2yD7oxxtO50r7YVV0mMqdkDOTC4E=",
+   "module": "sha256-uLEZ6YjmCuwEiVvdawnd5FZU73oeNYxySdANfLhhdoM=",
+   "pom": "sha256-1TjbYUyICZ/oLAh3+oTTlB3RCgg74BpxwRCnTZQlhJg="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-processor/2.3.1": {
+   "jar": "sha256-iW4+/PI3Pv7u6z+Rsos/nRaiL6o0d1ik9bMrbyvTGQM=",
+   "module": "sha256-NBNoORZbRV7tqcQSx6WleMB1W0wQRuC1ppCdprjXMn8=",
+   "pom": "sha256-YikkqzjXpXpt3pBLX3sou9fXkEWT60wI0VWVGbRZkoM="
   },
   "io/micronaut/sourcegen#micronaut-sourcegen-bom/2.0.0": {
    "module": "sha256-rZitCciraxrk1FJSMh/wzxv5lXQlc9Yw1NPHIvJPykY=",
    "pom": "sha256-bWpd17kPjpXl8N9jq86dlxDrizJ3ysvBt9207xAxC/Q="
   },
+  "io/micronaut/sourcegen#micronaut-sourcegen-bom/2.1.0": {
+   "module": "sha256-hIewpKx4F2ictuAgHn+dtmf+UJSSYi216ilncCRMTkM=",
+   "pom": "sha256-IWlU6hCZZPFuZ1bLDfBR6Gol1UCLbgqPp67xi6smsxA="
+  },
   "io/micronaut/sourcegen#micronaut-sourcegen-bytecode-writer/2.1.0": {
    "jar": "sha256-v2kaPmv2xW/prpqz+9Op9cjaBqYCU88ZimJJ3L0Ga0o=",
    "module": "sha256-FQ5oHTrSd+oM/7PuSLIBbntuVvBkL6OJ5APj8puJcJw=",
@@ -469,13 +462,13 @@
   "io/netty#netty-bom/4.2.15.Final": {
    "pom": "sha256-58gySrJ2FALH0YkkAyDozH+IGKnRo70H2J+qYr5XAqI="
   },
-  "io/netty#netty-bom/4.2.17.Final": {
-   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
+  "io/netty#netty-bom/4.2.18.Final": {
+   "pom": "sha256-EnSGndEVWbhJAJmn5vPtlO3freKCvpFieGPKyPxwVmM="
   },
-  "io/projectreactor#reactor-core/3.7.12": {
-   "jar": "sha256-R0+Uyr5f2oh3FHUh83x5HJXva0qd1Z5Ymm3cwhsNjjk=",
-   "module": "sha256-ih9ZHRPYKCVKZ74MYP2RUM/peChuHD/gyjJtj0zt43Y=",
-   "pom": "sha256-3bsLjzNnW6WK33ko9yLVlDz245K1hKViWmNe6gHzrjI="
+  "io/projectreactor#reactor-core/3.8.7": {
+   "jar": "sha256-ml8b/FrQQWpBD/Y76qJ5zDDC2jrpsRGmeMg8mSmKFVE=",
+   "module": "sha256-7kNMYmPvtbf4+NEC6GPPnnH5t2Hzb3TVe3EH7U7diXI=",
+   "pom": "sha256-VBZFtNGWfR7j21NgmEuv6aQzj7MpXjg92jrBNYSZ47o="
   },
   "io/reactivex/rxjava3#rxjava/3.1.12": {
    "jar": "sha256-GAikM+9V3MKWVSPlEquRSl0NcnIoomg+11WdfMz0Tjc=",
@@ -505,14 +498,18 @@
    "module": "sha256-WvAjs4vXBXsmj4en1c3XQnv4qOKVwzTKn5N8AbcsOdA=",
    "pom": "sha256-rV1LU+Fh5lN6/lfclqZgjLNols+3M8qpl+m+KNWatU4="
   },
+  "org/apache/groovy#groovy-bom/5.0.8": {
+   "module": "sha256-Nlf1IHFV0WMPHE9QNG0/PgYRh1CmlLQt8QSVLvv6dyI=",
+   "pom": "sha256-gv1eOPthR/nPeYdpv5wAfNyjq4syq62qEQdh/JBngnM="
+  },
   "org/apiguardian#apiguardian-api/1.1.2": {
    "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.85.2": {
-   "jar": "sha256-mGsPuS7BDgxmtD4DbOAHfmFQz67NHbn7krVmcuFXr+U=",
-   "pom": "sha256-d0/7UU7zQtfnVDgFlE/sMuTaLEKSul19hWDwWmWnwt0="
+  "org/bouncycastle#bcprov-jdk18on/1.86": {
+   "jar": "sha256-KvGQswDLsLNeJIzPX0oGtgcgMK6z2nqY7HOr5bTLNx8=",
+   "pom": "sha256-lwtwy3WhhGObb7m6PEZaympOGl8//01lzoV0sv157zg="
   },
   "org/checkerframework#checker-qual/3.55.1": {
    "jar": "sha256-hXZYyL3L/3lJSajZki+I1j7jdRwgPHzX0h6pf550Uog=",
@@ -525,10 +522,10 @@
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
-  "org/graalvm/buildtools#junit-platform-native/1.1.12": {
+  "org/graalvm/buildtools#junit-platform-native/1.1.14": {
    "jar": "sha256-yVE40BS7nCXHCRPwmC1dKfwIgcln7upCKFwx1kd01lc=",
-   "module": "sha256-v4h4nItsx00vEmu3Uk4vZcf/po0j4fUiIYkGJuunVGw=",
-   "pom": "sha256-fbXmW1K0h7JOIWvjWTTxIHhLaQEhAKHrkHF7VEVbz/s="
+   "module": "sha256-Z2fXicUeof4u1FEzRxADZmGivThu7D/5sjcbDJ8Zwbo=",
+   "pom": "sha256-IddoCNSlUIcxlKY+IJcUOOaJkJ4i8ILIaOCfch60+dA="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
@@ -545,6 +542,9 @@
   "org/jetbrains/kotlin#kotlin-bom/2.3.21": {
    "pom": "sha256-lQcEutBMUUNlbPyh0sV08l/K2crDOQWrIqV+n997/Yg="
   },
+  "org/jetbrains/kotlin#kotlin-bom/2.4.10": {
+   "pom": "sha256-O6/jfBQqdSfxEHgjrWQ66y84kz2yBZR7n/IdXdMSjow="
+  },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.10": {
    "jar": "sha256-OVPSg+dxDJkGcuQDqH3zk9lyapvz4XIZTrtcM+Bi/LA=",
    "pom": "sha256-eCQqlED5JADq89+NIQitcG9mmlMSWEWn0x0998TeRDk="
@@ -589,10 +589,6 @@
    "jar": "sha256-ggkIOkp8TkdtmEKweDCPqWqW8Hpr2Z8F81hu4TKJqyY=",
    "pom": "sha256-TidHQGbbg/uixZB0KJunEr6MhRV83guQUCmkRcJ19bo="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/2.3.21": {
-   "jar": "sha256-M+N9nfqGx6Kas06XW19KEoe0WIeGEQUfNIVlIiDBoss=",
-   "pom": "sha256-fjwv5c80lKm0dSVYDDjDXEPW42guagsvVllU4Zpy1jk="
-  },
   "org/jetbrains/kotlin#kotlin-reflect/2.4.10": {
    "jar": "sha256-JaGu90VNRlSOyq9RAhsOUuOBQaYu11rxJNoQm3MkxOU=",
    "pom": "sha256-QljwIS9L1y4wR/farOOODeLr/z9+kj6DZDH9j1sZGJ0="
@@ -625,17 +621,17 @@
    "jar": "sha256-O9Juy20Sl4xcTgtB92yf9VH6wqXmJoQnqdKgzfilrZE=",
    "pom": "sha256-Cukeav/wZg79os8CjFvbnnoehn4Z3CyOuuiaglcUOOI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.3.21": {
-   "jar": "sha256-4iQ6usK+1uC0e+GLK3/hwbTPakMUgDU9zUnR7TXzEZk=",
-   "pom": "sha256-9C/BJB/KFDNPapkO2sek90UqHwLGl9hVo/z47eUfAV0="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.4.10": {
+   "jar": "sha256-56j+fKzzucg49rP8sm391B+ERVGjumf9P5WaDZ1cC+8=",
+   "pom": "sha256-kk1NXVO8CbyNA8JiMZ3QG3/YdtQfTP4wlvWFxC/2qkg="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.2.20": {
    "jar": "sha256-wxQXeTXY3C7ah5UHEX8l1t5W9sV+3plBaxTNYiu54J0=",
    "pom": "sha256-NditbBnaV6t00h7YHdxYSZt8GwAlEbXoUgANuwxYq64="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.3.21": {
-   "jar": "sha256-YwkZKSRr66hrX7KwIKb10G4BaTqWC1ilmVnIcTZnmRw=",
-   "pom": "sha256-0ri51knL28+yHpHLU7TaRt000i11eo+IwdFlADD4IOs="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.4.10": {
+   "jar": "sha256-CDRrf0z7pAwRORYcnzC2gZn0Jc7PO2PeZ4OAY/NKBcc=",
+   "pom": "sha256-O0/XwE1zlcr+fh4d7oSSYb/gPGjQVFlBjLNWBXUM2ic="
   },
   "org/jetbrains/kotlin#kotlin-stdlib/2.2.20": {
    "module": "sha256-yRj1IU0CGnLjdn8nVul9EDpSbgTxQj2jZj79+1hH25U=",
@@ -651,11 +647,6 @@
    "module": "sha256-9Os0T8TR46KK4WwIbsPkL1I3O0ZtQwgYL7OG45LA76M=",
    "pom": "sha256-yDwC2afi6VRzBJHDPC8dwDwnZi4ntWbsK0TS0Bhjm5g="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.3.21": {
-   "jar": "sha256-b2TqxzbblDTdaSW0pRi50dFxd2UjIMN5Fs+bo859fXo=",
-   "module": "sha256-e06ksiQrsXektKu2PD89hXMx1A01hl42/MPbZm7BAXQ=",
-   "pom": "sha256-PgtI2qFNxz+AKdjZ4V7TKUA3fK97kVUQ+I0zIZs1AYY="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.4.10": {
    "jar": "sha256-TsApO8N1FCOyA/HYSTJRxXxC5z62N3prhWDQl0/wpt8=",
    "module": "sha256-HASpjxIAyHBdAV3wiXchFYnuy8h88cTG0oqSaC/oRG4=",
@@ -825,29 +816,29 @@
    "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
    "pom": "sha256-VLoj2HotQ4VAyZ74eUoIVvxXOiVrSYZ4KDw8Z+8Yrag="
   },
-  "org/slf4j#jul-to-slf4j/2.0.19": {
-   "jar": "sha256-pXZPvS8AUzme911AZTxOfJfnM7RWdpRrCgckFvxW/zA=",
-   "pom": "sha256-lfY0ZEDrJ6Co2oZyk1oqZQE0O8IAhxVsAEaOoE4/clc="
+  "org/slf4j#jul-to-slf4j/2.0.20": {
+   "jar": "sha256-BiJJ0Gd6DggDkSCiKSqNsGTGnQQoK/Viry5UxT/waXY=",
+   "pom": "sha256-m9GBSbWDA7TYQwWdWxNbO1b6DdHCep24iY1GCc0ziic="
   },
   "org/slf4j#slf4j-api/2.0.17": {
    "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
    "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
   },
-  "org/slf4j#slf4j-api/2.0.19": {
-   "jar": "sha256-6R/21yBgnnoZT/51jD7VyE55hheuB7Cg9qT+IpdBtLs=",
-   "pom": "sha256-sEpIQ+qimWaAfMlQip8lE/pWPQ0HlMsO3WqNLI9GINA="
+  "org/slf4j#slf4j-api/2.0.20": {
+   "jar": "sha256-fhRGSZs1lnXYqr5q8t6GuF5yrooqkywLQNDlulcJdDk=",
+   "pom": "sha256-LmJcP1U83dSfhVTOqZJsv3BnOz1oM0ZPDFoC9NkTBZQ="
   },
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
-  "org/slf4j#slf4j-bom/2.0.19": {
-   "pom": "sha256-4UqasYD2AkfzR942m3pEzNWR0MR/TZa8ZEBWxPg7UaA="
+  "org/slf4j#slf4j-bom/2.0.20": {
+   "pom": "sha256-NRo9NPCIaUImjvzykXCMSN+tzn8mQ4N+/bSmlU1ObGI="
   },
   "org/slf4j#slf4j-parent/2.0.17": {
    "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
-  "org/slf4j#slf4j-parent/2.0.19": {
-   "pom": "sha256-RSgx75b76+ZNhV3VyY7GCG10eKnlaEIsg0PG2gCydQ0="
+  "org/slf4j#slf4j-parent/2.0.20": {
+   "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -856,24 +847,24 @@
    "jar": "sha256-vLH1Hjb5QIZ+gzQvnvv1lorESmvvTTl7tK97F7Rc0vs=",
    "pom": "sha256-/1iFVroGqmilaAYvLLnSQ93h9jHq/SAQz+8jyrBqerk="
   },
-  "tools/jackson#jackson-base/3.1.5": {
-   "pom": "sha256-AxN2LAxUr6+FtMD4YWWBTMvn1OcLPhOuNL0VF3COzrk="
+  "tools/jackson#jackson-base/3.2.3": {
+   "pom": "sha256-j3znOrVg+1LFRcRIdq5gLxjrq9GCF6snRvF/Zay22ik="
   },
   "tools/jackson#jackson-bom/3.1.3": {
    "pom": "sha256-9aDcUnRCPNLH+McXoAG6ttstsNhAFT42JevJ3pWM804="
   },
-  "tools/jackson#jackson-bom/3.1.5": {
-   "pom": "sha256-FP29y7amAjytv/qtyHjWbFz5T1HIFiuf/vwlfnQkEvQ="
+  "tools/jackson#jackson-bom/3.2.3": {
+   "pom": "sha256-rRgbFQs/Irz46tcifVHMwJ5hDEV8i8yX2JWNJDnvFuw="
   },
-  "tools/jackson/core#jackson-core/3.1.5": {
-   "jar": "sha256-lDG3+iZzu7YYwR2GX+FeEyIv0YKiFP+ZjLflav2PNdI=",
-   "module": "sha256-1L5h2egYzoZUy3b6k48FwvcWazK8o/k3p5nh6np/nSs=",
-   "pom": "sha256-0Fwfn0NoZjBtJrj0gs5JUH0qX14IFuOgfzUJa5+D4bo="
+  "tools/jackson/core#jackson-core/3.2.3": {
+   "jar": "sha256-oMF+fmZaXpXIL1+0XA/sKuPcVWyA8AFkUsnITNI/OBc=",
+   "module": "sha256-zaxeWsARD0EzDOTh+j8LzdbnlazVi4RYtwJ3FHLF6ko=",
+   "pom": "sha256-yJwmx7PDLrCDEffH4Klu/XGmBZHlZ0BVbHRG2vnRKpc="
   },
-  "tools/jackson/core#jackson-databind/3.1.5": {
-   "jar": "sha256-OiM42Zb9MFZ5HfjTNfqbqKYqcG7UJF7PgbPlg9830Io=",
-   "module": "sha256-oC3NjCPkdisob+NIgeEHNiwiPfqLXeazI25j9Yc94BQ=",
-   "pom": "sha256-k26Jl7VJ3lYhJUPCq/npH7oJRr5RSvqVbXFMLcKeosg="
+  "tools/jackson/core#jackson-databind/3.2.3": {
+   "jar": "sha256-I1tyQ2r5g4V+RO+kJEn08KLFceadbF2d0SU659GS3PI=",
+   "module": "sha256-bK2kUb3MZVu4dwUKEJS3rKPPTttYErbI9KfmRLdW2r8=",
+   "pom": "sha256-stJ6Aq7WRqrbU4yxBzeccrnSOUSDczDHgqrTOJeICos="
   }
  }
 }
diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
index 2fe9d63ae552..7fc6067ca31e 100644
--- a/pkgs/by-name/si/signal-cli/libsignal-jni.nix
+++ b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-jni";
-  version = "0.102.1";
+  version = "0.103.0";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YF0mwf9QQ3fbv7KNiniGUVCbemj+59jOKixp4IaywSw=";
+    hash = "sha256-0I0xo8nKs53b69vARtbb/7VRJFXrJqwsfZl9P+1N9LM=";
   };
 
-  cargoHash = "sha256-bdp+DJWmg4czoZAP0GalCuK73/8lDTvVrRAwUCNJQXE=";
+  cargoHash = "sha256-LvRGjukdpkHFBXLqlnDTi0+pVOVgg3bpFDLVFjzRGlE=";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index 20d1e35d4358..980b8c92e48e 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "signal-cli";
-  version = "0.14.8";
+  version = "0.14.9";
 
   src = fetchFromGitHub {
     owner = "AsamK";
     repo = "signal-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-511hn+TzLmNfJFIsVpAqERXX0Zmr7D3Ap4JbJjt8vTQ=";
+    hash = "sha256-8asdvlExwF4oGzwUmbqyL165FG7/irZOmINOnesQybc=";
   };
 
   nativeBuildInputs = [
