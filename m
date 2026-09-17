From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: 0.14.7 -> 0.14.8
Date: Thu, 17 Sep 2026 23:24:39 +0000
Message-ID: <564374.patch.0f0e522465d3@nixpkgs.nixlore.dev>
In-Reply-To: <564374@nixpkgs.nixlore.dev>
References: <564374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564374/commits/0f0e522465d309a2ccd011b5612dbe74b1b6af15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-cli/deps.json         | 559 ++++++++++---------
 pkgs/by-name/si/signal-cli/libsignal-jni.nix |   6 +-
 pkgs/by-name/si/signal-cli/package.nix       |   4 +-
 3 files changed, 296 insertions(+), 273 deletions(-)

diff --git a/pkgs/by-name/si/signal-cli/deps.json b/pkgs/by-name/si/signal-cli/deps.json
index 879db5a3ba3c..bda1514130dc 100644
--- a/pkgs/by-name/si/signal-cli/deps.json
+++ b/pkgs/by-name/si/signal-cli/deps.json
@@ -2,10 +2,10 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://build-artifacts.signal.org": {
-  "libraries/maven/org/signal#libsignal-client/0.99.1": {
-   "jar": "sha256-hcyGemVfpAY6DoCm5T3fygpu+JYKE/DKKGoHEwDz8Cc=",
-   "module": "sha256-GFaVEQbTTgAnZ5rTXy0hkFJI1Hm6wwd+tzkw+snt3zI=",
-   "pom": "sha256-2GSaFxmmPAPEqMG2cmx+cCm/dkYurI9f7164IWsF3XI="
+  "libraries/maven/org/signal#libsignal-client/0.102.1": {
+   "jar": "sha256-BFSCFVg3kkyh+0JfMb0L7pRQw0QnZE29m1rbuMrtQUc=",
+   "module": "sha256-m9WH/jcLLo0eyLQfT9b4GLz0ApSVt1G9o+qMtVIB5JA=",
+   "pom": "sha256-jEQr5kW9rhEz8ccnhOrtBW8mECmKgGSzw2pkeUmEyzg="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -27,23 +27,23 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.6": {
-   "jar": "sha256-r2Cqh6Toa7ZDKlzBRGl4zds6NGnrbDIaZ7iqAsIohvM=",
-   "module": "sha256-2BLMZMWWFmNQEgY1sDAE3nj89D3hpVA1xjNUwQ1sOug=",
-   "pom": "sha256-QNJJCO56Kv/W5xZ/ybpbfHQUxxaQ3QVM4NRATZaXlv4="
+  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.12": {
+   "jar": "sha256-aCpHXQmzrBFSZysvcGyI9UtgSPbIijOmll973yTagEo=",
+   "module": "sha256-Y8TOXCDCB+Fb+Z9bO0WPQ9LqR4HJqLcX+uZfexTXoKo=",
+   "pom": "sha256-wDCCgPIuSxnfUOHg9YIfhLugoV2soPIbpIUM/8vQFFE="
   },
-  "org/graalvm/buildtools#native-gradle-plugin/1.1.6": {
-   "jar": "sha256-F5xf6ubteZhyfmretwyOm3P6wAV6/1vPmZKbXtFNJQs=",
-   "module": "sha256-68zYRrrwW1HZxGZCyDhbDslTwVmZTdOMFydVozmfcog=",
-   "pom": "sha256-vtT0E7xU7q2gjiSpzU/Kf8OBFiWDozbMsOaMwXxicjw="
+  "org/graalvm/buildtools#native-gradle-plugin/1.1.12": {
+   "jar": "sha256-T9tDEKF1ubCPEj/zlzVFLkikTNLs0Tj4yt/wjBagOSE=",
+   "module": "sha256-TabguvAGbkaUD1sJpt/R1Y2SkL4K2VU0Jxk8v7Rem+8=",
+   "pom": "sha256-EqxzdBSzkQGpc/WmKeO+iCmJWkH8kJKQeLYKwkrqZCI="
   },
-  "org/graalvm/buildtools#utils/1.1.6": {
-   "jar": "sha256-yjlGtgq3ClYvC/NAwTCid99illg2JIx+QgVRunJgIZU=",
-   "module": "sha256-Vof7yxC8MIWXw9VIz0lCKSrpA8hnK/oUSt9hXhMv/S8=",
-   "pom": "sha256-yxhKlaMvdCaWNWOGt1UBuT6pFW+I06cn+wEkoxXULf0="
+  "org/graalvm/buildtools#utils/1.1.12": {
+   "jar": "sha256-3peZ2sK6c3e3Iy+BM8HxSEfSQmer8p2WpIujjKPGfEM=",
+   "module": "sha256-13obicfUwns5ceyPjYraBY0Bfm8BOBj1dfTjTlkv3E8=",
+   "pom": "sha256-dvQ4fCLGJ5orrjSdCQsxGDtbo/TINnLzFvPfVrDxtRY="
   },
-  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.6": {
-   "pom": "sha256-2YEPsg0i0NNOfaWedGXGkqFP/hjGT1+hy/09iC5Nbp4="
+  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.12": {
+   "pom": "sha256-BKoljgt2JdV4VHwIOd8+vBAg38uUHx/liY5x32CE8mk="
   },
   "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.7.3": {
    "jar": "sha256-HPSFHEA+Xe84luVtUxXsgaOxtjvCIl/K+qZJLq1ppnw=",
@@ -164,16 +164,16 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ch/qos/logback#logback-classic/1.6.1": {
-   "jar": "sha256-volwpnwUXmEAcYF2IiErUO5THy7oZJ1wpwToVJuVi70=",
-   "pom": "sha256-9KZYbV38Tut8EZQvAAJ80gSU42iTQumNEYDzwHGZT4E="
+  "ch/qos/logback#logback-classic/1.6.3": {
+   "jar": "sha256-vuvt6NsGX+G3KQnsxmu0ms2mGJAWNdhsJfzhSlkV434=",
+   "pom": "sha256-cDOrt4SsvFzBXo3X4vYAQbNYeHJFZkotLxiUgp0hCBs="
   },
-  "ch/qos/logback#logback-core/1.6.1": {
-   "jar": "sha256-yiSlFtucm/Q/9cQc6WSO5UaGmqejDTScUxs3Va9PnbY=",
-   "pom": "sha256-W2kLrXYgi9XarDmxQa1Ia8cupanDzoK66uyHuEXIX78="
+  "ch/qos/logback#logback-core/1.6.3": {
+   "jar": "sha256-ppZ6KMiwht7nWmlNL2+4gwxxFTU5hm19ivBlybbfkeA=",
+   "pom": "sha256-728buuLq1LJVgwwIOi27MyJLCqtQ3BFIx+TnEInPhgs="
   },
-  "ch/qos/logback#logback-parent/1.6.1": {
-   "pom": "sha256-uaaDJLeoB17ioZTkfkvVoKGePzu/8owfXu2HEy+vH0w="
+  "ch/qos/logback#logback-parent/1.6.3": {
+   "pom": "sha256-3t3tUkV5VVL8LYEFM/M6+NAmK6/LCGV5esWLkdprVK0="
   },
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
@@ -184,9 +184,15 @@
   "com/fasterxml/jackson#jackson-base/2.22.1": {
    "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
   },
+  "com/fasterxml/jackson#jackson-base/2.22.2": {
+   "pom": "sha256-qMgpgr3NZOW3zIV1oEWeq1PVNagwnWlmJ0yTU241QjQ="
+  },
   "com/fasterxml/jackson#jackson-bom/2.22.1": {
    "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
   },
+  "com/fasterxml/jackson#jackson-bom/2.22.2": {
+   "pom": "sha256-qTrVuEYvjVkgsShkepufI2NCtP1OcSh9qfcYf9hkLwI="
+  },
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
@@ -203,21 +209,25 @@
    "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
    "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.22.1": {
-   "jar": "sha256-lB/wKbzbk+g9IJzlFsGn+4u6wH0KL6Ei9b8ZSyzXtPQ=",
-   "module": "sha256-2nBmcafpaPNqosDDxCOXdRzkfMlSsmS8KnRG2iddjgs=",
-   "pom": "sha256-NFUcbI1ypKIhX9Bf3PL05pPv+Z5uVGMr1XzyZ0R44pM="
+  "com/fasterxml/jackson/core#jackson-core/2.22.2": {
+   "jar": "sha256-/xZ6Yxe+FYlXBsJmaPRbiY7+QKuHgJcGWCEP4Tk9UqY=",
+   "module": "sha256-iH14W/9vlkxVSzOb8PDaAI4GGM0grePD5Wxo7SxnTp0=",
+   "pom": "sha256-0oKc/vTDDSAOBNf2UAm0sRKkY4Kq30U0ow3X+QyxZOU="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.22.1": {
-   "jar": "sha256-fc1+U77B9Wx60ni9HKCEC+vMWV1hzkTWqEOau3W5ZbI=",
-   "module": "sha256-BU8QUBvTY+X9iCI7aoKAEJ+L+gx2EGgeWGadVyC3GrI=",
-   "pom": "sha256-C8j5jHvXIyvJAyT8Y8L1b3rpLe4r8NwwNmn04t6MH2k="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.2": {
+   "jar": "sha256-0NoUwSsWtdVHGaoXLYO1Qv9Kvriw+320dv3ozuznYMo=",
+   "module": "sha256-oewlrdzD9dWqro9wK9cpJqtXUxcOiksdnJAkzpAkAKI=",
+   "pom": "sha256-qQOqxCIXJXgzQcjH0wzO5DwbWvZ/8BMl0sW8iG0AlB8="
   },
   "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.1": {
-   "jar": "sha256-N/RLFAOpUydCo2lcnAzQTBYf1rM4/m5Pxub/om4KHzM=",
    "module": "sha256-rns4eVe3uijAj/o8WcxFnZJLzPeSOXAjjP18kYuWm9k=",
    "pom": "sha256-29Z6PXkQYU/4Q3ANlMuR+vc+rjMB+rfUuoO0leWvyfA="
   },
+  "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.2": {
+   "jar": "sha256-F06RfqZMBVnfgk6SMXeCqS66cnjeSI1KEd8LhZd5GHQ=",
+   "module": "sha256-StxbmdUNGBBFMWQ2LAKvfFjG21vvNEpqmsz23h3WG/M=",
+   "pom": "sha256-RD/gkZIo1P2r/7c7DfiyzGI2xdJArvR6AyaXGgKNQCA="
+  },
   "com/github/hypfvieh#dbus-java-core/5.0.0": {
    "jar": "sha256-rZddGhfTd43evWMePZ1TNylKqRW8Zf3m6Qh9kHKbu0U=",
    "pom": "sha256-kZVCUw1wZlye6aHC1WawY+UG8HX4PKS2WdJzgtRqmCw="
@@ -229,46 +239,46 @@
    "jar": "sha256-73CHSWg0ATmnCQO9CL+m5OzrnoEd+Jp4psixZAYS4Gc=",
    "pom": "sha256-1Zlx25oLNZhsn5NsEWw36LDGAnKVVzxylFuMlmhQcGA="
   },
-  "com/github/javaparser#javaparser-core/3.28.0": {
-   "jar": "sha256-04UteEYcAmAuub/BXp/CGtfHZeYBOhttWAml0OfbUwk=",
-   "pom": "sha256-AT3fG+ys6FufJLgMmS7rbxAh+3V7cL/DTR7DfXhMLXc="
+  "com/github/javaparser#javaparser-core/3.28.2": {
+   "jar": "sha256-tUmaOxxAsWwGcfq+R4yar+qzgWDG/edKbBP0LYZxbs0=",
+   "pom": "sha256-h9KzM9/sloltWknoCpW5LvVy9hDoSCdrReqgYeBbQTI="
   },
-  "com/github/javaparser#javaparser-parent/3.28.0": {
-   "pom": "sha256-+VPXzvj60JpPGaC/ZedxYZK0gm9yV8E5NDpolMyadaI="
+  "com/github/javaparser#javaparser-parent/3.28.2": {
+   "pom": "sha256-A1jOdbyhpUwUHha38WIelz+hd932T+ArDzjfI61ABUM="
   },
-  "com/github/javaparser#javaparser-symbol-solver-core/3.28.0": {
-   "jar": "sha256-972ddcZpd9iIiFH3XcAxOXJ05z+W5TUkcu3UzTpWp5A=",
-   "pom": "sha256-4BVvMJm4gti9fjIKfcdET6b/RxDX5z8VATjAKn34xrU="
+  "com/github/javaparser#javaparser-symbol-solver-core/3.28.2": {
+   "jar": "sha256-TLCXwINEJ5OcAfQWndC6sgBoZzkTNBxbbbJ74adEUJg=",
+   "pom": "sha256-Tyrko3hDDkXKlRxwb+fwi3mjzIs33RUelMjU72iW/vY="
   },
-  "com/github/turasa#core-network/2.15.3_unofficial_151": {
-   "jar": "sha256-1oGS3QfDuTtfIu9M/kRWqgojV39nIRkxDgwgiF7/hKA=",
-   "module": "sha256-czDoVAUhVTKlLFvOrJCtmlhDZTyRegV1b72Wsuo7Jj8=",
-   "pom": "sha256-aTOmwMGn+mqB5vQ/zwlCvJiETLJ4mhwVUNOGq788Dkw="
+  "com/github/turasa#core-network/2.15.3_unofficial_153": {
+   "jar": "sha256-p+OIiK/+7U7p0YpZji7JycU7Og+RJrHcluMCQ39922g=",
+   "module": "sha256-T7sZ5vpO7hjsVNbOaVCmO5oeZZI5ouaUO8HSWcHi6jg=",
+   "pom": "sha256-m8t/HFetYfVs6k5R4DBsmQGVO54C9bQwBz3KqeM+C44="
   },
-  "com/github/turasa#models-jvm/2.15.3_unofficial_151": {
+  "com/github/turasa#models-jvm/2.15.3_unofficial_153": {
    "jar": "sha256-yV3+jIv1k0OgOZC6aaNpyyCHky+9SjkFCkOzNyd59Sk=",
-   "module": "sha256-JZaXVDtfOOttD4nBR2mny1nssmb8qce8awGtzQNRm8o=",
-   "pom": "sha256-WZ8/8NK51w0/Rn0nhze1tvGShhPofge4ozl5Jcpmz+w="
+   "module": "sha256-nFV7hp4qzdMMUz0+LtmBfqLvnaKT2oTdWES/lcQeQCc=",
+   "pom": "sha256-Y0BRqIu2/8DAZH0A5Ngb/zs6N92PdCi31VKvLRBtPoo="
   },
-  "com/github/turasa#serialization/2.15.3_unofficial_151": {
-   "jar": "sha256-5VYS8h0X+L1msDFGToRfe3QysgDk/28ybOHiPvOLpSM=",
-   "module": "sha256-0/GTeCXeMWDve/ekHosX0XTKyetcxj30A6B9ISt8brs=",
-   "pom": "sha256-IpgVWbrz2P1Vuk/KSkowHEHHCEK9zZU23DOZDp9xH/c="
+  "com/github/turasa#serialization/2.15.3_unofficial_153": {
+   "jar": "sha256-ba2raorU1th0TuggSQlUpX8hs3VPFVor/xS6+o+RGfM=",
+   "module": "sha256-lqYUk3N29MmeuDG3K0hPU6kTe4ompxDPVqmEqFzUq1g=",
+   "pom": "sha256-80ACeC1wjFjf7LhSH734ahATdZaWr2P16Vd5AiUo6uI="
   },
-  "com/github/turasa#signal-network/2.15.3_unofficial_151": {
-   "jar": "sha256-pL4kEExgUDGQ4P7dlTr97XhivwXET6mLGihEBD9hpgI=",
-   "module": "sha256-4cCC4UhBvFh0OXtNQFaFdpFx9BBz615w0E7lHv7XKqw=",
-   "pom": "sha256-bcLsNRWjJLp5f12ngxtMb3A/nu2UJHC23Uxi1yN+tAE="
+  "com/github/turasa#signal-network/2.15.3_unofficial_153": {
+   "jar": "sha256-kDVgsRUvzKpGVexImRWs/MLVWnEwVOXV1TH7ats3CHE=",
+   "module": "sha256-6Rmj0rLv3bDXZPyQSs0yXgjyq4XV4abQpujoB91ZmsA=",
+   "pom": "sha256-Hur2Vtpv5ma3u+3v+AosjfqFg3WD9YVOkOCKjx9+dNw="
   },
-  "com/github/turasa#signal-service-java/2.15.3_unofficial_151": {
-   "jar": "sha256-zoOxpRmD3bO9RWYJ6hlXNx21YEhjcwl1T0KlAqTRSzM=",
-   "module": "sha256-ln+d+g3CWc/N1JC+b4WGtmTKoEFbUIe+Bm7g/2E9xSQ=",
-   "pom": "sha256-Yey6HDCmwYKHGKrQ7fupLLgf4JJkBPFOR8+lS33pw18="
+  "com/github/turasa#signal-service-java/2.15.3_unofficial_153": {
+   "jar": "sha256-XU7NGH7UvJfUEHgW9ZGu0431ixgDz2IanveE2fXPClw=",
+   "module": "sha256-cU6RsGWdYhfBsFcFiTBpd+NfBgxU23BjCDfhO5CARKg=",
+   "pom": "sha256-x8P0fDepuNjsDXyZhTT0oashY6dWbXCVFI9fsIWuceg="
   },
-  "com/github/turasa#util-jvm/2.15.3_unofficial_151": {
-   "jar": "sha256-ZwyQlpfUHZGlI77JLHuEA38tGHjtg4knuO59lcWljpI=",
-   "module": "sha256-oY3WqOcmgCMmclhAxsomx6oqTcdzw2OLarWKGh2OTxQ=",
-   "pom": "sha256-ZefDvCgaW8mOEROI9rlS8INvfXUneMg7f2Y9HKLChNc="
+  "com/github/turasa#util-jvm/2.15.3_unofficial_153": {
+   "jar": "sha256-SG43Vev6ITrsh2sNklIyraeg/PxhiSK4Fjb3CeP+dWY=",
+   "module": "sha256-xfGT1JAPWKG4woATinYg2Sit2F8g6FgAZCETjX1a91o=",
+   "pom": "sha256-ggXz1ruPfGWqptwonpGf4EyUvxXuwUEEtZos8GvUL9Y="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
@@ -288,6 +298,11 @@
    "jar": "sha256-iXojv+gJRWucprYCUCVyqEtJvllmyx/YTlzwYaQc8T8=",
    "pom": "sha256-4qEa8ABS0pGPgasf+JwEGZFZeDfK4gwJ1eTfn0Hrzwo="
   },
+  "com/squareup/okhttp3#okhttp-coroutines/5.3.2": {
+   "jar": "sha256-RDcQkamlgh9YzIFJeB9figVpHcVi+j+Wd19DEOaqJ34=",
+   "module": "sha256-WGSOM6r38GceAXR9y5Ow7ky2FkP6NYJdWu3eRIMYz2Y=",
+   "pom": "sha256-kttNumoEeL9GqGjxFd9bt+xOf/ZwyyBrv46i5UtPEU4="
+  },
   "com/squareup/okhttp3#okhttp-jvm/5.3.2": {
    "jar": "sha256-x3H0gHW3Y/bDIgVeIRKalLfeTB+vP49YrOMgsMlRejA=",
    "module": "sha256-ORMM9gZSgNkN4ugnNQwxcLtV6y9INcK0QW87g7Hxq4U=",
@@ -355,111 +370,107 @@
    "module": "sha256-r62Oft9NktlM2UgFTzLjR7u5iX9p7rL2aaU4vkHfjIc=",
    "pom": "sha256-Aot7flSQbazNShygcX9VJ7OO7PVwkYcvomNtOalY/yE="
   },
-  "io/micronaut#micronaut-aop/5.1.10": {
-   "jar": "sha256-xHsP2/lMVxGiINzMq8GH4vv2Abv21YrW3uTCri33L4g=",
-   "module": "sha256-4wt8G+EFpTJUCcU18N/89FF4+F1SZSUKFV99kekFLCg=",
-   "pom": "sha256-6aI9AyIoWx6HZxGHw3AnnKrkh40o2HMU+Z8aNQ7hcyU="
-  },
-  "io/micronaut#micronaut-context-propagation/5.1.6": {
-   "jar": "sha256-jXQR1byLrNSRV7LXbd+m+JeeCLWJyoYuu4iHyADWZxc=",
-   "module": "sha256-Pq+Til6JWes5roRwgUlrC3GpJ5/261O/zZ41DNph+DQ=",
-   "pom": "sha256-MMqzjua91IXDOivX0PFy/BsLj0Y6jNFKhGvDAF0vjIU="
-  },
-  "io/micronaut#micronaut-context/5.1.6": {
-   "jar": "sha256-8B1d03PdUQKkId3c3LJ2yzXXp5YfbXlHWE03g/y4tlo=",
-   "module": "sha256-Iz1H6N7WJbWFqwLciEpwNcOhk4AqOU3rlB1iy1649gU=",
-   "pom": "sha256-0VmSB/AKz6+Nte8N6xbtIxsM1oP5XASH/NcnE9kUd80="
-  },
-  "io/micronaut#micronaut-core-bom/5.0.0": {
-   "module": "sha256-ZaTaCACq3qfCp42ZpWmjjSrkZWt1mdwYhGvyoCEGYwo=",
-   "pom": "sha256-sZ8bWNiQf3lbEi9S8jnthA1GZVgh9dtiT3F7iQSfm70="
-  },
-  "io/micronaut#micronaut-core-bom/5.1.6": {
-   "module": "sha256-Bulf9oOUpOpoQRGnYhRSxIRJB15/z7mtlRhhRjj8wMQ=",
-   "pom": "sha256-5/kF7xnvIvpHt9FbFEYtjnZcWZyT33w2VfIENgVUSAw="
-  },
-  "io/micronaut#micronaut-core-processor/5.1.10": {
-   "jar": "sha256-HS1ym6vmf1RJw1hLAfV3FjD1Zca6tx2BwqfXZ5GhFD4=",
-   "module": "sha256-K1fJiLkWlBecjlzKV8jSKrwlhQ2QjGHgyAogrJDxTTg=",
-   "pom": "sha256-U4G3Cp2GKyiB8yXrOpMOZWY0q1qHxGoBpUjybvNFVro="
-  },
-  "io/micronaut#micronaut-core-reactive/5.1.10": {
-   "jar": "sha256-ES+aIKwQD4XGi+DdsVzCRR4cjI39qXAEKWeZKa/CNfo=",
-   "module": "sha256-qarOSvQUV4BeKLRy/cz8gmgdxwbgM8zI0IcA3nRBPxM=",
-   "pom": "sha256-JGRuAZJVbkgzLgmnTUShPhO8ET2jZbQBRN+cNxMkYxg="
-  },
-  "io/micronaut#micronaut-core-reactive/5.1.6": {
-   "module": "sha256-t71kJVzvThpA+ZwZ4ZEnxeKvJX9azSW+Qn5P3zi6JOg=",
-   "pom": "sha256-A0M39jm5pS2cMLX6rFBczkgWZj/CmcTtl2TQpmi+1HE="
-  },
-  "io/micronaut#micronaut-core/5.1.10": {
-   "jar": "sha256-bjhPoFD9IMJYOLkyfoZ/jeHj4t552P1ZzzHu58ZkIaU=",
-   "module": "sha256-JMNg/8ipPiwR8apVKxgqd7DyatzL7kV6OUJfFLekoH0=",
-   "pom": "sha256-zzePvOfAkYywawp9dSjsKPUy/4enB7Accc9tZr7MMeM="
-  },
-  "io/micronaut#micronaut-core/5.1.6": {
-   "jar": "sha256-oCYBe6/IILQe7N8phVMsY2AN4YEP3Q1QVSMrRbL+k1A=",
-   "module": "sha256-Tlk+rtcb7qM3pAOy/hod8ggQwrXyVJXVrkYn8OYCl58=",
-   "pom": "sha256-zSzuCe5CmZACCmT0Ly/EDj3dUfSfwUxlQ2sRFi1F4ew="
-  },
-  "io/micronaut#micronaut-http/5.1.6": {
-   "jar": "sha256-nPeh+y1uZUA024rZdbf5zAHrY7juggcrTukYlRFVFMs=",
-   "module": "sha256-tiIpnAS63nTESR1WOJdEUgI34/FiHdOYwd7iOQcwAj8=",
-   "pom": "sha256-V2ZcZB04ZI8iHt5+kZy0DzxQeG/0lFKWKEsCXs9NEO4="
-  },
-  "io/micronaut#micronaut-inject-java/5.1.10": {
-   "jar": "sha256-9LGqVTYGYFrHTrdiJ1cTjapc8cTJ4emMRjh6hmcNGJ8=",
-   "module": "sha256-tN2UE5kK0QhmxiI/VKyj/jd8T9mgodUVb2fWfnqJrMY=",
-   "pom": "sha256-0bfno0oNUR3+cvRYTdXA1yniwc2uAWDeZEWvgDIy/fs="
-  },
-  "io/micronaut#micronaut-inject/5.1.10": {
-   "jar": "sha256-ZG6RgLaN2OA0PckaSWzbFtpLxnIYQidRm3IBQv6wmec=",
-   "module": "sha256-nX5LZTrb28xW/rK4xryc8bRw3ES9ywzwtMf3dXyrxpI=",
-   "pom": "sha256-XPCh+nGNpaLaGpRGirrjJmnQ3SIPWI3RJZZkTbIs6CQ="
-  },
-  "io/micronaut#micronaut-inject/5.1.6": {
-   "jar": "sha256-nEOyChI8zDA8F+yoCEn7i/G4S/Ok/m6kCebOuDje10s=",
-   "module": "sha256-TzkasilELBoW6Eiv0vXOK7O0VBjzgKOGPCSNstqiwIE=",
-   "pom": "sha256-7zLkUrZfQ/qH7+cauoNM4/MTyxwN553eqvEeVWfvyWE="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-annotations/2.1.0": {
-   "jar": "sha256-15Uax+kZXXaUli/7yreFCdEEB1rtB5eWd866Kwyddhc=",
-   "module": "sha256-UZYleU9aDDzGPcDQxae3DihV4x/zQ4eEsl1X1gV49Zw=",
-   "pom": "sha256-UfxIdrP2wbb2augsIOlGnQUIQFh4dAGfUfOiDzaUTvo="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-common/2.1.0": {
-   "jar": "sha256-g5peh504dHn0fuvvyX1oiv4G4otKjNoh7BIOov0euNU=",
-   "module": "sha256-Ix9V5sHvA7MTCJSZLVKgq/0QU5ohe++GJNnXhDCl1Io=",
-   "pom": "sha256-+hYrPk5xWizkJrqvRIIkjxrMEcF/rxCY681kqAGYCU8="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-processor/2.1.0": {
-   "jar": "sha256-yuUOOm8QDPSMsUPqflXudTrj7fXRuGHFw8ZbL1mKiLI=",
-   "module": "sha256-kAKCrQgLJ8lISmCQGO3QU/5SZh4YDUj8MrT3qL9gIGM=",
-   "pom": "sha256-78c4trRn+AjjUxLcDH/n7YW+uFU8W7JJTy++qwgSOnQ="
+  "io/micronaut#micronaut-aop/5.2.0": {
+   "jar": "sha256-Gv2T/VzU7nc9x8n/rN+gRiifyYQ7aIlVYPzllY6AYMM=",
+   "module": "sha256-NmGCjPlt97pTzzC5dtaHlTL30Ra/k7jmPsp94fy6TN4=",
+   "pom": "sha256-JzO+JYd6/EIUygC2xjPliwPCTG3rgHNngH5QiVLCMZo="
+  },
+  "io/micronaut#micronaut-context-propagation/5.1.11": {
+   "jar": "sha256-keEp3XnstsBqnH9d4Vz9vIltfKLmf5j2VZDqh8ygZ0U=",
+   "module": "sha256-DYGnSllk41j/9eD50KGcBd2mJpFBotgGELJem79c4xQ=",
+   "pom": "sha256-jLF5tPlIRMIGSNGlrBfC9rTSs2MS7mMC4jiXhRkM7kY="
+  },
+  "io/micronaut#micronaut-context/5.1.11": {
+   "jar": "sha256-buMbutTA3HYiTqC1cPibLKMawzxRlcjnAGBCpCzXn30=",
+   "module": "sha256-TVUvvlEE2WEZQYkC5WdeGw2XXjieCAyJDNLILKMfhJY=",
+   "pom": "sha256-kggKwkkal09fbVjrZYhWUfyisSNH3s4GKB7S4A/mY04="
+  },
+  "io/micronaut#micronaut-core-bom/5.1.1": {
+   "module": "sha256-ZMk29cfu9C99aAlOMM5DHn/OIJH0wUikOXrlF1xeVSk=",
+   "pom": "sha256-tGFcYeICIzZi6wsDZyVnboTJ0mNy1msgMO+dPHANhOA="
+  },
+  "io/micronaut#micronaut-core-bom/5.1.11": {
+   "module": "sha256-jQlp13M02Eb2l6PUXK3FC1hl5ss+O2RpmlH4xkPwUFs=",
+   "pom": "sha256-gV99zPo1EJy96NmWgLQ+fEHiDQL6uqHUU7jjEpJ3h2U="
+  },
+  "io/micronaut#micronaut-core-processor/5.2.0": {
+   "jar": "sha256-Emw4ACT7oKP8yh3bkVYGPlR3CmlNx+IXULNMXLdmhrI=",
+   "module": "sha256-PzIaKGp/euevv4gFiI7OjnCR1+dMeCcOuQrR9ZAcUVE=",
+   "pom": "sha256-8oLWuCQ5kH2yN7Sqlpx0s/LtAGKhh3P08HKstiz/P7g="
+  },
+  "io/micronaut#micronaut-core-reactive/5.1.11": {
+   "module": "sha256-nSWE6t6e7/S3kyhplzbogEvu2+vBgrzKuV2kRvj+pMQ=",
+   "pom": "sha256-9YG2E5FTcdSjYNxH09FIjknN/yrcpK74gxwyp8l669E="
+  },
+  "io/micronaut#micronaut-core-reactive/5.2.0": {
+   "jar": "sha256-Wk2W7+S8Yy2+8LhXkcrDpAQmAb5sC1JOS+r+488/EYI=",
+   "module": "sha256-YszVKmrAwK73Ea6cDsw0oQzK0X9X8K5omFfILnnQaFc=",
+   "pom": "sha256-ZJPlfPrNhcRWjz1bs2IM6Yk9C2N4BkZhcU907G39zqE="
+  },
+  "io/micronaut#micronaut-core/5.1.11": {
+   "jar": "sha256-nv22Jcd5AyblSFAvvHrzTkcFnkd1ROpmR9x/6AvzAs4=",
+   "module": "sha256-RkBdzPzEiBcM0S+TuCCMXARkCRycBSgyc+hayYRAllE=",
+   "pom": "sha256-RSrpiHd0fXSmSnj1mu/GoXq0yRKqDRueiP/iuzqd7oo="
+  },
+  "io/micronaut#micronaut-core/5.2.0": {
+   "jar": "sha256-DTau5nMdEWUDB7sh7hVh1iZT0AHvGH2oDFpxZ74Klko=",
+   "module": "sha256-V6VIDQdrZ2q7coDl0Lxr3W2dj4d/P2rrbheDNhoL9kU=",
+   "pom": "sha256-EwNlAhT1Z9gEO/3MZeMulmLf2wEILERGVuPfxcGm2xE="
+  },
+  "io/micronaut#micronaut-http/5.1.11": {
+   "jar": "sha256-m++NTMyOXMe/BwzEnG9CNoIoftvKuPQAK0Vg6VrwFRI=",
+   "module": "sha256-7b+4eyEqI2l1ITrMwRc9gAdOqdtOqsu+8Vs1PZlDZSA=",
+   "pom": "sha256-hln5W8owXr6s4rRgvzRTQrmoex9htDti8ylDXqRyjcQ="
+  },
+  "io/micronaut#micronaut-inject-java/5.2.0": {
+   "jar": "sha256-ooRlrd0Yk1/1p9+VbRbPuEcP73yQnivj7CPGqIRQ5vo=",
+   "module": "sha256-VjTrTJe7VI+8pSmhMhf227ERLSEiuAPM2MsSwBfh9dc=",
+   "pom": "sha256-Kur7zt7HsR6N8TahZZLC7wTxKqaP/NOpKIegkkNasXY="
+  },
+  "io/micronaut#micronaut-inject/5.1.11": {
+   "jar": "sha256-Xi7KAxSo464LfACsSoXyhRWk84hSZ3Zxpa+zp9xStJM=",
+   "module": "sha256-41PW22Zlljv1R0T8Y3vnUcgWypfE/uS2LkhE1iAof4E=",
+   "pom": "sha256-e8wj0j6x+0r+zH5KkVJMeOWNBgEzSrCGqc0y+dBP5Co="
+  },
+  "io/micronaut#micronaut-inject/5.2.0": {
+   "jar": "sha256-TY8z1zdtPdyZ/X+WkUYm6Wn12NW7L5bNpAzEsmZECGM=",
+   "module": "sha256-NmRv6iHRK73xCB0V5Rj+hXlBAWAZU9UV5TpZHi3xn0I=",
+   "pom": "sha256-SxBMbaFkQS6gWRVMK3VGA2+CLMElMRBFE/S8JDBZ64U="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-annotations/2.2.0": {
+   "jar": "sha256-Z5m6Xgm/LGEPO9XTE/HroR7/CgktucYVYCDjAfv8tT8=",
+   "module": "sha256-qeZqtOz9naeO3LGNJm4W/1q8DToalJ/P3E3S/32ZEXQ=",
+   "pom": "sha256-udsRJHXg8RT+RklSgbJjQH+MWWC1sTDKeOwCgANyysg="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-common/2.2.0": {
+   "jar": "sha256-0tIcYW3ehorDWT3hgqXwnAntRH4wGDXWaNdGJ/pbRGA=",
+   "module": "sha256-wE8IJNXHpSkMNqS/qSgfQPE9MfNzizcaxAY+YP2QkPI=",
+   "pom": "sha256-1vUZMoJe3OKhXUnmYBhsx4/yM+sSjCpgK5zGeAX5+9o="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-processor/2.2.0": {
+   "jar": "sha256-Qti488NJqgOkcVDximdE5R7CjnR/AcouAxheZ265dnk=",
+   "module": "sha256-Mk8P0PrenSprSxZJewOHwHvl7f08ZCoCeMRJg2yeKRc=",
+   "pom": "sha256-CYQkT9c0MvmR7eR60Fi9HIMxOmEpSwuwboY1Acy3Hgs="
   },
   "io/micronaut/sourcegen#micronaut-sourcegen-bom/2.0.0": {
    "module": "sha256-rZitCciraxrk1FJSMh/wzxv5lXQlc9Yw1NPHIvJPykY=",
    "pom": "sha256-bWpd17kPjpXl8N9jq86dlxDrizJ3ysvBt9207xAxC/Q="
   },
-  "io/micronaut/sourcegen#micronaut-sourcegen-bom/2.0.0-RC4": {
-   "module": "sha256-VgAwFTmtRjcLDmwI1VomKQAf2fat+yP+xdfTZBPlSD4=",
-   "pom": "sha256-Vv4MtBOkrsH4lmFlX+H+4NqoucTvt3jDFFJwBo4V+Es="
-  },
-  "io/micronaut/sourcegen#micronaut-sourcegen-bytecode-writer/2.0.0": {
-   "jar": "sha256-a2mtgskC7jC1ta+wZQFn+H2gwhbj+BcW3crFaUWvSPc=",
-   "module": "sha256-QOsqVZwU51vR+fBAEdoAq4DzH0HnhrxLIzY3Le6cOVg=",
-   "pom": "sha256-C/k7axAsN4T7/CVcE64hUUwKS7JaTthliti+FCGxXQM="
+  "io/micronaut/sourcegen#micronaut-sourcegen-bytecode-writer/2.1.0": {
+   "jar": "sha256-v2kaPmv2xW/prpqz+9Op9cjaBqYCU88ZimJJ3L0Ga0o=",
+   "module": "sha256-FQ5oHTrSd+oM/7PuSLIBbntuVvBkL6OJ5APj8puJcJw=",
+   "pom": "sha256-Fxl/YqfqC6SO0IXW0f4B9z7Pgy9EWak46FMGSmsTyPo="
   },
-  "io/micronaut/sourcegen#micronaut-sourcegen-model/2.0.0": {
-   "jar": "sha256-fqW7J8tApEHREGz7vhqd/rma5YsSNuDEk+kDMUVU9lA=",
-   "module": "sha256-w9gtvUxtX0kqyqt5lUjR+4a921LqgjMOErhzE4ClRck=",
-   "pom": "sha256-CJTfsDiFpND7hhTqxu/xV1KF3w/QpE41kdQZEFoRz/o="
+  "io/micronaut/sourcegen#micronaut-sourcegen-model/2.1.0": {
+   "jar": "sha256-AMe9H+zoZ2pkhyptRbg343UZor0uW1c0yd58AzO9CYQ=",
+   "module": "sha256-JW3S04/tT6kBF73nzyDkKfxkBWW/2YAoaAg5VnO1Xzs=",
+   "pom": "sha256-m3SBJWR3h03PJZLwSzt1lvq1V/ZBPI9GJzBeUdc+E1w="
   },
-  "io/netty#netty-bom/4.2.13.Final": {
-   "pom": "sha256-Ua8kiRxINeMj5A2UFn+S5VdF50mA3VzogSX4xDvu7sQ="
+  "io/netty#netty-bom/4.2.15.Final": {
+   "pom": "sha256-58gySrJ2FALH0YkkAyDozH+IGKnRo70H2J+qYr5XAqI="
   },
-  "io/netty#netty-bom/4.2.16.Final": {
-   "pom": "sha256-WdUPXJUeZFXEdP5SYbfYSyxUa5wfxzl2+yzWbbWEkzg="
+  "io/netty#netty-bom/4.2.17.Final": {
+   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
   },
   "io/projectreactor#reactor-core/3.7.12": {
    "jar": "sha256-R0+Uyr5f2oh3FHUh83x5HJXva0qd1Z5Ymm3cwhsNjjk=",
@@ -499,14 +510,14 @@
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.85": {
-   "jar": "sha256-IK8mv2Bgu4AFzCOJkWgSweDpmNxI0s7XExuJRhtUz/c=",
-   "pom": "sha256-pI6XjWskwYPEgy9cSdccH4QVa5nG+ppBCq+zc6JUvnw="
+  "org/bouncycastle#bcprov-jdk18on/1.85.2": {
+   "jar": "sha256-mGsPuS7BDgxmtD4DbOAHfmFQz67NHbn7krVmcuFXr+U=",
+   "pom": "sha256-d0/7UU7zQtfnVDgFlE/sMuTaLEKSul19hWDwWmWnwt0="
   },
-  "org/checkerframework#checker-qual/3.53.0": {
-   "jar": "sha256-fKACgV2S+teelms3XC7nsrS/lTAkvJpdXgxZ3xP/Wvg=",
-   "module": "sha256-EZ1p1BNJeDzB69OSskth1vOAhgFHqAsohbj3/KOrE78=",
-   "pom": "sha256-+V5qT1/V1tXFLK7Z5kup0mpYq3H2VxLrq03qtPR46Mg="
+  "org/checkerframework#checker-qual/3.55.1": {
+   "jar": "sha256-hXZYyL3L/3lJSajZki+I1j7jdRwgPHzX0h6pf550Uog=",
+   "module": "sha256-OQabiu7c3Ed/S0W9Ho41IAe3uZCk4XgU7Vn7MRLYFQM=",
+   "pom": "sha256-Yn2SqpL9TWu4wrVry7OFQ0F/SdOLWmL720rv9VHnt2A="
   },
   "org/eclipse/ee4j#project/1.0.6": {
    "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
@@ -514,10 +525,10 @@
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
-  "org/graalvm/buildtools#junit-platform-native/1.1.6": {
+  "org/graalvm/buildtools#junit-platform-native/1.1.12": {
    "jar": "sha256-yVE40BS7nCXHCRPwmC1dKfwIgcln7upCKFwx1kd01lc=",
-   "module": "sha256-H+5AK5fdm2ky/vz66ikG3vA7VUviNBUQ41wewQ5RsUM=",
-   "pom": "sha256-xJITJCk5d3G7s8Z+KLXU64ZuZVeq2AQa8jtsMzA8tfE="
+   "module": "sha256-v4h4nItsx00vEmu3Uk4vZcf/po0j4fUiIYkGJuunVGw=",
+   "pom": "sha256-fbXmW1K0h7JOIWvjWTTxIHhLaQEhAKHrkHF7VEVbz/s="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
@@ -626,9 +637,9 @@
    "jar": "sha256-YwkZKSRr66hrX7KwIKb10G4BaTqWC1ilmVnIcTZnmRw=",
    "pom": "sha256-0ri51knL28+yHpHLU7TaRt000i11eo+IwdFlADD4IOs="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.1.0": {
-   "module": "sha256-3PvI6L8yzWen763ZHTEVK86YcJEdbsUIePT9tuA+cOI=",
-   "pom": "sha256-E05IwXeWwcECfsvmyfHHXHkvU1mHq4nh4d2kP4w2b14="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.2.20": {
+   "module": "sha256-yRj1IU0CGnLjdn8nVul9EDpSbgTxQj2jZj79+1hH25U=",
+   "pom": "sha256-SosIbmQxvPYjY39Ssv8ZLhrbkTg4dC5cDupwqN7kKcQ="
   },
   "org/jetbrains/kotlin#kotlin-stdlib/2.2.21": {
    "jar": "sha256-ZVij0jPaVqIJNLMhWfnbX4btWBbvCY94osIj3Gq7ed0=",
@@ -657,6 +668,9 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.10.2": {
    "pom": "sha256-+vDGU45T3cBJmmNmTY52PCFlgLLhjnIsy98bQxpq/iY="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.11.0": {
+   "pom": "sha256-9lhgvOWKK/rfBf3FFtODM0IfDjh/74fiREnAOUyA0lQ="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
   },
@@ -665,6 +679,11 @@
    "module": "sha256-6eSnS02/4PXr7tiNSfNUbD7DCJQZsg5SUEAxNcLGTFM=",
    "pom": "sha256-ZY9Xa5bIMuc4JAatsZfWTY4ul94Q6W36NwDez6KmDe8="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.11.0": {
+   "jar": "sha256-0ddaoB3/u00cUg5n5MTn9fYXRxjny0YyQSUD8vDmBPo=",
+   "module": "sha256-WyVWU61rHyHgxGEIYF8SnjqlbtlBSEnMn1tDZEFRdSg=",
+   "pom": "sha256-3VS5eqP6uR/CT13ykWwivpQpoznS9Ft/8JIzL2wZ3Dk="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
    "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
@@ -674,6 +693,10 @@
    "module": "sha256-j+JUF35xGnzRijwG2CQvzpRfQcLMoT3BmzOuQqVDUBY=",
    "pom": "sha256-UZ2lQACW80YqTa6AeDrQUEE9S8gex65T+udq7wzL7Uw="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.11.0": {
+   "module": "sha256-Hhl4XTRyi3Ul16d/8y6tRUfVHMekXUrETU3mCBabDA0=",
+   "pom": "sha256-QbbnjBsNEbyZ3nlTkN+eTs5k3BE/SC1uMI8bekIcHTA="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.9.0": {
    "pom": "sha256-bX/zZcDvHNN2+1SxoWyAoh7Vj+tGwz80ULbPIuKxNT0="
   },
@@ -704,66 +727,66 @@
    "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
    "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
   },
-  "org/junit#junit-bom/5.14.2": {
-   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
-   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
-  },
   "org/junit#junit-bom/5.14.3": {
    "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
    "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
   },
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
+  },
   "org/junit#junit-bom/6.0.3": {
    "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
    "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
   },
-  "org/junit#junit-bom/6.1.2": {
-   "module": "sha256-Wc4IX9W359LEsyupmjo+Hv/0F5kZ8enWbC3m7ndVZHg=",
-   "pom": "sha256-m21qb6grPXYEiVXguweD1kx+dHEcUfG13Pw+zN0wO+I="
-  },
-  "org/junit/jupiter#junit-jupiter-api/6.1.2": {
-   "jar": "sha256-5geUt9lOA8S8ocCDPPyhh2LaXqrAphsWKBy7twgQPkw=",
-   "module": "sha256-Kc96toQDnW8gsUtZ7It7+cVfYMXslKzcW7/JUqxlPQk=",
-   "pom": "sha256-DZsz2wywdKOwfwWtfN4FEU+BJvpDPVmSpwcxV/Ak5BQ="
-  },
-  "org/junit/jupiter#junit-jupiter-engine/6.1.2": {
-   "jar": "sha256-VyJ84onthKsgUTaZfS5RF/bMaVoWt+I11Z9wzfM8PXo=",
-   "module": "sha256-imOatwugInS8Xd5PGAdown4w76QeLXF57Wr4RiwyH2s=",
-   "pom": "sha256-gVNQD2Wd3ltndY74x1KgmiWgdkKE6z7Dwipp7OiGcrw="
-  },
-  "org/junit/jupiter#junit-jupiter-params/6.1.2": {
-   "jar": "sha256-we0hZPa6OIUYdXs48hnb41CsCYr80SbLy9Ylb7mWZq4=",
-   "module": "sha256-QQo+WUk5AQc1Y/T0iv9/huWzpdSXZoZNlrrtYmvdLpI=",
-   "pom": "sha256-yhlnj3hFczdPrizy5XowZBaIYlJ6fpuNTIwwIwgz004="
-  },
-  "org/junit/jupiter#junit-jupiter/6.1.2": {
-   "jar": "sha256-Knh3GWVzodMvpyYxPe/93i6QzKdkZH5gUJMCCwiXNhY=",
-   "module": "sha256-Hp9TxJEn2pLPRqpgSXEzznPC/JP592xeYZCV6QQ54pg=",
-   "pom": "sha256-eC8VjmSKp41MLTEe7E5KKNrg0h3MBaUEABvvGRfYxl8="
-  },
-  "org/junit/platform#junit-platform-commons/6.1.2": {
-   "jar": "sha256-IEiUwDnTIXQ+4R59Hcg2AXDXxkOR++oSEReKZFwzqSo=",
-   "module": "sha256-WMrZ2JsGLfLPoE3s+8nmU4pFTLV/VrIdYt/AhKn6sc0=",
-   "pom": "sha256-J8XmCWAs58lLpvfrbirUsR9eGz4oKiWFeENUhf4FJdc="
-  },
-  "org/junit/platform#junit-platform-console/6.1.2": {
-   "jar": "sha256-VzWoQPm2eSlqj817VBhcqQOilQP9iVLfY7ug8nMH9Cc=",
-   "module": "sha256-fWKoXwCC15MPeTL4n6Rl0VbbaQWM9S1HnhSp/cSPxk4=",
-   "pom": "sha256-AiwjE31eAhNFKrnCWyCFu/wauKNyCqRtSeobxLCZuTM="
-  },
-  "org/junit/platform#junit-platform-engine/6.1.2": {
-   "jar": "sha256-SE6QgohGrWuI7+Imtv4BSnWUGzKyJukU2ad1iAL0b5E=",
-   "module": "sha256-MRGEHjdZrLbJbpVz0gyARDqQUCGkKs6J7+3ghrNUlTU=",
-   "pom": "sha256-t+DIvNyMk1s2MF85Je6ZCK8KwdfN/zITSCToJxITpec="
-  },
-  "org/junit/platform#junit-platform-launcher/6.1.2": {
-   "jar": "sha256-hYGXISwbKswlfJ7sm0UKMZI8YcG8YeZqzwBX1Xu+V3o=",
-   "module": "sha256-p3cFlL2irKTgAw27N+5QZnYNcZs+QGJ+vlIYnFCqSfc=",
-   "pom": "sha256-8BSc2hdLfzcQBYJrbvov5QQp5Hs9FifL6SKXmo+Jv1s="
-  },
-  "org/junit/platform#junit-platform-reporting/6.1.2": {
-   "jar": "sha256-YXBlEjguHXGi5CUkbkOAB2yQi0aYu+CRSAYb3Cs04ko=",
-   "module": "sha256-1sSIioAgHjzO3AuBALeWx4ua4v9PqsTNqwe9N3//JRs=",
-   "pom": "sha256-Fu88d7RGxSAn7Qf6/7F+33zjPb7AUFO0YDRoHU0/OF0="
+  "org/junit#junit-bom/6.1.3": {
+   "module": "sha256-n11X2tz6B/ezjvz7IrBS7OGIkiod92tamORKHfencBs=",
+   "pom": "sha256-qQAAQ2EKPpDIUud5prGo63JKnzEs9ffd1XhisBDGXcg="
+  },
+  "org/junit/jupiter#junit-jupiter-api/6.1.3": {
+   "jar": "sha256-VV1s8g+hcQiE3QG4bMV4U5e6c+Ia2i1LeE9fGhTcr8Q=",
+   "module": "sha256-rZkJwfqIpXmyghoJGhlsRahLzQ9PxzV5kP3HPTgByKU=",
+   "pom": "sha256-qdY0faAym/EY6YeGF+ULVTfrnsPF/NCIUmUHE4MtGsE="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/6.1.3": {
+   "jar": "sha256-QUVZ54u/o72y6rAJrDqx4iNprDERfCcKC9Zm2hFcXGw=",
+   "module": "sha256-Ymop8obDbQ9vNkCWRDceEqP+K/y7iB4T+CZayd6Wu3c=",
+   "pom": "sha256-BR/GXZfBXnzWRoMTaK+K/sWQsAjIBNKTr/EUx0oeJTA="
+  },
+  "org/junit/jupiter#junit-jupiter-params/6.1.3": {
+   "jar": "sha256-BcUc7bosBql3Bwc5HgBs7oJYdpN96lgLlKJlzhRdSTk=",
+   "module": "sha256-nsd5X0rrklePtNQ7anPDJP/yFsqXHzkQM1BziCx4oWc=",
+   "pom": "sha256-EPfoW1zlMBTJRrFMdQsJCXvtGJLsryzqBdEqq26Gd9I="
+  },
+  "org/junit/jupiter#junit-jupiter/6.1.3": {
+   "jar": "sha256-awoUB1x0Ih3lMEfjY4YLfRn86AK+vBUt8sNcQInGw3k=",
+   "module": "sha256-ynt91FCNV6ncEFECqpP7W8lgsglWAVNLkxH5Uf+zmXk=",
+   "pom": "sha256-6//7QYYasczJid4snC0Rkk5d3e0nKLBT9fL93IQJwOE="
+  },
+  "org/junit/platform#junit-platform-commons/6.1.3": {
+   "jar": "sha256-pHdK6SPBCVRANK6ufHYs8Bf7zdE0JAO6kOCSGYS2CMM=",
+   "module": "sha256-pvEhhhY0G1mfaqApo3aMb5VqsdMhbtclDkvl15rfzn0=",
+   "pom": "sha256-paOhrslhE7HpU1RcPYxRF/8CIMVvcpPG//fTWxzTfBQ="
+  },
+  "org/junit/platform#junit-platform-console/6.1.3": {
+   "jar": "sha256-kTVUrWW5Qgk2giiJpyaKZ5OpQuX3eti2U7jsBQaPo74=",
+   "module": "sha256-NFomD0xnTxBHdeM+3MeZE9udnhtrZiZnDsTx130/yT8=",
+   "pom": "sha256-2ic55vVvid8wAWXkH6zDdcCwPKiuaNzSUxr+1Anwcx4="
+  },
+  "org/junit/platform#junit-platform-engine/6.1.3": {
+   "jar": "sha256-Ia1606Nb7aFjh5eTF74YM6cqcdgS+aZu5LmnuvtWM0w=",
+   "module": "sha256-cPUCCttMkVdQJUmagEsmbo/C0Ceqbnj+v6NyvjqIzvU=",
+   "pom": "sha256-UZTa0l2HiYVkaknfcb2YXo0t1Ma2dlcXCTrIoxvbMuQ="
+  },
+  "org/junit/platform#junit-platform-launcher/6.1.3": {
+   "jar": "sha256-HexksfwLfEehEwKqW0032BYMBBs5bicGdwnOd1YBp7Y=",
+   "module": "sha256-YtIZijp3nFQxa76DnlFiOzpr0RHmctWG3Zo7uyIlaeY=",
+   "pom": "sha256-La87Q2C6ngc0QhDM8ptr6XA9Crxm3kEh9l2QEZ/plso="
+  },
+  "org/junit/platform#junit-platform-reporting/6.1.3": {
+   "jar": "sha256-1YShbNh9pWCa9eNUKO1PQLGSaBokh9xZ0C7LYvbEF8I=",
+   "module": "sha256-FH34lSNCIJRPE6FuvSsQL47fX8ZcNOVJvCxl6IKOpuk=",
+   "pom": "sha256-uyh+21/GDW5khhXPpVhl0x+l3aIusj7/FPFEYRyQnuo="
   },
   "org/opentest4j#opentest4j/1.3.0": {
    "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
@@ -778,79 +801,79 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm-analysis/9.9.1": {
-   "jar": "sha256-YmC//I7ACN0bcTcCx5lOLJTRiKPaW++ehyeKFt9qdSI=",
-   "pom": "sha256-NiF+gtimATTPIQ+A63bdrllVkcYIXKuBa1qhDOmfy6A="
+  "org/ow2/asm#asm-analysis/9.10.1": {
+   "jar": "sha256-3t51ohMGtll07Nj4cRT/aXDwn7eUFXpMoJqyXIiMK/w=",
+   "pom": "sha256-U0+7hfZDwjMGkekmUuxA3Ul7Tyee8T2CnYWFiQXTO6M="
   },
-  "org/ow2/asm#asm-commons/9.9.1": {
-   "jar": "sha256-wjGeAUznGZ8rf31W1ruZGGMWjD9LbNbJ9UKkk37374g=",
-   "pom": "sha256-3vcPp9Oku3FmC8ZhUjMpV5pLwxzMlsQtOlw7n3amtkk="
+  "org/ow2/asm#asm-commons/9.10.1": {
+   "jar": "sha256-bQq++3y/ly6hbts37BSDU3JQUGOkX5dqt+qIntlJeJU=",
+   "pom": "sha256-zrLEPzonPbiK+GUtie1jEvPpGhoeD/xveCMWknjPeVw="
   },
-  "org/ow2/asm#asm-tree/9.9.1": {
-   "jar": "sha256-DzVVCWtyC4ILusqwtRVYm+4CAL7gmb2hTFYXOK6De6E=",
-   "pom": "sha256-Z/7kRrpRKHEwBzjw+Vb2GlAKhS9oYf9w8KPHvwwPpAU="
+  "org/ow2/asm#asm-tree/9.10.1": {
+   "jar": "sha256-PfsNW2oQbNQLWyUOOZNfvy+Sf0R3VGpTaaOsYJzwUGs=",
+   "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
   },
-  "org/ow2/asm#asm-util/9.9.1": {
-   "jar": "sha256-xeu76vaBJq8JS0L6SAD1m8RBOr0C2Vua761yLNJX4gc=",
-   "pom": "sha256-Unlp0IpNdfm9r5y/ODfphpaimJC8AX2V/Kb/gQ8NcEw="
+  "org/ow2/asm#asm-util/9.10.1": {
+   "jar": "sha256-G7mdCR+6JZfcbVEZPpu88NhEfn7Za9jwGYsYFS8JZVw=",
+   "pom": "sha256-/OorrXho7RiUmi5xxAzybeFRbRZEDmP1hcPgXShcDSs="
   },
-  "org/ow2/asm#asm/9.9.1": {
-   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
-   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
+  "org/ow2/asm#asm/9.10.1": {
+   "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
+   "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
   },
   "org/reactivestreams#reactive-streams/1.0.4": {
    "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
    "pom": "sha256-VLoj2HotQ4VAyZ74eUoIVvxXOiVrSYZ4KDw8Z+8Yrag="
   },
-  "org/slf4j#jul-to-slf4j/2.0.18": {
-   "jar": "sha256-y7fRqqqehx6xoGWUq9kRv5cCcVKXbt8e3DFb51I5IE4=",
-   "pom": "sha256-6ujg/72LMfqPimENYtOHtOEClbp00OFNZkBFYLdNgpU="
+  "org/slf4j#jul-to-slf4j/2.0.19": {
+   "jar": "sha256-pXZPvS8AUzme911AZTxOfJfnM7RWdpRrCgckFvxW/zA=",
+   "pom": "sha256-lfY0ZEDrJ6Co2oZyk1oqZQE0O8IAhxVsAEaOoE4/clc="
   },
   "org/slf4j#slf4j-api/2.0.17": {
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
   },
-  "org/xerial#sqlite-jdbc/3.53.2.1": {
-   "jar": "sha256-9V5AXtltX/5ingW3tRsFnhx9ZFJ8DMkKly+6wGcwzME=",
-   "pom": "sha256-J9BAzxQg523Fss4Pizg7rinjpObwMjROnrBtcxtBJ44="
+  "org/xerial#sqlite-jdbc/3.53.4.0": {
+   "jar": "sha256-vLH1Hjb5QIZ+gzQvnvv1lorESmvvTTl7tK97F7Rc0vs=",
+   "pom": "sha256-/1iFVroGqmilaAYvLLnSQ93h9jHq/SAQz+8jyrBqerk="
   },
-  "tools/jackson#jackson-base/3.1.4": {
-   "pom": "sha256-fZGrdBvITsjqRhIwgROkBPRd1xuRQzmF3SxMeErwVHk="
+  "tools/jackson#jackson-base/3.1.5": {
+   "pom": "sha256-AxN2LAxUr6+FtMD4YWWBTMvn1OcLPhOuNL0VF3COzrk="
   },
   "tools/jackson#jackson-bom/3.1.3": {
    "pom": "sha256-9aDcUnRCPNLH+McXoAG6ttstsNhAFT42JevJ3pWM804="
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
  }
 }
diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
index 65733006495f..2fe9d63ae552 100644
--- a/pkgs/by-name/si/signal-cli/libsignal-jni.nix
+++ b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-jni";
-  version = "0.99.1";
+  version = "0.102.1";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5xy1sZA9kcDjNw+iHiTtSNM0mvxtD+/LmJkTAAdCis4=";
+    hash = "sha256-YF0mwf9QQ3fbv7KNiniGUVCbemj+59jOKixp4IaywSw=";
   };
 
-  cargoHash = "sha256-EkGgeS3H+QqxkkmQI+4s2yPCXXNL1rHPlEkjrF8Qj3E=";
+  cargoHash = "sha256-bdp+DJWmg4czoZAP0GalCuK73/8lDTvVrRAwUCNJQXE=";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index 0e8d93d5c7e6..eff42d2ed048 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "signal-cli";
-  version = "0.14.7";
+  version = "0.14.8";
 
   src = fetchFromGitHub {
     owner = "AsamK";
     repo = "signal-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r8m/0NIoUxah0vtRPRj7Zce9Gzhu9cpWLYPz42s+9qY=";
+    hash = "sha256-511hn+TzLmNfJFIsVpAqERXX0Zmr7D3Ap4JbJjt8vTQ=";
   };
 
   nativeBuildInputs = [
