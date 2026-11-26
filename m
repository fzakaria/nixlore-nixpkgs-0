From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerouting: 2.5.0 -> 2.6.0
Date: Thu, 26 Nov 2026 06:20:15 +0000
Message-ID: <593453.patch.dafdde4ac7c6@nixpkgs.nixlore.dev>
In-Reply-To: <593453@nixpkgs.nixlore.dev>
References: <593453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593453/commits/dafdde4ac7c62a7a563e36b5e77a76743b047df0
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/freerouting/freerouting/compare/v2.5.0...v2.6.0

Changelog: https://github.com/freerouting/freerouting/releases/tag/v2.6.0
---
 pkgs/by-name/fr/freerouting/deps.json   | 1049 ++++++++++++-----------
 pkgs/by-name/fr/freerouting/package.nix |    4 +-
 2 files changed, 540 insertions(+), 513 deletions(-)

diff --git a/pkgs/by-name/fr/freerouting/deps.json b/pkgs/by-name/fr/freerouting/deps.json
index e45935ba5228..fa2a2a6342f5 100644
--- a/pkgs/by-name/fr/freerouting/deps.json
+++ b/pkgs/by-name/fr/freerouting/deps.json
@@ -2,13 +2,13 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://plugins.gradle.org/m2": {
-  "io/github/ben-manes#gradle-versions-plugin/0.64.0": {
-   "jar": "sha256-tkGy5+maInkamrST1eQbL6yVWMJ9LL4lZz2jxAQkqhI=",
-   "module": "sha256-ZcaSxn0mw6BKpcgQe1fcBTWnSou6R6BITEqnGVyKbMI=",
-   "pom": "sha256-gJsgkIKiwkmHnyWPBPxGVxe5Jq4lqOpUJDkj0UG9oyM="
+  "io/github/ben-manes#gradle-versions-plugin/0.67.0": {
+   "jar": "sha256-GUlMRT4a2Dme34402vHgSX7bUpwZbBO/JDmH9D+iGuM=",
+   "module": "sha256-QaHH0AdRLSPekrrlQlOTUmUdDZjoAFY6JBOienD64Uw=",
+   "pom": "sha256-2lk3qIN1I8a2JHwWjI/lJyKtTRRQMFzPMzLhoNf7tDA="
   },
-  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.64.0": {
-   "pom": "sha256-ls50Ilh7bGzNvwDkRRq50J5OyGiO0tOrJ9jj1hD/atY="
+  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.67.0": {
+   "pom": "sha256-2vAtXwxdFR9nG4GI08/n1z2T5/FBpb4oNgmgKYm0SO0="
   },
   "org/gradle/toolchains#foojay-resolver/1.0.0": {
    "jar": "sha256-eLhqR9/fdpfJvRXaeJg/2A2nJH1uAvwQa98H4DiLYKg=",
@@ -41,162 +41,140 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.10.3": {
-   "pom": "sha256-t8N0UctypSsnB7PUpvPLA5e8L2WG9EEc0iXZlIIQhHE="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.12.0": {
+   "pom": "sha256-rpu5wPyjtfcwLuVQX8OZF0Zt3ZCpvyTgqjb+8BodI8g="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.10.3": {
-   "jar": "sha256-xQddldmbngOnfHt6saWSSD6kIIpVz8vVbgQl0oGBr5c=",
-   "module": "sha256-4yf8ulUb+BvAYa3n9yVQTzHs1iczKXsTW4uw8UIYP38=",
-   "pom": "sha256-5EB47jMhSIKpzp8Oc6AC2KdVt8xjV/xtrk19g7ze36A="
+  "com/diffplug/spotless#spotless-lib-extra/4.12.0": {
+   "jar": "sha256-c1x7WAXMftMDCCGbl3H/ibeFNZKn1rB+7e3DLbOS4fY=",
+   "module": "sha256-8Q7+qlz1/vkU7hihtJtKHntXS82jX7bP84B7pL5qmm4=",
+   "pom": "sha256-XuSKqFnbREO/bWKjUkVmtPV2FXlKOFz75u1Qsv+R8fw="
   },
-  "com/diffplug/spotless#spotless-lib/4.10.3": {
-   "jar": "sha256-gI7S1kMPDfciM/E0lKApFEQnoMDDZrSDQHjucGbNMck=",
-   "module": "sha256-yO61EDqrTCdBcVuWLGspu+wtc1PKO73IIKg4AUPYxMs=",
-   "pom": "sha256-L2Y9rKglQ7U1I3X/iTiU7N4QL4OvVMtZ+6lePpWSUw8="
+  "com/diffplug/spotless#spotless-lib/4.12.0": {
+   "jar": "sha256-7xuQeE2ZtaK6T3LSbrphN1qOlNVE028UQGfZRfrQHrI=",
+   "module": "sha256-gaG8FYg8Fra4XIBvDinS+ayCDOo8EEu2iD6dKE1oywY=",
+   "pom": "sha256-vedpt19g5qp5bGxIhM+aX0f9D8OuPjkvPYCvNS223CY="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.10.3": {
-   "jar": "sha256-APjuWFPG0S+J7OYgPsKwi/DhyYhUYl1MyNObh7IzAig=",
-   "module": "sha256-kKeMB5YdT79cLHNjicDWKmUN29c0YEeVtOix4+gnj5Y=",
-   "pom": "sha256-5a35jqu1bxociDIKfot02DFjm+YZkwiHiIrKCkZb4Ho="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.12.0": {
+   "jar": "sha256-fjyJ+mCd7/1Cwtx1VQYFKx0jaJsbhEAY8ZuD3fI5XDs=",
+   "module": "sha256-Qc9oXoSULL5Z7C2P8D1syvLw/RsvOIOq5pDG6uhAs64=",
+   "pom": "sha256-WSdkeS8j/LCuSNe9zdXL8nSYwZI8xWhySEuUpqRdJoE="
   },
   "com/fasterxml#oss-parent/58": {
    "pom": "sha256-VnDmrBxN3MnUE8+HmXpdou+qTSq+Q5Njr57xAqCgnkA="
   },
-  "com/fasterxml#oss-parent/61": {
-   "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
-  },
-  "com/fasterxml#oss-parent/68": {
-   "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
-  },
   "com/fasterxml#oss-parent/69": {
    "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.3": {
-   "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
+  "com/fasterxml/jackson#jackson-base/2.22.3": {
+   "pom": "sha256-GZH/NYhbOJ6ynCOuMYyOymZWKRUgW97qU8cipb0bO8s="
   },
-  "com/fasterxml/jackson#jackson-base/2.19.1": {
-   "pom": "sha256-tzFwCGYicYqn1sGsCpSbZVD5vRSkRnLBo/K457doLhQ="
-  },
-  "com/fasterxml/jackson#jackson-base/2.22.1": {
-   "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
+  "com/fasterxml/jackson#jackson-base/2.22.4": {
+   "pom": "sha256-UbXMV9949QpDIQ5XcHX2g5njHd5xUEVeF50knmN1gqE="
   },
   "com/fasterxml/jackson#jackson-bom/2.17.1": {
    "pom": "sha256-n0RhIo4SkQPu16MC3BABqy5Mgt086pFcKn27jMYe/SU="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.3": {
-   "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.19.1": {
-   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
-  },
   "com/fasterxml/jackson#jackson-bom/2.19.2": {
    "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
-  "com/fasterxml/jackson#jackson-bom/2.22.1": {
-   "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
+  "com/fasterxml/jackson#jackson-bom/2.22.3": {
+   "pom": "sha256-j0mcaowBe7mHoac7kfcFwi/iTsJ3fnBVx6KpE/FLVEA="
   },
-  "com/fasterxml/jackson#jackson-bom/2.22.2": {
-   "pom": "sha256-qTrVuEYvjVkgsShkepufI2NCtP1OcSh9qfcYf9hkLwI="
+  "com/fasterxml/jackson#jackson-bom/2.22.4": {
+   "pom": "sha256-o8AGiKe/jhKEURN7aPkNkTeVejcnVgg9dFVaRyQdFjY="
   },
   "com/fasterxml/jackson#jackson-parent/2.17": {
    "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
   },
-  "com/fasterxml/jackson#jackson-parent/2.18.1": {
-   "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
-  },
-  "com/fasterxml/jackson#jackson-parent/2.19.2": {
-   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
-  },
   "com/fasterxml/jackson#jackson-parent/2.19.3": {
    "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
   "com/fasterxml/jackson#jackson-parent/2.22": {
    "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.19.1": {
-   "module": "sha256-GpQP75txqcrROLbmRlagMsS82A2DieBXDbP478JMftA=",
-   "pom": "sha256-19pMaD48eSc1pvS2xxwEF0XisdcDWQNQq5rPSufzyy0="
-  },
   "com/fasterxml/jackson/core#jackson-annotations/2.22": {
    "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
    "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
    "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.18.3": {
-   "module": "sha256-mDbVp/Iba8VNfybeh8izBd3g5PGEsqyJUOmhsd9Hw0A=",
-   "pom": "sha256-N9xrj2ORpHCawhXKmPojQcbdZWE8InfZak/YKi9Q48k="
+  "com/fasterxml/jackson/core#jackson-core/2.22.4": {
+   "jar": "sha256-LTDDdc3eqWV6Hh75dUeiaUtmOzVfrLTeU6CXeCsxLRo=",
+   "module": "sha256-9IozAFtJUPkK8K7XNcKcnn5D354qTWSdt6LcLpDOlvU=",
+   "pom": "sha256-NxtoWbWMP8HAgj/mbh5tarJRupmyb33OiDu7fEOQbCE="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.19.1": {
-   "module": "sha256-SZrw5ZPg0uFL2SnjRJnXIqbtT0KxsJ4inrzUgCzsF60=",
-   "pom": "sha256-Ciaizbd+H4G9km0juNWGw5XPPYiRkyrXA3D9RhtIfRo="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.3": {
+   "module": "sha256-HoaGa0IAavelXx8YCM/LuHo6KSoi85ChXTn4//uwsK0=",
+   "pom": "sha256-J6XGZXuVXQiNr1hvK+l2kiTjNhirT0RoKhs27Zj3uQQ="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.22.1": {
-   "jar": "sha256-lB/wKbzbk+g9IJzlFsGn+4u6wH0KL6Ei9b8ZSyzXtPQ=",
-   "module": "sha256-2nBmcafpaPNqosDDxCOXdRzkfMlSsmS8KnRG2iddjgs=",
-   "pom": "sha256-NFUcbI1ypKIhX9Bf3PL05pPv+Z5uVGMr1XzyZ0R44pM="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.4": {
+   "jar": "sha256-1Mv4lHCH8wWGmCaAGROr3FBzWh+rIHShmT57xnypdKM=",
+   "module": "sha256-/fYppFUne4aWoOeVM9mVMb6n9fXtr2yrOGRmCLjLucM=",
+   "pom": "sha256-gYZ8PJnA4BTRM1VPLTDNrXjsWM8bVghwiCBOHl6zS6o="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.1": {
-   "module": "sha256-XvVBTiXAofGXClB66vPoH8vMELeV2/fz8sO74iL0STw=",
-   "pom": "sha256-0FgUkLOlW0piD5Dx88rShW5vLYEOTntMrvCANYU5qMA="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.3": {
+   "module": "sha256-6wdzfp3Um9aZsoFNMX+/Ox1m5DSZWg8aUBehu0wtwRw=",
+   "pom": "sha256-zi/vzdWCyxDmugi/CCku/kJ5ZUZODiKMrmo4oZPV5aM="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.22.1": {
-   "jar": "sha256-fc1+U77B9Wx60ni9HKCEC+vMWV1hzkTWqEOau3W5ZbI=",
-   "module": "sha256-BU8QUBvTY+X9iCI7aoKAEJ+L+gx2EGgeWGadVyC3GrI=",
-   "pom": "sha256-C8j5jHvXIyvJAyT8Y8L1b3rpLe4r8NwwNmn04t6MH2k="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.4": {
+   "jar": "sha256-L1XiuGT2NUsk1LzM1Ij3xKP85Jd/jI260HJCpo4R3ek=",
+   "module": "sha256-pd8Y3nAhyJoWYJNQ0AnghDR7uaqvGhcft1t4l6gBqZc=",
+   "pom": "sha256-y3aV5D+ZrouyQPHkMBNXx7Hn9VsKdumbyVnVGu3tXkE="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.1": {
-   "jar": "sha256-zDoOVAeRqaHLzXWEdnuEVy/9oLcoI4VlWPR96mmujtE=",
-   "module": "sha256-9BhDAoPmesN0h+Ny16vC+952P+OeAK06Y+hkQ1bRpG4=",
-   "pom": "sha256-SDRavJ9jg35z7wr4MZOyaOBdHA5j4pNP3L144m6JMv8="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.3": {
+   "pom": "sha256-jPc2Zcm9n/l0NJvxV57Ap/qxwOlu+eceM5mYTnBOES8="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.1": {
-   "pom": "sha256-gWgEG1ExNxbE/aqgRjdrDv7nixxCznOipdHEr4oboLY="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.4": {
+   "pom": "sha256-V8orRfO0AV7kLovOpLiGuqhWnqtLw0ZUy/NBC8u3qP4="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.3": {
-   "module": "sha256-Kt37kDio5g8OlWOZLC3sdYpQxDvH8ECVnYXbbp1o04w=",
-   "pom": "sha256-LIA9pFO2CM4OQ6FscvAaWf5Dg++oV6jxszQhc2bqJk0="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.4": {
+   "jar": "sha256-7JYWl8vWMZNbb7b2c0BoYcdSQ1Iftn/sELWfFBKsUPc=",
+   "module": "sha256-crfdoP4lDQIsneRW/CYEfzZWsn8xy5rtpdOrGMl8If8=",
+   "pom": "sha256-JqECkJlb26U7hkoFih7BfrUUXaiNZPs3P9iN6bNEMJ4="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.1": {
-   "jar": "sha256-hdpFt+XlZUGJY/+PDcsYQ2WwVXwVRokz9DGN3lw86EU=",
-   "module": "sha256-Nnh3PCeslU+rY6R5QpXaaTWizdoLG3QOU9V2I/pbjH4=",
-   "pom": "sha256-/hm0kL71yB/Zub/4wPgIh0fW9YaAzv9LsiiECjNCjKk="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.22.3": {
+   "module": "sha256-jnASWqj75qHTkh7bw1XHzb9EiUb3HLwJtIRwPFwr6HM=",
+   "pom": "sha256-/fvALp1B4T4yIUxdvfLkYnQip6IxuPlvJU6OnrJIpsM="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.22.1": {
-   "jar": "sha256-e583FpytBzO08+K64TXwqL0BsiWD87K0dt9DS80z5TQ=",
-   "module": "sha256-H5YXvZWkcphcOGwZNe/b9FxZ0lpBSrs+0LIngaqLCoQ=",
-   "pom": "sha256-1rwy0II4TGd/VXSGeOMk4FoWvKX5hZS+AoYiGKuL9eI="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.22.4": {
+   "jar": "sha256-2LkJh8TZDL42Gt84iCkcOiucaQAay4WSb0cKNEUUUDQ=",
+   "module": "sha256-j7tsSe7JQ2WnqfWLGV5n7GXINxmlBXylJG4dXTj8f4A=",
+   "pom": "sha256-FDkvhmfOc1u3MEGuLTknt1KOCI20y0aAbx5N0jUURV4="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.22.1": {
-   "jar": "sha256-LXZLgqiowq+3ojJ36wrSXJAJvaohkCVSHX6E+g/f1K0=",
-   "module": "sha256-w3sH04gmrLK0Cf4MGtAM/Vl2bcYUtweE8S8mct0NJ2U=",
-   "pom": "sha256-m7wFKZkhLQa4lRB69lBuT0XfNhY4tbcDPABFhVwx02Q="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.22.3": {
+   "module": "sha256-ewiLT3zg7zL7mtJdwAxzArmvlCjBdWpVj1/nGJxCm4I=",
+   "pom": "sha256-aF7zAv2H/gA6JwJuGhqMUUIBx4suz3Xg6SQRV7dLG/I="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.22.1": {
-   "pom": "sha256-ovW5so5iP9R9huBTvGJiAL1XAUBAfdcXLbMM0CFKYi0="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.22.4": {
+   "jar": "sha256-ANtQlV00CLVrEg0kjM27bLawyN2dQUNNuFMtH8kfDF0=",
+   "module": "sha256-O/LN2o1O45txdbgGGySwrfk35VjC6HoLiwjuM+n1AZA=",
+   "pom": "sha256-ucQQMQgxXc1NBUP+r3RFf97jeYJKp+/UvUyvSAZFHes="
   },
-  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.19.1": {
-   "module": "sha256-hG4dNpaScxDoCFyMS4q7MnZktflKTJkW2k39jUklj/c=",
-   "pom": "sha256-CnvXqaEln/hnJ4V6SZU8zv4uXQeSjijpbOfaDddt7Ss="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.22.3": {
+   "pom": "sha256-yXsiXtwBmmHN8euJ4nlvV+Qo7MqRDFuUQq4M5Eo/HAA="
   },
-  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.22.1": {
-   "jar": "sha256-UUZXICDlNfIvxXJWPuWsdYp9JeaS6W60Rb1TdgXUzmk=",
-   "module": "sha256-uejotTdK9EYoqNK/PCmS1hHZl1kn5As6RYXL8xhoV2U=",
-   "pom": "sha256-0REbllQi+h9TXIVx/NfBq6ZMjuBxfaVbDt2v/8QHsjk="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.22.4": {
+   "pom": "sha256-Yp6TBG2Tp3CwswZQiM3V6d/YYwhHfui9bw4CKjztq+0="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.19.1": {
-   "pom": "sha256-uyZ0KcR5L6jp8JcSsoxGbRtN5eIBrOXih8ET+KaWM0Y="
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.22.3": {
+   "module": "sha256-KG5eKSnassWy1eDwRojyR4VoaoHovKSObV+nT1LI7a0=",
+   "pom": "sha256-ec4sk+MaciqGlEr7QHQorBHiC+hTX3vdb38/6611X5o="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.22.1": {
-   "pom": "sha256-I/4aRDPfBXDLP8bg/IZjbmI+W3s82J+00amwMu7flNI="
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.22.4": {
+   "jar": "sha256-LkeV6S6xxEiWr0kyrxxdar4f04my0Qa4toZcudLbZmo=",
+   "module": "sha256-K0YGEu0c8lQSpDDtf7fvJOqjRj2SLeIacpIuMOKQAsc=",
+   "pom": "sha256-MT6heBXt1INL3EYSvnSIAkUu4yqFHvjUbZRXWRDX1Nk="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.3": {
-   "pom": "sha256-rehezbxjw22XyQcnNfQfeUGO+K0EA755gtr/9BxfruM="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.22.3": {
+   "pom": "sha256-lPv5lD7ytbMvsf2RSEP3biItD0+Z5uW599QFYjEzkAM="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.1": {
-   "pom": "sha256-okGiHVaPw6pOwsRuyZ46Yis2ZdjY6dgXCZKtHGkx6W8="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.22.4": {
+   "pom": "sha256-MQNxX6dhBLIjVRL1imERnbcSUQQG5NOZbkfH06AgFNg="
+  },
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.4": {
+   "pom": "sha256-IM3zM9IkqR5qS1SPj0UVeQ4078GcrcQfBhc/Udl6xw0="
   },
   "com/github/openjson#openjson/1.0.13": {
    "jar": "sha256-fUGEz4kfNZ7nIJWkzhy5zY88Z2Z23+cW6on6tNDm6VM=",
@@ -206,91 +184,91 @@
    "jar": "sha256-unNOHoTAnWFa9qCdMwNLTwRC+Hct7BIO+zdthqVlrhU=",
    "pom": "sha256-5LtUdTw2onoOXXAVSlA0/t2P6sQoIpUDS/1IPWx6rng="
   },
-  "com/google/api#api-common/2.69.0": {
-   "jar": "sha256-kJWXfl3s1sbdfgh8GIailOYVJXThJjoIzrDQjLzeYrA=",
-   "pom": "sha256-S1RLYWkJLsUZgYA8mqjb026OU2piE4GgPOozjLSzTIE="
+  "com/google/api#api-common/2.74.0": {
+   "jar": "sha256-vz54p1jfDjWYSv75ds9rsp++X8jlHJhjMmW8zUP2o8U=",
+   "pom": "sha256-avCwCxLgju1fPvvSv7RC/JnVrOkpla5tyh3WsRgrsNY="
   },
-  "com/google/api#gapic-generator-java-bom/2.78.0": {
-   "pom": "sha256-Z3oTNwDLS+t0v1rXKp9idFSH/uZl/ShzCog6BiPCZSM="
+  "com/google/api#gapic-generator-java-bom/2.83.0": {
+   "pom": "sha256-H7K2bSABD97cEt3SwWPlNcjlOxgDlWhd3z2jKFx7xEI="
   },
-  "com/google/api#gapic-generator-java-pom-parent/2.78.0": {
-   "pom": "sha256-wgnfExunLGfBL5WB09NvGS1aGRnUO5XLFGDwCPVYm9o="
+  "com/google/api#gapic-generator-java-pom-parent/2.83.0": {
+   "pom": "sha256-5kPDME5ac8+p8EI//mwDa/6st6ArQiDsAM4CEsPszk0="
   },
-  "com/google/api#gax-bom/2.86.0": {
-   "pom": "sha256-aOFFh2WQ8XzvERTO/YEyUh72gQwWrB/jFsadn3n1EMk="
+  "com/google/api#gax-bom/2.91.0": {
+   "pom": "sha256-yZcMKSxyDAp9O0CFZgesugFSYofqZrwJO0g9prCTKFE="
   },
-  "com/google/api#gax-grpc/2.86.0": {
-   "jar": "sha256-Y/0OMnRlcbragZ2/RNsHyCVVZPYjd5ocErZTm32CS+0=",
-   "pom": "sha256-UKDabL1/31T7bPUmKbLfBzcsu4IGv8gxscaOniLpdPM="
+  "com/google/api#gax-grpc/2.91.0": {
+   "jar": "sha256-dpJYj0/FtAoqZ1L4LNI+AW+yw+mxufQ8yqN7iVBA+HM=",
+   "pom": "sha256-NNlV1KKxiBpbkCiixbbptPrMHG+8XuFjGpMjsu71wGA="
   },
-  "com/google/api#gax-httpjson/2.86.0": {
-   "jar": "sha256-K/pjhqOjJp5VPTMy/ysXIuLSolCiWeDCCFVQ02UuCPM=",
-   "pom": "sha256-viRYIzNCvd7EVvnOH1ngIelEdOxloZbF8lzqkyEqyro="
+  "com/google/api#gax-httpjson/2.91.0": {
+   "jar": "sha256-aFmMIV+jqz+dXDBIqe4wBt+DSn2YG3HT9z5fg/6L/IM=",
+   "pom": "sha256-v1lv91rJ1A1JDsELingXvVRNXiA7jrap+rpEzYcAi24="
   },
-  "com/google/api#gax-parent/2.86.0": {
-   "pom": "sha256-kWhc4DBblVYnXreO6hFBAyrPYlstbUp/AlL99WyrqGM="
+  "com/google/api#gax-parent/2.91.0": {
+   "pom": "sha256-rhfod+XzCQ8F9OLsG0BGUXyNzJwF5LnQ64JCUq11eA0="
   },
-  "com/google/api#gax/2.86.0": {
-   "jar": "sha256-eFNR+/hFZDE5MHnbnx5Ez5+ASHk8SwwFS273K4uFrB0=",
-   "pom": "sha256-c4ddxJYZTmJUym5dLpWqrTJJRC/eXS+ob2XLwjb4964="
+  "com/google/api#gax/2.91.0": {
+   "jar": "sha256-HKeD6rdS+7R5T0cMF8duIJ4QOgLq+H/3Uic1fSmsBAs=",
+   "pom": "sha256-UtgXfup0XK8kBW4v88l7Mqw7oZPvwJ9PNff4mryeMxc="
   },
-  "com/google/api-client#google-api-client-appengine/2.9.1": {
-   "jar": "sha256-fkNWY3r/N8CLK6ykLVQ/h28j4U6kGkQnXR0SOy4q/ws=",
-   "pom": "sha256-pvUJN+jlIXC3upNjDT7GNKBdX17hJKBxpyYzURbnIsM="
+  "com/google/api-client#google-api-client-appengine/2.9.2": {
+   "jar": "sha256-bhxHieThC+vL5zy+Hx6qiNhLIZxBWMuRI8eMdQ1TaZg=",
+   "pom": "sha256-QvbUhu4dB5DRpCAKP8swt4YnCjRFyUn58wLkRy/T9q8="
   },
-  "com/google/api-client#google-api-client-bom/2.7.2": {
-   "pom": "sha256-o5uDySbr9qL5GIOI3FQpvHQcs90QFld1UyBnGD99M6w="
+  "com/google/api-client#google-api-client-bom/2.9.2": {
+   "pom": "sha256-swqzWip1w3qt/M3nQJPdyXF1T6VI16gAnKVxby0tB1c="
   },
-  "com/google/api-client#google-api-client-parent/2.9.1": {
-   "pom": "sha256-8iG0/7MR3ObotvoNuuIb4nMnMB4kwJW6QE3E7dSqf2I="
+  "com/google/api-client#google-api-client-parent/2.9.2": {
+   "pom": "sha256-cqTt15b6zdtE+q8ry7AuCGpcZrz6dPLi6H4jkh8XgnY="
   },
-  "com/google/api-client#google-api-client-servlet/2.9.1": {
-   "jar": "sha256-ff6ztN09eM7+Z9qpEWvng/MkARNBDMDrA0bKlqyd0ag=",
-   "pom": "sha256-uoXoGbqTQQihj39gcAHK1EFlgAhn17Y91OUvQMOdkUY="
+  "com/google/api-client#google-api-client-servlet/2.9.2": {
+   "jar": "sha256-6bjamYHL7fPccukqM3e0DXTPmayOUlRouFFXOL39kPA=",
+   "pom": "sha256-3ZdMN5b6G1yYLxhUUTLoEx/CLvBtx7rg93e7HVUfpJI="
   },
-  "com/google/api-client#google-api-client/2.9.1": {
-   "jar": "sha256-XCsPm7ZOFstslwingveLLjA8harPlvcWkinxOMIMr5Q=",
-   "pom": "sha256-GqGkM3rpdJ1CC0gIjL1jLX4iZNUn1z1O6n28iJ0vVh4="
+  "com/google/api-client#google-api-client/2.9.2": {
+   "jar": "sha256-BLa0MzZ+dwVBwZEqWpgg0A4Gl7cUkOVr7MvRIOWUngc=",
+   "pom": "sha256-JVJT8ql8AgULM77BfnfDQWAnlGoR0YvQnPt/ke3HT6A="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1/3.34.0": {
-   "jar": "sha256-NGbBYnVbyjbrJUbq0/cFS5X8MXsEdUfjZADzxtVil/s=",
-   "pom": "sha256-fLPmSmwhZtSefIPVGSmpXYQAiu5iWYuGkkZJNdhyyB4="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1/3.39.0": {
+   "jar": "sha256-8a3ud0408Uso0ord263l2p1v5LAHq9vKy1cHa1kSWSE=",
+   "pom": "sha256-K5UwL6qEicajU0tMEapRqMs0Ryxidy+njgfvnuyXzLw="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta1/3.34.0": {
-   "jar": "sha256-baSp3EAsLJ1p3al5t30d6CoxpLucR9yUwdw412msIaA=",
-   "pom": "sha256-5Xko6CNCR/8/5iDXxfdm0Oc91nFL4Eb1v1ETCdpA3Co="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta1/3.39.0": {
+   "jar": "sha256-nBKi0xaVuxFhLBBLWnP8yVeEw1W1Vr4x2scOEQqWGY0=",
+   "pom": "sha256-sKXs44XzdgDBzIQjMhSnFdbSJu6+funglZbkElPwdI8="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta2/3.34.0": {
-   "jar": "sha256-+ib6zz1oq5zWgr4r1ayjvGByB8dky7Wnxn3FycZSd2k=",
-   "pom": "sha256-V56I/46IhBUKhfIp818MLaTZlLGPK0tKKtKMZ2MsoUo="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta2/3.39.0": {
+   "jar": "sha256-TXhz72WZDSyS4W+6uNNYcKDoJ7EyXCOShqrr48e8T/c=",
+   "pom": "sha256-gi5jE0S6ZQWFKK0wVU1RvV9F4YazDu2g4VTTLpt5Q+0="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1/3.34.0": {
-   "jar": "sha256-6lApsCECNZ3QaQ+6rFuqDhz6uENFBH3KaPFd3LvEzes=",
-   "pom": "sha256-hHTR2OYAS3nKLUe+n6S/8rb21PXEZVmpmj+mVz1LBu0="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1/3.39.0": {
+   "jar": "sha256-1TPjiabtpo6tkvZcUxq6wIrbxFCRWgBdYPy9tpuqhvI=",
+   "pom": "sha256-Nkwh6vuQoKvFz7pZXNTmYv6RpVAqGXQmmcE5mI+Y0qY="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1alpha/3.34.0": {
-   "jar": "sha256-UDGpxYtXxBCsJ62ynAXTHXuGIPKMtDpNO0ynsOFuyvI=",
-   "pom": "sha256-lLD8C9MNnd3l12ICmmnyLSF2HJO0sGsGuz1TUH4MoO0="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1alpha/3.39.0": {
+   "jar": "sha256-1rNgOJdPuRuQtlh3yqeKRfPtkwrcNZOa2HWy0nagCn4=",
+   "pom": "sha256-qrNIxGFLVX6x5uuHxQMAebUyoKdLhBMzn0fTunaqSEo="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta/3.34.0": {
-   "jar": "sha256-2tkCiXt6BeAHdHj/6tk1ifuIRpra/q+zYcc4AFXWLyw=",
-   "pom": "sha256-AdVo3Ot0IuM5iSETPvSePD+3GVTsYIcx8pPn5LXaWt8="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta/3.39.0": {
+   "jar": "sha256-46vr3zv43/KxOhw2XBb7wrHY83G7/Bu4UFeEMCpYp8E=",
+   "pom": "sha256-QKcBPb9DxpcmYG5DgRGN8wr2eMZTxQmKwXEyraT/1YQ="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta1/3.34.0": {
-   "jar": "sha256-Ybenjo646+VfbCW0O/N4BLM6amyZ2JLKKNfKaf5cO64=",
-   "pom": "sha256-umdnzj8qDIiX/aSgAqNvPMJKZe4dhELHj2EUcW7BxDY="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta1/3.39.0": {
+   "jar": "sha256-rGyAQbQ5jzRr1pu2YQ4vzykYTWa0iJug/wR9vu2R7XA=",
+   "pom": "sha256-UNAWXBBAGLYmToN/PfiJdq8+MWPGPsaY78bmYvMVK1A="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta2/3.34.0": {
-   "jar": "sha256-QNWjfZCFCXALmYcH9eqiJUHPkwI95iEd+UwV1Zvtf38=",
-   "pom": "sha256-oBkI5pOW/54wap1eSdwCdiELy2ywQUcF9rzTApIUQjI="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta2/3.39.0": {
+   "jar": "sha256-aqseQtKa2PUwMErQJEzMQG2n9135AZ1X29t2Fp7vwhM=",
+   "pom": "sha256-XfDS/Mq6SQ8vdwlB1Qnd+gJLxw8iTXwiyagVw2idrEI="
   },
-  "com/google/api/grpc#proto-google-common-protos/2.77.0": {
-   "jar": "sha256-n0arc6FtZC6k0SceQvJ+eHdgeSSy/Ow/tWs7frUGtTk=",
-   "pom": "sha256-MYQ1jomfSCwCviDxEB0xsIo3WPajPtYjdJmE7pwT7uA="
+  "com/google/api/grpc#proto-google-common-protos/2.82.0": {
+   "jar": "sha256-O2XaWfgH6mtPJzNcQbj+Zp5apt+FtUoQm4katWll/D4=",
+   "pom": "sha256-3jpWGb+EXQ1R5pafPxQWmFdAJ94BJSnKy1SEqTynZm0="
   },
-  "com/google/api/grpc#proto-google-iam-v1/1.72.0": {
-   "jar": "sha256-3ovATu9qU/jpiOD/SdEDi127yBcxwi6wMJesTGFEWDs=",
-   "pom": "sha256-zgJGSnR/MY2IUfckmYqbRYHlaRCsMRRosvV2hbd3HkY="
+  "com/google/api/grpc#proto-google-iam-v1/1.77.0": {
+   "jar": "sha256-E4YnkWdgrcxMuqSKHauUdSENDxvtVt3QCq9Jln8miFg=",
+   "pom": "sha256-C898AGxo5+aDL/oNTC2XVBccLaWNWlH62tweegUO+DI="
   },
   "com/google/apis#google-api-services-bigquery/v2-rev20260731-2.0.0": {
    "jar": "sha256-+P7op6L9YuasKElDw4mTmA1BEyUNdwJDxM6qw0QdWEk=",
@@ -303,16 +281,16 @@
   "com/google/auth#google-auth-library-bom/1.30.0": {
    "pom": "sha256-mSCzPghCOTmuWu2116O+wBWYvyZkSti6bnul2ov3ajY="
   },
-  "com/google/auth#google-auth-library-credentials/1.53.0": {
-   "jar": "sha256-ms1vkDLA1+XaKQ30CCS+mG1NRAvIyC4Ke4MkaGJ0Sig=",
-   "pom": "sha256-hrw43VgJe6S0i/aeKH64LuXDAPNv2F2jTwKc2TWug5I="
+  "com/google/auth#google-auth-library-credentials/1.58.0": {
+   "jar": "sha256-WAcPXcXM1gf6M2AlTOFzDyqiH7JzWIGraihzK8s8SY0=",
+   "pom": "sha256-HiTvE7BTyrDnBEUhR3eYqfTbYUoKmjpIJIpLBer1sbs="
   },
-  "com/google/auth#google-auth-library-oauth2-http/1.53.0": {
-   "jar": "sha256-VOgR9fpGOo1GKnB6fXDIQdCf3E60tLvRgil344EtWF0=",
-   "pom": "sha256-sW+Dq0kTIjz01CPnPLimtUJZj/PkRxBYN8UGpXCWHG0="
+  "com/google/auth#google-auth-library-oauth2-http/1.58.0": {
+   "jar": "sha256-uWOCMupyfCGFEsugW7TdruyV5OI50nEMN8l58ex3dkg=",
+   "pom": "sha256-mGgYHxumVv7pBXZzQ+JSR1h3x0COc8r3lSwKn1LboAg="
   },
-  "com/google/auth#google-auth-library-parent/1.53.0": {
-   "pom": "sha256-VlsOlerQc+5+N6BIh+DE+8VHLvi4swRA0JU3R8H4fcE="
+  "com/google/auth#google-auth-library-parent/1.58.0": {
+   "pom": "sha256-z86C7H7dQm6LN5vOz0g+LZpda873kEgnvklFq/eVuJM="
   },
   "com/google/auto/value#auto-value-annotations/1.11.0": {
    "jar": "sha256-WgVc5CVTM7M0bhqHA9pb+P8ElTIob9zTFxLWJKvhEd0=",
@@ -321,39 +299,39 @@
   "com/google/auto/value#auto-value-parent/1.11.0": {
    "pom": "sha256-Wg0dcYVS6KRdzOASjRtrliP6lxqCzSRXUyM7pyCMsp0="
   },
-  "com/google/cloud#first-party-dependencies/3.68.0": {
-   "pom": "sha256-uz5UkBV5gmNMnvq+hN6Tsa4G5ZHogDXzL5EWgT+Q/v0="
+  "com/google/cloud#first-party-dependencies/3.73.0": {
+   "pom": "sha256-Av6JVCH7rL9vOWOcuPi31A5abNMl/27h8DQxeCkF31o="
   },
-  "com/google/cloud#google-cloud-bigquery/2.72.0": {
-   "jar": "sha256-CMXTKjIpc5HeMM9gjeRcNUFHhrMHRNBVaN59o94Bhws=",
-   "pom": "sha256-avs8gRqdb/HeAfscorHXUKylFMu86GkbpRdgjUmj4KU="
+  "com/google/cloud#google-cloud-bigquery/2.77.0": {
+   "jar": "sha256-AAtM3spGBOo20sJgsOGumhFLpZgzZcxWynLRGX/7xl4=",
+   "pom": "sha256-Xza2/i9bq+OuhgIDaceuTHp8cTKeU8UskLZH0DhRIHY="
   },
-  "com/google/cloud#google-cloud-bigquerystorage/3.34.0": {
-   "jar": "sha256-6pbaAfazrYZeVdEg8fzGVskMtQ/KMnB+9wtKIhGaMQU=",
-   "pom": "sha256-yj3gw96zC9CCSVAeoc0uU7o4T2b3+/RGlvWfw3XPNYI="
+  "com/google/cloud#google-cloud-bigquerystorage/3.39.0": {
+   "jar": "sha256-GhgVMJVhPPMQ3+laGC8sJxQdUdG47kl7mv5JxIaIRxI=",
+   "pom": "sha256-plK/hxV2wGs6wmZhBNw8ABMvjQJSTusLcnm1DLtghv0="
   },
-  "com/google/cloud#google-cloud-core-bom/2.76.0": {
-   "pom": "sha256-Vmz7yq0YLEpTeiv0Og6FggJmLXhhe5/VdQd6bBsOcas="
+  "com/google/cloud#google-cloud-core-bom/2.81.0": {
+   "pom": "sha256-6P2AK3aytqgw1GI0Hh7So6JwKdAyqr8w5+tMYEFD92M="
   },
-  "com/google/cloud#google-cloud-core-http/2.76.0": {
-   "jar": "sha256-thI19+MW8lHWVxIDjU2aJqrZM8D13RfH+VxRK1SvW+8=",
-   "pom": "sha256-MyuVnHB5MS+e8yPXeRYUhbtIS7mh3U6Z0bsQOiL9r4E="
+  "com/google/cloud#google-cloud-core-http/2.81.0": {
+   "jar": "sha256-Wh2Pa78f6tpN2FnXXhsTHmW0AeoA2GU/gxMxItSWpuo=",
+   "pom": "sha256-UUI1XLiTxYQMhUZS77uNxMGm5ulHA5ngb6LQjIEDUNQ="
   },
-  "com/google/cloud#google-cloud-core-parent/2.76.0": {
-   "pom": "sha256-S/+XJpIuPHszR1az1g6YdQrwk4/9P2Q3IQxhzdsP7g8="
+  "com/google/cloud#google-cloud-core-parent/2.81.0": {
+   "pom": "sha256-luEXJM/QkCei0dER86uHlGHh5pUryuXlUS9Y/8s3+yk="
   },
-  "com/google/cloud#google-cloud-core/2.76.0": {
-   "jar": "sha256-V52w6aAEkfTkTj2eaS20TBvo9Nw8/Q2uEJ+3Nlhu5c4=",
-   "pom": "sha256-94hBsp35zJi7AASz/Jgh5aCdiOKObHjIReytX+uQ2qI="
+  "com/google/cloud#google-cloud-core/2.81.0": {
+   "jar": "sha256-9xz8nI34dN0UPwOGxoeMbaygrfZfH7SKotFY1zNDSS8=",
+   "pom": "sha256-8IyURZW5p/tz1zKdfsa+HoRfp/rCtjG/zDPj9qRbdoQ="
   },
   "com/google/cloud#google-cloud-shared-config/1.17.0": {
    "pom": "sha256-G6+ucuK+eVDVlWs5OFy5Z7I64enW9S8opGpfpEsvg7A="
   },
-  "com/google/cloud#google-cloud-shared-config/1.22.0": {
-   "pom": "sha256-h13IaM1u1mZXmt3CqbA9fo0HjS/mYfDXxbD/3rmMUQk="
+  "com/google/cloud#google-cloud-shared-config/1.27.0": {
+   "pom": "sha256-dnxvQn2ip9Qk0MZkfqfw1N5VEPLunfgvRsv7diPAjVU="
   },
-  "com/google/cloud#google-cloud-shared-dependencies/3.68.0": {
-   "pom": "sha256-xkZ67D38UyOn1qeHK7D8YvB7xpy3A68lJ7FDqh05t1c="
+  "com/google/cloud#google-cloud-shared-dependencies/3.73.0": {
+   "pom": "sha256-Xalz4UcLNO1mM8CGn9AjWzuXYcP16eKTOSSR1pGvE5c="
   },
   "com/google/cloud#native-image-shared-config/1.16.0": {
    "pom": "sha256-oC9dmGuHE9zoAhed38jE3fhUhpEs2ygKmLKmB0KEbiY="
@@ -361,22 +339,22 @@
   "com/google/cloud#native-image-shared-config/1.17.0": {
    "pom": "sha256-oI+9hHMAJ/x1SuKNAnOG+uhygGTdShtkKPnoIf4RKfs="
   },
-  "com/google/cloud#native-image-shared-config/1.22.0": {
-   "pom": "sha256-PI/ZjzvEuGTAZ8pU5xiyuNTgaQCK1sn+/d4DBEE5s/M="
+  "com/google/cloud#native-image-shared-config/1.27.0": {
+   "pom": "sha256-5lYbRsEGTMHvF5g1vi6pthd08hiNrMcUOJGuVmO8ujg="
   },
-  "com/google/cloud#third-party-dependencies/3.68.0": {
-   "pom": "sha256-1hWRpqKzNxaYChMmXqNrczhepGYcjZw5BYLOIpzWwRU="
+  "com/google/cloud#third-party-dependencies/3.73.0": {
+   "pom": "sha256-LYA3Sb1PPTyT4tZIGxoVxJ0NXpqlrCRuSWRjX3vfkZs="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.14.0": {
-   "pom": "sha256-grD2aUxXWKuLsH4FYwII1Q9YnUteBP0KBG1Zzfe6PR0="
+  "com/google/code/gson#gson-parent/2.15.0": {
+   "pom": "sha256-M3Zkswrem2bjc7bvyhq6dCHB+P9jZDuKqLbQXY7+jos="
   },
-  "com/google/code/gson#gson/2.14.0": {
-   "jar": "sha256-LL0Rm/GWHCh4gxCWPcgLpl9Yze7B3ROci9sSQPqiw28=",
-   "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
+  "com/google/code/gson#gson/2.15.0": {
+   "jar": "sha256-ltPdhD3CkR3gHNq81QBky56GA1MQKgp4yW/YM9OW/H0=",
+   "pom": "sha256-QmvJaKTlIYZaWN0XpgOJ/tYZWhw1fj64vLfK4xOHvK4="
   },
   "com/google/errorprone#error_prone_annotations/2.38.0": {
    "pom": "sha256-MAe++K/zro6hLYHD/qy08Vl5ss9cPjj8kYmpjeoUEWc="
@@ -385,10 +363,6 @@
    "jar": "sha256-U2S8byLnLpgZXkBqWNO6HAn/oR3qBylZLLhw3C3kBW0=",
    "pom": "sha256-2AyImkpvcR9pRfvueeBewkexeKVn6dWr9Y6ybr8KB1I="
   },
-  "com/google/errorprone#error_prone_annotations/2.48.0": {
-   "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
-   "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
-  },
   "com/google/errorprone#error_prone_annotations/2.50.0": {
    "jar": "sha256-RmdySHfx03pokgLaGR4j76dlfGLu+TzNrEBuzP5c3Qo=",
    "pom": "sha256-caBoDSdzJLq0a+xLAPbxEcG3lKkx0NjNp5vLkkaYL5I="
@@ -399,9 +373,6 @@
   "com/google/errorprone#error_prone_parent/2.47.0": {
    "pom": "sha256-I2ipkMemMJXh0NREWdWkCS8Osx+FYr0SzfDhyHe2poU="
   },
-  "com/google/errorprone#error_prone_parent/2.48.0": {
-   "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
-  },
   "com/google/errorprone#error_prone_parent/2.50.0": {
    "pom": "sha256-q/RaAZ2xJbUP9VE07Cr5SuNRl2EDit8KYLm9e0uLYlQ="
   },
@@ -416,8 +387,8 @@
   "com/google/guava#guava-bom/33.2.1-jre": {
    "pom": "sha256-idCHDWKYHE6gWxx/R17+9JxHZoXSE4Do8Fdd1P7xXvw="
   },
-  "com/google/guava#guava-bom/33.6.0-jre": {
-   "pom": "sha256-/PJ1Q96kxHV9O3ZIsv0X2f6lNv2GVajr8SAd9QlA1zw="
+  "com/google/guava#guava-bom/33.7.2-jre": {
+   "pom": "sha256-mgMKBQv2/PekhUM6GWt0ZO6FIHHeW/ZtEJXujntGB+8="
   },
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
@@ -428,11 +399,19 @@
   "com/google/guava#guava-parent/33.6.0-jre": {
    "pom": "sha256-N0vTH2Gxz2Er7pqy5NcLvfd92FpJtDH4CdT73JAfLdQ="
   },
+  "com/google/guava#guava-parent/33.7.2-jre": {
+   "pom": "sha256-qBVw1TyHEDVeAhakQFr6k4NLF8TN0O2aqL7t46Eyu74="
+  },
   "com/google/guava#guava/33.6.0-jre": {
    "jar": "sha256-3Fc+H8pP1UVPSl/T19ot8DACh2pBdbr8FKlZgN13E7M=",
    "module": "sha256-K69zzoOa5I5LngCD4law5Y/Dv4/Hj8P755e7yJARIW4=",
    "pom": "sha256-tFt4lEKABUMRxT2pJwgJ+0Dcq8QIzmbOVXMAmbT1fTI="
   },
+  "com/google/guava#guava/33.7.2-jre": {
+   "jar": "sha256-tTCUIlf7k1+LLPql+Otb1ZxVX9jo0BuM6YkS4HfqYGw=",
+   "module": "sha256-cXC0K9xqnL/XiiFC1t+0I0c1A8WEvtuuhdJDWdylAp8=",
+   "pom": "sha256-XRUBqXIw+Q31TqMxZIMaYcZxSosqTGoE6Qu3KVgburw="
+  },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
@@ -647,79 +626,79 @@
    "jar": "sha256-jT6dOGTlFDioozOR3EafBtLYeCeO/HhLeKxdTA1c/Ic=",
    "pom": "sha256-wOqOkikCo/a/anm8xHr4Zz421Bxbrvx+bmpDGR7ZJos="
   },
-  "io/grpc#grpc-alts/1.83.0": {
-   "jar": "sha256-Qj0pMrbb31Ais+2r1nhONhNSghlsM30E7Lb9B4puMY4=",
-   "pom": "sha256-nt2TfwVNDYpGpdaUDE5uH3pFzehBgK0oHn1ZRCcDCak="
+  "io/grpc#grpc-alts/1.85.1": {
+   "jar": "sha256-FToU/7jLVKQ1lbvzCCOgefdiXfNOtTZhWcl2CBiu1Lc=",
+   "pom": "sha256-BC7Kei0KeAQjIwbfaT5ptfLrncN1PRk5QtQJzNbxltM="
   },
-  "io/grpc#grpc-api/1.83.0": {
-   "jar": "sha256-xsTffeZBom8CmTwXaicVhYTD1GKOQLVKx9dQ5+ahvOs=",
-   "pom": "sha256-8uKJPNpZ7rNFl/8XhPbSX7Hn8lLPFt6hO9oC5d712qc="
+  "io/grpc#grpc-api/1.85.1": {
+   "jar": "sha256-FZNxzn7LHecvkQVxQ294ZrqllcggJx/LkwlhISt8Y2M=",
+   "pom": "sha256-pZjWlV2EmateYpHD0utAzAGHlTMfvYjLMZE0Q0AoESs="
   },
-  "io/grpc#grpc-auth/1.83.0": {
-   "jar": "sha256-ERGm9wuiOMgGSdvCW89rv3J5gZgCCoF5dfBZ+qAHLiw=",
-   "pom": "sha256-UU+POqEoecq6rV0etSPev6H70pCDoWZW4e03tYKHhK4="
+  "io/grpc#grpc-auth/1.85.1": {
+   "jar": "sha256-A2v8h1DiHKtT40u0S7RNvw0p+m0yu2PlrtNFSt7ciUg=",
+   "pom": "sha256-CwmgX9skLAhEKECsG5q1GUzRwIQR1hPG1icbtRZfypg="
   },
   "io/grpc#grpc-bom/1.63.0": {
    "pom": "sha256-nqMKp9l0wA3Qo962cZSovF5pOkDvitBB+hR40Ts+vv0="
   },
-  "io/grpc#grpc-bom/1.83.0": {
-   "pom": "sha256-+nfPKavhJO8M6InIonGcz0vnCSU8uQMbMLJhO19PXbk="
+  "io/grpc#grpc-bom/1.85.1": {
+   "pom": "sha256-1n74SWm/uZtT3fSklZWI51+VzoZ/4xBuIOudKQh0FEY="
   },
-  "io/grpc#grpc-context/1.83.0": {
-   "jar": "sha256-x4GzF+uihn0UIhzmNwKZfM+l+K5lpyqRF0Wgn7HDJZY=",
-   "pom": "sha256-uCDJzHrPo8q8VjJJllzRIAacTUVkP3PjuniJnyWP+DA="
+  "io/grpc#grpc-context/1.85.1": {
+   "jar": "sha256-RKX0mGot1LeR7ss7DcbtHxMFWZtLJOeQvUIhAVYGhtI=",
+   "pom": "sha256-SCVODPrhgYfau1ImwmGNH8IIqOvecXKxpej4/5hlJ8A="
   },
-  "io/grpc#grpc-core/1.83.0": {
-   "jar": "sha256-1p/uOHS6GvnLVdwGvWeFZ7PZDf8rotD9ZfUiQIUkb1k=",
-   "pom": "sha256-dJZX/OacvfRnsih5/Eao2G5QYps9xuK7E/Xxy0/iW5k="
+  "io/grpc#grpc-core/1.85.1": {
+   "jar": "sha256-+E5xCOAnQFqhDNa6rjjvX0wWENK6diAVF7Nq4WbI6Dc=",
+   "pom": "sha256-1H+hiGBPbLFEpGp9QKp7fWrjCAag+hALcM0/vbSOhH8="
   },
-  "io/grpc#grpc-googleapis/1.83.0": {
-   "jar": "sha256-uwjB5FbPmCmkJFFAXza+DJencklHC8ys8GKDEygRVW0=",
-   "pom": "sha256-y7nFVGbupMl6RbZI4usFC6x7eLUqtfQfsWnWr8nEdx8="
+  "io/grpc#grpc-googleapis/1.85.1": {
+   "jar": "sha256-G7PFFviP22oqH4HtuF08SQJb5OiU0Of6AoV6JrIXI1M=",
+   "pom": "sha256-z56BSTPwcyLZn5381pXi70OCjlUm+sfGJLw8DrTINFw="
   },
-  "io/grpc#grpc-inprocess/1.83.0": {
-   "jar": "sha256-K+f9igefbgS647jOSuh00YRvDqJTsAH84Un35RMPGYU=",
-   "pom": "sha256-Xar3aXo/XXYspWj5MMyru0Nx5mopt4uevVk9zejjRrE="
+  "io/grpc#grpc-inprocess/1.85.1": {
+   "jar": "sha256-31QeO3LaKspAmEPj7DS+hdqhZtB+OgmC3Q5b0FB/Gcs=",
+   "pom": "sha256-mrBKRJAmXlvn96NjhcyfkJilsVYIh5GnjculuV+x9ok="
   },
-  "io/grpc#grpc-netty-shaded/1.83.0": {
-   "jar": "sha256-yEY196s41+/Ffb1SdDSfd29ayI1p4uwkBbINQg93rmw=",
-   "pom": "sha256-eujbLdMSvPdyT5LdjKgblEVOpQ/7cOqCuBm+2SU1Uwo="
+  "io/grpc#grpc-netty-shaded/1.85.1": {
+   "jar": "sha256-6nX7gpUXck1Awevt1trRNisoQgNxZyWhta50D0yRkx4=",
+   "pom": "sha256-vdrfyAnB19PMAbDJ0QvpoeCjuwQXnJ+il4QizMXvDNE="
   },
-  "io/grpc#grpc-protobuf-lite/1.83.0": {
-   "jar": "sha256-r1iLyARpY7bVZ3CngEMDpoFbDmzx77P0ovT5USCeejs=",
-   "pom": "sha256-rnfbUYjyWhWYBDwBGt1MZcU0vd5KM0ynojkAqQOsgrY="
+  "io/grpc#grpc-protobuf-lite/1.85.1": {
+   "jar": "sha256-TZPwHPEF7bh5ouxJzzmjcKJgOvRtJktNXKtkUon8jss=",
+   "pom": "sha256-cbTo1M9HgkvwIwoNNDHV9EIOrI3P3IpOoVGYrKvzKKg="
   },
-  "io/grpc#grpc-protobuf/1.83.0": {
-   "jar": "sha256-pHHO4moQxG6c4YaFS/x8MA2wuK7041paL/MNk/rzT2c=",
-   "pom": "sha256-/+Owa8rLUlnQziRR/t53CfZBlrn4uX5mCwl0jhhk3Vw="
+  "io/grpc#grpc-protobuf/1.85.1": {
+   "jar": "sha256-CLwTa3npP4Aw4WdESWD9P9gPxUI6F4qEoyy90C3nXlU=",
+   "pom": "sha256-WVV3N5Ffe59Mp6X6IOIlV2RP+7xKe7WdoSpRTZHtd6I="
   },
-  "io/grpc#grpc-stub/1.83.0": {
-   "jar": "sha256-tRsR9M9I5BOmdss5NFsanbiJQ/xk2wgb+OcR4W4laAs=",
-   "pom": "sha256-Z8UbfIZRZGTiUvvI+hgOEPcNf7IvqZNvdwumiGO3tMA="
+  "io/grpc#grpc-stub/1.85.1": {
+   "jar": "sha256-dVtNvMv6PqaLvW6K94ymmXybEYcQ5sGUBY3VWvGs28Q=",
+   "pom": "sha256-Q4fczsLSK0bh9BKi7LBS3oNoOcXrC12AFifK2jSZqLc="
   },
-  "io/grpc#grpc-util/1.83.0": {
-   "jar": "sha256-pp4VRQR7NQYnsxTddOmJtwNeDbjmf7fFGbV9ZkcRqS0=",
-   "pom": "sha256-lQidPutjs4ioekjXlSP2d7twgpPi1c9tHTg2wp/T3Qg="
+  "io/grpc#grpc-util/1.85.1": {
+   "jar": "sha256-EcZ8uNBRDp5ubBdJQFDfhQNQdLLSqylqpB+h6Athy40=",
+   "pom": "sha256-4CxxzpiMD3n2Be+KlQZbB5jp6jTwWCtAGAnVhIXfCo4="
   },
   "io/netty#netty-bom/4.1.110.Final": {
    "pom": "sha256-pJvhpK0fi/FwwdwWKLEYG1Hm2c8qJWRapyKZQJW7m/8="
   },
-  "io/netty#netty-bom/4.2.17.Final": {
-   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
+  "io/netty#netty-bom/4.2.19.Final": {
+   "pom": "sha256-eM1BXc/c1VDXgcZMmgO3Psc9w0ymX7nlZ7a4Tk3+QaM="
   },
   "io/netty#netty-buffer/4.1.110.Final": {
    "jar": "sha256-RtdOeRJarMBVwx8YFS/cXUpWmqjWAJEgPQuqgzlzrDw=",
    "pom": "sha256-cQrBnMAc2A32vpo/qtPCIrShoy9LVRN74HtgmdXaNWI="
   },
-  "io/netty#netty-common/4.2.18.Final": {
-   "jar": "sha256-XZfK5WaWhYcjOWmO/hP3T+PNstzNs2ljsjUr2VrPcHA=",
-   "pom": "sha256-2HGU+APhvchLuNWpgqKLV7mdodbnHswXL1LkzQDkaRQ="
+  "io/netty#netty-common/4.2.20.Final": {
+   "jar": "sha256-WAf+9+thm8Cl0cDmyDGZ6pvKhQMgOj63PP3M7C0hV0M=",
+   "pom": "sha256-zG6VlcyFiD/kaBOO5hZB+ipzJp5sMk3M5GTEKjsnHJc="
   },
   "io/netty#netty-parent/4.1.110.Final": {
    "pom": "sha256-aFra83Nmb8FUJ8gQ+K/zpP4ZSpfH7XS2nQfFSPDULxw="
   },
-  "io/netty#netty-parent/4.2.18.Final": {
-   "pom": "sha256-6rqKAefae5E+rLkVj5UprByCj5LO68W8El3akT2TaFU="
+  "io/netty#netty-parent/4.2.20.Final": {
+   "pom": "sha256-lSS6vzD0vd1Ui9ULAPiSUtuDELrfU/xc/djfgeq/WeA="
   },
   "io/opencensus#opencensus-api/0.31.1": {
    "jar": "sha256-8UdNR/S2sAFVitJ7lS417aXMcUZ4iHf8UpOMbroks4I=",
@@ -729,52 +708,52 @@
    "jar": "sha256-PqmVtVpAaL4imJtwzCmk14jC0yjR1QYTp6mv0T/dLQo=",
    "pom": "sha256-6+IsQiIX1mLHzumUdvC1LIBXftRFeGrCmSUb76pMB1s="
   },
-  "io/opentelemetry#opentelemetry-api/1.62.0": {
-   "jar": "sha256-1YFDkowEkjNlPmvxKC/4p2fr3V5qgrPzNhWMMOQLQx0=",
-   "module": "sha256-3sZlS6yjl9tbhCU/lVxy7jjsw/tU4PakD972W/wNBaQ=",
-   "pom": "sha256-bWkzn2rJr+h74eAYWXvwiLn+UxlN570wxppNkFlUAEo="
+  "io/opentelemetry#opentelemetry-api/1.67.0": {
+   "jar": "sha256-U40d/y+aN67LwO+Y/RcnOjr/sFjnNOZ2OjoHo4pf3Fk=",
+   "module": "sha256-ltat7ZmqopYxoDQnlSiPX+OGRuZS0rIimEf0OZk2YfU=",
+   "pom": "sha256-i5cAYnp/8YokFf4rTP5vWzPCfnLPNqozLoLEtb4Bbys="
   },
-  "io/opentelemetry#opentelemetry-bom/1.62.0": {
-   "module": "sha256-WZ+fFjLlgDOk3KJTVbez+FS8xcYBpLjtroitJZ+FrWk=",
-   "pom": "sha256-2FT3moa+aCGEzx1/ch+nRIPccjSoQ0FyzPhDA2o0T5g="
+  "io/opentelemetry#opentelemetry-bom/1.67.0": {
+   "module": "sha256-TLtM6lb6esN/rW/vxdAZVdzCwnYkWJutkQZUVlLo4m0=",
+   "pom": "sha256-ldxtKlihEPq2qAA9JOBm9f2kTaJvBcLgsevKYSjkYBM="
   },
-  "io/opentelemetry#opentelemetry-common/1.62.0": {
-   "jar": "sha256-1jEL695n1lwVGWlnKNhgQAUxXtCKsUBxlW/Agm/XGBU=",
-   "module": "sha256-GcLUHrFPEwDeo5kaCJWt7bbd2MZLslebhHZFJcbNfz0=",
-   "pom": "sha256-uMw+jmcffo48UoN+sAtx1LiRvk9Jx4BD5xRoZeCmZgA="
+  "io/opentelemetry#opentelemetry-common/1.67.0": {
+   "jar": "sha256-2pe9s5VBjhbs3L5600l/RbnnZ87aSufoYTPnp1esN38=",
+   "module": "sha256-s69y645bieB9WsqkKxZ+8gY4Tg0rujHP6ZWYw+RfZcg=",
+   "pom": "sha256-ehztIexvGUSI9MBqiz2Z8obnA+ScsxDh0LuriUMakAg="
   },
-  "io/opentelemetry#opentelemetry-context/1.62.0": {
-   "jar": "sha256-jshsNgkiK5tjB79AFUwfHCiNHxitoBVUCed5etvb5Rc=",
-   "module": "sha256-9daH8rdGQ6t1hsJ+KC0CB5F83Nt4vH80q+rAZv8g6KY=",
-   "pom": "sha256-w3qdfiIKJ0fJG9qqlkjImYMV8oKdSqAe9BH+EifRlro="
+  "io/opentelemetry#opentelemetry-context/1.67.0": {
+   "jar": "sha256-QPuBP7XifsJpHaopyBtXK1sVQe+bQeYkkMPuPmQHxV4=",
+   "module": "sha256-2pcZIY54QpBn+wxuHF1SL/k5Jf6wgxQE4f405OeEiiE=",
+   "pom": "sha256-4niBaP1mbF6hge1nM2NbS47lZpdIJYXlcl/oou5ebzk="
   },
   "io/perfmark#perfmark-api/0.27.0": {
    "jar": "sha256-x7R4UD7FJOVd8ZtCTUbSfIporrgBZk+t1PBptx9S0PY=",
    "module": "sha256-n2xOamK43v0UFzrNt9spPQhjU7Ikkj7vYpP1gWGJPMo=",
    "pom": "sha256-IsF1wsGCNmdjDITnMiV2f1lwSS2ObL/7gaZXXbpHLSY="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.55": {
-   "jar": "sha256-1GRSGqwOmuLP6tnS9W6ejBEO9LFa2cBGQIoIekxYlSs=",
-   "pom": "sha256-7Ibay7Se+ltg7cRzcmxSAlLkfTLTiJF9wTH+9Fk3SUw="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.56": {
+   "jar": "sha256-jNhBNBXBPZbadxQ2E758Mv/Lr/Zl5WPDf8RH9Nc9r+c=",
+   "pom": "sha256-4FYhvLXFXLJSBCwgvLPQ71GaJMrpG5rIGgkeIgmmdno="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.55": {
-   "jar": "sha256-PXJ4anEz2/hWndoZVJ4O8+DWjQHTtN0iGpbrGykmPV8=",
-   "pom": "sha256-xo4Tm1MZT0y/0B35qYtakbl0QUp6XkkLJvV0cOPI9g0="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.56": {
+   "jar": "sha256-AzusfSohnGde3z8pEuBhBBYllXRn8hx8a8noUq5sxSM=",
+   "pom": "sha256-KeNbCul77QzJ6FXLZzyZjxUstwOWPmEex30J8w4fOjo="
   },
-  "io/swagger/core/v3#swagger-integration-jakarta/2.2.55": {
-   "jar": "sha256-zQnV9ZzJ/rDa41hqteDhoGIVEOCNDUBZv0ba9SbuO2M=",
-   "pom": "sha256-sWFdOdjMOGg5UnRG/nOI6XbeLC/O7RR3p5IwQXa0Nfw="
+  "io/swagger/core/v3#swagger-integration-jakarta/2.2.56": {
+   "jar": "sha256-78dgBG7oLc5s2xkjWcNUjUePQ/9HApfG+RDoIeSu0L0=",
+   "pom": "sha256-ssOb1OaUTut9HdqQqB6Ff9JR3dF26GdHOUuVB2bRD54="
   },
-  "io/swagger/core/v3#swagger-jaxrs2-jakarta/2.2.55": {
-   "jar": "sha256-5QQfB8yJojiA/5YhApEJX1E8qY8XIchDu36KRB/yHDI=",
-   "pom": "sha256-OGryCAylJhoablCJIunq9jVq2mrd7pscafH1cZeLPMs="
+  "io/swagger/core/v3#swagger-jaxrs2-jakarta/2.2.56": {
+   "jar": "sha256-VTK1bespHPYM4UIYthI6UoU8jAZ/3rWl+2SGDxHpSIw=",
+   "pom": "sha256-xburkXhYD2JvYdd1FcbwuIYCBIkHyOKF3d3WRAgDyWo="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.55": {
-   "jar": "sha256-+DV31AkDAaSTQt1zcIrOdD6kb+OC6SKp6JI2jEXMao0=",
-   "pom": "sha256-18ormt8bxW/YVjjxD1xoXGjSZKwLOCH9Qyh4U3Qsjis="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.56": {
+   "jar": "sha256-DkiVl5/AwsHGAsQ6kTTXybxtVNEtCg7VfY4MOnMApMU=",
+   "pom": "sha256-h4RyzSEmgbRMemR/yR083Ogc36UckUpjGAgcpXMU3h0="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.55": {
-   "pom": "sha256-6zNzJitnZsrHxghB8+f8lB4OQN4YcmlXBzy2z842MZo="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.56": {
+   "pom": "sha256-9KJeusOsDZ/Yh6N3/5TZgLR64lMNH7W8vaW6uFmmu1k="
   },
   "jakarta/activation#jakarta.activation-api/2.1.4": {
    "jar": "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=",
@@ -807,9 +786,12 @@
    "jar": "sha256-vJNBQoBeodeU8UQFY5ZaOGGiqft0FOzT/kTyZQBzRBQ=",
    "pom": "sha256-QWpzlxOFoL5D+dqKR3qmT0gUrFIYfYjz4k8hW3+J394="
   },
-  "jakarta/json/bind#jakarta.json.bind-api/3.0.1": {
-   "jar": "sha256-2TfwHBLUFvCmFah82CUcK91F91AkTr4ojEum1GnbA3c=",
-   "pom": "sha256-99lfbceYkWL3oXL79NKkwTZYCw6vVu7C3pvZjTdlDFE="
+  "jakarta/json/bind#jakarta.json.bind-api/3.0.3": {
+   "jar": "sha256-BF8r8R3EMTA+qRNIPOMK2OR47iLjkb9OQRHNQwkfq5k=",
+   "pom": "sha256-Pwk2ek7i66N4k+Pt+P6Cnn3VAr9lDGjiVY7cPExcX1E="
+  },
+  "jakarta/json/bind#jakarta.json.bind-parent/3.0.3": {
+   "pom": "sha256-Tvrhty/4qrySOpmuJVTJ6XmlKBEG2Mc57/2pCBbR5VI="
   },
   "jakarta/platform#jakarta.jakartaee-bom/10.0.0": {
    "pom": "sha256-jnjPMtgXalHrrF0fcfE/KJm7/V3LslMOZmgo0IMI6CI="
@@ -919,15 +901,15 @@
   "org/apache#apache/34": {
    "pom": "sha256-NnGunU0GKuO7mFcxx2CIuy9vfXJU4tME7p9pC5dlEyg="
   },
-  "org/apache#apache/35": {
-   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
-  },
-  "org/apache#apache/38": {
-   "pom": "sha256-mwpfKN37S3UAo3AivugkXv3QRPuaPXn7gnVQkj7MxLU="
+  "org/apache#apache/37": {
+   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
   "org/apache#apache/39": {
    "pom": "sha256-cXUu1MJDWh2Dhf4KTTMPOdBO/sifDRul0VmNOfc5ekQ="
   },
+  "org/apache#apache/40": {
+   "pom": "sha256-nHn1daWatbYi9ZEWlBGk/c+rcfjcBEC+rth6xrm5Qfc="
+  },
   "org/apache#apache/6": {
    "pom": "sha256-Eu21CW4T9Aw2LQvUCQJYn6lYZQUSP6Jnmc5QsRb6W7M="
   },
@@ -960,9 +942,9 @@
    "jar": "sha256-iurP+NeNkz5fADEKclqdQMJUsywyWUt1LcpHexaTQfs=",
    "pom": "sha256-p4u7aXF31N+sigJf399QATpCk/t03X7XLgsKEkqrqqs="
   },
-  "org/apache/commons#commons-lang3/3.20.0": {
-   "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
-   "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
+  "org/apache/commons#commons-lang3/3.22.0": {
+   "jar": "sha256-LqiAUshmK/UYdPQVlGe6JLBAsi39VNJZbhGTaJbHYZI=",
+   "pom": "sha256-8tGwEaoBCvG0DHx6wwZ5FMoQHxPaf5z2/GdxyKnoJRg="
   },
   "org/apache/commons#commons-lang3/3.7": {
    "pom": "sha256-Fr9j6G9eoEBOie0PZUsJFb6gAwEprqlTHXQ2m3H3ZNo="
@@ -971,9 +953,23 @@
    "jar": "sha256-2sgH9lsHaY/zmxsHv+89h64/1G2Ru/iivAKyqDFhb2g=",
    "pom": "sha256-7I4J91QRaFIFvQ2deHLMNiLmfHbfRKCiJ7J4vqBEWNU="
   },
+  "org/apache/commons#commons-numbers-core/1.3": {
+   "jar": "sha256-sARDUMcz7YYEvhARcO265DSVDj0tIYZK0iiUip2qrsg=",
+   "pom": "sha256-oXvOkijONx9ryvxVtGoTqtFX264N/Vhk5vS3c4U3nSE="
+  },
+  "org/apache/commons#commons-numbers-fraction/1.3": {
+   "jar": "sha256-S+QnlSlbYXqe90aQ6ev/cuzdAzKeUDSWtHUvAXnrp8A=",
+   "pom": "sha256-u7sX8BM3j7WrzyBOsZP6AMgg34+Esm0xPh0pPeUjeu4="
+  },
+  "org/apache/commons#commons-numbers-parent/1.3": {
+   "pom": "sha256-rFZkkGwciMTOK+w1rY9FI7/+BMF387YJ8egSq+sIDOs="
+  },
   "org/apache/commons#commons-parent/103": {
    "pom": "sha256-B0B4FfPBRBoHjhbl3eLer2UqPb378uujtWPVYSEHlL8="
   },
+  "org/apache/commons#commons-parent/107": {
+   "pom": "sha256-Ozi6axUrCWFi6IOz8Q7xxAqPN8+dk5KjTKuP1YCpj/o="
+  },
   "org/apache/commons#commons-parent/34": {
    "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
   },
@@ -995,18 +991,21 @@
   "org/apache/commons#commons-parent/84": {
    "pom": "sha256-kjn7lxAdsnBw5Jg9ENM6DpHPZ2ytkb9TgVQiw1Ye+bE="
   },
-  "org/apache/commons#commons-parent/92": {
-   "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
+  "org/apache/commons#commons-parent/98": {
+   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
+  },
+  "org/apache/commons#commons-rng-bom/1.6": {
+   "pom": "sha256-Se24/R6D67rnpul0nYTxVzqJTHl6Uq08reDpcnaJQJ8="
   },
   "org/apache/commons#commons-text/1.3": {
    "jar": "sha256-gYWzpTEQktg+0fGEwtCTsxBdcmu9doZ8MrNRFUK7mag=",
    "pom": "sha256-3usrqXAeSV3DHTJjPrhrlLJLCpbg3Gf7h+cGLxUwJ6o="
   },
-  "org/apache/directory/api#api-parent/2.1.8": {
-   "pom": "sha256-vn3PG2mqTAWD0i/KTI8S50KZH3JOBJ7+jqIzizmHnfw="
+  "org/apache/directory/api#api-parent/2.1.9": {
+   "pom": "sha256-LZKBS/AzUTkgiwfjKULtGs5QfP9xByvc5Yd4UBloLKw="
   },
-  "org/apache/directory/project#project/51": {
-   "pom": "sha256-5XxxI8G+vC3kKVaPvJ3wAZzys7clMeP3Iq3GwuVBJyA="
+  "org/apache/directory/project#project/52": {
+   "pom": "sha256-Mq8F10eMADDJ+3pp+QRXSQQDjde4ZgPqPW+sqpLsOSk="
   },
   "org/apache/geronimo/genesis#genesis-default-flava/2.0": {
    "pom": "sha256-CObhRvTiRSZt/53YALEodd0jZ9P2ejSrZgoSbIESFfg="
@@ -1156,13 +1155,12 @@
   "org/codehaus/plexus#plexus/5.1": {
    "pom": "sha256-o0PkT/V5au0OpgvhFFTJNc4gqxxfFkrMjaV0SC3Lx+k="
   },
-  "org/conscrypt#conscrypt-openjdk-uber/2.6.2": {
-   "jar": "sha256-+Kj1Agxmq8U6PTPLyFXvj8Bhh/plL7PA7abJTkM1suk=",
-   "pom": "sha256-Y69dAmuNfoP4gbcU1U7wDZ0ONDIufFmSk0AEIZn9s1Q="
+  "org/conscrypt#conscrypt-openjdk-uber/2.8.0": {
+   "jar": "sha256-QCICSAjFQhEnXH1Y7YHk4T7YuhcDUViMuhn2uUdHhmg=",
+   "pom": "sha256-s/2Ex55hDtwadxGyP/jRYD2dA47SWF9611/k1PO418s="
   },
-  "org/eclipse#yasson/3.0.4": {
-   "jar": "sha256-9lgoX54+GjmZ4uqSaV/DOJKyWDBdKtr7cphegUUt3Qc=",
-   "pom": "sha256-2mB8ukIh4FJA4wjjTR9I0LDhrfBed2Mr7MA/mp9fw5A="
+  "org/eclipse#yasson/3.0.5": {
+   "pom": "sha256-UHpf5MvR1cOQztbLUoLMpb0aHP+ZuKtn1jovujN45OA="
   },
   "org/eclipse/angus#angus-activation-project/2.0.3": {
    "pom": "sha256-00lnOGg3iZZGKSpFGj7PHk79EmLCkbN9FeENPZDsK80="
@@ -1186,180 +1184,190 @@
   "org/eclipse/ee4j#project/2.0.4": {
    "pom": "sha256-XO/uYuq5SfLTEapN1boARkYmDF3j39fIsx4mIg01dPk="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.1.13": {
-   "jar": "sha256-JqqbNg76iMUJFfb2KRbVUn8k2891mVA4o7DZVTVT5Ac=",
-   "pom": "sha256-YNeC+CJjJEJKKE8oVYxPG0o/vuTyCXTjOXvS+UgXOhg="
+  "org/eclipse/ee4j#project/2.0.5": {
+   "pom": "sha256-HrMP5p/Xv8+dJKgzxBplue4TOX2V59HxQLMpTO5xajc="
+  },
+  "org/eclipse/jetty#jetty-alpn-client/12.1.15": {
+   "jar": "sha256-fAZ7yyK8IlpSJy3G5B5q6G84XI5G2y8K35s8tvbePYE=",
+   "pom": "sha256-KwrjixcGOqVdpLULsxqNvFQq92QvSlUf+klrHxeeXQw="
   },
-  "org/eclipse/jetty#jetty-alpn/12.1.13": {
-   "pom": "sha256-g5VvXwY15Bw/zgYXoTZqJy1tSTBEemZEiGOLe78ylZ4="
+  "org/eclipse/jetty#jetty-alpn/12.1.15": {
+   "pom": "sha256-eguBafGFVUad9aTfh3PT9fH0Ug6XLFu8QTmKl/Ar3/0="
   },
-  "org/eclipse/jetty#jetty-annotations/12.1.13": {
-   "jar": "sha256-OGUk16UhHORU5QQ6mvxVwfbyPezXQ6DZdk7j5W6Gobk=",
-   "pom": "sha256-UOb4MwL4EPDKHk646siQ1yWhHQg3cRBSPCLA5pbLlvg="
+  "org/eclipse/jetty#jetty-annotations/12.1.15": {
+   "jar": "sha256-a6Yrdhyy3gufEGgpUT/ZLkOub1WKV9rHIZpNFhVm7h0=",
+   "pom": "sha256-tJSnO9znqoGKOOjehNnPZzguVEbH3xjSz7Zfol90q+E="
   },
-  "org/eclipse/jetty#jetty-client/12.1.13": {
-   "jar": "sha256-oIIWzBOI5FTV3apWa9PzxbesawF3c/NrN830YoGfhBU=",
-   "pom": "sha256-BBWw+plwTDs3sOcip23ykUuIwCpWsaY2y1NWYYYTj4Q="
+  "org/eclipse/jetty#jetty-client/12.1.15": {
+   "jar": "sha256-rZEDNjKKWv3pFtG+ODkQeKwROGA4kxzfRjfzyP74Xps=",
+   "pom": "sha256-6BUiR7X2y1sZpZtsD1ip+tCyQlsMDP1YsQiSFGludtU="
   },
-  "org/eclipse/jetty#jetty-core/12.1.13": {
-   "pom": "sha256-VYk7PkRngmgkXybodnxH0YHkC5yE3qyfC52ngKG6mc8="
+  "org/eclipse/jetty#jetty-core/12.1.15": {
+   "pom": "sha256-7TYd3Tm7/wCOEeEnfnViJT+wRE7r8cESqcMmC/9oSfc="
   },
-  "org/eclipse/jetty#jetty-http/12.1.13": {
-   "jar": "sha256-O7hL/dCZJFOYao90Itv1XPd5oKeA/4poBBu2EZ+5l/0=",
-   "pom": "sha256-VUOHJHJyz70q+TN5UcbtSyc8sn2W9lmtNDsakmZViJA="
+  "org/eclipse/jetty#jetty-http/12.1.15": {
+   "jar": "sha256-ZBd0cX4vpmjOOokVxRzh9FAwN6EgliDXu9B05wsjt/0=",
+   "pom": "sha256-EIuUg4qVcERE/qvgFF55fzwo566Tql5EhojQtI9/UME="
   },
-  "org/eclipse/jetty#jetty-io/12.1.13": {
-   "jar": "sha256-lGM4pdtOkGugaY3NrjUDlHNgYs+RW18W6/eHvO5//64=",
-   "pom": "sha256-/VibO1hl/05B42nNt09disWB6d1tsG7PjvGOaBZ1buo="
+  "org/eclipse/jetty#jetty-io/12.1.15": {
+   "jar": "sha256-tflAeC/mG7G1Emnrp8rdGvp3HivWSeH6SAV9FkfskhI=",
+   "pom": "sha256-nXR7v3AQDG7EDJbYDJki2a0lAn6bU62eO70DS0MiQJE="
   },
-  "org/eclipse/jetty#jetty-jndi/12.1.13": {
-   "jar": "sha256-PNOI8Yz32jVR8WSypEUGIpzT8E4OfpN59L7xePHzADw=",
-   "pom": "sha256-KalxrcdQ4HQnQmyBUyIRGvtQLV/jcjEwzcNrQfipoDk="
+  "org/eclipse/jetty#jetty-jndi/12.1.15": {
+   "jar": "sha256-eEFdLVq8mBuPeYZeyCLu8/G2YmLYsBnKJcCETcL0LwU=",
+   "pom": "sha256-OrsCgwgkNbEiVBcZVncNQuWeFNdhpl69SB42NT+yZ1U="
   },
-  "org/eclipse/jetty#jetty-plus/12.1.13": {
-   "jar": "sha256-K445m6gRlRxErKUG3hw133cAIQZztULfwFm3o5N4XL8=",
-   "pom": "sha256-UQV39m7PXemkkRGIrdnxC2EzbBXfgcjoMomum6+SuVI="
+  "org/eclipse/jetty#jetty-plus/12.1.15": {
+   "jar": "sha256-hOMWzs97KVdjCe+SgQaG+lUTzK4KVYtmdm3mlDGoAcA=",
+   "pom": "sha256-WKhFGwB+Zfd1ulhp2kpCp4/5DYfn+RCe1wa0KEtIJUk="
   },
-  "org/eclipse/jetty#jetty-project/12.1.13": {
-   "pom": "sha256-8gnAgRn8EiWExPweN4dfvtv2hFVjljNJ3SoA69JUpoQ="
+  "org/eclipse/jetty#jetty-project/12.1.15": {
+   "pom": "sha256-zdyzOlbsWLvEqguAQTAH03evoJXkUbXGhFX9A0j67Yw="
   },
-  "org/eclipse/jetty#jetty-security/12.1.13": {
-   "jar": "sha256-ZLFSFBWAl69A2zRaMbtxz+DUpsfBnLWc1MCpckWZnug=",
-   "pom": "sha256-sjUtW626agyz48NGoZ77GQiRvL0OKFmYOIyBNZIOqrE="
+  "org/eclipse/jetty#jetty-security/12.1.15": {
+   "jar": "sha256-1/X2g2YxAHWgVZbUDOIudFt0EoUhErq4sF0rCSzVZfc=",
+   "pom": "sha256-Ujn4AVCjm0Mx7omRubQ5ZsVRvTS+Foa+jT6AyPViNlQ="
   },
-  "org/eclipse/jetty#jetty-server/12.1.13": {
-   "jar": "sha256-l4Jl8axjfFBLU39dVuB9SkfnxLsHUtndZrefW+dUq/o=",
-   "pom": "sha256-0/zt3BS6U1LkbT97VsFUCkx+MmdiLU55SeWxPd0Xnas="
+  "org/eclipse/jetty#jetty-server/12.1.15": {
+   "jar": "sha256-OKdv/NJATa2aU5XTXnQZNNz/SunZqzQzbTVlWC7R9e8=",
+   "pom": "sha256-I7nkh/xMeem1v+6h3maCVqeNr3eQiaQwALGp/ulpnZk="
   },
-  "org/eclipse/jetty#jetty-session/12.1.13": {
-   "jar": "sha256-MOvV1jiV+XqtDWJqVntAVS1MK9mXit7cRueiO0ZS9ZU=",
-   "pom": "sha256-EA2M/GLkuzHvRRRXFbIm1t7XVz5uX/Gr3yiWsRPy1QA="
+  "org/eclipse/jetty#jetty-session/12.1.15": {
+   "jar": "sha256-+hPvcNdvMSxIUNn9rvunxBo8y1pf4VxU/R+HENWZxHs=",
+   "pom": "sha256-0li06l6wq1GYt4jAdXK/XAonRFhtnyxC6NnYS7L1U6Y="
   },
-  "org/eclipse/jetty#jetty-util/12.1.13": {
-   "jar": "sha256-PkCOYP5xozeXkAT8Tke/08CKkxzzO0a2pdxNvdCIwv0=",
-   "pom": "sha256-N3uVvzwXLvbqpt8JAoccEKbCRcslNDOWkv3z13ihcLY="
+  "org/eclipse/jetty#jetty-util/12.1.15": {
+   "jar": "sha256-dMtYpkX50mXY4GG5In7BPHrLsWw0vWYQ7KIp9Y6Sjzc=",
+   "pom": "sha256-Q8gtWmo34ALpjo+R0IbpyIUz6mquIRSfIEtJG2v1Jog="
   },
-  "org/eclipse/jetty#jetty-xml/12.1.13": {
-   "jar": "sha256-zPMN3eAya5aRgYo/eXofxEOgYzvxsEmJ7SOHt1dPHgE=",
-   "pom": "sha256-JJnDkCklL6lIQLzeDpWuc5ggtKMJetDIuVghsnHPRHg="
+  "org/eclipse/jetty#jetty-xml/12.1.15": {
+   "jar": "sha256-gwNk2ftTSlAftU924sr2TsRhs0sSxf2bd5UQK5Hfk0g=",
+   "pom": "sha256-SAXBoQe+4+YYxdI8Oqmo/FA8Z2LcZ8XM4Cr94Izwels="
   },
-  "org/eclipse/jetty/compression#jetty-compression-common/12.1.13": {
-   "jar": "sha256-kb97c1YZhw/Taa7Z15Ny7Y5s26LktMRBMaKnj6FdRzc=",
-   "pom": "sha256-Sq5gPU5bUMcfnTWbb7NcQDL4JkboLbCQVeEpx4Xs7rY="
+  "org/eclipse/jetty/compression#jetty-compression-common/12.1.15": {
+   "jar": "sha256-64eZKENPv5q6EIgZg0ndVGERDyCWxtCEoAneB3x2pCI=",
+   "pom": "sha256-cITGBvdAktslB4uhxxAkoe22mVm7nE+OQ4Bpt/Q+U/Q="
   },
-  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.13": {
-   "jar": "sha256-mHr8o3BqgllVM6tJtgKB932rpoikbyp7KslJjJSEvn0=",
-   "pom": "sha256-8fU30CQqMxoqLEZai5LIKxdoQ6NqzAfEzWB2AmH/Y7g="
+  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.15": {
+   "jar": "sha256-dGwAjTWp8UoPKjtApS3nxF320jniCAMrhmFKmav45N4=",
+   "pom": "sha256-W8EajRHL/yVXGK6AAjCK34QXPTBhTs/i3zsNZEi7SRI="
   },
-  "org/eclipse/jetty/compression#jetty-compression/12.1.13": {
-   "pom": "sha256-iPAc25dt2KP6ftl/HeGiISACh7TNBBvMaDw28X++WYc="
+  "org/eclipse/jetty/compression#jetty-compression/12.1.15": {
+   "pom": "sha256-le2hBovK8rbSdN4eS1GAe4mZaDvzKtkleFhpHzRRxW4="
   },
-  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.13": {
-   "jar": "sha256-FcgsDs0b4I73dqBr8Tj1NRwlVNhP0CvXKqHQ3IjBCg4=",
-   "pom": "sha256-sWDp7rCl0KIq9CvQc8+/VZaPtrtZ6WliSCjvN2+ykDs="
+  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.15": {
+   "jar": "sha256-edBWEZqMAhbNZIIqowO5XfrEtemmNCwX1ao7UbZ2pec=",
+   "pom": "sha256-u/v681JEQCpcp1KUjiTYKSReOa2efSwMcKIgEV/u0WY="
   },
-  "org/eclipse/jetty/ee#jetty-ee/12.1.13": {
-   "pom": "sha256-gh4rt+ArjoPSVmoEj+4iJt05i6Azkl2wFoAVp8l1CdI="
+  "org/eclipse/jetty/ee#jetty-ee/12.1.15": {
+   "pom": "sha256-pCbi6grnOPPKntPMksQmlNII5igBtXiHsQVcmP8G+GE="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.1.13": {
-   "jar": "sha256-P8OgRcLy/N6HfKL/UxLIaoXGAyRIXMY7eEVsgJ/2no8=",
-   "pom": "sha256-mky45b6BIc+k7wH4l+O2suCvz+OTKxIoq8x7cvO6eIk="
+  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.1.15": {
+   "jar": "sha256-IdBFhzPJUeCjwNb/CeYQSnMkBPKqRctL4LsdhDhy/+g=",
+   "pom": "sha256-EqykEMk7ThcA2RwnjYl1bZtbYKfBKuh67v4KaHLGHpc="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.13": {
-   "jar": "sha256-2R7RpaEgxXIaY8636Wl/tfH2UhRhpX0cKv3oxERx8Wk=",
-   "pom": "sha256-e5aSs4wq+/mTr1ead/Y84cQMfapZVofEKimGCFMoJwA="
+  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.15": {
+   "jar": "sha256-Z2iLzjgDviB/52D8tsORW2Tfnoik2DO2JKp2/j9FQD0=",
+   "pom": "sha256-2aOSCxVXAisbkNJnFK6ea6SSuWsBuqn+N6YfgezNTSQ="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.13": {
-   "jar": "sha256-NhN0w79MyT1FJ1yi6fdKko5l5Tfl9Q2mRREzBqJ9vlM=",
-   "pom": "sha256-ONR65v53AJ4THd9f2xLgrUvNjtfUB/3JCg24NMmhViU="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.15": {
+   "jar": "sha256-zzXTPXO0Az1T0jbtMUdIWyDA+qdm7jFhCCwyR/1mVTQ=",
+   "pom": "sha256-WhJobDCAR4DbOiP6h/2jtIPcirvSMHMkiqLYG1vSekc="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.1.13": {
-   "jar": "sha256-GNEozMQVWfeuHEH6Wo8Z7lgpv4Zw+mPpzooqvb9aT5o=",
-   "pom": "sha256-p4RZxrtK3GbbXgSoZNGK0t9hZO8u22cONnRxkz5bT5Q="
+  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.1.15": {
+   "jar": "sha256-dcNM/QuxPjThfvuqY703rFVz1CB5F18ym+HSFWdENm0=",
+   "pom": "sha256-ywRhsFDvEitRQGIDJdy3SLPkNxYZnhBn5oIZzfw1+rs="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.1.13": {
-   "pom": "sha256-7MwfPyuGvspVhKJNb8OwEw0QgO1uKOnYMTqrRsQwTm4="
+  "org/eclipse/jetty/ee10#jetty-ee10/12.1.15": {
+   "pom": "sha256-X5PRGMgB30zlUEtw/vAy1R+WD1pjb06+FGFtKjMGKfg="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.1.13": {
-   "jar": "sha256-Moho8L9lCj+0z4F4yVZXRJgMyKnQyKWIDtGmvt+yYm0=",
-   "pom": "sha256-9rsLEZWPIHu4xwa4+Js0aPDT3OEI50PE7h/gk8b8xGo="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.1.15": {
+   "jar": "sha256-d8bQrk53Wm6cUnlr6TM2JD/HPEb0dUYwJ0Ob4aif4+I=",
+   "pom": "sha256-zoy6dE9Ljl5wzlga2wCSlz8PGMQu3PZcDFOusLfnhYw="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.1.13": {
-   "jar": "sha256-EHUhMZkcB8iVOSw9ROv7eQrf/Z5XXxPfRjYYWGolzSQ=",
-   "pom": "sha256-9+ftrBVzcD++xyOAphLNQ5QkiGicAeXjmQkx1QHTNjs="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.1.15": {
+   "jar": "sha256-5u9d4HE75UFK1S5JCX2p3t5wI9h7Krcy2brrjvxCZWk=",
+   "pom": "sha256-x1ICw+0kXWOyi0vjK8kOfleSVOH46JWblOyi8ZL/Z/E="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.1.13": {
-   "jar": "sha256-lQE5h4fNPcc8iRKQGDClgdNovDuZeVJ3hXfuBfcw9D8=",
-   "pom": "sha256-McRwyzvOQdJBHJxYhtRg+vcxlsvt4mh9djD13GIio7g="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.1.15": {
+   "jar": "sha256-3QuxUz2xfvnUiqWTyVbCbq7aksYobdSogtuy3vSGVBE=",
+   "pom": "sha256-2iTB+W4D7J3sYnsw2dGAiE94uakcy/jz94DcCLT/axI="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.1.13": {
-   "jar": "sha256-jZA6b4+aVgyuFsElRX6UuHpmEkNpdnO7fac/DFYOqsY=",
-   "pom": "sha256-2HLFvDziQoQXGfd8YWseQxmKo7yhXgHo1JzYo5sDQAM="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.1.15": {
+   "jar": "sha256-JQUKyW7JaeHZB8sV0aWnkxtaiw8/yoKbAFctM0Fn33I=",
+   "pom": "sha256-otcGU7kYWML1Cqksj6TrR+R3lMtQ6L4pQQba3bRvxrQ="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.1.13": {
-   "pom": "sha256-BOmDX3MyxqrllydcX1M4dY2pni5M7b96viKIpPGJC64="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.1.15": {
+   "pom": "sha256-2C1qvcPpX0ImOLuRTdngp+EIW35e+34BDDx9RYJZV/0="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.13": {
-   "jar": "sha256-e21HK0CkTwlFnegWiCoGZnhQyGZP1YUgG2NPpZcJVHk=",
-   "pom": "sha256-qDpAN9zj4J9/cDiZYDFIjf+MR9VM/ICXZX/C8gbCdC0="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.15": {
+   "jar": "sha256-TzykmvlBDJkObUZmrj+Rb8/UXdFKHeKCo+l40G7Fu58=",
+   "pom": "sha256-mLsmIZ4C0rw+hcS9kkzCxz4QkiMauHyEsbhZOFzZ0kI="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.13": {
-   "jar": "sha256-/NOr8eR0l1H8haeznGFPhf6wfu4Ly+e4yxC5u7FZBNA=",
-   "pom": "sha256-QLPLVrtREWua9X7NziG52zGpoNKADjmaM3/cELOn/6M="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.15": {
+   "jar": "sha256-MxtE4jNyLedprZYHcUrTQCNm5GvvAJfiApxQgMyQ74w=",
+   "pom": "sha256-6kDS5VJV9MsyYxKEmp6eDr2UrWfSNO5d8nh+9QasB9Q="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.13": {
-   "jar": "sha256-2+Ia3r81fycDOyt2u2tArl7KpA/jukudEL9/R5X6k9w=",
-   "pom": "sha256-NDEMVNByvMfJcwpRrNOjOO2hRWzuNwk3htmxyxxXhs0="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.15": {
+   "jar": "sha256-nzA89hhuhTYSB5IMdL9PkOLjQDAE30zc/WCZ/WKBtPI=",
+   "pom": "sha256-t6reMWiartT2l+SagwOFcXXbJh6HnVixRQ93n+pQqtI="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.1.13": {
-   "pom": "sha256-YH6j0AyaAMKLS2EctgyMAiYN+3KWGgzPv/ThxLmkNz8="
+  "org/eclipse/jetty/websocket#jetty-websocket/12.1.15": {
+   "pom": "sha256-G95q9bTx+HYTLYV1YXM3QtBslLHRtMg7oYA/x7h/8CU="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.0.202609011348-r": {
-   "pom": "sha256-ysVspgJQZtG1GH+DT3Xn5zqV0wy00FQyzwnlErd2feA="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.1.202611041320-r": {
+   "pom": "sha256-c/ZmqbWNzl24SFqzhiX1+FYxOTJb/2WHdyydK0tPMfE="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.8.0.202609011348-r": {
-   "jar": "sha256-zGOXb5LoBY0FpUPzIKYjeszy8Xt0WrIJRvJGrAtU39Y=",
-   "pom": "sha256-COjUghQksHuzaUZnAAs7LO7owNilQsvOyFMlz/QYkbs="
+  "org/eclipse/jgit#org.eclipse.jgit/7.8.1.202611041320-r": {
+   "jar": "sha256-rMoJp350RA/SSvcsivTEluQmUNgJKkaRopNdnOIdBdc=",
+   "pom": "sha256-Gr6+qCCyGepfzwCTt27IDtwtw7+mbY8M2z2ixoUHsAs="
   },
-  "org/eclipse/parsson#parsson/1.1.7": {
-   "jar": "sha256-wh2wGPisbPeYk/Gvd/HNM3k3vRKub6PUsQ9aAIGe5Ww=",
-   "pom": "sha256-rrQE5/DBSnbsyLpuIezZL4D3wQQCpEb/XZwx1Q8I4tM="
+  "org/eclipse/parsson#parsson/1.1.9": {
+   "jar": "sha256-A9xNyDSpKHMNUqUJUt4PMMNeDa8EiIkTK+Ge4eUFOmw=",
+   "pom": "sha256-1wMlDmWsr7fFnA7WmXuNOR8ympzAWji7k+7fksw+JNU="
   },
-  "org/eclipse/parsson#project/1.1.7": {
-   "pom": "sha256-r171oT3deNwLoRUh3IOhKkVytRPILxAbsxDxGGxccU0="
+  "org/eclipse/parsson#project/1.1.9": {
+   "pom": "sha256-bPoM2jmtVJS06Grmf/w7E7iRDMbTzoL+0ZlccZOXgto="
   },
   "org/eclipse/platform#org.eclipse.osgi/3.24.300": {
    "jar": "sha256-SncKpKeN9lOvhxBzyLTd1WiEiV9fxx0QxAtCiax8i58=",
    "pom": "sha256-1veLGCOq+Buu5rHOTqA+7KYUwfVMxe5gkiRm6sX9VaA="
   },
-  "org/glassfish/hk2#external/4.0.0-M3": {
-   "pom": "sha256-h4t5Hl6qPIcE76MFUNGl5XF9yA0xS+a8szPMBWgC3WM="
+  "org/eclipse/yasson#yasson/3.0.5": {
+   "jar": "sha256-pOrxxi2JWXC2l0afbUAna+1bcefs08ojxkjygLNmLko=",
+   "pom": "sha256-rRUlb/AtIJHmGr/dfk/prT7qwM+2i8y6ZWx5e5q6pSQ="
   },
-  "org/glassfish/hk2#hk2-api/4.0.0-M3": {
-   "jar": "sha256-ZvhZkW5qfeNiKXOs9/ZyqJXJusgWIggN+7laybAhsfg=",
-   "pom": "sha256-2ldYwcrGDJCVjWfLuaP++EZVE7gyTvQ/9si2VeHjJtc="
+  "org/glassfish/hk2#external/4.0.3": {
+   "pom": "sha256-lMDpEZHgfBm5kaMhHU+OzaCdArshw15Z7B/JNB2Y/gQ="
+  },
+  "org/glassfish/hk2#hk2-api/4.0.3": {
+   "jar": "sha256-yT6V4cSFHOeuJOObWqT8eChFe3oB9Ceq5KZyGyiM7ko=",
+   "pom": "sha256-P8fXUpxiLXpYULOXSv4oav7g4FRaq3k6Z2U3hbIvhtk="
   },
   "org/glassfish/hk2#hk2-extra-parent/3.0.0": {
    "pom": "sha256-7QQT8DTUZlo32xhiyiquiq9NjKuJTSrKTna7zN+qgFk="
   },
-  "org/glassfish/hk2#hk2-locator/4.0.0-M3": {
-   "jar": "sha256-KQAnOV2Vv8u19AyZI3am8hx1v2PJyNTfPPwDS6GoXe0=",
-   "pom": "sha256-UPXyftFr6i4tPdqL7CtLQIr6plzyi3ySP/KwK9cQkSY="
+  "org/glassfish/hk2#hk2-locator/4.0.3": {
+   "jar": "sha256-c4xaVxMkC8Ky1K2tHfCgSAphEdwyzML/Gg9fPbiAD0U=",
+   "pom": "sha256-O73E6hum4xu2LGXAn9hzNZxB0HARH1FUQjlgZLT3+ms="
+  },
+  "org/glassfish/hk2#hk2-parent/4.0.3": {
+   "pom": "sha256-92THPLdQ8bZM/zFhoqbLBgK9dUuPc5SPXsZEFgE9SCA="
   },
-  "org/glassfish/hk2#hk2-parent/4.0.0-M3": {
-   "pom": "sha256-r2nz6US27idzz1BnoGR+pbNkKj60iZUTT2lPQFaO4jo="
+  "org/glassfish/hk2#hk2-project/4.0.3": {
+   "pom": "sha256-qhhbnOjfVm/+CB2f5Pan3euqmBWf/jam4vRn4Qz5VT4="
   },
-  "org/glassfish/hk2#hk2-utils/4.0.0-M3": {
-   "jar": "sha256-unCHgn/omvPYJPwmVWyYXOmvoMww+qJOi2UUXKD+/PE=",
-   "pom": "sha256-YJoXFaqpUEu2K0tT6Ndf61iAfGtYdDrV88HYw9S4RIY="
+  "org/glassfish/hk2#hk2-utils/4.0.3": {
+   "jar": "sha256-24qVNjTlwjvMik/RIt3rWsKSgxQqCDV8zrS9y7AoiX0=",
+   "pom": "sha256-PfHZpVuL6fM7Ftxxhq6G5ySrjJzhybo3AWLpiGHA4TI="
   },
   "org/glassfish/hk2#osgi-resource-locator/3.0.0": {
    "jar": "sha256-oYZsz92qKfGNpdOd9mKJSrLdmQKZSlAA52RPbMHjflU=",
    "pom": "sha256-nxPzihfjMzJMF7uo68PDkvZq3rkVZAN3XN5V7HMe7Pw="
   },
-  "org/glassfish/hk2/external#aopalliance-repackaged/4.0.0-M3": {
-   "jar": "sha256-ZcCruUbSqzoSN8YQ8kvxXwRpYVHpyvvhr6bO5S++1e0=",
-   "pom": "sha256-V9aw+yZOT3V7k1nvKC2cmXhG74JSSlA3Kj6GN8WKYe0="
+  "org/glassfish/hk2/external#aopalliance-repackaged/4.0.3": {
+   "jar": "sha256-rrfWeyBzChUzRICD3V1tbIN+V3sQzPHlNM8JUbxXNHA=",
+   "pom": "sha256-bvsISXEXIyIXWwD1cbST2szODGxDQUMuaMIKsk2ooDo="
   },
   "org/glassfish/jaxb#jaxb-bom-ext/4.0.9": {
    "pom": "sha256-8bl82lzgJEeipa5UjKBWLAmnG5EIPAKiYNvyNqxmNJA="
@@ -1388,93 +1396,93 @@
    "jar": "sha256-1jQ+WUXYcmbKTol0oKKoduG9FHoA+2XtPy4aOgDzqCo=",
    "pom": "sha256-sPRrhp71rPlXdQbuAx8isAofN4ScLHG4oCJI8Svn5FY="
   },
-  "org/glassfish/jersey#project/4.0.2": {
-   "pom": "sha256-B+gRzkC/ePfHJYgDYvynnpWpg33eVof/w4l3Faxunc0="
+  "org/glassfish/jersey#project/4.0.3": {
+   "pom": "sha256-rnDwvZoZc5/hn8g2ENd4MXJDaVtt63ffsObnP1MM7lM="
   },
-  "org/glassfish/jersey/containers#jersey-container-servlet/4.0.2": {
-   "jar": "sha256-kxe0ycyPhpBv5vZLKuYT17WG1/s5bNE+r2FaLVuxQq4=",
-   "pom": "sha256-6tycCeiC34zEmS8owR+/WEIxwRIgUGLHGdOCeLtxKt4="
+  "org/glassfish/jersey/containers#jersey-container-servlet/4.0.3": {
+   "jar": "sha256-3fBUo95UoevCZTuqfNvZoKVFXb/4JgK8vGSkn7s+eWk=",
+   "pom": "sha256-MVHGMEhf47Q5zeVF9ZWwH2Sq1Gpz8ShHPxxbZDottaQ="
   },
-  "org/glassfish/jersey/containers#project/4.0.2": {
-   "pom": "sha256-pnhynmlvK8EF9ZSaurx/OMOWV5CqdTMtvMoz+a1qRak="
+  "org/glassfish/jersey/containers#project/4.0.3": {
+   "pom": "sha256-RPTERMLM0KTDq2+eWy4KhZWRepSylt4xVMDsfQ6XolU="
   },
-  "org/glassfish/jersey/core#jersey-client/4.0.2": {
-   "jar": "sha256-kf2YbufH+kaLL2Adeizfm/rWzk+g+/XU9+bQwHwSoCM=",
-   "pom": "sha256-1C4C60t/kOfB1Qb/4jn3M1mLOc8xIS/wYk3Onbjtb6M="
+  "org/glassfish/jersey/core#jersey-client/4.0.3": {
+   "jar": "sha256-T+GqJQufD3COX1ZBRo1QzXc3dtI2km8qUdPs4n2Nb/w=",
+   "pom": "sha256-OOJDHuDS2aPRfaI3i7YHyi69spDVhCicrke4lEiDxFs="
   },
-  "org/glassfish/jersey/core#jersey-common/4.0.2": {
-   "jar": "sha256-g0ZoFcRtj4E1CUEZhqItHToqvlcrFbAwePmLwCAVRTg=",
-   "pom": "sha256-w17tpd9dtVkzIjOCNwlS06QcdGHLpAWBOC5o29YNojI="
+  "org/glassfish/jersey/core#jersey-common/4.0.3": {
+   "jar": "sha256-ZICDf6Y+3XEUGqNeTY2NFczUkjQkbODT7z7tuejLHAM=",
+   "pom": "sha256-5nf28bZH8Q2snhb25mrSznC073EtPUYKAylgNLhJ9lg="
   },
-  "org/glassfish/jersey/core#jersey-server/4.0.2": {
-   "jar": "sha256-ySAww21rcs6lNGT5VOIyYO0a01Wcu2UyZEl9g4gqmro=",
-   "pom": "sha256-9D599HF68zkv1jBRCrhfJAZAHjh6yItydQtfcsLO7T4="
+  "org/glassfish/jersey/core#jersey-server/4.0.3": {
+   "jar": "sha256-fmLmqWpK7cfpkFuOQp1HaLmzrESeajWsm4xbEAQ2RDc=",
+   "pom": "sha256-Dn5TXhvPXEgiHl/6fFO8ENA87KuzMQ5dshlM/H3GLTI="
   },
-  "org/glassfish/jersey/ext#jersey-entity-filtering/4.0.2": {
-   "jar": "sha256-Yzr79fPBrlOu/77B9IaoeERvGeyN9CsveVywZiDR25A=",
-   "pom": "sha256-YhJQqmeiWlDVSDUbAAPvkYbN23FUJAVhiPfSEbm33uY="
+  "org/glassfish/jersey/ext#jersey-entity-filtering/4.0.3": {
+   "jar": "sha256-ZFA+4YxR9mDUVuJueObLET4GxjIOSTR7pXInRoYsjxw=",
+   "pom": "sha256-WF+f64s69FlyxwREY/JsY+sqBLAH690I+Vy3rLAv8JI="
   },
-  "org/glassfish/jersey/ext#project/4.0.2": {
-   "pom": "sha256-3fSasEBmXGw/fS91lOhoe+EXyhETFVG9Rl7ucilPDd4="
+  "org/glassfish/jersey/ext#project/4.0.3": {
+   "pom": "sha256-KUG7aXhOFy65zSI9dW+ppMEhAmQMCnVBbcmEdy52QiU="
   },
-  "org/glassfish/jersey/inject#jersey-hk2/4.0.2": {
-   "jar": "sha256-XfdY/FXQ1820MbTJq1D79hOWXOCniY0akj2VfjqT3yw=",
-   "pom": "sha256-WV8RMvMjuGDVjMPXpZ4SfWylhBFmIpenKXLKwyb0CN0="
+  "org/glassfish/jersey/inject#jersey-hk2/4.0.3": {
+   "jar": "sha256-+pMy0Z0mB6Mf4mz1IGX17oanY/GgkWaKTVNRICqEur4=",
+   "pom": "sha256-YVk2CeGFPMn8TaMS61cOL4bb0kSMN5B8s7wlCRLugwA="
   },
-  "org/glassfish/jersey/inject#project/4.0.2": {
-   "pom": "sha256-MGREt4Srk+g+PzflejKAeGEPKY1k6QSLCyKeknnZ4zo="
+  "org/glassfish/jersey/inject#project/4.0.3": {
+   "pom": "sha256-m5XVLebCeqZW9U5lWYgIjU0DRgM6Hjil4JXbLnvYfII="
   },
-  "org/glassfish/jersey/media#jersey-media-json-binding/4.0.2": {
-   "jar": "sha256-AB4m2jHPJfRhE6923/Qy7AxvBhXugdpMxDP9Webh9Wo=",
-   "pom": "sha256-93G1a+Drl+y9eRB22MiAkDElNE9aeLRfZpE+qsjIPs8="
+  "org/glassfish/jersey/media#jersey-media-json-binding/4.0.3": {
+   "jar": "sha256-Fm9V4IpzWg6to7QTv7dibE978K/Pwk+PwfgYNn/p6ww=",
+   "pom": "sha256-80A6I2n6oINLei/rQsWA5evgepD5BhsZ5oysPZkpZ+c="
   },
-  "org/glassfish/jersey/media#jersey-media-json-jackson/4.0.2": {
-   "jar": "sha256-76L9rSbplK3eT4J8EeRKtf0888Pgqk+Z6O79G4NEn6c=",
-   "pom": "sha256-p7O+Bm28suQjltEFA+3BAHYzAIypFdQYKrxGxyXzD2A="
+  "org/glassfish/jersey/media#jersey-media-json-jackson/4.0.3": {
+   "jar": "sha256-zYTyg2JL+vNeNUNTFi1ccBopf7Wap45eKzR9/QnCCGA=",
+   "pom": "sha256-j6xi1pW4ysBBq60HB8dmmGbpgvtq4+kpRuKzkOHtGi0="
   },
-  "org/glassfish/jersey/media#jersey-media-sse/4.0.2": {
-   "jar": "sha256-lrE1Nu5PVi6UcLrMJ8Xm3lK6ms8MubFYKdph4ElkVMk=",
-   "pom": "sha256-oind4205KTBXv1guOAndk0/5AoDZhd+aW8/JsNxjuXM="
+  "org/glassfish/jersey/media#jersey-media-sse/4.0.3": {
+   "jar": "sha256-sU3lj8YOWViEpASM5W10AgGGT8D6FTajHJHvuXc3eGo=",
+   "pom": "sha256-wkMgWQ0H5oU6I8c2dUATLfvXHvj8JRmpITXOEZLnc+Y="
   },
-  "org/glassfish/jersey/media#project/4.0.2": {
-   "pom": "sha256-GHqOg3tV41BQZUIh56kT1Zy99gUPssg7tTLvbREmNO8="
+  "org/glassfish/jersey/media#project/4.0.3": {
+   "pom": "sha256-YT1AJhEFWNXkKSDRRtFQ3WUix0ztoQ1jOcnZhaVu960="
   },
-  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.13": {
+  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.20": {
    "jar": "sha256-aCpHXQmzrBFSZysvcGyI9UtgSPbIijOmll973yTagEo=",
-   "module": "sha256-jud3yjAjzq9LVha3igj0CVK4vG7ZHv+FNOV8HUP2iqA=",
-   "pom": "sha256-PUBwPxxKb7poaeUFpCXMQjIPikkwv9bTKFIyLnTIW8I="
+   "module": "sha256-ECie3plLbzBr61j/jYRLbPWbee+3CxMUrj4y5YHWnWo=",
+   "pom": "sha256-b72QC/gyIf2gwQ2AhlBjA2M3+oyMLiuoOB0iqYoj/bo="
   },
-  "org/graalvm/buildtools#junit-platform-native/1.1.13": {
+  "org/graalvm/buildtools#junit-platform-native/1.1.20": {
    "jar": "sha256-yVE40BS7nCXHCRPwmC1dKfwIgcln7upCKFwx1kd01lc=",
-   "module": "sha256-IyBHUEUJp4EcS6V2aSirkHes6qKVMnRwrnyjN46HdIk=",
-   "pom": "sha256-BkvkXTEHAg15By1fFF0lpGKXhchXOQVasLcnQOPeDms="
+   "module": "sha256-4R6lczG7gcIMvcp8PAOZh23vak1ihwBfOFLW1aa4WuU=",
+   "pom": "sha256-wVRLXgQTsZRqaRaTsBKOnxE4N5IKZE+r/CRTJMsw1Xo="
   },
-  "org/graalvm/buildtools#native-gradle-plugin/1.1.13": {
-   "jar": "sha256-+ZFYSSwOGHqq5V2Gs3R44c0PdOo/69QslcMSq6oPqmc=",
-   "module": "sha256-C/zZ5n29YeNpl3wcsIifNDxOX9G091RvuY6jHmcrKgk=",
-   "pom": "sha256-SgCfpQgG8yWx8U3+Z9sj+3pZ2HPvY6jqsvo58XGJnW8="
+  "org/graalvm/buildtools#native-gradle-plugin/1.1.20": {
+   "jar": "sha256-W5bWt1buf6uW2p4bkAtpskbWTeO8muxMmMqLu1jHsCg=",
+   "module": "sha256-ZThVWWvnYpAWBbZ8qGXITwGWRaZ6cvH4Wm+ZYbxEiO8=",
+   "pom": "sha256-iDOh4r04W7+dv2bCM834rLkjPI8cMkCI5qeFXxM0u6w="
   },
-  "org/graalvm/buildtools#utils/1.1.13": {
-   "jar": "sha256-utgywX3a24VVaNdraccYlaI9gQNnV1SWQ/kRYUrLYmo=",
-   "module": "sha256-mxabXuo+cFONQC/GOfqNKs450rN3+iLaV1gsUXOxgUc=",
-   "pom": "sha256-5amzkCR2nYbwBeEvWzcf6RucP1I8Gy6T7zaUmtFpnh0="
+  "org/graalvm/buildtools#utils/1.1.20": {
+   "jar": "sha256-kKsWphtVWoxfv6zJCN/1+kW8ZVgAMrBflgU82fmulGw=",
+   "module": "sha256-k/0aAzta6bvwE7rFa6H3ehOsObmQE5T/UiXUHAIN85U=",
+   "pom": "sha256-nDZRqSc/m6vkXz37dgLnjic3j1IUy9QcdWhudYwOuPI="
   },
-  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.13": {
-   "pom": "sha256-a/d3ruLp9NDEIqnqs4kl0VpCpkp6Xp0vW8m9Z2wIz1A="
+  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.20": {
+   "pom": "sha256-BsmG/ZFpbFTP+uKIUmTgw+4TPOCMCP+QpWNoEPiK+VY="
   },
   "org/hibernate/search#hibernate-search-bom/8.4.0.Final": {
    "pom": "sha256-XC3/spXiWY2OZ6MBzD73SddpQwKAAM+M57wyErh1qgI="
   },
-  "org/infinispan#infinispan-bom/16.2.2": {
-   "pom": "sha256-P63XorAefCVdMAyrstbFqZZUFPOK1vQHSzmXINtPNYA="
+  "org/infinispan#infinispan-bom/16.3.1": {
+   "pom": "sha256-sBuFRwzvFBBwov/PeLJ72TQZ5zrjA03BDH05mo3fC4c="
   },
   "org/javassist#javassist/3.28.0-GA": {
    "jar": "sha256-V9Cp6ShvgvTqqFESUYaZf4Eb784OIGD/ChWnf1qd2ac=",
    "pom": "sha256-w2p8E9o6SFKqiBvfnbYLnk0a8UbsKvtTmPltWYP21d0="
   },
-  "org/javassist#javassist/3.30.2-GA": {
-   "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
-   "pom": "sha256-QieFHLcOQ/c6zti//mkt465EEsSmLc3/BV5RPuPYAaM="
+  "org/javassist#javassist/3.33.0-GA": {
+   "jar": "sha256-FiBHitxfTS7M01bllRPCcPFQi+1TznXe/7MQe3tD2yw=",
+   "pom": "sha256-QK6s6bv9PrR9Svfzrpbq3nzd3jXE6gTacg+cwgHkxHc="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
@@ -1501,15 +1509,20 @@
    "module": "sha256-pbmP3NnbAX1ULhlyJdzuGNZYpW3h2yzEHhMZbWsXaaQ=",
    "pom": "sha256-jDyCEAfBNBFVhzm589U4LrgVUds4lc/7iVYeVsD03BY="
   },
-  "org/json#json/20250517": {
-   "jar": "sha256-PqYbKgbjHt8ckRNP6RBrDrsWYovhafPbdbx6Kwa0V5Y=",
-   "pom": "sha256-caH7hqKwVTejz8HIfbQtA279u/x+nDSbY10hrB+odqc="
+  "org/json#json/20260719": {
+   "jar": "sha256-wkP0X5WQwSaUpBQu0/B/xw37ceTa69Ba4jS/kqLakqY=",
+   "pom": "sha256-8VBdldBBbisuI50ZwnhCX2z4Uz6JlY6OC0vNfHlol3E="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
    "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
    "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
   },
+  "org/jspecify#jspecify/1.0.1": {
+   "jar": "sha256-Bw118mH+TFuCAlCDZnFffy1GYPiMjvfm01deSMloO2Y=",
+   "module": "sha256-aDXWrHYqmchebDumyUK+LGmXquyY8H3t/pkX2uIr2pY=",
+   "pom": "sha256-VbOL8aex2OpRjPL0866aqiNuYbvwtr0x/7SXU6BZ3V4="
+  },
   "org/junit#junit-bom/5.10.1": {
    "module": "sha256-IbCvz//i7LN3D16wCuehn+rulOdx+jkYFzhQ2ueAZ7c=",
    "pom": "sha256-IcSwKG9LIAaVd/9LIJeKhcEArIpGtvHIZy+6qzN7w/I="
@@ -1534,6 +1547,10 @@
    "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
    "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
   },
+  "org/junit#junit-bom/5.14.2": {
+   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
+   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
+  },
   "org/junit#junit-bom/5.14.3": {
    "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
    "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
@@ -1670,6 +1687,16 @@
    "module": "sha256-wfgGctWud0DQoSbWr3DopE07E/dz2gil2llVp58WTgo=",
    "pom": "sha256-NRYgNkshdYORskgk8AYfAAu2lpdDUCefOmGw1yxybfg="
   },
+  "org/locationtech/jts#jts-core/1.20.0": {
+   "jar": "sha256-ang9j526PTz3JlQ18TRAL2PAWDiqbLzEKXrTpbKEK68=",
+   "pom": "sha256-qqtQbTlCFJ1UZsfqPqFUzD6lDAa7OaUzeZ3Zx/+LIUY="
+  },
+  "org/locationtech/jts#jts-modules/1.20.0": {
+   "pom": "sha256-8031QAcj2yGAWPIYQz/OH1568DLVxwk9gB1qnxaj8T0="
+  },
+  "org/locationtech/jts#jts/1.20.0": {
+   "pom": "sha256-Ues+RTcJwvjZguvhjJnacqCqQr/5Sp/nena6Hkp1Ilo="
+  },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
@@ -1717,20 +1744,20 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm-bom/9.10.1": {
-   "pom": "sha256-cJRy1pz3hdS2ee7g5uBXXUsQRHbd81Jl7xEX5zwSnNQ="
+  "org/ow2/asm#asm-bom/9.11.1": {
+   "pom": "sha256-jhdL9ztZvp4TN/+1hevQWgkRfz+tWCnlILXnQyE6CEo="
   },
-  "org/ow2/asm#asm-commons/9.10.1": {
-   "jar": "sha256-bQq++3y/ly6hbts37BSDU3JQUGOkX5dqt+qIntlJeJU=",
-   "pom": "sha256-zrLEPzonPbiK+GUtie1jEvPpGhoeD/xveCMWknjPeVw="
+  "org/ow2/asm#asm-commons/9.11.1": {
+   "jar": "sha256-alCV7FNyYVaniyzS79RbxOh3dU7KfCNPYSJKU9a/pmE=",
+   "pom": "sha256-JObFFqudpXrRFzacjpFdEGo5ec2wrEEkkBDX1dflWwE="
   },
-  "org/ow2/asm#asm-tree/9.10.1": {
-   "jar": "sha256-PfsNW2oQbNQLWyUOOZNfvy+Sf0R3VGpTaaOsYJzwUGs=",
-   "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
+  "org/ow2/asm#asm-tree/9.11.1": {
+   "jar": "sha256-KxXDwbKIqfrTuyzW2Yi6lSFVSRTtHyogKRQfo/SDFUo=",
+   "pom": "sha256-w3JQSGA/fJxokcJSuVpVhTIKqCGh48COwAgmwLl9X/c="
   },
-  "org/ow2/asm#asm/9.10.1": {
-   "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
-   "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
+  "org/ow2/asm#asm/9.11.1": {
+   "jar": "sha256-rk5uENWdChUAMXdkshiBrYg/hVDjPGbmFC9wMsb7Vmw=",
+   "pom": "sha256-EfvD2JWQv4qMdgEtRYiqA6rPVPus++lLHnZad/hsIZo="
   },
   "org/reflections#reflections/0.10.2": {
    "jar": "sha256-k4otCP5UBQ12ELlE2N3DoJNVcQ2ea+CqyDjbwE6aKCU=",
diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
index cdf4bb484258..bf73d84059fe 100644
--- a/pkgs/by-name/fr/freerouting/package.nix
+++ b/pkgs/by-name/fr/freerouting/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerouting";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "freerouting";
     repo = "freerouting";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AwcCUaksIxylElA8FTiUhHkBw56LeXNspCzZBeY51pk=";
+    hash = "sha256-djqQyYDe/nSc6ZrkJNBnEt1/TaSXP9lFkxHzcf5k6U8=";
   };
 
   gradleBuildTask = "dist";
