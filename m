From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ed-odyssey-materials-helper: 3.7.0 -> 3.13.11
Date: Mon, 06 Jul 2026 16:43:34 +0000
Message-ID: <539010.patch.7f1689b4b506@nixpkgs.nixlore.dev>
In-Reply-To: <539010@nixpkgs.nixlore.dev>
References: <539010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539010/commits/7f1689b4b506897c2abc9b3fa9fb133a05a1ecdd
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ed/ed-odyssey-materials-helper/deps.json  | 884 ++++++++++++------
 .../disable-broken-features.patch             |  43 +-
 .../ed-odyssey-materials-helper/package.nix   |  11 +-
 3 files changed, 662 insertions(+), 276 deletions(-)

diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json b/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
index fc4393bc0200..c76845330517 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
@@ -1,12 +1,6 @@
 {
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
- "https://jitpack.io": {
-  "com/github/wille#oslib/d6ee6549bb": {
-   "jar": "sha256-gsLPIH1GGImqdghCGBWtZM5PNgUlvfBanhKlQOarw3w=",
-   "pom": "sha256-7wF38tn4fbnw0w7dQy2wLlhqHejMkVb8HcZRgvDh5oA="
-  }
- },
  "https://plugins.gradle.org/m2": {
   "com/cedarsoftware#json-io/4.14.1": {
    "jar": "sha256-UY3ynWhbHfjcpYCfEr9udnDY280SKAt/z5mjWNRs/fw=",
@@ -111,16 +105,21 @@
    "jar": "sha256-a9QQVOJuuuiLDaWNxj7BEKcO+tXxLYcESTRwx8VJcZA=",
    "pom": "sha256-uFQ5wq04pYG40n+nWy+zC3HN4dT8A8ZE4yMvhN8kWqE="
   },
-  "io/freefair/gradle#lombok-plugin/9.2.0": {
-   "jar": "sha256-5xNJEu4+fzTSO1yNAmwfoJ/slcWthrjq8/+YbLZi7o0=",
-   "module": "sha256-F1FR52j8fEhIhCwrdQVDa+Cs7fgekT3/2+HaYwkB+Y4=",
-   "pom": "sha256-jQ/6lxcN0WPP5ZsFI265FpT7qK+o/x8vtcfCRWBhRts="
+  "io/ebean#ebean-gradle-plugin/17.5.0": {
+   "jar": "sha256-+fAXHhhxJe2Y3IGM1MOc4xqkG7Zw6/F8ljPjgYCI4cs=",
+   "module": "sha256-qaNS3wrCmP8OfG/fmaQufOdsHNWotDmHfQKBFvoYWIw=",
+   "pom": "sha256-4f3DrqyyzwYyQvduHmH1BENpZkscW9fRQcFUyvOm2p0="
   },
-  "io/freefair/jsass-java#io.freefair.jsass-java.gradle.plugin/6.5.0.2": {
-   "pom": "sha256-hoEYwHzaHj3q/o0bF3HzOgyN0lEIEAu/pjFl3hzTvmg="
+  "io/ebean#io.ebean.gradle.plugin/17.5.0": {
+   "pom": "sha256-BVVYMb7jKolPaH0mvXZbsTy0DgDLeXBdbn+pU323SKQ="
   },
-  "io/freefair/lombok#io.freefair.lombok.gradle.plugin/9.2.0": {
-   "pom": "sha256-TGp8tutFrnTaIQWDG/Z9/hZkSkwLbfrKWc1DNV/0zBM="
+  "io/freefair/gradle#lombok-plugin/9.5.0": {
+   "jar": "sha256-wzhmNBvOdKNj95jouIlcUkAec2Y22XxI7nwe37eLOBw=",
+   "module": "sha256-YMC1p9uDDrsXlXgwQix4YJJLBt36cPWS0jL9TWnicGI=",
+   "pom": "sha256-ZTs8WkK0fX/9rN4L0c55bjWUBbCaSuISF3qBud+3aYg="
+  },
+  "io/freefair/lombok#io.freefair.lombok.gradle.plugin/9.5.0": {
+   "pom": "sha256-VctE1czYHztX23WKglDn2Gbe0LHf2IEIoEhhJbhXr68="
   },
   "jakarta/json/bind#jakarta.json.bind-api/2.0.0": {
    "jar": "sha256-peYGtYiLQStIkHrWiLNN/k4wroGJxvJ8wEkbjzwDYoc=",
@@ -263,13 +262,13 @@
    "jar": "sha256-2lq/QtpGBMWnvKOJVq9unW8ZbZttTLfqvuT0gLWA1QU=",
    "pom": "sha256-qoJN6gLaJ4G7a4PhqIChchDewAtdHCWSBuKIFKEJnog="
   },
-  "org/beryx#badass-jlink-plugin/3.2.1": {
-   "jar": "sha256-bArtr/xRR7/gMI1+Ksn6ZEK5odgieegguqq2Rp6d6kk=",
-   "module": "sha256-yNTtqq9WRSq++JTsxFNaebz01nWbe0ei8KwyoeTR6A4=",
-   "pom": "sha256-AP5U4mGl7w2XTqOnuYgoyV9WOQJpM/P4h4MaATceAmM="
+  "org/beryx#badass-jlink-plugin/4.0.0": {
+   "jar": "sha256-xHUVV3sKt2tEv0pCT2nqYSZzqpabtzKDbri4BmOTusQ=",
+   "module": "sha256-lDf1JWSIKwmXgitUaQM44qwZ5dbISxgdqEquzPphK2o=",
+   "pom": "sha256-QJ9mev20NgY9i4nxnWrkWzOEuU6BWXblw3qzZJPKgSc="
   },
-  "org/beryx/jlink#org.beryx.jlink.gradle.plugin/3.2.1": {
-   "pom": "sha256-WDsyl9x6uWkPafqKlLlTVha8fdmBrlhW0TzdzeTNjKQ="
+  "org/beryx/jlink#org.beryx.jlink.gradle.plugin/4.0.0": {
+   "pom": "sha256-CLbhRc6ZkoxyLJkrkcnmx93x4BrHZEVjNuM20/z7YbQ="
   },
   "org/bouncycastle#bcpkix-lts8on/2.73.9": {
    "jar": "sha256-1bYV5Zh7H5lqiMTUcSc0hyYyeaQoJqoQ+v1qZyrBW4A=",
@@ -384,117 +383,126 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
+  "ar/com/hjg#pngj/2.1.0": {
+   "jar": "sha256-5rdi8V5IkReN3ddOTVcxj1GM4ngAASnvpB+FQQsTLMw=",
+   "pom": "sha256-gHF9YkhCVoQ7oSIbby74Z6zRxRWggxHa1Ie3JyaFu0U="
+  },
   "biz/aQute/bnd#biz.aQute.bnd.annotation/7.1.0": {
    "jar": "sha256-9pwt46aVwRPRJayAU8kqaAo86dAuolhFCVzy1GJqdmM=",
    "pom": "sha256-WCLfSRg9+SK6Wa53Oi2Mzrhq4eIPQfGYcxMd0YJJT3o="
   },
-  "ch/qos/logback#logback-classic/1.5.32": {
-   "jar": "sha256-LUz1ktt4vi3k1hQENML+wXDcsWoJ6Mi3sgfb9eMbhIo=",
-   "pom": "sha256-0jsnLnBXYPg1cRB2RB5qipsS7QkA4bphigzWvPehYmo="
+  "ch/qos/logback#logback-classic/1.5.34": {
+   "jar": "sha256-tl4FB2pcGq22WbT+S8X+4xyybNcDkCkusD5KeiTP8Q8=",
+   "pom": "sha256-ZjA96nM+qfLnDRt2h/NvlUrAO6xu4Ec5b3YPpOBZ9hE="
   },
-  "ch/qos/logback#logback-core/1.5.32": {
-   "jar": "sha256-apBNV3jQ42GpaS+cvmixsGIK4PPtouwu0JECdVvwNsQ=",
-   "pom": "sha256-Hzk8RBRFhWm1O1LrMpe/6GGwAGb1nW0rq/In62XaP7g="
+  "ch/qos/logback#logback-core/1.5.34": {
+   "jar": "sha256-Qu2iZMDGUMK+xZ5mFRqItwioZj3BtJ14ggLVPni4yq4=",
+   "pom": "sha256-UjCi823P4Z0xA1HHw3Lt9Xzf3nhSf6OaxF9ueqhgL5U="
   },
-  "ch/qos/logback#logback-parent/1.5.32": {
-   "pom": "sha256-Cyy+YG4Jm4sADCr14AeTb7OVXQzl5rsIbamyPUjFa6w="
+  "ch/qos/logback#logback-parent/1.5.34": {
+   "pom": "sha256-207/wzzLxkWHPkeqZqg3vinJY/9+ZXFyjHPXL7zD3vc="
   },
   "com/fasterxml#classmate/1.7.1": {
    "jar": "sha256-zDKZ5d9PwkGA5pR3yJDQfTjbed0t7MDvIOdKmGiXwKE=",
    "pom": "sha256-z4m9p/hn2IUOK5Ma8VEcCXX2obhVB6oL/0F5ZQHHpkI="
   },
-  "com/fasterxml#oss-parent/30": {
-   "pom": "sha256-0OJUZlIJgf9X7K29yUA00dFpA7kulQvp+dQkQcWU+fA="
-  },
   "com/fasterxml#oss-parent/68": {
    "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
+  "com/fasterxml#oss-parent/69": {
+   "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
+  },
   "com/fasterxml#oss-parent/73": {
    "pom": "sha256-SG2NomL0LJwA8+fP/xRxRzNHz8ae3X8GT8lxlN4p1m4="
   },
   "com/fasterxml#oss-parent/75": {
    "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
+  "com/fasterxml#oss-parent/79": {
+   "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
+  },
   "com/fasterxml/jackson#jackson-base/2.21.0": {
    "pom": "sha256-3Ohqkmt2uojZPStl0y2sJSnOhkCXy9d4CPW7YEbI64s="
   },
-  "com/fasterxml/jackson#jackson-base/2.21.2": {
-   "pom": "sha256-OMeJjHY7iZH/+9dpRZly4Bdr8MUFxzlRjHD3xX0W7tc="
+  "com/fasterxml/jackson#jackson-base/2.22.0": {
+   "pom": "sha256-JSCeuNzVprRyMLP8EZzxwDgB9pg7lSliS37/aBPwFyY="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.1": {
-   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  "com/fasterxml/jackson#jackson-bom/2.19.2": {
+   "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
   "com/fasterxml/jackson#jackson-bom/2.21.0": {
    "pom": "sha256-KLBsTl9RMwxPztKzvWGUGIz9I3Bo6hflkhORZFN3If8="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.2": {
-   "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.9.4": {
-   "pom": "sha256-ez/Ek1+/U/x5ypo75e1NLIL8pMU/hF0+EzgpMTic4CE="
+  "com/fasterxml/jackson#jackson-bom/2.22.0": {
+   "pom": "sha256-Yx1zbVKdGb+iUFTYuaRCZFh72NJEmuisGMcfDvLS8kQ="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19.2": {
-   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
+  "com/fasterxml/jackson#jackson-parent/2.19.3": {
+   "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
-  "com/fasterxml/jackson#jackson-parent/2.9.1": {
-   "pom": "sha256-fATwKdKA+7gnTnUCHckPObLGIv40mdrwf8NQgcLZ2f8="
+  "com/fasterxml/jackson#jackson-parent/2.22": {
+   "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
   },
   "com/fasterxml/jackson/core#jackson-annotations/2.21": {
    "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
+  "com/fasterxml/jackson/core#jackson-annotations/2.22": {
+   "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
+   "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
+   "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
+  },
   "com/fasterxml/jackson/core#jackson-core/2.21.0": {
    "jar": "sha256-4iYEvNmyTkYtXfECAHywbh7YEehvHOYIHKYvOF8tuHs=",
    "module": "sha256-5l6JWHmz/4XewbsriWZJbAHGzU/C7Jr426h4gpeEKwY=",
    "pom": "sha256-oK3Z0hmBbU2lCgPWKuISIjKTiIIsuKrItas9CvFqp9Y="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.21.2": {
-   "jar": "sha256-EuhlWxACZ7RNDxTQGx9QgqUQXmFhdNxDB74adh6SQHs=",
-   "module": "sha256-mO7k69IcgrUmtDiIjgOta245Zvxucizk433UWQ0+Sic=",
-   "pom": "sha256-urDlWZZJzLWrIanPnS5XGS3h5I5tI1JNwlPWL8c8ljQ="
+  "com/fasterxml/jackson/core#jackson-core/2.22.0": {
+   "jar": "sha256-0ujdTfHg9ht4bqBnkvW/QjXYJ48Vjzvm6ZfpVZMcDJg=",
+   "module": "sha256-YIIVtvFyn7S4gI73UdJki62kTgivii0JzOI5UFeV7l8=",
+   "pom": "sha256-WqFPSdI2n4hbfD3D6oLoqtscCTZ26GCIPmiHFQ5z0/Q="
   },
   "com/fasterxml/jackson/core#jackson-databind/2.21.0": {
    "jar": "sha256-AFeBfuQLxxVEBy3Co7pXXvkdzlOi2HSJvekcBfOiJiE=",
    "module": "sha256-1IfT9FkCvL8TzXLLaHBVC5Z2lr9P8OfPjS4rBCtFzG0=",
    "pom": "sha256-3GtWyKkD2LUSeRGDpoZ2mjUXJb1K+410rnASzm8HQLM="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.2": {
-   "jar": "sha256-jJgvAfFI2AXwqqwjOQESRHV+DffG/4lR8vo/QzuO2Ek=",
-   "module": "sha256-qODdfyv9PgmoyLc0nGEFb96cuGL4ZOvG8jGT5fYIXzg=",
-   "pom": "sha256-z44OzcNfAtoG4n9BV2ALqddknFJy5Na3le8qQvBwomI="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.0": {
+   "jar": "sha256-NSCgNR8pRpnj4bejfHpyav2B4aia5wKsfUf/NH/S7L8=",
+   "module": "sha256-McdjazHtpftn3FUh4gHzyV2WiWX+YMECdW4xmy0YD28=",
+   "pom": "sha256-dryzSDZ2c9C158+siWGxi9AIGrPBUaFui+UiEL7CMTY="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.0": {
    "jar": "sha256-XRhFeRRHgMOJYqX0de0kheiinzbMWcojcTWxnptkJCA=",
    "module": "sha256-RGvZj4UAOzk+/h4PeGYkN8zme+aQofpXRIk4PJDsmAc=",
    "pom": "sha256-HQ+AsgUVCcI7UoFDEeBk+FwEW4wm3MXWKFyYH8lHp0U="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.2": {
-   "jar": "sha256-0lVRgS+gwU83yrqpQB5j6tzqQs42MRGDr1Yi1byKG8c=",
-   "module": "sha256-Nbv6GN5I02+t9tOAcCICiJ27gVOEFFHTiTs/tZhUkCQ=",
-   "pom": "sha256-sUrUxGmsJiW4G4TTD/2hSKF0QiUI+DfHIbgIDfqfkYI="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.0": {
+   "jar": "sha256-vNv5ScnVvegj0USxcHqxN8eGbzLe5Yh6wl+jBJZTwIs=",
+   "module": "sha256-ZTcXAr8d8cXKABslmhZtVDWTANYsjIPli2qzb084oY8=",
+   "pom": "sha256-FOSjqe2qtj38ImQMmJSdvZ6OvCzJBr6wvSpNqsU+vVw="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.0": {
    "pom": "sha256-pIBxUDnBwFibVkxlxCSgnlgZniSxnPwBI+PoMa2h+B0="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.2": {
-   "pom": "sha256-Z6nrQDTygtv09Ht5iBKUG+OJxgFLCdz02MJMp42fPpU="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.0": {
+   "pom": "sha256-WaZfMuW/aY6i89RizK4XEqNR4VEJgiAIi5wzLyNpjMw="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.21.2": {
-   "jar": "sha256-5YG78/xWItFrVzZt1B4Q/FaSH7ICh53i70h/h92bMOc=",
-   "module": "sha256-MkCHqNbUxkhBqe1R7t3lhw8xQnR2wG1QGxTWcRjSZb4=",
-   "pom": "sha256-kS6F4iGHClCQbJcISkQrJTwJfpbZ8y/Xwk7/XOyAxCs="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.22.0": {
+   "jar": "sha256-8QUe0JOKpe23VnqxnCx+H63lj3+61D2Zp0y1BjicGsU=",
+   "module": "sha256-zAv6LYkj7zRkdgcZUMH0IOs0+QGUJYrmdvTWulPWZ7c=",
+   "pom": "sha256-ZHIAPYEai1/hWmp0yxYiglhaFzue6U4BbYn2KhE9Ux8="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.2": {
-   "jar": "sha256-oIPVfNHEoo/vzGvQcXQHeet/wcIqPBtARRtUd8RD8C8=",
-   "module": "sha256-OWVxUJp9tlv6x3emWatjRdujgYbax/yrWuizVVOYy94=",
-   "pom": "sha256-0Fd4iCjfgV6Y4BjJsAQBoR4boyctNNmEdqc2rG2X734="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.0": {
+   "jar": "sha256-yLP1aFVSPtfq5oXKKS0tvpf/IgWt8v6RoHWePuB1TUw=",
+   "module": "sha256-23MyjrwA9Z0hzyKzS2O0i0CMtoX8Iih0lszyewul+z0=",
+   "pom": "sha256-DekC1FGLtdtaO+KWeRHkmbPKRiyweE/h9HcXa2uCB3I="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.2": {
-   "pom": "sha256-T0KMISebw0vUTVHCeWdB53r9f523/0qTGkPHsBocRZU="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.0": {
+   "pom": "sha256-inDeHu8ntNOzDZ5gLQQF8lBJ94o26BtHbF6gjk+YSGo="
   },
   "com/github/jai-imageio#jai-imageio-core/1.4.0": {
    "jar": "sha256-itPGjp7/+xCsh/+LxYmt9ksEpynFGUwHnv0GQ2B/1yo=",
@@ -515,6 +523,10 @@
    "jar": "sha256-rZWwi4u/nX0X5eAIFImPojMk8yvFti8aN4AealbOAHk=",
    "pom": "sha256-Ny4ZrFGNWM5atVPKgDiMf+mSDFVU0TYtGGRabdvF0SY="
   },
+  "com/github/wendykierp#JTransforms/3.1": {
+   "jar": "sha256-2d/6Pid5MEDcy5ewVNlSZ99G5mnDlr8cpPOwhQabwtU=",
+   "pom": "sha256-lrWRq517j7FFnPq0Mo/XSwI/G+7ecE1Wuk7PlF70Wrc="
+  },
   "com/google/code/findbugs#annotations/3.0.1u2": {
    "jar": "sha256-rMDSwGvnDpCU1wzQXf+gd3Ncj50ahw6v2hMLBZJSggA=",
    "pom": "sha256-46APlR6R9rw56yfU6NWQqw+jeUjBAp/qSe8PF2gpRuU="
@@ -526,10 +538,16 @@
   "com/google/code/gson#gson-parent/2.13.2": {
    "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
   },
+  "com/google/code/gson#gson-parent/2.8.9": {
+   "pom": "sha256-sW4CbmNCfBlyrQ/GhwPsN5sVduQRuknDL6mjGrC7z/s="
+  },
   "com/google/code/gson#gson/2.13.2": {
    "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
    "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
   },
+  "com/google/code/gson#gson/2.8.9": {
+   "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
+  },
   "com/google/code/javaparser#javaparser/1.0.11": {
    "jar": "sha256-07/l/m/qZK8XuRm58nlY9cMvmRJbuAjMgtEFW5lZfYI=",
    "pom": "sha256-3X6lRUWd+GeIiSwv+0ZTXflvVyvAumeVHm5WY4mxSwA="
@@ -538,9 +556,16 @@
    "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
    "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
   },
+  "com/google/errorprone#error_prone_annotations/2.47.0": {
+   "jar": "sha256-U2S8byLnLpgZXkBqWNO6HAn/oR3qBylZLLhw3C3kBW0=",
+   "pom": "sha256-2AyImkpvcR9pRfvueeBewkexeKVn6dWr9Y6ybr8KB1I="
+  },
   "com/google/errorprone#error_prone_parent/2.41.0": {
    "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
   },
+  "com/google/errorprone#error_prone_parent/2.47.0": {
+   "pom": "sha256-I2ipkMemMJXh0NREWdWkCS8Osx+FYr0SzfDhyHe2poU="
+  },
   "com/google/guava#failureaccess/1.0.3": {
    "jar": "sha256-y/w5BrGbj1XdfP1t/gqkUy6DQlDX8IC9jSEaPiRrWcs=",
    "pom": "sha256-xUvv839tQtQ+FHItVKUiya1R75f8W3knfmKj6/iC87s="
@@ -551,13 +576,13 @@
   "com/google/guava#guava-parent/33.4.0-android": {
    "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
   },
-  "com/google/guava#guava-parent/33.5.0-jre": {
-   "pom": "sha256-aHGeaHxuTJ/z4P7L73vSCJbw9PezFHQ+0zxy+WJWghU="
+  "com/google/guava#guava-parent/33.6.0-jre": {
+   "pom": "sha256-N0vTH2Gxz2Er7pqy5NcLvfd92FpJtDH4CdT73JAfLdQ="
   },
-  "com/google/guava#guava/33.5.0-jre": {
-   "jar": "sha256-HjAfDFKsJIsLFP3D0SKDx3JS1Nb0hSHVcufYxMLMSsc=",
-   "module": "sha256-d+1CyMiyzru5OsngdUP/ZBiqJL24UXWAz1Mk6aZRCVY=",
-   "pom": "sha256-BHj6eKkIs8Mf5td76ZeKqmIeKhgduEAH49OzdCSirGE="
+  "com/google/guava#guava/33.6.0-jre": {
+   "jar": "sha256-3Fc+H8pP1UVPSl/T19ot8DACh2pBdbr8FKlZgN13E7M=",
+   "module": "sha256-K69zzoOa5I5LngCD4law5Y/Dv4/Hj8P755e7yJARIW4=",
+   "pom": "sha256-tFt4lEKABUMRxT2pJwgJ+0Dcq8QIzmbOVXMAmbT1fTI="
   },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
@@ -567,6 +592,25 @@
    "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
    "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
   },
+  "com/googlecode/soundlibs#jlayer/1.0.1.4": {
+   "jar": "sha256-hjpRRwq01YHGJp3NWgRxoiaTLsWy7z95/oarVZOHrFw=",
+   "pom": "sha256-lvbG5FUSPM0VtPhdbwxuA25mf9kNTR6k+2KsFrGAUkQ="
+  },
+  "com/googlecode/soundlibs#mp3spi/1.9.5.4": {
+   "jar": "sha256-8r1NC2NTK1Lq+cCGUo7YN55aiAWvdZxNvepbekDk6H4=",
+   "pom": "sha256-W/GrvBemYMJ8CR6dAoLqJea/NXq0MqBSNFAk48nCOTY="
+  },
+  "com/googlecode/soundlibs#soundlibs/1.4": {
+   "pom": "sha256-xyJrUqIi2k4W6Q/pPoprmO8T3wTBA98UNMeyo1fgu5k="
+  },
+  "com/googlecode/soundlibs#tritonus-share/0.3.7.4": {
+   "jar": "sha256-b2JrQdxyB0ZWBZ3holvG8cWrsgK1fTfFOPVxT1Tv2rQ=",
+   "pom": "sha256-nDqyOn+N0/w3je3gn1w+kcXRenJ2iVkXUqmesJiSw6g="
+  },
+  "com/h2database#h2/2.2.220": {
+   "jar": "sha256-l4q4YwGNP5ZeOIgFccNik+qLEKgIYZQVnE1dILUPClc=",
+   "pom": "sha256-tbp8XBcINbyupnWMWfo8EOvNepx5LiWzm4a559X72Mo="
+  },
   "com/ibm/icu#icu4j/68.1": {
    "jar": "sha256-B+T4suXJvOIq/BXtmAY8D8k29eYT2CD+rnypB17FUlk=",
    "pom": "sha256-R/+TDdpm090lSpWVqG7GuYUGTrTGge4gxla02Au7G7Q="
@@ -578,6 +622,25 @@
    "jar": "sha256-JzWBbWj4WtyhQReZUYiWU841Wufnq065KjIuoO9nF2c=",
    "pom": "sha256-zLydWo8aIDows0R6Ax8OQulTuhTJ3TieFl24lK2zEBw="
   },
+  "com/sun/istack#istack-commons-runtime/4.1.2": {
+   "jar": "sha256-f9Z5I2H03QD4xWr0ogzswAZt7qSo897Dg0ivI/wilu4=",
+   "pom": "sha256-EiKikL7dtvbpK8mZvOvDaW/NbXIhWFbSJHJ6e8LcOso="
+  },
+  "com/sun/istack#istack-commons/4.1.2": {
+   "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
+  },
+  "com/sun/xml/bind#jaxb-bom-ext/4.0.3": {
+   "pom": "sha256-SkQftgU/yfRooSve6hy48Efq9kNzA34/BJrUMEJ/0PA="
+  },
+  "com/sun/xml/bind/mvn#jaxb-parent/4.0.3": {
+   "pom": "sha256-6WIwlX8fVlh/nP25dKNr7XcH6JYWtakKknss99NHZ28="
+  },
+  "com/sun/xml/bind/mvn#jaxb-runtime-parent/4.0.3": {
+   "pom": "sha256-PjQHp7FdgRMzJfEsVXN8xGeoyhGh5DsTotS9+HBW2no="
+  },
+  "com/sun/xml/bind/mvn#jaxb-txw-parent/4.0.3": {
+   "pom": "sha256-hU4ErXwT/9tlUbKQ6apsCN10JQdTvMgB4HZVB9EYfXw="
+  },
   "com/zaxxer#SparseBitSet/1.3": {
    "jar": "sha256-92uFrbDAByGuJnt8/eTaf3HTEhzCFgyfwAwMifjFPIo=",
    "pom": "sha256-EY1n40Uymhjf9OvRVX+V8MCrS0y51nh0nWZvkjAAF2g="
@@ -593,6 +656,10 @@
    "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
    "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
   },
+  "commons-io#commons-io/2.22.0": {
+   "jar": "sha256-K5p7H3JvuGIW29LIMh6r4CIdvVsb6BwY4ctTgRsQR1g=",
+   "pom": "sha256-ZCXOwOp2ADXvp3J33oX4n6bb7RR6s92VuNLLxVNArM8="
+  },
   "commons-io#commons-io/2.4": {
    "pom": "sha256-srXdRs+Zj6Ym62+KHBFPYWfI05JpQWTmJTPliY6bMfI="
   },
@@ -619,25 +686,217 @@
    "jar": "sha256-Yl5U0tQDYG0hdD/PbYsHJD7yhEQ9pNwvpBKUQX34Glw=",
    "pom": "sha256-YT1F0/kGPP++cdD0u1U1yHa+JOOkeWTXEFWqCDRBJI4="
   },
-  "io/bit3#jsass/5.10.4": {
-   "jar": "sha256-RB4LWMMGUaSpc2/SCQ8vtWvg4TpH2Ew0YJ39fEkoFOA=",
-   "pom": "sha256-3FFUP9H1LCvFVj+SOnwE1RYuIVb/4OOnPCUA+5k2Btw="
+  "io/avaje#avaje-applog-slf4j/1.0": {
+   "jar": "sha256-w3FkkTGRyR76tww7zogfDSNVh7yYSyyoUWuRqDkWFaE=",
+   "pom": "sha256-NgOSJxSj8F/rx0CdyzqoaZVQ1ouNXjcD4Gl2ESq7OfY="
+  },
+  "io/avaje#avaje-applog/1.0": {
+   "pom": "sha256-VgyFAjHzA+SC2HKuWG2dRoaiwq6DbwU7cCtrzM+FI9c="
+  },
+  "io/avaje#avaje-applog/1.2": {
+   "jar": "sha256-0aoLqXx37kQo4/6yPWIjHP0A4ncbP+S3nnOT+FQnM1M=",
+   "pom": "sha256-oTAXy7GX55ApIn/6CGkru0ciOjZFtXNdKBex1N1vX/0="
+  },
+  "io/avaje#avaje-config/4.2": {
+   "jar": "sha256-WWR6DfRioB7Lqoq1RwFaGvsNyRswfjf4PNvQKKBFoaQ=",
+   "pom": "sha256-mWVh50Bc249INs+s8ZOBgGwhpWNAMMCTOEwZs+8Neq8="
+  },
+  "io/avaje#classpath-scanner-api/7.1": {
+   "jar": "sha256-MBJCKnb+ptcPWSHL1yb+a2ZGNVkLwE4IqOV+qWAyxcs=",
+   "pom": "sha256-0Hc8udPa/QwDM7ppvPCuARgEBQYoFdXPmtzpqTT6JSo="
+  },
+  "io/avaje#classpath-scanner/7.1": {
+   "jar": "sha256-ZRZ7Zx7gU7iP/F7l9kX6G8slZIpN6lvCNha6Wj8ozQE=",
+   "pom": "sha256-po5umJ+RQNoYs0ZS3MqxmHt8+G3es1sku3vch2dJl90="
+  },
+  "io/avaje#junit/1.8": {
+   "jar": "sha256-/f180fDxXyFJV1HLOias9+qXM/BukNK/JlDwVS//Bgo=",
+   "pom": "sha256-RsFxR2ormeT8cCWg7BnUX5jxwph64EDPLYwrD+pNqTU="
+  },
+  "io/bit3#jsass/5.11.1": {
+   "jar": "sha256-S2ByeYu4PLgLtoSEjdULWkd6Hona+S428FVm0cC2ziw=",
+   "module": "sha256-9mvCk3Np/B59TKQtfCeCfor2NcLd2k6pyzlwwF732sc=",
+   "pom": "sha256-/e6ufOut/K9LTiZ9B57cvg7ESp6jqrHZFPQHrK3mNsY="
+  },
+  "io/ebean#ebean-agent/17.5.0": {
+   "jar": "sha256-nIjPzZAtSie75XMC3sMXL+yK8J+28WwBDJdDY/oX5fM=",
+   "pom": "sha256-E13H9BjSD45K/XHQP+qeWXhIZjcMEYm0k5nooOY3KJo="
+  },
+  "io/ebean#ebean-annotation/8.4": {
+   "jar": "sha256-954Fh7r8/Xlftkp35Ejn1xdSExeWb2ZEdMifbBkg2nk=",
+   "pom": "sha256-U9yxLSYWNGx2wy4UxA4c0+jp74ZiJ9sVT+L9L0KRZFU="
+  },
+  "io/ebean#ebean-api/17.5.0": {
+   "jar": "sha256-p5OBao/GPR6hDkULLUSKm+KMas7VlZjtEs3czoEmn6c=",
+   "pom": "sha256-E74kRkydbg4fnTRJS95zeIgGREjCQVhDfIxRkmcJ0Og="
+  },
+  "io/ebean#ebean-core-json/17.5.0": {
+   "jar": "sha256-nz2VbJDn1SLPBacxVscp2AgpmGgSeJ8lPnCrejjBDnU=",
+   "pom": "sha256-MAAGzi2RTrgfhvynoC93owBNdTIV8kjDyRlEAQRH5CY="
+  },
+  "io/ebean#ebean-core-type/17.5.0": {
+   "jar": "sha256-q3Cp/AGmP7+osaeA/Ilog3O8GP0kn/1RSXTJ324DhI4=",
+   "pom": "sha256-Lh7BwWsJTyYaRmZx0sXVK8RUrIdTsoO0+1OD46sPNNE="
+  },
+  "io/ebean#ebean-core/17.5.0": {
+   "jar": "sha256-6m7XsmbuH3zPGH9D8T4LUgBMDAKZuvVOGH65EQVCCQQ=",
+   "pom": "sha256-k3eoKqFDP0846k3LAQUzM2x+KtGr1b10VJR4nmXalDg="
+  },
+  "io/ebean#ebean-datasource-api/10.5": {
+   "jar": "sha256-sgyxChVHFnOcW0yPT0Jxkn9WWvPa5S2FSvcj/7q58zg=",
+   "pom": "sha256-9x0TpGbZmp6JI3I0TRRoHpZZvNwBThXa+lZTgx9VeL0="
+  },
+  "io/ebean#ebean-datasource-parent/10.5": {
+   "pom": "sha256-qU3nqRRs3NWCwb/6PcbmxxRhf+LLHae3H81bYZKxCxM="
+  },
+  "io/ebean#ebean-datasource/10.5": {
+   "jar": "sha256-9TD68YdyG/xl68X8WHJGvnPARQOh9/nNZN+daas80/c=",
+   "pom": "sha256-a7XdRcYl2wP2Em23kAalJrnm4EV/Xsozt9AUqiTVEAA="
+  },
+  "io/ebean#ebean-ddl-generator/17.5.0": {
+   "jar": "sha256-nrYEVqFDm75NOxCMiZt7ZLRiMprypk2QNqD4r5XCLtk=",
+   "pom": "sha256-CoTuE4cobNjFPzfnFE8J3Fv6Tm/vKTUIxSkYw8y5wEg="
+  },
+  "io/ebean#ebean-ddl-runner/2.3": {
+   "jar": "sha256-WtiyjfOZBSETZ444Gmiv7FZJ9Y45rFeobRcjm3PN/eE=",
+   "pom": "sha256-sjRzQjEjtFxsVig1uQ9P2J9Kvl2umjuFyslPolp3pzA="
+  },
+  "io/ebean#ebean-jackson-jsonnode/14.0.0": {
+   "jar": "sha256-h8WCH+KzELFSe7xSbWWTPJeFAwRdB4w8v50TDGNyku4=",
+   "pom": "sha256-FNklHJmh40Ula6n48sK14LAbw00ql0uM+3slUOmELzY="
+  },
+  "io/ebean#ebean-jackson-mapper/17.5.0": {
+   "jar": "sha256-/rTs6wfzirmjdHx9ped/4ls2czVCQ1zJ2FjimBM8p+s=",
+   "pom": "sha256-JEHePtSIMAMdITSJRPSEyrKJDGM8M+JnZ3kQJKGL3Z8="
+  },
+  "io/ebean#ebean-joda-time/14.0.0": {
+   "jar": "sha256-vj3MjhOOLQyPVG6zGzhF00rku/AXo7qnf+1qKLNvsGY=",
+   "pom": "sha256-pzCQ6GPI60141hrzbekUImMMbW7k4j14ImpWzGMlim8="
+  },
+  "io/ebean#ebean-migration-auto/1.2": {
+   "jar": "sha256-oekQWF0XW/Mx/+En8oOr0RLkgcH5tJL2VZ9mqCOoeFs=",
+   "pom": "sha256-6fylCz4GW/tXhQFUivl2xJcjz0IXUQBwN7CdOQuyIVk="
+  },
+  "io/ebean#ebean-migration/14.3.0": {
+   "jar": "sha256-EomX0gCWn1NdpUjyRz1PMWpqjVbMZfCnNXiEThTLoW0=",
+   "pom": "sha256-tOg8TvM6cz3EUUrwHvuLSbLi0Ygu7MrE8F11YDNz1Zk="
+  },
+  "io/ebean#ebean-parent/14.0.0": {
+   "pom": "sha256-yDY2SWe25YxDzVg2SS76MbXmGo8sPEkXAAxmJxIEO5c="
+  },
+  "io/ebean#ebean-parent/17.5.0": {
+   "pom": "sha256-RA/GdaZL4yNcYe1uhOnR6Si54yVgSfEViBOLrfNP6Mw="
+  },
+  "io/ebean#ebean-platform-all/17.5.0": {
+   "jar": "sha256-vwU9XHl4CPqHypvm+Sn3ty34Iz19P+6bEfPMVI8b/oc=",
+   "pom": "sha256-okOBQrmz2Yi58qFDRFJ8Cz/5eWwlQQboBoPvYYErBCI="
+  },
+  "io/ebean#ebean-platform-clickhouse/17.5.0": {
+   "jar": "sha256-hzQVG1b/gFskyh/FxhGc1xpCFhMXObJfDMLZQHiPtpk=",
+   "pom": "sha256-ARZzjkGwlk3NHcM4OabX3SuzlObWfDTafmhHebRbfB0="
+  },
+  "io/ebean#ebean-platform-db2/17.5.0": {
+   "jar": "sha256-KsXQkGd3ntfE7yfiUPDWOPEyVshn9DMLWLFqXmEVO9A=",
+   "pom": "sha256-ZfJaQzLL5y8IziYG1fHIitY+hO3CKldWxREDtC/ms6U="
+  },
+  "io/ebean#ebean-platform-h2/17.5.0": {
+   "jar": "sha256-IPntDybeDAs9KItxguNHGa3QG2wVl48EOggaEDhktdo=",
+   "pom": "sha256-T/DLJN7F7VbAYeKBXGOF0vFKf5UOf+iKjGmBnD3A/Fc="
+  },
+  "io/ebean#ebean-platform-hana/17.5.0": {
+   "jar": "sha256-GLf9ycaeoaGQ5CvYenmh/6R5qTGtFqEoLDdFLoV7qBc=",
+   "pom": "sha256-MfCCjxo4mXH12Ol3RXjjBxF94E+BypQRiR+DHcYvB6I="
+  },
+  "io/ebean#ebean-platform-hsqldb/17.5.0": {
+   "jar": "sha256-1N2+Gb0mK/i3wMBpXSNl9JcAiQQg3vYVfm6fx8NNPbA=",
+   "pom": "sha256-NuMzKYIIarrQGVpr/g1jF0IBkfSy+wCxP9zILSU3Uxk="
+  },
+  "io/ebean#ebean-platform-mariadb/17.5.0": {
+   "jar": "sha256-9aOcnIJ2zL16tg3bCNiHRe4DyuAk7NLV1L6DT05od84=",
+   "pom": "sha256-w0cPTvfj3SVIz/AQyBRGszdHMkvRSjf3ICuRDggCY1Q="
+  },
+  "io/ebean#ebean-platform-mysql/17.5.0": {
+   "jar": "sha256-edy7H1/YqZFZIbHYOL3xqprY/UTTcSYeP2Orjz+klh0=",
+   "pom": "sha256-zRsMsbqQAHJPhtik6YURUq2aqXnevjvNta0ndebV+XE="
+  },
+  "io/ebean#ebean-platform-nuodb/17.5.0": {
+   "jar": "sha256-cmbQdtwKIoT5b9HMARHInVa0jj+8E+yGjLNhucx2M8U=",
+   "pom": "sha256-UafoP8ZbOHnAE4Z7U+VoucZRz3pyv68Qb2ZVLa4mOVo="
+  },
+  "io/ebean#ebean-platform-oracle/17.5.0": {
+   "jar": "sha256-8QPVyTdgzQQCYs8BFv1XCh9pylLZtBCfUuh/TNz8hh4=",
+   "pom": "sha256-ZmcIq9XJWL2V8bmw8ARkeBRwRCXAGtV1u69Pvjr8kv4="
+  },
+  "io/ebean#ebean-platform-postgres/17.5.0": {
+   "jar": "sha256-s0hJlCL5AZt9NhbpjvLgr6TfsuyFWBHCAvgt0rHd09o=",
+   "pom": "sha256-dR3M33tfN6oOLx/ckvVD7IZFrsWSGGGbWv5PUu/kQ2Q="
+  },
+  "io/ebean#ebean-platform-sqlanywhere/17.5.0": {
+   "jar": "sha256-9suK35OvR5dZ5tzcn9gKCO5zEALynayz3jSFa+pHdCc=",
+   "pom": "sha256-YJDyfFF867Gw2eyfoe6walS2JWW6R4cU09HyI+TyRg0="
+  },
+  "io/ebean#ebean-platform-sqlite/17.5.0": {
+   "jar": "sha256-0qqhmbgR8F8yRvoZ4Wc+ukDA1Gs0lh4+4TAxf64FXM4=",
+   "pom": "sha256-et9wF9jt7XOPzFahNyBHX8rZ97t+ZeBo4qstm082LRg="
   },
-  "io/freefair/gradle#jsass-plugin/6.5.0.2": {
-   "jar": "sha256-60P1yUo9pgmJNc7Nd749ge8u/xTVpQS7bhhU9OYoX2o=",
-   "module": "sha256-iNmRuo7VjChtey18CPn2Mg/5novWYXPDaDkhAEb8f2I=",
-   "pom": "sha256-oYHFieNi4sRp6IRc/PIKFaiQ9ISUoPny4T9ZSglq0Kk="
+  "io/ebean#ebean-platform-sqlserver/17.5.0": {
+   "jar": "sha256-V+zBqHTCGrQYhExOFaycU0woxZTWB2cDPPzbTwkaV6E=",
+   "pom": "sha256-0ITK5vGFYyLD85ruMM0VaGfGpOtNB1+zYpRxHmvZ5x0="
   },
-  "io/freefair/gradle#lombok-plugin/9.2.0": {
-   "jar": "sha256-5xNJEu4+fzTSO1yNAmwfoJ/slcWthrjq8/+YbLZi7o0=",
-   "module": "sha256-F1FR52j8fEhIhCwrdQVDa+Cs7fgekT3/2+HaYwkB+Y4=",
-   "pom": "sha256-jQ/6lxcN0WPP5ZsFI265FpT7qK+o/x8vtcfCRWBhRts="
+  "io/ebean#ebean-querybean/17.5.0": {
+   "jar": "sha256-cW3vvavhE5Z680xB6E59hgLWjm//fXVHcRofB/D4T/w=",
+   "pom": "sha256-UNQdD4YmORvEkpuXmfSbBRJp/T+9JNSNupGyetnTeTA="
   },
-  "io/freefair/jsass-java#io.freefair.jsass-java.gradle.plugin/6.5.0.2": {
-   "pom": "sha256-1C1ePfUKHTe6qhRrpb0ai7I5YZksPt9Fw6M5zqCTLd8="
+  "io/ebean#ebean-test-containers/8.0": {
+   "jar": "sha256-TEwWPjZc4XBDh8iff8HeukJDfZueOMAc0ZQmugn31qw=",
+   "pom": "sha256-NRMeVv6G4hl2DMjnvptL4g3z4/3bUIJIdsr8J3eGUVA="
   },
-  "io/freefair/lombok#io.freefair.lombok.gradle.plugin/9.2.0": {
-   "pom": "sha256-llDp6qm39M2LKK8quVG0DnHqQDtTzefvAjczjjR0cLI="
+  "io/ebean#ebean-test/17.5.0": {
+   "jar": "sha256-v5VKzS3nGS7DZy1CPugkjOwXGQ8oRQ2aQ7J4NqWoBb4=",
+   "pom": "sha256-w5joKUpuKerSphd+kZhpJf7j9VPjNS9LC3ZaErNEBbc="
+  },
+  "io/ebean#ebean-types/3.0": {
+   "jar": "sha256-I2uf8uNv6Ub4PzJD41101qbUYGQz/pG84AN8XmEdX1k=",
+   "pom": "sha256-1Uy7owBAjr3W75i0aW/Q9X+ZyrXYfbWxtC1JHs2UVNY="
+  },
+  "io/ebean#ebean/17.5.0": {
+   "jar": "sha256-/YGs1iEV8J0jRcFy89Ocp7eB+u46RX447KqPbCQ70Kk=",
+   "pom": "sha256-MlYx/f3BXbSMzX69EuOQsNO4Kg0CKQz6ac7dbF5ZwbQ="
+  },
+  "io/ebean#jakarta-persistence-api/3.1": {
+   "jar": "sha256-x8RohpkRONrLm05T8MHD8jUZbKYusxUT9/COy23PbXA=",
+   "pom": "sha256-Jq6JtXBrI2Ws6aW6kYBnsqEi+21Tu3gaak3iJSnHaPc="
+  },
+  "io/ebean#querybean-generator/17.5.0": {
+   "jar": "sha256-d1rB0Q8AHO5LyzJ/HxNq4A2nED5+PHQ3tSONpS0uO7g=",
+   "pom": "sha256-L1qxNNHG/wmGMMku9m0uBugGlvhfsyFpD3Sgbc1Hr9c="
+  },
+  "io/fair-acc#bench/11.3.1": {
+   "jar": "sha256-f1+euX6TpxLZw0GWj3x4Gr5/kapB98l2MWk1bMrevUQ=",
+   "pom": "sha256-MZ2uJ2baj25AYlQocbuIpmQxFcdcHjVtPEXr8eoFhn8="
+  },
+  "io/fair-acc#chartfx-parent/11.3.1": {
+   "pom": "sha256-Rl0F2Ey9nQ9ldNtVKXgsVlEl2pJVoidEZtsqQ/VRovc="
+  },
+  "io/fair-acc#chartfx/11.3.1": {
+   "jar": "sha256-RBDEIEos0TsYrAFOqLGsX6/ymme0x61Ru+Yk/Aies8g=",
+   "pom": "sha256-hIoc8zBZl/JpElTaRCwCfYcQkXTLlnOeJ6T2UL8eoVI="
+  },
+  "io/fair-acc#dataset/11.3.1": {
+   "jar": "sha256-lCfl2IFAT95jm7iQEX8aIaMq7eCORfz48sP+EE2z9Uk=",
+   "pom": "sha256-7sTY0sN5Dp2iYPPL5M5Yb2eDTAhYm4ptzhOkHgEfH4Y="
+  },
+  "io/fair-acc#math/11.3.1": {
+   "jar": "sha256-wbhS04O/r0j5RFeplKmlsqno0CMUBgh3jfAXLuAdVj4=",
+   "pom": "sha256-60MvBCS56gFp/AXXO97mVvwdnKA4rhlcJodzRWlM6+8="
+  },
+  "io/freefair/gradle#lombok-plugin/9.5.0": {
+   "jar": "sha256-wzhmNBvOdKNj95jouIlcUkAec2Y22XxI7nwe37eLOBw=",
+   "module": "sha256-YMC1p9uDDrsXlXgwQix4YJJLBt36cPWS0jL9TWnicGI=",
+   "pom": "sha256-ZTs8WkK0fX/9rN4L0c55bjWUBbCaSuISF3qBud+3aYg="
+  },
+  "io/freefair/lombok#io.freefair.lombok.gradle.plugin/9.5.0": {
+   "pom": "sha256-kFX89fl280u9EjFMxDehGS+sPWiuHEfyD1+IhlRzlGo="
   },
   "io/github/classgraph#classgraph/4.8.184": {
    "jar": "sha256-blZOKc7JWjkiaKYJ8JBx1WGZOD2QascOkXU6eZjRo+g=",
@@ -655,21 +914,23 @@
    "module": "sha256-xHicQ5mvi3Tvfn92kaJMaNPKWZpEAHYY8tpJ5PCdyu4=",
    "pom": "sha256-ZMltCzuWkUhheYf0ZSPZAbT7pl4QHgtJmN8rNoeTrYA="
   },
-  "io/netty#netty-bom/4.1.22.Final": {
-   "pom": "sha256-Bfr/tDn8I95kagaujM1hc0Sz0xcpVXH5PpgykGHZNa8="
-  },
-  "io/projectreactor#reactor-bom/Bismuth-SR7": {
-   "pom": "sha256-8V34qRAvk+7YOr1Aw5XxauNsUKmmB+llR0KUKr49NDk="
-  },
   "io/reactivex/rxjava3#rxjava/3.1.12": {
    "jar": "sha256-GAikM+9V3MKWVSPlEquRSl0NcnIoomg+11WdfMz0Tjc=",
    "module": "sha256-2jn02k/u133+ELmAnVyysvO0Ra6nG2nhUjKkJpiThzs=",
    "pom": "sha256-chJrr7gKEse1WFJNCRkj5pYSODxHQay34Aw1ybBUazQ="
   },
-  "io/sentry#sentry/8.36.0": {
-   "jar": "sha256-vRv36xL5zg7z7YFJTVOaLE+wP8/jCCNZSxsIbeRji64=",
-   "module": "sha256-0GTcXD7I99hlLa1ikXLYpO+VhxVC1DjVcOkV8POL0XU=",
-   "pom": "sha256-djG/oRgjSC+lzVCOqavzWMTD86rd1+KV3wp/Q40yjhY="
+  "io/sentry#sentry/8.44.1": {
+   "jar": "sha256-jQb7/EMd+Xwp3l35mWP/hrD+lzcWnYHU6qx8xQlf/Yg=",
+   "module": "sha256-hgfnb5EMVfvD50ddV2GkUb1L+71wFrmJFjUpS7IvYw8=",
+   "pom": "sha256-76B3zWZnA8ibPByuqGoM5/Sd7sMfZH4W+Vx+SWGGsGI="
+  },
+  "jakarta/activation#jakarta.activation-api/2.1.0": {
+   "jar": "sha256-VujZlAlf5JwoE4xgKRSC9m8Y0SrCtyDpOGl9zmoxNcc=",
+   "pom": "sha256-hw0qdcyS4K7Dfo0WNxBVLTVDGJ6B6cqQCaMl33YMKwY="
+  },
+  "jakarta/activation#jakarta.activation-api/2.1.2": {
+   "jar": "sha256-9T9XjdDrQXDBlaTiFcWaOKv7QSPcuV3ZAv75KHZJn7s=",
+   "pom": "sha256-LKGwDorZMV3L7oMJ8zpsObw9lwPl5DNB1CD4V/LIDt4="
   },
   "jakarta/el#jakarta.el-api/6.0.1": {
    "jar": "sha256-foS1vtSd4yt5zF6F2QtvWtsalTrGcoOtu0HB4pf5xgU=",
@@ -689,6 +950,13 @@
    "jar": "sha256-Y84AFWOIw2XzrBvnH8+vEUaC/AxFICC1325+wjbhQqs=",
    "pom": "sha256-qxnpAKv5Awo3+DI+Ws66WNQK+I47UqBYuOA95II1ync="
   },
+  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.0": {
+   "pom": "sha256-4lW43VYeity88NHHus2uynK5Cr9BPy5//TSBd4rhCZA="
+  },
+  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.0": {
+   "jar": "sha256-V+N5atV1NkAIj1+dPFPBg/LCULfa2QUp6j4ZpVFaoSI=",
+   "pom": "sha256-a9atlG7ZyKRKJrYKX8zM/M9fyMy/v/SQS1kXs8aUACs="
+  },
   "javax/json/bind#javax.json.bind-api/1.0": {
    "jar": "sha256-zTvjkfWZ1L71m/sVUleta5HkUh0ZuOlysN+1LfsMX8E=",
    "pom": "sha256-LjhZwbI5E9p6sDuwsY2ITXMKCmPE/xda6ZGJnz/R7h8="
@@ -701,6 +969,10 @@
    "jar": "sha256-mHO0bfGDPJ7o9bwf9oUzdRFdrdiJe8taDf+1hIg17mw=",
    "pom": "sha256-q7nT5k03c0RnMqMO6gsbWmOIi7FDMdKioY8zhdGkw4k="
   },
+  "joda-time#joda-time/2.11.1": {
+   "jar": "sha256-y+845BONZ5xcg05O6n+A1wVoge+pGWtBtqCBhRqn/ps=",
+   "pom": "sha256-vTRHa1Ir8+spolQ4ZZAhiAkauoPPw8x8iCbEq2YqSFc="
+  },
   "joda-time#joda-time/2.14.0": {
    "jar": "sha256-Hi2m+etl8gol2aMYaDHtKz+xT3pI4e+CBhNe5YyxQ9M=",
    "pom": "sha256-YvxXQ2db0rn6tYOmQIC2UIVMKYIU084qocCzlL0IndE="
@@ -708,6 +980,10 @@
   "joda-time#joda-time/2.4": {
    "pom": "sha256-hvCkCbZaMW7tZ5shz1hLkhe1WzqJLCz8UIZlNOdvXiQ="
   },
+  "junit#junit/3.8.2": {
+   "jar": "sha256-7NzAgYNwjqP3sN3Jbxlnig24rx+zl3kdSErtYyAFWLA=",
+   "pom": "sha256-rt5nmZ8CrIUcKirozsWPnYAfgmuiCZTfI6HZ++zEfw8="
+  },
   "junit#junit/4.12": {
    "jar": "sha256-WXIfCAXiI9hLkGd4h9n/Vn3FNNfFAsqQPAwrF/BcEWo=",
    "pom": "sha256-kPFj944/+28cetl96efrpO6iWAcUG4XW0SvmfKJUScQ="
@@ -720,12 +996,9 @@
    "jar": "sha256-I6LdH1S5EGdZRPTI1IRdfq8beA3Q6ol2NzP9C0OoJYo=",
    "pom": "sha256-vbc6Si9VvNZAv42a4SlslYY2TK4Vxvw/MDsCdLCiJ3I="
   },
-  "net/bytebuddy#byte-buddy-agent/1.17.7": {
-   "jar": "sha256-qbqIfcolKtYbfVFTKU805vO99LJzawQ3PRNhWmlfwP8=",
-   "pom": "sha256-gU7kLWsBF/S40etrHWLBbbTAtZfYOzrY2qV4HrFF19w="
-  },
-  "net/bytebuddy#byte-buddy-parent/1.17.7": {
-   "pom": "sha256-ilfiDczgDaccM+8+GdndhY/p0gQsouK8onhxcA1SaYw="
+  "net/bytebuddy#byte-buddy-agent/1.18.5": {
+   "jar": "sha256-ErVVSMIwGzylfbz4IPu8p61u/9TB1RibijTe7zurgGQ=",
+   "pom": "sha256-Q506jxjPjgEfiX5Tt4qq6hjCNGkveGQu2iBEPRg2zok="
   },
   "net/bytebuddy#byte-buddy-parent/1.18.3": {
    "pom": "sha256-kOpTFzFQjup1/5KVFBxQjX+aU9GgX0W4D49JmVIUJu8="
@@ -733,10 +1006,16 @@
   "net/bytebuddy#byte-buddy-parent/1.18.4": {
    "pom": "sha256-6IB4orFQSVcSTTXkL2bVasN8JpwMHJCVI/Nsw+L0WgY="
   },
+  "net/bytebuddy#byte-buddy-parent/1.18.5": {
+   "pom": "sha256-YnuT8FIdCQZ5/RdZxcxbvwRQE9grlwXr0Xdy8mjGlDs="
+  },
   "net/bytebuddy#byte-buddy/1.18.3": {
-   "jar": "sha256-14OW48W84/KGXJGGZHSB5VidNMrMYySEcVtoYQjRfGY=",
    "pom": "sha256-cVe2IqDWiFy1UmoQ8SIN3wkNu1LKL+OMMsxpxPFTB4g="
   },
+  "net/bytebuddy#byte-buddy/1.18.5": {
+   "jar": "sha256-5QunjY/SLoMseoe/qEy9+TR2/0kBtumF/2brveg/f4o=",
+   "pom": "sha256-JV0e8uDCGnhSfV5ozVg3TXouiuHtwgkItgPJO4oWMGE="
+  },
   "net/java#jvnet-parent/1": {
    "pom": "sha256-KBRAgRJo5l2eJms8yJgpfiFOBPCXQNA4bO60qJI9Y78="
   },
@@ -746,13 +1025,13 @@
   "net/java#jvnet-parent/5": {
    "pom": "sha256-GvaZ+Nndq2f5oNIC+9eRXrA2Klpt/V/8VMr6NGXJywo="
   },
-  "net/java/dev/jna#jna-platform/5.18.1": {
-   "jar": "sha256-rRTBsexPQ9OWIxIZ36Y16/go9zjqyfiQ6hvAd5WJLZo=",
-   "pom": "sha256-OdU4qVmaRHR3CDiGXtQs+j5rPRMIbLHld7i7QxSNGmU="
+  "net/java/dev/jna#jna-platform/5.19.1": {
+   "jar": "sha256-Ozhk9bRJ6cPCSxaGFSS2IrCGVj9E4M2DhMjvxaYFL4I=",
+   "pom": "sha256-PpYD9vDnpJyIN40qgryvU+M61n28kKjVon4JqXNvzlA="
   },
-  "net/java/dev/jna#jna/5.18.1": {
-   "jar": "sha256-JgxLHiKx254RDuRBxPE84RX4QfpIxB14dQmGIUs5VVc=",
-   "pom": "sha256-mLYq5v8oDXR/s1n8QuSP7RE9Rbw3Kagj3DC4MIqAZkU="
+  "net/java/dev/jna#jna/5.19.1": {
+   "jar": "sha256-T7FB3Y72sFhf/O6kvElgL7xjEvqXfixIh5TqPmqv7K4=",
+   "pom": "sha256-kRt1SgO2avD+0rvf3DqGgHNg3QNq07SB71FixoXkVr8="
   },
   "net/jcip#jcip-annotations/1.0": {
    "jar": "sha256-vlgFOSBgxxR0v2yaZ6CZRxJ00wuD7vhL/E4IiaTx3MA=",
@@ -787,6 +1066,9 @@
   "org/apache#apache/37": {
    "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
+  "org/apache#apache/38": {
+   "pom": "sha256-mwpfKN37S3UAo3AivugkXv3QRPuaPXn7gnVQkj7MxLU="
+  },
   "org/apache#apache/9": {
    "pom": "sha256-SUbmClR8jtpp87wjxbbw2tz4Rp6kmx0dp940rs/PGN0="
   },
@@ -841,6 +1123,9 @@
   "org/apache/commons#commons-parent/93": {
    "pom": "sha256-qItfYWWmWb+DVEGDe8xcU+mf3nm5LPu4aYjOKVTNUmc="
   },
+  "org/apache/commons#commons-parent/98": {
+   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
+  },
   "org/apache/commons#commons-text/1.15.0": {
    "jar": "sha256-WNLaMPBYUSoef5FOOSQd7KTf9cJ6CFtO0vqp5yCAZ/Y=",
    "pom": "sha256-XlFoaHvO2uoqqFVrizL1r6CO/Lwx0RuUfIZ2mHvJ0jk="
@@ -853,19 +1138,13 @@
    "module": "sha256-HslyzxmAv/g2b6bW0VPimiE7b2Vs6DHIZtKu0kZzcrQ=",
    "pom": "sha256-9OFcmq8LR4OcfogcpOo/MFWk1Am/9CFx0C/IMRD9zts="
   },
-  "org/apache/logging#logging-parent/1": {
-   "pom": "sha256-NLK/T1MagJFolhZy/0GdGr+WcluN/lKYDwDIxOsTS9Y="
-  },
   "org/apache/logging#logging-parent/11.3.0": {
    "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
   },
-  "org/apache/logging/log4j#log4j-api/2.25.3": {
-   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
-   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
-   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
-  },
-  "org/apache/logging/log4j#log4j-bom/2.10.0": {
-   "pom": "sha256-8CEjRUmwLxK23xRaaw5ixrl4FCfjDjckmgX2XF3R7WY="
+  "org/apache/logging/log4j#log4j-api/2.26.0": {
+   "jar": "sha256-gg3nu69DDq8uPlzLkvI+IIV5fFrE1Pf8bItmD776Hbw=",
+   "module": "sha256-oSTwJk9jCkX7b0GfRhR0KXi1tRco8J5kAwNfHWPcTCE=",
+   "pom": "sha256-pLhyPB5gXu3Cs5bdtTL6BhryQufi4mmOytUCsMNcV7I="
   },
   "org/apache/logging/log4j#log4j-bom/2.24.2": {
    "pom": "sha256-NQKIlCeybxfvStgWgCxJtJQ/DJOXJoYdEmPlenKiMEY="
@@ -873,21 +1152,21 @@
   "org/apache/logging/log4j#log4j-bom/2.24.3": {
    "pom": "sha256-sXq38yj0WGt+cfjJT8NaXaK86AcFpdYwBAIsGSiDNVg="
   },
-  "org/apache/logging/log4j#log4j-bom/2.25.3": {
-   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
+  "org/apache/logging/log4j#log4j-bom/2.26.0": {
+   "pom": "sha256-1K8Y0C3O/GV/Wkl/M5wUuf3lVGhsfIHF+Acr4WXbdXg="
   },
-  "org/apache/logging/log4j#log4j/2.25.3": {
-   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
+  "org/apache/logging/log4j#log4j/2.26.0": {
+   "pom": "sha256-5fqx/dFG24mAzuDdE4P1+vinkmYG+si9qpv+8XyY1cQ="
   },
-  "org/apache/maven#maven-artifact/3.9.14": {
-   "jar": "sha256-Hv+nDqy/CqTZStnHsiW+AxzkMX+gfaWeI7ArPk4SMaM=",
-   "pom": "sha256-5mjJNtIv0sEe3/UurHLG5/wTulfJSQlgSL6N6/D5/9I="
+  "org/apache/maven#maven-artifact/3.9.16": {
+   "jar": "sha256-VMwcHvky49SpAzUhEbQrTTw+2Oeh0N5ztiUwnZw60+g=",
+   "pom": "sha256-hdMTu7285n4Zmq20M24QDEChR4gRQupDaM3r6vwCuuw="
   },
-  "org/apache/maven#maven-parent/47": {
-   "pom": "sha256-gtARK6GQf/X9E6JIWCnJffZsaoHgdTWaVhpCL30VgtM="
+  "org/apache/maven#maven-parent/48": {
+   "pom": "sha256-zJ7thLkKlsvDOu/syT+suaSflgrWeJCRYsV5NWz+Esk="
   },
-  "org/apache/maven#maven/3.9.14": {
-   "pom": "sha256-b0u5VBmGeKUo38iyiHqEzD9UrkoLi3XBkfoosElj5gc="
+  "org/apache/maven#maven/3.9.16": {
+   "pom": "sha256-WnYeMtPztdZacDRcq0oydzDB0gALuTW65ydtzI+oFzg="
   },
   "org/apache/pdfbox#fontbox/2.0.26": {
    "jar": "sha256-lGdMfRDqRdmw3BA4eJJjf8jvtcadLnJpTxxm/rm7btc=",
@@ -937,43 +1216,92 @@
    "jar": "sha256-xKRFQmw8KGFmaGO4QsxOx7uxxCJv79NwttL+g9bE/w8=",
    "pom": "sha256-laENz7O6mq1NC16cUjqNWDN3vuXs1Lo34Z5Vo0Zn8Hk="
   },
-  "org/codehaus/plexus#plexus-utils/3.6.0": {
-   "jar": "sha256-J+8TDjLCNgkOQI+1SY2Uy56ibRQHD7HImF1ge2LQmNE=",
-   "pom": "sha256-YTgwBIFHHH/mrrEV+RKWH4huGkbunCvShBtlGEgk2ig="
+  "org/avaje#java11-oss/3.10": {
+   "pom": "sha256-Rzw5AnKsOc98UobjkG0cuONRvPZx/DmJ5u/EWAVM6y0="
+  },
+  "org/avaje#java11-oss/3.12": {
+   "pom": "sha256-bm0SQxBMr3j042yJ8XkmguWFuzO/1R+TIi6BQ/5m/Uo="
+  },
+  "org/avaje#java11-oss/3.7": {
+   "pom": "sha256-z1ksF5evunYVnPeNjJyfgRnEm2KPgzFuoDknWZ35HNw="
+  },
+  "org/avaje#java11-oss/3.9": {
+   "pom": "sha256-lXoxPa0xZw1TYjGBzMDZvGJroWck3LSnfttj9Rg4jPY="
+  },
+  "org/avaje#java11-oss/4.5": {
+   "pom": "sha256-uOJinf+JVfmNsz0vqrlijOn3N37Ce0depSe7bv8Cnbk="
+  },
+  "org/avaje#java11-oss/5.1": {
+   "pom": "sha256-xQmlKbXQ/J7cWKEbonSDsQxFE1A5E2iNNJYQwgNxhwc="
+  },
+  "org/avaje#java11-oss/5.2": {
+   "pom": "sha256-C+WZGCSgT2Xyq0yWv8Xme9q4SNXTZIU3B0xWklHRcis="
   },
-  "org/codehaus/plexus#plexus/19": {
-   "pom": "sha256-jT5Rw5Av11luVI6rEh6/aw1KpzhXB38mok/Ib5uEVbQ="
+  "org/avaje#java8-oss/3.4": {
+   "pom": "sha256-Oqvv9/H4LY7ipezn9BWGcfCqXTRdrAWgPmcVP3rDlIQ="
+  },
+  "org/avaje#java8-oss/5.0": {
+   "pom": "sha256-OCxbF2LEvtLB1l+STnvtKXNLgB9hD0Ycv/UDXrB+VnI="
+  },
+  "org/codehaus/plexus#plexus-utils/3.6.1": {
+   "jar": "sha256-BaY+/9Z+LWudYQzILivXRzKJ00gC5XpSmygRDyivVnk=",
+   "pom": "sha256-yDlzc3ga9kCnbF2ojxZ0KTtPyaI5HQdo7j/HkYg7BA0="
+  },
+  "org/codehaus/plexus#plexus/25": {
+   "pom": "sha256-+qeUfCAglnrQySslnun6Nh0F6QzQNtF8NwmLse2uo6M="
   },
   "org/controlsfx#controlsfx/11.2.3": {
    "jar": "sha256-MaeZrV1VIoGVhCiA9MDhxPvMhVwEcNlF0JMywQ+ufbQ=",
    "pom": "sha256-LTu74XI8etUnjOXJauVdl7LN+1jhTEI+xl+PMzkIyd0="
   },
+  "org/eclipse/angus#angus-activation-project/2.0.1": {
+   "pom": "sha256-wxdtWY0dwW67QG/aGoexTEUBqjNfBa584+Rq6p6NsbU="
+  },
+  "org/eclipse/angus#angus-activation/2.0.1": {
+   "jar": "sha256-siZ2GBWGjt+JZMHXHm0tVKsjjCeIUHBhtOBjOTO0wTE=",
+   "pom": "sha256-Z8XrD/f1JeoaGY8C2v7nfg0qUxudkIBxvEBhOGrgQO8="
+  },
   "org/eclipse/ee4j#project/1.0.6": {
    "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
   },
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
+  "org/eclipse/ee4j#project/1.0.8": {
+   "pom": "sha256-DQx7blSjXq9sJG4QfrGox6yP8KC4TEibB6NXcTrfZ0s="
+  },
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-bom/9.4.8.v20171121": {
-   "pom": "sha256-XGevE5TfPI1hIb5IJZBXONeF8MdwavuFUEofoi1dhN4="
+  "org/eclipse/parsson#jakarta.json/1.1.9": {
+   "jar": "sha256-dbl/TI3QNarpepJHj91/6WGm7XxAUbVDdxUt7K+mKlc=",
+   "pom": "sha256-JtPwpBiyQqdFFvwrF2InasbmkQCQemRJ9D5DJgvfaFs="
   },
-  "org/eclipse/parsson#jakarta.json/1.1.7": {
-   "jar": "sha256-WQX1IoOnSR4GulhVYQPUXDGZpCYCq8021RDO2mVJD/A=",
-   "pom": "sha256-93B73rz8Qp+mp0HmwoVRFWD3e3QCyneU5hE0/XYfBMo="
+  "org/eclipse/parsson#parsson-bundles/1.1.9": {
+   "pom": "sha256-8GOjgpgHJsI+xiBjmymeWJH+zaYQJisD/HdOKLzyu2I="
   },
-  "org/eclipse/parsson#parsson-bundles/1.1.7": {
-   "pom": "sha256-2YsPO+YvMNOU4FQabtJeq+MMN7kYd88c4tjjo1vIJHo="
-  },
-  "org/eclipse/parsson#project/1.1.7": {
-   "pom": "sha256-r171oT3deNwLoRUh3IOhKkVytRPILxAbsxDxGGxccU0="
+  "org/eclipse/parsson#project/1.1.9": {
+   "pom": "sha256-bPoM2jmtVJS06Grmf/w7E7iRDMbTzoL+0ZlccZOXgto="
   },
   "org/glassfish/expressly#expressly/6.0.0": {
    "jar": "sha256-hu5nxwQCeLrFIEtXH3OLi4WfAUzrX4lr2TW6y9rzPLk=",
    "pom": "sha256-1fHrAa2xZ1jnWg9ffbPub/bE4W2zEV9GU2SVuXDCNV4="
   },
+  "org/glassfish/jaxb#jaxb-bom/4.0.3": {
+   "pom": "sha256-Zg8EhAYlliYXiumpcrA86VFmXDPDM8q0U7EXi40NJBU="
+  },
+  "org/glassfish/jaxb#jaxb-core/4.0.3": {
+   "jar": "sha256-1tdcQidSaE+/BN10ohaY/q4OSkBsKJK1rwLSPcl7KsY=",
+   "pom": "sha256-crhKVGcO3sRAUgH3Heo7C/aYJbrkFjNtfzFAbGnHoyc="
+  },
+  "org/glassfish/jaxb#jaxb-runtime/4.0.3": {
+   "jar": "sha256-eV4tvdPmTIun5TLjX4MTZgOTGo6aO1/+sF+fSDratuA=",
+   "pom": "sha256-sloOI7PxuK4yG6wnNyC3TCIqN0DdHj3h6W1ItF8ukW0="
+  },
+  "org/glassfish/jaxb#txw2/4.0.3": {
+   "jar": "sha256-3welGAG5leRK7JqV74ddlfu43ih0QX3mBm2E9zHLnpw=",
+   "pom": "sha256-i4TetIZ5zAQrPL7GjXA9+c6May+SOdqKKOPKqp7a1Nk="
+  },
   "org/hamcrest#hamcrest-core/1.3": {
    "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
    "pom": "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM="
@@ -981,6 +1309,10 @@
   "org/hamcrest#hamcrest-parent/1.3": {
    "pom": "sha256-bVNflO+2Y722gsnyelAzU5RogAlkK6epZ3UEvBvkEps="
   },
+  "org/hdrhistogram#HdrHistogram/2.1.12": {
+   "jar": "sha256-m0f7rkRP6qxLfgTw6ilFaeS8KCvGnYws4qw/I1dygeI=",
+   "pom": "sha256-f7PnkMFU0bXiMXC7jL9/cO8ICa8XIp8dywENd5llEIA="
+  },
   "org/hibernate/validator#hibernate-validator/9.1.0.Final": {
    "jar": "sha256-Teogx4DRLorW4f59aVRgr3T4Zo3561iRCZGRkZRBIYg=",
    "pom": "sha256-1XS291wE5USxv3YAcMLvuDnfufY0SNN19Z/dB+QM4JQ="
@@ -1009,6 +1341,10 @@
   "org/jboss/logging#logging-parent/1.0.3.Final": {
    "pom": "sha256-mXLIlHSc2jVXZiF9Q97XAJse6ybgMBwwkUotslPdaFs="
   },
+  "org/jetbrains#annotations/24.0.1": {
+   "jar": "sha256-YWZtvOfkLmyFtDwE/PuCk6Idy1WzyA6GknDOQsAaazU=",
+   "pom": "sha256-mb7eKcAzHBlS7uBL+ZeN5TWpDJfi3v/6XgCTNRcZJbA="
+  },
   "org/jfxtras#jmetro/11.6.16": {
    "jar": "sha256-X6v+k5kULSxCzepdifdJ0n1e8N01698l4LYwkspZ3vE=",
    "pom": "sha256-zRJGTYfPiIZTRNQ12wQtbuNsHgs+C+ik+orKAn4r/Ws="
@@ -1033,10 +1369,6 @@
    "module": "sha256-9+2+Z/IgQnCMQQq8VHQI5cR29An1ViNqEXkiEnSi7S0=",
    "pom": "sha256-5nRZ1IgkJKxjdPQNscj0ouiJRrNAugcsgL6TKivkZE0="
   },
-  "org/junit#junit-bom/5.11.1": {
-   "module": "sha256-42L7gWcgLW8NSlsWcHxTJFEP0pA9U2SYiMRJasgcM34=",
-   "pom": "sha256-xyEkqcmnmRDBhYdmtyw1Dho5JEy/tLB2NI+/4HgoGWU="
-  },
   "org/junit#junit-bom/5.11.4": {
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
@@ -1045,14 +1377,14 @@
    "module": "sha256-v/EC0wjRgUHrv+gdhjsFmaMPe7rK291WmKnUNpL9pi8=",
    "pom": "sha256-rhFA2ksa+nWxxD/+oO8MreDDR/r1mWO1xJk/RzJwCNQ="
   },
+  "org/junit#junit-bom/5.12.2": {
+   "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
+   "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
+  },
   "org/junit#junit-bom/5.13.1": {
    "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
    "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
   },
-  "org/junit#junit-bom/5.13.2": {
-   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
-   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
-  },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
@@ -1069,71 +1401,95 @@
    "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
    "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
   },
-  "org/junit#junit-bom/6.0.3": {
-   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
-   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
-  },
-  "org/junit/jupiter#junit-jupiter-api/6.0.3": {
-   "jar": "sha256-1lXX5vDHrgfxCi87uq67bTDpsmIEoGitnps5UKooeSw=",
-   "module": "sha256-6k1/evmsFrsuF34miQeJb6PG+a5QcmBNRoLXrv/inKg=",
-   "pom": "sha256-dmyA+zGOFgDr9smpId6AGIexVIqigtataRiLdgjVbUc="
-  },
-  "org/junit/jupiter#junit-jupiter-engine/6.0.3": {
-   "jar": "sha256-Hi+rYa0n6gj8fHDdlnfPjG0a5UNNQtz91jOxLH58BNA=",
-   "module": "sha256-03TlhvHApdyh+00ZNJ4KgEqRc7lh+EHijPxYgeLmUV0=",
-   "pom": "sha256-uvvAmTJsGIPw7hywVtMbQiLiYWX5+aqbiW89P3ijFTg="
-  },
-  "org/junit/jupiter#junit-jupiter-params/6.0.3": {
-   "jar": "sha256-zylH4jArn4yKBZJZoneIHBytro+8JRTBapJc/re+suU=",
-   "module": "sha256-1LBksP8UD1Vd0GdEscxr//wQ9SSbLdWqRprl9NTv7Cg=",
-   "pom": "sha256-mVtk7KoiJ8S1Xz6453c19URDSi7Cz+7QYF6LrxCCY94="
-  },
-  "org/junit/jupiter#junit-jupiter/6.0.3": {
-   "jar": "sha256-eEtlgV9HmgyZqdOlc7FC4qUl77YCXZf3UbGecvkK7aM=",
-   "module": "sha256-gaZM8ir7jnaHVSE+nIDr06sDMc5ACm/WOeQ6VJWtj+A=",
-   "pom": "sha256-vO0g6RqqVnfxupb6b3GBAKuD6JSlLplhtgBMBWoYRew="
-  },
-  "org/junit/platform#junit-platform-commons/1.14.3": {
-   "module": "sha256-jSmgMoScAVIwjhniozdHwT2rXzEv/y+IqUI+tHfOPew=",
-   "pom": "sha256-OwPQael9K60RG+KcAMxakxM1TbZEnSSV6IftDGCay7Q="
-  },
-  "org/junit/platform#junit-platform-commons/6.0.3": {
-   "jar": "sha256-OfJi0Jw9UnGf4Ld/CA6Qo2leKF13mkGyMuF5Y65dogA=",
-   "module": "sha256-nfLma22VBAClGKmt00M9CjBxzhwzpvgPnPIlYtUpRbc=",
-   "pom": "sha256-vbjiS+l+Dll2nyFktTYfVSJ5WN9BA9aGgvh3mtLKjX0="
-  },
-  "org/junit/platform#junit-platform-engine/6.0.3": {
-   "jar": "sha256-SR6eT3RfFhuKjkGGoafGpFDqEscJMMmu2uQnIVMB2Uc=",
-   "module": "sha256-U1qGeP2rxB2/DEHMW3Vh7xINdWUMPcOTAqfWCTdmE5M=",
-   "pom": "sha256-eofYxqCn2wJgsAzjAxgPb0HQQFYoldaARhnV227iMr4="
-  },
-  "org/junit/platform#junit-platform-launcher/1.14.3": {
-   "module": "sha256-HmYSmOheYI5fnH1m5x7u2vZVBgvOtjmgV/Blo+Bb8ko=",
-   "pom": "sha256-nEiAqHeA2ru2Bb/JXCdJSgq0UPHVo2wdkKDrI2gRQy0="
-  },
-  "org/junit/platform#junit-platform-launcher/6.0.3": {
-   "jar": "sha256-MVYINy5NxEvKDMs66KB+zCBrM2cDP6BXSKA8zVY/EwE=",
-   "module": "sha256-glZnrWqEsMW6dTdSvpqZ4wFL/lKRQ7xmtGdNkbA/pbg=",
-   "pom": "sha256-TTngPyCTd29BkwccjN8ZgTa5YWbHtDteN+fWFWudmO0="
-  },
-  "org/junit/platform#junit-platform-runner/1.14.3": {
-   "jar": "sha256-w2q4cQ+CciL/GGJ7RK/cv8obMxrN5uh2kqVCayToTb0=",
-   "module": "sha256-E2HHY6mNq2y/NLgsFw1MK8CWbllItUyESRuvd3NfSJw=",
-   "pom": "sha256-8+7qY1VGhY1IvU5T3KEj6u8B9WFye/NUt1Ismwdmc3c="
-  },
-  "org/junit/platform#junit-platform-suite-api/1.14.3": {
-   "module": "sha256-FBrjawWJHPoGsvbcZ7NPM4cTiEM+l3JStZZEd/7tYs8=",
-   "pom": "sha256-Wa28L+G9Iqs6ZUfx2n3cXxovJPDwoH4VhZ7BX34kZt8="
-  },
-  "org/junit/platform#junit-platform-suite-api/6.0.3": {
-   "jar": "sha256-aH+pls0zuSMR0VaxOshkdy3Y6g8YNmkDzyo7y8Kill4=",
-   "module": "sha256-EQ7aRwW0pryAmk5W8Ez11aKRArKLedsO7NG75+CKHNM=",
-   "pom": "sha256-r+jWsXASzM3/MV/hvOqjlch9a5pFKEXMjKjgm+nob8Y="
-  },
-  "org/junit/platform#junit-platform-suite-commons/1.14.3": {
-   "jar": "sha256-Ni0BBHdVVpG4OBYyZAG/GTVvt86Z4b3nai3atUHdL3w=",
-   "module": "sha256-uV/ivjiHQQ81M5IQ6rDyDReNV7/d3UrN1VO5Dp5wJIo=",
-   "pom": "sha256-lH1BjeQ/t78QQngeXsuRBu8bUyEP4D6r0icqUxEzuBM="
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
+  },
+  "org/junit#junit-bom/6.1.0": {
+   "module": "sha256-SCB/lc3sO/tc5sy/GNUqzlHoFfIRBp3BbgKDslWmTZo=",
+   "pom": "sha256-97Zl5dVzsBr21DTT0kUKpbdBtoPz8QFy8etEo9DQrAw="
+  },
+  "org/junit/jupiter#junit-jupiter-api/6.1.0": {
+   "jar": "sha256-UPl+uADC6Ij6ojegb1oO9EX67VVn+ZTawMK50niprSA=",
+   "module": "sha256-HQFsKC2GuCGvWz2zd7cJrZI4tUyJSzMjzRsj6lMSl9Y=",
+   "pom": "sha256-000J8MyNqqQOMC26REEyf8BF+gvV39qC0ho3IBj3i4c="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/5.14.3": {
+   "module": "sha256-U4cKFhgkyM3ELMs3ma9SJpouJedEKbFb5zwcXX3UJnA=",
+   "pom": "sha256-CwZPWP/7QDtdXi5t4MGQf469FKdtuDyL9pTIgPVuxWo="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/6.1.0": {
+   "jar": "sha256-6nB7lkcIRhmg/JEc77JQN1QNWLKAD46tH8aiuvWLHaU=",
+   "module": "sha256-qxcPpDeU24cKcgzDt6LWdi3MRXcyjv2vizCOaNLH79E=",
+   "pom": "sha256-h+13EyLIt6c55oZct+WGTqwoj9IL1qP8Vjtiov8sSVo="
+  },
+  "org/junit/jupiter#junit-jupiter-params/6.1.0": {
+   "jar": "sha256-uYfuoyBRhadvNlmjnmdQPLe2gti3vgO+S5+StxDw7sA=",
+   "module": "sha256-evPVYvC8fWUmA2HlcT5vzVVQuZcqGA1vxM2itoJM4pc=",
+   "pom": "sha256-ZOXfB1ZYuUmh2lSyEp6jHOY87fodJTEHWgBxlJnOwEY="
+  },
+  "org/junit/jupiter#junit-jupiter/6.1.0": {
+   "jar": "sha256-pOQgtcboFwMjtMXJeuNbyg1iC+n5z+NwBoIPU5MfJ6M=",
+   "module": "sha256-Kl2tWs4texVUiGguY6LrDxS7YA+fbx+75B3QGylMZ0g=",
+   "pom": "sha256-Rme8comEZvz6eQGJJmuiXGtmrV4WpOVgJgM5euWn4q0="
+  },
+  "org/junit/platform#junit-platform-commons/1.14.4": {
+   "module": "sha256-sZqAeYwHWJr03/IA+F0JHqgtTHyRjgFEf6BeVZfXojs=",
+   "pom": "sha256-13voFwjPmDbbegmQjm2eTZTFJ+CQvVlMxK8GcRudhT0="
+  },
+  "org/junit/platform#junit-platform-commons/6.1.0": {
+   "jar": "sha256-HZBGqxfsftr7C8eUXS5Z1xgP/08oxzS4I7UQAedp9xs=",
+   "module": "sha256-eVv++8OD8DMoadK4AUJSK65GKjkFu6ntSbe8NcQf64A=",
+   "pom": "sha256-yRmWB2BYBu8YXQT9RpVRsrShUQos6twHTbRBvXf23TY="
+  },
+  "org/junit/platform#junit-platform-engine/6.1.0": {
+   "jar": "sha256-P7a+dsJqsPlP4ITj/Qo54dJeIhKZKaYbKb2AoFK5PqU=",
+   "module": "sha256-OnbyFfpzfJbOlycTqva0UYePpzOVX/IbDNao+I3LIhI=",
+   "pom": "sha256-NgVWdVmFVdSVuvtVezXukYzbF2pnUxALABtO7thfJsU="
+  },
+  "org/junit/platform#junit-platform-launcher/1.14.4": {
+   "module": "sha256-mXF3mHBCsgZm+3oBxyduShBoIPLeF5/6CdlWM46LBZ8=",
+   "pom": "sha256-EZenSsK01xFy9Wy5xLCeVMAB5q6J9Gp4c7OMbmtgi9U="
+  },
+  "org/junit/platform#junit-platform-launcher/6.1.0": {
+   "jar": "sha256-CZXm7SRNZhlsvaAZ4vh5UE0LSJce2unMPepGobMcA3c=",
+   "module": "sha256-f4PRJdcb5Z4JVD1LUGn6h9jKchyqQ9FKq+gm+x2xuME=",
+   "pom": "sha256-on93QpSA4V22Cwlf21lfULa6VylfIqXCZEuo1BitM54="
+  },
+  "org/junit/platform#junit-platform-runner/1.14.4": {
+   "jar": "sha256-vX8J0kZmp8h/EAKYMmUveyvyIR0ebg4Iz7iF3mji/48=",
+   "module": "sha256-vTVlmYOWfEjWIqUUwtkhSG1VinDjuxoYErYPbPpE5es=",
+   "pom": "sha256-KLEwrUsi3y0sTP+/Qs+FCxZSlVzFdyqSJVyuEsCskNw="
+  },
+  "org/junit/platform#junit-platform-suite-api/1.14.4": {
+   "module": "sha256-sCDyfNIDyjCES7IgLVY/ARZZCLwoPSWM7pp0XA3NjBM=",
+   "pom": "sha256-dvOKsvIKuFiyHzu/qgmGzgYFcbfWJ0V9BvgHt5dZ3II="
+  },
+  "org/junit/platform#junit-platform-suite-api/6.1.0": {
+   "jar": "sha256-khCaW14NGgLOIHtcU1xhB9m207+15G5SPb/tz3qEuaQ=",
+   "module": "sha256-r/RHB+THDZ5rodMukJ/ZTDjdINhKISoh7Po/gIK5Hps=",
+   "pom": "sha256-/BpacgOy9u6gxfedS0Gg9PqjBdzmRPwRK9Jdkf5axZo="
+  },
+  "org/junit/platform#junit-platform-suite-commons/1.14.4": {
+   "jar": "sha256-h5DDRaMZqexSR80482ofZyVtC82cESr42qI1gS4Ydtg=",
+   "module": "sha256-EL+XNTVT6zoqb5XgIsMSkrRMvrqAoKnQGVJAfl6Ero0=",
+   "pom": "sha256-onqC0LGukEXFwP8v/WSb8qgAI4X9y55sOCPerRRM+HM="
+  },
+  "org/kordamp/ikonli#ikonli-core/12.3.1": {
+   "jar": "sha256-GN0LOvW716ZKvvWvdGzkm71mvYDx+4l0PR46D4sP5Ws=",
+   "pom": "sha256-MXGJdHSQH1Jt2wccCwJQtouDW3A73/Src5rEJEObYWo="
+  },
+  "org/kordamp/ikonli#ikonli-fontawesome-pack/12.3.1": {
+   "jar": "sha256-Myzi3lvnBWVc+tEIIJS9k1FPzTksak9u2MlQyKgtA38=",
+   "pom": "sha256-rfV/CNE3MYx6t+Log3zj2jgqXMHuK92NkfWj9FXsWA8="
+  },
+  "org/kordamp/ikonli#ikonli-fontawesome5-pack/12.3.1": {
+   "jar": "sha256-HCTKXC5WKvzo5d0oUzSgRobp71MSsJ7txKez1uFxH0E=",
+   "pom": "sha256-DqciJgRZv9Dh/XvfaW8KuBvivwwTZMVGLDB0atl5i5E="
+  },
+  "org/kordamp/ikonli#ikonli-javafx/12.3.1": {
+   "jar": "sha256-tx7z81LDaeDn8IwU74nKv4hC9JWh5smUkDfZXvSpDYo=",
+   "pom": "sha256-7dl4yXjxkoOOVUh0EJibs/8oxpX70JBPNsT0E2GXzEQ="
   },
   "org/leadpony/justify#justify-parent/3.1.0": {
    "pom": "sha256-ckfhOlVhg4gPqnP7EeWQJ7R+fG1Ghx0sUIg3WwDbJY0="
@@ -1259,9 +1615,9 @@
    "jar": "sha256-j4ds4qmqTpWx8ZUpUCVRA+JIdCUFCmVPMoVEe6YBwVQ=",
    "pom": "sha256-dVdRq2w3oaMa+1ueSllcDdLv0rUNcDshJVuCfFDtYVM="
   },
-  "org/projectlombok#lombok/1.18.42": {
-   "jar": "sha256-NIik6ZlMJllrqs7r7ljK02pQ472uxb5ytYNNPDtWAwY=",
-   "pom": "sha256-ptIdhmGC3OpTRZNsTCOjLrTjfHO7au+oYH7hERU0Bf0="
+  "org/projectlombok#lombok/1.18.44": {
+   "jar": "sha256-xukb/cNYux77Je4YXpWq+bYABD5fgdA712rvwBA1v4Y=",
+   "pom": "sha256-OVHse72PKj1jcndGuCxzpU0+xEqe4l/8L2PGmW6eUGo="
   },
   "org/rauschig#jarchivelib/0.6.0": {
    "jar": "sha256-u/9XGPF0HRYkJreWaPJKznhTPHicnEBJtbewxTF39BQ=",
@@ -1279,18 +1635,18 @@
    "jar": "sha256-+25PZ6KkaJ4+cTWE2xel0QkMHr5u7DDp4DSabuEYFB4=",
    "pom": "sha256-YfEP6sV2ZltoyqYXDNQj6PsABV8frXrZ194hUOXxXKo="
   },
-  "org/slf4j#slf4j-api/2.0.17": {
-   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
-   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
+  "org/slf4j#slf4j-api/2.0.18": {
+   "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
+   "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
   },
-  "org/slf4j#slf4j-bom/2.0.17": {
-   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
+  "org/slf4j#slf4j-bom/2.0.18": {
+   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
   "org/slf4j#slf4j-parent/1.7.28": {
    "pom": "sha256-kZtfQt3jOs4DaGXR4rKS2YoGJ0F/91bgKH9KVq0+VE4="
   },
-  "org/slf4j#slf4j-parent/2.0.17": {
-   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
+  "org/slf4j#slf4j-parent/2.0.18": {
+   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -1298,38 +1654,18 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springframework#spring-framework-bom/5.0.4.RELEASE": {
-   "pom": "sha256-vARmNMfO1m+IEPEWTqcG1f7DrZOJtWasn8TvgXStI9U="
-  },
   "org/springframework#spring-framework-bom/5.3.39": {
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/springframework/boot#spring-boot-dependencies/2.0.0.RELEASE": {
-   "pom": "sha256-VdUqa8/P2w40ocAbbPHaMU07cT7feez+0eRhSFdBxbA="
-  },
-  "org/springframework/boot#spring-boot-starter-parent/2.0.0.RELEASE": {
-   "pom": "sha256-ziyTLoAco1guJxzDiVbuGjpI2i2X5h3FDKCq2do0ofU="
-  },
-  "org/springframework/data#spring-data-releasetrain/Kay-SR5": {
-   "pom": "sha256-lV8UZffEvad8rka5LUbnISQt3PBrxALEGwOmrN3wq14="
-  },
-  "org/springframework/data/build#spring-data-build/2.0.5.RELEASE": {
-   "pom": "sha256-fllWbrTcJFEQsPt+V1ER8Bb6DMogNJwpweRswQHF6Cg="
-  },
-  "org/springframework/integration#spring-integration-bom/5.0.3.RELEASE": {
-   "pom": "sha256-zogyzAu5v9EzwXRPeq7FCz+IJRt0Ar82vncUAR69fcA="
-  },
-  "org/springframework/security#spring-security-bom/5.0.3.RELEASE": {
-   "pom": "sha256-wMstyax5q53Efb0R7cDxtAzoq4XRdPZmzzEcIY146tI="
-  },
-  "org/springframework/session#spring-session-bom/Apple-SR1": {
-   "pom": "sha256-qsKfFgb+KZpdGQjrE1ekXyMMvTTtqNGDVYiGiTIaw1U="
-  },
   "org/tukaani#xz/1.5": {
    "jar": "sha256-hvMPqHdfo6Ys2znR7XimAZFkwQWIZASNQsvuJE4m6EA=",
    "pom": "sha256-Q5HcceKs5oshCpdj6SnnNlNIAD3bXh9g9G7ciAnCLw4="
   },
+  "org/xerial#sqlite-jdbc/3.53.1.0": {
+   "jar": "sha256-KKzuz8yVNWRb0Z+piDhXA8e4mYLBUGpoVfWUK0Ay7KY=",
+   "pom": "sha256-lwYjDFkjTyp0poFWvg4Ye7HJuJu5uSRvy+igLiFQgQM="
+  },
   "org/yaml#snakeyaml/2.4": {
    "jar": "sha256-73ea9dKand6MxwzgNB9cb3c14j7f+Whc6qnTU1m3u38=",
    "pom": "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY="
@@ -1338,6 +1674,10 @@
    "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
    "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
   },
+  "pl/edu/icm#JLargeArrays/1.5": {
+   "jar": "sha256-bcpasj4f25GQolfARoep6hkRHDa27JR4vOayoSjKGus=",
+   "pom": "sha256-LWIBDpiLwiRk/6gN5/RBOwhT023cosYAfXvGr967vJ0="
+  },
   "tools/jackson#jackson-base/3.0.2": {
    "pom": "sha256-bNfjpxD7/9oYOZzlZe//tviCVICZC7Yxj4Ps8Z28k7I="
   },
@@ -1355,27 +1695,49 @@
    "pom": "sha256-Mk6hllrSTyPQU/zkQJ0lBaxZckJGcp1QLpct6f0fxIw="
   }
  },
- "https://repo.repsy.io/mvn/jixxed/maven/nl": {
-  "jixxed#opencv/4.5.3-0": {
+ "https://repo.repsy.io/mvn/jixxed/maven": {
+  "com/github/wille#oslib/master-SNAPSHOT/SNAPSHOT": {
+   "jar": "sha256-UGAeYshh0LpjvW7goO81kHDwznJNnKxw+/7lk3QBJC0=",
+   "pom": "sha256-FL8dwY+uQJKEVLnkWAuLPRP3JCHXyFlBSB4CM15FN2A="
+  },
+  "nl/jixxed#opencv/4.5.3-0": {
    "jar": "sha256-KzFMlU3fA60Knu+V8kRhemJ3XJaSXQ+QUunWXY/N34A=",
    "pom": "sha256-1EU8kcvQYRI0F7rVkj5mBy068m4z2lXQE9KaMy+tlOY="
   },
-  "jixxed/ed/awesome#ed-awesome-api/1.5": {
+  "nl/jixxed/ed/awesome#ed-awesome-api/1.5": {
    "jar": "sha256-o9e81yDaCYeLT/GknUb3Zvs6CTCKOuG1NTEy1X8sEYQ=",
    "module": "sha256-bMYa+9HB0MB2VrO9lcBhH6XfMGMxx5XROs1YZ7VDpH8=",
    "pom": "sha256-CCCnYjzmYx8Zfde+rTBQIYOfNJsnboNevcIS3BS9LEg="
   },
-  "jixxed/ed/confidential#ed-confidential-api/1.3": {
+  "nl/jixxed/ed/confidential#ed-confidential-api/1.3": {
    "jar": "sha256-iPBjgHIFGjuquG+zga0ZdTxMMIEqAquzGt41IDriGKw=",
    "module": "sha256-THaam0o2oBL75yHgsXW7+pPz3lbjf9ktcRL+N+WFs98=",
    "pom": "sha256-0pk2PyeZ6u7PJSqzsCwdwv90wpXnOAoRHaHYpIBGLDc="
   },
-  "jixxed/lept4j#lept4j/1.16.6": {
+  "nl/jixxed/ed/data#ed-data-api/1.7": {
+   "jar": "sha256-TGxY/sOiFxuoWFW26m2IQbV58ylIR6GqySRvlDfAPds=",
+   "module": "sha256-Gf1hh51lx0HUvIvlj5KgwuzsgCihC8CQD1YDWHZfJ8c=",
+   "pom": "sha256-zqhPyheUpOh7k1iwLj6OOPNfdjTM38jDQ/uPvXCmWTA="
+  },
+  "nl/jixxed/github/sponsor#github-sponsor/1.4": {
+   "jar": "sha256-2wL3BZ+zcB9mSKHk+MvlFmOPteSNAxBfpLMAL3UDCYE=",
+   "module": "sha256-NFAWZz0+ifFaxmmOC2kkku0Js3ROJAmffwc7gzmAJxg=",
+   "pom": "sha256-ommYmjJidR1bFfNxB1X28V4+5KPF5YrkEBanq6L6UA4="
+  },
+  "nl/jixxed/gradle#jsass-gradle-plugin/1.0.3": {
+   "jar": "sha256-U8Z29xB+CPKyl+McEQXsMLjRhg5/gWktqJbvNJxrwgA=",
+   "module": "sha256-2I7SbOfrFgV4eau3Hp6qc7dRMhfhNZCakwdhvuT+A0o=",
+   "pom": "sha256-8PgK7u94t0BBKt/Fdma+l4U8NI+BqiyRMue21X7uCvc="
+  },
+  "nl/jixxed/gradle/jsass-java#nl.jixxed.gradle.jsass-java.gradle.plugin/1.0.3": {
+   "pom": "sha256-fqrYWbJSxrdJp8iYEzwuorZaw4YbAIrSbRutLnyoLaA="
+  },
+  "nl/jixxed/lept4j#lept4j/1.16.6": {
    "jar": "sha256-39j+jS92/MW/A8WLaUZYKTkNPB+0IgNWkjcau9MMlx0=",
    "module": "sha256-fPk3r5TQdJrz0O5SgutXUWnI44UqKJxPBiiQC+wcSgA=",
    "pom": "sha256-k31BbQcMlLWOjhhkUgrWnOUyb/zKBhRzq8hC6p6d/eY="
   },
-  "jixxed/tess4j#tess4j/5.2.9": {
+  "nl/jixxed/tess4j#tess4j/5.2.9": {
    "jar": "sha256-+3uZj+yC3t90jQ6oWIde0oIvWyxqXduuqrwwGO+EqvA=",
    "module": "sha256-0t0sL5hBJtAuoZuSPFUZdupaPmn86ECeCZYYRDD+aCg=",
    "pom": "sha256-l0rKnFKWtfPI/6pBDXpfbJpNEAri7igU24iaZyvY168="
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/disable-broken-features.patch b/pkgs/by-name/ed/ed-odyssey-materials-helper/disable-broken-features.patch
index bc597650ae0a..48e2693f2263 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/disable-broken-features.patch
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/disable-broken-features.patch
@@ -1,8 +1,8 @@
 diff --git a/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/EDDNService.java b/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/EDDNService.java
-index e6d0e84d..aeaa32af 100644
+index 7d780a06..a6da3930 100644
 --- a/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/EDDNService.java
 +++ b/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/EDDNService.java
-@@ -408,7 +408,7 @@ public class EDDNService {
+@@ -444,7 +444,7 @@ public class EDDNService {
      private static void send(final Object message, final Event event, final String schemaName, final int delaySecondsAllowed) {
          final boolean isLive = ApplicationState.getInstance().getGameVersion().equals(GameVersion.LIVE);
          final boolean isNew = isNew(event, delaySecondsAllowed);
@@ -11,14 +11,45 @@ index e6d0e84d..aeaa32af 100644
          if (isLive && isNew && isEnabled) {
              final Runnable run = () -> {
                  try {
+diff --git a/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/shortlink/ShortLinkService.java b/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/shortlink/ShortLinkService.java
+index 5c222b85..bbfb3d07 100644
+--- a/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/shortlink/ShortLinkService.java
++++ b/application/src/main/java/nl/jixxed/eliteodysseymaterials/service/shortlink/ShortLinkService.java
+@@ -28,25 +28,6 @@ public class ShortLinkService {
+     private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();
+ 
+     public static String requestShortLink(String edomhUrl) {
+-        ShortLinkRequest shortLinkRequest = new ShortLinkRequest();
+-        shortLinkRequest.setUrl(edomhUrl);
+-        try {
+-            HttpClient httpClient = HttpClientService.getHttpClient();
+-            final String data = OBJECT_MAPPER.writeValueAsString(shortLinkRequest);
+-            final String domainName = DnsHelper.resolveCname(Secrets.getOrDefault("shortlink.host", "localhost"));
+-            final HttpRequest request = HttpRequest.newBuilder()
+-                    .uri(URI.create("https://" + domainName + "/api/links"))
+-                    .header("User-Agent", VersionService.getUserAgent())
+-                    .header("X-API-Key", Secrets.getOrDefault("shortlink.api.key", "none"))
+-                    .header("Content-Type", "application/json")
+-                    .POST(HttpRequest.BodyPublishers.ofString(data))
+-                    .build();
+-            final HttpResponse<String> send = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
+-            ShortLinkResponse shortLinkResponse = OBJECT_MAPPER.readValue(send.body(), ShortLinkResponse.class);
+-            return shortLinkResponse.getShortUrl();
+-        } catch (InterruptedException | NamingException | IOException e) {
+-            log.error("Error requesting short link for url {}", edomhUrl, e);
+-            return edomhUrl;
+-        }
++        return edomhUrl;
+     }
+ }
 diff --git a/application/src/main/java/nl/jixxed/eliteodysseymaterials/templates/settings/SettingsTab.java b/application/src/main/java/nl/jixxed/eliteodysseymaterials/templates/settings/SettingsTab.java
-index f39a7a17..0dd77370 100644
+index da2a32bd..4d896c56 100644
 --- a/application/src/main/java/nl/jixxed/eliteodysseymaterials/templates/settings/SettingsTab.java
 +++ b/application/src/main/java/nl/jixxed/eliteodysseymaterials/templates/settings/SettingsTab.java
-@@ -43,16 +43,13 @@ public class SettingsTab extends MainTab implements DestroyableTemplate {
-                         new HorizonsWishlist(),
+@@ -54,16 +54,13 @@ public class SettingsTab extends MainTab implements DestroyableTemplate {
                          new HorizonsShips(),
-                         new HorizonsColonisation(),
+                         new OtherCommunityGoals(),
+                         new OtherColonisation(),
 -                        new Notifications(),
 -                        new FrontierAPI()
 +                        new Notifications()
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index c8c924e4557d..fc780587160c 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ed-odyssey-materials-helper";
-  version = "3.7.0";
+  version = "3.13.11";
 
   src = fetchFromGitHub {
     owner = "jixxed";
     repo = "ed-odyssey-materials-helper";
     tag = version;
-    hash = "sha256-vQn45gHcMRLH5ta5+h3QXLODUlmDWeG1PSRRl/hgfiE=";
+    hash = "sha256-F958Nx6xThTBPJgabm7bixKgeIF+FuT0AdRUSBULl9E=";
   };
 
   nativeBuildInputs = [
@@ -47,13 +47,6 @@ stdenv.mkDerivation rec {
     ./disable-broken-features.patch # some features require things not included in the source code, we'll disable/hide those
   ];
   postPatch = ''
-    # oslib doesn't seem to do releases and hasn't had a change since 2021, so always use commit d6ee6549bb
-    # it is not the latest commit because using a commit here whose hash starts with a number causes issues, but this works
-    substituteInPlace build.gradle \
-      --replace-fail '"com.github.wille:oslib:master-SNAPSHOT"' '"com.github.wille:oslib:d6ee6549bb"'
-    substituteInPlace application/src/main/java/module-info.java \
-      --replace-fail 'requires oslib.master.SNAPSHOT;' 'requires oslib.d6ee6549bb;'
-
     # remove "new version available" (not needed) and eddn question (eddn doesn't work in this build) popups
     substituteInPlace application/src/main/java/nl/jixxed/eliteodysseymaterials/FXApplication.java \
       --replace-fail 'versionPopup();' "" \
