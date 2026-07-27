From: "Josh Godsiff" <josh.godsiff@corro.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smithy-cli: 1.68.0 -> 1.72.1
Date: Mon, 27 Jul 2026 10:56:35 +0000
Message-ID: <546252.patch.65361b5475ec@nixpkgs.nixlore.dev>
In-Reply-To: <546252@nixpkgs.nixlore.dev>
References: <546252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546252/commits/65361b5475ec3ba1a7c0e44c555f6246fcea0e7e
X-GitHub-Login: joshgodsiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smithy-cli/deps.json   | 2200 +++++++++++++-----------
 pkgs/by-name/sm/smithy-cli/package.nix |   50 +-
 2 files changed, 1208 insertions(+), 1042 deletions(-)

diff --git a/pkgs/by-name/sm/smithy-cli/deps.json b/pkgs/by-name/sm/smithy-cli/deps.json
index ba986164ba22..e9616bdc8218 100644
--- a/pkgs/by-name/sm/smithy-cli/deps.json
+++ b/pkgs/by-name/sm/smithy-cli/deps.json
@@ -158,12 +158,12 @@
    "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
    "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
-  "org/jreleaser#jreleaser-gradle-plugin/1.21.0": {
-   "jar": "sha256-UgsWRXWBf65Tj80g9BL7p9U6/QyFmCYH86crUI6YsZs=",
-   "pom": "sha256-4DNhH4JlBwTzz28iJR+EI4XnCOI6MAhD5qoVb8kwVfw="
+  "org/jreleaser#jreleaser-gradle-plugin/1.25.0": {
+   "jar": "sha256-ftul1XXPwrwzQpuzxxz/jIn6XnSxRrP6oAdyjwAC0CI=",
+   "pom": "sha256-GiTwINdZKewVqE0EiqQ1xWEuiIXszMNBw7cgGZVmIsM="
   },
-  "org/jreleaser#org.jreleaser.gradle.plugin/1.21.0": {
-   "pom": "sha256-EPpRfDlIbeib9xu04kmcOuDwD2AQ7QgFYMg2bJiEK/E="
+  "org/jreleaser#org.jreleaser.gradle.plugin/1.25.0": {
+   "pom": "sha256-IsZEYs9PCCMeZi/9IwSSof2SACCpFVWErKobFkuglxw="
   },
   "org/kordamp/gradle#base-gradle-plugin/0.46.10": {
    "jar": "sha256-0gS9FVYp4/yn9lmLSfAtwzHmi/YPwx5qkYzV9R8hcf4=",
@@ -172,37 +172,37 @@
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
   },
-  "software/amazon/smithy#smithy-build/1.68.0": {
-   "module": "sha256-VzpAHq3jkCGPnyJXpj2xNWwofVU2fEBRAVYU5oXRi+c=",
-   "pom": "sha256-MUkGPovYz//yUVTrvpeGQoQSXPKmp17izZdEprK+8ms="
+  "software/amazon/smithy#smithy-build/1.72.1": {
+   "module": "sha256-ItAN6FeGycTcBMDd/PgBE4LGeIQZGxEZ+aSy3hIr26w=",
+   "pom": "sha256-bn4c/8ZyrgI399KzMRdqIPi4e7i6K7Mfrow2eQ+YeQo="
   },
-  "software/amazon/smithy#smithy-cli/1.68.0": {
-   "module": "sha256-WRnNwas+dJaByDDnUHTqMx9aM/e09GsN8ucfbBCM5f8=",
-   "pom": "sha256-eECCCMk3qPhV42hfNpJQEBONjUX7XPoYhbwXGN/Pho8="
+  "software/amazon/smithy#smithy-cli/1.72.1": {
+   "module": "sha256-bx01BAjcAoBjHsSWzmp+8+t3B6zcQnemOtt0CaenA7w=",
+   "pom": "sha256-M9/D/PqRutdiC24UaRSQlwtt4DNtytO6kkaMo4P6djs="
   },
-  "software/amazon/smithy#smithy-model/1.68.0": {
-   "module": "sha256-YZtOyRMRyfO+eT4Xc2c367DzWZjDRi/oua/djBqgjFo=",
-   "pom": "sha256-lSrWT20uMqPENRX9dZCU9TAesi/MapQ7bOXbfIgh9k8="
+  "software/amazon/smithy#smithy-model/1.72.1": {
+   "module": "sha256-7jJeTTtq8g7R9AgS8WCbBhUxahmoIgh9LPwjZp4d7FU=",
+   "pom": "sha256-VP/nQ18fVj9GJ2B2jRz0T/3+VuE1dZR1LFIA3CoUW08="
   },
   "software/amazon/smithy/smithy-build/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260226193940",
-    "release": "1.68.0"
+    "lastUpdated": "20260716202240",
+    "release": "1.72.1"
    }
   },
   "software/amazon/smithy/smithy-cli/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260226193944",
-    "release": "1.68.0"
+    "lastUpdated": "20260716202242",
+    "release": "1.72.1"
    }
   },
   "software/amazon/smithy/smithy-model/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260226193957",
-    "release": "1.68.0"
+    "lastUpdated": "20260716202300",
+    "release": "1.72.1"
    }
   }
  },
@@ -224,35 +224,29 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.3.0": {
-   "jar": "sha256-dU+ATAnfouuNU5YzEdK+aPG0pWIQEdy1UNcC6tKGUdk=",
-   "module": "sha256-yImJBeaSp+CHATV8PK0NT+JqogjNerDe2NcNOSnLoRI=",
-   "pom": "sha256-C5N93//pxrgmIDYU755aLQs8INjMa3kitIgdl9MbaJ0="
+  "com/diffplug/spotless#spotless-lib-extra/4.7.0": {
+   "jar": "sha256-vciax56nfFUzRzZDf6MuhsUW1aCbayIXgORXl2Pe6mw=",
+   "module": "sha256-AFuJ+A/N+YczpVVnUO23+fLPkMBMHMu7+A5RML0W478=",
+   "pom": "sha256-laJic+i5Lo37eI16VItXUsmhRLDZAzJnSwCmv1R+0zE="
   },
-  "com/diffplug/spotless#spotless-lib/4.3.0": {
-   "jar": "sha256-Zp+ETsCpdJQcbaBLZwdI9DF4I5ttmf3bWwYs6dBtCTk=",
-   "module": "sha256-I1HAgP4kVTNGAv/QqCHYit9ipT5uoYTEOV9PVQXeNyM=",
-   "pom": "sha256-dPwsK8oRHUP/q/jWPYuegjpEOIWHevxxWInI6ckUaNM="
+  "com/diffplug/spotless#spotless-lib/4.7.0": {
+   "jar": "sha256-jF4uWKFEj1pjFvAb7cnQ9N3aOOiEwFYyTn28RDMVRns=",
+   "module": "sha256-49pdAIRCM2IzAulHWNjzEJE8/fmDXiFmEcG/Rhj0ECo=",
+   "pom": "sha256-ngcUx2+Ybr5vFPHHoAMfw94G0IHv6ml7JHSe/hHGTBc="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.2.1": {
-   "jar": "sha256-2/RPjfGDKAAkHU8TUSn8khuoL7ItckMMxC1NPVu/nTw=",
-   "module": "sha256-OPb28k3QWmJskcwWOvTThnq9UPCGdnqmTaJfMg+ik5s=",
-   "pom": "sha256-s578nCtRfx6eiNa+IvYyYZ3oOqDi49F1RaAXUDtxNPg="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.7.0": {
+   "jar": "sha256-t2RIUI5I74DVOsiaEDicHfyecL7tgSHNaFVfpsuzLtM=",
+   "module": "sha256-cYKaVUWLRCHqEM18dHuYJVHrhJpNOwL3GkYEidxizA8=",
+   "pom": "sha256-fvGO4r+vYaYWhp3Ifyiyw7roBGXfkbcWhPZheHU2kMI="
   },
-  "com/ethlo/time#itu/1.7.0": {
-   "jar": "sha256-Vc60GMnoE4xPz2LiE8TIFNieioTIJ9OVQHy+y6XXkec=",
-   "pom": "sha256-gIZwS+Wqp8UulyZmz0nHr+6bOZu6O6nNJraAXE/N6Bg="
+  "com/ethlo/time#itu/1.14.0": {
+   "jar": "sha256-XPQKsMx3goqyuHWx8+zXHIKV13IZM0dqvC4I/dzqFko=",
+   "pom": "sha256-DVrgvsCUlVKcY8yKbBMlOHBoaDKk47IGwTgWUDWuS8U="
   },
   "com/fasterxml#classmate/1.7.0": {
    "jar": "sha256-y4aPIxxczrideV6gDm4bepO49Kwc4di+dt3jIt/0oEY=",
    "pom": "sha256-ZHEa3vDskvH2zap7LqwGsuVmekppkez7i/rEZoHVuTE="
   },
-  "com/fasterxml#oss-parent/48": {
-   "pom": "sha256-EbuiLYYxgW4JtiOiAHR0U9ZJGmbqyPXAicc9ordJAU8="
-  },
-  "com/fasterxml#oss-parent/49": {
-   "pom": "sha256-bfHMCoZSQhAIiUNBLJcbQqumidGwaNuf05Htmhk4cjU="
-  },
   "com/fasterxml#oss-parent/55": {
    "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
   },
@@ -262,136 +256,106 @@
   "com/fasterxml#oss-parent/58": {
    "pom": "sha256-VnDmrBxN3MnUE8+HmXpdou+qTSq+Q5Njr57xAqCgnkA="
   },
-  "com/fasterxml#oss-parent/61": {
-   "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
+  "com/fasterxml#oss-parent/65": {
+   "pom": "sha256-2wuaUmqeMDxjuptYSWicYfs4kkf6cjEFS5DgvwC0MR4="
   },
   "com/fasterxml#oss-parent/68": {
    "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
-  "com/fasterxml#oss-parent/70": {
-   "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
-  },
-  "com/fasterxml/jackson#jackson-base/2.14.1": {
-   "pom": "sha256-GAFdG6y6mhRiWovxlBH1v62C0AYN83snvQLngTLEZ24="
+  "com/fasterxml#oss-parent/69": {
+   "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
-  "com/fasterxml/jackson#jackson-base/2.20.0": {
-   "pom": "sha256-/IgCjRnuqjftpZbmuY03SfIs/IrdGeoZdFq+g2iDzmY="
+  "com/fasterxml#oss-parent/79": {
+   "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-bom/2.14.1": {
-   "pom": "sha256-eP35nlBQ/EhfQRfauMzL+2+mxoOF6184oJtlU3HUpsw="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.17.0": {
-   "pom": "sha256-SWSsYtWw5Ne/Vuz4sscC+pkUGCpfwtLnZvTPdoZP0qU="
+  "com/fasterxml/jackson#jackson-base/2.22.0": {
+   "pom": "sha256-JSCeuNzVprRyMLP8EZzxwDgB9pg7lSliS37/aBPwFyY="
   },
   "com/fasterxml/jackson#jackson-bom/2.17.2": {
    "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.1": {
-   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  "com/fasterxml/jackson#jackson-bom/2.19.0": {
+   "pom": "sha256-sR/LPvM6wH5oDObYXxfELWoz2waG+6z68OQ0j8Y5cbI="
   },
-  "com/fasterxml/jackson#jackson-bom/2.20.0": {
-   "pom": "sha256-9ig2R+cB/aHNMS3MIcsTKkD3mPGejkL6/D/jR8WlG7s="
+  "com/fasterxml/jackson#jackson-bom/2.19.2": {
+   "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
-  "com/fasterxml/jackson#jackson-parent/2.14": {
-   "pom": "sha256-CQat2FWuOfkjV9Y/SFiJsI/KTEOl/kM1ItdTROB1exk="
+  "com/fasterxml/jackson#jackson-bom/2.22.0": {
+   "pom": "sha256-Yx1zbVKdGb+iUFTYuaRCZFh72NJEmuisGMcfDvLS8kQ="
   },
   "com/fasterxml/jackson#jackson-parent/2.17": {
    "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19.2": {
-   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
-  },
-  "com/fasterxml/jackson#jackson-parent/2.20": {
-   "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
-  },
-  "com/fasterxml/jackson/core#jackson-annotations/2.14.1": {
-   "jar": "sha256-0lW0uGP/jscUqPlvpVw0Yh1D27grgtP1dHZJakwJ4ec=",
-   "module": "sha256-JnpoC7csvXUsdreeuQiuDAq+sRT8scIKlnjwN4iYues=",
-   "pom": "sha256-id8WI4ax7eg6iATpCDlw0aYr310caenpkUdhtGf4CIM="
-  },
-  "com/fasterxml/jackson/core#jackson-annotations/2.20": {
-   "jar": "sha256-lZov+y1ZFDb1Hxg8alIfyJNHkS9xG/DK4AjN8EXZUxk=",
-   "module": "sha256-wHDxTsg1jQlcAurootZcsAzLoOXFqnOwASlDM/5GiXE=",
-   "pom": "sha256-TXQMRHjdCNCJ7NxtBjIopVoRp+jkl9pDOPhy+BFXlKQ="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.14.1": {
-   "jar": "sha256-ARQYfilrNMkxwb+eWoQVK2K/q30YL1Yj85gtwto15SY=",
-   "module": "sha256-fIuANfkA8/HL2wa4x53CsYsR9q+hOwt0cZzuNJ/0wyk=",
-   "pom": "sha256-dHse68uLbe8o+u7cCSN0jxwVP8aksNjjsLyo3l/aY38="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.20.0": {
-   "jar": "sha256-vAz0YHWHcgH4QG7n3idBrn32wGb18EV72AYypxjAbnI=",
-   "module": "sha256-2oWNOW9/pritA4zVzLkDj7ORq3o2rmKWI+N6UyR537w=",
-   "pom": "sha256-XxZVisIjBzpvJHRA8wX1nwXv9QqvHurguq1BKAABb2g="
+  "com/fasterxml/jackson#jackson-parent/2.19": {
+   "pom": "sha256-bNk0tNFdfz7hONl7I8y4Biqd5CJX7YelVs7k1NvvWxo="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.14.1": {
-   "jar": "sha256-QjoMgG3ks/petKKGmDBeOjd3xzHhvPobLzo3YMe253M=",
-   "module": "sha256-2BeXfIprCq7aUZ+yp7jcugKzjDwnICT62jLFzOfj08s=",
-   "pom": "sha256-etsj1tdG7c+UbRwGKxmP+aAmwOIrMHuNXXnB4IU4xjU="
+  "com/fasterxml/jackson#jackson-parent/2.19.3": {
+   "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.20.0": {
-   "jar": "sha256-pw4Uamvyy6T5zTZxaXh/UK3Pu1cSK8LpyDkM0LOXrDA=",
-   "module": "sha256-oSgvNhZKyQG66p7bULqYE3L/7hjCz7F75CW5s/dYeuI=",
-   "pom": "sha256-zv7+0B3SwNlqiOEBuz4GX8FQBjtJjjAak4xpCwK8884="
+  "com/fasterxml/jackson#jackson-parent/2.22": {
+   "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-toml/2.20.0": {
-   "jar": "sha256-jdTuR1ct08hFSmLsEzfibFAV2gqP2S0GCXCgrvAs7Ag=",
-   "module": "sha256-+aeeUJ922AgX0OkpSFhQyWnbM9E8G4vFkHVjcqESwxs=",
-   "pom": "sha256-0VLUbJmXxVERl6+h7ICb2VJzdd5mnvRcVdSgy+Kprgk="
+  "com/fasterxml/jackson/core#jackson-annotations/2.22": {
+   "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
+   "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
+   "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.20.0": {
-   "jar": "sha256-DU67TVg92pGAHTfHVl1GKiX+kp8NdsNHZ+xLgEExEMA=",
-   "module": "sha256-+Vo/xxi+i/IaLVkpokZpblRMLigfA9yPrPaQhiusUCI=",
-   "pom": "sha256-SSZxpqcwB8Xq7YZ9luLJfKVtGzfSpYx0Zx99V4Aav6w="
+  "com/fasterxml/jackson/core#jackson-core/2.22.0": {
+   "jar": "sha256-0ujdTfHg9ht4bqBnkvW/QjXYJ48Vjzvm6ZfpVZMcDJg=",
+   "module": "sha256-YIIVtvFyn7S4gI73UdJki62kTgivii0JzOI5UFeV7l8=",
+   "pom": "sha256-WqFPSdI2n4hbfD3D6oLoqtscCTZ26GCIPmiHFQ5z0/Q="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.14.1": {
-   "jar": "sha256-nhV+JiXthVq3OveRXiVvaCOZOjCYL0kjycqCu3UqAwM=",
-   "module": "sha256-VanyBdnMgeilSjgYNbspbniFWR0Dx0BGd6EuEvJJeoo=",
-   "pom": "sha256-MLlX5y4J2kuXIn4AFluOTmupgXTK3JcJHDRlLihi4cI="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.0": {
+   "jar": "sha256-NSCgNR8pRpnj4bejfHpyav2B4aia5wKsfUf/NH/S7L8=",
+   "module": "sha256-McdjazHtpftn3FUh4gHzyV2WiWX+YMECdW4xmy0YD28=",
+   "pom": "sha256-dryzSDZ2c9C158+siWGxi9AIGrPBUaFui+UiEL7CMTY="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.20.0": {
-   "jar": "sha256-zD3sn7i1ZXR5e/72JkEyVQjw5byWi9JoVoQCgY1Vuq4=",
-   "module": "sha256-ZA8QhiTO8o1t6jJ+KC6eyC9lEhVY5gkcqPuJlfkUpac=",
-   "pom": "sha256-rpwz0EFZBkwZsuq0FIiU+jHxVjW7/lMYzjIp+OFHCcU="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-toml/2.22.0": {
+   "jar": "sha256-eekYEOyvAxIImFnHSeNKFUZl2boVSLxwniXqotv5fB0=",
+   "module": "sha256-/3skrFLkvsMiKnsyTR3hlSETMYna/5iLRiG/4+bPQUo=",
+   "pom": "sha256-eT+g9SICYPpmYbUWkadg0xVexLad5Hy0QsP22mJubus="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.14.1": {
-   "pom": "sha256-+jI/nD8sJtfMzU4hNgkQRRVNRdwcFmHU+HakcfVix1k="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.22.0": {
+   "jar": "sha256-v36Ln3N4eWNsM3S0/QXF7xTNfJuNhAQ4vlXAPc1Uchg=",
+   "module": "sha256-lAqeWfGd5RKx/rhYc1aKpUIBVQaV08uKmFty0akQ/v0=",
+   "pom": "sha256-tM737TEUL8Bxg3xic3Qr22L+He3WkXNxWUZ5nmH2dWM="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.20.0": {
-   "pom": "sha256-RH4cfT+o2Skn3L2DjSRGOAXohi9yPM7VENUNrrhPgLQ="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.0": {
+   "jar": "sha256-vNv5ScnVvegj0USxcHqxN8eGbzLe5Yh6wl+jBJZTwIs=",
+   "module": "sha256-ZTcXAr8d8cXKABslmhZtVDWTANYsjIPli2qzb084oY8=",
+   "pom": "sha256-FOSjqe2qtj38ImQMmJSdvZ6OvCzJBr6wvSpNqsU+vVw="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.14.1": {
-   "jar": "sha256-C2U2E/UdbhU5bStlzP7JU5sqtHHFhC9bEaxId8vVH3I=",
-   "module": "sha256-/Tb5c/sUISE7KMjOFXtoj0oKO+9gll/wzohQDtbJIh4=",
-   "pom": "sha256-yRM4B2Gdzeb1Jc1UNJZSk/0BcUccj4R+D6GVu6GttNc="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.0": {
+   "pom": "sha256-WaZfMuW/aY6i89RizK4XEqNR4VEJgiAIi5wzLyNpjMw="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.20.0": {
-   "jar": "sha256-jDIVWXWpNbH3v9Z3ZHvVyM3uErFEuE5EkqRHteoulNU=",
-   "module": "sha256-GLsOOniabs0DmHNhBUEU3jf6hrB98wzeKuEO2L3LFgw=",
-   "pom": "sha256-DPgn58+QwbLF/C2PIXWgKO5ylG1rWN4YL7/ZDlTO1Zk="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.0": {
+   "jar": "sha256-yLP1aFVSPtfq5oXKKS0tvpf/IgWt8v6RoHWePuB1TUw=",
+   "module": "sha256-23MyjrwA9Z0hzyKzS2O0i0CMtoX8Iih0lszyewul+z0=",
+   "pom": "sha256-DekC1FGLtdtaO+KWeRHkmbPKRiyweE/h9HcXa2uCB3I="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.14.1": {
-   "pom": "sha256-CyfB7lgSDFHyo4cXwseUr/qa91wSNNcpe5zkLof8Il4="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.0": {
+   "pom": "sha256-inDeHu8ntNOzDZ5gLQQF8lBJ94o26BtHbF6gjk+YSGo="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.20.0": {
-   "pom": "sha256-jhXY4aWgLsdHIj8j4OSkmv5vZVUERDysO47pkvqWxSU="
-  },
-  "com/fasterxml/uuid#java-uuid-generator/4.1.0": {
-   "jar": "sha256-u0s3BtLxXF5eYCPu0lG87hOPoVK+NUdJ9W/sAccmhnk=",
-   "pom": "sha256-5TZK+P0X73rgJVElx+Qy1w0YW/Uy6cLzOSWZSeendSQ="
-  },
-  "com/fasterxml/woodstox#woodstox-core/7.1.0": {
-   "jar": "sha256-gSZpIKHNxHMGqKK0cmyZ7Imz+/McJHDk9eR32dhXyp8=",
-   "pom": "sha256-+ZXFCx0gl18KjW8OUyK8jRPHiuPcGCcXdoQUlypmzIU="
+  "com/fasterxml/uuid#java-uuid-generator/5.2.0": {
+   "jar": "sha256-VyTWoPJ9uQ1Fr4hPRSC85YHynuviGEDQfK4itnC7jrs=",
+   "pom": "sha256-t98GxGZykb6F0cG3fZs4O5tSUCM01XoLM9c3rUplT4I="
   },
   "com/fasterxml/woodstox#woodstox-core/7.1.1": {
    "jar": "sha256-ArnQIunUdwT/inqFmg2/07KIKoMR63/x4YD3YMzaJxI=",
    "pom": "sha256-r7XLRdQcH542dZCd5P7yQr3BzqRHagY0riD016VEM/8="
   },
+  "com/fasterxml/woodstox#woodstox-core/7.2.0": {
+   "jar": "sha256-aJ9b6V+bs2nWwOjbmamfkwsMSNamm0YVF4K1gWx+qCA=",
+   "pom": "sha256-JKVfFDkGATHf1ilDJFv995xTauQ3L+9flEa4oBIaOUU="
+  },
   "com/github/cliftonlabs#json-simple/3.0.2": {
    "jar": "sha256-/aZamtDhrAyImHEG6Jqk2LKiSV5+BCNx76g4E/ZbcpU=",
    "pom": "sha256-sNrLFHnNTb4IENGqM1vw+5vDxP9VNpyHWXumj1h5/k8="
   },
+  "com/github/curious-odd-man#rgxgen/3.1": {
+   "jar": "sha256-CR6U4P5tRWlaYlJ4wfz1KGV21I/WrUmdK2nWuXHM5v8=",
+   "pom": "sha256-yJLVC7nArTnzmzCKx4B0I230R0mN5x4U/h0ZD6Vm4jo="
+  },
   "com/github/java-json-tools#btf/1.3": {
    "jar": "sha256-Z8PkYutQgH9OCl9N7jBLvxfNmGpC7l6wsvTJv2TRMNk=",
    "pom": "sha256-qb8bOVbm1Gy99zeRKOsXMs3hrGVAl5RNxlobbcQlcPA="
@@ -424,9 +388,9 @@
    "jar": "sha256-OTb2fY59+j7t7+RQ/1iHF0kwiYLGuLcGU1qIQ5HfT7A=",
    "pom": "sha256-MXithX0gGmwpZy4rFGrAuj7MUlNquZaUpGuxJfoBxrk="
   },
-  "com/github/luben#zstd-jni/1.5.7-6": {
-   "jar": "sha256-jW/rHaM186sTxYTGE+I8ezxhs5LjeVaHIFe6+PDKHW8=",
-   "pom": "sha256-eU2bmV7VkWXFQkPcxz/pSD1/4a9/uA/NiaWuW2k/Prc="
+  "com/github/luben#zstd-jni/1.5.7-11": {
+   "jar": "sha256-5FwYgyKTk0kk5PLx3ZfuIIOnTe9Gyu7qE0bPgXo3zqQ=",
+   "pom": "sha256-G1LopmHm9hiekyIi9V7K98sBDJau1ExUreTY4uzGIzo="
   },
   "com/github/sbaudoin#yamllint/1.6.1": {
    "jar": "sha256-YccXmoNkEmHOiqN5S+SlSktSwxI5MT7AAJMi173S18A=",
@@ -439,10 +403,6 @@
   "com/github/spullara/mustache/java#mustache.java/0.9.14": {
    "pom": "sha256-iZF4w5Q7MF//GOIlc04lIPaSdGOFsoHt44s177GY28A="
   },
-  "com/github/stephenc/jcip#jcip-annotations/1.0-1": {
-   "jar": "sha256-T8z/g4Kq/FiZYsTtsmL2qlleNPHhHmEFfRxqluj8cyM=",
-   "pom": "sha256-aMKlqm6PNFdDCT5StbngGQuk1aUhXApZtNfTNkcgjLs="
-  },
   "com/github/victools#jsonschema-generator-bom/4.38.0": {
    "pom": "sha256-qI4O3H4wtJ3pKPvDTZZ6ctBZhhgFVJ0TZgTi18F4Vis="
   },
@@ -457,27 +417,30 @@
    "jar": "sha256-NvvT8cJzecO6hCCsLLC0JBH3vDs9+L3RHY1+AkocKMo=",
    "pom": "sha256-3xNRAY7s8q4QI4m0IVkgmGS6fkOsWrnxkqK96rkKj7U="
   },
+  "com/google/code/findbugs#jsr305/2.0.1": {
+   "pom": "sha256-AsEsPCrhLdR1IZ/2kcgqTZ6iH0S8WUoYEpW/bUPc+7A="
+  },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
-  "com/google/code/gson#gson-parent/2.13.2": {
-   "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
+  "com/google/code/gson#gson-parent/2.14.0": {
+   "pom": "sha256-grD2aUxXWKuLsH4FYwII1Q9YnUteBP0KBG1Zzfe6PR0="
   },
-  "com/google/code/gson#gson/2.13.2": {
-   "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
-   "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
+  "com/google/code/gson#gson/2.14.0": {
+   "jar": "sha256-LL0Rm/GWHCh4gxCWPcgLpl9Yze7B3ROci9sSQPqiw28=",
+   "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
   },
-  "com/google/errorprone#error_prone_annotations/2.41.0": {
-   "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
-   "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
+  "com/google/errorprone#error_prone_annotations/2.48.0": {
+   "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
+   "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
   },
   "com/google/errorprone#error_prone_annotations/2.7.1": {
    "jar": "sha256-zVJXwIokbPhiiBeuccuCK+GS75H2iByko/z/Tx3hz/M=",
    "pom": "sha256-Mahy4RScXzqLwF+03kVeXqYI7PrRryIst2N8psdi7iU="
   },
-  "com/google/errorprone#error_prone_parent/2.41.0": {
-   "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
+  "com/google/errorprone#error_prone_parent/2.48.0": {
+   "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
   },
   "com/google/errorprone#error_prone_parent/2.7.1": {
    "pom": "sha256-Cm4kLigQToCTQFrjeWlmCkOLccTBtz/E/3FtuJ2ojeY="
@@ -486,22 +449,30 @@
    "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
    "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
   },
+  "com/google/guava#failureaccess/1.0.3": {
+   "jar": "sha256-y/w5BrGbj1XdfP1t/gqkUy6DQlDX8IC9jSEaPiRrWcs=",
+   "pom": "sha256-xUvv839tQtQ+FHItVKUiya1R75f8W3knfmKj6/iC87s="
+  },
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
   },
   "com/google/guava#guava-parent/31.0.1-jre": {
    "pom": "sha256-s7a2qnCZwRgXrO6FsyL9kffuMq6mn+CD7jbIc17AZ4g="
   },
-  "com/google/guava#guava-parent/31.1-jre": {
-   "pom": "sha256-RDliZ4O0StJe8F/wdiHdS7eWzE608pZqSkYf6kEw4Pw="
+  "com/google/guava#guava-parent/33.4.0-android": {
+   "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
+  },
+  "com/google/guava#guava-parent/33.6.0-jre": {
+   "pom": "sha256-N0vTH2Gxz2Er7pqy5NcLvfd92FpJtDH4CdT73JAfLdQ="
   },
   "com/google/guava#guava/31.0.1-jre": {
    "jar": "sha256-1b6U1l6HvSGfsxk60VF7qlWjuI/JHSHPc1gmq1rwh7k=",
    "pom": "sha256-K+VmkgwhxgxcyvKCeGfK/3ZmRuIRO3/MPunCSkCy85Y="
   },
-  "com/google/guava#guava/31.1-jre": {
-   "jar": "sha256-pC7cnKt5Ljn+ObuU8/ymVe0Vf/h6iveOHWulsHxKAKs=",
-   "pom": "sha256-kZPQe/T2YBCNc1jliyfSG0TjToDWc06Y4hkWN28nDeI="
+  "com/google/guava#guava/33.6.0-jre": {
+   "jar": "sha256-3Fc+H8pP1UVPSl/T19ot8DACh2pBdbr8FKlZgN13E7M=",
+   "module": "sha256-K69zzoOa5I5LngCD4law5Y/Dv4/Hj8P755e7yJARIW4=",
+   "pom": "sha256-tFt4lEKABUMRxT2pJwgJ+0Dcq8QIzmbOVXMAmbT1fTI="
   },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
@@ -511,6 +482,24 @@
    "jar": "sha256-Ia8wySJnvWEiwOC00gzMtmQaN+r5VsZUDsRx1YTmSns=",
    "pom": "sha256-X6yoJLoRW+5FhzAzff2y/OpGui/XdNQwTtvzD6aj8FU="
   },
+  "com/google/j2objc#j2objc-annotations/3.1": {
+   "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
+   "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
+  },
+  "com/google/protobuf#protobuf-bom/4.35.1": {
+   "pom": "sha256-CO7Fa9FhG0DEcfS2FG0KZ7wVSzW1XgAU6HKg0rdDc9U="
+  },
+  "com/google/protobuf#protobuf-java-util/4.35.1": {
+   "jar": "sha256-7XWq9lGiQ6lDrnNBOs+Wy0sC/a4UoRrgXI5mpEieI/M=",
+   "pom": "sha256-Mm6G8HqRZgVtC7MQUsmKc0XrIezHbN0rRdUzcttg3gU="
+  },
+  "com/google/protobuf#protobuf-java/4.35.1": {
+   "jar": "sha256-pDRboqoAmRL/b5BGf+otEEYFJWtyxQhA118TJWY4pHI=",
+   "pom": "sha256-W/G5f/P5p1TjRhmziOM8JGJBmFSPv7Yu2Asypb9m62c="
+  },
+  "com/google/protobuf#protobuf-parent/4.35.1": {
+   "pom": "sha256-u72BnBMG4ie3ZvTwIx9tXZGGcxVOfWzu0Gu7rKQVwVs="
+  },
   "com/googlecode/concurrent-trees#concurrent-trees/2.6.1": {
    "jar": "sha256-BONySYTipcv1VgbPo3KlvT08XSohUzpwBOPN5Tl2H6U=",
    "pom": "sha256-Q8K5sULnBV0fKlgn8QlEkl0idH2XVrMlDAeqtHU4qXE="
@@ -523,20 +512,29 @@
    "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
    "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
   },
-  "com/googlecode/libphonenumber#libphonenumber-parent/8.11.1": {
-   "pom": "sha256-X12sUXT4TGCi6Z56g8eCb3NJgfvCDqHUN/em/Piq2hY="
+  "com/googlecode/libphonenumber#libphonenumber-parent/9.0.32": {
+   "pom": "sha256-tzqucIIgPIieferVyDh0ksGtknssAXexbXhsRyVSkGs="
+  },
+  "com/googlecode/libphonenumber#libphonenumber/9.0.32": {
+   "jar": "sha256-ACDGKmAVCaZ4h+gPyLNUvk4DxC1S30VzbzIWeAuZMco=",
+   "pom": "sha256-rSE7SiFr1saU++U+fRmtkruOta1S4kiv0JiXC99qqyg="
   },
-  "com/googlecode/libphonenumber#libphonenumber/8.11.1": {
-   "jar": "sha256-9DDJI5TCBT8WhxWFPaltmZlulONOWikbl8XIalrWKpg=",
-   "pom": "sha256-irUVuq10qC2rsC6+nm8XLUj0r+0KyAxn7aKIRqbN7dA="
+  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.4.3": {
+   "pom": "sha256-YDfZgtLWI9EoaElTvpdUdV+0lh8u+DS5tby0Msu1AA0="
   },
-  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.3.1": {
-   "pom": "sha256-UTTWOg2SWbKU+BUhoZoEAhUkhUVGiq7E9MBGfIKVx1o="
+  "com/gradleup/shadow#shadow-gradle-plugin/9.4.3": {
+   "jar": "sha256-oOJOFqHPG/8p5f/BYLnmdSIhO0BUsBYpftTq4DPqdN8=",
+   "module": "sha256-oQhJYEyRadM19Hjt0M89yF1nK8yQzJmF1zIOpX3GJiU=",
+   "pom": "sha256-rF82rPW6MbnH+X9v41/RfMjgF0aiFhrjqfpc2W6kfzo="
   },
-  "com/gradleup/shadow#shadow-gradle-plugin/9.3.1": {
-   "jar": "sha256-lGB42YbsVs6P+NAWN9kPcJ8zPVg6tSCq3Y5EnTcE2Gc=",
-   "module": "sha256-IuNwRjPPGSGbTVGUqNKJDPfPTbctRA5g6BIlcS+na2w=",
-   "pom": "sha256-nLrNpEyjh3wt54LMo5iIGUYCimh4H/kOypnamAgO/JE="
+  "com/graphql-java#graphql-java/26.0": {
+   "jar": "sha256-xewYsT4b0UMAzKZTWJRiHk7cMb2mPZtHN3AI3T6ewF4=",
+   "pom": "sha256-tWhun7wDv1RjYeWKGQ99hAk9RrLPoUNCp7H4ypFXgvU="
+  },
+  "com/graphql-java#java-dataloader/6.0.0": {
+   "jar": "sha256-HJ7wWDCDgTEsNQ+UPRhcnkUbDu4KyrdLe4D8T1ZiVQE=",
+   "module": "sha256-YGDIiXrXA1T6MqKIj0VwUS9M7uZb5UsmeeihomN+6Vg=",
+   "pom": "sha256-QXlAu2v6YwswmV+SyCAkQ7mP+hdWTFLIR43OMlKIAjs="
   },
   "com/hierynomus#asn-one/0.6.0": {
    "jar": "sha256-5PcP2ShJtSJABIuOus4MmhfTu3uciCs8d3jOw0WElfU=",
@@ -548,38 +546,40 @@
    "module": "sha256-c8KVG3RMaiLnrjN0TeB7YUuKRe8GhXrFyf8SvICa/h4=",
    "pom": "sha256-c71nWzNCNjkZXXI7h9tIGuSlKSw+izWqT+wipKiUvi4="
   },
-  "com/jayway/jsonpath#json-path/2.7.0": {
-   "jar": "sha256-3oLw5GAu6gGH3zZ3mujPwWU7bZIBJWdK9NNl0LyllQg=",
-   "pom": "sha256-F5akBRkEB7LqzgQlhmlKmy/w2XuCAJ016VyeIVDN0Mc="
+  "com/jayway/jsonpath#json-path/3.0.0": {
+   "jar": "sha256-5OSUQHAWdKznWvRKmIQNnhP1OzSqsoBEZwdmExhAXcg=",
+   "module": "sha256-O3uXnwGDjItPvZxn55kjhN08NUme1HINJNrwNPJDIuk=",
+   "pom": "sha256-ugBrKsZKs9zeimHZsKTx4TcdT4WlS3FazPmwrTYPxrw="
   },
   "com/jcraft#jzlib/1.1.3": {
    "jar": "sha256-ibE2D0Bzgb9h/eQRAZ2MvQCeuxDP9xXzZpAXoDECdWA=",
    "pom": "sha256-7bZyUWCFVq2VhNAORrXvOOzxJG1XHA+A8k9QsoWp9oI="
   },
-  "com/lmax#disruptor/3.4.4": {
-   "jar": "sha256-FSTtMfE7yr7hthRuZ74wxjF8uU/NDHwvfHofPoIIfFE=",
-   "pom": "sha256-34QNrLNYveyOnBZAlyHksOsFJGF9QkJt9yg3b8WHQi8="
+  "com/lmax#disruptor/4.0.0": {
+   "jar": "sha256-wrqAhBVBJyvIFbytq5ENLXFqpWPsoVdiRQq0yIlEBQU=",
+   "module": "sha256-/ccJZrzS41x5Tc4sF7mZwuZpUOFYUx6Z3BUfsOvCllM=",
+   "pom": "sha256-oX8TWPGK17qq5NszR8IAtPOu3Q2cd25yrPYplNTH+9E="
   },
-  "com/networknt#json-schema-validator/1.0.76": {
-   "jar": "sha256-CbdNrjzp+L4eeUm979MWQt3aWD4us1ZDnSn5QRMB6uA=",
-   "pom": "sha256-+gTgetjg62RK7LCU6USfD7GSxne3ywqurvL1ndq6UHc="
+  "com/networknt#json-schema-validator/3.0.4": {
+   "jar": "sha256-/2wk9cuIsBkQnuak54k45xPw/f6FWKxlvJgDQ8BfhgU=",
+   "pom": "sha256-eYRY2jFNm9LGfx1Dks4qQGT6CmhGLWUYetg73DOl0sI="
   },
-  "com/nimbusds#nimbus-jose-jwt/9.28": {
-   "jar": "sha256-7bukLZl+N6zws2zk1anErIjv2ILOVwfzXnUZaul2LkU=",
-   "pom": "sha256-5rSewLgGmFClCxkWO1b8eoiyU6D2R7Su5uH7mAGnsnU="
+  "com/nimbusds#nimbus-jose-jwt/10.9.1": {
+   "jar": "sha256-MxUuqD7FDSJwb9rzsHrLzXFvmmjtyr3XxNAoQ8vc3PY=",
+   "pom": "sha256-1ym21dnvy2v1TnepUTxU3rLxotnpqrX/Pd/7wcv3Fqo="
   },
   "com/opencastsoftware#prettier4j/0.3.0": {
    "jar": "sha256-kcRe7xf1zAF9i34MS17RaXvPsE7diA1GPBI1ifiUZKU=",
    "module": "sha256-jZnl1eYVYFTaC+5bnASCqTpqn8zYNmkG87z3/Do4C4c=",
    "pom": "sha256-AJn0HeKWFX1HHUiEwacTWHV4zYVYqwWqQrevp1LMhNc="
   },
-  "com/samskivert#jmustache/1.15": {
-   "jar": "sha256-GuuWudwXvClUC4wzQujpHul01cYEFl7NRp3XawQcJQw=",
-   "pom": "sha256-Z77EYiZJjJBFuqct8cnH9mG4XOObYni2TWign0Xry1k="
+  "com/samskivert#jmustache/1.16": {
+   "jar": "sha256-PUuYSr1mkI8Fs4yciSMlzUeF0B/zOSJWn/m5DJ6/xHU=",
+   "pom": "sha256-jfAjEZyty27FeAq8jmH4c8VyBl2Z07pkbiUMRpPnc1Q="
   },
-  "com/squareup/okhttp3#okhttp-bom/4.12.0": {
-   "module": "sha256-fg4vNHsbY22SsEMZnlFAPhXwn7SsRujBY1UaWCt7Brw=",
-   "pom": "sha256-eAg47mfyoe5YCIfeinSOWyWfnoFULhxCRNUEJlmSLhQ="
+  "com/squareup/okhttp3#okhttp-bom/5.4.0": {
+   "module": "sha256-niE6klNvCC0Oj9BuiItAoe8Rbkii4GN/VG4feLyAd5A=",
+   "pom": "sha256-Z1G4rzydTUXJbImLtgqncyg8g1YskjnjA0a5gWy3xBA="
   },
   "com/squareup/okhttp3#okhttp/4.12.0": {
    "jar": "sha256-sQUAgbFLt6On5VpNPvAbXc+rxFO0VzpPwBl2cZHV9OA=",
@@ -595,85 +595,46 @@
    "module": "sha256-akesUDZOZZhFlAH7hvm2z832N7mzowRbHMM8v0xAghg=",
    "pom": "sha256-rrO3CiTBA+0MVFQfNfXFEdJ85gyuN2pZbX1lNpf4zJU="
   },
-  "com/sun/activation#all/2.0.1": {
-   "pom": "sha256-ZI1dYrYVP0LxkM7S1ucMHmRCVQyc/rZvvuCWHGYWssw="
-  },
-  "com/sun/activation#jakarta.activation/2.0.1": {
-   "jar": "sha256-ueJLfdbgdJVWLqllMb4xMMltuk144d/Yitu96/QzKHE=",
-   "pom": "sha256-igaFktsI5oUyBP8LYlowFDjjw26l8a5lur/tIIUCeBo="
-  },
-  "com/sun/mail#all/1.6.2": {
-   "pom": "sha256-S36Dqpt31l4AfpfLUPm4nNt1T6rxZBHl/ZTR49q3brM="
-  },
-  "com/sun/mail#mailapi/1.6.2": {
-   "jar": "sha256-03wPiO+llzzLQQD0zEmu41EM0BqyUBLR8IWxt5iuLrs=",
-   "pom": "sha256-PPiVwnXN1NlmmFtwGYwVAaTl/UqfbYGDiGJKm24oCMA="
-  },
-  "com/sun/xml/bind#jaxb-bom-ext/4.0.1": {
-   "pom": "sha256-q7S3Gd3TFWhM1/W/iebXU2XC4I8wCVmsbF9SyjioLxk="
-  },
-  "com/sun/xml/bind#jaxb-core/4.0.1": {
-   "jar": "sha256-EIaQnLEwQzA52OKGW/Mxr2KNmSvO8QqV9y3BIasCB3U=",
-   "pom": "sha256-GmaseJTWVDkAz/EMuxD0hZ68DoQHbYPpP1ybc8wx3lY="
-  },
-  "com/sun/xml/bind#jaxb-impl/4.0.1": {
-   "jar": "sha256-2XplOnj4z5pt6azznU7ZHaOQe/7XSOhzCmLDD58+ycE=",
-   "pom": "sha256-rywz0zS9LjOZLR+fQqSItix5SdweJqpEJ5kMUn4vbZ0="
-  },
-  "com/sun/xml/bind/mvn#jaxb-bundles/4.0.1": {
-   "pom": "sha256-sBFLQhIwN6zURDEpu2pdhvCVtdzSLt7wGrGpNvxRcIk="
-  },
-  "com/sun/xml/bind/mvn#jaxb-parent/4.0.1": {
-   "pom": "sha256-URxR71bIkbZ15LYenyNqUDCVLBBy/5RgQBgXoQRT+K4="
-  },
-  "commons-beanutils#commons-beanutils/1.9.4": {
-   "jar": "sha256-fZOMgXiQKARcCMBl6UvnX8KAUnYg1b1itRnVg4UyNoo=",
-   "pom": "sha256-w1zKe2HUZ42VeMvAuQG4cXtTmr+SVEQdp4uP5g3gZNA="
+  "com/sun/xml/bind#jaxb-core/4.0.9": {
+   "jar": "sha256-IJ65RFLYlkQ4DjmOSsEml0cY7rOqlO0XhmVIN+vNMJc=",
+   "pom": "sha256-UgsHeBAv0qlbb8sLadX9Da1yRCxK7iP4kZiq0BrRXKU="
   },
-  "commons-codec#commons-codec/1.15": {
-   "jar": "sha256-s+n21jp5AQm/DQVmEfvtHPaQVYJt7+uYlKcTadJG7WM=",
-   "pom": "sha256-yG7hmKNaNxVIeGD0Gcv2Qufk2ehxR3eUfb5qTjogq1g="
+  "com/sun/xml/bind#jaxb-impl/4.0.9": {
+   "jar": "sha256-bsQ2Gt4LfgJn7k0e9JWSi/ciVwryWQThYYyZSbZ/3YY=",
+   "pom": "sha256-t/bEHg4fOWB0/JJc5fExjcDj7LuMtX72u6+dsOlU8Yk="
   },
-  "commons-codec#commons-codec/1.19.0": {
-   "jar": "sha256-XDiB5PVWhV6cUykn7gyd/elMxmdg1YBcAxpZiHBwr18=",
-   "pom": "sha256-4PMmn6I94MgxMMVln1+VFMxUIsC830Xy6uAEp4ufyjQ="
+  "commons-beanutils#commons-beanutils/1.11.0": {
+   "jar": "sha256-nkS6aOyaPyEob6Kou7ADtzXA9pEBu0MUS3n0+KqnRwk=",
+   "pom": "sha256-z/nqsddRJkvXdbbj6+0WUHlMrJzYvhxBa0jjpcYTnZM="
   },
-  "commons-codec#commons-codec/1.20.0": {
-   "jar": "sha256-avZllfn2p7tYzmZRjWiI1AtUfDZtImLwZnbu4ZUo/2Y=",
-   "pom": "sha256-r/ZFxYzUGsUYTZds6O443laU2Zq4dk1u5/FPcOrV+Ys="
-  },
-  "commons-codec#commons-codec/1.21.0": {
-   "jar": "sha256-TahRy2q/uYv+nrd8Xl/Ef1QU+ii5TiG3/ZpkZwXcFn8=",
-   "pom": "sha256-sjBBa6b1v534/Lbn9KbCa4+w/oXONx0T1YRu03aDCbc="
+  "commons-codec#commons-codec/1.22.0": {
+   "jar": "sha256-0WT+efJiwy2bGKC1stMX0cJ2U9Xpj9K5mMJL+QHHLOQ=",
+   "pom": "sha256-2aVl2Xj6pp0rEZX7HsJ+YPKef+sJr7ha2sePKABo+P4="
   },
   "commons-collections#commons-collections/3.2.2": {
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
    "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
   },
-  "commons-io#commons-io/2.11.0": {
-   "jar": "sha256-lhsvbYfbrMXVSr9Fq3puJJX4m3VZiWLYxyPOqbwhCQg=",
-   "pom": "sha256-LgFv1+MkS18sIKytg02TqkeQSG7h5FZGQTYaPoMe71k="
-  },
-  "commons-io#commons-io/2.20.0": {
-   "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
-   "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
-  },
-  "commons-io#commons-io/2.21.0": {
-   "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
-   "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
+  "commons-io#commons-io/2.22.0": {
+   "jar": "sha256-K5p7H3JvuGIW29LIMh6r4CIdvVsb6BwY4ctTgRsQR1g=",
+   "pom": "sha256-ZCXOwOp2ADXvp3J33oX4n6bb7RR6s92VuNLLxVNArM8="
   },
   "commons-logging#commons-logging/1.2": {
    "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
    "pom": "sha256-yRq1qlcNhvb9B8wVjsa8LFAIBAKXLukXn+JBAHOfuyA="
   },
-  "commons-net#commons-net/3.12.0": {
-   "jar": "sha256-j2pUHEesFpdhwQBOAKgqtNPrsXRlU91D1GJfINooj68=",
-   "pom": "sha256-6Lbc3P9e766sV5fEjqAM3L06Kftba7KgFzBcWwNC0f4="
+  "commons-logging#commons-logging/1.3.5": {
+   "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
+   "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
   },
-  "dev/equo/ide#solstice/1.8.1": {
-   "jar": "sha256-bluizOgTvh1xzNwuzz5JJxsU5pG/u7GhFM86MOdzsQ0=",
-   "module": "sha256-pnYDnqavCPJXtG4Hwr8VcaRqTUtbnMuGw/yY0H+v6hs=",
-   "pom": "sha256-arSo7K4qu9NrkZ0Lm5+yTBdxSPE+U2TJegxu4Ro/xCY="
+  "commons-net#commons-net/3.13.0": {
+   "jar": "sha256-nohESvrclGfwvz0yj5O5U42jWpvgXN7kMHZuZP3b1sU=",
+   "pom": "sha256-r9tHmBx5exhpltH5gHQ4jSBokBy+xNbCIdfaeQX5YwE="
+  },
+  "dev/equo/ide#solstice/1.8.2": {
+   "jar": "sha256-nslXwJZgBSDcmfN6EEp/TJkNQMLdN17pYOt8bNUMEvM=",
+   "module": "sha256-SrIVTJ83agthp6/i0djQJ+pvOQ08hyzkcKbZgqR+Wv4=",
+   "pom": "sha256-70jsrBwclJAdj/ML8J16CClTQCNnLdXiVyek6Vh+oFM="
   },
   "dev/failsafe#failsafe-parent/3.3.2": {
    "pom": "sha256-52onlGrLqFePJthfAjPMDzlGiw58KYXcbXxs4BBVLYQ="
@@ -682,24 +643,28 @@
    "jar": "sha256-LF3Ieabax+o6eynXleJ71JuOeQiwXC8+VgU8GdeYUPU=",
    "pom": "sha256-elPaR8MAdPlyXIyfzWg8a/gTZ9QnO9+653PzPDR8aCs="
   },
-  "io/github/classgraph#classgraph/4.8.154": {
-   "jar": "sha256-8LBLXXexjtow8h+NHDXNbiuMsv8PmsRuc71yekdW39E=",
-   "pom": "sha256-Irh7X4jt0O1kE2d4w9XluyqenqONrkg8+pOoAn3Qgd0="
+  "info/picocli#picocli/4.7.7": {
+   "jar": "sha256-+G4w//0Q0rE7jKqNSyN6fuYfL/zPWxlB3nGLdl0jW/g=",
+   "pom": "sha256-GxjTYxNN9mYx0rn3R1Bo1zQiW6OJzfkIKhvYvakNV9M="
+  },
+  "io/github/classgraph#classgraph/4.8.184": {
+   "jar": "sha256-blZOKc7JWjkiaKYJ8JBx1WGZOD2QascOkXU6eZjRo+g=",
+   "pom": "sha256-N7I1NJqAx1rokS+gCO3unouINL52mortCLp0xbCvgeA="
   },
-  "io/github/openfeign#feign-core/13.6": {
-   "jar": "sha256-a5ExfdLx4LEl5xhTvZ29dLZ2gWGdMEN/+BlBd731Ha4=",
-   "pom": "sha256-1uf9yKPCu0DoGIsfc0zf3yYS8deOlb2OZMfHb5jTVRM="
+  "io/github/openfeign#feign-core/13.13": {
+   "jar": "sha256-DxSkTZozwcS3JdTzouR6GA2znsouXYYPjbpIGQr4Jp4=",
+   "pom": "sha256-f4vL9ElwnX28nhRjq8wdScrKLgWqZmSieU+WZcMB7M8="
   },
-  "io/github/openfeign#feign-httpclient/13.6": {
-   "jar": "sha256-WoRZZLfm/uE11i0baM4we9gmuSvgCFyB+RklxfhNhno=",
-   "pom": "sha256-Se4SislVzUMEj0qRF4j7lkAGYEDD6pI/sjdB1j4mP+E="
+  "io/github/openfeign#feign-httpclient/13.13": {
+   "jar": "sha256-BNy2e2948vPUk+4GdHOgnn7tKzC0/OcVeaM9RADG6Qk=",
+   "pom": "sha256-TSgoycV1eQDh3T+haMBjuMuMNPCGj9b50GsOfkKRUjI="
   },
-  "io/github/openfeign#feign-jackson/13.6": {
-   "jar": "sha256-KpfbJvmD8yqyJ5hanpTSjqEg7ECldws2PRn7D+YMKKg=",
-   "pom": "sha256-Bj16hDR8oBcEV+NgRB6h6hRtaKKnVdWNDhRV1i5Z+zg="
+  "io/github/openfeign#feign-jackson/13.13": {
+   "jar": "sha256-MZIC6eK5Nln8nHun7FG7xuWq+0RZWFgyWk5YTwK5QOU=",
+   "pom": "sha256-W6RFBi7hkc6AXPnJqb8fNlWt9nwuRGuuHq74z5ni26o="
   },
-  "io/github/openfeign#parent/13.6": {
-   "pom": "sha256-FMdh8Vri8lwSiEc2ZBx0tNjk/4wlEN5g1RgpKxPK4Bg="
+  "io/github/openfeign#feign-parent/13.13": {
+   "pom": "sha256-5q7haC8e3/7hEcZYFQK4TwbX2yRTvUC0DiU8a6HezJc="
   },
   "io/github/openfeign/form#feign-form/3.8.0": {
    "jar": "sha256-sh03Mhs5CZXJC127T/DDPwnRzHdoIHzA2pEK0gv1iWE=",
@@ -708,160 +673,313 @@
   "io/github/openfeign/form#parent/3.8.0": {
    "pom": "sha256-ZKg9FHuJxYsWwdCuce7WDT+G9UUXNMVhw/wouG4Fzc8="
   },
-  "io/netty#netty-bom/4.1.108.Final": {
-   "pom": "sha256-td6R8Ml3wFv7QtkZtQvV6WPxfWxDRu1qM9Xdod3fEHQ="
+  "io/netty#netty-bom/4.2.0.Final": {
+   "pom": "sha256-+q0GIXkS4qfLmTtFIAp5y9JRyXsEMzuLm5njcK8Vfbk="
+  },
+  "io/netty#netty-buffer/4.2.15.Final": {
+   "jar": "sha256-E2H9nJuoW5gxz1ShsuRd3DzjSnaJMXJsCZ0/XvDv5KM=",
+   "pom": "sha256-65fBAZy/5xAdObyuO9p4EgYJLijqCaZ9hDk1RHMry98="
+  },
+  "io/netty#netty-codec-base/4.2.15.Final": {
+   "jar": "sha256-LG051ycGKLjPwxZvvXqT1ZWVjlnEYbwy3bODyMkb+BE=",
+   "pom": "sha256-Yo9jcdvZkUKSeNM/py8joObWy4+0mp9gi96pLeox8r8="
+  },
+  "io/netty#netty-codec-classes-quic/4.2.15.Final": {
+   "jar": "sha256-7B1dqQbqATl0HNjFcJB8OZ31mV5IorB/4xVScuC+IaY=",
+   "pom": "sha256-MHjw1yca8wNUZQr9McvX1s6w+8jKUAlWM3G5OxQVtz0="
+  },
+  "io/netty#netty-codec-compression/4.2.15.Final": {
+   "jar": "sha256-StqlzdTS6bULI+TD7/Quc95utAhIcYs6qEzVtFTabOg=",
+   "pom": "sha256-Wmcscj2X0KkT+k+S+5LzPVa3/k4/+fAT38vV+mnOcC4="
+  },
+  "io/netty#netty-codec-dns/4.2.15.Final": {
+   "jar": "sha256-xeLAW0+uujzzdMxq8p1vSn6WnXyiIr6VjggAx5oC7k4=",
+   "pom": "sha256-0GczlcAyODSWQ8m+W7tng3iAy+xeXHE45vppqdxq2RE="
+  },
+  "io/netty#netty-codec-http/4.2.15.Final": {
+   "jar": "sha256-dq5X6HrzezxBBxQPULkkSxRWFjpqIlUQg498WkRY7CI=",
+   "pom": "sha256-L2DNcK6TJT2XPGLgJ1FFD2dMJpDgBSvTo6SBnhApDe8="
+  },
+  "io/netty#netty-codec-http2/4.2.15.Final": {
+   "jar": "sha256-SpsFK9gVx2XZwF4nsyq70yosfD4zZMy5ks5x2homvA0=",
+   "pom": "sha256-/OSCZmOPHU6pbqH0Fr4mD6Ora0ryv3ovOrfP3V5VZUk="
+  },
+  "io/netty#netty-codec-http3/4.2.15.Final": {
+   "jar": "sha256-8vlrdVcxfBN43Y2EtNmxhl2yhcXmZbEiDqUZ6fhokp0=",
+   "pom": "sha256-6NFDHsCI9gJtj6A60MDsascBbC2SdwktCheeUUBPXFM="
+  },
+  "io/netty#netty-codec-marshalling/4.2.15.Final": {
+   "jar": "sha256-u8ZVtSUzh/Vmsl1BhRUpUfASH7Ov7yw1LnqlK5+5ZdM=",
+   "pom": "sha256-adEoNDr92lR7EVWv2nDxq+G/YKVqjrvLOpFiqKnZuUo="
+  },
+  "io/netty#netty-codec-native-quic/4.2.15.Final": {
+   "pom": "sha256-q3K9s3OGerJU1MPWz6BB53C2EeWLk8Xgo0hV873fGoU="
+  },
+  "io/netty#netty-codec-native-quic/4.2.15.Final/linux-aarch_64": {
+   "jar": "sha256-WajlmqnTqIbNf64w+z06GOvuQPqdwIuD64i+5Yz0Z3Q="
+  },
+  "io/netty#netty-codec-native-quic/4.2.15.Final/linux-x86_64": {
+   "jar": "sha256-hQ7Vn6xmebXiBb9TGHtF268tEF7l9mlEBkXSrNiVJOw="
+  },
+  "io/netty#netty-codec-native-quic/4.2.15.Final/osx-aarch_64": {
+   "jar": "sha256-zhj/7M7yGts8rKVTQGHJIe91BmLykCj93mLWUZbWOp0="
+  },
+  "io/netty#netty-codec-native-quic/4.2.15.Final/osx-x86_64": {
+   "jar": "sha256-EJmZI78I/146dRBr2NvFteTQa15hT4wTWYHstDd8lEo="
+  },
+  "io/netty#netty-codec-native-quic/4.2.15.Final/windows-x86_64": {
+   "jar": "sha256-QK26bfYFMCv5ikpGK7ACxGl/YJWM6nz+w48Pq2Mx63o="
+  },
+  "io/netty#netty-codec-protobuf/4.2.15.Final": {
+   "jar": "sha256-7POiRpU3SzVEcA2U21aHXakMHfvh5Dx0TcwV4eiZigE=",
+   "pom": "sha256-jgC64Kk0jBh7Ei9/Ap4aDrulRD+H9irXJykFTydtjjk="
+  },
+  "io/netty#netty-codec-socks/4.2.15.Final": {
+   "jar": "sha256-QjDUNIEkHkk4KoPaL6nVmAxXAmaPxapamANGzgPTCCg=",
+   "pom": "sha256-D/H+JESYJyLD+RGScWm5oYvjaUwAm4nZIslzsKhF9+M="
+  },
+  "io/netty#netty-codec/4.2.15.Final": {
+   "jar": "sha256-FTsRoWZFlzOvefsNRmfzC/o5eSiW9omyHJOkpAkTh+o=",
+   "pom": "sha256-sLXSrAj8Ig2Mb1FncT9DRkPiLEXBjsAT7EYSzQ2cTh0="
+  },
+  "io/netty#netty-common/4.2.15.Final": {
+   "jar": "sha256-eCBqp/bRl8qpJikUCMAYiba5EMoPdAF9P8vazPlWKVk=",
+   "pom": "sha256-5tiUFFbAqD6Bq1eWqdEXrE62BVYbi6OeTbEY55k/Ro0="
+  },
+  "io/netty#netty-handler-proxy/4.2.15.Final": {
+   "jar": "sha256-oGqqqhoubrJoJOU1Zr/QILqTCpOQ1XofC79XMW41c3M=",
+   "pom": "sha256-/0kUYzjiXguLbdhw4hg9BiyGcFueHuSiQxbIH18ZGuI="
+  },
+  "io/netty#netty-handler/4.2.15.Final": {
+   "jar": "sha256-mbWeS+pyIg0q7VLfi6832XQxsGreCxNSJs33MWiXXqs=",
+   "pom": "sha256-omoi2DUluf+cHSF+YhGjWFvWiDVLpbW8dmY8n7BasZU="
+  },
+  "io/netty#netty-parent/4.2.15.Final": {
+   "pom": "sha256-4GUVjGqeWiONLlBYvbQeSqO4PJsLV9pPW8kCntRa568="
+  },
+  "io/netty#netty-resolver/4.2.15.Final": {
+   "jar": "sha256-JDGEl/KjpkWWT+1Bj0iHm6ETZcq44fjWbEf6faFe8Zo=",
+   "pom": "sha256-rcbfcXVa/IHdpi0ourEVeXVxbXcGrZZx94Y034FzOHo="
+  },
+  "io/netty#netty-tcnative-boringssl-static/2.0.77.Final": {
+   "jar": "sha256-c6InJlbhdIP2X87HjA6T7RTV9YS9pafVHqWmNtXPYO8=",
+   "pom": "sha256-d4liDA3zFl/JBeS30awTchW90+z6N8B1eGeSufsNokQ="
+  },
+  "io/netty#netty-tcnative-classes/2.0.77.Final": {
+   "jar": "sha256-1JImkwgzYAG3p+ygJwMoLD10yMO0/gjFB4z+/u2n408=",
+   "pom": "sha256-zhFqFKzdkRWdOSF4Ww3mLGKkeW+PQNGe2k4ptrnf9Dc="
+  },
+  "io/netty#netty-tcnative-parent/2.0.77.Final": {
+   "pom": "sha256-ppIc9a05f3dgUNlUMCC/wHNZMv3z8ksUHes+fcDEwLE="
+  },
+  "io/netty#netty-transport-classes-epoll/4.2.15.Final": {
+   "jar": "sha256-vlCUB/1xpLgzeFZ8YTQg21RNZZu1It97JTodvoyil/4=",
+   "pom": "sha256-w2AsL/4gFAb1LjkIYcjNwpCglQsjU82uppNqnFZWVo4="
+  },
+  "io/netty#netty-transport-native-epoll/4.2.15.Final": {
+   "pom": "sha256-nkXMVKRyv81Jtb0wbBBh9iUg9b3E5K/It+E/46y3iIA="
   },
-  "io/netty#netty-buffer/4.1.86.Final": {
-   "jar": "sha256-5C4V9HyGUmax+qbgOOv9fdrc+fSunmYX7dSIHb1Kvog=",
-   "pom": "sha256-AuVYTl+waYU7QYqRQ15Xdxp2efcf8Ex6K+UXzdOGZF0="
+  "io/netty#netty-transport-native-epoll/4.2.15.Final/linux-aarch_64": {
+   "jar": "sha256-WkAenftPk343oiIfa5HaJaAI6sHwjd1LsNntIODjJmg="
   },
-  "io/netty#netty-codec-http/4.1.86.Final": {
-   "jar": "sha256-P2zrMRLPz3twVF61ERIgzlfbVNWT8j9kw4MzuyLEC4Q=",
-   "pom": "sha256-Gk2fY66Da5YHWhrQ/QBLUOAerjgqx6BnqPGhtnn/v14="
+  "io/netty#netty-transport-native-epoll/4.2.15.Final/linux-x86_64": {
+   "jar": "sha256-VEDjj1yihY/ujXiY5lKR4FtmVzbJ6KFMgy5wdRH126Y="
   },
-  "io/netty#netty-codec-http2/4.1.86.Final": {
-   "jar": "sha256-6Ojijmq2u5ia7ZBHeJIgRfOIz7QgvB6zer9N+IAdsWc=",
-   "pom": "sha256-E79xRBBCtPvWvrk+VMLnVy11UUJy6JCerJxYxFM4RNE="
+  "io/netty#netty-transport-native-unix-common/4.2.15.Final": {
+   "jar": "sha256-ueqfxa1eugTpmv3/dbLrl7Xd+yrXcuLy712PJ388vXY=",
+   "pom": "sha256-PHTmq7oFksjigPJiOU192YMbOsxHf5gXpYbWxCCpryU="
   },
-  "io/netty#netty-codec-socks/4.1.86.Final": {
-   "jar": "sha256-g4ovRmeOhKu37XZiR9A4y4Xfr8SA/4wsXkLZHZnF/00=",
-   "pom": "sha256-qmEWU5aTLf+2bzyVEX8jx+jGUjx9G6uBH9k0SVhJij8="
+  "io/netty#netty-transport/4.2.15.Final": {
+   "jar": "sha256-n7Zx6WZRBmzxoo2tPxOCx8md9bgybUohTZo3WzEfjcE=",
+   "pom": "sha256-Ta4gEvr/cYZwdwOzlST6fCAu9Br65bk4Sgk3zDwEFLo="
   },
-  "io/netty#netty-codec/4.1.86.Final": {
-   "jar": "sha256-BFaEC1yFHa1sq4gc0amtXZFttl2BBIFF3x2abQMyW+o=",
-   "pom": "sha256-6PLkDv2+igJXYhulUNlS53RK1wlXf+ITQXsvya8zJUI="
+  "io/opentelemetry#opentelemetry-api/1.63.0": {
+   "jar": "sha256-Bzd9bz+yzPuLi3EykL9IdZ+SGNTnJGfzzO5ViVkm7ks=",
+   "module": "sha256-2Q6XOTY6cY5X1afoK6hvKOlg3V8x3pPz/yqN7fyo728=",
+   "pom": "sha256-h/FGhfFqWPWDzp2bdHDacL+qmkl5Nsy2lHZVwEOUbmo="
   },
-  "io/netty#netty-common/4.1.86.Final": {
-   "jar": "sha256-o1o/FufNRcXYUpqj53AtTvOzYhPqMy21l0TqNI/Crpk=",
-   "pom": "sha256-PhYyrWMX3D24rTt3V9I/l3lXHXKNvGrUAyoZqItQ64k="
+  "io/opentelemetry#opentelemetry-bom-alpha/1.62.0-alpha": {
+   "module": "sha256-Ctvdj3xQJMDsVFs1xdcG2fwMZWceK/rXhhZC1yyAf/4=",
+   "pom": "sha256-WH3ThCqgAENzk8ePBrQxKidJW0b2SWFQZDnuVeowlds="
   },
-  "io/netty#netty-handler-proxy/4.1.86.Final": {
-   "jar": "sha256-uBL+fXLIT7yE5TtPJnZNgvdrBqZfMx8PvZVDqnPhj5E=",
-   "pom": "sha256-6KOsTrx3EaCm5UZS2DK1uUiCdlFtPpGyaGKGxxEwafc="
+  "io/opentelemetry#opentelemetry-bom/1.49.0": {
+   "module": "sha256-7YtwXA8nXz623UslqH6t+Wa7cEWeDbC6bVTU2Odqr5E=",
+   "pom": "sha256-RPy6c5ErlQ0+yIEp444DwYG5dfW17nPXureGaks3bFA="
   },
-  "io/netty#netty-handler/4.1.86.Final": {
-   "jar": "sha256-5ptCKSkpsnjcUi4lF33ffFQCVIS1WHn4InNJrfvhwE0=",
-   "pom": "sha256-MtNruk2l9kv9vau0PHGVXnzQ6dZ5BTHU0/6XiCp+YKs="
+  "io/opentelemetry#opentelemetry-bom/1.62.0": {
+   "module": "sha256-WZ+fFjLlgDOk3KJTVbez+FS8xcYBpLjtroitJZ+FrWk=",
+   "pom": "sha256-2FT3moa+aCGEzx1/ch+nRIPccjSoQ0FyzPhDA2o0T5g="
   },
-  "io/netty#netty-parent/4.1.86.Final": {
-   "pom": "sha256-HZIrfai+sQMcrCpfr89xnOZyyyy2nuzJw4PzCswWUBM="
+  "io/opentelemetry#opentelemetry-common/1.63.0": {
+   "jar": "sha256-bgq0+oayWBhIMozCXAAYjWsIJvA5BVrshTUuvPZLBd8=",
+   "module": "sha256-dncrCur9uc45KlrxHKIh7YPpjmZSRnTSry+6Vb1eXjs=",
+   "pom": "sha256-Hld689hiXpJnga1QcR/E9KLOBEpb39AynJLITKDpZb0="
   },
-  "io/netty#netty-resolver/4.1.86.Final": {
-   "jar": "sha256-diihMJ1/JEPcQdiSOn8mnimBuWFvgKmZ63JkrmvL/bo=",
-   "pom": "sha256-q/IkL64IwCALGC91P6pvP0g+wdpt2waO5xfwTOBCB/k="
+  "io/opentelemetry#opentelemetry-context/1.63.0": {
+   "jar": "sha256-+W0T0dtL8JDus20MTiEeBIoe9IpZ2DNWmzOq5LR2Cnc=",
+   "module": "sha256-80QrXj7sQCCIUwfP63yME8hibZXWxO2ySb5YO7NAzW0=",
+   "pom": "sha256-SYxXGnjCe6S9eE118Tl/MxrdvuHtR3D9DGEcj4cXauQ="
   },
-  "io/netty#netty-tcnative-boringssl-static/2.0.56.Final": {
-   "jar": "sha256-eS2vMLQmGm6uvmUsFxqq4Qr/GBoomT7GWUJtiefzafg=",
-   "pom": "sha256-jiXf4zBSV9HHQ1tgk6oqvu8yXN3rAjgxYaRqHF+QcOc="
+  "io/opentelemetry#opentelemetry-exporter-common/1.63.0": {
+   "jar": "sha256-8oh0YFWpEY0kpmLNdSbNXrSV/zfl5OVHmKdRtLvlbiA=",
+   "module": "sha256-2eL/Kuw9QVypRERgzBpQ4rknQuPRQ2PxeAlmUeBor7s=",
+   "pom": "sha256-goSXfpSRoKe70JLqByPU1a7qhpQ9lUnabqyIvtBzznA="
   },
-  "io/netty#netty-tcnative-classes/2.0.56.Final": {
-   "jar": "sha256-7t6Afw3V6xrXTqGuEJRDBjHaY/zeANTcIOsM0Ei7CsM=",
-   "pom": "sha256-XvARmSCV3II/sBw7MUKMSmypKnvem7jyetY4DqolYjY="
+  "io/opentelemetry#opentelemetry-exporter-otlp-common/1.63.0": {
+   "jar": "sha256-mH+4QeqcSxNpn8XBr8hCxeg7OOGCIoIc355kScTNVIM=",
+   "module": "sha256-JvLAx5R9dba03L5U/Mg4S1W/GxAawJgY86x7biXPZsE=",
+   "pom": "sha256-icuZt6FKZTkNDx19n38FgpSz2ph8MaJLh0gh8I5RW20="
   },
-  "io/netty#netty-tcnative-parent/2.0.56.Final": {
-   "pom": "sha256-PuDTYrA0q7bTmnEE8G7g0fruIz9MrTVQwwuFKFeaPWE="
+  "io/opentelemetry#opentelemetry-exporter-otlp/1.63.0": {
+   "jar": "sha256-SHflYPDKA2dc+5ntVFfA0YdelTOB4CnxmCgKyoodD0c=",
+   "module": "sha256-nifMnK1THaSEVDFGe2RUvPpzFDisVfMWrpVhsF8iL0c=",
+   "pom": "sha256-/Voim9MP6Cjr0CeZQbTl68znCNSSeKJDFAeoRfgIJTw="
+  },
+  "io/opentelemetry#opentelemetry-exporter-sender-jdk/1.63.0": {
+   "jar": "sha256-sB+w+YDNM5gQT6whOm/GRtLOio+LS05JpsqgRRTKSJU=",
+   "module": "sha256-/y3MLFnC9L8Ys1A39YH4loHuyAuBh8tBWPk+FPtmBTg=",
+   "pom": "sha256-uYGt1YAg9sW1QvUcaUh9zHS2fgE17XHk83dB1kvrPkY="
   },
-  "io/netty#netty-transport-native-unix-common/4.1.86.Final": {
-   "jar": "sha256-7CbQOgZWV5HVfpl/eTZ37k0/xHspC3lRiYwuzQIy8RU=",
-   "pom": "sha256-HLTiJ560F+3OKE9xvflhQYMmTyLwUNxTcm9W3w9SC5U="
+  "io/opentelemetry#opentelemetry-sdk-common/1.63.0": {
+   "jar": "sha256-dezJN7athO/YOPRF7n+BDxI8VNjFfsu+yRlvAJ/hjNY=",
+   "module": "sha256-0xQgVHOVHI+tuhEbihduEPQxmEYojuDGwTBtwllY+wo=",
+   "pom": "sha256-aeJ8+qsG8HUj7l82HjoJjIu8MnkCbLfUskweOIAIpcQ="
   },
-  "io/netty#netty-transport/4.1.86.Final": {
-   "jar": "sha256-9nJtzVTkkitGs7T0RntEOnCjDrCKYmIMj+UC2MuALJ8=",
-   "pom": "sha256-hc9ax3wb90xRqFFVexdXE560zS0KW2HK4oSfRvy1ldo="
+  "io/opentelemetry#opentelemetry-sdk-logs/1.63.0": {
+   "jar": "sha256-hcTyB/KkNzIa94ZORfkmN7fKXpyWERA+L/MivJ5sS9c=",
+   "module": "sha256-LITncsbuRaow672xVAPdRN5oXAmNefFGGrRUcq88ksw=",
+   "pom": "sha256-ym1S0m68B7G1HLQMm1AViQIjK1dbH3rKAXLAggz97MU="
   },
-  "io/prometheus#parent/0.16.0": {
-   "pom": "sha256-citVEZCXsE1xFHnftg3VSye1kgoa63cCAnxEohX/xZY="
+  "io/opentelemetry#opentelemetry-sdk-metrics/1.63.0": {
+   "jar": "sha256-IUD/gr41bg13ogb19/SGjSLUnv1JdtAN7i/FLx2MZw4=",
+   "module": "sha256-gwX/Y2T8bvlcpORBieAf5l+9IvQjuFDbCSLNvOCUmDQ=",
+   "pom": "sha256-bFxEo4eFUZGwv610UwuLosCIKpFT018PyiVV+cyOPO4="
   },
-  "io/prometheus#simpleclient/0.16.0": {
-   "jar": "sha256-IsN08jf3vE/bHw7C2jecC6AOaa0v/otq3lQ9cwYtN38=",
-   "pom": "sha256-/sCA0HqxWHXZccSugflR2mG1z/mZHPUOUwuo/KR3CXM="
+  "io/opentelemetry#opentelemetry-sdk-trace/1.63.0": {
+   "jar": "sha256-s62EwonUIdiuAGLXggQzhbhOA5S4WfYyncAtriSF58M=",
+   "module": "sha256-VfoteiI7K8+TWOCEd0rouXEk+o0I+oPF2svAuO8Aq8k=",
+   "pom": "sha256-Nc70uQz6KJN1NDjd2rHjMqnlRgNmDBwcNfPegQoQs5Y="
   },
-  "io/prometheus#simpleclient_common/0.16.0": {
-   "jar": "sha256-66bsJs5+QMu4cl4F+4Mkep9PRJRbnnUi4zdd3me58Fk=",
-   "pom": "sha256-d/ARCc4VB710Q+InJzdnSydST6rLDcuW47jt4LarnrY="
+  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-bom-alpha/2.28.1-alpha": {
+   "module": "sha256-0HK9MSFw5EXYOL3g/92bp7WOrSBpzXjUSqf1nrPN9PU=",
+   "pom": "sha256-jnYZPRcerMHIK4vmitDgp4pFtHTbUH/vUUVImi2/HEs="
   },
-  "io/prometheus#simpleclient_httpserver/0.16.0": {
-   "jar": "sha256-yrh94QtqR0FRzO68O2NDKalz/7YCzm7+8sD9l6kDZcg=",
-   "pom": "sha256-PGR/1vVhohsZ7ZcdBBn9Ri2fg/k0e8ChBaHCie6qqsQ="
+  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-bom/2.28.1": {
+   "module": "sha256-lizvMwVkN7znWmWWxH/4kFje3E8dhRb+nw3x4DnyEhY=",
+   "pom": "sha256-lQ2iD7Z8eJAcvLwqd4yznO9vyjnLW2+hP+eoMiAPupE="
   },
-  "io/prometheus#simpleclient_tracer/0.16.0": {
-   "pom": "sha256-OBK7IrlfgbTDRg6eTnXDunL6ReRDqfzlMghCqr0OmcI="
+  "io/prometheus#client_java/1.8.0": {
+   "pom": "sha256-7QZsJLBIwj9Q4dXKaUUNliFVvinalZTzEeMjCeuTUX8="
   },
-  "io/prometheus#simpleclient_tracer_common/0.16.0": {
-   "jar": "sha256-6Ep4SsjiTxgu5i2oC2tcgUB3S3W/pL+cw9O4OQ22JfY=",
-   "pom": "sha256-X5AHXOz80RKB3pzLSJaNEhKyRnDWhP/IQEQaUq6HXv8="
+  "io/prometheus#client_java_parent/1.8.0": {
+   "pom": "sha256-P0GfOSDcQdNdm48E+In87DUWBtLLDCFahZpexkHGRu8="
   },
-  "io/prometheus#simpleclient_tracer_otel/0.16.0": {
-   "jar": "sha256-oqhMWb7zeWu3+cbyrot96LkFMT7ygYCsPef/Yd1o3z8=",
-   "pom": "sha256-frl58dwz6L5OWtFDDlQJcYpBeDwmd5qzEFJg9rQ20EY="
+  "io/prometheus#prometheus-metrics-config/1.8.0": {
+   "jar": "sha256-exbHHbvp9umy6a/vFXRqNxp5YSKfRGDr4BV+i3EZadk=",
+   "pom": "sha256-hbVoDaJVVVCIcJsZgLNtQNi1nq6V1Ts6IAYdaxDUO7A="
   },
-  "io/prometheus#simpleclient_tracer_otel_agent/0.16.0": {
-   "jar": "sha256-etK7QN90p3LZ9URaPQNXm0nWs3pH1ekPbPP1ns9BrQY=",
-   "pom": "sha256-VSj4WIQ1SulNm8BnR+f1iS0JLAtVBVrnBWZo6gyhznw="
+  "io/prometheus#prometheus-metrics-core/1.8.0": {
+   "jar": "sha256-terwCo1vn9I3FK8O04RulUu7LlO0hKVLU/GNIVURHcc=",
+   "pom": "sha256-v0Z9qEiAxuA3vHsFFN4ky7qn2ji35O7JP9ohSocygRM="
   },
-  "io/swagger#swagger-annotations/1.6.9": {
-   "jar": "sha256-fvhZdOXYL8q9DavSxFXNgDeLNtd03gF86shCo6T6ZPg=",
-   "pom": "sha256-6BtJB3W1C6snD7sLb7wKoda0wHS6GFuwUrjsMTFIPmk="
+  "io/prometheus#prometheus-metrics-exposition-formats/1.8.0": {
+   "jar": "sha256-H9xcqnJvPWzWCVmJS/HBuhLMjj4ig0OZFbnWievYRdA=",
+   "pom": "sha256-EcHFN5wQE/Ue60XOZ7j3lRO2at9S7buCr+mcgRw/2yA="
+  },
+  "io/prometheus#prometheus-metrics-exposition-textformats/1.8.0": {
+   "jar": "sha256-F7bnitIkyxkh5m6mIq6n/ADxQ+KSxUDbjcGpr1z2YLw=",
+   "pom": "sha256-E9/2JtOzrXoe/HlhmxHrmzEwzHW5DN/aWDk+AhERVZw="
+  },
+  "io/prometheus#prometheus-metrics-model/1.8.0": {
+   "jar": "sha256-GKXGmAczBrRiNCgFMKtuNgRrFPtoGqQvrGQKlIZSRvI=",
+   "pom": "sha256-swhBTAZQGwrlRrP3uArhV7oWewXKsep9OERuLXquVLc="
+  },
+  "io/prometheus#prometheus-metrics-tracer-common/1.8.0": {
+   "jar": "sha256-A37nwZ6Xqm8213KFgSrixW3f0y3k2bHHWbl3eccaJtk=",
+   "pom": "sha256-UqHlHa3e/+hHoiIYqLKZLYnjTXufrFuJ4PrlxoTJZ4Y="
   },
-  "io/swagger#swagger-compat-spec-parser/1.0.64": {
-   "jar": "sha256-zkFPC8rqxSFq7q/Wivre+J/TPc4m+Zba3uDGO5UWPAM=",
-   "pom": "sha256-DK2rKrdbuIf3HmIl5RiL9KxTiWKHQ+JQrCsUwwOaCfo="
+  "io/prometheus#prometheus-metrics-tracer-initializer/1.8.0": {
+   "jar": "sha256-a6Vq3SdK95CXfH90Hc6R/SWI0ONkCiuXU68nUcQm9As=",
+   "pom": "sha256-MDM/e3SGUYupC9/1InoGw6QhTgUYv4E6drZIcov/qX4="
   },
-  "io/swagger#swagger-core/1.6.9": {
-   "jar": "sha256-QPtMcZBJR65H+f/P6+3v3mMNiUfhwbtmdDu8QPB7ngE=",
-   "pom": "sha256-3y2nBUrbCjZR1NQ87aKblNXd0Fhz0tgU1OSXe6cPSek="
+  "io/prometheus#prometheus-metrics-tracer-otel-agent/1.8.0": {
+   "jar": "sha256-HQcB7JiSE2fsnqlo//AizrpJX0PqfiKZWke5swNbIi0=",
+   "pom": "sha256-NCpaWM/qlg0Mgv8QyV9CPAM4/gGTRyUIur8tQrDvWU4="
   },
-  "io/swagger#swagger-models/1.6.9": {
-   "jar": "sha256-zwtTERHMwCqAE3nXQ8jjPwL7x5BpiqIOYsYvR22oyVo=",
-   "pom": "sha256-YNg3lgDJP0qyFYkWJ6cednc+KiSitd1n/DkkWSjxv2s="
+  "io/prometheus#prometheus-metrics-tracer-otel/1.8.0": {
+   "jar": "sha256-pbcRF92Ptv8SHXAfilb7VURzHvYpG/d/jgpagnTsQu4=",
+   "pom": "sha256-R1vwf5SSOyFDTftfwxik1gaxeoTbqWI/1iCmioClZM4="
   },
-  "io/swagger#swagger-parser-project/1.0.64": {
-   "pom": "sha256-tMVYXqpLuz2i3XNVaP4YdG+8DwhTzXRjF9tQoRRN6eQ="
+  "io/prometheus#prometheus-metrics-tracer/1.8.0": {
+   "pom": "sha256-jMB9BXGQNB2EBXFtz5axTbsV/LGNdEcmrTnJ12FPJEI="
   },
-  "io/swagger#swagger-parser/1.0.64": {
-   "jar": "sha256-IgYs5/fEO7UodTpc8I/3tZ6A0e4hHxP92+rn3aaQsyg=",
-   "pom": "sha256-Y7RH9HoMcUh8xP5tcIuXilfa32WaxvjnwjUPbmD5ryM="
+  "io/swagger#swagger-annotations/1.6.16": {
+   "jar": "sha256-yDIpXWOapUE5QEt0Bvsvj78dqMVyGd8zld5HVQNGQpc=",
+   "pom": "sha256-DtAD+tb18vp63SPsL6jPAmS3hKJYKVY+IGeBDmjZRrk="
   },
-  "io/swagger#swagger-project/1.6.9": {
-   "pom": "sha256-bSqxGVAq0G+Apf8NdBzwshPFYXC1F2H8WRGuzY9RJEE="
+  "io/swagger#swagger-compat-spec-parser/1.0.76": {
+   "jar": "sha256-sTlpHsRWjAMMfRoBRUgVSu+VTtPNaOG04sclUBk7LfE=",
+   "pom": "sha256-nnj/my3Vklc5MXAU5NDMkHdZT4IwXrgDe/pwTOMnrV4="
   },
-  "io/swagger/core/v3#swagger-annotations/2.2.8": {
-   "jar": "sha256-Cvzf5Kd3X8zlHRBbj3yMpRRnbBa+pXFCNQPYOHd/Ed0=",
-   "pom": "sha256-VhgFAUOpHf/pVfAn7PDg75Z310EbGyXBRsoZUXgQ2Zo="
+  "io/swagger#swagger-core/1.6.16": {
+   "jar": "sha256-Xitf7Ay07bFEVOHntSMHVC9x64ez2/myqZODCoqmARo=",
+   "pom": "sha256-m2352vKzOu+6JfQE9WBDKbmfSuz3xp4ZnRtRrRnpcbo="
   },
-  "io/swagger/core/v3#swagger-core/2.2.8": {
-   "jar": "sha256-c4Japfb0d8Y340xwIQspV7jpBL8PXA0yuqoqN9LDOiM=",
-   "pom": "sha256-cwB0DaF4EVy0TpD+lk91x5UNgEm0n7br4tsXxwFDzE0="
+  "io/swagger#swagger-models/1.6.16": {
+   "jar": "sha256-blyvMfnbFIvELP1nCcWKTBkAIQZA9LuPv51C707ecg4=",
+   "pom": "sha256-hiUEDv3yTFq7XjbsZCgCcJ8mPTwQOuzxTrjWRocVB2U="
   },
-  "io/swagger/core/v3#swagger-models/2.2.8": {
-   "jar": "sha256-s3I3ROAu1TADsWLViUqeF8QQxTOrKmlwtDCSHln032Y=",
-   "pom": "sha256-p20h2UwizuLWBXr7py8sdDxwA7x1e3IXhY+E84CTXdE="
+  "io/swagger#swagger-parser-project/1.0.76": {
+   "pom": "sha256-uHEdEwqySjPef5xf44Fh15e7Por3ysqnihXhkEQOl7A="
   },
-  "io/swagger/core/v3#swagger-project/2.2.8": {
-   "pom": "sha256-a17siOJKC8vQFj9ZEErvDwBtJ+S7CGG9ypgCW2f9lFc="
+  "io/swagger#swagger-parser-safe-url-resolver/1.0.76": {
+   "jar": "sha256-R9V6RxFkWyt/3DsPBV3LxD4SsIOY7fna+ZxGZ47RVck=",
+   "pom": "sha256-M+PN5OWzQzs91qx4v/OsB4XmzHPNwMC8B0pkMA5oi0c="
   },
-  "io/swagger/parser/v3#swagger-parser-core/2.1.10": {
-   "jar": "sha256-dWGrUJ6XLPu1LNmROSwuOQvBPQ/1+/ykJWDTBaG2UJM=",
-   "pom": "sha256-lZbs9gLG/YGLNEOz68v0pN4cijVATcgL73aWsog0CW8="
+  "io/swagger#swagger-parser/1.0.76": {
+   "jar": "sha256-Y2PJwbsKVFeU4bh6S1Bh3KWH4yAG/0MyQRf1rN0ZF3U=",
+   "pom": "sha256-MgkgQhBTYA0fME8N4o2KkNZ0l9a85KoTBSNm9KgKbnc="
   },
-  "io/swagger/parser/v3#swagger-parser-project/2.1.10": {
-   "pom": "sha256-R8bWO70ZDgOdpigmdcSWWTfnr7Tg8EHU9gPS0PIH5hM="
+  "io/swagger#swagger-project/1.6.16": {
+   "pom": "sha256-8pK/n5UkUJligXplngL9EjkUEndT3M+GU3p6tHmNkj4="
   },
-  "io/swagger/parser/v3#swagger-parser-v2-converter/2.1.10": {
-   "jar": "sha256-mAr5/FK/ftv8QMlUZViP3Nz1Bt2nqQYn/qnhBvBcI+s=",
-   "pom": "sha256-9Oqs2CxPfKPy3+D+CT6EQs4vsC3TRSKIW2wr40KFm4o="
+  "io/swagger/core/v3#swagger-annotations/2.2.50": {
+   "jar": "sha256-ZuVx0ZoqxhhCAHGU99rSIfahMGccDZm/hUJ572RYoWs=",
+   "pom": "sha256-+SSblg01DCCWmV4lJd+D28pis12IPj8Aag8dGSvQutY="
   },
-  "io/swagger/parser/v3#swagger-parser-v3/2.1.10": {
-   "jar": "sha256-sa24NH67Y8+SsHt5v8sHWAzsCDQID13MNTz+8UHFr/c=",
-   "pom": "sha256-ultheoFp1/obMPnRwt3q3Cd25b9vSp3Ycshwj9n67rk="
+  "io/swagger/core/v3#swagger-core/2.2.50": {
+   "jar": "sha256-qklhlU5gvDZ0nZXbuLhb4HSitJFicNPSM5Rrb6wFWwE=",
+   "pom": "sha256-K/PRjnnRCJA5pwmgSm/PRtzEwE7Ra9XyAfZF3d8QH28="
   },
-  "io/swagger/parser/v3#swagger-parser/2.1.10": {
-   "jar": "sha256-AyreTvUvSxReAlKLhog9Ftf6siz0iHkXKPxk0/mvxKM=",
-   "pom": "sha256-4KEdmSQXRe3uUvmuOfVVLICg29b5+wah1q5nF+KDxyY="
+  "io/swagger/core/v3#swagger-models/2.2.50": {
+   "jar": "sha256-jADAVoGQUIuyF/bqWu1IPJtDKirTVumx0/XZ4gTxZO0=",
+   "pom": "sha256-B6HTzUvzEzF1d3H1QSItnnaLX+XVy4DTBTpIInMPeiQ="
   },
-  "jakarta/activation#jakarta.activation-api/2.1.0": {
-   "jar": "sha256-VujZlAlf5JwoE4xgKRSC9m8Y0SrCtyDpOGl9zmoxNcc=",
-   "pom": "sha256-hw0qdcyS4K7Dfo0WNxBVLTVDGJ6B6cqQCaMl33YMKwY="
+  "io/swagger/core/v3#swagger-project/2.2.50": {
+   "pom": "sha256-JQDbGtHS4zx130Cn/CtSrqgs5yAlJ0RBqmmwZHpLk34="
+  },
+  "io/swagger/parser/v3#swagger-parser-core/2.1.44": {
+   "jar": "sha256-JaV9BZ/w2H9jm9ddLmsak9mWaWcjQMeaC18OBrvbg58=",
+   "pom": "sha256-8JJ++2PtzP7VrDo60SraNVEKV41l5dAShyrqKcMLCcE="
+  },
+  "io/swagger/parser/v3#swagger-parser-project/2.1.44": {
+   "pom": "sha256-PYxXUCz6JrSXWTxNHnYoRXm4C3WTEex01myR/D9G69w="
+  },
+  "io/swagger/parser/v3#swagger-parser-safe-url-resolver/2.1.44": {
+   "jar": "sha256-Kn8TF42NC9RFLhKJgI2G7XoCKSzL57VOdww1QhnU8Lw=",
+   "pom": "sha256-LnuAIWoWfmIoV2NfR+iWWEAo/OrH/GiBKgQYk7Yijuk="
+  },
+  "io/swagger/parser/v3#swagger-parser-v2-converter/2.1.44": {
+   "jar": "sha256-ACX7dlMQjhy6SrFMZxsvg9rq5lE73TzlO1ghPhtKznU=",
+   "pom": "sha256-OvyP/uHcvgYpp9Q7+429f167EUjeaWF87amZCh3LOQI="
+  },
+  "io/swagger/parser/v3#swagger-parser-v3/2.1.44": {
+   "jar": "sha256-nFOZ3IMk7gzDGjEa4VhpwW/UgWN9pPUJALPOLG5jWhg=",
+   "pom": "sha256-M954jfLAvyJuA1NXIiF3zeEx5WOt3dRQKNW+TWgaOKQ="
+  },
+  "io/swagger/parser/v3#swagger-parser/2.1.44": {
+   "jar": "sha256-f6KKuBN2E4WO/xbkdEyrcFQ9VQVRdgP5D0Ey/t0xa7U=",
+   "pom": "sha256-NxGTKFEA1gXQY64l8HkpuEuJxry6pv1TRp+rwMxHuqI="
   },
   "jakarta/activation#jakarta.activation-api/2.1.3": {
    "pom": "sha256-slSZQMF7aGWjT2E1t3Iu2Mv+9tC2wNs3LDDwNGvIzVg="
@@ -880,56 +998,51 @@
   "jakarta/platform#jakartaee-api-parent/9.1.0": {
    "pom": "sha256-p3AsSHAmgCeEtXl7YjMKi41lkr8PRzeyXGel6sgmWcA="
   },
+  "jakarta/servlet#jakarta.servlet-api/6.1.0": {
+   "jar": "sha256-ijH0ZfNZO/I1FTGlyVIBTrg52pamBbWCW5PdVHFMSMQ=",
+   "pom": "sha256-G6+Lb6bQIYAwINCXDqQ/sH32beZskNKZohZ3Dwsz5K4="
+  },
   "jakarta/validation#jakarta.validation-api/2.0.2": {
    "jar": "sha256-tC1CQo89kiyJKpCfoEMofVd8DFsWWtm31WjOv4f8nqQ=",
    "pom": "sha256-Oy5Oh3+3C6+h2tdcDemZxFYTEoLUcbpR3z25bDt02pI="
   },
-  "jakarta/xml/bind#jakarta.xml.bind-api-parent/3.0.1": {
-   "pom": "sha256-nx+11KAun4/dYu876rlLj+p7gWQ3SMhvaKMfQPd0rVY="
-  },
-  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.0": {
-   "pom": "sha256-4lW43VYeity88NHHus2uynK5Cr9BPy5//TSBd4rhCZA="
-  },
-  "jakarta/xml/bind#jakarta.xml.bind-api/3.0.1": {
-   "jar": "sha256-uPtL7j/1tcHvdxRNhBExYBjXu9Qfzx7eBkb3l4VGuGc=",
-   "pom": "sha256-onPayXQUEv2dzM6ZESmHBteJ5YLcs1GXB19v0qWw6+o="
+  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.5": {
+   "pom": "sha256-aOeMIak0zTerSMB6lap/jLuYyvz6K7nvktVDmazNvxU="
   },
-  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.0": {
-   "jar": "sha256-V+N5atV1NkAIj1+dPFPBg/LCULfa2QUp6j4ZpVFaoSI=",
-   "pom": "sha256-a9atlG7ZyKRKJrYKX8zM/M9fyMy/v/SQS1kXs8aUACs="
+  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.5": {
+   "jar": "sha256-XkibbIdMQRngA/8UA9tSPuOolZ7EmfPeKedyRe/M8hY=",
+   "pom": "sha256-WW9lSUZRt561ibL1eaVob6vNXLto8skowc82A0HWjBY="
   },
   "javax/inject#javax.inject/1": {
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
   },
-  "javax/servlet#javax.servlet-api/4.0.1": {
-   "jar": "sha256-g6A92HfTZ0V28Np7kHVchSSvCZzPBgf8YaqXFTWtfGA=",
-   "pom": "sha256-FAVeYVW4oqYype7GoeW+DAoLo4D36T+ctMuPfk+Vm/E="
-  },
   "joda-time#joda-time/2.10.5": {
    "jar": "sha256-Tuc+f/ji3w1ONAjPGhUnpZ8mXdn7Q/ubLrgY2H+TdZ4=",
    "pom": "sha256-e68nY7sOgdUYq6BpP2KTddt0ltAhBuTYCMUeD4wxTT0="
   },
-  "net/java#jvnet-parent/1": {
-   "pom": "sha256-KBRAgRJo5l2eJms8yJgpfiFOBPCXQNA4bO60qJI9Y78="
+  "net/datafaker#datafaker/2.6.0": {
+   "jar": "sha256-eJlTomMEM/nEUhlhZQtBQqBus1uHjTz9V94Vc89i1qw=",
+   "pom": "sha256-zYyR9Q9SK3Tkn4L8V0+IbO40KKjLJb6TjqktLJsfxM4="
   },
-  "net/java#jvnet-parent/3": {
-   "pom": "sha256-MPV4nvo53b+WCVqto/wSYMRWH68vcUaGcXyy3FBJR1o="
+  "net/java/dev/jna#jna/5.19.1": {
+   "jar": "sha256-T7FB3Y72sFhf/O6kvElgL7xjEvqXfixIh5TqPmqv7K4=",
+   "pom": "sha256-kRt1SgO2avD+0rvf3DqGgHNg3QNq07SB71FixoXkVr8="
   },
-  "net/javacrumbs/json-unit#json-unit-core/2.36.0": {
-   "jar": "sha256-a1j8/G2tlI6YMwzlmDUrOjnEndyPbZ9aCYPpL8h1hwU=",
-   "pom": "sha256-k2b/YXpssLQW3sOJQ13+q5AIsgj2lIvSVj8uAgQ5dTM="
+  "net/javacrumbs/json-unit#json-unit-core/5.1.2": {
+   "jar": "sha256-GEYH7+bTFBUPKwNzovmj9AwgcVlNlI/crWcVtN13TWY=",
+   "pom": "sha256-FDtd6780ulUhKZ/2Reemhuz/JAV8e3enZSR0fQhUSdw="
   },
-  "net/javacrumbs/json-unit#json-unit-parent/2.36.0": {
-   "pom": "sha256-xZA74bIcEdkTIEXwxbQKQqEdX0iub0+ORtLExeVscnw="
+  "net/javacrumbs/json-unit#json-unit-parent/5.1.2": {
+   "pom": "sha256-Avd919kC/I3FpLN2fnPC+tfsXQoqqD/VoPsImPEugt4="
   },
-  "net/minidev#accessors-smart/2.4.7": {
-   "jar": "sha256-71EDQp8QH34/9i86GCNCcgQ56upD0u7TEZu6dwuyAqk=",
-   "pom": "sha256-WNvy07GUT0rbSSvQXSWM0OVW6r/5oU3qnUEBo04FguA="
+  "net/minidev#accessors-smart/2.6.0": {
+   "jar": "sha256-IiyfVHuyCpn8SGQDo5g1LRMG+2cbOKvX7KtkAd8XDmE=",
+   "pom": "sha256-JoMVeR7GYeKGFPRhISwGGBwGoEJzNCjYunEfCq1W6fk="
   },
-  "net/minidev#json-smart/2.4.7": {
-   "jar": "sha256-KMF+0WrCLmhFdD/R6EMh7fXXc1/CFuRO4mnRBr89gUY=",
-   "pom": "sha256-6QFccydoKXJRxB74wMnD1HGslQl2iAmKlUx18eIwPrI="
+  "net/minidev#json-smart/2.6.0": {
+   "jar": "sha256-GuS1YUWK+1QL6OxcbbtPLnFaMZp65khUmYqvkkdw1hs=",
+   "pom": "sha256-g/GTz67zNO55oklFMELtXwhNuM2ckWojh7Q26aj7c6c="
   },
   "net/sf/jopt-simple#jopt-simple/5.0.4": {
    "jar": "sha256-3ybMWPI19HfbB/dTulo6skPr5Xidn4ns9o3WLqmmbCg=",
@@ -941,9 +1054,6 @@
   "org/apache#apache/16": {
    "pom": "sha256-n4X/L9fWyzCXqkf7QZ7n8OvoaRCfmKup9Oyj9J50pA4="
   },
-  "org/apache#apache/19": {
-   "pom": "sha256-kfejMJbqabrCy69tAf65NMrAAsSNjIz6nCQLQPHsId8="
-  },
   "org/apache#apache/21": {
    "pom": "sha256-rxDBCNoBTxfK+se1KytLWjocGCZfoq+XoyXZFDU3s4A="
   },
@@ -953,34 +1063,34 @@
   "org/apache#apache/27": {
    "pom": "sha256-srD8aeIqZQw4kvHDZtdwdvKVdcZzjfTHpwpEhESEzfk="
   },
-  "org/apache#apache/30": {
-   "pom": "sha256-Y91KOTqcDfyzFO/oOHGkHSQ7yNIAy8fy0ZfzDaeCOdg="
-  },
-  "org/apache#apache/31": {
-   "pom": "sha256-VV0MnqppwEKv+SSSe5OB6PgXQTbTVe6tRFIkRS5ikcw="
-  },
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
   },
+  "org/apache#apache/34": {
+   "pom": "sha256-NnGunU0GKuO7mFcxx2CIuy9vfXJU4tME7p9pC5dlEyg="
+  },
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
   "org/apache#apache/37": {
    "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
+  "org/apache#apache/38": {
+   "pom": "sha256-mwpfKN37S3UAo3AivugkXv3QRPuaPXn7gnVQkj7MxLU="
+  },
   "org/apache#apache/9": {
    "pom": "sha256-SUbmClR8jtpp87wjxbbw2tz4Rp6kmx0dp940rs/PGN0="
   },
-  "org/apache/ant#ant-launcher/1.10.15": {
-   "jar": "sha256-XIVRmQMHoDIzbZjdrtVJo5ponwfU1Ma5UGAb8is9ahs=",
-   "pom": "sha256-ea+EKil53F/gAivAc8SYgQ7q2DvGKD7t803E3+MNrJU="
+  "org/apache/ant#ant-launcher/1.10.17": {
+   "jar": "sha256-9uPeBtwOo5ZjgATxoAP1X9vSDD58z7m3pST0n9CuhWg=",
+   "pom": "sha256-9AC2o10TvZ5x6sSDWfHZH799QMhtnHduwxZ/cQh5Xs0="
   },
-  "org/apache/ant#ant-parent/1.10.15": {
-   "pom": "sha256-SYhPGHPFEHzCN/QoXER3R5uwgEvwc3OUgBsI114rvrA="
+  "org/apache/ant#ant-parent/1.10.17": {
+   "pom": "sha256-mp73BzK+4Ro0oIZDqmlGPRwlhlhAHXJ5pU9zrQoVqeQ="
   },
-  "org/apache/ant#ant/1.10.15": {
-   "jar": "sha256-djrNpKaViMnqiBepUoUf8ML8S/+h0IHCVl3EB/KdV5Q=",
-   "pom": "sha256-R4DmHoeBbu4fIdGE7Jl7Zfk9tfS5BCwXitsp4j50JdY="
+  "org/apache/ant#ant/1.10.17": {
+   "jar": "sha256-i+aS4Cg39BpHo9Ic3mZVeSFC/fQv4jvLFtcSnK2bIoQ=",
+   "pom": "sha256-Y6briOLg/NdpZ6rn5vWBGwLz+cUtltt2a2tJBXaPxis="
   },
   "org/apache/commons#commons-compress/1.28.0": {
    "jar": "sha256-4VIpRSGEVvNkmjm8Sv1wzkvUZiIVGdun03jyFBpGQso=",
@@ -990,22 +1100,21 @@
    "jar": "sha256-HBUOPS30tCN7R+KP6iB5+w2jJFeNXMpqX+0uN6Ygguw=",
    "pom": "sha256-W7ihmK21l8MCBLTxwzb9s9KBZTZAPprTNJqyAAMuVEU="
   },
-  "org/apache/commons#commons-jexl3/3.5.0": {
-   "jar": "sha256-HH0K4vrGH0hV77NPqMW7Fb7SsNlOQRjfaNJ9X0PllIE=",
-   "pom": "sha256-I7fmnFnO15CGBjTJ9Zhpm7t6idKQRajCogGrpGFbRMk="
+  "org/apache/commons#commons-jexl3/3.6.3": {
+   "jar": "sha256-CHaxxTlufXp+/aQYcs6CEMooQ1sjqExjROzuOQsTTQE=",
+   "pom": "sha256-IcpRo6TTEvuzPBVYBCif3wLzOo+TLHSyg+VsdMx1ZSk="
   },
-  "org/apache/commons#commons-lang3/3.12.0": {
-   "jar": "sha256-2RnZBEhsA3+NGTQS2gyS4iqfokIwudZ6V4VcXDHH6U4=",
-   "pom": "sha256-gtMfHcxFg+/9dE6XkWWxbaZL+GvKYj/F0bA+2U9FyFo="
-  },
-  "org/apache/commons#commons-lang3/3.19.0": {
-   "jar": "sha256-MnM6tLyQtFtj63JnfYhpYQA/1O0RPgexAo+Yd8sqxzU=",
-   "pom": "sha256-10Y5Bqswgf9CzzUx63k7JA+wyj8cJv1Y/IT7IwMqcrc="
+  "org/apache/commons#commons-lang3/3.20.0": {
+   "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
+   "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
   },
   "org/apache/commons#commons-math3/3.6.1": {
    "jar": "sha256-HlbXsFjSi2Wr0la4RY44hbZ0wdWI+kPNfRy7nH7yswg=",
    "pom": "sha256-+tcjNup9fdBtoQMUTjdA21CPpLF9nFTXhHc37cJKfmA="
   },
+  "org/apache/commons#commons-parent/102": {
+   "pom": "sha256-Gjd1+ksmWRCUHKfwnGsN9LMPYeMB8D2+u/01xJynQK8="
+  },
   "org/apache/commons#commons-parent/22": {
    "pom": "sha256-+4xeVeMKet20/yEIWKDo0klO1nV7vhkBLamdUVhsPLs="
   },
@@ -1015,43 +1124,36 @@
   "org/apache/commons#commons-parent/39": {
    "pom": "sha256-h80n4aAqXD622FBZzphpa7G0TCuLZQ8FZ8ht9g+mHac="
   },
-  "org/apache/commons#commons-parent/47": {
-   "pom": "sha256-io7LVwVTv58f+uIRqNTKnuYwwXr+WSkzaPunvZtC/Lc="
-  },
-  "org/apache/commons#commons-parent/52": {
-   "pom": "sha256-ddvo806Y5MP/QtquSi+etMvNO18QR9VEYKzpBtu0UC4="
-  },
-  "org/apache/commons#commons-parent/54": {
-   "pom": "sha256-AA2Bh5UrIjcC/eKW33mVY/Nd6CznKttOe/FXNCN4++M="
-  },
   "org/apache/commons#commons-parent/81": {
    "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
   },
+  "org/apache/commons#commons-parent/84": {
+   "pom": "sha256-kjn7lxAdsnBw5Jg9ENM6DpHPZ2ytkb9TgVQiw1Ye+bE="
+  },
   "org/apache/commons#commons-parent/85": {
    "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
-  "org/apache/commons#commons-parent/88": {
-   "pom": "sha256-i/cmFQ0dakO6CqkgYOVSkzyvKHOqGTlS2dSWRw+p+9g="
+  "org/apache/commons#commons-parent/92": {
+   "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
-  "org/apache/commons#commons-parent/91": {
-   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
+  "org/apache/commons#commons-parent/93": {
+   "pom": "sha256-qItfYWWmWb+DVEGDe8xcU+mf3nm5LPu4aYjOKVTNUmc="
   },
-  "org/apache/commons#commons-parent/96": {
-   "pom": "sha256-LNMom0TvpTBS2c2vPwVUSDOlIKaC+cf/1AOgC7sVf5o="
+  "org/apache/commons#commons-parent/97": {
+   "pom": "sha256-FDZty+9nppuyqP6cpyicIVOBxcJQk1QqSZ+dUjosrXs="
   },
-  "org/apache/commons#commons-text/1.10.0": {
-   "jar": "sha256-dwzZA/p7YE0ffve6F/hBCGZylLK0eL6O0a87/7SuABg=",
-   "pom": "sha256-OI3VI0i6GEKqOK64l8kdJwsUZh64daIP2YAxU1qydWc="
+  "org/apache/commons#commons-parent/98": {
+   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
   },
-  "org/apache/commons#commons-text/1.14.0": {
-   "jar": "sha256-Eh/OIoKRDI8MO6eTpUNrMb63EEI8vi1XSj+3pzxQjpI=",
-   "pom": "sha256-XIDoFE8iu0fay2QvZEYEGOslPwsboD6xQTwvNvChiAU="
+  "org/apache/commons#commons-text/1.15.0": {
+   "jar": "sha256-WNLaMPBYUSoef5FOOSQd7KTf9cJ6CFtO0vqp5yCAZ/Y=",
+   "pom": "sha256-XlFoaHvO2uoqqFVrizL1r6CO/Lwx0RuUfIZ2mHvJ0jk="
   },
-  "org/apache/cxf#cxf-bom/3.5.8": {
-   "pom": "sha256-/loqqlX6GQatY7as136BwljZfgGTCQ4+AWhv17dSpSU="
+  "org/apache/cxf#cxf-bom/3.5.11": {
+   "pom": "sha256-S0h9dAvP64J/fxUxjRWyj6AjfPZZ8AdD2yvyq/GYNHY="
   },
-  "org/apache/cxf#cxf/3.5.8": {
-   "pom": "sha256-rwbbLVsQIhq7RVRtHRWJDjlmq6aTMZxoP6iWTaRckdM="
+  "org/apache/cxf#cxf/3.5.11": {
+   "pom": "sha256-LeV1y5zJX1iGQRplcvliQi5A7pBBhwEiHmqAn7lBuc8="
   },
   "org/apache/groovy#groovy-bom/4.0.27": {
    "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
@@ -1070,71 +1172,101 @@
   "org/apache/httpcomponents#httpcomponents-parent/11": {
    "pom": "sha256-qQH4exFcVQcMfuQ+//Y+IOewLTCvJEOuKSvx9OUy06o="
   },
+  "org/apache/httpcomponents#httpcomponents-parent/14": {
+   "pom": "sha256-Xc62qyBqQZF5Jz8V0NK0cvlHK7t0fGyLfpbar3jMRSc="
+  },
   "org/apache/httpcomponents#httpcore/4.4.16": {
    "jar": "sha256-bJs90UKgncRo4jrTmq1vdaDyuFElEERp8CblKkdORk8=",
    "pom": "sha256-PLrYSbNdrP5s7DGtraLGI8AmwyYRQbDSbux+OZxs1/o="
   },
-  "org/apache/logging#logging-parent/10.6.0": {
-   "pom": "sha256-+CdHWECmQIO1heyNu/cJO2/QJiQpPOw31W7fn8NUEJ4="
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.6.1": {
+   "pom": "sha256-iwYOagVFpBhk+yYODDi1pYJhz5EdkSnnxuj2EFgR/UQ="
+  },
+  "org/apache/httpcomponents/client5#httpclient5/5.6.1": {
+   "jar": "sha256-Hj2ERMPCd3LkudQqeQ8GszRajs5P0W0AmB8vJGDh53I=",
+   "pom": "sha256-ZNprKVCwkMApt79AOlzQ2cRzBM6Xo8yQurkcYdDYbLw="
+  },
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.4": {
+   "jar": "sha256-Lg9KzhXbLRYJwrBuymAS51gq/kqZrY0VBz9i3Y7bNGA=",
+   "pom": "sha256-GNM9GMNl0Oe/IlndT+uxN3dcBAhm9KQFcUNRuQNii6o="
+  },
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.4": {
+   "pom": "sha256-rjcqE/yM3kQTXmHtjdMLf6i30zy8QJQkZ6eUYz+6owY="
   },
-  "org/apache/logging/log4j#log4j-api/2.25.3": {
-   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
-   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
-   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.4.3": {
+   "pom": "sha256-KqDD9ps3nUm2lsxZePvhV3PsyQp7ORBteBDlVNBUd4s="
   },
-  "org/apache/logging/log4j#log4j-bom/2.23.1": {
-   "pom": "sha256-NyOW4EWNTNMsCWytq+DMkzDsEPT1f6O+LnT3m14XijU="
+  "org/apache/httpcomponents/core5#httpcore5/5.4.3": {
+   "jar": "sha256-GL+7q7R437Z/Ma6vQow4fzw99lRYLhMJ9wjuHzCGgwo=",
+   "pom": "sha256-pIPvmVmcxf4sYQWpHiqnrEbBw1e1Wb63bHBFMm3L09E="
   },
-  "org/apache/logging/log4j#log4j-bom/2.25.3": {
-   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
+  "org/apache/logging#logging-parent/11.3.0": {
+   "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
   },
-  "org/apache/logging/log4j#log4j-core/2.25.3": {
-   "jar": "sha256-Nit/y2W3OqRsxLxTq/TrIW9ESoO10aA3y2/f/wrp8Pk=",
-   "module": "sha256-ChRnoKtPxLJSc7VVHGCL15UguZ/SgRGgM9M4jwJVYwA=",
-   "pom": "sha256-ysGDRqDJErAmrVF/SE78POgyZ/LPambKhGmRL/GYaw0="
+  "org/apache/logging/log4j#log4j-api/2.26.0": {
+   "jar": "sha256-gg3nu69DDq8uPlzLkvI+IIV5fFrE1Pf8bItmD776Hbw=",
+   "module": "sha256-oSTwJk9jCkX7b0GfRhR0KXi1tRco8J5kAwNfHWPcTCE=",
+   "pom": "sha256-pLhyPB5gXu3Cs5bdtTL6BhryQufi4mmOytUCsMNcV7I="
   },
-  "org/apache/logging/log4j#log4j/2.25.3": {
-   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
+  "org/apache/logging/log4j#log4j-bom/2.24.3": {
+   "pom": "sha256-sXq38yj0WGt+cfjJT8NaXaK86AcFpdYwBAIsGSiDNVg="
   },
-  "org/apache/maven#maven-api-annotations/4.0.0-rc-3": {
-   "jar": "sha256-XTSQ9yrTp+gr6IsnYp83xZ/SUxuuURw7E4ZkINXYYr0=",
-   "pom": "sha256-83HUqkRgxMwP4x0W20WC2+eGHvzS5nqvGEPimR8Xx0I="
+  "org/apache/logging/log4j#log4j-bom/2.26.0": {
+   "pom": "sha256-1K8Y0C3O/GV/Wkl/M5wUuf3lVGhsfIHF+Acr4WXbdXg="
   },
-  "org/apache/maven#maven-api-xml/4.0.0-rc-3": {
-   "jar": "sha256-8+OzZCNzxp1MdEHUDroHZeHXROmStiGURS9epUUd/bo=",
-   "pom": "sha256-XxSOOelo08K3a4426hN3mJ8KeetDpqWa5yPZElzLXGE="
+  "org/apache/logging/log4j#log4j-core/2.26.0": {
+   "jar": "sha256-QGuzEyxHpdMi5cVx/rB4fKhElkafNG61Hx7y7kVJmQI=",
+   "module": "sha256-l9KA4YMBLdiYgQpxdqI4EntnyCUX7CvUXCPEHOB5kLs=",
+   "pom": "sha256-pAJ6Ewgiftxul2LUHNIAqueglUL917rrR6l0EJ5WduM="
+  },
+  "org/apache/logging/log4j#log4j/2.26.0": {
+   "pom": "sha256-5fqx/dFG24mAzuDdE4P1+vinkmYG+si9qpv+8XyY1cQ="
+  },
+  "org/apache/maven#maven-api-annotations/4.0.0-rc-5": {
+   "jar": "sha256-H3MlwBoKxaUgbK/wn6OIUgxlBdq4UBePRS0saq09PIM=",
+   "pom": "sha256-KUsXWzHbZT0YahLB+cEqvDDOJNhP0I7Y7nrNP/z/c1I="
+  },
+  "org/apache/maven#maven-api-xml/4.0.0-rc-5": {
+   "jar": "sha256-NYhRqH7dDd1WakN0cOoCG6hRoEh+xNFIJf8E2wP/WHc=",
+   "pom": "sha256-ipJVq+4mRj+acwxara70LVkUk1mAUJvRZ3f4hfJzLRs="
+  },
+  "org/apache/maven#maven-api/4.0.0-rc-5": {
+   "pom": "sha256-YQwETwFZpuFcV57QV5QDJw+/ngDoPtsnaSaxz3f1rKk="
   },
   "org/apache/maven#maven-artifact/3.6.3": {
    "jar": "sha256-YbINpOHj24N2MNCBCmp6Wsn7fqMbClVjgGKq1uR5wJw=",
    "pom": "sha256-R6YV+RqIhQOheFnK3L5uhkGXb4wIv5t7KsUIkQ8adHE="
   },
-  "org/apache/maven#maven-artifact/3.9.12": {
-   "jar": "sha256-Q2HOzX6GPAmSpskBICr7ttsqBrT5peSyJIHU05vPE3w=",
-   "pom": "sha256-vftCPoANMcHQXPbu1gKsSFNa/jI2AHoHYIPOtvrolWM="
+  "org/apache/maven#maven-artifact/3.9.16": {
+   "jar": "sha256-VMwcHvky49SpAzUhEbQrTTw+2Oeh0N5ztiUwnZw60+g=",
+   "pom": "sha256-hdMTu7285n4Zmq20M24QDEChR4gRQupDaM3r6vwCuuw="
   },
   "org/apache/maven#maven-builder-support/3.6.3": {
    "jar": "sha256-MoUwjqJDqZZ3hUF69eIa4MCUCZsg37C34cPSEah6Xlk=",
    "pom": "sha256-lM+XCoYtZgEpT0g3tGeR2l65GA+ys6F9aCaq//x6dCk="
   },
-  "org/apache/maven#maven-builder-support/3.9.12": {
-   "jar": "sha256-IqA0XHqQ2+d1ggnVITWWfaqKrmVDxwFstjWJGw7O7tQ=",
-   "pom": "sha256-Har1E6ONNjmh5vTq4aHX3EK7HZORwFSlPN8fFFAmxhk="
+  "org/apache/maven#maven-builder-support/3.9.16": {
+   "jar": "sha256-ApcjhOrjSVgBVl/SeruEz9dajm0suxrgxVZ1LrwrHN4=",
+   "pom": "sha256-yDZq+IPu7A4v0T4UzYJFlpKEtuZt8TH3t8A9Jw9y9hM="
+  },
+  "org/apache/maven#maven-impl-modules/4.0.0-rc-5": {
+   "pom": "sha256-lzSkwzOHhsbmqv59tDdsrQufTt6mPZ78yOnybyBiXzU="
   },
   "org/apache/maven#maven-model-builder/3.6.3": {
    "jar": "sha256-fZpQjtrogQVP22rVMKXgU6BomrExi/egmQFudYuDI7o=",
    "pom": "sha256-T44sox5l1Wvp2FhUSboLPsCqNdrfgNzLmmQ+eJREW6c="
   },
-  "org/apache/maven#maven-model-builder/3.9.12": {
-   "jar": "sha256-HLErnlG5hVWZ3R0C538I/4h3Lp1LSnxO4eXXpPK5ueo=",
-   "pom": "sha256-zHTkxUmFhY9HA+mPLVz+nF/5BPRaid1Bwx2PoJPIjjs="
+  "org/apache/maven#maven-model-builder/3.9.16": {
+   "jar": "sha256-ACvobR9Ts29VmgeGA0oXWY1xCH8ZNfIFofnlHU3RJLM=",
+   "pom": "sha256-bipZ6t13skT+YPxgt+06my3ucE1EpPW6yk+dO+blPhA="
   },
   "org/apache/maven#maven-model/3.6.3": {
    "jar": "sha256-F87x9Y4UbvDX2elrO5LZih1v19KzKIulOOj/Hg2RYM8=",
    "pom": "sha256-fHIOjLA9KFxxzW4zTZyeWWBivdMQ7grRX1xHmpkxVPA="
   },
-  "org/apache/maven#maven-model/3.9.12": {
-   "jar": "sha256-1EOiDLgBp/EW4QqA3R6/eqrnGCiA0Ql+BoHUmMReFos=",
-   "pom": "sha256-LYDN/cTWhXgP6cO5osi0Q3nIqoOZSdkuzs6dLsDS7tc="
+  "org/apache/maven#maven-model/3.9.16": {
+   "jar": "sha256-9Z2GpQfCQb8Xu/BQBQ0bi5wNNNUBCn4jhsPKt8g7k94=",
+   "pom": "sha256-ZIg//P2R3arbQYF0AjaoI7/giA4MIPW+7nS8Mqk5FKc="
   },
   "org/apache/maven#maven-parent/33": {
    "pom": "sha256-OFbj/NFpUC1fEv4kUmBOv2x8Al8VZWv6VY6pntKdc+o="
@@ -1142,83 +1274,93 @@
   "org/apache/maven#maven-parent/45": {
    "pom": "sha256-lP6Gnrm0zp/OOZXQXqhrFoyF2Sf50XvrgUoZYMdtfm8="
   },
-  "org/apache/maven#maven-parent/47": {
-   "pom": "sha256-gtARK6GQf/X9E6JIWCnJffZsaoHgdTWaVhpCL30VgtM="
+  "org/apache/maven#maven-parent/48": {
+   "pom": "sha256-zJ7thLkKlsvDOu/syT+suaSflgrWeJCRYsV5NWz+Esk="
   },
-  "org/apache/maven#maven-repository-metadata/3.9.12": {
-   "jar": "sha256-s2iGRt3nRCni4Euk1+FIL3IL1oq1OCSZAInQ2Mgh8do=",
-   "pom": "sha256-upeA3kmgpVJSGs95Hq+aJhDLi6uIlX+Yl0DyboAo/wY="
+  "org/apache/maven#maven-repository-metadata/3.9.16": {
+   "jar": "sha256-vD3UE7iaFraV81pdBJa1jqJ4fDC3tgYsEw0k1tdkcg8=",
+   "pom": "sha256-HAGLvWzVE7Q99d1kyCV5sUxBTTX5ngagw4eLBa4HCRI="
   },
-  "org/apache/maven#maven-resolver-provider/3.9.12": {
-   "jar": "sha256-eb4H9ZFwm0HTXj7eBiRKNEczD61GlJn9Xey3YGvgEAU=",
-   "pom": "sha256-vQ2tmeTdELdMeqtXiWMqsekvaerPqZX9MBWlAFOZcwo="
+  "org/apache/maven#maven-resolver-provider/3.9.16": {
+   "jar": "sha256-cqLWqtNwjixwi2WbKSrpWHpNFw7Ij0hGYpAxhzAiERg=",
+   "pom": "sha256-M3I7ukX/KhWBvChAg2t9nJqiYq9nb09hIi4Xm1bqiBg="
   },
-  "org/apache/maven#maven-xml/4.0.0-rc-3": {
-   "jar": "sha256-BjxCTLR/dRZBJdXuolFnuTHdaU40Jo1QJHN050IR3Rk=",
-   "pom": "sha256-nZZekiyqwDYkl9J7v6UaRI+UydcTYjZnnGhSNwb3KYI="
+  "org/apache/maven#maven-xml/4.0.0-rc-5": {
+   "jar": "sha256-pLetPjQQ4P62Q467YjHI4CRJzQL89kUbrtggAIoQNWQ=",
+   "pom": "sha256-pQMKSVjqpDsGfONgwpcxkL14uknuzOXq828ZaFPvyS8="
   },
   "org/apache/maven#maven/3.6.3": {
    "pom": "sha256-0thiRepmFJvBTS3XK7uWH5ZN1li4CaBXMlLAZTHu7BY="
   },
-  "org/apache/maven#maven/3.9.12": {
-   "pom": "sha256-IENuXKMcmUVmraXHPGuaLa69qte4+t1VGEczjvzoZ0A="
+  "org/apache/maven#maven/3.9.16": {
+   "pom": "sha256-WnYeMtPztdZacDRcq0oydzDB0gALuTW65ydtzI+oFzg="
+  },
+  "org/apache/maven#maven/4.0.0-rc-5": {
+   "pom": "sha256-hRSh6zmY8SItJFgJCcRXbVzw31PUBp27tMptNDE4AvU="
   },
-  "org/apache/maven/resolver#maven-resolver-api/1.9.27": {
-   "jar": "sha256-qJXSIig2ZqcyDdx2YV4uk6Qfq9k86aa/nd7jknK7h7Q=",
-   "pom": "sha256-mNwDH3Xyybfv7vNE4cdLs9AJxYTjboKg7D0mPSv+83M="
+  "org/apache/maven/resolver#maven-resolver-api/2.0.18": {
+   "jar": "sha256-aD5GBkP145WPs5qRZTytBM2HToPmQycvRRUWTXD/n34=",
+   "pom": "sha256-LCU1WXwGQQbYCIWE1D8DNYgadzNiiS3IcAh46vTj6rc="
   },
-  "org/apache/maven/resolver#maven-resolver-connector-basic/1.9.27": {
-   "jar": "sha256-O9mOOkJvmtyuOeN4bbIp4r534Ip0Ps2b4Vxe13vjpiU=",
-   "pom": "sha256-SU/XtbSLndZf9iTvOMkA58qrTYFVZ9yhum+52AJ4oZ8="
+  "org/apache/maven/resolver#maven-resolver-connector-basic/2.0.18": {
+   "jar": "sha256-BE4kkBODV8Z2S+zjxfMAyR0/2Y01Z+qplJbCDkgU2qM=",
+   "pom": "sha256-vgJ9eWzwhkJxYj5avK9uM5bZhBfrUdb0fFbpxO18OUY="
   },
-  "org/apache/maven/resolver#maven-resolver-impl/1.9.27": {
-   "jar": "sha256-KV1I6iqLs671GIiWfxBftiUZl9ER8Twy0okZ/ZsclR4=",
-   "pom": "sha256-zptH6K61jkbf0F64/Q/j6/4VKgb/DyO7QhJ9FXbNaRQ="
+  "org/apache/maven/resolver#maven-resolver-impl/2.0.18": {
+   "jar": "sha256-XEWjWTodTU1aYc2kg+Qy2U7GKiy2QkjCi2wYTwFaL2s=",
+   "pom": "sha256-SnvIGvT69hU6gThza76GaZ9vLQR7lfiY9nTy/G1qzRQ="
   },
-  "org/apache/maven/resolver#maven-resolver-named-locks/1.9.27": {
-   "jar": "sha256-s57NTamP2sUGjm9dFpEKcfTk1I6V4X0Qf2YD4Y8rP98=",
-   "pom": "sha256-Qe8scXDrBnLLe8l8qnZbrVOG1J2Tu+iuQwiHI4yOZpo="
+  "org/apache/maven/resolver#maven-resolver-named-locks/2.0.18": {
+   "jar": "sha256-Afl4VT3DU8SbqtM5aEOa2EESzpGhlqpCfySVUBfPYj4=",
+   "pom": "sha256-B1IfF4S1UTr32GtLaT7cMAktSgYB5v8zbexV3TGGSKg="
   },
-  "org/apache/maven/resolver#maven-resolver-spi/1.9.27": {
-   "jar": "sha256-HKsC9FvFjV9NjghOrwMvE+oaX8kCHYvXT4Ng67ZZPlo=",
-   "pom": "sha256-xjEONgu1tUOqDHpokrGOlkrdb+rzkXrIjIUmTtN3xnY="
+  "org/apache/maven/resolver#maven-resolver-spi/2.0.18": {
+   "jar": "sha256-xaK01FBLaHFqt4FC3M+Ht4rOGmc5Z/zTczRV8wSBaZY=",
+   "pom": "sha256-aRNhIf5bstiLKvQv7U+9TxRea7y+YU0Hr5z+lTYNBss="
   },
-  "org/apache/maven/resolver#maven-resolver-transport-file/1.9.27": {
-   "jar": "sha256-OYgmG9MeLnntqAKzlxmS/ORHVrAClVegXHuHHTw93vc=",
-   "pom": "sha256-SDIJnrOlNbGZA6iYuwP0zGVIht6wdmG9OPjLPwAuvlQ="
+  "org/apache/maven/resolver#maven-resolver-supplier-mvn3/2.0.18": {
+   "jar": "sha256-sGb/Key927Iv5f3GFeLetPLwEqBnhsBjgXwyK9RueP4=",
+   "pom": "sha256-elWluShQUtfY5fj8PByVosUwoJuehR7sddspbpLyw5Q="
   },
-  "org/apache/maven/resolver#maven-resolver-transport-http/1.9.27": {
-   "jar": "sha256-cj89nXF6aT0KrFieJmuZX3bpxj7dSOzIoM+ehqd+RZw=",
-   "pom": "sha256-p+rm1UpJDu3yhhk9fygPfpfYlYjafVrfEX8BMwmNvi4="
+  "org/apache/maven/resolver#maven-resolver-transport-apache/2.0.18": {
+   "jar": "sha256-PdsNvcn02e2OgC82xefSzTXBElsgW6kS7G5WiOhcVYo=",
+   "pom": "sha256-XNG8pCz/+wx41zOghMsCB+mycW8Dadg1cBvZmMMDrFk="
   },
-  "org/apache/maven/resolver#maven-resolver-util/1.9.27": {
-   "jar": "sha256-dKElSPDWqtE8coZmKIwegSAcJL0Fu05OyMFVhRezeac=",
-   "pom": "sha256-srPHd0zcYYh9qBS0IzjJQhururmx6Hw+ZJOIX/2lMjE="
+  "org/apache/maven/resolver#maven-resolver-transport-file/2.0.18": {
+   "jar": "sha256-3lRuezRV4IENZF0T8lnRfi/yRpyt0XJNxbyw59Gi3RA=",
+   "pom": "sha256-c2RZYNJ2NQeG3mt7xl2WdgC26nWHZsAA8vbr49cBDAg="
   },
-  "org/apache/maven/resolver#maven-resolver/1.9.27": {
-   "pom": "sha256-iSS0FxHM4Fj4PEbXmtg9bgTtzxPtVjHsERNWVuC4f1Y="
+  "org/apache/maven/resolver#maven-resolver-util/2.0.18": {
+   "jar": "sha256-L8cnDdKlNV03aKahQlz6wcPrkPmvr3um+nCXSP4Lc/Q=",
+   "pom": "sha256-EXXJHApNtUe89fiWgGZ/BJL/xj4W8jKTRL4mFWmj6h4="
   },
-  "org/apache/tika#tika-core/2.9.2": {
-   "jar": "sha256-jEP0irinhPLNqKOG1fQlBg1X4yMtxrSfmRUCmsHwt4M=",
-   "pom": "sha256-TxIXOh/Vd0LvjiscibTz/w7ahlziwt61dO0rAgeFqRg="
+  "org/apache/maven/resolver#maven-resolver/2.0.18": {
+   "pom": "sha256-JevJq3zVZWT4acF4gl8aFvk56libyQbSvL8gL5OAo1I="
   },
-  "org/apache/tika#tika-parent/2.9.2": {
-   "pom": "sha256-LxxDihtWRIkbnevCqgaZZzFkuVX8ErFdSO7HU2rnnQs="
+  "org/apache/tika#tika-core/2.9.4": {
+   "jar": "sha256-zFqrEp3XAZDpJ0Cul2BcC1Vj341rZrGvl7jFn1iKL9Q=",
+   "pom": "sha256-qj5NlX4vETPI0wMhiucl53THMydhy/ejHAyLN3RKQF4="
   },
-  "org/apache/velocity#velocity-engine-core/2.3": {
-   "jar": "sha256-sIbO6P2Bg+JAtK/PVP447DPdjrDaQUY25b96pNmFZik=",
-   "pom": "sha256-1CQqYXQkPx5oBDRXG6TmoduuGZwLw1Cph9X7nDzh4NM="
+  "org/apache/tika#tika-parent/2.9.4": {
+   "pom": "sha256-LKXXnvo8FmnQnYgSVrazOdeAVaXWit1x/sh9VxJs59Q="
   },
-  "org/apache/velocity#velocity-engine-parent/2.3": {
-   "pom": "sha256-TA5KkvaHDzmblG1bt4nRd+SkeUEUfD/dwubwY+nLlts="
+  "org/apache/velocity#velocity-engine-core/2.4.1": {
+   "jar": "sha256-HBkVfRFx1WAIjkhb6XyTp6L36fVuUX8KMCc8XDnfYjE=",
+   "pom": "sha256-rHzZTw2fs5vLo7KCh8TEAAXcD1OphvtYfk9npMyz5bY="
   },
-  "org/apache/velocity#velocity-engine-scripting/2.3": {
-   "jar": "sha256-PspyQVbBrSBlVfBSx4POm2Cc567wLYW5AvdHxcdNUKU=",
-   "pom": "sha256-pURg2E/7W60V6jOgR47ZzOWGvxqpN0P3YHM96MBkaTE="
+  "org/apache/velocity#velocity-engine-parent/2.4.1": {
+   "pom": "sha256-jvtmG34bRLegVvI2UKsrQ7j82wm74uw9PQIYXVZY/Uo="
+  },
+  "org/apache/velocity#velocity-engine-scripting/2.4.1": {
+   "jar": "sha256-QpGLyXKgNo0gJtZa73D66r5Qwk1N7ytqtLK/qedCZus=",
+   "pom": "sha256-mXoF2bcTXoZgtNqdL5G93P8qIody4rhs92QhfmfGSSA="
   },
   "org/apache/velocity#velocity-master/4": {
    "pom": "sha256-eirHPJDdEEtaB+bizQPpXsKNKfO4ME891//87LBJcS4="
   },
+  "org/apache/velocity#velocity-master/7": {
+   "pom": "sha256-lDoEbB/jayizzqEfsNNOi4NrJFQzCH+PqRbAp1I5MYE="
+  },
   "org/apache/velocity/tools#velocity-tools-generic/3.1": {
    "jar": "sha256-gljP3KoWEn81/+YQo/pPdrfr5RuIkixzxO45zo83jOU=",
    "pom": "sha256-pvUMs/QTh1wDllImnSqJ+IeNDZ/IzGYvwTWRyiDYR1g="
@@ -1231,33 +1373,25 @@
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/bouncycastle#bcpg-jdk18on/1.82": {
-   "jar": "sha256-N26FYv4FbKDr6VROtArD5KqIeeFD8Af+ZHQhBge2ZH4=",
-   "pom": "sha256-CiCE9BuMQtaxtRo3eIdoOioh3SYfmfs79RDkUrvZMBU="
+  "org/bouncycastle#bc-jdk18on-bom/1.84": {
+   "module": "sha256-iKuIhKXnQS6Y8JHBRu7BRNeej4yVjzgLwtTNDwrUaGk=",
+   "pom": "sha256-8O7pMr+yRrDfvrwIkmE2TGA9ut6tGPxV/WNCwXxW80w="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.72": {
-   "jar": "sha256-VqBUyxcNQfsfi6CylWiAYli3/+/cXpi3fvltR0Dz1rw=",
-   "pom": "sha256-KFuL5ZWHD2HXXniBsPtO3C0ao30KecT8j/Lczx2caf0="
+  "org/bouncycastle#bcpg-jdk18on/1.84": {
+   "jar": "sha256-wOYwOg11iQQPQAlQ7O6HoUuBMS6E7RXlOQ67DEVm3as=",
+   "pom": "sha256-JCtTnGIwc2CGYUD9b3KOt7ARqFStRf9DZ9yDUtOhnjA="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.82": {
-   "jar": "sha256-vccj4gg0gyrGrxNstbX/BeQ7cdT6FRzGUQ2SEu4IbmM=",
-   "pom": "sha256-9ZxFA6pO73U+GBOvaX5XtEbzNZMCXlUOuudLDz3+kK8="
+  "org/bouncycastle#bcpkix-jdk18on/1.84": {
+   "jar": "sha256-yH8W7Z5exhvJQVHp82RqxE5QzUSBIc6ENn+kt+x+wbs=",
+   "pom": "sha256-wSge1er48+QFVX56UgXLbzzfdT+E3psagVx16965mSo="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.72": {
-   "jar": "sha256-OSh/IginU9tBn1ylKdbIDwlGFKp015AzESazyca4X9o=",
-   "pom": "sha256-47ttnhNGz8Iw4JAPF35goSttviEqkuHNLPseSNTASDk="
+  "org/bouncycastle#bcprov-jdk18on/1.84": {
+   "jar": "sha256-ZNbFphIfzZJxUt0YLL7Tmv4P2mQalw2bzAycsYWLJzE=",
+   "pom": "sha256-znq7SpG6XSpz/fF6PfR2LjYFoDksx5g+8vGuFs04TMM="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.82": {
-   "jar": "sha256-FM3i/fqoiQSAqOW2es7vDJD5ZoLB4jwTO6/cngsyVc4=",
-   "pom": "sha256-IIFtWAs+mNGQCnGsqBnsns7HimpKN+ejwMbCeTkDlD8="
-  },
-  "org/bouncycastle#bcutil-jdk18on/1.72": {
-   "jar": "sha256-RTd/22VgqXHupyX1B9kf1rj70Hl9Yb/Ibyy2U8WBhqQ=",
-   "pom": "sha256-VwEEzKwN+inkb7ZAL35qchcCwlXe9DvjAcassYwl520="
-  },
-  "org/bouncycastle#bcutil-jdk18on/1.82": {
-   "jar": "sha256-RCBpGVitHAuidabW2KYxetvb3JJ3BVtqcqqJyIzajH0=",
-   "pom": "sha256-pel6j6ALh5IPPwsFA7ri1GGx4mEsVviGirV554QqHEI="
+  "org/bouncycastle#bcutil-jdk18on/1.84": {
+   "jar": "sha256-s3ThaWNCH7nPsBzCDXrY/S+LgYjj7vDsColl4kX3YZo=",
+   "pom": "sha256-Cwy4GmXuFzfVEoY1Cp5WSJM2uPmQgZj+vQSUJD7qKXg="
   },
   "org/checkerframework#checker-qual/3.12.0": {
    "jar": "sha256-/xB4WsKjV+xd6cKTy5gqLLtgXAMJ6kzBy5ubxtvn88s=",
@@ -1276,27 +1410,24 @@
    "jar": "sha256-jQe0l7uN6xZ+5TKcrofvIEODO/UuTxWlqTec7ER6Wys=",
    "pom": "sha256-elABq4gQW083xPqzti2XcxYpChP4sUxmhPJfKjLv3vE="
   },
-  "org/codehaus/plexus#plexus-utils/3.6.0": {
-   "jar": "sha256-J+8TDjLCNgkOQI+1SY2Uy56ibRQHD7HImF1ge2LQmNE=",
-   "pom": "sha256-YTgwBIFHHH/mrrEV+RKWH4huGkbunCvShBtlGEgk2ig="
-  },
-  "org/codehaus/plexus#plexus-utils/4.0.2": {
-   "jar": "sha256-iVcnTnX+LCeLFCjdFqDa7uHdOBUstu/4Fhd6wo/Mtpc=",
-   "pom": "sha256-UVHBO918w6VWlYOn9CZzkvAT/9MRXquNtfht5CCjZq8="
-  },
-  "org/codehaus/plexus#plexus-xml/4.1.0": {
-   "jar": "sha256-huan8HSE6LH3r2bZfTujyz1pKlRhtLHQordnDPV0jok=",
-   "pom": "sha256-uKO6h7WsMXVJUEngIXiIDKJczJ6rGkR9OKGbU3xXgk4="
+  "org/codehaus/plexus#plexus-utils/3.6.1": {
+   "jar": "sha256-BaY+/9Z+LWudYQzILivXRzKJ00gC5XpSmygRDyivVnk=",
+   "pom": "sha256-yDlzc3ga9kCnbF2ojxZ0KTtPyaI5HQdo7j/HkYg7BA0="
   },
-  "org/codehaus/plexus#plexus/19": {
-   "pom": "sha256-jT5Rw5Av11luVI6rEh6/aw1KpzhXB38mok/Ib5uEVbQ="
+  "org/codehaus/plexus#plexus-utils/4.0.3": {
+   "jar": "sha256-Qh/27RRsU6nU6q3o9im1KxKvcYcQHxvQbCxk6QQBnzw=",
+   "pom": "sha256-NXNmWPP+Hvo5UIbJHfJZJmT6+iTD8mCP2roRNtF/02A="
   },
-  "org/codehaus/plexus#plexus/20": {
-   "pom": "sha256-p7WUsAL8eRczyOlEcNCQRfT9aak61cN1dS8gV/hGM7Q="
+  "org/codehaus/plexus#plexus-xml/4.1.1": {
+   "jar": "sha256-4JsfzEbadEoOTavnA/KHzhM7Yx6pXG4aioLrrSsaKBU=",
+   "pom": "sha256-z4hxHMW/kIkzRxDnJ2FglUB88EuWg3Vnfg3aqYqlfg0="
   },
   "org/codehaus/plexus#plexus/24": {
    "pom": "sha256-iaG8eeRsNasQi34hW7LFwhX/jzrxrjz++C2aKzOwbFE="
   },
+  "org/codehaus/plexus#plexus/25": {
+   "pom": "sha256-+qeUfCAglnrQySslnun6Nh0F6QzQNtF8NwmLse2uo6M="
+  },
   "org/codehaus/plexus#plexus/5.1": {
    "pom": "sha256-o0PkT/V5au0OpgvhFFTJNc4gqxxfFkrMjaV0SC3Lx+k="
   },
@@ -1304,6 +1435,10 @@
    "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
    "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
   },
+  "org/codehaus/woodstox#stax2-api/4.3.0": {
+   "jar": "sha256-fIBfNhKeqfpCtpYJO3rh6yC7bM7GXIKA1vM9tWCcpeE=",
+   "pom": "sha256-hYi4hxgX4o509kfkFRHQC98/kzBEY/dGslZZ8oPa8ik="
+  },
   "org/commonmark#commonmark-ext-autolink/0.21.0": {
    "jar": "sha256-PNV9XR295yTmcAxTpZBTS7JPPiaV/zUF66MtxMd4G6k=",
    "pom": "sha256-1OMcYi/1xtxZ/hpD4QiajBEETj33kLNAGh+IkrT5HhY="
@@ -1315,66 +1450,79 @@
    "jar": "sha256-gQhKcDUEb+MG8NvxbvV6aNCO5clwBOqGfmK120bpivs=",
    "pom": "sha256-RhGg7TfAGTzGANRRrUxFfT0NVBxaxlbI2ANL0s0NB1g="
   },
-  "org/eclipse/angus#angus-activation-project/1.0.0": {
-   "pom": "sha256-xbpJl8zRYQNHMGsM23caRKv9qhhzIkogdZVQ4Q8inNU="
+  "org/eclipse/angus#angus-activation-project/2.0.3": {
+   "pom": "sha256-00lnOGg3iZZGKSpFGj7PHk79EmLCkbN9FeENPZDsK80="
   },
-  "org/eclipse/angus#angus-activation/1.0.0": {
-   "jar": "sha256-43r/FH4Y7UjFCqn7eMyF50eMv9ASV7AtU9OhhtGDIkU=",
-   "pom": "sha256-L8eRQlvvS53yjp80ZAXMCeDqN369YQJjiNqEDGGhsPw="
+  "org/eclipse/angus#angus-activation/2.0.3": {
+   "jar": "sha256-pr01xTjPkP/5Qa1iWMQMCPygtcnD9TbGVxFPJ84FJ6c=",
+   "pom": "sha256-NcnhYgmychJhNU6K6pcWJmSK2dQgHSIb2WkB2QA3LaA="
   },
   "org/eclipse/ee4j#project/1.0.5": {
    "pom": "sha256-kWtHlNjYIgpZo/32pk2+eUrrIzleiIuBrjaptaLFkaY="
   },
-  "org/eclipse/ee4j#project/1.0.6": {
-   "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
-  },
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-bom/9.4.54.v20240208": {
-   "pom": "sha256-00QQSm7mGdplmEA8JdA6qqrw9U6WRv01EkWN9Xyarrg="
+  "org/eclipse/ee4j#project/2.0.4": {
+   "pom": "sha256-XO/uYuq5SfLTEapN1boARkYmDF3j39fIsx4mIg01dPk="
+  },
+  "org/eclipse/jetty#jetty-bom/12.1.9": {
+   "pom": "sha256-jDNl1cK3yBMcJGaAcUuUSVm1kg/rMyg0V05ZoU03hL0="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/5.13.3.202401111512-r": {
-   "pom": "sha256-h/d52RwFAmJDm6CAf856MyW22N1+hlZdC8WnEGpLnMk="
+  "org/eclipse/jetty#jetty-bom/9.4.57.v20241219": {
+   "pom": "sha256-+tJov0t7m/0ZBcUQhu4gN8TjhTcfjErSWLN+uqn5Wss="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.5.0.202512021534-r": {
-   "pom": "sha256-fjiAaoU2kaSdsW6sg2/mtiYnaUOxCLZ3VKPVx0D7vA4="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/5.13.5.202508271544-r": {
+   "pom": "sha256-GNUj6cdVC2R4EbdYjacO2krRr/DioIx3cDa9eTDNzM8="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/5.13.3.202401111512-r": {
-   "jar": "sha256-2st0wosIm8N4+MKh3NpREMIPUhJPWgIK7yaE1w738bs=",
-   "pom": "sha256-inan72s3SAx8/Uq8iDiX91KCUWeS/wt6qJnbJ/hXlt8="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.7.0.202606012155-r": {
+   "pom": "sha256-S4qHPLaFhEH/MSUDTbVU0leSL7cIIEeVtyAZDW+05iE="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.5.0.202512021534-r": {
-   "jar": "sha256-FZe8eKjYwBFpdtRqlIcqLMKGVnDrpNsLn1GBGzSTbXI=",
-   "pom": "sha256-bJVN/BDxwwG9uiXT1jCfd0eYBDY891VuUei7NxRVXGQ="
+  "org/eclipse/jgit#org.eclipse.jgit/5.13.5.202508271544-r": {
+   "jar": "sha256-Yc42OxD4HpfKKVQ2ig9t25nWIIoM8LrmImAb+AL03Wc=",
+   "pom": "sha256-gU1+WzfzmLIEBFo8yibyHLkG+aTSJd81mIZvB/9mGFM="
   },
-  "org/eclipse/platform#org.eclipse.osgi/3.24.0": {
-   "jar": "sha256-eJRUAUwVDyrfaBzYD47PSYF9k+15DzZZs2LcoHreh7g=",
-   "pom": "sha256-ok2dkGpHjhJrIZqdJFGLgztm2ksQP5Y+ILkFC+virhU="
+  "org/eclipse/jgit#org.eclipse.jgit/7.7.0.202606012155-r": {
+   "jar": "sha256-onxHjV94vD2VRh8VOmDv3xYjknUCxopFetmplaNcWnw=",
+   "pom": "sha256-owH00aR2nxrSVstU54V6Uq8n59A+UMo8UPTLZDw98SY="
+  },
+  "org/eclipse/platform#org.eclipse.osgi/3.24.200": {
+   "jar": "sha256-v+g/zR+gNOuamGs8tuXisY27rLZ+q9qtLaMoBOzYxlo=",
+   "pom": "sha256-sMVs+qxqcAh+RUJXzABLfTb7uYk9vu5N64fGISWGERY="
   },
   "org/eclipse/sisu#org.eclipse.sisu.inject/0.3.4": {
    "jar": "sha256-jA5qp/NVkwFvLF54tgS1fwI82so1Yf4v428rXbuuHRY=",
    "pom": "sha256-Saxifhz6hg4RT2WHMX+Jl6dwBqnnpJhpoZX+4yuyiRM="
   },
-  "org/eclipse/sisu#org.eclipse.sisu.inject/0.9.0.M4": {
-   "jar": "sha256-HL16llpeKp6oI7qzEZYqTlqlwkBwW9utWlK0D/36EAQ=",
-   "pom": "sha256-M5ZrOr0SkIABtwdojft8CZCLHoZVbcP6wehRIqaG8Fk="
+  "org/eclipse/sisu#org.eclipse.sisu.inject/1.0.0": {
+   "jar": "sha256-OrjXv+aPO27JXBoKR+Yo7byddukGNMsKC6Eh+7EbjkI=",
+   "pom": "sha256-6g+5Pa/sit3iGM4qEfD4Tr7CuCLB2b6LLtnNYe1lTPM="
   },
   "org/eclipse/sisu#sisu-inject/0.3.4": {
    "pom": "sha256-ErEHZrVDwsNqCFMQPlobyTANGqOUBnyJ2Oa+XfIUykw="
   },
-  "org/eclipse/sisu#sisu-inject/0.9.0.M4": {
-   "pom": "sha256-DIKclkHMrIcNfX/wEsu62ER+kS65om0NcoPwnLpEwNk="
+  "org/eclipse/sisu#sisu-inject/1.0.0": {
+   "pom": "sha256-mGVqqaSEEHisfv3irn/aqHckwfUEr+p6QVGs0+0Gb8I="
+  },
+  "org/glassfish/jaxb#jaxb-bom-ext/4.0.9": {
+   "pom": "sha256-8bl82lzgJEeipa5UjKBWLAmnG5EIPAKiYNvyNqxmNJA="
+  },
+  "org/glassfish/jaxb#jaxb-bom/4.0.9": {
+   "pom": "sha256-pPfemUCluPrtNJHTbb5wzuZ0Uv56hk81AeZUERDzfR4="
+  },
+  "org/glassfish/jaxb#jaxb-bundles/4.0.9": {
+   "pom": "sha256-zz0cITYuaFuOdOrlDGGFnMjJ49jOcqfAdvxP87ejdbY="
   },
-  "org/glassfish/jaxb#jaxb-bom/4.0.1": {
-   "pom": "sha256-lSK+rNDHwC3Mi7VDMA6Eolu8wPfREPEwr3Z9yX1eP5Q="
+  "org/glassfish/jaxb#jaxb-parent/4.0.9": {
+   "pom": "sha256-+mM/q81Mkl5U+S7evaE7BI1jQSSUCnZN+7COcxJIGm8="
   },
-  "org/hamcrest#hamcrest-core/2.2": {
-   "jar": "sha256-CU9dkrS32ciiv1PMadNWJDronDSZRXvLS5L37Tv5WHk=",
-   "pom": "sha256-9/3i//UQGl/Do54ogQuRHC2iAt3CvVB2X4nnxv+M590="
+  "org/hamcrest#hamcrest-core/3.0": {
+   "jar": "sha256-t4o6gWkvQhzAH8F97ZpF6ftvOUnHEvjsTQHaa4wGvG4=",
+   "module": "sha256-gweKVn1bT3j27cznGvQfDnRjmIELze3N/QLiRVe8mmA=",
+   "pom": "sha256-1kyZW1baUn0+fhhmuRkNmL0QuYanfYET7EVQeZ44WqQ="
   },
   "org/hamcrest#hamcrest/3.0": {
    "jar": "sha256-XWa2pKaAdVy27XyxBPp4Ne9kRmdYb/Bzet65d8Oezbw=",
@@ -1444,9 +1592,9 @@
    "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
    "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
   },
-  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.0": {
-   "jar": "sha256-DGQgOZHQIy2YnNXjZtYCjSexsIckCBgXi9UMJo7qtW8=",
-   "pom": "sha256-N51JdplIjLxv11nTN2QrRWLD2lI4g8NMH201PgZZvJc="
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.4.0": {
+   "jar": "sha256-mq3FHFiOdsjPPYPUCQ5GpLaH8u2qH99lqp/kQiMpSSc=",
+   "pom": "sha256-chmTkfj8cneq1l3owN3xiekzupPXw21DBBuEVqPITCk="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -1514,218 +1662,214 @@
    "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
    "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
-  "org/jreleaser#jreleaser-artifactory-java-sdk/1.21.0": {
-   "jar": "sha256-cRhlNuCz/7g71ay5WaEz/DI+zda1gurqfaakBws0S9c=",
-   "pom": "sha256-zJmZ8wxmDqHwiIqnMektqZw1Aqv4M49r4S/qlKowm68="
+  "org/jreleaser#jreleaser-artifactory-java-sdk/1.25.0": {
+   "jar": "sha256-GZc0hIFT+htn/gP1j7R4/4OPCPUB2a4xZZUg34a1jck=",
+   "pom": "sha256-gSqlspTW6iRmsLX5dYd8VLdGFtZNw5Nf0reyi9mlYjk="
   },
-  "org/jreleaser#jreleaser-azure-java-sdk/1.21.0": {
-   "jar": "sha256-UbX741sXvRVPKkG1+MP6kdQASAWuRJiUW4u0reOnW0M=",
-   "pom": "sha256-FJ8ndfrOsVfer8L4jBCb+AyTC840UpnWnVC3aqSfAnA="
+  "org/jreleaser#jreleaser-azure-java-sdk/1.25.0": {
+   "jar": "sha256-Bzcsaw5xaks5cvqVHfeMEA1YGM9sZNQXrY0xIKOMeJg=",
+   "pom": "sha256-SaH8PUtPQ/RF/8MzMmLgXYorwvNYY4k20qDpB4iJ0JI="
   },
-  "org/jreleaser#jreleaser-bluesky-java-sdk/1.21.0": {
-   "jar": "sha256-2+TSy+L98PoqBw67zY9IVjX1j2OEhWUZuNJB0UKmwsA=",
-   "pom": "sha256-G45G0x+yhrYGiOlufwKah0TfJX4V5hgGS3K3f0OSLSE="
+  "org/jreleaser#jreleaser-bluesky-java-sdk/1.25.0": {
+   "jar": "sha256-gY6ldoYuG0u5IsZJofZnM8mRx4noN8qXKCy0dD2jzWg=",
+   "pom": "sha256-lr0DOQThHt9d9pNCd3yCA+gfveNNQQ9zLbg2IPTGaAk="
   },
-  "org/jreleaser#jreleaser-codeberg-java-sdk/1.21.0": {
-   "jar": "sha256-JZM94ZtHyBtVUQlxxVerk1syxo0G6KDD84Jex4uEqLk=",
-   "pom": "sha256-9skW9t26wBo57UHkeQhABTfVIty/qZQaSADZnz06sKo="
+  "org/jreleaser#jreleaser-codeberg-java-sdk/1.25.0": {
+   "jar": "sha256-xMY0L0ahk4d1QVog8v5GTm8c1GXwNRNW8eJ8kuNJ//s=",
+   "pom": "sha256-3nfNqyfqO+Ed4s+quND4kqAlPMRq8lj5o80sEzkRUWc="
   },
-  "org/jreleaser#jreleaser-command-java-sdk/1.21.0": {
-   "jar": "sha256-s/RjG5ROXAFfkZ4R7dY0xvJzoAfs5gVN58pKJWhAtJc=",
-   "pom": "sha256-1dlOKFGIRL6k+0YNikvcGYKrwrbAs+Fx/+QOWXpzJwk="
+  "org/jreleaser#jreleaser-command-java-sdk/1.25.0": {
+   "jar": "sha256-rKq7pUpjI9B+IZL1HuxQKBjJr94qWI9swez90dMlMBQ=",
+   "pom": "sha256-7U6bN3DiWYPWdkMHE3rOLe6fbVKhMZuvSialGi20/S8="
   },
-  "org/jreleaser#jreleaser-config-json/1.21.0": {
-   "jar": "sha256-DyJznDeQVI0SKHgPn3WG0LEYxCtskjgJlU1dI5CDIJk=",
-   "pom": "sha256-996l34e/q1rshQvSFNjtVzC2kGFaJYDAU2WWC+/jmnc="
+  "org/jreleaser#jreleaser-config-json/1.25.0": {
+   "jar": "sha256-JsPQmGYeWJkYhDX/UlXGBHvAZ27+psDdEC7Xom+QbPA=",
+   "pom": "sha256-gSKdshaOA4tqtRtjIkBlekjY1vqKFcIrlqO8cFoJiSw="
   },
-  "org/jreleaser#jreleaser-config-toml/1.21.0": {
-   "jar": "sha256-ziXxpl5UUHg6aRcAU3C/CFm19rAjF43dl1DUB5VLtgw=",
-   "pom": "sha256-rOqnTX3ZF3t11KUoAmQi8LrAzg0tmUltiPvgGHqUz9E="
+  "org/jreleaser#jreleaser-config-toml/1.25.0": {
+   "jar": "sha256-hBZMjCft8g0T9pKrJCHpADBMXiyB7WUqpRWbViN/NwM=",
+   "pom": "sha256-TJacwKXUG61M1HukVZjkxE6N9dmlQvVy0igT7Xz1vPE="
   },
-  "org/jreleaser#jreleaser-config-yaml/1.21.0": {
-   "jar": "sha256-VMHCenLkqW7rLy5U2ftCwUKiBLg28sPFKKHgKB8cw5s=",
-   "pom": "sha256-sNF+GjMImbAbiCO5p5JuZl6b/qf7n1K6F1R7EHqYlGI="
+  "org/jreleaser#jreleaser-config-yaml/1.25.0": {
+   "jar": "sha256-d6aF64lwEPn3THuOjNdfAafZROveOCMXM//uxwdZzHw=",
+   "pom": "sha256-w04ZOlZSIG+dQPCMuXcVIKnYBgmu/P+gB9E7yDJ72Sc="
   },
-  "org/jreleaser#jreleaser-discord-java-sdk/1.21.0": {
-   "jar": "sha256-a30zXiyEHVIFZWrpl5C8KzYdynKD+BBJSwE4qvplvRs=",
-   "pom": "sha256-LfzSxCKVsg3GVsQZapYnZdHxWt8/l6cDqomECgSmHSc="
+  "org/jreleaser#jreleaser-discord-java-sdk/1.25.0": {
+   "jar": "sha256-RKGtrUHPdUxdAeOjhKH5wR50m+3WSSNOfOUF9SVQDh0=",
+   "pom": "sha256-itss0zpLgl4FazVB5/AOPP327PKJmz/uX1OT005XRdY="
   },
-  "org/jreleaser#jreleaser-discourse-java-sdk/1.21.0": {
-   "jar": "sha256-BUTbHIqgjwrOehtaeEzEH0td79dKcx+ALXbPfRt2K3A=",
-   "pom": "sha256-DuZorWVVAlnD7CTln0ojHVg+mM4IQHv+DoNQUzhUpGg="
+  "org/jreleaser#jreleaser-discourse-java-sdk/1.25.0": {
+   "jar": "sha256-HFZpTn0R69iZsoikkdjm4WXplXG6mNWh80p0wvqh848=",
+   "pom": "sha256-83SBVpxDVf+D0q4I2GuTT5qGDidw1JW/IzwdLaA9RRU="
   },
-  "org/jreleaser#jreleaser-engine/1.21.0": {
-   "jar": "sha256-TiUbKw+Oo8vzuTn3EDH/BYRW+bgAUrijXNz27uViBvU=",
-   "pom": "sha256-DZsTqSyixsvIi1eQTpWipuve+sZEAowiFLWnKgYGYgc="
+  "org/jreleaser#jreleaser-engine/1.25.0": {
+   "jar": "sha256-VqM+XXD4rWsSotCv2FUL7KU1b0/tlpLEfKJJRjPcyOU=",
+   "pom": "sha256-kn9g4QDIXQ08Jq/dSv5hSEsT2px+nOKi2ViOQt0u28M="
   },
-  "org/jreleaser#jreleaser-forgejo-java-sdk/1.21.0": {
-   "jar": "sha256-bXSmfdegJllmZpn8IF5hukMMf60JwMZuPxGN5DCED6s=",
-   "pom": "sha256-aDQacMIXZtob7RBWM6CiWq1LQCgLMFJ8kZcgX2apaz4="
+  "org/jreleaser#jreleaser-forgejo-java-sdk/1.25.0": {
+   "jar": "sha256-bt3ozeo9bhFhpByItvYbeZSnYEfViS4rX4Yj80l9hcs=",
+   "pom": "sha256-9uuvpS29sb1L2UDzltVkK64+5XbEjqAGWVj5vBEx6A0="
   },
-  "org/jreleaser#jreleaser-ftp-java-sdk/1.21.0": {
-   "jar": "sha256-2IKCEO5PGjKEI2HIYBEhtH2l4cInhmwfrKZqz/1Tktw=",
-   "pom": "sha256-DMyCLJndMwGOZNn8Xy6ESif9BVH9PKF0U9uGCM8brMw="
+  "org/jreleaser#jreleaser-ftp-java-sdk/1.25.0": {
+   "jar": "sha256-qLFh6bE9J4iGd0N5Sjdqsd6vXEIZW0z8w4ampSV6a7Q=",
+   "pom": "sha256-4w9AFHY9tnUljts0kn1CUDYW7d3wW6fAy47SNoBxgVk="
   },
-  "org/jreleaser#jreleaser-genericgit-java-sdk/1.21.0": {
-   "jar": "sha256-YWO4BOVW49tCDptipNHmd9d81SMOIxBpV9jAkKfcfec=",
-   "pom": "sha256-HNzP2XvWVHLSXj4qAF1ueMJxtiZ/xjZuDCEF+GH+Vs4="
+  "org/jreleaser#jreleaser-genericgit-java-sdk/1.25.0": {
+   "jar": "sha256-03TUdXq9jhq5nHY5+Yq4vL8ECXihdp0SA/6cUd/7MUM=",
+   "pom": "sha256-+RKTgB4a++BZMMHTbQXb0q42la7oIDZVoWYk5J4AvUI="
   },
-  "org/jreleaser#jreleaser-git-java-sdk/1.21.0": {
-   "jar": "sha256-tTjhBhyd7DqFeu9zjws1hoc/3eD0QjsXKgGkDyrIrvc=",
-   "pom": "sha256-3wqRNqD7vZVGQdFKPRkAh0ZdaWy0TRpFhjAEFZdC2yI="
+  "org/jreleaser#jreleaser-git-java-sdk/1.25.0": {
+   "jar": "sha256-ryQIAuAqax+uKiCuOIT2w47bTTnmjFQYGAxhuSvUk38=",
+   "pom": "sha256-Dq2W+IXIeierAwMspvDgjpwdkcFNh9xTuKI+qBvPlOA="
   },
-  "org/jreleaser#jreleaser-gitea-java-sdk/1.21.0": {
-   "jar": "sha256-2sxv3ON/sLvBF/0rTpvY23YfgEhuFSHe482gRjTM/40=",
-   "pom": "sha256-xGPR0ZRe6j/Gmh2PVFIT2VT5rCcw9dxcv+x0ypDcsd0="
+  "org/jreleaser#jreleaser-gitea-java-sdk/1.25.0": {
+   "jar": "sha256-QFDsgK4VO6q6QT/7VuGCEBuJDua8lGWWBhYGCx9wz+8=",
+   "pom": "sha256-rr/CIDu3EqY2C/U7chWMV0S9HIEblD1xgOZMDGFqR4c="
   },
-  "org/jreleaser#jreleaser-github-java-sdk/1.21.0": {
-   "jar": "sha256-/lVIW7cFbyP2Eki0rS6nj3srtxgKWkroTtDS98j/fvo=",
-   "pom": "sha256-4+pv+OkmicTM4P/QrWWtMX+smQEPmRwx1MvWCMxYLeo="
+  "org/jreleaser#jreleaser-github-java-sdk/1.25.0": {
+   "jar": "sha256-aVcGMboJiWDw2hPqNiX+awIU0rxj9pZTtXEPTRBjhHI=",
+   "pom": "sha256-mq5yEcZCW7mQwOfV+aOMoBZzfmS3B+Pho4WKX46KGH8="
   },
-  "org/jreleaser#jreleaser-gitlab-java-sdk/1.21.0": {
-   "jar": "sha256-k3OsFqAU5mLDMtHO+xSf+93CdeJ6l8Kn2vMVd1xb4Mo=",
-   "pom": "sha256-hfnKgA1f/5FhuG1PMjGluHM2P+OJ7Lt1MLPe5A6H0dY="
+  "org/jreleaser#jreleaser-gitlab-java-sdk/1.25.0": {
+   "jar": "sha256-cCpfb50VrR5Ay1zYOM08iLoc0snvY8noraqB62ylBb4=",
+   "pom": "sha256-YxdPYtddPmw/b6VUOzN8pmB6fUWv6ReHGtamWmDcPmg="
   },
-  "org/jreleaser#jreleaser-gitter-java-sdk/1.21.0": {
-   "jar": "sha256-uGCO5axGGt/0b/D6/VsDIU2RoASMiegzKREv6y+No6A=",
-   "pom": "sha256-bqTNWC7waNJ8h2/Fe4uHLtq3w7orYJVBO9KOSZU1pZo="
+  "org/jreleaser#jreleaser-gitter-java-sdk/1.25.0": {
+   "jar": "sha256-Fc1IVXhyntGPOvk1ucKg8X74DW0wc3rjpEeG0D/vyc8=",
+   "pom": "sha256-5y3NxkGOg26dNngYQK7Ba4HzIkCHZkzycCE8z2bdXEA="
   },
-  "org/jreleaser#jreleaser-google-chat-java-sdk/1.21.0": {
-   "jar": "sha256-VSBSpyCnEJvNVH/VsuK20DiX8f+HrFl3eEdcznsx2xk=",
-   "pom": "sha256-a+JKY/PaFyrIZ+8g9KAFYC7Bvkge1cgrvIdQfSck7lU="
+  "org/jreleaser#jreleaser-google-chat-java-sdk/1.25.0": {
+   "jar": "sha256-UMQdr68so8RpEZZr0ndiIG9ViNZ5FY8HqRmpm3vI7Ds=",
+   "pom": "sha256-mmpTt+UJdPIbXiDut57sxeKdmpat5M9crUjqqMy7Hp4="
   },
-  "org/jreleaser#jreleaser-http-java-sdk/1.21.0": {
-   "jar": "sha256-ZHkt0HTo+n/+fdX9EVycZjbwA8umy1a1vKfpQ2PBZ2Q=",
-   "pom": "sha256-NG1PWXF5W635Ie+wvbq4g2TtzMuLm0d59CwNXRBPTno="
+  "org/jreleaser#jreleaser-http-java-sdk/1.25.0": {
+   "jar": "sha256-O+aLOyeABMcucWP3tmjL8fRR9rlYBT8c7xi3lUfIKJ8=",
+   "pom": "sha256-HR5hK69AfvyOFoyTUjyxh1sA3c745PjVipeuvLAkNdM="
   },
-  "org/jreleaser#jreleaser-java-sdk-commons/1.21.0": {
-   "jar": "sha256-1r9CtKX2BBA9mowsBiqvkaKyBrgmM4Mv7+famWNsBe0=",
-   "pom": "sha256-2jmbK4beCDPAMVeJUdYka0B5KIqyDJD76GAE+XXm6C4="
+  "org/jreleaser#jreleaser-java-sdk-commons/1.25.0": {
+   "jar": "sha256-s/+i5zQEZsahxynNxzovnxSTz4WHgN12FoZcR5MSQRo=",
+   "pom": "sha256-aXtGHgmg+GV6KdwCzHmQMnRcUaZQ0Dnbo2KAtLRDhCI="
   },
-  "org/jreleaser#jreleaser-linkedin-java-sdk/1.21.0": {
-   "jar": "sha256-iRhZYd6vSk1TfaUoWgxCY1ecUSBFP8X9oxb7sjyizdk=",
-   "pom": "sha256-X7/iHFaqYqugCSB4JpWZ4nZo0ie/VFf3G3g2Ro/WNYg="
+  "org/jreleaser#jreleaser-linkedin-java-sdk/1.25.0": {
+   "jar": "sha256-fVEj0fFJeM0CYCIkDjSC9UuokZXSiHRosOb+0YLcOvk=",
+   "pom": "sha256-RBOZYO/FXMW8OLx/D+QV9R4dirMS0oyI2LMzSKYW6Tw="
   },
-  "org/jreleaser#jreleaser-logger-api/1.21.0": {
-   "jar": "sha256-BQNKGSYD4X+sSKRkmBxGoKT69N1IIiutkCq+nZWeFYM=",
-   "pom": "sha256-M7fJW1mqHyoTimcIu7n0JVOPhjVpwmZHaUgc1U1qeJU="
+  "org/jreleaser#jreleaser-logger-api/1.25.0": {
+   "jar": "sha256-W9lg/XJzoM5byCKElqx+m7XIKH902jXYljFNGgNg2FU=",
+   "pom": "sha256-89n+5/bRrMYB744w83DOUw1l3uDh291D4+TO5kEYv+c="
   },
-  "org/jreleaser#jreleaser-mastodon-java-sdk/1.21.0": {
-   "jar": "sha256-wyC7UlXk/vV186/T+rPqGwkDgaR9rDQk4769zyFKU9c=",
-   "pom": "sha256-vOOVMFz0NTYMGfXTeHGIOP8tXakeBCOxSI8/StTKCvM="
+  "org/jreleaser#jreleaser-mastodon-java-sdk/1.25.0": {
+   "jar": "sha256-YbuBn9mVTJcP86q9jtoPdejzWf7/l2/aj8VVmzNTBL8=",
+   "pom": "sha256-FnIAROdMl8q+QRJLrcYATMZnekJO87aMlrTIf1k7dDY="
   },
-  "org/jreleaser#jreleaser-mattermost-java-sdk/1.21.0": {
-   "jar": "sha256-53PeaF+E8JhjDbp46VkYwYLm/gkkeZy6mSW0Qz8UiIk=",
-   "pom": "sha256-lLR7D3FuORGizS344WS02kL5ypMQiI2IdMD/+9j+GqM="
+  "org/jreleaser#jreleaser-mattermost-java-sdk/1.25.0": {
+   "jar": "sha256-WIKJUTkonguxhR1gFdQLDsWhVpf5JJ6Ox9YNG4KuKOQ=",
+   "pom": "sha256-aqAZrgBSLZ04rMVtjRvZoeyguHHTx6ihjae1RQL9bVM="
   },
-  "org/jreleaser#jreleaser-mavencentral-java-sdk/1.21.0": {
-   "jar": "sha256-/kANVjaNJ6WvUMcXU2JkRRRuH48yhckGtYIaG7EREPU=",
-   "pom": "sha256-Ix2NohfU88sXD5iU0Oh2QblbwFQk/o1v2sGvbPnrh4Y="
+  "org/jreleaser#jreleaser-mavencentral-java-sdk/1.25.0": {
+   "jar": "sha256-q9X6Z6sFnqx/llJqNRwnp8/wi+pzZn0ucTehg8fODVs=",
+   "pom": "sha256-nkfinxllwBzDwc0P72EGXzfn+5GNgdW2/v8UCIP7SOo="
   },
-  "org/jreleaser#jreleaser-model-api/1.21.0": {
-   "jar": "sha256-ARzZDyOSbqsFeJj1zjRCPIlrgRKbPce4PK33r82GmFU=",
-   "pom": "sha256-FBR6QVJfEBN835tCButaBpIcsiTtILVo6CoskDaMNoU="
+  "org/jreleaser#jreleaser-model-api/1.25.0": {
+   "jar": "sha256-G11wepve1+L3IsIhC/0GqzdeISZtuENSOMw6/YcD94Q=",
+   "pom": "sha256-6+V9bekoXdtu9vF6iwGy/wF6LguEWRxeYfdxCGBA0sU="
   },
-  "org/jreleaser#jreleaser-model-impl/1.21.0": {
-   "jar": "sha256-Oa3LPDtII+JiIVYRarCQBQ0X1dmyaMCl7voCbxMWby4=",
-   "pom": "sha256-mmFRY/unbMb9WyN0V/Jlki3u4xwMFH0TOqYntLfB5fc="
+  "org/jreleaser#jreleaser-model-impl/1.25.0": {
+   "jar": "sha256-dSxKY+CsfndJCLu8VE3aDCmgOLIp76cDE4YWI1jAfkE=",
+   "pom": "sha256-hiGH5X44CHNTUhfvUh03dIyiyNWf2pisK+1DH7tBqoY="
   },
-  "org/jreleaser#jreleaser-nexus2-java-sdk/1.21.0": {
-   "jar": "sha256-7WryoI61DiuEoE8NC5WBAAOX92AL3YA1udvxHe0FNqw=",
-   "pom": "sha256-GcSQn+/AKntpnz/PyZDahlhC3gBrqNZV3FzJiq4bbbA="
+  "org/jreleaser#jreleaser-nexus2-java-sdk/1.25.0": {
+   "jar": "sha256-OAvI4gqu2+fiHjdu3eJa7FrV8twSEwLkBeLmp0wckno=",
+   "pom": "sha256-DIHZlly1xqE7bo4p2WOfqyJ81KdRVZmIpkR9rS0G448="
   },
-  "org/jreleaser#jreleaser-nexus3-java-sdk/1.21.0": {
-   "jar": "sha256-+9RPO9r7Rzm3LEJhHVDw4VMUwX4EgeCREjC17rjFkOs=",
-   "pom": "sha256-QKlUENnWr414DQ2Ae4c+YhnQyQxX8alZPmXfXzlLhV0="
+  "org/jreleaser#jreleaser-nexus3-java-sdk/1.25.0": {
+   "jar": "sha256-+/Ja08XhvmeHnOK+H7wXx8bXS9/jM/XLmUqefZAm2PQ=",
+   "pom": "sha256-gsq9f2CK2YadRNzAbZ/VsHtsW7mdlEcxZ1bC1c1Uq0o="
   },
-  "org/jreleaser#jreleaser-opencollective-java-sdk/1.21.0": {
-   "jar": "sha256-QVNENKAn5Ph1nd852ActB8RBkVtSYjDlA0b5Oo2H8x8=",
-   "pom": "sha256-DiPG4uXuM2Y/zUZTGMSAA6RodHEq9RQL4MNS+5pVpVg="
+  "org/jreleaser#jreleaser-opencollective-java-sdk/1.25.0": {
+   "jar": "sha256-+0kkEijRtzUJKPq1/gC8VY6lCn0Keb+P1BGu7dV0QYA=",
+   "pom": "sha256-hiZPpme5hw3hEMyzaC2WgZz8Z6/8F7RCrGdPhUK7ELE="
   },
-  "org/jreleaser#jreleaser-reddit-java-sdk/1.21.0": {
-   "jar": "sha256-lVzRgKL6gC4qZqZQy5oJlfrBuVkL84wSnLGHB3+SbkA=",
-   "pom": "sha256-M4ALYB/xiE/kV/0ZKHp7aZ/tBZD7L7uwlR0dQZhUjiA="
+  "org/jreleaser#jreleaser-reddit-java-sdk/1.25.0": {
+   "jar": "sha256-7CMw7yvcU7BGLZ1AzzaGQmQYyHRLqGkwYWbEDNzkpRs=",
+   "pom": "sha256-X7+exrdcF/bJMHQKb0YNN+YML2NN3GzOg8aoPAo2qq8="
   },
-  "org/jreleaser#jreleaser-resource-bundle/1.21.0": {
-   "jar": "sha256-EOs5XdpZH1BaqKyUszRA62ZOmfsWdOjQZkUYBKmfXew=",
-   "pom": "sha256-eeE7Qwa87ennmB4XhY/3Rnk58erjQDLQGo9Y8gMUAUY="
+  "org/jreleaser#jreleaser-resource-bundle/1.25.0": {
+   "jar": "sha256-/ODK2lOwDXrDzsBjB7QNyncObg8YqMYigktqt2NwHt4=",
+   "pom": "sha256-jlNBH5+h31nHxml8qqZ5ZQn7wzsdUa5Xn6vH5SABh6U="
   },
-  "org/jreleaser#jreleaser-s3-java-sdk/1.21.0": {
-   "jar": "sha256-bml4GHfXkEHEfyM945FGcUBpe0WrsjQQMiB2bKyLWRQ=",
-   "pom": "sha256-/ftymU7XLWapNL4Y0fcR6NPywl8X8a+Hl97zx5SY9bo="
+  "org/jreleaser#jreleaser-s3-java-sdk/1.25.0": {
+   "jar": "sha256-XzwCvardfLPCjG9wxDgdD5q+3KuknvnXEVNUheXuf7g=",
+   "pom": "sha256-Ms1T5sOGri3KyN1yXNhkSbYwEIUcBhgaKTtw4gYdJ1I="
   },
-  "org/jreleaser#jreleaser-sdkman-java-sdk/1.21.0": {
-   "jar": "sha256-I8FrpuWfzGYf2mqLWw/yj4s0MeZ8iBfvGyYmAlcv5kk=",
-   "pom": "sha256-jm/J8oNqyGiyFtioVwnnWgfuSJLMLaOknNYZfVwmQ7Y="
+  "org/jreleaser#jreleaser-sdkman-java-sdk/1.25.0": {
+   "jar": "sha256-A7MGAKcfd+h7BhXidip7rlJsFg5K/LJGwsZQhuH+N+M=",
+   "pom": "sha256-bJDK1OQrvyNMuO3qJXExXWpONcnluLpunpAWbV7G5GI="
   },
-  "org/jreleaser#jreleaser-signing-java-sdk/1.21.0": {
-   "jar": "sha256-cF7HM+PFYtEG6IBqBOh4o9nXebJynJS9m7OaLSPOcg4=",
-   "pom": "sha256-+hjHVPLEpvFJWaEP1Q//qYLnqpXz8rDipSQHkb3HHfw="
+  "org/jreleaser#jreleaser-signing-java-sdk/1.25.0": {
+   "jar": "sha256-HbdVq3UiPLrGI4oBkTwyI949R7FyKxNwMWLf8EOXh90=",
+   "pom": "sha256-DnHqLriSq5XV/c2p7e9EYBTEhPM20XAZKpJUaRmFsQg="
   },
-  "org/jreleaser#jreleaser-slack-java-sdk/1.21.0": {
-   "jar": "sha256-0/g564AH16d/tlnGpH38mfA0uJwz3JJonc/NFbvwo1A=",
-   "pom": "sha256-NZ+MtVo0VflNfpy8jHzgEHR5ndwvwSitoZC2E1LEXPE="
+  "org/jreleaser#jreleaser-slack-java-sdk/1.25.0": {
+   "jar": "sha256-/1ns/RHhjCV/FJKfPJRYltD3UD4XMGW3ozHfSGDsvzM=",
+   "pom": "sha256-AHsG6DolCg/3NYY85/aSmsunCYgLf73Ekesw7B1l8SY="
   },
-  "org/jreleaser#jreleaser-smtp-java-sdk/1.21.0": {
-   "jar": "sha256-s2kbgRGoqKARuOL0SsxHGK6WerZhcYs9CZGzisE9Ztk=",
-   "pom": "sha256-o0OyWsJHUaZ5rv5r9AdNb3pv41dRIGYH9G/I0VkOK+M="
+  "org/jreleaser#jreleaser-smtp-java-sdk/1.25.0": {
+   "jar": "sha256-dCCWVCZvvjzS2iv9pWQPFj18+CvHh8ZIThvsZIJ6U/A=",
+   "pom": "sha256-8/xezIV59af3vLzgJylPgsQnfILgBZHuQJ+MkOA0vsU="
   },
-  "org/jreleaser#jreleaser-ssh-java-sdk/1.21.0": {
-   "jar": "sha256-8ki9Jzh6SRnPAEpdy5a2zVWtcMq/CD6fXoTi16Rbt2k=",
-   "pom": "sha256-D7/QVr2iBlChGJtMBvFVquoUq37VrrdvZ9TlgitJdOc="
+  "org/jreleaser#jreleaser-ssh-java-sdk/1.25.0": {
+   "jar": "sha256-uOh/+7EAHWzeIFaaNAOV88wVecPtISZaqO7IwIedVRE=",
+   "pom": "sha256-lcZK+1Jyou+7AnVN3Zsp7JGdesrU6lG8pbw6XSGTWD8="
   },
-  "org/jreleaser#jreleaser-teams-java-sdk/1.21.0": {
-   "jar": "sha256-VdTV1Uo9BIW0LJVmVHvE0RR3LM+3Fdf3NFlIg/ChO2M=",
-   "pom": "sha256-nSqXYYeK4hUkuFOHeVaiREtMZA0KQSiLmeWvDShgB9U="
+  "org/jreleaser#jreleaser-teams-java-sdk/1.25.0": {
+   "jar": "sha256-pcMDtl/2IENdty/iKj1lsdxBruHry7iEKWi5uwouSpc=",
+   "pom": "sha256-qUHXeLEftzR+gkYzt/MnEOkIWQH8CHKKXaMvHwa5fY4="
   },
-  "org/jreleaser#jreleaser-telegram-java-sdk/1.21.0": {
-   "jar": "sha256-pZ0wlAtq2isaViY6TJ60obR10ynEb+cluP56GYjN4qw=",
-   "pom": "sha256-pfA2Jtfhj7s8y5Zqzx7A9/met/bgF2NTNuk5XMCuTvw="
+  "org/jreleaser#jreleaser-telegram-java-sdk/1.25.0": {
+   "jar": "sha256-xwJSZSwVhqXltO/UUq+ccAne0vO1XcMeJY4/e0ZOVW4=",
+   "pom": "sha256-XrtTQ0WI03cbHSNJB2FBmdPsMQXBW9R9psRE9iYbhng="
   },
-  "org/jreleaser#jreleaser-templates/1.21.0": {
-   "jar": "sha256-qXcTT8s3s9+INl39J+3krCP6TBKqc8FnnwfSoXeJsV8=",
-   "pom": "sha256-iBlw2i5BHynrakuRfABcI+KoBmes9OmPgKKoPWBJhfE="
+  "org/jreleaser#jreleaser-templates/1.25.0": {
+   "jar": "sha256-lGNDU89lmbOLzNQb266LGgVW0fRX0Z+7dA7iECWsCe4=",
+   "pom": "sha256-Me2gnRyvksu3VDyz0sStdQQICsArd8kyijKtmEDSXig="
   },
-  "org/jreleaser#jreleaser-tool-java-sdk/1.21.0": {
-   "jar": "sha256-SHFethdnEvAj402B8gTb1K4OxEc39B+hnpcy8po/NZY=",
-   "pom": "sha256-ES/YPgv0kel+H9LRqnRr7qEF4t3HbBLdwgsNTtaPB0g="
+  "org/jreleaser#jreleaser-tool-java-sdk/1.25.0": {
+   "jar": "sha256-VXJ3FgHvkqUZza+wNa6uv9HSUsMRev+y4LdvlNmPws8=",
+   "pom": "sha256-mO3bDCnQBeTdiH63NOuEbPoW91/ZJAl99yem3O9Lmrc="
   },
-  "org/jreleaser#jreleaser-twitter-java-sdk/1.21.0": {
-   "jar": "sha256-ZLAnRRo89Qf4goT1D7Q9UYkbIXmb+q5FJ812BecAXlo=",
-   "pom": "sha256-sFOGHVYtREgJCNULlQoX/dih1kNDrgEgx9cf4UMXruo="
+  "org/jreleaser#jreleaser-twitter-java-sdk/1.25.0": {
+   "jar": "sha256-s4VrXjIBd41msCXzM2te2O/f7FaMWmJ8d/do7XWE1MI=",
+   "pom": "sha256-4kqNvsHh1qoRtMpJY8fHq6NL7eJyJXD9sSO7I+5uKXQ="
   },
-  "org/jreleaser#jreleaser-utils/1.21.0": {
-   "jar": "sha256-EywegJjD9iwL9WoiGBrT/BrpsOZMkCm9w9ehuMq8xPU=",
-   "pom": "sha256-Y+4iwVAt8eeIew5UInAgdlqytJqbpq7Lv0KV/oWN/6o="
+  "org/jreleaser#jreleaser-utils/1.25.0": {
+   "jar": "sha256-AGM83ydPOa6xorjbwMnpheXSoB65HFq0JOxVmsoKG88=",
+   "pom": "sha256-gg/D0/hIVYWe7mKpFYr0gzKC31/hn/DfK7chVOGy/SU="
   },
-  "org/jreleaser#jreleaser-webhooks-java-sdk/1.21.0": {
-   "jar": "sha256-3XIBAFh706zB/YFHkQt4oeVNhc830mjm8/X0Y4pHsiM=",
-   "pom": "sha256-E0URQDnLR7PPNa8kSxOSq4dL2gZwYU3D8OQGDqasuNY="
+  "org/jreleaser#jreleaser-webhooks-java-sdk/1.25.0": {
+   "jar": "sha256-oLiuSEYpac2rJqUv0sqCpij6OSPIX9OC2huuoFFjB/Y=",
+   "pom": "sha256-mn/B+FqhVk+QWruARLks4dge0VCbt70K2B6vSsSjwbU="
   },
-  "org/jreleaser#jreleaser-zulip-java-sdk/1.21.0": {
-   "jar": "sha256-kqxPuPuEfxo3irJa5bCIA5/+sT2MxULHkKGUJTDlbx0=",
-   "pom": "sha256-QbA9rXmJY4gJyt48B6IyWaEQpyFdQ5y/fLd4RDVMi2U="
+  "org/jreleaser#jreleaser-zernio-java-sdk/1.25.0": {
+   "jar": "sha256-Bb5rfphSz1bC/5Vym7v2nqC6ae8TI8ieDVeQRoWM/b0=",
+   "pom": "sha256-YrmN5q9FK3NKR7tScq/fyWgpUgXSS8St5h7yynHFZSE="
+  },
+  "org/jreleaser#jreleaser-zulip-java-sdk/1.25.0": {
+   "jar": "sha256-keDUIEjdhgGiWpXdwNEtAC4Fz/BS5HIYiTUyojsmFB4=",
+   "pom": "sha256-QYeHs5+i4Wbled6u4O32/BrFFu9dWi6WVYJ0QfWHqaU="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
    "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
    "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
   },
-  "org/junit#junit-bom/5.10.0": {
-   "module": "sha256-6z7mEnYIAQaUqJgFbnQH0RcpYAOrpfXbgB30MLmIf88=",
-   "pom": "sha256-4AbdiJT5/Ht1/DK7Ev5e2L5lZn1bRU+Z4uC4xbuNMLM="
-  },
   "org/junit#junit-bom/5.10.1": {
    "module": "sha256-IbCvz//i7LN3D16wCuehn+rulOdx+jkYFzhQ2ueAZ7c=",
    "pom": "sha256-IcSwKG9LIAaVd/9LIJeKhcEArIpGtvHIZy+6qzN7w/I="
   },
-  "org/junit#junit-bom/5.10.2": {
-   "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
-   "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
-  },
-  "org/junit#junit-bom/5.11.1": {
-   "module": "sha256-42L7gWcgLW8NSlsWcHxTJFEP0pA9U2SYiMRJasgcM34=",
-   "pom": "sha256-xyEkqcmnmRDBhYdmtyw1Dho5JEy/tLB2NI+/4HgoGWU="
+  "org/junit#junit-bom/5.10.3": {
+   "module": "sha256-qnlAydaDEuOdiaZShaqa9F8U2PQ02FDujZPbalbRZ7s=",
+   "pom": "sha256-EJN9RMQlmEy4c5Il00cS4aMUVkHKk6w/fvGG+iX2urw="
   },
   "org/junit#junit-bom/5.11.4": {
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
@@ -1739,89 +1883,97 @@
    "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
    "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
   },
-  "org/junit#junit-bom/5.13.2": {
-   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
-   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
+  "org/junit#junit-bom/5.13.3": {
+   "module": "sha256-XchNdO+YHQI8Y56wy8Sx+e+JEDQofOGxAe/7vA8VNLQ=",
+   "pom": "sha256-47k+m7iHGWnPEcDo/xD1B4QdsYhcoQV44pCEb2YP1o4="
   },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
+  "org/junit#junit-bom/5.14.1": {
+   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
+   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
+  },
   "org/junit#junit-bom/5.14.2": {
    "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
    "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
   },
-  "org/junit#junit-bom/5.7.1": {
-   "module": "sha256-mFTjiU1kskhSB+AEa8oHs9QtFp54L0+oyc4imnj67gQ=",
-   "pom": "sha256-C5sUo9YhBvr+jGinF7h7h60YaFiZRRt1PAT6QbaFd4Q="
+  "org/junit#junit-bom/5.14.3": {
+   "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
+   "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
   },
-  "org/junit#junit-bom/5.7.2": {
-   "module": "sha256-87zrHFndT2mT9DBN/6WAFyuN9lp2zTb6T9ksBXjSitg=",
-   "pom": "sha256-zRSqqGmZH4ICHFhdVw0x/zQry6WLtEIztwGTdxuWSHs="
-  },
-  "org/junit#junit-bom/5.9.0": {
-   "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
-   "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
-  },
-  "org/junit#junit-bom/5.9.1": {
-   "module": "sha256-kCbBZWaQ+hRa117Og2dCEaoSrYkwqRsQfC9c3s4vGxw=",
-   "pom": "sha256-sWPBz8j8H9WLRXoA1YbATEbphtdZBOnKVMA6l9ZbSWw="
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
   },
   "org/junit#junit-bom/6.0.3": {
    "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
    "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
   },
-  "org/junit/jupiter#junit-jupiter-api/6.0.3": {
-   "jar": "sha256-1lXX5vDHrgfxCi87uq67bTDpsmIEoGitnps5UKooeSw=",
-   "module": "sha256-6k1/evmsFrsuF34miQeJb6PG+a5QcmBNRoLXrv/inKg=",
-   "pom": "sha256-dmyA+zGOFgDr9smpId6AGIexVIqigtataRiLdgjVbUc="
+  "org/junit#junit-bom/6.1.0": {
+   "module": "sha256-SCB/lc3sO/tc5sy/GNUqzlHoFfIRBp3BbgKDslWmTZo=",
+   "pom": "sha256-97Zl5dVzsBr21DTT0kUKpbdBtoPz8QFy8etEo9DQrAw="
+  },
+  "org/junit#junit-bom/6.1.1": {
+   "module": "sha256-QLwON45eR3J0jqqc5ZM0dNSI0lq8TpJQsEVT1hb7mug=",
+   "pom": "sha256-EKrIAzxbuWlykvg3Zdo6yRdSJL6ttrnXVfOLW0ymozU="
+  },
+  "org/junit/jupiter#junit-jupiter-api/6.1.1": {
+   "jar": "sha256-sauSWHijxXwDuvXnHfuJvYmoEs0kQnba7ubgRSK1KYE=",
+   "module": "sha256-DPphWvdG/c+sbDaaZk03OmXP6qhmkfL+upwy426KNII=",
+   "pom": "sha256-FKY+fL6bxikIFGqvzehEXsAxNEuWy666c8xlwlx/0nk="
   },
-  "org/junit/jupiter#junit-jupiter-engine/6.0.3": {
-   "jar": "sha256-Hi+rYa0n6gj8fHDdlnfPjG0a5UNNQtz91jOxLH58BNA=",
-   "module": "sha256-03TlhvHApdyh+00ZNJ4KgEqRc7lh+EHijPxYgeLmUV0=",
-   "pom": "sha256-uvvAmTJsGIPw7hywVtMbQiLiYWX5+aqbiW89P3ijFTg="
+  "org/junit/jupiter#junit-jupiter-engine/6.1.1": {
+   "jar": "sha256-eGwN2nnAqVKzo4jmmilzKtAxochAdKF2ji2/ChkJY3E=",
+   "module": "sha256-uVKtkEFxZbDvmnzDfyeUUe1WBDidYFeprKmD0UgDoo8=",
+   "pom": "sha256-UALjrPUSvULRBwqqXF9totgI2IOzuZijTDtStSaGHn8="
   },
-  "org/junit/jupiter#junit-jupiter-params/6.0.3": {
-   "jar": "sha256-zylH4jArn4yKBZJZoneIHBytro+8JRTBapJc/re+suU=",
-   "module": "sha256-1LBksP8UD1Vd0GdEscxr//wQ9SSbLdWqRprl9NTv7Cg=",
-   "pom": "sha256-mVtk7KoiJ8S1Xz6453c19URDSi7Cz+7QYF6LrxCCY94="
+  "org/junit/jupiter#junit-jupiter-params/6.1.1": {
+   "jar": "sha256-sxebeLnsNoV523F6DZU179ByDHepOuXeC2Hbch8tFsg=",
+   "module": "sha256-C9S60cI+rTUcIo/M9pSjLYfWt67zr/UWdAVXR/iRkls=",
+   "pom": "sha256-I3AKurvUwbLttlPluui2z/JMZyao5IcCH7ygJiVROi4="
   },
-  "org/junit/platform#junit-platform-commons/6.0.3": {
-   "jar": "sha256-OfJi0Jw9UnGf4Ld/CA6Qo2leKF13mkGyMuF5Y65dogA=",
-   "module": "sha256-nfLma22VBAClGKmt00M9CjBxzhwzpvgPnPIlYtUpRbc=",
-   "pom": "sha256-vbjiS+l+Dll2nyFktTYfVSJ5WN9BA9aGgvh3mtLKjX0="
+  "org/junit/platform#junit-platform-commons/6.1.1": {
+   "jar": "sha256-hMoX3xSCOS4MkfqkP+xUp/gxLmAf1sloI/6ZhR6dW+I=",
+   "module": "sha256-Uo88W1S2LCpzc17hSpb/UaoPyK6dmUIwbmStt3GYcWk=",
+   "pom": "sha256-g7zwl/CfKUxR48MyN0DLNOiaZoZMmI0f84qQMN551f8="
   },
-  "org/junit/platform#junit-platform-engine/6.0.3": {
-   "jar": "sha256-SR6eT3RfFhuKjkGGoafGpFDqEscJMMmu2uQnIVMB2Uc=",
-   "module": "sha256-U1qGeP2rxB2/DEHMW3Vh7xINdWUMPcOTAqfWCTdmE5M=",
-   "pom": "sha256-eofYxqCn2wJgsAzjAxgPb0HQQFYoldaARhnV227iMr4="
+  "org/junit/platform#junit-platform-engine/6.1.1": {
+   "jar": "sha256-OuIsp7mQqiX/VmsiSzHsWkCH2XKMm/h5xE7G4koB23w=",
+   "module": "sha256-SIfxINOWyC+fCyyYEv79CYlHO+/z/KAFGmNEqTPCcb4=",
+   "pom": "sha256-LyXqmoXbNa40NYWuL9oYyyRsuXhc1gnhwIhFkvIUQX8="
   },
-  "org/junit/platform#junit-platform-launcher/6.0.3": {
-   "jar": "sha256-MVYINy5NxEvKDMs66KB+zCBrM2cDP6BXSKA8zVY/EwE=",
-   "module": "sha256-glZnrWqEsMW6dTdSvpqZ4wFL/lKRQ7xmtGdNkbA/pbg=",
-   "pom": "sha256-TTngPyCTd29BkwccjN8ZgTa5YWbHtDteN+fWFWudmO0="
+  "org/junit/platform#junit-platform-launcher/6.1.1": {
+   "jar": "sha256-peErdDz5YN975cWpNCiw2eLfdsqSgnYvXdxHwNcXAFA=",
+   "module": "sha256-Ohmtc0k1d/8+TRCM4smptRmGSN9CvUlus2hzvGokvUo=",
+   "pom": "sha256-XxJXK57YgA6JbVM7vCoSdmJBBgzs8YF1X5EJoPIHQIU="
   },
-  "org/mock-server#mockserver-client-java/5.15.0": {
-   "jar": "sha256-LMqrNKNYdlkALhh/PISJAtd8g55OrmxZRp4YUUnvGyY=",
-   "pom": "sha256-nVRRAJ9Q2bMQCStLyAFPz3+di/HYUbOfOzNPm4rmkfQ="
+  "org/mock-server#mockserver-client-java/7.2.0": {
+   "jar": "sha256-dQNmOu2p+0UyeHBAyGslpPHXgaKTLzFSz+KtC1jZKtw=",
+   "pom": "sha256-cQZdmKPPfw1VpGwDg44Wiz44UMqAakR55oexGkmny6M="
   },
-  "org/mock-server#mockserver-core/5.15.0": {
-   "jar": "sha256-dpZGoStLzGwK8eZiFsRYH4b5UkY4zvxn3vVJjNKeL7o=",
-   "pom": "sha256-DSwI3ATUdSuev1sSROKtV6+kSBJ/YZnqeeUYRAbpUYM="
+  "org/mock-server#mockserver-core/7.2.0": {
+   "jar": "sha256-bRusj7Rl5AJkrQW3I5WaEibQw+axBkahSz7v5N8H+uc=",
+   "pom": "sha256-zSo38o2ITKQsViTP68eSaaQ4S3ONmXM0ycfslOc+tuw="
   },
-  "org/mock-server#mockserver-netty/5.15.0": {
-   "jar": "sha256-EKBXpHdbami8aXQtEgBmt/cBOH7X5l9RioGYTqRaw6s=",
-   "pom": "sha256-1aN22L2gDxkgNt4fm6g89tTXvlFar4+GaN6u1pagCVU="
+  "org/mock-server#mockserver-netty/7.2.0": {
+   "jar": "sha256-t7AGSLtE9bVwh4nlAefwwlcLXuAYFE6mzruhQLqWdsE=",
+   "pom": "sha256-tgO6ZHvwa4c2qv3NUEuEcD1U0wd/t9T5rSFio2f3P2w="
   },
-  "org/mock-server#mockserver/5.15.0": {
-   "pom": "sha256-tlNuOpSx7xwjGfX1Zwc1JL1YtvIh4vK1rLh57Bu5DJA="
+  "org/mock-server#mockserver/7.2.0": {
+   "pom": "sha256-Kzrgk3T3G4srbWCCxlnAciwgia0k4l3PNVWq0dcZimI="
   },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
-  "org/mozilla#rhino/1.7.7.2": {
-   "jar": "sha256-XG2uBQzrcXdKX8gs5uPwOS2vD/qew1lvcNTQfuULiXA=",
-   "pom": "sha256-B2kGiYfBiVPlHUGeBi9AlW8egvOioUD+qITXxeb6lH8="
+  "org/mockito#mockito-bom/5.20.0": {
+   "pom": "sha256-YmvA9584nSxBVD0W2NnbC1OtCEjMN6bgtM53Gk/gvEk="
+  },
+  "org/mozilla#rhino/1.9.1": {
+   "jar": "sha256-EtuyJM6hJKXTKWhyLo6xYclnvxXzyaeV0bBVkrEUeXU=",
+   "module": "sha256-oqbODe2NGjalKCgkcu5sCGfhWryXO6or2qdeJXxRnok=",
+   "pom": "sha256-vz1hfZ7cOj6y/vcQhspAhsqCCbE9TTWY9k8C5QxGgUg="
   },
   "org/nibor/autolink#autolink/0.10.0": {
    "jar": "sha256-MCswFgloQV7mzRkHmHE4x1daYxX5tu8Tuf46vIc2eFc=",
@@ -1857,65 +2009,55 @@
    "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
    "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
   },
-  "org/ow2/asm#asm/9.9": {
-   "jar": "sha256-A9madK0e5ccTNO9nQ39O9P40iMqnyW2GRavHPI4gF9Q=",
-   "pom": "sha256-z4Ye8edF1XFUr3muFN80DtU0Hl3NAVfO/NLrfxqgXFc="
+  "org/ow2/asm#asm/9.9.1": {
+   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
+   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
+  },
+  "org/reactivestreams#reactive-streams/1.0.3": {
+   "jar": "sha256-He4EgQctGckptiPhVeFNL2CF3AEVKaCg2+/ITPVx2GU=",
+   "pom": "sha256-zO1GcXX0JXgz9ssHUQ/5ezx1oG4aWNiCo515hT1RxgI="
   },
   "org/reactivestreams#reactive-streams/1.0.4": {
    "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
    "pom": "sha256-VLoj2HotQ4VAyZ74eUoIVvxXOiVrSYZ4KDw8Z+8Yrag="
   },
-  "org/slf4j#jcl-over-slf4j/1.7.36": {
-   "jar": "sha256-q1fKj9IjdywXNl0SH1npTsvwrlnQjAOjy1uBBxwBkZU=",
-   "pom": "sha256-vZYkPX1CGM18x9RcDjD6E0gKGk+R01bt19/pPx/7aOY="
-  },
-  "org/slf4j#jcl-over-slf4j/2.0.17": {
-   "jar": "sha256-r/0GdxWJ6/5FS7ETFaT0ZuyqE1uV8+eTlTTPHS/XBkw=",
-   "pom": "sha256-YaRGiqPB8zyfeSURHybiM5LZ9atx7gy8KHGD/BtSr8U="
+  "org/slf4j#jcl-over-slf4j/2.0.18": {
+   "jar": "sha256-7Fw21X0tvhAPhIePlEV1y3hx2jLHoRW41+ByEncEXWc=",
+   "pom": "sha256-hpsq3OCOaJch0SOc5MEKfNO+fa+JNHsBCZbafuDVm7k="
   },
   "org/slf4j#slf4j-api/1.7.32": {
    "jar": "sha256-NiT4R0wa9G11+YvAl9eGSjI8gbOAiqQ2iabhxgHAJ74=",
    "pom": "sha256-ABzeWzxrqRBwQlz+ny5pXkrri8KQotTNllMRJ6skT+U="
   },
-  "org/slf4j#slf4j-api/1.7.36": {
-   "jar": "sha256-0+9XXj5JeWeNwBvx3M5RAhSTtNEft/G+itmCh3wWocA=",
-   "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
-  },
   "org/slf4j#slf4j-api/2.0.16": {
    "pom": "sha256-saAPWxxNvmK4BdZdI5Eab3cGOInXyx6G/oOJ1hkEc/c="
   },
-  "org/slf4j#slf4j-api/2.0.17": {
-   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
-   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
-  },
-  "org/slf4j#slf4j-api/2.0.6": {
-   "jar": "sha256-LyqS1BCyaBOdfWO3XtJeIZlc/kEAwZvyNXfP28gHe9o=",
-   "pom": "sha256-i06GxT0ng2CPGuohPZBsW6xcBDPgCxkjm7FnZLn6NzY="
+  "org/slf4j#slf4j-api/2.0.18": {
+   "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
+   "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
   },
   "org/slf4j#slf4j-bom/2.0.16": {
    "pom": "sha256-BWYEjsglzfKHWGIK9k2eFK44qc2HSN1vr6bfSkGUwnk="
   },
-  "org/slf4j#slf4j-bom/2.0.17": {
-   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
+  "org/slf4j#slf4j-bom/2.0.18": {
+   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
-  "org/slf4j#slf4j-jdk14/1.7.36": {
-   "jar": "sha256-W/ZGkK9OWYdriQK7DbPdOcaGpAq/7ZfTg37u7HopIqw=",
-   "pom": "sha256-S4sBladg0D9bwvfEJC/RQi55O/FGwFpPVFMe+L9u+0E="
+  "org/slf4j#slf4j-jdk14/2.0.18": {
+   "jar": "sha256-q2/+aMqooOOu1mAiBhtsurx2dGeE7/PDq0rwsN19uwI=",
+   "pom": "sha256-dG6NWPMhHlf27/Vyf8o0ErtVZ42nPQOiXSoZ8lJVApc="
   },
   "org/slf4j#slf4j-parent/1.7.32": {
    "pom": "sha256-WrNJ0PTHvAjtDvH02ThssZQKL01vFSFQ4W277MC4PHA="
   },
-  "org/slf4j#slf4j-parent/1.7.36": {
-   "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
-  },
   "org/slf4j#slf4j-parent/2.0.16": {
    "pom": "sha256-CaC0zIFNcnRhbJsW1MD9mq8ezIEzNN5RMeVHJxsZguU="
   },
-  "org/slf4j#slf4j-parent/2.0.17": {
-   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
+  "org/slf4j#slf4j-parent/2.0.18": {
+   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
-  "org/slf4j#slf4j-parent/2.0.6": {
-   "pom": "sha256-FIJlDL4x5AjB3IkCHLrh0wRK1KAb+PYro2C2qBOhMSQ="
+  "org/snakeyaml#snakeyaml-engine/3.0.1": {
+   "jar": "sha256-C2OMiAYRIhXgLljpXL2emmnUvVQJkfR1U9BTkZmUzJQ=",
+   "pom": "sha256-A1Wc/HGvjvSvgzhdJdk78438ekMWm4Pe/HCs394Uttk="
   },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
@@ -1933,12 +2075,12 @@
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/testcontainers#testcontainers-bom/1.19.7": {
-   "pom": "sha256-bDMp72KWE8iKyQI7fa4oHOHdh6AO+hg5ah2pErDJRPQ="
+  "org/testcontainers#testcontainers-bom/1.21.0": {
+   "pom": "sha256-2NxVh3JJlq0p/HMtHIc/oSWXkNeTerxQna2zAyeuPeg="
   },
-  "org/tukaani#xz/1.10": {
-   "jar": "sha256-lcY8GlWyLdZFOJCkGcwaZA95C799iugtseMK7++wiIg=",
-   "pom": "sha256-72CLg8O7bI4+azvqo4hCuhWWO0ZJXkr5GwdGyLdQ87k="
+  "org/tukaani#xz/1.12": {
+   "jar": "sha256-PhWKh71z2K+0tugjnAE7fQScSFY/RYYM6ZzS5EjPSms=",
+   "pom": "sha256-k3tE2GnAWcOfB64ZTYzWIZ9a6/IgDvlwfwtQt4N9ooE="
   },
   "org/tukaani#xz/1.9": {
    "jar": "sha256-IRswbPxE+Plt86Cj3a91uoxSie7XfWDXL4ibuFX1NeU=",
@@ -1949,199 +2091,199 @@
    "module": "sha256-AQDT1GTl6gAdKXq4e4JQsslz2b9a2VFnltfHvnVrOCY=",
    "pom": "sha256-VhhBMpQ6873BFPIRc7ieacjMqlj2GBo/vR1g9xJro0Y="
   },
-  "org/vafer#jdependency/2.14": {
-   "jar": "sha256-HT3hIYOiqJada8b/Wtdx3l1W0ISXxdk+FopctxDiy/E=",
-   "pom": "sha256-yGRf/88P5qu8IVS8i/0Jysbgd2M4Kz6cGLXbmR7IFjk="
+  "org/vafer#jdependency/2.16": {
+   "jar": "sha256-hpgdL1CrFe6+GpD4Q6GV8o8L0e5SJV12pz7AtLfsec0=",
+   "pom": "sha256-+jUpmw0MRzE9cDZKddILmsOoh0Q8Yyx+z1C6ffiHG+U="
   },
-  "org/xmlunit#xmlunit-core/2.9.1": {
-   "jar": "sha256-fnDyPU914F8O558Pa54Tts9R0082xfw6a4OUKd3h7+8=",
-   "pom": "sha256-0n5OKjEqIVR+82BcgS5+YMiuyWTn+WDlDU3Dy2azkBI="
+  "org/xmlunit#xmlunit-core/2.12.0": {
+   "jar": "sha256-sml+UuOoJOCHSzaYsMT2dsc2MBvCjoKFtnq1OFYE1P4=",
+   "pom": "sha256-wGBihxLa4boR0f33W3XdCuE7vJZQ8zFC1qVzmTWHOy8="
   },
-  "org/xmlunit#xmlunit-parent/2.9.1": {
-   "pom": "sha256-1+RY+9XGRFBIeOX7zglLHTB402mn/uF93ezj0Zn9qsA="
+  "org/xmlunit#xmlunit-parent/2.12.0": {
+   "pom": "sha256-WCtCHp/i/LSkO36xJgt5xG2L+tGORxYp8ntnLhmLrBI="
   },
-  "org/xmlunit#xmlunit-placeholders/2.9.1": {
-   "jar": "sha256-H+OrnCfYNVl+031hZ8m7zLksLT0Buhr+7Cqta0Ny0+g=",
-   "pom": "sha256-8lixEzrsF0x2T84Rf12TjVBxfEFzVSIYKJUXmKF8qH8="
+  "org/xmlunit#xmlunit-placeholders/2.12.0": {
+   "jar": "sha256-6gZirIEJ6KCllZ704X8Y6nJLp3+Csrvu+v83hvAfSLw=",
+   "pom": "sha256-kq2X6mPq6Dzsl0oJqOoyQFVGhsiIae+KLRRFWSL/Xug="
   },
-  "org/yaml#snakeyaml/1.33": {
-   "jar": "sha256-Ef9Fl4jwoteB9WpKhtfmkgLOus0Cc9UmnErp8C8/2PA=",
-   "pom": "sha256-6n1I/UUyGmAz2XzSiBhtSOXpLMDHBm5ziNfEzrSvWVc="
+  "org/yaml#snakeyaml/2.5": {
+   "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
+   "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
   },
-  "org/yaml#snakeyaml/2.4": {
-   "jar": "sha256-73ea9dKand6MxwzgNB9cb3c14j7f+Whc6qnTU1m3u38=",
-   "pom": "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY="
+  "org/yaml#snakeyaml/2.6": {
+   "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
+   "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
   },
-  "software/amazon/awssdk#annotations/2.36.3": {
-   "jar": "sha256-InJaDDSebNLRkBS48RW++FE2pyVgkSjkO2b9X1RVNYI=",
-   "pom": "sha256-8gR/AnWze8FZ4+Mmq+7s1P7xX6zsU/c9cL1XfaontKU="
+  "software/amazon/awssdk#annotations/2.46.17": {
+   "jar": "sha256-mPn2tBeBYg1LYlz4S8GAhg1YJKKUAS5wdP939J4Sk5I=",
+   "pom": "sha256-ewY0/59YcqbQXZPck5ILu6Bj7A/oo9FGI/WW1DM1p+4="
   },
-  "software/amazon/awssdk#apache-client/2.36.3": {
-   "jar": "sha256-1HA1V8YJ15IG6Yph6G7Cy0g6yhuvpNFmnGk36KdTwGs=",
-   "pom": "sha256-7IGOgJAAzNutd0rKwFgyiwNl660HExqtIVVWItSkah4="
+  "software/amazon/awssdk#apache5-client/2.46.17": {
+   "jar": "sha256-Xbz5bYfHW/pOS7QkOqLzrAQbdpbd/Tr17xWTdXaMWHw=",
+   "pom": "sha256-oNPDW4nV3mG0Rjw2tYLXNy4hH/ziAPkvsvjNQ7pCvzU="
   },
-  "software/amazon/awssdk#arns/2.36.3": {
-   "jar": "sha256-lje1dGwjZ9GjLjpWGJhyPVy7//0DpdJlwA+QcTqhHkg=",
-   "pom": "sha256-wgFsPs+nGhls0jj0+YChrelGLbNVzH79CXjVqCIjCEQ="
+  "software/amazon/awssdk#arns/2.46.17": {
+   "jar": "sha256-9921ZB93uACUN91ieDNL+B2ZLbgxvXpNs7c9ZvOmEMU=",
+   "pom": "sha256-9L/9Oxw9JyL7tvPR4s9fxdtEKl7qYQbZnYvbS8Y65gE="
   },
-  "software/amazon/awssdk#auth/2.36.3": {
-   "jar": "sha256-KjhVfZg8KIM6RDb+nzFlp/FhrZ8lXAua6Ciaum5sTM8=",
-   "pom": "sha256-Jewv8UaNOemBwf4VNppzcpRKdPXQZ2IKzJsAbz8m24I="
+  "software/amazon/awssdk#auth/2.46.17": {
+   "jar": "sha256-6kafB4p/uUXwX8Dhiy8fnp9tf6l/gio6QTxTxuCNyJw=",
+   "pom": "sha256-lssBq45DVKNB5FuUu0j2hkkpIbdmwM2OG8gX+8Rrd/w="
   },
-  "software/amazon/awssdk#aws-core/2.36.3": {
-   "jar": "sha256-V9mJ3UFRRKgjOqSuzyxxVY4AtTmgRlUVUMCkE84CIvs=",
-   "pom": "sha256-w2lw8xhvK1DkY5qoyMIWfjXeLAPIEWOsRX4D+ZdEwmo="
+  "software/amazon/awssdk#aws-core/2.46.17": {
+   "jar": "sha256-MoEDGrI1BGJt27dqIZLyjaIgkUcunuTN361y9/NTVGc=",
+   "pom": "sha256-y/jpV2lPMaxIGmU0lW5rzw4zYH4yKU2NNlBOv+L+4Wk="
   },
-  "software/amazon/awssdk#aws-query-protocol/2.36.3": {
-   "jar": "sha256-UL/9K1PabWSeykhD/bOqcSHSYCP82izoOMj8vh8vyJ0=",
-   "pom": "sha256-0doxvJMqmOvKM7EdHksZxJC+xgR/kUZVKaOhODVy4fM="
+  "software/amazon/awssdk#aws-query-protocol/2.46.17": {
+   "jar": "sha256-RYb5v+7jS6COo35cbvZwZLA3095AHx+BIbAZB2klHIk=",
+   "pom": "sha256-sorzETAfmgRZm29KGLe5bOLaMXrUfis5tuVP3I329XY="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.36.3": {
-   "pom": "sha256-CGLFyy/B/DB8xFRlBC/N9z1/PFrODyadfmT5CATgxXs="
+  "software/amazon/awssdk#aws-sdk-java-pom/2.46.17": {
+   "pom": "sha256-iFemWizNsOc/EdFgPu+23zZd+fu5ll40ReXupGTSh3E="
   },
-  "software/amazon/awssdk#aws-xml-protocol/2.36.3": {
-   "jar": "sha256-oPhCON+pHNzE+6XEf/jcQsAg13UylAp5GQizmjtUAcE=",
-   "pom": "sha256-ZXIlEMpQjrpX1NWbAqxMa98MygIsaO3P8LMvaYFpKc0="
+  "software/amazon/awssdk#aws-xml-protocol/2.46.17": {
+   "jar": "sha256-jL/aBpik30vpgCY32itaaLjTJWRa1XuDyy5x7BKZtjw=",
+   "pom": "sha256-hG/78ag4goJa+/C/+ORHvl5Zf9vGT/YPJOfD1NE+6lc="
   },
-  "software/amazon/awssdk#bom-internal/2.36.3": {
-   "pom": "sha256-WNkZDORigocOHL7j+uuIfnT8zS05RPN6ur+13XTHol0="
+  "software/amazon/awssdk#bom-internal/2.46.17": {
+   "pom": "sha256-a/9tN/D6n4IHFfUOjkERp4OJNrxMmEtqqEd3BtkDTtY="
   },
-  "software/amazon/awssdk#checksums-spi/2.36.3": {
-   "jar": "sha256-/L98wktjRYlxLq6zz7bqSfAtnT//dflXV3cSfdwpCKY=",
-   "pom": "sha256-IHPkQddGu13KKoh+0/nXB9BnSpGA5D88bJwsJu8AqO0="
+  "software/amazon/awssdk#checksums-spi/2.46.17": {
+   "jar": "sha256-fJ4zi+sNVJXEnHDE8y4JdCMIJAWiRAGjk6aMCQV91Zw=",
+   "pom": "sha256-i6D/R+V6DTxv0utGgn9yr8DERUo5FYKYU4Qr1/0aElc="
   },
-  "software/amazon/awssdk#checksums/2.36.3": {
-   "jar": "sha256-zNhmr7GbJ/3r+/bhYhCB8haV2ZQv16VeykgwOvv+mNI=",
-   "pom": "sha256-c4f9IPsR+LJ8MtH1Hl2OF/pfMJdVB5uTEuAWvLEv8SQ="
+  "software/amazon/awssdk#checksums/2.46.17": {
+   "jar": "sha256-eFoGLiGNGIRvXOS6MmiSSn8p7ZryaYc7zqhhH+MfykU=",
+   "pom": "sha256-7/0OxzwFC4HLhteW/Va9VeMenXRIZO3Klck0xz0n4y4="
   },
-  "software/amazon/awssdk#core/2.36.3": {
-   "pom": "sha256-yI+xYp+d5klNcusm2hqgugpm1ES8TBtXqCbY5/oYL4c="
+  "software/amazon/awssdk#core/2.46.17": {
+   "pom": "sha256-dGkNfBE0WOlOnu/Kw+rDcAxDvhuNqMqgIYLKBPMe7Uo="
   },
-  "software/amazon/awssdk#crt-core/2.36.3": {
-   "jar": "sha256-VWI2ngGV7mUBuSDL6rWs3BRzdGfxiVdEitAtIEhUHqc=",
-   "pom": "sha256-+qGsIGz/aMVHFHhxYtwirtQickPvw1D+bed2cxXHHXM="
+  "software/amazon/awssdk#crt-core/2.46.17": {
+   "jar": "sha256-8fFvFWpC9JIKApFISJ7PD3MXqAorTMoBAmSZP4rwmv0=",
+   "pom": "sha256-5bpqR6eSdLi08hiyTb0PeZL4S//vw4XxgLnQE4P+FIk="
   },
-  "software/amazon/awssdk#endpoints-spi/2.36.3": {
-   "jar": "sha256-jSEAXMtCCT1/zz1z6koZafoWy7MEVlIZjSKlbUXQahI=",
-   "pom": "sha256-7DaN5C7LlmgmX6gTi5394reHacEaXMTIR4DGA0OGPFM="
+  "software/amazon/awssdk#endpoints-spi/2.46.17": {
+   "jar": "sha256-qk6cq30p2SibwA4Yqe7yrnk5yx1MvI7mOJCjYOYRFDc=",
+   "pom": "sha256-UigutQmWxuzD+SE27/n106n4pJ59oqvXktwkzI5UReo="
   },
-  "software/amazon/awssdk#http-auth-aws-eventstream/2.36.3": {
-   "jar": "sha256-SucWbvVG8MUpWmJ/1h9fWoQ+QGB1wKAFNy3LXyinC0A=",
-   "pom": "sha256-PPqPsIc1Mg+Wxyby8ryDndMudETtrOSjM4RGUA3VjRI="
+  "software/amazon/awssdk#http-auth-aws-eventstream/2.46.17": {
+   "jar": "sha256-2JztTrjjKibKkxrEJHRyoB0Axg9DEya2ARAIQqGRQJY=",
+   "pom": "sha256-3Wy/CpxsIxA5M8MOeiMrQS0g7+uvxoUEhyBpI09oJto="
   },
-  "software/amazon/awssdk#http-auth-aws/2.36.3": {
-   "jar": "sha256-CTZY2qjrP61vvtW413Uzjet0Zz2k+o4cIzQtTgfvLd4=",
-   "pom": "sha256-j4buwpmWr3g+J8+VAKov13M+AciGCG0abWVO3hmD6f8="
+  "software/amazon/awssdk#http-auth-aws/2.46.17": {
+   "jar": "sha256-1YixTBkRKel81/bI1TwitGmuTd89bNQH74xkQuYF0oI=",
+   "pom": "sha256-G4B9/+Eg2sh5BdlGF0HI204Ed2/fMa68ykrSlHDpK6g="
   },
-  "software/amazon/awssdk#http-auth-spi/2.36.3": {
-   "jar": "sha256-jr+CO/jGk0DuFoBKdTWCHVTHkW849pvbZ7ZNQ2GKUlg=",
-   "pom": "sha256-jbfkATXbD4pCsLEbrVDYwqJfn5kTNfiJy6iq7M/dIhc="
+  "software/amazon/awssdk#http-auth-spi/2.46.17": {
+   "jar": "sha256-L+jMA65RgKhUr6T2DwwbObTlHXU+81irhRCfGE8Ln8o=",
+   "pom": "sha256-WC28Czd7eyxHrhculuYsg9E3w3vNYt/WnA7xUqzLyGM="
   },
-  "software/amazon/awssdk#http-auth/2.36.3": {
-   "jar": "sha256-7L69R4IJ1vbmsKBjjaEDc+FQz4ZV1kiolMLZtTbcJzY=",
-   "pom": "sha256-eGiL0TchYMekD44bRidLgzLtTNpMyhmLgMbVOCEzDVk="
+  "software/amazon/awssdk#http-auth/2.46.17": {
+   "jar": "sha256-XVKpv7tJHE9QUSNGHIDBrP4eC64azcSUuWZwifUtpgc=",
+   "pom": "sha256-Vjpbt7O+4o2D4n/eRGiWHGO6oc1BLVJS8G8V9MfHI4k="
   },
-  "software/amazon/awssdk#http-client-spi/2.36.3": {
-   "jar": "sha256-tcoNLYso27NRLHsJ8M6MU5ruaZ4myWgvPbl0OBWwZzI=",
-   "pom": "sha256-J9Iu81bTW3MnyfXDLofA5AXsYtplLotZs/xzl7wxy70="
+  "software/amazon/awssdk#http-client-spi/2.46.17": {
+   "jar": "sha256-ugs9N7MMl3t19OlZKX6Y2uMZEqFFOdMOdLnZ7AKpUYI=",
+   "pom": "sha256-yThHcWX3AgEM1dSOnl2FDgXxJ8nt9lnHWCRmkRUJ/3k="
   },
-  "software/amazon/awssdk#http-clients/2.36.3": {
-   "pom": "sha256-xbiG5AabXhe2WzblILZ08XgY2IAFMO905oX5KCk+2Hw="
+  "software/amazon/awssdk#http-clients/2.46.17": {
+   "pom": "sha256-sby68EjlxP44WHJ2YSt+UbfA4DhLDEoWsnDyolBM6o4="
   },
-  "software/amazon/awssdk#identity-spi/2.36.3": {
-   "jar": "sha256-JuxpBwyryXMyu9GxdCAFDUDVZGyTudb6x/fxIkhTY5s=",
-   "pom": "sha256-eEWZfY134/lV2Cs5YdE3t+UKeOPTmShZbFlya9GkICk="
+  "software/amazon/awssdk#identity-spi/2.46.17": {
+   "jar": "sha256-b8Tr3AMInZfV1+syuvmop3ul2wEs4UzMnNNyq0lMcyY=",
+   "pom": "sha256-UmYyBLEYNOI/XET1R+GH+XdaVFM+CD352Lk1JIY6tO8="
   },
-  "software/amazon/awssdk#json-utils/2.36.3": {
-   "jar": "sha256-Map3CQfML+U1wBgnrZ4uzCL7fclYk6hmla8roka0njc=",
-   "pom": "sha256-bl/xmXcRn3lDuqnYip8iEHTnZp2zG/e7y4TP5P1NObg="
+  "software/amazon/awssdk#json-utils/2.46.17": {
+   "jar": "sha256-cuxVCUgu/cjs5lbOFmtNTcNJ+SU+Lz/Oo/bM39XJSRM=",
+   "pom": "sha256-3TwE5DgSbcIlnqugJPnEblcBT4dEXN8ixCBhxZ6nUac="
   },
-  "software/amazon/awssdk#metrics-spi/2.36.3": {
-   "jar": "sha256-xYErjqvIaW0/6fIimbfHdE3m4eeAi7d6XOzJ9GrjMjQ=",
-   "pom": "sha256-44cUQM9O0dBVQxrW4jqETRJ/8FnIFTJ4XAO8rfz78gc="
+  "software/amazon/awssdk#metrics-spi/2.46.17": {
+   "jar": "sha256-Zro35eBhgPoPIRjzseN4CsRukBoukFX/CHQ3/aBKBwI=",
+   "pom": "sha256-Ug6eMUIPqlA9J3itIdqcraJBDgvzU67VmtK3PpSK7PY="
   },
-  "software/amazon/awssdk#profiles/2.36.3": {
-   "jar": "sha256-IT79mths0DHxPcInQ5xx1b2lGNMIG8vK7FQP18+EC+4=",
-   "pom": "sha256-IzJhzFDWtA+CP3AaVFuLL/gY+ts+jGof7lTqPsYyXyE="
+  "software/amazon/awssdk#profiles/2.46.17": {
+   "jar": "sha256-xTfikO7Msh5/FeqAldTh747S9Fr6S0Z8ykMu3gLOVUE=",
+   "pom": "sha256-vtwG9aFD28jlm4cqvRmIW9C890Ua6H/4gY3z0OLpG3I="
   },
-  "software/amazon/awssdk#protocol-core/2.36.3": {
-   "jar": "sha256-dVabHuH7KhAeeCBAGgfg6CJr+89x0GeEQoGzYDJgsr8=",
-   "pom": "sha256-J6iVLqDDjAJgeSWG8fwM8nzCt7QTSBIWOfnE1cDNmFo="
+  "software/amazon/awssdk#protocol-core/2.46.17": {
+   "jar": "sha256-tNBHEn9n8lQXIE2P09RgMCoLK8dsoSR3ovgFErxTJ8k=",
+   "pom": "sha256-8wbSrCp2Y+4CrsUJmZDRD7e/aqSwIwOmd9EhM8rPO68="
   },
-  "software/amazon/awssdk#protocols/2.36.3": {
-   "pom": "sha256-9d6883mPopuKiqbVki/Qa6jxUWOxqTl4TAR467YNdXA="
+  "software/amazon/awssdk#protocols/2.46.17": {
+   "pom": "sha256-X6QSDi9kioE53zh0d4PjyI9U8eStFx97hNwvu6Zel9w="
   },
-  "software/amazon/awssdk#regions/2.36.3": {
-   "jar": "sha256-Fp/3RwSitZ/XzJyuQwTnHJxdfA45yEeYsznOFShOJRI=",
-   "pom": "sha256-7/hMnbFqIRal/xqYu/Ej4x5S+M/f6T2MfMrcLEK3IAg="
+  "software/amazon/awssdk#regions/2.46.17": {
+   "jar": "sha256-ImJRCe2Nn3A7l6NP17tD6nhd4shgXAexKauALId1vtE=",
+   "pom": "sha256-pePxJ5SVIts6zIdm1DoAzbT1sYHpWZNwFvsGFMe2kGo="
   },
-  "software/amazon/awssdk#retries-spi/2.36.3": {
-   "jar": "sha256-lsrnht2ihS1/j7d6xxV58UDNKiInmPvPUY1pUrI2rsU=",
-   "pom": "sha256-jBvQBs7YBq4c34i3XMuLruLgKs+UN4xVT0Kdawj4Cds="
+  "software/amazon/awssdk#retries-spi/2.46.17": {
+   "jar": "sha256-UmAUoVYEUT0OKKIB3kJS3/UuLRL83BwSTnzZQauOaZg=",
+   "pom": "sha256-Wt42HvH6zyrYHkqRuV0HN9cw8OQlV67WAzBkUMI4yu8="
   },
-  "software/amazon/awssdk#retries/2.36.3": {
-   "jar": "sha256-KqFXQyZZq2PQ9AEbg3L3xovYzVIbYQjHoo+s769SU+k=",
-   "pom": "sha256-8SMwf4t7QRYXDUgC/nRbuzIw/MkFR0gOiUY6bPS/q3w="
+  "software/amazon/awssdk#retries/2.46.17": {
+   "jar": "sha256-0TmgsTcFV4Lg4nMklZLATvRuTjZeuwufYSHGNMwICvg=",
+   "pom": "sha256-VLfRo4f8GXCN0yXsd0AIyXee4ChlQSuGNUWHLQxEWM8="
   },
-  "software/amazon/awssdk#s3/2.36.3": {
-   "jar": "sha256-3Fuvu5jIv+DDRO7Jq1oVVmy8BZuqTgpYKtTL+6Y0pJA=",
-   "pom": "sha256-TzUCg8+usDzkSgd9JLgJY+uIsWGRTtIjZxjtDsK+63s="
+  "software/amazon/awssdk#s3/2.46.17": {
+   "jar": "sha256-6Y8OEcnvoyG8G8pNBdAY7DVM8/FKc1AWgZyiP+nlkyI=",
+   "pom": "sha256-77/xXev17aLEDS1Qa2bJmG0CY6pVkKFu7gojXvPFlv4="
   },
-  "software/amazon/awssdk#sdk-core/2.36.3": {
-   "jar": "sha256-cERGQ7ezznQu5OMPcM7+YI6Oh+UWcj869xx9Mg5X5V0=",
-   "pom": "sha256-zZBbbvsNasEVgWqnwu0RZYWWubXfiJiMoRKhNFEL+Tk="
+  "software/amazon/awssdk#sdk-core/2.46.17": {
+   "jar": "sha256-Ep+p4XsoR5E/fpXjpH3nUfhDSCWUc8Ng4X9hhPcQfoU=",
+   "pom": "sha256-6OFANb2Q8/6k61J/Z/Mn5vDMfaUv/5BGRvsLmp830Vc="
   },
-  "software/amazon/awssdk#services/2.36.3": {
-   "pom": "sha256-vhXMPNnX34ZNFDU3qmvK9fRENeg/KmG9DoI2ZJPHvAE="
+  "software/amazon/awssdk#services/2.46.17": {
+   "pom": "sha256-Cn9a0x3vnjs1LLXXWjs5GTk7HYppfXex54oT8JhKW64="
   },
-  "software/amazon/awssdk#third-party-jackson-core/2.36.3": {
-   "jar": "sha256-LMs1cFPhJLlHG/BbqwteO01kcYeGujCOmkcKWPhLQak=",
-   "pom": "sha256-QRSaCKLgHc/g0PTPeuS9E6KnZceWQ/ynEc8/sGwebc8="
+  "software/amazon/awssdk#third-party-jackson-core/2.46.17": {
+   "jar": "sha256-cCaJyE1BJNuVjmWBEqhM+s6ZM/f9IKxa2iSX0cVK57s=",
+   "pom": "sha256-hD4khtAf64v5AVVyDPh+VpbSvlqmT80q3eCk13tF9nc="
   },
-  "software/amazon/awssdk#third-party/2.36.3": {
-   "pom": "sha256-DUnhbtP9DsRbs0FcNMHtld6IczvubzSFu/HqzfRg7uU="
+  "software/amazon/awssdk#third-party/2.46.17": {
+   "pom": "sha256-JGVDTpGMoRY47P1rk6WovaI3P0EiJRcxtNTjSdcpXms="
   },
-  "software/amazon/awssdk#utils-lite/2.36.3": {
-   "jar": "sha256-nu4rF8fDaxW7tZOY0R+LO8rhZ2uuPwDA8AbnJxJRCls=",
-   "pom": "sha256-JBKGNAQsqONFfA0/KRAFQCwkJQHyPgNDRoO188JjK88="
+  "software/amazon/awssdk#utils-lite/2.46.17": {
+   "jar": "sha256-HVvMGSnHrbnYLT9m6VtBBgK9Vnx3BPjHOspOYsNatd0=",
+   "pom": "sha256-bshWrcHcc8uUsVC8AKIANOEy/D0ESDy3x3LxozqMU1g="
   },
-  "software/amazon/awssdk#utils/2.36.3": {
-   "jar": "sha256-s9JUJyEtL5xBTdHzcyJWqgKwsybbQq2blsm0z+zHUNM=",
-   "pom": "sha256-8vLiat5RYvA33iTQEwnzKKO6sDgFhvBDjCQVa2N+uo8="
+  "software/amazon/awssdk#utils/2.46.17": {
+   "jar": "sha256-T57ijua22XcfrRi6wQy4Bte+vAsKv7ZRX8e0lS+7hQc=",
+   "pom": "sha256-cXqOteCaWp6AQY08fK1WvmYs0TgVYmdFOwSVCMcW6iQ="
   },
   "software/amazon/eventstream#eventstream/1.0.1": {
    "jar": "sha256-DDfY5pYRfwLDAhkbgRCw0Osg+kEvzjTDomnsc8Fs6CI=",
    "pom": "sha256-+UYMt5Sgp69oJ377V2lWno5mUVJQJ2w35ip+i9SyV8w="
   },
-  "software/amazon/smithy#smithy-build/1.68.0": {
-   "jar": "sha256-jjO2SlDpvNqFNvT720eQZ7gW0lQcI0l2KnIjCZhTzEM=",
-   "module": "sha256-VzpAHq3jkCGPnyJXpj2xNWwofVU2fEBRAVYU5oXRi+c=",
-   "pom": "sha256-MUkGPovYz//yUVTrvpeGQoQSXPKmp17izZdEprK+8ms="
+  "software/amazon/smithy#smithy-build/1.72.1": {
+   "jar": "sha256-NUYs6Zagio7nKVAa98CQeM4zssbR4MOqltxBs48nysg=",
+   "module": "sha256-ItAN6FeGycTcBMDd/PgBE4LGeIQZGxEZ+aSy3hIr26w=",
+   "pom": "sha256-bn4c/8ZyrgI399KzMRdqIPi4e7i6K7Mfrow2eQ+YeQo="
   },
-  "software/amazon/smithy#smithy-cli/1.68.0": {
-   "jar": "sha256-IabwZiV89U5AQkZv0cQnyXTNZCpI2XcJ9OlAYj1o1XY=",
-   "module": "sha256-WRnNwas+dJaByDDnUHTqMx9aM/e09GsN8ucfbBCM5f8=",
-   "pom": "sha256-eECCCMk3qPhV42hfNpJQEBONjUX7XPoYhbwXGN/Pho8="
+  "software/amazon/smithy#smithy-cli/1.72.1": {
+   "jar": "sha256-1JNqFhu0xlcIkuK0grJFVPGUOPzOKdB9aRFfJ55AvNA=",
+   "module": "sha256-bx01BAjcAoBjHsSWzmp+8+t3B6zcQnemOtt0CaenA7w=",
+   "pom": "sha256-M9/D/PqRutdiC24UaRSQlwtt4DNtytO6kkaMo4P6djs="
   },
-  "software/amazon/smithy#smithy-diff/1.68.0": {
-   "jar": "sha256-eZ3fy+OZn6QxSDn/LELbgMY2pnjK+FhOoaS+fjEEbfI=",
-   "module": "sha256-hiMKkjSKXp8CFVvw1ZwVrTjzi+IVQHFvR5YbJ0NWf7A=",
-   "pom": "sha256-9+mncxZTPiaF6T6j+oKPG170U9gY8CXtUczE/brWyms="
+  "software/amazon/smithy#smithy-diff/1.72.1": {
+   "jar": "sha256-7cMlfB0IyMBLskKqoYFcYGVVpI4/zT3K8vmzzzouxiQ=",
+   "module": "sha256-cfE3zSlcmiXR52h7pqcbvwwL5Qs0ZueGNMsk1/eXtCk=",
+   "pom": "sha256-PL2XnWpxXJotP3orHunaItE0PLalwzNJNzj+wDkFDlU="
   },
-  "software/amazon/smithy#smithy-model/1.68.0": {
-   "jar": "sha256-4HXHc0szmymYEdeXf+OWY/TaP38hBrKYdnbwBh4ANC8=",
-   "module": "sha256-YZtOyRMRyfO+eT4Xc2c367DzWZjDRi/oua/djBqgjFo=",
-   "pom": "sha256-lSrWT20uMqPENRX9dZCU9TAesi/MapQ7bOXbfIgh9k8="
+  "software/amazon/smithy#smithy-model/1.72.1": {
+   "jar": "sha256-OWpLaG9fYV6ilF6JCnz/i1fZtJx3NnbPVWVPaWfrkVY=",
+   "module": "sha256-7jJeTTtq8g7R9AgS8WCbBhUxahmoIgh9LPwjZp4d7FU=",
+   "pom": "sha256-VP/nQ18fVj9GJ2B2jRz0T/3+VuE1dZR1LFIA3CoUW08="
   },
-  "software/amazon/smithy#smithy-syntax/1.68.0": {
-   "jar": "sha256-kl5nzmvjPPR1qXe6NL0rByouA70Fuv9fxTSbgyDhEkQ=",
-   "module": "sha256-qTLQEP+XKzJ3meU5wJ/9A4+TyJNbiPqXcoIgakpdK6M=",
-   "pom": "sha256-lqyN69hyHR6pG1jXGJzljpIiseFh2dpbc0lURUGmB1A="
+  "software/amazon/smithy#smithy-syntax/1.72.1": {
+   "jar": "sha256-Jp8U0K0j/BKaiEgaGLC+dn/qFDwRv0Zr4q/etjFmgMQ=",
+   "module": "sha256-dpBwINhJRTKBX5MrE7nIbYJmfaFctbcJyeAVnTf+Qco=",
+   "pom": "sha256-X82YDOjvFIg7cyZBSnfPg0WpWP61u4uKokGPuP0jwxE="
   },
-  "software/amazon/smithy#smithy-utils/1.68.0": {
-   "jar": "sha256-tQ91hFZPUn6fJai+2IDZIa4JsR6LXEpMr7L06pXuMJI=",
-   "module": "sha256-OMQujPzPChZcTk9CfI0az+sfZ7hijaO9XTfTRdSbFK8=",
-   "pom": "sha256-xnCmwTT3U7+sHcu5jORI/iQJhsYa6NTEi8cbAtBa3MY="
+  "software/amazon/smithy#smithy-utils/1.72.1": {
+   "jar": "sha256-fKe+RwN8rw5bpgjj6Jl44l8PrAzUZ44PTLxQdm6Z6CA=",
+   "module": "sha256-VtNjFpus5LU2fj0Mx274C8+NwEU8/M7qycxfwz22Q1o=",
+   "pom": "sha256-V8jkDj2CHxHIqkmwzMD3D5ntBscPp0PD1YdgbikDy50="
   },
   "software/amazon/smithy/gradle#smithy-base/1.4.0": {
    "jar": "sha256-GmLXu3t0KaNKoQayYhIAJjDETHfsCW1xrg6u92IF6sQ=",
@@ -2159,23 +2301,47 @@
   "software/amazon/smithy/smithy-build/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260226193940",
-    "release": "1.68.0"
+    "lastUpdated": "20260716202240",
+    "release": "1.72.1"
    }
   },
   "software/amazon/smithy/smithy-cli/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260226193944",
-    "release": "1.68.0"
+    "lastUpdated": "20260716202242",
+    "release": "1.72.1"
    }
   },
   "software/amazon/smithy/smithy-model/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260226193957",
-    "release": "1.68.0"
+    "lastUpdated": "20260716202300",
+    "release": "1.72.1"
    }
+  },
+  "tools/jackson#jackson-base/3.1.1": {
+   "pom": "sha256-75pEgrb7rCJ9/pEV4dTbnklneY+Wx1V834wfgAEevk0="
+  },
+  "tools/jackson#jackson-bom/3.1.1": {
+   "pom": "sha256-/RzCHWCtM7mjD+V0KN1EfeFxIIyi/AnBefgBxL666aY="
+  },
+  "tools/jackson/core#jackson-core/3.1.1": {
+   "jar": "sha256-TNJwvuGhqjS+GNp4Jo84eTVbbqCRVL7/SWgxeFthlMk=",
+   "module": "sha256-w0ObCBaUetNN59dBUfBSXqfYpvO4gxKPO6n4JTY9aLw=",
+   "pom": "sha256-i21iN9kCtvILlbgqTs2Jlh7olMtmUYklcdAPWo4PBTY="
+  },
+  "tools/jackson/core#jackson-databind/3.1.1": {
+   "jar": "sha256-qAMCyAywKAPjPXszAaDWGRRtMZHShea705+hfTql8ko=",
+   "module": "sha256-yjtB9c93dLh9npfY9qJTMhKSPbEmuAt/dgo7YSZ+h80=",
+   "pom": "sha256-ln/w1AlPpq8QoMoZffVuHsvEJIyCesDqapSIhbJFmhM="
+  },
+  "tools/jackson/dataformat#jackson-dataformat-yaml/3.1.1": {
+   "jar": "sha256-baEpfRAgwkVpftczArBSNm/6SDRLzwVlvBDxxJ84Bxc=",
+   "module": "sha256-Iuk2DiK6TzXodRKClzvxI6Xei+5sJKa08IPp1Gr8cw4=",
+   "pom": "sha256-k/l+uxzbUuvavDMkxxGSZ5Tl9A0rOLXFJpYEFhUFKCE="
+  },
+  "tools/jackson/dataformat#jackson-dataformats-text/3.1.1": {
+   "pom": "sha256-eAaH5gCT7YolrECGsn0IIU7SWbZGPxjFGugA+m/W6cM="
   }
  }
 }
diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
index 5bfc3620acb3..881e436f0419 100644
--- a/pkgs/by-name/sm/smithy-cli/package.nix
+++ b/pkgs/by-name/sm/smithy-cli/package.nix
@@ -1,30 +1,32 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   gradle,
-  jdk,
   jre,
   makeWrapper,
-  testers,
+  nix-update-script,
   runCommand,
+  versionCheckHook,
   writeText,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "smithy-cli";
-  version = "1.68.0";
+  version = "1.72.1";
 
   src = fetchFromGitHub {
     owner = "smithy-lang";
     repo = "smithy";
     tag = finalAttrs.version;
-    hash = "sha256-jME/yF6i+hQFMr8lseRKS8uSv0s6HNWqBfsRuSSzonI=";
+    hash = "sha256-IBqh2ATKi5MfaCjvXz7KE2p3lGJa8Sn3YhOuwaW1/sk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gradle
-    jdk
     makeWrapper
   ];
 
@@ -49,32 +51,30 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/smithy-cli/lib $out/bin
+    mkdir -p $out/{bin,share/smithy-cli/lib}
 
-    # Install the shadow JAR and the Smithy dependency JARs that it
-    # deliberately excludes (they are expected on the classpath separately)
-    cp smithy-cli/build/libs/smithy-cli-${finalAttrs.version}.jar $out/share/smithy-cli/lib/
-    for proj in smithy-utils smithy-model smithy-build smithy-diff; do
+    # Install the shadow JAR along with the Smithy dependency JARs that it
+    # deliberately excludes (they are expected on the classpath separately).
+    # smithy-syntax uses the shadow plugin too, so its shaded JAR also replaces
+    # the plain one rather than gaining a classifier.
+    for proj in smithy-cli smithy-utils smithy-model smithy-build smithy-diff smithy-syntax; do
       cp $proj/build/libs/$proj-${finalAttrs.version}.jar $out/share/smithy-cli/lib/
     done
-    # smithy-syntax uses the shadow plugin too, so its JAR has no classifier
-    cp smithy-syntax/build/libs/smithy-syntax-${finalAttrs.version}.jar $out/share/smithy-cli/lib/
 
-    # Create wrapper that puts all JARs on the classpath.
-    # Java's -cp wildcard syntax requires a literal '*' (not shell-expanded),
-    # so we construct the classpath explicitly.
-    classpath=$(find $out/share/smithy-cli/lib -name '*.jar' | tr '\n' ':' | sed 's/:$//')
     makeWrapper ${lib.getExe jre} $out/bin/smithy \
-      --add-flags "-cp $classpath software.amazon.smithy.cli.SmithyCli"
+      --set CLASSPATH "$out/share/smithy-cli/lib/*" \
+      --add-flags "software.amazon.smithy.cli.SmithyCli"
 
     runHook postInstall
   '';
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
-    validate = runCommand "smithy-cli-validate-test" { } ''
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests.validate = runCommand "smithy-cli-validate-test" { } ''
       ${lib.getExe finalAttrs.finalPackage} validate ${writeText "example.smithy" ''
         $version: "2.0"
         namespace example
@@ -110,6 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "smithy";
     maintainers = [ lib.maintainers.joshgodsiff ];
-    platforms = lib.platforms.unix;
+    inherit (jre.meta) platforms;
   };
 })
