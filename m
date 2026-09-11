From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: 0.14.6 -> 0.14.7
Date: Fri, 11 Sep 2026 14:30:12 +0000
Message-ID: <562311.patch.7adf52cb7b7e@nixpkgs.nixlore.dev>
In-Reply-To: <562311@nixpkgs.nixlore.dev>
References: <562311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562311/commits/7adf52cb7b7e9b32073c6bb9a66c8fd62de278cc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b10d768e80989656dee8a071de41a9eb38c7b45)
---
 pkgs/by-name/si/signal-cli/deps.json         | 482 ++++++++++---------
 pkgs/by-name/si/signal-cli/libsignal-jni.nix |   6 +-
 pkgs/by-name/si/signal-cli/package.nix       |   4 +-
 3 files changed, 247 insertions(+), 245 deletions(-)

diff --git a/pkgs/by-name/si/signal-cli/deps.json b/pkgs/by-name/si/signal-cli/deps.json
index 7a97697e3831..bdc2670082c3 100644
--- a/pkgs/by-name/si/signal-cli/deps.json
+++ b/pkgs/by-name/si/signal-cli/deps.json
@@ -2,10 +2,10 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://build-artifacts.signal.org": {
-  "libraries/maven/org/signal#libsignal-client/0.96.3": {
-   "jar": "sha256-Z9uYCI4uREB6XguuCv4dkOYzUX8iCZ/pvZYyax5g7e8=",
-   "module": "sha256-YRfX76VAxM76fJNya4AABAzKemh2fjCZFK+uP8NxIEc=",
-   "pom": "sha256-zgXDL0gNXa6zF1QyoFdUcAZ44UTTZiv+biEOqhH7gNQ="
+  "libraries/maven/org/signal#libsignal-client/0.99.1": {
+   "jar": "sha256-hcyGemVfpAY6DoCm5T3fygpu+JYKE/DKKGoHEwDz8Cc=",
+   "module": "sha256-GFaVEQbTTgAnZ5rTXy0hkFJI1Hm6wwd+tzkw+snt3zI=",
+   "pom": "sha256-2GSaFxmmPAPEqMG2cmx+cCm/dkYurI9f7164IWsF3XI="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -27,23 +27,23 @@
   "com/google/errorprone#error_prone_parent/2.27.0": {
    "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
-  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.4": {
-   "jar": "sha256-XpBnpBN2KBw1S0rKAeQca/LdXinwnNHRoxn7Bd/Lz7M=",
-   "module": "sha256-XJS9cV2yYZwZN7I7Z6LvX0yaP5+0HNyWaFuB0vkbEp4=",
-   "pom": "sha256-QQggaIBXhhCBLsrE9gAPdGSI+fDM/DS6+F5koXR5aG4="
+  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.6": {
+   "jar": "sha256-r2Cqh6Toa7ZDKlzBRGl4zds6NGnrbDIaZ7iqAsIohvM=",
+   "module": "sha256-2BLMZMWWFmNQEgY1sDAE3nj89D3hpVA1xjNUwQ1sOug=",
+   "pom": "sha256-QNJJCO56Kv/W5xZ/ybpbfHQUxxaQ3QVM4NRATZaXlv4="
   },
-  "org/graalvm/buildtools#native-gradle-plugin/1.1.4": {
-   "jar": "sha256-KahlTAhJJSmPoZmli+g5NXitajz/QSwM7Raii6cfSK4=",
-   "module": "sha256-4I887jCwORt5609RZp0PnHvhxrxd5btp52XmFkFPCaw=",
-   "pom": "sha256-+xTOUZ1sEzVn/f3wQRxVmxxDSq8QUeMqDETSSi2Ax1o="
+  "org/graalvm/buildtools#native-gradle-plugin/1.1.6": {
+   "jar": "sha256-F5xf6ubteZhyfmretwyOm3P6wAV6/1vPmZKbXtFNJQs=",
+   "module": "sha256-68zYRrrwW1HZxGZCyDhbDslTwVmZTdOMFydVozmfcog=",
+   "pom": "sha256-vtT0E7xU7q2gjiSpzU/Kf8OBFiWDozbMsOaMwXxicjw="
   },
-  "org/graalvm/buildtools#utils/1.1.4": {
-   "jar": "sha256-pCd1lX+eRCSKmUOEHbHl5OYr7Qx4Yg6Tvl3UPMlVrdg=",
-   "module": "sha256-MYABUNF78ObERX4EXTamANDzHh0BRkRegpw9xWzPTOU=",
-   "pom": "sha256-rt82QOjPhUY4hHVMuUWjzc4J8I2P8sujpdUs9z/ijSY="
+  "org/graalvm/buildtools#utils/1.1.6": {
+   "jar": "sha256-yjlGtgq3ClYvC/NAwTCid99illg2JIx+QgVRunJgIZU=",
+   "module": "sha256-Vof7yxC8MIWXw9VIz0lCKSrpA8hnK/oUSt9hXhMv/S8=",
+   "pom": "sha256-yxhKlaMvdCaWNWOGt1UBuT6pFW+I06cn+wEkoxXULf0="
   },
-  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.4": {
-   "pom": "sha256-t+b6IIdqZaR/CkU4dt+4Y3SQm3M++ryIqdh/1wL9VcY="
+  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.6": {
+   "pom": "sha256-2YEPsg0i0NNOfaWedGXGkqFP/hjGT1+hy/09iC5Nbp4="
   },
   "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.5.2": {
    "jar": "sha256-O/9KBwDhyBXRlEifB7ugbLGQ6PKbdz03z+43rI1cdkQ=",
@@ -168,19 +168,16 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ch/qos/logback#logback-classic/1.5.32": {
-   "jar": "sha256-LUz1ktt4vi3k1hQENML+wXDcsWoJ6Mi3sgfb9eMbhIo=",
-   "pom": "sha256-0jsnLnBXYPg1cRB2RB5qipsS7QkA4bphigzWvPehYmo="
+  "ch/qos/logback#logback-classic/1.6.1": {
+   "jar": "sha256-volwpnwUXmEAcYF2IiErUO5THy7oZJ1wpwToVJuVi70=",
+   "pom": "sha256-9KZYbV38Tut8EZQvAAJ80gSU42iTQumNEYDzwHGZT4E="
   },
-  "ch/qos/logback#logback-core/1.5.32": {
-   "jar": "sha256-apBNV3jQ42GpaS+cvmixsGIK4PPtouwu0JECdVvwNsQ=",
-   "pom": "sha256-Hzk8RBRFhWm1O1LrMpe/6GGwAGb1nW0rq/In62XaP7g="
+  "ch/qos/logback#logback-core/1.6.1": {
+   "jar": "sha256-yiSlFtucm/Q/9cQc6WSO5UaGmqejDTScUxs3Va9PnbY=",
+   "pom": "sha256-W2kLrXYgi9XarDmxQa1Ia8cupanDzoK66uyHuEXIX78="
   },
-  "ch/qos/logback#logback-parent/1.5.32": {
-   "pom": "sha256-Cyy+YG4Jm4sADCr14AeTb7OVXQzl5rsIbamyPUjFa6w="
-  },
-  "com/fasterxml#oss-parent/70": {
-   "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
+  "ch/qos/logback#logback-parent/1.6.1": {
+   "pom": "sha256-uaaDJLeoB17ioZTkfkvVoKGePzu/8owfXu2HEy+vH0w="
   },
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
@@ -188,47 +185,42 @@
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-base/2.20.2": {
-   "pom": "sha256-2h3M8cF7Sx/XPEiKaRH93ekBcrRvgbbdbUchrAgzDfQ="
-  },
-  "com/fasterxml/jackson#jackson-base/2.21.5": {
-   "pom": "sha256-T04r6gD/5XX17AVMB6T7w0wZVdhjXAGj6IATvyxx3v8="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.20.2": {
-   "pom": "sha256-izQ6yh3LT3KLlMxzgxmYMOPTorDQdzQ3h+7iIAkYtB4="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.21.5": {
-   "pom": "sha256-V/4i3sZZ3gZVNX+tBYLvfIsv5aiQam8f8by70eRVSEY="
+  "com/fasterxml/jackson#jackson-base/2.22.1": {
+   "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
   },
-  "com/fasterxml/jackson#jackson-parent/2.20": {
-   "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
+  "com/fasterxml/jackson#jackson-bom/2.22.1": {
+   "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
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
-  "com/fasterxml/jackson/core#jackson-core/2.21.5": {
-   "jar": "sha256-tktYdBYrUDoOWKj3dYJm6N2fkb9J46Wa4LX0dYmiMbc=",
-   "module": "sha256-3hE/RTHe9Q/rEr4E5wdKj3b18+8pDPiGuQCGpOJ0Uw8=",
-   "pom": "sha256-N2IPWbeJFti+VjAcczhNFdVFwOIXQxvG0Seo2IDfQH0="
+  "com/fasterxml/jackson/core#jackson-annotations/2.22": {
+   "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
+   "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
+   "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.5": {
-   "jar": "sha256-UHQYwPr9OLKyz7cEUhYw2mE6jkzIOBGVpvQYAXiD4sA=",
-   "module": "sha256-kg4qAhGjH1TS5+Tv/cWA0Cw0Eqb+/bYyqAVOYMR1g4E=",
-   "pom": "sha256-cu7sNq3UbNfRhf7YkmXNuXp/wFzzQTzipZRA7+GCOhI="
+  "com/fasterxml/jackson/core#jackson-core/2.22.1": {
+   "jar": "sha256-lB/wKbzbk+g9IJzlFsGn+4u6wH0KL6Ei9b8ZSyzXtPQ=",
+   "module": "sha256-2nBmcafpaPNqosDDxCOXdRzkfMlSsmS8KnRG2iddjgs=",
+   "pom": "sha256-NFUcbI1ypKIhX9Bf3PL05pPv+Z5uVGMr1XzyZ0R44pM="
   },
-  "com/fasterxml/jackson/module#jackson-module-kotlin/2.20.2": {
-   "module": "sha256-Vanis/UbE12fJ1AW8Sw+LgXpvJU0HK6xm0OdwgiQLeU=",
-   "pom": "sha256-AMlp5rd3mENZlpq8S/xARCK4i5DNq9HAcxgcY/mJvaE="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.1": {
+   "jar": "sha256-fc1+U77B9Wx60ni9HKCEC+vMWV1hzkTWqEOau3W5ZbI=",
+   "module": "sha256-BU8QUBvTY+X9iCI7aoKAEJ+L+gx2EGgeWGadVyC3GrI=",
+   "pom": "sha256-C8j5jHvXIyvJAyT8Y8L1b3rpLe4r8NwwNmn04t6MH2k="
   },
-  "com/fasterxml/jackson/module#jackson-module-kotlin/2.21.5": {
-   "jar": "sha256-b0W75DRFjSrR9eoWxqv2fnq+o3Syya5Wic9N0nwWyLk=",
-   "module": "sha256-Gp94BEdljdtH7J19zGCXmqsqWyXw6QKUaFPdKSvYhYE=",
-   "pom": "sha256-IYgSf4943/3K9k2pWd1VHksQeFrMFH7zPs8Upnnwp4w="
+  "com/fasterxml/jackson/module#jackson-module-kotlin/2.22.1": {
+   "jar": "sha256-N/RLFAOpUydCo2lcnAzQTBYf1rM4/m5Pxub/om4KHzM=",
+   "module": "sha256-rns4eVe3uijAj/o8WcxFnZJLzPeSOXAjjP18kYuWm9k=",
+   "pom": "sha256-29Z6PXkQYU/4Q3ANlMuR+vc+rjMB+rfUuoO0leWvyfA="
   },
   "com/github/hypfvieh#dbus-java-core/5.0.0": {
    "jar": "sha256-rZddGhfTd43evWMePZ1TNylKqRW8Zf3m6Qh9kHKbu0U=",
@@ -252,35 +244,35 @@
    "jar": "sha256-972ddcZpd9iIiFH3XcAxOXJ05z+W5TUkcu3UzTpWp5A=",
    "pom": "sha256-4BVvMJm4gti9fjIKfcdET6b/RxDX5z8VATjAKn34xrU="
   },
-  "com/github/turasa#core-network/2.15.3_unofficial_149": {
-   "jar": "sha256-GVPQRIGhzTYHRqEcaJXSARmNG2dwK7c+jZ8sEiNmSYM=",
-   "module": "sha256-3IoBIylLsNuZ3gQBfDOJLAjw//nJNdWuAkeBg+4DPus=",
-   "pom": "sha256-T3cziZ6ojUK0il3be2EtOOR9DU8oMo82ShskFwSY+WE="
+  "com/github/turasa#core-network/2.15.3_unofficial_151": {
+   "jar": "sha256-1oGS3QfDuTtfIu9M/kRWqgojV39nIRkxDgwgiF7/hKA=",
+   "module": "sha256-czDoVAUhVTKlLFvOrJCtmlhDZTyRegV1b72Wsuo7Jj8=",
+   "pom": "sha256-aTOmwMGn+mqB5vQ/zwlCvJiETLJ4mhwVUNOGq788Dkw="
   },
-  "com/github/turasa#models-jvm/2.15.3_unofficial_149": {
+  "com/github/turasa#models-jvm/2.15.3_unofficial_151": {
    "jar": "sha256-yV3+jIv1k0OgOZC6aaNpyyCHky+9SjkFCkOzNyd59Sk=",
-   "module": "sha256-+RfD6IfyqLwwx4yiC3vPKvIOiFxVJ2dMHopXGCjEemo=",
-   "pom": "sha256-nAda2RUTEPd4TpPCycdR/yurrgzRMti2nJLYUnx1luU="
+   "module": "sha256-JZaXVDtfOOttD4nBR2mny1nssmb8qce8awGtzQNRm8o=",
+   "pom": "sha256-WZ8/8NK51w0/Rn0nhze1tvGShhPofge4ozl5Jcpmz+w="
   },
-  "com/github/turasa#serialization/2.15.3_unofficial_149": {
+  "com/github/turasa#serialization/2.15.3_unofficial_151": {
    "jar": "sha256-5VYS8h0X+L1msDFGToRfe3QysgDk/28ybOHiPvOLpSM=",
-   "module": "sha256-LZ++GNTTVHtkSQU+F1Yh74aWiDfxu4hX0BACHV/pfbU=",
-   "pom": "sha256-+6K9tLA0ZipVh4S2X2m3qzs8Mr52q4hr/FBqwwcZO3k="
+   "module": "sha256-0/GTeCXeMWDve/ekHosX0XTKyetcxj30A6B9ISt8brs=",
+   "pom": "sha256-IpgVWbrz2P1Vuk/KSkowHEHHCEK9zZU23DOZDp9xH/c="
   },
-  "com/github/turasa#signal-network/2.15.3_unofficial_149": {
-   "jar": "sha256-iyDpWzrUxD9kCjvy9VaiY8ke4KpvEmcVvLbSowF9rrE=",
-   "module": "sha256-eac61/Ch79ZmYlUGEmIOp5hiQmyeZ374skjFi0ePiGQ=",
-   "pom": "sha256-lFMmHnKp5HNFchDoNPxMS9Rsm0CSSaiocNq3u2hKlIA="
+  "com/github/turasa#signal-network/2.15.3_unofficial_151": {
+   "jar": "sha256-pL4kEExgUDGQ4P7dlTr97XhivwXET6mLGihEBD9hpgI=",
+   "module": "sha256-4cCC4UhBvFh0OXtNQFaFdpFx9BBz615w0E7lHv7XKqw=",
+   "pom": "sha256-bcLsNRWjJLp5f12ngxtMb3A/nu2UJHC23Uxi1yN+tAE="
   },
-  "com/github/turasa#signal-service-java/2.15.3_unofficial_149": {
-   "jar": "sha256-QvbDo11PUhrjNSCtKUQqVY09E6GeYpu6WilT+sZ9L/U=",
-   "module": "sha256-2zEraXZG7IwGUZrXewbCSjyqzfbX6fKWByaIt4zF4rw=",
-   "pom": "sha256-OgvLg26yJT3roGS7C4drZtWsUAxsMPuwzKSQ11wmc8Q="
+  "com/github/turasa#signal-service-java/2.15.3_unofficial_151": {
+   "jar": "sha256-zoOxpRmD3bO9RWYJ6hlXNx21YEhjcwl1T0KlAqTRSzM=",
+   "module": "sha256-ln+d+g3CWc/N1JC+b4WGtmTKoEFbUIe+Bm7g/2E9xSQ=",
+   "pom": "sha256-Yey6HDCmwYKHGKrQ7fupLLgf4JJkBPFOR8+lS33pw18="
   },
-  "com/github/turasa#util-jvm/2.15.3_unofficial_149": {
-   "jar": "sha256-HTaxo8hwGL2Fs9lArKYyRwvwIVlbyulA/ZGWw04Muyk=",
-   "module": "sha256-8w78BIIXxZ8DXn/c+KzjD3BDltmozX/HIywBS6dg+iA=",
-   "pom": "sha256-IKLxLIQGAFLIj7Y95zkE2+Kc9Ve/NZlO5My/dMFNhFo="
+  "com/github/turasa#util-jvm/2.15.3_unofficial_151": {
+   "jar": "sha256-ZwyQlpfUHZGlI77JLHuEA38tGHjtg4knuO59lcWljpI=",
+   "module": "sha256-oY3WqOcmgCMmclhAxsomx6oqTcdzw2OLarWKGh2OTxQ=",
+   "pom": "sha256-ZefDvCgaW8mOEROI9rlS8INvfXUneMg7f2Y9HKLChNc="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
@@ -327,9 +319,9 @@
    "module": "sha256-EgFXlZrcntramsxPM2l+3FUoDqZ3MTGKuus7MJRoGzo=",
    "pom": "sha256-JxFKk5Op37EvYvU/Pb9CRUe4ddIvz1peKmkOj0LWXZ8="
   },
-  "com/zaxxer#HikariCP/7.0.2": {
-   "jar": "sha256-8eYS+ic0W+MQeoVDHoqK6yBcFTZKsvLUEeQKnXuwgJU=",
-   "pom": "sha256-ZiqH+ASHvom9dyliE+kRCP+fAe0NmpD5pOISY8xJ5z4="
+  "com/zaxxer#HikariCP/7.1.0": {
+   "jar": "sha256-K+RcZBuEHoHfhykuGB8sIDUAxfDpoWdvE1knOH889As=",
+   "pom": "sha256-W43yaZkz6omKpQ1N70/CImsV5vTZk+NzoWBw9+1IAhY="
   },
   "io/arrow-kt#arrow-annotations-jvm/2.2.2.1": {
    "jar": "sha256-V55raRj6s6LOT+e3LXCv3vccQJfvB1yk/F2wMpc7kEA=",
@@ -367,98 +359,112 @@
    "module": "sha256-r62Oft9NktlM2UgFTzLjR7u5iX9p7rL2aaU4vkHfjIc=",
    "pom": "sha256-Aot7flSQbazNShygcX9VJ7OO7PVwkYcvomNtOalY/yE="
   },
-  "io/micronaut#micronaut-aop/5.0.0": {
-   "jar": "sha256-1IzQri+poyz77boKoSzuygoXI7GGzVE5UeX/Nmt2lmk=",
-   "module": "sha256-UoO3liL6GYHoec6A6937z/xHmZWRWZY7UHf45EazHXU=",
-   "pom": "sha256-l0ih0nvmMHw+kazEmB96S+UtaoxJ8lGamjXckvfOARA="
+  "io/micronaut#micronaut-aop/5.1.10": {
+   "jar": "sha256-xHsP2/lMVxGiINzMq8GH4vv2Abv21YrW3uTCri33L4g=",
+   "module": "sha256-4wt8G+EFpTJUCcU18N/89FF4+F1SZSUKFV99kekFLCg=",
+   "pom": "sha256-6aI9AyIoWx6HZxGHw3AnnKrkh40o2HMU+Z8aNQ7hcyU="
   },
-  "io/micronaut#micronaut-context-propagation/5.0.0": {
-   "jar": "sha256-Fh6+vyyQxAjPD+qL2yxNXd3jjL7Kx5zRuX3eU0lm1Qk=",
-   "module": "sha256-YVViXEtE1qvG3azt4PILdHS372XEFZk6MIJbb3088MU=",
-   "pom": "sha256-QOgRBRIyl5nFsY8tbpL/FbymyTIhnMRw5FNMIGH4LgI="
+  "io/micronaut#micronaut-context-propagation/5.1.6": {
+   "jar": "sha256-jXQR1byLrNSRV7LXbd+m+JeeCLWJyoYuu4iHyADWZxc=",
+   "module": "sha256-Pq+Til6JWes5roRwgUlrC3GpJ5/261O/zZ41DNph+DQ=",
+   "pom": "sha256-MMqzjua91IXDOivX0PFy/BsLj0Y6jNFKhGvDAF0vjIU="
   },
-  "io/micronaut#micronaut-context/5.0.0": {
-   "jar": "sha256-F6tD1MvBRoHQ9KX7COFbcVk+gC5DoaPybvieomIFERI=",
-   "module": "sha256-TGi4p/arx2dAyxt4TGN//UHxt6KSCKHSluVBX+BHDhI=",
-   "pom": "sha256-TY+USvABnVHO8hPqcqEjBF/vFbAWMs7kjlwmPLcuXkc="
+  "io/micronaut#micronaut-context/5.1.6": {
+   "jar": "sha256-8B1d03PdUQKkId3c3LJ2yzXXp5YfbXlHWE03g/y4tlo=",
+   "module": "sha256-Iz1H6N7WJbWFqwLciEpwNcOhk4AqOU3rlB1iy1649gU=",
+   "pom": "sha256-0VmSB/AKz6+Nte8N6xbtIxsM1oP5XASH/NcnE9kUd80="
   },
   "io/micronaut#micronaut-core-bom/5.0.0": {
    "module": "sha256-ZaTaCACq3qfCp42ZpWmjjSrkZWt1mdwYhGvyoCEGYwo=",
    "pom": "sha256-sZ8bWNiQf3lbEi9S8jnthA1GZVgh9dtiT3F7iQSfm70="
   },
-  "io/micronaut#micronaut-core-bom/5.0.0-RC1": {
-   "module": "sha256-PpKFzu+hS8HPJp9k+fD0/GngN8OyMPusodTos0yi+pE=",
-   "pom": "sha256-FxjMY4S4zJmcrS0Pjv/qPx/0KHSKo0e8xRMCPWdS8Mg="
-  },
-  "io/micronaut#micronaut-core-processor/5.0.0": {
-   "jar": "sha256-ikm1QvGGDiCjbt95t4Oij4UQCp754vqUSPPXBsnE/yc=",
-   "module": "sha256-baLQMKEuvEgLHX21IVzWtZxDBswQQGnAYMIYT1vF8kY=",
-   "pom": "sha256-lhqE5V14AUcpcixdJ/wxYUvoWtG2ZLSNKHB05gitLLU="
-  },
-  "io/micronaut#micronaut-core-reactive/5.0.0": {
-   "jar": "sha256-AqMv4g1+4d/doW55UKTYTWiZfphmmqrA44mETBafXx8=",
-   "module": "sha256-JHzevL2AVrzkAI3czC/2UHOJw5UsHRDuZrPo/vVRK3E=",
-   "pom": "sha256-nRC1eUw0tQF21wsskU4+6v6PE87MmhtSrZOb8K2RIsY="
-  },
-  "io/micronaut#micronaut-core/5.0.0": {
-   "jar": "sha256-5xKb3Frw/k2ClPq0lM3rRX0VroSc6zlJlM+zD4iCtOs=",
-   "module": "sha256-w2IS6kOlI46vrqCTnP1sqF9r8i+nOI00TifMOlHY/xE=",
-   "pom": "sha256-jp06Z2Bg4fPJbiIz/6CMX2zw3ack+H2fxapMWEM8FgU="
-  },
-  "io/micronaut#micronaut-http/5.0.0": {
-   "jar": "sha256-3XUR+VYxn0UdxdpNsxmjPVImY1Avwfq4JeTtRz+hoaY=",
-   "module": "sha256-acAJ9pJKPMzuqF8S/0Jd5f1r88b/wGEHBlxdPqct8m0=",
-   "pom": "sha256-nTdqfBovQB+ZWX2bpw1Q5FoaP36lmQths682XxMKaQw="
-  },
-  "io/micronaut#micronaut-inject-java/5.0.0": {
-   "jar": "sha256-T/BNemK+KI7Q0DJvm0WnU0Z6gw3mEXFzoh3B5HgDTwc=",
-   "module": "sha256-kpdhseDPlVAMUlKNwdwvh17Z24RJK8wnvggb/JcZbWY=",
-   "pom": "sha256-UM0aEc18zGc7/EwEyFO1CfF5/fuyQHcrhkSWyS3UHK0="
-  },
-  "io/micronaut#micronaut-inject/5.0.0": {
-   "jar": "sha256-sck0Ih0qONTmWeLQyFTTdFYs6gMaJvwIajvQxQbGm3A=",
-   "module": "sha256-s/I5lQe6yddKj7K7ehRdz/7fdqfxzndCx0KpUnozhts=",
-   "pom": "sha256-hQhx/DtuFrxyUpuLEI8zFBxXoO79kj+GelpZYDl8IUQ="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-annotations/2.0.1": {
-   "jar": "sha256-iHr1JUEAn0TBXA+/Y+IWlJzFB/Z7EX4ZvgQevzbrYr0=",
-   "module": "sha256-sLfhN3AbOOvudZBT1I67rnenvmdv8qRl8kRyRqS5TFo=",
-   "pom": "sha256-R8WgFumUPxCnODGyUzcvcDw3D8G+mgfp8BUsUbYKxdo="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-common/2.0.1": {
-   "jar": "sha256-XUU+z22WKL4ahisvPC4fKnDmw2KgycQD0ykDKeUV3wA=",
-   "module": "sha256-llEIwNin5eMP5wi4Jb5LyfHO3mmTRg5rTTrXN74ZhR4=",
-   "pom": "sha256-3Wk8HTaHrtVVOBMOBhSvDTkySr/09A9UYE27ZxttpuI="
-  },
-  "io/micronaut/jsonschema#micronaut-json-schema-processor/2.0.1": {
-   "jar": "sha256-om9wJdkAhO5yUawNKEB5zLLuGMY7ypEIgyX+7UfLlIo=",
-   "module": "sha256-oeHlFZPMINo8ntAHVwpJ/hlMQ5ssElM2IWUXzY1Z5aY=",
-   "pom": "sha256-cgIW2IbOMcXVxTGbDVWdHu2hsJJL/gbrmLC4kijC9PI="
-  },
-  "io/micronaut/sourcegen#micronaut-sourcegen-bom/2.0.0-M2": {
-   "module": "sha256-HCzSFvbWP1fpc2gw+VmCIV1CDnWua29rmyimztj+loY=",
-   "pom": "sha256-VGVSbOR2mapYr/sSCIJ4UPTVODdCzRZ1eBmcdSWYiB4="
+  "io/micronaut#micronaut-core-bom/5.1.6": {
+   "module": "sha256-Bulf9oOUpOpoQRGnYhRSxIRJB15/z7mtlRhhRjj8wMQ=",
+   "pom": "sha256-5/kF7xnvIvpHt9FbFEYtjnZcWZyT33w2VfIENgVUSAw="
+  },
+  "io/micronaut#micronaut-core-processor/5.1.10": {
+   "jar": "sha256-HS1ym6vmf1RJw1hLAfV3FjD1Zca6tx2BwqfXZ5GhFD4=",
+   "module": "sha256-K1fJiLkWlBecjlzKV8jSKrwlhQ2QjGHgyAogrJDxTTg=",
+   "pom": "sha256-U4G3Cp2GKyiB8yXrOpMOZWY0q1qHxGoBpUjybvNFVro="
+  },
+  "io/micronaut#micronaut-core-reactive/5.1.10": {
+   "jar": "sha256-ES+aIKwQD4XGi+DdsVzCRR4cjI39qXAEKWeZKa/CNfo=",
+   "module": "sha256-qarOSvQUV4BeKLRy/cz8gmgdxwbgM8zI0IcA3nRBPxM=",
+   "pom": "sha256-JGRuAZJVbkgzLgmnTUShPhO8ET2jZbQBRN+cNxMkYxg="
+  },
+  "io/micronaut#micronaut-core-reactive/5.1.6": {
+   "module": "sha256-t71kJVzvThpA+ZwZ4ZEnxeKvJX9azSW+Qn5P3zi6JOg=",
+   "pom": "sha256-A0M39jm5pS2cMLX6rFBczkgWZj/CmcTtl2TQpmi+1HE="
+  },
+  "io/micronaut#micronaut-core/5.1.10": {
+   "jar": "sha256-bjhPoFD9IMJYOLkyfoZ/jeHj4t552P1ZzzHu58ZkIaU=",
+   "module": "sha256-JMNg/8ipPiwR8apVKxgqd7DyatzL7kV6OUJfFLekoH0=",
+   "pom": "sha256-zzePvOfAkYywawp9dSjsKPUy/4enB7Accc9tZr7MMeM="
+  },
+  "io/micronaut#micronaut-core/5.1.6": {
+   "jar": "sha256-oCYBe6/IILQe7N8phVMsY2AN4YEP3Q1QVSMrRbL+k1A=",
+   "module": "sha256-Tlk+rtcb7qM3pAOy/hod8ggQwrXyVJXVrkYn8OYCl58=",
+   "pom": "sha256-zSzuCe5CmZACCmT0Ly/EDj3dUfSfwUxlQ2sRFi1F4ew="
+  },
+  "io/micronaut#micronaut-http/5.1.6": {
+   "jar": "sha256-nPeh+y1uZUA024rZdbf5zAHrY7juggcrTukYlRFVFMs=",
+   "module": "sha256-tiIpnAS63nTESR1WOJdEUgI34/FiHdOYwd7iOQcwAj8=",
+   "pom": "sha256-V2ZcZB04ZI8iHt5+kZy0DzxQeG/0lFKWKEsCXs9NEO4="
+  },
+  "io/micronaut#micronaut-inject-java/5.1.10": {
+   "jar": "sha256-9LGqVTYGYFrHTrdiJ1cTjapc8cTJ4emMRjh6hmcNGJ8=",
+   "module": "sha256-tN2UE5kK0QhmxiI/VKyj/jd8T9mgodUVb2fWfnqJrMY=",
+   "pom": "sha256-0bfno0oNUR3+cvRYTdXA1yniwc2uAWDeZEWvgDIy/fs="
+  },
+  "io/micronaut#micronaut-inject/5.1.10": {
+   "jar": "sha256-ZG6RgLaN2OA0PckaSWzbFtpLxnIYQidRm3IBQv6wmec=",
+   "module": "sha256-nX5LZTrb28xW/rK4xryc8bRw3ES9ywzwtMf3dXyrxpI=",
+   "pom": "sha256-XPCh+nGNpaLaGpRGirrjJmnQ3SIPWI3RJZZkTbIs6CQ="
+  },
+  "io/micronaut#micronaut-inject/5.1.6": {
+   "jar": "sha256-nEOyChI8zDA8F+yoCEn7i/G4S/Ok/m6kCebOuDje10s=",
+   "module": "sha256-TzkasilELBoW6Eiv0vXOK7O0VBjzgKOGPCSNstqiwIE=",
+   "pom": "sha256-7zLkUrZfQ/qH7+cauoNM4/MTyxwN553eqvEeVWfvyWE="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-annotations/2.1.0": {
+   "jar": "sha256-15Uax+kZXXaUli/7yreFCdEEB1rtB5eWd866Kwyddhc=",
+   "module": "sha256-UZYleU9aDDzGPcDQxae3DihV4x/zQ4eEsl1X1gV49Zw=",
+   "pom": "sha256-UfxIdrP2wbb2augsIOlGnQUIQFh4dAGfUfOiDzaUTvo="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-common/2.1.0": {
+   "jar": "sha256-g5peh504dHn0fuvvyX1oiv4G4otKjNoh7BIOov0euNU=",
+   "module": "sha256-Ix9V5sHvA7MTCJSZLVKgq/0QU5ohe++GJNnXhDCl1Io=",
+   "pom": "sha256-+hYrPk5xWizkJrqvRIIkjxrMEcF/rxCY681kqAGYCU8="
+  },
+  "io/micronaut/jsonschema#micronaut-json-schema-processor/2.1.0": {
+   "jar": "sha256-yuUOOm8QDPSMsUPqflXudTrj7fXRuGHFw8ZbL1mKiLI=",
+   "module": "sha256-kAKCrQgLJ8lISmCQGO3QU/5SZh4YDUj8MrT3qL9gIGM=",
+   "pom": "sha256-78c4trRn+AjjUxLcDH/n7YW+uFU8W7JJTy++qwgSOnQ="
+  },
+  "io/micronaut/sourcegen#micronaut-sourcegen-bom/2.0.0": {
+   "module": "sha256-rZitCciraxrk1FJSMh/wzxv5lXQlc9Yw1NPHIvJPykY=",
+   "pom": "sha256-bWpd17kPjpXl8N9jq86dlxDrizJ3ysvBt9207xAxC/Q="
   },
   "io/micronaut/sourcegen#micronaut-sourcegen-bom/2.0.0-RC4": {
    "module": "sha256-VgAwFTmtRjcLDmwI1VomKQAf2fat+yP+xdfTZBPlSD4=",
    "pom": "sha256-Vv4MtBOkrsH4lmFlX+H+4NqoucTvt3jDFFJwBo4V+Es="
   },
-  "io/micronaut/sourcegen#micronaut-sourcegen-bytecode-writer/2.0.0-RC4": {
-   "jar": "sha256-Y7kV1I8d5/95gM1FcCMnq/2h3qrJsKsrUkagID+MeQg=",
-   "module": "sha256-nqSNgTeJ5c7IcY4nCzpKbI5jbfbJ7f2NvzyMSYUoXGc=",
-   "pom": "sha256-oOq+O5elro2dCbwMkoXWY1Y6JJbRI1gTpjpF3a/Nnfs="
-  },
-  "io/micronaut/sourcegen#micronaut-sourcegen-model/2.0.0-RC4": {
-   "jar": "sha256-nDStr46JhllSxi6+AT7neHejQX8aB6IylIs3KMvTO9o=",
-   "module": "sha256-abwSJXZKzWjNKNiSrPyNiz/Pzjq+qFmkfmBJREUNMUs=",
-   "pom": "sha256-6Fy2wtY1KbwTw1u1JEsPNFgWLjfamBidubkwuisYdwQ="
+  "io/micronaut/sourcegen#micronaut-sourcegen-bytecode-writer/2.0.0": {
+   "jar": "sha256-a2mtgskC7jC1ta+wZQFn+H2gwhbj+BcW3crFaUWvSPc=",
+   "module": "sha256-QOsqVZwU51vR+fBAEdoAq4DzH0HnhrxLIzY3Le6cOVg=",
+   "pom": "sha256-C/k7axAsN4T7/CVcE64hUUwKS7JaTthliti+FCGxXQM="
   },
-  "io/netty#netty-bom/4.2.12.Final": {
-   "pom": "sha256-Sx6sh5HJMaM9ni+4wINDJVLPh0adtBm30kNBeONPBww="
+  "io/micronaut/sourcegen#micronaut-sourcegen-model/2.0.0": {
+   "jar": "sha256-fqW7J8tApEHREGz7vhqd/rma5YsSNuDEk+kDMUVU9lA=",
+   "module": "sha256-w9gtvUxtX0kqyqt5lUjR+4a921LqgjMOErhzE4ClRck=",
+   "pom": "sha256-CJTfsDiFpND7hhTqxu/xV1KF3w/QpE41kdQZEFoRz/o="
   },
   "io/netty#netty-bom/4.2.13.Final": {
    "pom": "sha256-Ua8kiRxINeMj5A2UFn+S5VdF50mA3VzogSX4xDvu7sQ="
   },
+  "io/netty#netty-bom/4.2.16.Final": {
+   "pom": "sha256-WdUPXJUeZFXEdP5SYbfYSyxUa5wfxzl2+yzWbbWEkzg="
+  },
   "io/projectreactor#reactor-core/3.7.12": {
    "jar": "sha256-R0+Uyr5f2oh3FHUh83x5HJXva0qd1Z5Ymm3cwhsNjjk=",
    "module": "sha256-ih9ZHRPYKCVKZ74MYP2RUM/peChuHD/gyjJtj0zt43Y=",
@@ -488,10 +494,6 @@
    "jar": "sha256-nrO1QEMDi8ERvw4VqPaYlSRPkuPCvCgAFYV4ynEfYRc=",
    "pom": "sha256-Kq9zGx348ZhSWMUgKnwcBhfw6ScVs11c1ILBgKq7BLU="
   },
-  "org/apache/groovy#groovy-bom/5.0.4": {
-   "module": "sha256-HslyzxmAv/g2b6bW0VPimiE7b2Vs6DHIZtKu0kZzcrQ=",
-   "pom": "sha256-9OFcmq8LR4OcfogcpOo/MFWk1Am/9CFx0C/IMRD9zts="
-  },
   "org/apache/groovy#groovy-bom/5.0.6": {
    "module": "sha256-WvAjs4vXBXsmj4en1c3XQnv4qOKVwzTKn5N8AbcsOdA=",
    "pom": "sha256-rV1LU+Fh5lN6/lfclqZgjLNols+3M8qpl+m+KNWatU4="
@@ -501,9 +503,9 @@
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.84": {
-   "jar": "sha256-ZNbFphIfzZJxUt0YLL7Tmv4P2mQalw2bzAycsYWLJzE=",
-   "pom": "sha256-znq7SpG6XSpz/fF6PfR2LjYFoDksx5g+8vGuFs04TMM="
+  "org/bouncycastle#bcprov-jdk18on/1.85": {
+   "jar": "sha256-IK8mv2Bgu4AFzCOJkWgSweDpmNxI0s7XExuJRhtUz/c=",
+   "pom": "sha256-pI6XjWskwYPEgy9cSdccH4QVa5nG+ppBCq+zc6JUvnw="
   },
   "org/checkerframework#checker-qual/3.53.0": {
    "jar": "sha256-fKACgV2S+teelms3XC7nsrS/lTAkvJpdXgxZ3xP/Wvg=",
@@ -516,10 +518,10 @@
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
-  "org/graalvm/buildtools#junit-platform-native/1.1.4": {
-   "jar": "sha256-awt9Zk7WMDhj4kgUEWWMZEuwRNqKypkWAPNjIZW9U2A=",
-   "module": "sha256-1cQqHZkROq4o/V8T9pRZAcaK493smv35dbZmU92iSYk=",
-   "pom": "sha256-lZyCqHco7Hxe4I/Co5dBfN34LmCO/rnjMoriPPWKNhI="
+  "org/graalvm/buildtools#junit-platform-native/1.1.6": {
+   "jar": "sha256-yVE40BS7nCXHCRPwmC1dKfwIgcln7upCKFwx1kd01lc=",
+   "module": "sha256-H+5AK5fdm2ky/vz66ikG3vA7VUviNBUQ41wewQ5RsUM=",
+   "pom": "sha256-xJITJCk5d3G7s8Z+KLXU64ZuZVeq2AQa8jtsMzA8tfE="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
@@ -533,9 +535,6 @@
    "jar": "sha256-1D+qszfzaY6NrOZSXSzXwq66ewNZOEhYZBZP5wLnM70=",
    "pom": "sha256-UttpIUdRA18/LYUvJDCC5x566wenFs2eCHskuYJ6Uio="
   },
-  "org/jetbrains/kotlin#kotlin-bom/2.3.20": {
-   "pom": "sha256-/Xh6DvTZY/qdKlGniMoyLNO3F8sDrPnZ5BlNZ21cwS8="
-  },
   "org/jetbrains/kotlin#kotlin-bom/2.3.21": {
    "pom": "sha256-lQcEutBMUUNlbPyh0sV08l/K2crDOQWrIqV+n997/Yg="
   },
@@ -627,6 +626,10 @@
    "jar": "sha256-YwkZKSRr66hrX7KwIKb10G4BaTqWC1ilmVnIcTZnmRw=",
    "pom": "sha256-0ri51knL28+yHpHLU7TaRt000i11eo+IwdFlADD4IOs="
   },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.0": {
+   "module": "sha256-3PvI6L8yzWen763ZHTEVK86YcJEdbsUIePT9tuA+cOI=",
+   "pom": "sha256-E05IwXeWwcECfsvmyfHHXHkvU1mHq4nh4d2kP4w2b14="
+  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.2.21": {
    "jar": "sha256-ZVij0jPaVqIJNLMhWfnbX4btWBbvCY94osIj3Gq7ed0=",
    "module": "sha256-v7xlfd06jjfkyK1BeWjV6wsLFxyfzkj5YsKtMu5DTCE=",
@@ -701,70 +704,66 @@
    "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
    "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
   },
-  "org/junit#junit-bom/5.13.4": {
-   "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
-   "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
-  },
-  "org/junit#junit-bom/5.14.1": {
-   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
-   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
-  },
   "org/junit#junit-bom/5.14.2": {
    "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
    "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
   },
+  "org/junit#junit-bom/5.14.3": {
+   "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
+   "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
+  },
   "org/junit#junit-bom/6.0.3": {
    "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
    "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
   },
-  "org/junit#junit-bom/6.1.0": {
-   "module": "sha256-SCB/lc3sO/tc5sy/GNUqzlHoFfIRBp3BbgKDslWmTZo=",
-   "pom": "sha256-97Zl5dVzsBr21DTT0kUKpbdBtoPz8QFy8etEo9DQrAw="
-  },
-  "org/junit/jupiter#junit-jupiter-api/6.1.0": {
-   "jar": "sha256-UPl+uADC6Ij6ojegb1oO9EX67VVn+ZTawMK50niprSA=",
-   "module": "sha256-HQFsKC2GuCGvWz2zd7cJrZI4tUyJSzMjzRsj6lMSl9Y=",
-   "pom": "sha256-000J8MyNqqQOMC26REEyf8BF+gvV39qC0ho3IBj3i4c="
-  },
-  "org/junit/jupiter#junit-jupiter-engine/6.1.0": {
-   "jar": "sha256-6nB7lkcIRhmg/JEc77JQN1QNWLKAD46tH8aiuvWLHaU=",
-   "module": "sha256-qxcPpDeU24cKcgzDt6LWdi3MRXcyjv2vizCOaNLH79E=",
-   "pom": "sha256-h+13EyLIt6c55oZct+WGTqwoj9IL1qP8Vjtiov8sSVo="
-  },
-  "org/junit/jupiter#junit-jupiter-params/6.1.0": {
-   "jar": "sha256-uYfuoyBRhadvNlmjnmdQPLe2gti3vgO+S5+StxDw7sA=",
-   "module": "sha256-evPVYvC8fWUmA2HlcT5vzVVQuZcqGA1vxM2itoJM4pc=",
-   "pom": "sha256-ZOXfB1ZYuUmh2lSyEp6jHOY87fodJTEHWgBxlJnOwEY="
-  },
-  "org/junit/jupiter#junit-jupiter/6.1.0": {
-   "jar": "sha256-pOQgtcboFwMjtMXJeuNbyg1iC+n5z+NwBoIPU5MfJ6M=",
-   "module": "sha256-Kl2tWs4texVUiGguY6LrDxS7YA+fbx+75B3QGylMZ0g=",
-   "pom": "sha256-Rme8comEZvz6eQGJJmuiXGtmrV4WpOVgJgM5euWn4q0="
-  },
-  "org/junit/platform#junit-platform-commons/6.1.0": {
-   "jar": "sha256-HZBGqxfsftr7C8eUXS5Z1xgP/08oxzS4I7UQAedp9xs=",
-   "module": "sha256-eVv++8OD8DMoadK4AUJSK65GKjkFu6ntSbe8NcQf64A=",
-   "pom": "sha256-yRmWB2BYBu8YXQT9RpVRsrShUQos6twHTbRBvXf23TY="
-  },
-  "org/junit/platform#junit-platform-console/6.1.0": {
-   "jar": "sha256-cV8uVNOeAu3XbDPpNDQcBWJ2mVXprXaCiYYj5zSFpyk=",
-   "module": "sha256-obRGaDj076z3f8NAAbDnxSjTZdzMGW0zY1QoLmvVPo8=",
-   "pom": "sha256-ODuHmTEMX+hxRcdwAJLsq0DlIOtPTZSC3NlhkiqkFhU="
-  },
-  "org/junit/platform#junit-platform-engine/6.1.0": {
-   "jar": "sha256-P7a+dsJqsPlP4ITj/Qo54dJeIhKZKaYbKb2AoFK5PqU=",
-   "module": "sha256-OnbyFfpzfJbOlycTqva0UYePpzOVX/IbDNao+I3LIhI=",
-   "pom": "sha256-NgVWdVmFVdSVuvtVezXukYzbF2pnUxALABtO7thfJsU="
-  },
-  "org/junit/platform#junit-platform-launcher/6.1.0": {
-   "jar": "sha256-CZXm7SRNZhlsvaAZ4vh5UE0LSJce2unMPepGobMcA3c=",
-   "module": "sha256-f4PRJdcb5Z4JVD1LUGn6h9jKchyqQ9FKq+gm+x2xuME=",
-   "pom": "sha256-on93QpSA4V22Cwlf21lfULa6VylfIqXCZEuo1BitM54="
-  },
-  "org/junit/platform#junit-platform-reporting/6.1.0": {
-   "jar": "sha256-a86yu3Wlsyd0vqp8UgIBuGNGPPki8vKwtkkqhQrwaos=",
-   "module": "sha256-HobUo5++HvkQt6CVbojmWmpXWXTQDzI5cT+5YlYIrts=",
-   "pom": "sha256-y0RrbNMT/taDX15Xub4mmC5t9ppLwjBccgZqKijXZ+8="
+  "org/junit#junit-bom/6.1.2": {
+   "module": "sha256-Wc4IX9W359LEsyupmjo+Hv/0F5kZ8enWbC3m7ndVZHg=",
+   "pom": "sha256-m21qb6grPXYEiVXguweD1kx+dHEcUfG13Pw+zN0wO+I="
+  },
+  "org/junit/jupiter#junit-jupiter-api/6.1.2": {
+   "jar": "sha256-5geUt9lOA8S8ocCDPPyhh2LaXqrAphsWKBy7twgQPkw=",
+   "module": "sha256-Kc96toQDnW8gsUtZ7It7+cVfYMXslKzcW7/JUqxlPQk=",
+   "pom": "sha256-DZsz2wywdKOwfwWtfN4FEU+BJvpDPVmSpwcxV/Ak5BQ="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/6.1.2": {
+   "jar": "sha256-VyJ84onthKsgUTaZfS5RF/bMaVoWt+I11Z9wzfM8PXo=",
+   "module": "sha256-imOatwugInS8Xd5PGAdown4w76QeLXF57Wr4RiwyH2s=",
+   "pom": "sha256-gVNQD2Wd3ltndY74x1KgmiWgdkKE6z7Dwipp7OiGcrw="
+  },
+  "org/junit/jupiter#junit-jupiter-params/6.1.2": {
+   "jar": "sha256-we0hZPa6OIUYdXs48hnb41CsCYr80SbLy9Ylb7mWZq4=",
+   "module": "sha256-QQo+WUk5AQc1Y/T0iv9/huWzpdSXZoZNlrrtYmvdLpI=",
+   "pom": "sha256-yhlnj3hFczdPrizy5XowZBaIYlJ6fpuNTIwwIwgz004="
+  },
+  "org/junit/jupiter#junit-jupiter/6.1.2": {
+   "jar": "sha256-Knh3GWVzodMvpyYxPe/93i6QzKdkZH5gUJMCCwiXNhY=",
+   "module": "sha256-Hp9TxJEn2pLPRqpgSXEzznPC/JP592xeYZCV6QQ54pg=",
+   "pom": "sha256-eC8VjmSKp41MLTEe7E5KKNrg0h3MBaUEABvvGRfYxl8="
+  },
+  "org/junit/platform#junit-platform-commons/6.1.2": {
+   "jar": "sha256-IEiUwDnTIXQ+4R59Hcg2AXDXxkOR++oSEReKZFwzqSo=",
+   "module": "sha256-WMrZ2JsGLfLPoE3s+8nmU4pFTLV/VrIdYt/AhKn6sc0=",
+   "pom": "sha256-J8XmCWAs58lLpvfrbirUsR9eGz4oKiWFeENUhf4FJdc="
+  },
+  "org/junit/platform#junit-platform-console/6.1.2": {
+   "jar": "sha256-VzWoQPm2eSlqj817VBhcqQOilQP9iVLfY7ug8nMH9Cc=",
+   "module": "sha256-fWKoXwCC15MPeTL4n6Rl0VbbaQWM9S1HnhSp/cSPxk4=",
+   "pom": "sha256-AiwjE31eAhNFKrnCWyCFu/wauKNyCqRtSeobxLCZuTM="
+  },
+  "org/junit/platform#junit-platform-engine/6.1.2": {
+   "jar": "sha256-SE6QgohGrWuI7+Imtv4BSnWUGzKyJukU2ad1iAL0b5E=",
+   "module": "sha256-MRGEHjdZrLbJbpVz0gyARDqQUCGkKs6J7+3ghrNUlTU=",
+   "pom": "sha256-t+DIvNyMk1s2MF85Je6ZCK8KwdfN/zITSCToJxITpec="
+  },
+  "org/junit/platform#junit-platform-launcher/6.1.2": {
+   "jar": "sha256-hYGXISwbKswlfJ7sm0UKMZI8YcG8YeZqzwBX1Xu+V3o=",
+   "module": "sha256-p3cFlL2irKTgAw27N+5QZnYNcZs+QGJ+vlIYnFCqSfc=",
+   "pom": "sha256-8BSc2hdLfzcQBYJrbvov5QQp5Hs9FifL6SKXmo+Jv1s="
+  },
+  "org/junit/platform#junit-platform-reporting/6.1.2": {
+   "jar": "sha256-YXBlEjguHXGi5CUkbkOAB2yQi0aYu+CRSAYb3Cs04ko=",
+   "module": "sha256-1sSIioAgHjzO3AuBALeWx4ua4v9PqsTNqwe9N3//JRs=",
+   "pom": "sha256-Fu88d7RGxSAn7Qf6/7F+33zjPb7AUFO0YDRoHU0/OF0="
   },
   "org/opentest4j#opentest4j/1.3.0": {
    "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
@@ -830,25 +829,28 @@
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
   },
-  "org/xerial#sqlite-jdbc/3.53.1.0": {
-   "jar": "sha256-KKzuz8yVNWRb0Z+piDhXA8e4mYLBUGpoVfWUK0Ay7KY=",
-   "pom": "sha256-lwYjDFkjTyp0poFWvg4Ye7HJuJu5uSRvy+igLiFQgQM="
+  "org/xerial#sqlite-jdbc/3.53.2.1": {
+   "jar": "sha256-9V5AXtltX/5ingW3tRsFnhx9ZFJ8DMkKly+6wGcwzME=",
+   "pom": "sha256-J9BAzxQg523Fss4Pizg7rinjpObwMjROnrBtcxtBJ44="
   },
-  "tools/jackson#jackson-base/3.1.3": {
-   "pom": "sha256-M4J2vKjCLBfdyIhDyV1YQnTHvFIR0m1aLo0yzV+D+PI="
+  "tools/jackson#jackson-base/3.1.4": {
+   "pom": "sha256-fZGrdBvITsjqRhIwgROkBPRd1xuRQzmF3SxMeErwVHk="
   },
   "tools/jackson#jackson-bom/3.1.3": {
    "pom": "sha256-9aDcUnRCPNLH+McXoAG6ttstsNhAFT42JevJ3pWM804="
   },
-  "tools/jackson/core#jackson-core/3.1.3": {
-   "jar": "sha256-6F3tJfddjavveqCfwVXvYW8Kl+lr72YV96eADCp2xu8=",
-   "module": "sha256-wLkCEBQsEYaXC2kYu5CaNYBgdj90eizpfp0q3hPYBnQ=",
-   "pom": "sha256-jHa/0hRqfSDDjZfj3DhlgR0aVeKY7AdXJEcWo0lBQls="
+  "tools/jackson#jackson-bom/3.1.4": {
+   "pom": "sha256-LDuEZyWVFPJJQewb1DhjxhKQRfZTrQamcAJaqEgekE4="
+  },
+  "tools/jackson/core#jackson-core/3.1.4": {
+   "jar": "sha256-O9oc1u/wqNR738rq58K9UxHWyO1JTvXz5RApu0Sqm98=",
+   "module": "sha256-t/NF4XpYsftSDAuQZyDzpMvBXRyYv6FDvArcO+C6p1k=",
+   "pom": "sha256-2GpjpOxPevlSwYut5dXMIPSHMD0GZbPtS8bABzxzRXE="
   },
-  "tools/jackson/core#jackson-databind/3.1.3": {
-   "jar": "sha256-rt3yRi1Hg6Gxb2/x4kJYKnbt2czWm2tjhpBcZaTsYHc=",
-   "module": "sha256-gIsco9hZZK4LF2cd2oLRA4nisIw0VihOjQuew5+Sl3E=",
-   "pom": "sha256-lHy/Pv9RkmVG1EqgddXxtM8uL5o4UkqJLZWpJPU4W+8="
+  "tools/jackson/core#jackson-databind/3.1.4": {
+   "jar": "sha256-FANL/fOStuvsG0u2wd4p1gTwqpclElmhnV8Zr4cZuyA=",
+   "module": "sha256-ZoAHTAVpGtIDrwTR75vofiBRIUuPBWTf2qyg169/qqA=",
+   "pom": "sha256-BXInoHzUStFT+ofbvYIqWJzAb19dIvuJIYkB1kuM7KQ="
   }
  }
 }
diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
index a64a6a045f6e..20e92964728e 100644
--- a/pkgs/by-name/si/signal-cli/libsignal-jni.nix
+++ b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-jni";
-  version = "0.96.3";
+  version = "0.99.1";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FOppsfocUvUfWa6AfBPOxAnntGJkzTbnPwqMzzbHnWQ=";
+    hash = "sha256-5xy1sZA9kcDjNw+iHiTtSNM0mvxtD+/LmJkTAAdCis4=";
   };
 
-  cargoHash = "sha256-wsXlCpNwO+E6rVNaD2R51Mi0sZUv2lhllGxDxzyptYA=";
+  cargoHash = "sha256-EkGgeS3H+QqxkkmQI+4s2yPCXXNL1rHPlEkjrF8Qj3E=";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index c375bdaf5de4..0e8d93d5c7e6 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "signal-cli";
-  version = "0.14.6";
+  version = "0.14.7";
 
   src = fetchFromGitHub {
     owner = "AsamK";
     repo = "signal-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VJ+/0CvfgtE6VHFeTLKAswTWrnyAL7AYrfCYVJpXDaE=";
+    hash = "sha256-r8m/0NIoUxah0vtRPRj7Zce9Gzhu9cpWLYPz42s+9qY=";
   };
 
   nativeBuildInputs = [
