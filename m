From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] rush-lyrics: 7.1.1 -> 7.2.0
Date: Mon, 07 Sep 2026 11:48:55 +0000
Message-ID: <560856.patch.debd332a9293@nixpkgs.nixlore.dev>
In-Reply-To: <560856@nixpkgs.nixlore.dev>
References: <560856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560856/commits/debd332a92938f23f4c06ca94972fd242753562d
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30f9f98fdef06204913ab2a4c9e68489dd0e4680)
---
 pkgs/by-name/ru/rush-lyrics/deps.json         | 400 ++++++++++--------
 pkgs/by-name/ru/rush-lyrics/package.nix       |   4 +-
 .../ru/rush-lyrics/remove-android.patch       |  13 +-
 3 files changed, 230 insertions(+), 187 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/deps.json b/pkgs/by-name/ru/rush-lyrics/deps.json
index 2dd974015304..408c9fa4e836 100644
--- a/pkgs/by-name/ru/rush-lyrics/deps.json
+++ b/pkgs/by-name/ru/rush-lyrics/deps.json
@@ -129,45 +129,45 @@
    "jar": "sha256-uVW2IBhn8A2/w294GAHpCKxgGWVUf0eZcPMgY5tBt34=",
    "pom": "sha256-N9Abr28IafCZ69xvs58909Jn8X8kdT0lh8zEO8RWhaE="
   },
-  "androidx/datastore#datastore-core-jvm/1.2.1": {
-   "jar": "sha256-3S0ID8FusL6h4C5VUdQ0lvueUXeFXFtyxqr24WqxxcE=",
-   "module": "sha256-n5XebiGnr+uq44H79ZKtcX0PipLdfhVISq3z6SUaSoY=",
-   "pom": "sha256-/HfBwerbtG10A85wFKe7JbQ55JuHr1OW24NF5OjQHUg="
-  },
-  "androidx/datastore#datastore-core-okio-jvm/1.2.1": {
-   "jar": "sha256-et5iOaZ2dINPVyRCjncsQXYintML4lOsflIIKikH7gU=",
-   "module": "sha256-h1PfOHGdyVNabVODRmi5E30+EWcQghuya3h6hcn8v8o=",
-   "pom": "sha256-9jvfHz3Gn4wQi57GB8QznRIVm9lbamqtNKNAriG1N+s="
-  },
-  "androidx/datastore#datastore-core-okio/1.2.1": {
-   "jar": "sha256-qqFaAMdoj/Xobp6fbCj4fexa/plcRVA18lEBTSmMNMY=",
-   "module": "sha256-Uio4O9pYJQuWCKnOZ2L8oPVL6aOPlEay0uJhwsnOsqg=",
-   "pom": "sha256-l6IMy9DxVBo743GsqYmHKPZS/hpYg/9SuUg8YSvS5yg="
-  },
-  "androidx/datastore#datastore-core/1.2.1": {
-   "jar": "sha256-724F4UniVvNgr6IJhajKUtjhGXBlfqKSpvu1cT95R9o=",
-   "module": "sha256-PsuQuyXi5OZ09U4VSWSZINGzHPOcjKLCyREV6Pivje0=",
-   "pom": "sha256-xQ8uSECCuGNRBn74OB07ApFTWjzbnlIgiRBZMPhNI7M="
-  },
-  "androidx/datastore#datastore-preferences-core-jvm/1.2.1": {
-   "jar": "sha256-vINQxaOCo/aCYBSG9UUdYSLV/YwVr6Maznsi+pgAXqY=",
-   "module": "sha256-yO1zm8SUsu88iTP+qBqItqpgNfEu/7R0BAdmYQ//hE0=",
-   "pom": "sha256-I7MC9Tjee7D+DuOTnTBXQVB0rMzb3iubCbi2nOpxuns="
-  },
-  "androidx/datastore#datastore-preferences-core/1.2.1": {
-   "jar": "sha256-/mJsICueo7bqzo2q6w5pL6XYL1Vx0sA3Wo3RT508ymY=",
-   "module": "sha256-RhuLV+aHzDFW7/tPrayde7XadyMm7mo0hE61nrCR2Yw=",
-   "pom": "sha256-lGmC5zev6Fn5A5+6GFdcodTx520Yghu3M9O0C0LeCvk="
-  },
-  "androidx/datastore#datastore-preferences-external-protobuf/1.2.1": {
-   "jar": "sha256-Twm6f8oqBzpcVSeptjdYK5PiYsK2qJl3xYTSjOqDjrw=",
-   "module": "sha256-AJRV3Ob24zyLPvmkSFn3u+o51JBKUjqibFtmYOAyZrI=",
-   "pom": "sha256-f3iN+Yvsc2EbIW+0vqYl2RMwBUIit4nnYmoUb4b7Iyc="
-  },
-  "androidx/datastore#datastore-preferences-proto/1.2.1": {
-   "jar": "sha256-2bvZT3jppskzCO7Sa4p+1GsfEooZwoL+NvloBOnXwYQ=",
-   "module": "sha256-XrEsUlySObPJ6F2WsXea3Qy4ZrD7AC+MBvWyh6DvkbQ=",
-   "pom": "sha256-4vhhHTXgwleKQzM84/5eHLXlFo3XNDgQ0QrLZIhWbQY="
+  "androidx/datastore#datastore-core-jvm/1.3.0": {
+   "jar": "sha256-ICnB/Pxt/grMJEvP4QsF4zopFbY4RDG0/D8ABexzqRU=",
+   "module": "sha256-AsTvh2DBTDVFHzj4wZBc8RxSmTmrnQst7ZNohVHXfWw=",
+   "pom": "sha256-tNzWVh/upoyAiC6XM0GqqB88ActOuu9b5TcRUbgb5Ls="
+  },
+  "androidx/datastore#datastore-core-okio-jvm/1.3.0": {
+   "jar": "sha256-VMvcPm1HcHii8dukO2Mohw3+4jzDVtpaobInEVHMKaQ=",
+   "module": "sha256-o4JUXeeTSPVSylZNiTvR9NVQugLduHkbZqZ4W7+knwU=",
+   "pom": "sha256-WR8NsTV7MDeKAzhoJAQjUjL5bl9zXM+xagFjnOv7RLA="
+  },
+  "androidx/datastore#datastore-core-okio/1.3.0": {
+   "jar": "sha256-Mab08Jjba3qYkSTyEIJcpLYc6xw+sYS+GwDUTJDrFFc=",
+   "module": "sha256-jEupdSPeXu42GHi8TH3THXo6KGU84e5pIFNY3X5xAM0=",
+   "pom": "sha256-LW3+/B6CUNHYAL510BeUja62aydPEy+D1n1PlH2S+wA="
+  },
+  "androidx/datastore#datastore-core/1.3.0": {
+   "jar": "sha256-IzSq//kKEA8Zp+T9mDPL8BVujhfM80Y+oWImv6woOrQ=",
+   "module": "sha256-0QpGAL7cF1gQSuBiWhREpS5AWEr8Qb+vK/lQGzAW3ao=",
+   "pom": "sha256-izdR+Zx67akc1bc6jbT/9RZgcVGb5eHEjOCJnB6z62o="
+  },
+  "androidx/datastore#datastore-preferences-core-jvm/1.3.0": {
+   "jar": "sha256-9vAU+9FlphyOTIlqVmlMXybpi2jBmT/jL1FaWFAI9qs=",
+   "module": "sha256-2PdDQDM5BqeHO04dJtZnf9a/c+8+fGmYNPvlzEcKluU=",
+   "pom": "sha256-DDrd5EZO/PXzVwvzuCKu2Mt/xyQ+Cn9ypHeNgqEed5c="
+  },
+  "androidx/datastore#datastore-preferences-core/1.3.0": {
+   "jar": "sha256-hlNbErAUuquqvVFbV+8IZ4BLK2gmB+OlGXz7ke8lgaQ=",
+   "module": "sha256-rW6aUlJD+Q9MxwoGpX06jMWgMShOSh3taYB1s8MjPpY=",
+   "pom": "sha256-TghPJyCuOfBye07pFw8gr37qSbgK9kJQI37p3QbIEJw="
+  },
+  "androidx/datastore#datastore-preferences-external-protobuf/1.3.0": {
+   "jar": "sha256-WSJoCfRJ40CQWNqY3zhKGNJDFkQ+Sh1lfmN3G1/YfjY=",
+   "module": "sha256-YBh/cZ8oE6y53jj4zOhCYbDnidXZ7Gr9xgp7v28negU=",
+   "pom": "sha256-YqLQgNAns/1lgfHdSbErYw15MD3ZixQ7HgKeyMv8rx0="
+  },
+  "androidx/datastore#datastore-preferences-proto/1.3.0": {
+   "jar": "sha256-3MehNVj0OpdCrvzy7OkLRPEsD2yHPRnwtkRgGY4tTu0=",
+   "module": "sha256-BTiV9Sjf3qMtmmSpICZk/S+ak7wyngQCz2od3gh38Ww=",
+   "pom": "sha256-ZWuUigPKDByV8mzWe/LypAkCgu2H4p9cvnK+G9lwQS4="
   },
   "androidx/graphics#graphics-shapes-desktop/1.1.0": {
    "jar": "sha256-jXpNOBLK4uPvgnLpf26ZF65Fkx8XzxOR8CRqkslV2fQ=",
@@ -1213,6 +1213,10 @@
    "module": "sha256-scIZnhwMyWnvYcu+SvLsr5sGQRvd4By69vyRNN/gToo=",
    "pom": "sha256-YbTXxRWgiU/62SX9cFJiDBQlqGQz/TURO1+rDeiQpX8="
   },
+  "com/squareup/okio#okio/3.17.0": {
+   "module": "sha256-PYeNuf/U6VnDD5qDZqiMItAB6bMkN419vu2YVo5+xVk=",
+   "pom": "sha256-FbSDHoT1ylLdN8HW4XCaKQfi6bwqnD6hPyggMd4MATU="
+  },
   "com/squareup/okio#okio/3.18.1": {
    "jar": "sha256-bZdGWSFw3ubbh3lptSCl952XQIODXJEaPhpYKV7lH2c=",
    "module": "sha256-FhbyEuq8tsHC0E/1yA2RMsDl9OQIxlnV7keu8o68XRA=",
@@ -1226,10 +1230,6 @@
    "module": "sha256-akesUDZOZZhFlAH7hvm2z832N7mzowRbHMM8v0xAghg=",
    "pom": "sha256-rrO3CiTBA+0MVFQfNfXFEdJ85gyuN2pZbX1lNpf4zJU="
   },
-  "com/squareup/okio#okio/3.9.1": {
-   "module": "sha256-m5C0J0pa1gLdV01tS0iQNmOy3ppgufw0AiSCk9hD4SE=",
-   "pom": "sha256-06DDd+epr8zbsCqrXgUNwhL/2pQNvUcOo5cSpDQt8I4="
-  },
   "com/sun/activation#all/1.2.1": {
    "pom": "sha256-NgiDv2RIbs7xYbjygvZQNTbdGmcNU6Coccj7IBcOZ5U="
   },
@@ -2380,18 +2380,18 @@
    "module": "sha256-EDr/lxeZ5f39CnwbfP+nh14AeCiVbZI4jY2klAunJpg=",
    "pom": "sha256-arVn4TxkQp/Nf640T5m8TIEAVEAwkHWe1afQLloJu9c="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.12.1": {
-   "jar": "sha256-8CRFlB/FDH/d6f5tpwm3kxmcfcl+4IzxX+5umcy03Mo=",
-   "module": "sha256-EcxCn2sCqaR6vUEhX6NSM27ab8mxauCMetvCxkRq2/c=",
-   "pom": "sha256-H4MtgF98JIvBR0ItWsX58BZ2oFp+H4EkKdhjKtfyUiw="
+  "org/jetbrains/compose#compose-gradle-plugin/1.12.2": {
+   "jar": "sha256-Z25HrHZk3dnKW+jIDeKn9ms24Fo/gIf36VCrMrHWxUo=",
+   "module": "sha256-GjdKzp0H61gbhTsgMi1XFUWoSxLD3WahMGeiDeDzLfE=",
+   "pom": "sha256-sdPfq/BPKy//W2gvzbaXoI8rN4ZX1QVN3BCfElNxazs="
   },
   "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.10.0": {
    "jar": "sha256-xJox16AUlF1BzaY8zpfbvbn+FOPScaTKfalmhKliDTY=",
    "module": "sha256-eoAK9PgqA9hgqpGo/7A7tqcK+1drO5hViYDYrS2PhZ0=",
    "pom": "sha256-L5XgUVmwXnU3x6doAaena/TqatKAlSc1KXtSWvAGtfc="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.1": {
-   "pom": "sha256-GvBkt9sNpKcUQcRrBZ/JfBdyaY/pYcSi791I2A6fIxQ="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.12.2": {
+   "pom": "sha256-Z/srNmeysGlpLGLa93zM5nCzzvuKNTkt51SiksDZCkg="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.10.0": {
    "module": "sha256-LfYlAI/0oZQVU5lSH/slEwODLHlOB8vSro9mh9wMYRE=",
@@ -2406,10 +2406,10 @@
    "module": "sha256-Rph/TL1iXppweU70V5TDaS6KL6xOrxzJOSa9jg/t1i0=",
    "pom": "sha256-cWWFXBJR8MnoSRECCH5K54CALp31g6XJDfHx5AmDN7E="
   },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.12.1": {
+  "org/jetbrains/compose/animation#animation-core-desktop/1.12.2": {
    "jar": "sha256-2Yi2t9hnFGglqdo44VIvxQWAqhSYarIqi3JPzc7xeHU=",
-   "module": "sha256-oH4BfIPyrUEAY/8q16JU6MKGKlLSeXSIu1XbykDSnHE=",
-   "pom": "sha256-APCHi4OC1SPBqZNO5HsOwW+rFG9HZx7wwuUwmVD0pUU="
+   "module": "sha256-OURPQ/+IXibnL81p7lXg6b+SsPORB+AtgWuQVwvzvJE=",
+   "pom": "sha256-6b+Gh/D/1zSL4SOvsVmqRXrPdRdsNweHmZKTZ4SBPAk="
   },
   "org/jetbrains/compose/animation#animation-core-desktop/1.8.2": {
    "module": "sha256-qxOVOtDhVv+Au9EXooS4EVYN46LMXQKvjWGDKM5xbIg=",
@@ -2427,10 +2427,10 @@
    "module": "sha256-UjXClMvph99Nuij0S8HfZY8R42FNTf/vsoSAN3xmOHg=",
    "pom": "sha256-MSxoDMiKNSbVmM/XK49Ic7rEv+sCyCrGxkgIIpEecpM="
   },
-  "org/jetbrains/compose/animation#animation-core/1.12.1": {
+  "org/jetbrains/compose/animation#animation-core/1.12.2": {
    "jar": "sha256-hWAww02ErbD+6mUe9V0FMgOuvSANvbgZKBXFATExYzY=",
-   "module": "sha256-5xPA0HS+PEWOX2N+Fw9K8gooh4b+iWZ3IKuIEYKeYN8=",
-   "pom": "sha256-twMArK2z1ytlQvoqhygjcMqdgGku8lSE6DpvDp5UkUI="
+   "module": "sha256-kSYfSyMzvogRqXAZz0Mj9xdVhOOSfoAlusGS+D8pGos=",
+   "pom": "sha256-oA0LyjVKxO4eCFgMca5z1IGrjsJa5Xm0Qt4hFNzpyTQ="
   },
   "org/jetbrains/compose/animation#animation-core/1.8.2": {
    "module": "sha256-tRGby7/TKMDcD8yKRynXk6g3vz4naSP1bRCtvifGSMk=",
@@ -2445,10 +2445,10 @@
    "module": "sha256-DEoL9Is7hj1v8jzT73kS97SpqHb3F3TPwiQKJ1YxKrg=",
    "pom": "sha256-o95ZtfTcd97jt5+shtFQ9gDiLORGcjj7WCIpX4UWKV8="
   },
-  "org/jetbrains/compose/animation#animation-desktop/1.12.1": {
+  "org/jetbrains/compose/animation#animation-desktop/1.12.2": {
    "jar": "sha256-dVyoF2TVquevstX3LjJTpEocycD4kNHcwxnw648Ac2s=",
-   "module": "sha256-GOS+FLXA1Pn9mf7BHpMZXJECvU81G6tebuRHrpH29RI=",
-   "pom": "sha256-Eq7t3Num9MHdSDHmi0NtiSTei3MElAXWsZ2q3GLZbls="
+   "module": "sha256-JjyQuotiNde7rqjLhGN6LqbwIsNoazYsspZIPMqnG8A=",
+   "pom": "sha256-X2mNBZWxeI8GtCPsRcZteWJGIT/GmECqq83mCSirXHU="
   },
   "org/jetbrains/compose/animation#animation-desktop/1.8.2": {
    "module": "sha256-vPH6Ul9Vl5pujum2UCMjOhSnfrY/4byJQwiTZTJm2I0=",
@@ -2466,10 +2466,10 @@
    "module": "sha256-ulAXgUxeI6owCHJZRKVCCvJKikD7cJJ7AEwcif01xX8=",
    "pom": "sha256-P5ZN3fZBLtcGUwp7bUfo2BS1dAL+kcMFvbRN+gPo+nk="
   },
-  "org/jetbrains/compose/animation#animation/1.12.1": {
+  "org/jetbrains/compose/animation#animation/1.12.2": {
    "jar": "sha256-fj0ChPLrEhlnlb36aATiRuq1Fm+MeJFQi0YNvJyyIfw=",
-   "module": "sha256-AGHGh9Q+BXX24UmN4rigQBm5i/5dNTn+5tgZKQO2BsQ=",
-   "pom": "sha256-t1j3X22AXIUYwKoXRedL8TXVhpOsgCOj2yr3+FPQlsQ="
+   "module": "sha256-FAHZ8xnXyms0mFHVz8ZN/R4am0SS4JOovxroqfW//Jg=",
+   "pom": "sha256-UZR2s4hMke1m9DaJFVlh7xqMQJndPIlKH7Nifg9SMEY="
   },
   "org/jetbrains/compose/animation#animation/1.8.2": {
    "module": "sha256-7RvWvOaffnnQdwZqUo1qKbH89/lh8CxTR5HrMl+BRmE=",
@@ -2485,31 +2485,31 @@
    "module": "sha256-C6k3s06FAnNf+ds1y0RpAs8RooVgyGqmSDNlu9/548I=",
    "pom": "sha256-5FdZGCjqC+2jhllNlNsB49nX3XcypgY4eZrlkxzyNqM="
   },
-  "org/jetbrains/compose/components#components-resources-desktop/1.12.1": {
+  "org/jetbrains/compose/components#components-resources-desktop/1.12.2": {
    "jar": "sha256-nVrQfQgv/8GccoUW6H1R0+Q5wACHzAZ/ghoRbyfosp4=",
-   "module": "sha256-PpHxqlZgLcEz+j7lxzw76RmmxF+LuRHa1YnlRmAb5/Y=",
-   "pom": "sha256-/+YGNkq17XmC7J2FI0RyTgN/4z8tDCW7CW9oILW5ZIo="
+   "module": "sha256-zhSyfhfdIuUue3kA0yeq4aCgB1W+X1cf4+ReHtxrVDE=",
+   "pom": "sha256-URB7HFWhwixN3J+1gRui40jXPcUN1bY+RXpjG5JOei4="
   },
-  "org/jetbrains/compose/components#components-resources/1.12.1": {
+  "org/jetbrains/compose/components#components-resources/1.12.2": {
    "jar": "sha256-+o6gv03BQllsOmWHXWELEv7W+JltPxhjzfOdP7vQywg=",
-   "module": "sha256-NHqrxKubdDr3MgDBBV0HgZ3DvHADwgiaXWLuAEW+rFc=",
-   "pom": "sha256-pnYL6yi0KJcWuLeUlVkSVlnIhpjsLGbCkLg9BkWMwDQ="
+   "module": "sha256-3zW5Zva1/oIl8cUBVpiNmF+VMbedp5w9woMTZfOnz7c=",
+   "pom": "sha256-X/911srHlPZX4x8g9/FZpsrTWNlrQHdVgLhkg9vgO5I="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.12.1": {
-   "pom": "sha256-GEaJ2kosTx0H7neQGQ2VkgGBt7rkQpcERUsU/2fY9pI="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.12.2": {
+   "pom": "sha256-GYc9tPTe+ZxHQYkyd5r8+FdiI75Q8RQm2UxiHbdObzs="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.1": {
-   "pom": "sha256-UJOgkYaho+YlhH7qOrO+GB53dxrJMey7OZ+ndvD9Zjs="
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.12.2": {
+   "pom": "sha256-6w9IWBfPXIqS7fac9XNGacRvAXei7Co0XJ7m+IqGMhM="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.12.1": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.12.2": {
    "jar": "sha256-ra6m7GMEIHEtz9UqNWtGrvYDEpyn92y6IEVpES+oDhw=",
-   "module": "sha256-Q6Un+zE9gsDGoOPJaUEHbKxH4raIQ2Ojzh7N32x3aT0=",
-   "pom": "sha256-RwFb5RNCAkCgqO0LUgYmDvXC1y/zDqKRAYJ5Ze+Rysw="
+   "module": "sha256-t53Jp5b0L9tGNKvddYZBR6DzCkBTvpqOHlKOfLRTgKA=",
+   "pom": "sha256-S+yjOcbJnqE3H4PVTx0lluWmHzyXRooBesaWKvsZ84U="
   },
-  "org/jetbrains/compose/desktop#desktop/1.12.1": {
+  "org/jetbrains/compose/desktop#desktop/1.12.2": {
    "jar": "sha256-FYbciOwaF305iDF3Ini+Y1s/1QUGxOZ4HjJluFmyi8U=",
-   "module": "sha256-x7uWoE778/gtxLtlTiOIY1zJWrGiaYa1bMIOtS0Q3Mw=",
-   "pom": "sha256-sG1mGN76Cwr7cck/IOAh2MBvLTFzAweqCUYO5SCSCvE="
+   "module": "sha256-2AVog6CLeA642qOG2rSOyRqT0zmcx2rQXbgxS8DYkz4=",
+   "pom": "sha256-nn/Xg+Uk/crBgVB4/XdkAm0oxluuVPFpfURHhDe6Otg="
   },
   "org/jetbrains/compose/foundation#foundation-desktop/1.10.2": {
    "jar": "sha256-Opt7+ucvGpKoEj0ykLt9f2HZLlzeh3r1Nzw+XCys6ys=",
@@ -2520,10 +2520,10 @@
    "module": "sha256-0WjpPqO2A7KWO68telm06t7EPhy5ME+4Sga18Ttloc8=",
    "pom": "sha256-bh8LZjBjHF+l60Wd75khISStYcF9jZMokOmiHB+docQ="
   },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.12.1": {
+  "org/jetbrains/compose/foundation#foundation-desktop/1.12.2": {
    "jar": "sha256-4dwpzZ3i8WKKdBhmoRLu3GL+xDvFSNDk9DS/MSB/0eM=",
-   "module": "sha256-Ci6wxihIS+7pjkzEuxqoj7yehtdnPEDKo4eQ04H9n/0=",
-   "pom": "sha256-2tzWJC76bNm3knwVHdSxf/DzAQH7JYtEE808F5ZgGy8="
+   "module": "sha256-x0S5SsBzzi6VSZhWIWPXJ3Lo34/EsiKUIKovhVIXn9o=",
+   "pom": "sha256-IBL1+WInOANSXYGK7YaXPjxyGyuWFTEvBjG6gf5nx6g="
   },
   "org/jetbrains/compose/foundation#foundation-layout-desktop/1.10.2": {
    "jar": "sha256-jY4ABiqDoUdAn0L5F5g5TDwiHSKHeVPv99CoF2e10Pw=",
@@ -2534,10 +2534,10 @@
    "module": "sha256-pjOF4Z6L3JjB2V6Ovs6fYSd/erhFpjf7aTGEQQDorww=",
    "pom": "sha256-r51GM5B0KNs/wJTV8YrAH9hI/doadraNuJxQ8aKRzRk="
   },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.1": {
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.12.2": {
    "jar": "sha256-V7VMEEuunuoOkLsmSH+LZOrQmkc/GzLL7YV5CE9IXns=",
-   "module": "sha256-Z4WbSqRkZi65qUIyloDTxT02wGrvl4eIbk9fSA7OGkE=",
-   "pom": "sha256-dUbcU+Y7BsvBfgxNyYceAdbvpoDQzpzaDoLgNr7DRVU="
+   "module": "sha256-soE78IwHR6kIzOEompV2X/wDkkFmF6Cr5mDb3qEC3XI=",
+   "pom": "sha256-s83zsAQ8G9YUhYvDBNzJFbg1Ya68YLGZtQu9Rfq6riQ="
   },
   "org/jetbrains/compose/foundation#foundation-layout/1.10.2": {
    "module": "sha256-z9jjcq0V1Wccv6bOg9DEDDiceJUNIZ66hYYRSrBXzig=",
@@ -2547,10 +2547,10 @@
    "module": "sha256-NEBGaZgZCwkMu6/5vsjgPcLu7k24BzooUhRZof5VIGE=",
    "pom": "sha256-FD3fSVUx1ispchkn1o1R6xkUSYPnJ+53UQ2BIg+7+Wo="
   },
-  "org/jetbrains/compose/foundation#foundation-layout/1.12.1": {
+  "org/jetbrains/compose/foundation#foundation-layout/1.12.2": {
    "jar": "sha256-7vah94vi86YyT3HpLUOW2/RaaTKKIiSUqf2Qj5J3Kzo=",
-   "module": "sha256-+yMQYYs5nt2WnMSr9dB1GaigwlZD1rk/UHLDmbzkXr4=",
-   "pom": "sha256-uLH+rbcUIy4NVGnlgEDHlL4Wc/EW8xBeoPrC/Fc/zf4="
+   "module": "sha256-pExZVVUOD1ofXoxXBIahTDt9xzEwHd1K0d/jaQkeiys=",
+   "pom": "sha256-Db7KVYv7FIGRaT6DfEx5q0lNLbIEN2v9S4rB4OAVmdA="
   },
   "org/jetbrains/compose/foundation#foundation/1.10.2": {
    "module": "sha256-Smr5jULzXCALfuumMz1YBIrS/Y6tmWt6lPRe9Y99rZg=",
@@ -2560,10 +2560,10 @@
    "module": "sha256-rDHX0W1aWSsRZMlyFgWcEdIYrpcAMvrXb56Rs1cZ3pE=",
    "pom": "sha256-qNVdTiO5tH5XLRC5LHVfnIXHpleKnYRlgJ2ev4YV6pw="
   },
-  "org/jetbrains/compose/foundation#foundation/1.12.1": {
+  "org/jetbrains/compose/foundation#foundation/1.12.2": {
    "jar": "sha256-AgX105OWfDejYKGEDptjC81hSfNzDOiDB4muYtBJ1Ok=",
-   "module": "sha256-D6CvPjPMWGB2aYtvQIeqC4rIL07qZ4hip4W14HXxNWQ=",
-   "pom": "sha256-Uhi526xTvbTwZVL5nOhxrRVyef02HzoFP7/mYaMFpXU="
+   "module": "sha256-VXl/RwS4QNo3HrtRa8sqi8mLsKfFvUsVsBNwvhv+8qY=",
+   "pom": "sha256-ExuTCn1LKHJyk21ZQCRXWzV81V9pIwqqSdxUjXGpLR4="
   },
   "org/jetbrains/compose/hot-reload#hot-reload-annotations-jvm/1.2.0": {
    "jar": "sha256-9QbjmAxn+HbJUUvgIJW8rTvv969P3tu/WXlD2G3wcPM=",
@@ -2615,10 +2615,10 @@
    "module": "sha256-nmudX05fD2FLZCe/DCxhPHGFB5iFCTfF3cHntsEzhT4=",
    "pom": "sha256-f9znrEgz78W88ZBXQFJwlaFf3PPPOQ0MsFaBrMDd5sc="
   },
-  "org/jetbrains/compose/material#material-desktop/1.12.1": {
+  "org/jetbrains/compose/material#material-desktop/1.12.2": {
    "jar": "sha256-DB3Tl7RafNgwI03fMNJTtYYlnnJqXNgWzKLnkRmkf6I=",
-   "module": "sha256-mn0nTPQLUUxGsZb0Q+n+P1PaH2iixBpnEA6t2f3ewFs=",
-   "pom": "sha256-ozIunHrOyLNRN+9YoxQnWqMg6gk54ydIFG7ddDE2tLY="
+   "module": "sha256-ryLZCjrGO3kF9oTKKpLnp+tebUwtA0d9OWIagW1cfA4=",
+   "pom": "sha256-CPWwgD9QMM5lCYBYNcDjTse7XN42T6rmNHQm5NREmlg="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.5.12": {
    "jar": "sha256-7jqTNDei3XlJ4NnFcTh8wpdtYaen9ZhJDblUVu2P8B8=",
@@ -2635,10 +2635,10 @@
    "module": "sha256-ihekSQIUm1I1ZRbxt4Ve+bmRtS5KsZJCdmxvJpgLxtg=",
    "pom": "sha256-moAEr4TjtQbC0bnnqPOeounvYlwKWAzOpDWrgVmZm1E="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.12.1": {
+  "org/jetbrains/compose/material#material-ripple-desktop/1.12.2": {
    "jar": "sha256-BqxypfV7LnJOoSnvvHGXOiep4c7rf1aCgdyw0e9ESP0=",
-   "module": "sha256-abqVKUvF6TIXgFgdrGiGqRxrsaZ89FMdMaPousITuKE=",
-   "pom": "sha256-sqq0NEfstDJM2/gYb0ExGYBFIk8mDz59u9AGL8Lcloo="
+   "module": "sha256-lRCn3Nv6jDdNLkauWzahu6ZQcw79lpNeYHLRQ0rwYgs=",
+   "pom": "sha256-6gIi6CaY0M91ic6E8Yxh8WllnANlnKeWVbA2w9Df7eg="
   },
   "org/jetbrains/compose/material#material-ripple-desktop/1.5.12": {
    "jar": "sha256-alADYML/sY6CmLKPuRJwoFyyQ8X1CUf1dOZc+Nk9Jok=",
@@ -2650,20 +2650,20 @@
    "module": "sha256-GgBmeKLPSpdGfXommv8BGbGuLnMnYhOcPTRb8v4p5Fo=",
    "pom": "sha256-kVWgu/MfSK5IRDowYVYEWdIyrjOhBM1XJTWCvHI2gpM="
   },
-  "org/jetbrains/compose/material#material-ripple/1.12.1": {
+  "org/jetbrains/compose/material#material-ripple/1.12.2": {
    "jar": "sha256-s/2P36bIzBZQaYimOK9jnMi3my2DabSUYKSHU+aMuRk=",
-   "module": "sha256-7jcU5mzdKp9AIZa5QxAwZyQ7bviOGkuTBhPZojSHg3k=",
-   "pom": "sha256-qJ+Ny+IXV05gMYqE4reBD4E58TfFqUUneC1hCayz0vk="
+   "module": "sha256-eUYT8czdaWyUBj3GJ2ZvPHyaL/zoI0lYsrr5+SINRPY=",
+   "pom": "sha256-Wlvm/VfflUla9NpUgVLUGt3e0ygwWMSeTCMS73BM0O8="
   },
   "org/jetbrains/compose/material#material-ripple/1.5.12": {
    "jar": "sha256-Y5HHORvwp+3X+QTKYiejB1F8csO7/KkuAANJ3RQhgQ8=",
    "module": "sha256-tlOm3j7g82ISgi0YtWTQ64tKb/bTh46FsOaxYTOoBUE=",
    "pom": "sha256-p9j9rHGRd39PxygiOT7GNytZstNv3WOf+8lAFtWnDaw="
   },
-  "org/jetbrains/compose/material#material/1.12.1": {
+  "org/jetbrains/compose/material#material/1.12.2": {
    "jar": "sha256-3PFkEq/mObT6V9adUaX8I4P5IyJz6DYcwHl/e9MDKEo=",
-   "module": "sha256-2bTifFkiESkhPzPddDMRsuvBBv7X5Lb3s70S+nVcCWI=",
-   "pom": "sha256-8RjufHrBegAE7gHRCwE3JXX+HK/Bp2FI4efr2weuSDg="
+   "module": "sha256-Ko9eFrH23cWKk1yV3EYcMMNCxLbELvUj4ghxYm10q/Q=",
+   "pom": "sha256-VC2aqYdwPB/v0Q+Q5VQAIDgGSBtRBQpdRZBt0P2YRA0="
   },
   "org/jetbrains/compose/material3#material3-desktop/1.12.0-alpha03": {
    "jar": "sha256-J6yA2hw/ZbZzEb+uV9efEwt9TQrI4cW+HKfOiwS30Nc=",
@@ -2751,19 +2751,19 @@
    "module": "sha256-VN/axM8YPGpjtg6jcT4RNnlGqcsET4QH+yHNdA8/7OM=",
    "pom": "sha256-5uRZg/PpGIa2P1BLiM/VdiZdp6yzR/VyZ149sKVXGTY="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.12.1": {
+  "org/jetbrains/compose/runtime#runtime-desktop/1.12.2": {
    "jar": "sha256-mkD7msm5ihsti+Uc5X289zPnaPoGqeSFmhd1y1K/aAY=",
-   "module": "sha256-IZTG6sfolCsGCpVyHXbuFkmwQ7Uvsx8xbgpjNdv4STs=",
-   "pom": "sha256-pTX6Kx8l5+mHLwIhrcrm6uKzMN9bd0VQvVsizm/KHhg="
+   "module": "sha256-A3rVk8FCgnsjQDVZ5+gd+T5IMhImmhUSI3eGpCdPCpI=",
+   "pom": "sha256-7nalr6tYt3Z8xkM08iM8q8OsZ2DMpSP7/ls1LPNOPzY="
   },
   "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.10.0": {
    "module": "sha256-4y7c2cx6vAe/yA/F67aDp5uA2NhdRcWJUM7FvL8EZyU=",
    "pom": "sha256-7OTe747w7AS3p5VdQi8LOGFoId6ExWq+USc6xq3BcI8="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.1": {
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.12.2": {
    "jar": "sha256-2Blz3O0iPWrqe/n21OrShUlMZW6gA7WQcrq+/SVHDHs=",
-   "module": "sha256-2O41EjFmjOg8kMvhvB1o+tVxZGrLJmp9FD28E9vZ9WQ=",
-   "pom": "sha256-PXS3Mip0u0077KZpJrha2vrxnYB2Y5dhpn7GXaoFb2c="
+   "module": "sha256-wZbKiNvxGvjEjDb9SYn22CmaF8ENp/bkxY6BWhfe9GI=",
+   "pom": "sha256-N+P+/+9YcobMWPxlQEP1re29vsHGDM9cEY8p/WoDVgw="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.10.0": {
    "module": "sha256-arj+tNQ/o5qZMoaY5NFHk+iu6nCcWmYc4bDfYkkbY+E=",
@@ -2773,10 +2773,10 @@
    "module": "sha256-A+ogrbSZX1clbMnGiwmnXjpB3DAjBHexhJKQ+2otUac=",
    "pom": "sha256-ERJhRxTk/r2QxLb7insKkStP93aA1by5gfSJWtvrk00="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.12.1": {
+  "org/jetbrains/compose/runtime#runtime-saveable/1.12.2": {
    "jar": "sha256-33BvOcsMzqsbWAwywLh9hVIkdY36wtmN3WJD4rpiijY=",
-   "module": "sha256-/sYXZPuNu/ZCBDAKuCpXFEP0nCeJ/X1RW/45oo0TO5g=",
-   "pom": "sha256-Z0bjAScya6kiTrJnZZJ1QOqHIu7ZqoxfNtjc55wxYrY="
+   "module": "sha256-jgKh+W3zNP9EiSoThFcfgXm9FhTLuLjlR6rWf1/ches=",
+   "pom": "sha256-vxRkBMUcS15aAVoKfpl8AMN928WNDpZCsv30WrVlvhc="
   },
   "org/jetbrains/compose/runtime#runtime/1.10.2": {
    "module": "sha256-YVvm9uNuWeiDhCSGqspbi1NTFq+r8ltTi3nlyy74is8=",
@@ -2786,115 +2786,115 @@
    "module": "sha256-z9v1ZLTFXzLe4p+m+1v04zA+xdSwhcNoZ6Uz0l42ZEU=",
    "pom": "sha256-BI/26pMhJhvIUkUVOMImkjkCXZSiZDZSoeUB0qyI624="
   },
-  "org/jetbrains/compose/runtime#runtime/1.12.1": {
+  "org/jetbrains/compose/runtime#runtime/1.12.2": {
    "jar": "sha256-asCjxy8PIyQwi7sm0r83gftIIGsnVjgWj89UDmuljNQ=",
-   "module": "sha256-0j5T+rpXp6M3vYNOfSBJCg/GHopJqw5t5xsYW2RaKb8=",
-   "pom": "sha256-lyvtNcuf+VNhClDGGTlWqxEU63Y8w6i1QPxq3+roAuI="
+   "module": "sha256-BSKd6rf1vp+NGl/9K7UKJDKBQWMQZxq8fU3ylb5B+qo=",
+   "pom": "sha256-Wsd+esJVn9tHqEua15wY2MUttsEWOOcU3CYkLe/IJek="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.12.2": {
    "jar": "sha256-C8AhrMxhbCqZr+DDnKHsKQgvp4p7mYaO0SLRYuq4KL0=",
-   "module": "sha256-OOHQ5d93FxepRPOOW0ch/eQQOOp84kp6wSVgqXDSVAs=",
-   "pom": "sha256-a/oySF3RiGmW8sbmaIOAoG/7nQRT7aQFal9Dwk0P3Nw="
+   "module": "sha256-iLQg8WaE+rLDN+TvOa/+MafTQ/EF0bpsdmpLOYc9bRo=",
+   "pom": "sha256-ziDmF9o6m18CRupMH6lLRwCXfOoE16Ux07dI+qpoMpg="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.12.0-beta01": {
    "module": "sha256-rxf4q7HNblwauAh28AzAFRJSsJKY+DmUDHIQySkB0sA=",
    "pom": "sha256-AqHIShqJBflEPUWloyalRv6QwOEVtgkLqeJwdyIhKig="
   },
-  "org/jetbrains/compose/ui#ui-backhandler/1.12.1": {
+  "org/jetbrains/compose/ui#ui-backhandler/1.12.2": {
    "jar": "sha256-HLx3/04wMfHX8dmuiuboLIHtCEuF+jjTU/FQVD1+jnc=",
-   "module": "sha256-6Sb3CgOP/QmFA41wog7VxKQvn0ey8gLKf/hIbYP7tmw=",
-   "pom": "sha256-ViE3HCEiBxN+7l5MFQVfV+GbplPzEAKhdY+spAedoLA="
+   "module": "sha256-EsEJVcCSlan7bWLnX+hnC1YVvwKkP2CgBwje5yFmEI4=",
+   "pom": "sha256-U78eF9yQWrIPah4Nzpo4kCBiqswz7dAvTpK782vYMwQ="
   },
   "org/jetbrains/compose/ui#ui-desktop/1.12.0-beta01": {
    "module": "sha256-Zy56ti3kJXNMKiWlv2lfPZv47mP0ymAarbXsaZtuXGM=",
    "pom": "sha256-mEyG5WpR1xWTqvneamY014eXVGMCHQHL6NtifxOMUvw="
   },
-  "org/jetbrains/compose/ui#ui-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-desktop/1.12.2": {
    "jar": "sha256-6u5CgSyBzx8aklCIvX6EejQ97Lw8yxaC8A8gMSOlGhc=",
-   "module": "sha256-WyrMUdfERdAHROqtEJ0SLhTagTnyXmt0JtQ+6gG6g9A=",
-   "pom": "sha256-yHmB4REXF8b+o01VW0qkkfOw/eDvcz1GvUfnJEyqkMg="
+   "module": "sha256-lgXzYa6rfstXuHhZC5PtZXszIWdSBlxsf9644l2ZXX0=",
+   "pom": "sha256-u264DEsY/mjOfmYpZOl5ujsG3JuSD5SUmSUMgVYdicA="
   },
   "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.0-beta01": {
    "module": "sha256-KyLCtcbUa8viZZ4KAyfItoJwadXBzEbC7wvIkI1lyLg=",
    "pom": "sha256-nXrRyo2h9zlBb5CPy176aNkCogMVPqlA7BZfMNabCfw="
   },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.12.2": {
    "jar": "sha256-LN5E2VuiFlTcztOjCYvdFxs+9bF+9/xs7A0lmD28n6A=",
-   "module": "sha256-Mf3/qYYbgPOrsm06N1gup5xw3wJnmIRxiO6E8nIZQFg=",
-   "pom": "sha256-/Rgj0xRjY3mriUHhPCwyKDuJu8wsQHEO6zYZE5Isp5k="
+   "module": "sha256-ssR5/6jQfIogFpKLOiVHkIIe+3yEyd6XRhHCJdlhbD0=",
+   "pom": "sha256-+bXjbZXfiHywNzBLnB4f06oohiT2uDixZQQfw3u6/oI="
   },
   "org/jetbrains/compose/ui#ui-geometry/1.12.0-beta01": {
    "module": "sha256-aTXNXPQDzd0zdQbAc+CIvlmoAgyXRecCXwiN7YqNmfA=",
    "pom": "sha256-CRxaM9qCv3xmJnA+RKGDBw9hwbn5WhRU3zFPdGJFQNs="
   },
-  "org/jetbrains/compose/ui#ui-geometry/1.12.1": {
+  "org/jetbrains/compose/ui#ui-geometry/1.12.2": {
    "jar": "sha256-ucsT0NuZnVrT+42lptTwgTw5mM6vTeowMcIZZ3juPGA=",
-   "module": "sha256-AOCS+FRmCNqNNm302HpQf7IQM8reeXfnS28p98aOG2Q=",
-   "pom": "sha256-dzXRLjVpg4IYHYEDG59J7i2lppql+OzDiR+Px1H99Ds="
+   "module": "sha256-Jy70iCU+MaLWO852rRc1CyPlcvuZaE5Q3/pOcQulOS8=",
+   "pom": "sha256-IxTTrKE+WaGTa9YRgQ4Zpn0UDgpEtg5aK0HZUOgOcys="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.0-beta01": {
    "module": "sha256-X7WbjlbhiJH0MYHHeeZObtRof0pbIXwJt5LmH9SmKKs=",
    "pom": "sha256-Ulu9afB4WGYIHCTpptUloTAYTXo0j94Z8peO3jjVg+M="
   },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.12.2": {
    "jar": "sha256-kv3ddgnXeoA/cIOxt91aZRy6EL4nwQU2Gl0LOJSTIIU=",
-   "module": "sha256-E5fK/VD/kO3q5gr0npkYvBCDy6OSJuqh1qbrm8ipC+4=",
-   "pom": "sha256-KB1qJoQKlKB4uTXT9mzHy9qT7REaXc6maR6eNm4xCnQ="
+   "module": "sha256-bnlCO+176c5W2S2LQTuP8Pqf9c9bEHEWTfWoUmOQGw4=",
+   "pom": "sha256-yXhIzIQQpulJSc9yiXfkT7z3DQ7/z9NVt06EzURa3xE="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.12.0-beta01": {
    "module": "sha256-D79TptfH8DerHxyf1eJqCuQoIQlzo+yCpglnxhqnP2o=",
    "pom": "sha256-FwSF9Frqv3isLsnWS45+7vAmJcwMUNeU0hr8aAl7qZQ="
   },
-  "org/jetbrains/compose/ui#ui-graphics/1.12.1": {
+  "org/jetbrains/compose/ui#ui-graphics/1.12.2": {
    "jar": "sha256-FoB7K4GsCh0o8MgrbA2rHOWc5AOpeqfSbJznvVI6Jwo=",
-   "module": "sha256-1NLcHR1Y6VLlGbuywBEkGFkX0UM7dkJu91iWTx16Ooo=",
-   "pom": "sha256-DIA1xAkLWxESHALwbufeXoa8On5mG6ZDLSIS1rK4Q4A="
+   "module": "sha256-VHKFUfkdvmU0RpJbEfrcfuO5mMeiZtUivA8hBa0TMoQ=",
+   "pom": "sha256-gPck/GktydhedHAn6W4QMFM60cd29o1A35y58snh9ZU="
   },
   "org/jetbrains/compose/ui#ui-text-desktop/1.12.0-beta01": {
    "module": "sha256-Z3KdxoPm+WnVRZsXujSp4mIXuJEGGHWNGAEhUv/vH0k=",
    "pom": "sha256-uz6Vwfiy8QVK7ZbYb1DyVFwd2h+fbCCMbc62fIgZR6w="
   },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-text-desktop/1.12.2": {
    "jar": "sha256-ZyMx1+FEDyQG9qm209YUdTFs9iLQ276RDke9vWmGHDg=",
-   "module": "sha256-iZxWfM+suBQ9/nQzQrle9bVljVjbM1XHVE5auwkZdhE=",
-   "pom": "sha256-c9Z2J0Q4DWxj5hcb4M619eHxahxXSjwxgoC0PYJPv24="
+   "module": "sha256-kx7Y9SoLnKTe89fwiBFaLJ5KZRgNkFc4GR85cfXWWHg=",
+   "pom": "sha256-SSnPn11U3OVONf2ntcnEcYW9qpdyd3f+/y0aD+JAh7w="
   },
   "org/jetbrains/compose/ui#ui-text/1.12.0-beta01": {
    "module": "sha256-Q4UDw04lOzclHdBtiPABn0l7OHxIVNqIEdAbSqZM+W0=",
    "pom": "sha256-QFcPHSyBei3VaRzFAh4ai/1Zcd26dcI5/fUhdECtbXk="
   },
-  "org/jetbrains/compose/ui#ui-text/1.12.1": {
+  "org/jetbrains/compose/ui#ui-text/1.12.2": {
    "jar": "sha256-3eP5W0RVMybYYm4vdt2APUS0ZHKdRSy8onpRuP2Fz4k=",
-   "module": "sha256-+f+ab8DUrZs9yYRB9jesKKHeRHekHbQ14BFVTE612kU=",
-   "pom": "sha256-1XZL326sYOpMcQAckCx+4Uzd130SbMsfK1CaJiRb51I="
+   "module": "sha256-vsGt1GKGJBeg3IOvLWyaSUBVRiV6enEvZgYss9mdtLI=",
+   "pom": "sha256-MzIRvGv0BoH6IxsnaJcwW0F7eaJUX1cAHuVbgEJQD7Q="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.12.2": {
    "jar": "sha256-GfUAW6on378/Q1/u1E37qck4ujhqxnU9AKZ6JwzXIjE=",
-   "module": "sha256-efa6lKNIrj0YllydtImKnTSLvUu3YwHXDL3TTx/h1O4=",
-   "pom": "sha256-91ynOPi6wbfYkZSagbnKoHUG5PpM9UG+RTwe4kepqDs="
+   "module": "sha256-H+cO3tJiuYL5wbWpnn7+TtMpY7ahgfBNgcWQf7fR7Os=",
+   "pom": "sha256-bkmveFfr8xpBXY4w5iS99i7msZTVWCVwO2JnjDC9jNE="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.1": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.12.2": {
    "jar": "sha256-2aTqcrJIW80TSYOl/AtcoQ9sj0u3pC+dVWxoMlS/Egk=",
-   "module": "sha256-GTkf0xSggVYQ6GS9/TXl8GQUn8pKc248K0z03mrZmx8=",
-   "pom": "sha256-amV5oH4V4er02ncUUllMoQXcBelN9h5QK1z7Lov5EHQ="
+   "module": "sha256-VF1SM6D5uK87Oog2/8Dgk2wltTqapTbc3fsf3Wht634=",
+   "pom": "sha256-tZJ/00a0qJj3uBEVFQCEUNYHFsGV5dOOEaLBrTFps1E="
   },
   "org/jetbrains/compose/ui#ui-uikit/1.12.0-beta01": {
    "module": "sha256-Yzvk3sc5gf+RuIcTf8f6my6IOgubH5VQs1lgqOlcyyw=",
    "pom": "sha256-b1cPK7lGljKfZkr6hd8O9tswEkI9aqlop81IiMSnY48="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.12.1": {
+  "org/jetbrains/compose/ui#ui-uikit/1.12.2": {
    "jar": "sha256-axl+MetJAS/Qvc0HxVjrXVpXYkZoXpVBvD0rcTNa7ug=",
-   "module": "sha256-4cO5iZH3cwL4H40tN+k3jpGarqWgLU1kJZwBmcPyJ5w=",
-   "pom": "sha256-5YAPv7pWs6Xil/t3wOXUyDaAZjK5JpqjhhgPQoZRwhU="
+   "module": "sha256-9yYCMvMOY8nS3l/Fl+yD6HYCkpXAYcxkOKoc8qp8qF4=",
+   "pom": "sha256-EQ6F6CZqG2mMTJBv9LMCGzKH314kO3GgrnVSzPf9LqI="
   },
   "org/jetbrains/compose/ui#ui-unit-desktop/1.12.0-beta01": {
    "module": "sha256-Zj6TGKv2xIlu/B5PA6A/bLF2xnd4d3wzrF+qBc+vAYw=",
    "pom": "sha256-OiwSj77Y7m8INI7PQE2lE5D1zAE/nh3v6li+sMx/6NI="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.12.2": {
    "jar": "sha256-fEmY8SJPJB2+iPpZcB1pfVmP6JeaSsrtcXuDZdTNkwA=",
-   "module": "sha256-seunpNVBYfwryFzw0l3kBUUGLk3VDxmdHPJifVJ/Ulg=",
-   "pom": "sha256-UqC2lhleLdW+oKt48EKgkZYcH5eZFJ0mxeBrbBUDyfY="
+   "module": "sha256-BS7Sv+fMRfQHeCPWv6XVjVUBCpI4821yxhBSGtUCacY=",
+   "pom": "sha256-YGbMdFtqB/wxBrdtSYe3GZlPBSSPxtXG6v+xfXQyhlc="
   },
   "org/jetbrains/compose/ui#ui-unit/1.10.0": {
    "module": "sha256-PODKlwhqnA3bqCKx7Q7M/n5AcNZCrQANU67aPbQWoPQ=",
@@ -2904,33 +2904,33 @@
    "module": "sha256-wMCx9bjzo8pK8AibCxQLKDoDsdMkdiJXKw6Ef6/IRmE=",
    "pom": "sha256-itG8VmgcM+0dKRRRP2Ewt3WB73BziPGUHEbBap8hEt0="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.12.1": {
+  "org/jetbrains/compose/ui#ui-unit/1.12.2": {
    "jar": "sha256-KjsSDfox2/o9Pd8yfP9KHBXwUP8MGeZPacHiQdtqByo=",
-   "module": "sha256-zvX65Vr7dMR34FK+t9a1HGLoZ+1egNiT1Kc92LwM5gY=",
-   "pom": "sha256-5Unvz04Ue26T1fzVkdsjmbDaVzCAYSzOrTxwLGruG44="
+   "module": "sha256-lucj9L7Yf0FlEiHPO6sBbd83VbH0mFMhTwxUn1zEwu8=",
+   "pom": "sha256-aYmREP9jrwJR0I8shJ4yigZt7RINOk04ka/WSJez7Qg="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.12.1": {
+  "org/jetbrains/compose/ui#ui-util-desktop/1.12.2": {
    "jar": "sha256-u4HpdIybyt6uuZurZH4hRC5i4lOjpJeiE8aOBAyys4U=",
-   "module": "sha256-D1veh/vYrn+xyWCXSGJMCnfpF+6BeikWibgRB39J5B4=",
-   "pom": "sha256-ZVHa4Iti9u/yn69962U1jkNNy6Ft+OGmyrc5Eh7CQyE="
+   "module": "sha256-qYU+AvVyht0EilPP4zyHPFTSgWNzKpVTAVBdm6gOlic=",
+   "pom": "sha256-7LiyakNxGNhoAh/pU0AeNBBdZeTKs29trJSk5viUUhs="
   },
   "org/jetbrains/compose/ui#ui-util/1.12.0-beta01": {
    "module": "sha256-rhZw/wJQBWGnKswB42vKd7OhBcJLNCgY9m2vbXqv7O0=",
    "pom": "sha256-qwvHRsIUcr0Zq6utorC9+HaP7W2BQFaMyYloPhiMLY4="
   },
-  "org/jetbrains/compose/ui#ui-util/1.12.1": {
+  "org/jetbrains/compose/ui#ui-util/1.12.2": {
    "jar": "sha256-NlCCj991HvX5VnN2a3cLrIeKsojeCDWASHxHIK9mkD0=",
-   "module": "sha256-E2v+rGFIBFwPCGKEu2JkHaijpvPjkHE7P8O/HiloCWQ=",
-   "pom": "sha256-sZlMEcOUu0UpnlhlVN7hifZlKcTQqTYF25y/yPM81TM="
+   "module": "sha256-ALK8uE/wCyKJEtdaT0FVcgkMyoIDE85vDDEIHwEhsws=",
+   "pom": "sha256-MNntos0gSXsxGpPQyo+HBjU/uMugmHQOt/o23uN6n+E="
   },
   "org/jetbrains/compose/ui#ui/1.12.0-beta01": {
    "module": "sha256-1U5ydKZzOy3GIRllYHOaOLCaDKsxA240VDTMf37DrII=",
    "pom": "sha256-5tThIvP6CJX4mevRiYhWi+cNYQB1dL3SVg7Q03u1nx0="
   },
-  "org/jetbrains/compose/ui#ui/1.12.1": {
-   "jar": "sha256-tr7Kzb2S6oOIUaC/DZVSvHTw3zsrrTlOdtxUehzkEKc=",
-   "module": "sha256-5RdM/kc0R80110Lzu7hwPATO/5al38K46hgmAW5vZt4=",
-   "pom": "sha256-/dvxAamvtlPwP+uzwx4RN7uuyGko0pkmyrswGxmfkqo="
+  "org/jetbrains/compose/ui#ui/1.12.2": {
+   "jar": "sha256-ACaZtn/Zhem6+2eqQyL0sgNL8KmZjH69xISqYdCxrCw=",
+   "module": "sha256-eWTWladEhGpnseYRLFAglh/kkBBSvL+iU6VdQv+mQF0=",
+   "pom": "sha256-cdwDDaJff6W56oG/8Sp/jZ9eNgpo9ABUuCi8NsXoWe4="
   },
   "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.4.21": {
    "module": "sha256-57xh2r1DgfSo9Tx74wv7XMzZca8n1Vt8ObCjeyi+8k0=",
@@ -3295,6 +3295,16 @@
    "module": "sha256-I4V4NJwX/DTVylTRIi8v6VR+Yb6FgnRQ93kAFoeCcdo=",
    "pom": "sha256-Xg1OSIf8gLFAcOMd62DIxY4lYRFvNro5rEuSAZP74Nk="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-test-jvm/1.11.0": {
+   "jar": "sha256-1PfucdpwivRxnc620yAMj53FFG6hqBLLYo7VPGQZb5Y=",
+   "module": "sha256-g1U1kqRGrfki3Gavt1ZaOwDFKVhwjCEMKE53YdMdD4Y=",
+   "pom": "sha256-hNEZMm3mSWuPIKmFq+M9GOLSYrDPIEUwWpHrxX+x9bY="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-test/1.11.0": {
+   "jar": "sha256-hWeg71jaDUNVtz9wg3HoT7Ob0o4HeIAEqHZONwbrd4A=",
+   "module": "sha256-uh54xTl6qTSnS555nSkOa3afYE2q2zBkD5Gub8r4HW0=",
+   "pom": "sha256-n+XNTGBseFzBT8RpLtHsbLQFPB9eZ/qLP6Ot8cca+ao="
+  },
   "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.4.0": {
    "module": "sha256-Y+5zYNbKAGeMuLtZAKcJWTF8x5OhmyGHKo+1l/XATVU=",
    "pom": "sha256-6x1TsBUqNd7nZsj0pO4IlCfXw36ZVAC83V4Qhdo9RYE="
@@ -3377,6 +3387,9 @@
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.11.0": {
    "pom": "sha256-O+IhttqG3NpRysbEskBLielasJzI0GoFaJvi7zZzXew="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.12.0": {
+   "pom": "sha256-kj0sPZPO1Es9RUUVC8QogIvN4IavVvu8YRhTxCT+7zk="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.6.2": {
    "pom": "sha256-ew4dde6GIUmc+VQwyhL9qjL0p/kg1cMBv+lfoYfyczc="
   },
@@ -3394,6 +3407,11 @@
    "module": "sha256-2L7m6KUdfBab1gYKu8ay1Oe8QZomXNcF1HgkuD8b0LY=",
    "pom": "sha256-gwOThZdv3ElCQfRXJVihNueyERbXJ5sm2vM1R4v6y1c="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.12.0": {
+   "jar": "sha256-vP3crHYVkFi6CVOvBZOMFxEdI4zUG+cZGHRlZFTWLxo=",
+   "module": "sha256-7XZtUdfjqpBSurKPJpj0uHj5uWMWsTuIT3vis71i93Q=",
+   "pom": "sha256-Fkg8Z27eNE4Jrd/stLIoI4qo69ER7vIBu+nkkMDG44Q="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.7.3": {
    "jar": "sha256-8K3eRYZBREdThc9Kp+C3/rJ/Yfz5RyZl7ZjMlxsGses=",
    "module": "sha256-c7tMAnk/h8Ke9kvqS6AlgHb01Mlj/NpjPRJI7yS0tO8=",
@@ -3405,10 +3423,14 @@
    "pom": "sha256-RGZV6NQ4KL+7OHzp0VGpNxowkrSLkJ6AYGtT/FiXnig="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-core/1.11.0": {
-   "jar": "sha256-Xw0W3F0IA7c+FLupBFUHVl0vp7AYbQ3DgkqUA6Bx0Hs=",
    "module": "sha256-TgEUBvLCKFpam6jDtkcawWj26Cr4KxqTtxoHMdJwNk4=",
    "pom": "sha256-MTN3P7z5gip/Ol6FqxmUHme9KJv1/DGC2dtNHKuG6yI="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.12.0": {
+   "jar": "sha256-5NSyQxji3W1v/4vyqS6TJwI3Q41sqX0TVCzBv9HrejQ=",
+   "module": "sha256-DnS6Wt0R8W0+bRMQsGDFt2He8f/0S7MjpktL/MZnRHw=",
+   "pom": "sha256-+0qfFr2bb27F9b1VJBU/rBWAwt0NE5BDO1CR4n49Zks="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-core/1.6.2": {
    "module": "sha256-arz0gTrJTfA3AS4xZzaKNEUHD9+OqyHQjYhtTtnC+2c=",
    "pom": "sha256-BibddZLIUwKToOPoHgiBltNRh3o422hHaTY3S6ZJ+S8="
@@ -3427,6 +3449,11 @@
    "module": "sha256-093oGAZbawtfOhC491ivJ5bgqcdceZ1TRCWz2W4hi2Y=",
    "pom": "sha256-YcFU4V9lVKvdDb6jwvLPvp47o/66HhK0VvIWxQVN6gA="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.12.0": {
+   "jar": "sha256-AfYFsXEm9OT5f5QjTNfGv2gzvRmCyhICGNcYZ40cYrQ=",
+   "module": "sha256-Z4ID/jFhV4OnOgyMaWEtlCBWT85dbmVMatHP1ueUk0w=",
+   "pom": "sha256-66SLljX6dfjlTJadt8mdIWkBGtfLt5rBO+0eHvmkMXQ="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-io-jvm/1.9.0": {
    "module": "sha256-Ulyljv7R1umPyqpU1SVREZDtF7uOVnP4TSiZnwi8Zbc=",
    "pom": "sha256-s3U1BAhN78b0c6JYIz1gPtoTPEe40oYs/olDHNKcxfM="
@@ -3436,6 +3463,10 @@
    "module": "sha256-Cvkom1or0Ta3Ornv574l0idSrz+Y5uCWHQJkc4h0NJI=",
    "pom": "sha256-ry9Wp7NqXl0GuHomr1phiv9nlZX0UjMSwJ7uj4zvfho="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-io/1.12.0": {
+   "module": "sha256-rj3i6wwaz/WtJ2C2KZwd73UJKUUg0xdRYmxrV3dYodA=",
+   "pom": "sha256-OxBnJEw9oJiEiry4sBMxeHrxXk3nv1Ov3Nf8XFv1xYc="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-io/1.9.0": {
    "module": "sha256-vcVd2t2bARaFIanBk+KDkkGLOdZKalVdDbw163Jpltk=",
    "pom": "sha256-qLTanfNROjgysRYUhPrwPiKCN05MsOWvy1LLqX1RhOE="
@@ -3445,16 +3476,25 @@
    "module": "sha256-RM5rdW+TyQrD2nPzXtCrA29Dtz9X81Y8ysnhUvQRJy0=",
    "pom": "sha256-3G/845DzKNm8p0CmO5EJKv0J9Ec6HyqA131ks8W1BdM="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.12.0": {
+   "jar": "sha256-h563PkbLYyU6sPp8ykRI9clryhoW/zd6vLceurYOBjE=",
+   "module": "sha256-ptj9ezX6fw83R721EqgxZn3BeBzvJu333n6Pb0WsZPw=",
+   "pom": "sha256-SWUALXvHH3otsgHwfTDFef8S8goFD3swfT4qKxLT3tc="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.8.1": {
    "jar": "sha256-h2nlZHVX43AJGcMtUI9cXa1TxdgjTNEIRjVPvP8UqiQ=",
    "module": "sha256-uZHLSTQAwdlgut+oYhcVjGN+XsqIgbIM0BJbtOz8+DE=",
    "pom": "sha256-1mXWtB/gWPZmpvOGrS5JzBAe+P0u7+/vy8ER6R7oJDY="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json/1.11.0": {
-   "jar": "sha256-V3iMNxB/VfqYDvNsFX5w7O9XMVinYng7/TDtSCRBnoA=",
    "module": "sha256-kxa2Th0N4KjHQTS0YJFtz20Z5ieUG0xO62PgfpBxEa8=",
    "pom": "sha256-K9jF550v7oGDpF7YaQJOHXRXGTaWCxgSXWA7Bxj1NuM="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.12.0": {
+   "jar": "sha256-i6SpEbdOnnOxrxvci7mEMtjOQh83jbU1YW4u+sTJ3K4=",
+   "module": "sha256-n0Q5LQ8iQxeWCpQ7g7zsDYxDj8AWT2wLIahHSYvQYSE=",
+   "pom": "sha256-v43NNri4Pm840WXTkf/bXXdDrNnLoHb8AxjnM9h4mF8="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-json/1.8.1": {
    "module": "sha256-f33wBUM932BPUqq9avsh65YJMZfLS90Hk8SEydPEtnU=",
    "pom": "sha256-x3AMmcg94CtGVBo9fktps4h0m3wPV9zrRU0UPyzYens="
@@ -3471,31 +3511,31 @@
    "jar": "sha256-fjcoTjO1swTuYXTcqpLblJslfMTImRyoZefa9RE9gnk=",
    "pom": "sha256-M7lsUL7ccqirVffzfSN8X+MwugWvMRZHeKGpgP1N3E8="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-arm64/0.150.1": {
-   "jar": "sha256-LeLlmmKP9FnEL7UeY29tELz/FHTs4aP5e93Sgw9FqJM=",
-   "pom": "sha256-iYYrepIIsR8JZms77ATJZVoO0MIJDldr7n3n6Wl20HI="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-arm64/0.150.2": {
+   "jar": "sha256-qhJAV8blC96p4N606FZJ8MPXjs1m47G1dRvL4lHfulk=",
+   "pom": "sha256-jYO3KbLUf15PeP1Oj9TxgmE68dkuB2Y63bH7KVhzmLs="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.150.1": {
-   "jar": "sha256-kgwcsDOr+3kgL59FX7hkkb7F5FwVbxhsASWxD86X4JM=",
-   "pom": "sha256-2t5MaGRtWefa0ITlIK/ISAW4VnYUaFHETqyi/JzEj6g="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.150.2": {
+   "jar": "sha256-xsH5+jdGT9C8ym5Iams1MHtuJDYZnenQCfh3Eh3hxcI=",
+   "pom": "sha256-D34HCl4fUKQOoLAIh03VSNwD1kIU72W6B5sUGnZslzI="
   },
   "org/jetbrains/skiko#skiko-awt/0.150.0": {
    "module": "sha256-WNooensExfxs+cZeGehpbrfwcd+cRTEiWeg+3UaX6MY=",
    "pom": "sha256-D2hNEEMXEnat1NaKZiGZ4X8pCNYy1JCKvjJ7XXEF+5E="
   },
-  "org/jetbrains/skiko#skiko-awt/0.150.1": {
-   "jar": "sha256-u2EK2ihQnr7jpiPARpr/NmVon77HPRGAVfPb9aNyEfU=",
-   "module": "sha256-+AH6sle53AvXLZyc8JwwXYwm5ugD4GL9gL6k0jO/jFI=",
-   "pom": "sha256-+md/vcKkkSlXhWtcrugtdGHkZPkv3mZMzpxgkdyj37Y="
+  "org/jetbrains/skiko#skiko-awt/0.150.2": {
+   "jar": "sha256-azap2akx9bSu3Dcirp52nRPpRajxi9SANA5iXqEOAXE=",
+   "module": "sha256-5XdN+f2zldms9u4k1hYiJnX5cy4I/Wpqliw5IKvwzhE=",
+   "pom": "sha256-iuwJebalJB2bZXetURncX5FipZLy2kPODw6EmKs+4fA="
   },
   "org/jetbrains/skiko#skiko/0.150.0": {
    "module": "sha256-LSQqhSVtX2xk1xqlgFHmp/e8xyxW0ApoG9p6yggBh9o=",
    "pom": "sha256-aqkllp4vPtBNoa/tqoXy98loHXaiWiitINKTTHHMGU8="
   },
-  "org/jetbrains/skiko#skiko/0.150.1": {
+  "org/jetbrains/skiko#skiko/0.150.2": {
    "jar": "sha256-f1EAu0qsmf9LiW3fWlnoxzz+TA+DxZUXYqCPhIVlqKg=",
-   "module": "sha256-CxLkSe9Uyod3Gj7Q6EQvuvYp0mScYWReYafvaY8AHNY=",
-   "pom": "sha256-eJoOVzN71/xJ7dIqcxGSQIwIGvW9BIeFYQs13jpOFiw="
+   "module": "sha256-yQ1wmadSo8btP2mbGZrpd8niKrrlgbfBpcRDcpMXX3U=",
+   "pom": "sha256-SLvV34G10o2rVs0WYRPu9hZavhrC2P6iE8KN+26SDKw="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index 4ea588b2e3f1..4c10f52cfd4d 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -35,13 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-5QEZEizpBtv0QkK6lRShfmQLESofgMy8UEWXWj14Yjw=";
+    hash = "sha256-pCcf2TmTTiHA/cTy2RD9Y1s7c3TEje7wgPIH5XzmzOg=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ru/rush-lyrics/remove-android.patch b/pkgs/by-name/ru/rush-lyrics/remove-android.patch
index 1d8686fba9b3..17a94917e6a3 100644
--- a/pkgs/by-name/ru/rush-lyrics/remove-android.patch
+++ b/pkgs/by-name/ru/rush-lyrics/remove-android.patch
@@ -38,7 +38,7 @@ index 0ecc538..393c4bd 100644
  
      //    listOf(iosArm64(), iosSimulatorArm64()).forEach { iosTarget ->
 diff --git a/shared/logic/build.gradle.kts b/shared/logic/build.gradle.kts
-index a7e2031..9084eba 100644
+index e155ad7..91b351e 100644
 --- a/shared/logic/build.gradle.kts
 +++ b/shared/logic/build.gradle.kts
 @@ -19,7 +19,6 @@ import java.util.Properties
@@ -76,7 +76,7 @@ index a7e2031..9084eba 100644
          jvmMain.dependencies {
              implementation(libs.ktor.client.okhttp)
              implementation(libs.androidx.sqlite.bundled)
-@@ -117,7 +103,6 @@ room3 { schemaDirectory("$projectDir/schemas") }
+@@ -120,7 +106,6 @@ room3 { schemaDirectory("$projectDir/schemas") }
  
  dependencies {
      add("kspJvm", libs.androidx.room.compiler)
@@ -85,7 +85,7 @@ index a7e2031..9084eba 100644
      //    add("kspIosArm64", libs.androidx.room.compiler)
  }
 diff --git a/shared/ui/build.gradle.kts b/shared/ui/build.gradle.kts
-index f387ceb..b925c3d 100644
+index 6b0585a..d9f4811 100644
 --- a/shared/ui/build.gradle.kts
 +++ b/shared/ui/build.gradle.kts
 @@ -18,7 +18,6 @@
@@ -110,7 +110,7 @@ index f387ceb..b925c3d 100644
      jvm()
  
      sourceSets {
-@@ -81,20 +73,9 @@ kotlin {
+@@ -81,10 +73,6 @@ kotlin {
              implementation(libs.koin.compose.viewmodel.navigation)
              implementation(libs.koin.annotations)
          }
@@ -118,7 +118,10 @@ index f387ceb..b925c3d 100644
 -            implementation(projects.androidLibs.visualizerHelper)
 -            implementation(libs.accompanist.permissions)
 -        }
-     }
+         commonTest.dependencies {
+             implementation(kotlin("test"))
+             implementation(libs.kotlinx.coroutines.test)
+@@ -93,12 +81,5 @@ kotlin {
  }
  
  dependencies {
