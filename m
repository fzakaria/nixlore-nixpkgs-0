From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerouting: 2.4.1 -> 2.5.0
Date: Fri, 09 Oct 2026 05:24:22 +0000
Message-ID: <571996.patch.de05c0f1a600@nixpkgs.nixlore.dev>
In-Reply-To: <571996@nixpkgs.nixlore.dev>
References: <571996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571996/commits/de05c0f1a600c698a5a610b025449a292108ac36
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/freerouting/freerouting/compare/v2.4.1...v2.5.0

Changelog: https://github.com/freerouting/freerouting/releases/tag/v2.5.0
---
 pkgs/by-name/fr/freerouting/deps.json   | 1411 ++++++++---------------
 pkgs/by-name/fr/freerouting/package.nix |    4 +-
 2 files changed, 492 insertions(+), 923 deletions(-)

diff --git a/pkgs/by-name/fr/freerouting/deps.json b/pkgs/by-name/fr/freerouting/deps.json
index 93ce3b9efb38..e45935ba5228 100644
--- a/pkgs/by-name/fr/freerouting/deps.json
+++ b/pkgs/by-name/fr/freerouting/deps.json
@@ -2,6 +2,28 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://plugins.gradle.org/m2": {
+  "io/github/ben-manes#gradle-versions-plugin/0.64.0": {
+   "jar": "sha256-tkGy5+maInkamrST1eQbL6yVWMJ9LL4lZz2jxAQkqhI=",
+   "module": "sha256-ZcaSxn0mw6BKpcgQe1fcBTWnSou6R6BITEqnGVyKbMI=",
+   "pom": "sha256-gJsgkIKiwkmHnyWPBPxGVxe5Jq4lqOpUJDkj0UG9oyM="
+  },
+  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.64.0": {
+   "pom": "sha256-ls50Ilh7bGzNvwDkRRq50J5OyGiO0tOrJ9jj1hD/atY="
+  },
+  "org/gradle/toolchains#foojay-resolver/1.0.0": {
+   "jar": "sha256-eLhqR9/fdpfJvRXaeJg/2A2nJH1uAvwQa98H4DiLYKg=",
+   "module": "sha256-YZDPDkLmZMEeGsCnhWmasCtUnOo0OSxnnzbYosVQ/Lk=",
+   "pom": "sha256-m8SLSeQi2e2rw5asGNiwQd/CIhLX+ujjVmfShdSBApo="
+  },
+  "org/gradle/toolchains/foojay-resolver-convention#org.gradle.toolchains.foojay-resolver-convention.gradle.plugin/1.0.0": {
+   "pom": "sha256-8TMkmhh1Suah0nAdANhJsa+6ewaD3bX8GxinAHHOwvo="
+  }
+ },
+ "https://repo.maven.apache.org/maven2": {
+  "biz/aQute/bnd#biz.aQute.bnd.annotation/7.1.0": {
+   "jar": "sha256-9pwt46aVwRPRJayAU8kqaAo86dAuolhFCVzy1GJqdmM=",
+   "pom": "sha256-WCLfSRg9+SK6Wa53Oi2Mzrhq4eIPQfGYcxMd0YJJT3o="
+  },
   "com/diffplug/durian#durian-collect/1.2.0": {
    "jar": "sha256-sZTAuIAhzBFsIcHcdvScLB/hda9by3TIume527+aSMw=",
    "pom": "sha256-i7diCGoKT9KmRzu/kFx0R2OvodWaVjD3O7BLeHLAn/M="
@@ -19,222 +41,23 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.9.0": {
-   "pom": "sha256-KiSidLMlcjuB1QGv6fjuNTNJK+WK2VIVukcEh39e4Y0="
-  },
-  "com/diffplug/spotless#spotless-lib-extra/4.9.0": {
-   "jar": "sha256-HyB4zQvxKfI/aIGO8OrU6ZzrqKsAjmOKwDEbUHsBKZw=",
-   "module": "sha256-I50MaVyJBIeDyCJl4zMasKuy2R2M3KlK6mTFAn0trCs=",
-   "pom": "sha256-4wnu/KcMgWId/dV/l3tpBl8bLn/F1e5Ter3IWJqR7Js="
-  },
-  "com/diffplug/spotless#spotless-lib/4.9.0": {
-   "jar": "sha256-kJBhy1A+7QEskhkMHZAXa7on65jVopAG6tFoGlkG8m8=",
-   "module": "sha256-5ev03bdRVVuCANvKHdvU32eoI7dR1b71/s+m2wiZoyw=",
-   "pom": "sha256-ieleUBzLXDxf9VR8iyR3/Clbl34Nj34OULWTrue9sL4="
-  },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.9.0": {
-   "jar": "sha256-quTS9fpQJs0gJ0xXYP0Be0mSMAMv6E39jkgquZYNN2Y=",
-   "module": "sha256-Rdxah2UCG19mXf3ilysGO5Zgt0tySYdVqUVDQ0PYAOc=",
-   "pom": "sha256-PNYQSZvqWU/zcOUC/g/oAAWXUNpyrGTsPlBnkM0hE0s="
-  },
-  "com/google/code/gson#gson-parent/2.10.1": {
-   "pom": "sha256-QkjgiCQmxhUYI4XWCGw+8yYudplXGJ4pMGKAuFSCuDM="
-  },
-  "com/google/code/gson#gson/2.10.1": {
-   "jar": "sha256-QkHBSncnw0/uplB+yAExij1KkPBw5FJWgQefuU7kxZM=",
-   "pom": "sha256-0rEVY09cCF20ucn/wmWOieIx/b++IkISGhzZXU2Ujdc="
-  },
-  "com/googlecode/concurrent-trees#concurrent-trees/2.6.1": {
-   "jar": "sha256-BONySYTipcv1VgbPo3KlvT08XSohUzpwBOPN5Tl2H6U=",
-   "pom": "sha256-Q8K5sULnBV0fKlgn8QlEkl0idH2XVrMlDAeqtHU4qXE="
-  },
-  "com/googlecode/javaewah#JavaEWAH/1.2.3": {
-   "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
-   "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
-  },
-  "com/squareup/moshi#moshi-kotlin/1.12.0": {
-   "module": "sha256-KnvKZtbM8WhVy1oKp8lRWPaIklomPv5MIEsjclSGH6E=",
-   "pom": "sha256-gwdSmAK8nLCHd24CabvdaSBG+kpz8ZDVgUpaj5JmJ24="
-  },
-  "com/squareup/moshi#moshi-kotlin/1.15.2": {
-   "jar": "sha256-XDnNd+g7ERr5xUcIFzr5aon9OwnRUBmhHaNV6D6X11o=",
-   "module": "sha256-6ddoeYIDBJSDyuIM4wDO3/Ibu0NL7zjH+R7mqi8DTDE=",
-   "pom": "sha256-q2sPPkQKRQndlAu6HCZlj+tGqHaZxtZSZ+n/lsnRsDA="
-  },
-  "com/squareup/moshi#moshi/1.15.2": {
-   "jar": "sha256-dn91ksbGHraTVJom0zPBIfU4OCa9KHuJmGeqMm2uVeQ=",
-   "module": "sha256-2VLG3ZGntCbD8KUe3D986zSQrAH/GDAVJ63+x6eDfdk=",
-   "pom": "sha256-MXodP7cFQDG/6QzKibECSQH9m5/MqZFmws54U7X8e9k="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.10.3": {
+   "pom": "sha256-t8N0UctypSsnB7PUpvPLA5e8L2WG9EEc0iXZlIIQhHE="
   },
-  "com/squareup/okhttp3#okhttp-jvm/5.1.0": {
-   "jar": "sha256-pqrH8V08LDy9Kvfs9W+XQHFkpgSy24eVKZUOMc6mmbI=",
-   "module": "sha256-sulz7WEYTDMNpU5+YuW6STQLZkh1x8PiLfjvSWB8TXA=",
-   "pom": "sha256-aNCp1oSYz/jQM+gJUKihDamZiE6Y07RMiNDpsAUd4nA="
+  "com/diffplug/spotless#spotless-lib-extra/4.10.3": {
+   "jar": "sha256-xQddldmbngOnfHt6saWSSD6kIIpVz8vVbgQl0oGBr5c=",
+   "module": "sha256-4yf8ulUb+BvAYa3n9yVQTzHs1iczKXsTW4uw8UIYP38=",
+   "pom": "sha256-5EB47jMhSIKpzp8Oc6AC2KdVt8xjV/xtrk19g7ze36A="
   },
-  "com/squareup/okhttp3#okhttp/4.12.0": {
-   "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
-   "pom": "sha256-fHNwQKlBlSLnxQzAJ0FqcP58dinlKyGZNa3mtBGcfTg="
+  "com/diffplug/spotless#spotless-lib/4.10.3": {
+   "jar": "sha256-gI7S1kMPDfciM/E0lKApFEQnoMDDZrSDQHjucGbNMck=",
+   "module": "sha256-yO61EDqrTCdBcVuWLGspu+wtc1PKO73IIKg4AUPYxMs=",
+   "pom": "sha256-L2Y9rKglQ7U1I3X/iTiU7N4QL4OvVMtZ+6lePpWSUw8="
   },
-  "com/squareup/okhttp3#okhttp/5.1.0": {
-   "module": "sha256-9Lg+E7Rr8Q9cccDL82M54X4ttXZwDaNElfulX063g24=",
-   "pom": "sha256-hwO2W8qKgsj6H3DHt4FTtAx5FrKQUS/PmA5/IaZQpzc="
-  },
-  "com/squareup/okio#okio-jvm/3.15.0": {
-   "jar": "sha256-SD3Dg7EEnSIIkjIqDWpDCEJfCbsFtIxD1Oqp/4KxzRY=",
-   "module": "sha256-mJRUqUrvvClwMoiPE1rNoUqf+0aWDn2EYDkl0mkkHuc=",
-   "pom": "sha256-B45C9oykYT/yWX+8VUHFzleM3MSIOdqJ2nynYFGL+3k="
-  },
-  "com/squareup/okio#okio/3.15.0": {
-   "module": "sha256-EWgmBmzrTTM2p05xcqM3UWF+w0S8UKNPmbDSSVmko50=",
-   "pom": "sha256-LXN4VBFATurDLwRzouB6sVFrmFCpKAzGGgi0eXkMzPg="
-  },
-  "com/squareup/okio#okio/3.7.0": {
-   "module": "sha256-88rgCfC2yEL7vFLOd1QsGdGdVu6ZpeVVZH8Lr8nVDPo=",
-   "pom": "sha256-H2KMRSg726uM4DwHps+3akeLjdrhgL2PNKusJz5Id24="
-  },
-  "com/squareup/retrofit2#converter-moshi/3.0.0": {
-   "jar": "sha256-ZGvu0DvXflHa0N9r0FwqOcvIVi2OG5uM+RJkgXgWEaY=",
-   "module": "sha256-6q95+rrp5+RoX5c4jCsBpT45OxD22f+XaCd3pbehA1o=",
-   "pom": "sha256-M1Z1NIxZWjxU06krIS02bpb5ZNHw2yy+DrO0J/dCdPQ="
-  },
-  "com/squareup/retrofit2#converter-scalars/3.0.0": {
-   "jar": "sha256-uXzwaSmoDUm8Yy5E8hnPCnGF/Ezuhh7JCtHQ5IIIQCM=",
-   "module": "sha256-gECNEiZVQbMCRDuw++YUb0BqglP+fDdudWulhAujnKQ=",
-   "pom": "sha256-B42x+Kgsb48K0vzzn7ia4bfUf1XQIlGEksToSN1QL8c="
-  },
-  "com/squareup/retrofit2#retrofit/3.0.0": {
-   "jar": "sha256-acai00UbbflUmpP6t0QJTr8HpLDOT0U9bI9XXvD+yaE=",
-   "module": "sha256-PeUoKbiYIVU06G7aJo2kSf/L+VsYcD2lKdmYgyd0hPc=",
-   "pom": "sha256-/BaPqJcZiIc331OurA9JgLP07z5hIeMww2YGHJlrBoA="
-  },
-  "com/vanniktech#central-portal/0.37.0": {
-   "jar": "sha256-kwfvmBAa6J+8fOHaGUuOSmFD86UABRAaNMqvAzWTq80=",
-   "module": "sha256-P3kUIJpn7TZNapAUTmdLmaqE/EbMnvTClxHx8xJfmjM=",
-   "pom": "sha256-GUHRn2TZhNi0lask4dv0cnnRjg6MAFGnXObAyJ55fmE="
-  },
-  "com/vanniktech#gradle-maven-publish-plugin/0.37.0": {
-   "jar": "sha256-791n0gdCkJR0NgFPsI5z2St1PYjnRQgmUxgJGC2+w+g=",
-   "module": "sha256-I06UPxZEkvX58jEZC+ZrRaIgyQMxEuZBFUSAP0Wj1gg=",
-   "pom": "sha256-4f6Q6tPW4EYwJa7qWAJix4Z69ttwd98WUdJVJu1yloE="
-  },
-  "com/vanniktech/maven/publish#com.vanniktech.maven.publish.gradle.plugin/0.37.0": {
-   "pom": "sha256-ouTnHN/CnrFsIh8thmnQcIRYh+5uVePTVtukwqKAHA8="
-  },
-  "commons-codec#commons-codec/1.22.0": {
-   "jar": "sha256-0WT+efJiwy2bGKC1stMX0cJ2U9Xpj9K5mMJL+QHHLOQ=",
-   "pom": "sha256-2aVl2Xj6pp0rEZX7HsJ+YPKef+sJr7ha2sePKABo+P4="
-  },
-  "dev/equo/ide#solstice/1.8.2": {
-   "jar": "sha256-nslXwJZgBSDcmfN6EEp/TJkNQMLdN17pYOt8bNUMEvM=",
-   "module": "sha256-SrIVTJ83agthp6/i0djQJ+pvOQ08hyzkcKbZgqR+Wv4=",
-   "pom": "sha256-70jsrBwclJAdj/ML8J16CClTQCNnLdXiVyek6Vh+oFM="
-  },
-  "io/github/ben-manes#gradle-versions-plugin/0.61.0": {
-   "jar": "sha256-mJ8+SRowHTvbWPAAas4bbZaErlgqnJQTn/Ts7BAuL0E=",
-   "module": "sha256-G0LzF0nBL+yVnhrcoNx8JhKdSFfDpDpSV+zjbsz/IIs=",
-   "pom": "sha256-VQGnKdnO2QESPQhj8ASaUGhP8L6M3dZeg8ZAdidBSBg="
-  },
-  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.61.0": {
-   "pom": "sha256-WVYFYj1mllFw0+LCjVqbI3eflzrk+AXy8ztzkBOsp4M="
-  },
-  "org/apache#apache/37": {
-   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
-  },
-  "org/apache/commons#commons-parent/98": {
-   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
-  },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.7.0.202606012155-r": {
-   "pom": "sha256-S4qHPLaFhEH/MSUDTbVU0leSL7cIIEeVtyAZDW+05iE="
-  },
-  "org/eclipse/jgit#org.eclipse.jgit/7.7.0.202606012155-r": {
-   "jar": "sha256-onxHjV94vD2VRh8VOmDv3xYjknUCxopFetmplaNcWnw=",
-   "pom": "sha256-owH00aR2nxrSVstU54V6Uq8n59A+UMo8UPTLZDw98SY="
-  },
-  "org/eclipse/platform#org.eclipse.osgi/3.24.200": {
-   "jar": "sha256-v+g/zR+gNOuamGs8tuXisY27rLZ+q9qtLaMoBOzYxlo=",
-   "pom": "sha256-sMVs+qxqcAh+RUJXzABLfTb7uYk9vu5N64fGISWGERY="
-  },
-  "org/gradle/toolchains#foojay-resolver/0.8.0": {
-   "jar": "sha256-+Q5pNRY46QueyYSOdZ0hhjWQfAklQRkRUAN7CyLlFAw=",
-   "module": "sha256-jDzPVNoHLGSkDgaIKqplIzbLKe7C6iMPBtaEOrs4TVE=",
-   "pom": "sha256-pxZyrK0MCu4576V1P1yU+aSjWh2sBl4ii8rDQt6nxUg="
-  },
-  "org/gradle/toolchains/foojay-resolver-convention#org.gradle.toolchains.foojay-resolver-convention.gradle.plugin/0.8.0": {
-   "pom": "sha256-O2ciN72cwejoyobvWnkgpnj2nQTS9L+9DFouedRcXLU="
-  },
-  "org/jetbrains#annotations/13.0": {
-   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
-   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
-  },
-  "org/jetbrains/kotlin#kotlin-bom/2.4.10": {
-   "pom": "sha256-O6/jfBQqdSfxEHgjrWQ66y84kz2yBZR7n/IdXdMSjow="
-  },
-  "org/jetbrains/kotlin#kotlin-reflect/2.4.10": {
-   "jar": "sha256-JaGu90VNRlSOyq9RAhsOUuOBQaYu11rxJNoQm3MkxOU=",
-   "pom": "sha256-QljwIS9L1y4wR/farOOODeLr/z9+kj6DZDH9j1sZGJ0="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.4.10": {
-   "jar": "sha256-56j+fKzzucg49rP8sm391B+ERVGjumf9P5WaDZ1cC+8=",
-   "pom": "sha256-kk1NXVO8CbyNA8JiMZ3QG3/YdtQfTP4wlvWFxC/2qkg="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
-   "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.4.10": {
-   "jar": "sha256-CDRrf0z7pAwRORYcnzC2gZn0Jc7PO2PeZ4OAY/NKBcc=",
-   "pom": "sha256-O0/XwE1zlcr+fh4d7oSSYb/gPGjQVFlBjLNWBXUM2ic="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.4.10": {
-   "jar": "sha256-TsApO8N1FCOyA/HYSTJRxXxC5z62N3prhWDQl0/wpt8=",
-   "module": "sha256-HASpjxIAyHBdAV3wiXchFYnuy8h88cTG0oqSaC/oRG4=",
-   "pom": "sha256-n4HyXpa5GRUzkt7VO9MyFudmJJCc/QgKPtsnjUT8NPA="
-  },
-  "org/junit#junit-bom/5.14.2": {
-   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
-   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
-  },
-  "org/openrewrite#plugin/7.38.0": {
-   "jar": "sha256-EQv0rWjNbR8w/U+OGDJsEtx1c7w/qegxcwOM+Q60wpA=",
-   "module": "sha256-RFc6m3BSzSf0iDUk6w4nonJh1z26LjQNIlmoYJ+b238=",
-   "pom": "sha256-yWWNQSSIYEwRpFsEioZh79nRkAaM0QhFtOIIjug9wTA="
-  },
-  "org/openrewrite#rewrite-bom/8.88.0": {
-   "pom": "sha256-e4M7Un9RQlYsb4arBC5yA7Q2R2/T+NGmvPxsJ1z7czM="
-  },
-  "org/openrewrite/rewrite#org.openrewrite.rewrite.gradle.plugin/7.38.0": {
-   "pom": "sha256-h+8/F5ugKbFnehhUvU66M8Q5HRRQ1FPTortn0Os4WIE="
-  },
-  "org/slf4j#slf4j-api/2.0.18": {
-   "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
-   "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
-  },
-  "org/slf4j#slf4j-bom/2.0.18": {
-   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
-  },
-  "org/slf4j#slf4j-parent/2.0.18": {
-   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
-  },
-  "org/sonatype/oss#oss-parent/5": {
-   "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
-  },
-  "org/sonatype/oss#oss-parent/7": {
-   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
-  },
-  "org/tukaani#xz/1.9": {
-   "jar": "sha256-IRswbPxE+Plt86Cj3a91uoxSie7XfWDXL4ibuFX1NeU=",
-   "pom": "sha256-CTvhsDMxvOKTLWglw36YJy12Ieap6fuTKJoAJRi43Vo="
-  }
- },
- "https://repo.maven.apache.org/maven2": {
-  "biz/aQute/bnd#biz.aQute.bnd.annotation/7.1.0": {
-   "jar": "sha256-9pwt46aVwRPRJayAU8kqaAo86dAuolhFCVzy1GJqdmM=",
-   "pom": "sha256-WCLfSRg9+SK6Wa53Oi2Mzrhq4eIPQfGYcxMd0YJJT3o="
-  },
-  "com/fasterxml#oss-parent/43": {
-   "pom": "sha256-5VhcwcNwebLjgXqJl5RXNvFYgxhE1Z0OTTpFsnYR+SY="
-  },
-  "com/fasterxml#oss-parent/55": {
-   "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.10.3": {
+   "jar": "sha256-APjuWFPG0S+J7OYgPsKwi/DhyYhUYl1MyNObh7IzAig=",
+   "module": "sha256-kKeMB5YdT79cLHNjicDWKmUN29c0YEeVtOix4+gnj5Y=",
+   "pom": "sha256-5a35jqu1bxociDIKfot02DFjm+YZkwiHiIrKCkZb4Ho="
   },
   "com/fasterxml#oss-parent/58": {
    "pom": "sha256-VnDmrBxN3MnUE8+HmXpdou+qTSq+Q5Njr57xAqCgnkA="
@@ -248,9 +71,6 @@
   "com/fasterxml#oss-parent/69": {
    "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
-  "com/fasterxml#oss-parent/75": {
-   "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
-  },
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
@@ -260,21 +80,12 @@
   "com/fasterxml/jackson#jackson-base/2.19.1": {
    "pom": "sha256-tzFwCGYicYqn1sGsCpSbZVD5vRSkRnLBo/K457doLhQ="
   },
-  "com/fasterxml/jackson#jackson-base/2.21.5": {
-   "pom": "sha256-T04r6gD/5XX17AVMB6T7w0wZVdhjXAGj6IATvyxx3v8="
-  },
   "com/fasterxml/jackson#jackson-base/2.22.1": {
    "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
   },
-  "com/fasterxml/jackson#jackson-bom/2.13.4.20221013": {
-   "pom": "sha256-y2P4/5jHzL5THjdkviyR0nW4/P4pcs1nqn8KeBojmjY="
-  },
   "com/fasterxml/jackson#jackson-bom/2.17.1": {
    "pom": "sha256-n0RhIo4SkQPu16MC3BABqy5Mgt086pFcKn27jMYe/SU="
   },
-  "com/fasterxml/jackson#jackson-bom/2.17.2": {
-   "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
-  },
   "com/fasterxml/jackson#jackson-bom/2.18.3": {
    "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
   },
@@ -284,20 +95,11 @@
   "com/fasterxml/jackson#jackson-bom/2.19.2": {
    "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.2": {
-   "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.21.5": {
-   "pom": "sha256-V/4i3sZZ3gZVNX+tBYLvfIsv5aiQam8f8by70eRVSEY="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.22.0": {
-   "pom": "sha256-Yx1zbVKdGb+iUFTYuaRCZFh72NJEmuisGMcfDvLS8kQ="
-  },
   "com/fasterxml/jackson#jackson-bom/2.22.1": {
    "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
   },
-  "com/fasterxml/jackson#jackson-parent/2.13": {
-   "pom": "sha256-K7qJl4Fyrx7/y00UPQmSGj8wgspNzxIrHe2Yv1WyrVc="
+  "com/fasterxml/jackson#jackson-bom/2.22.2": {
+   "pom": "sha256-qTrVuEYvjVkgsShkepufI2NCtP1OcSh9qfcYf9hkLwI="
   },
   "com/fasterxml/jackson#jackson-parent/2.17": {
    "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
@@ -311,9 +113,6 @@
   "com/fasterxml/jackson#jackson-parent/2.19.3": {
    "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
-  "com/fasterxml/jackson#jackson-parent/2.21": {
-   "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
-  },
   "com/fasterxml/jackson#jackson-parent/2.22": {
    "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
   },
@@ -321,11 +120,6 @@
    "module": "sha256-GpQP75txqcrROLbmRlagMsS82A2DieBXDbP478JMftA=",
    "pom": "sha256-19pMaD48eSc1pvS2xxwEF0XisdcDWQNQq5rPSufzyy0="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
-   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
-   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
-   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
-  },
   "com/fasterxml/jackson/core#jackson-annotations/2.22": {
    "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
    "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
@@ -339,11 +133,6 @@
    "module": "sha256-SZrw5ZPg0uFL2SnjRJnXIqbtT0KxsJ4inrzUgCzsF60=",
    "pom": "sha256-Ciaizbd+H4G9km0juNWGw5XPPYiRkyrXA3D9RhtIfRo="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.21.5": {
-   "jar": "sha256-tktYdBYrUDoOWKj3dYJm6N2fkb9J46Wa4LX0dYmiMbc=",
-   "module": "sha256-3hE/RTHe9Q/rEr4E5wdKj3b18+8pDPiGuQCGpOJ0Uw8=",
-   "pom": "sha256-N2IPWbeJFti+VjAcczhNFdVFwOIXQxvG0Seo2IDfQH0="
-  },
   "com/fasterxml/jackson/core#jackson-core/2.22.1": {
    "jar": "sha256-lB/wKbzbk+g9IJzlFsGn+4u6wH0KL6Ei9b8ZSyzXtPQ=",
    "module": "sha256-2nBmcafpaPNqosDDxCOXdRzkfMlSsmS8KnRG2iddjgs=",
@@ -353,72 +142,23 @@
    "module": "sha256-XvVBTiXAofGXClB66vPoH8vMELeV2/fz8sO74iL0STw=",
    "pom": "sha256-0FgUkLOlW0piD5Dx88rShW5vLYEOTntMrvCANYU5qMA="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.5": {
-   "jar": "sha256-UHQYwPr9OLKyz7cEUhYw2mE6jkzIOBGVpvQYAXiD4sA=",
-   "module": "sha256-kg4qAhGjH1TS5+Tv/cWA0Cw0Eqb+/bYyqAVOYMR1g4E=",
-   "pom": "sha256-cu7sNq3UbNfRhf7YkmXNuXp/wFzzQTzipZRA7+GCOhI="
-  },
   "com/fasterxml/jackson/core#jackson-databind/2.22.1": {
    "jar": "sha256-fc1+U77B9Wx60ni9HKCEC+vMWV1hzkTWqEOau3W5ZbI=",
    "module": "sha256-BU8QUBvTY+X9iCI7aoKAEJ+L+gx2EGgeWGadVyC3GrI=",
    "pom": "sha256-C8j5jHvXIyvJAyT8Y8L1b3rpLe4r8NwwNmn04t6MH2k="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-csv/2.21.5": {
-   "jar": "sha256-sni9IoBQk+Gz4xya1/onc9OsniUNqMtWa9kUM0zFGpY=",
-   "module": "sha256-QqeW7Mdnz86f5WVhSRZQHu+c284bsxhHL2eL8F8dWcY=",
-   "pom": "sha256-1SHE9w2jiR/Il+Ve3IsIq+OQwujk73XtV6a2WZQ9n1I="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-smile/2.21.5": {
-   "jar": "sha256-GTt6fAwqKmY/gFqCIt/gPOlN4s7gclTIWmluZLEhlPI=",
-   "module": "sha256-PinT7JLOluqeyv/VTbjQxCw2FDZRV2wbZIamDIopEh4=",
-   "pom": "sha256-6KTPTG7EBHC3FaMEVTzPbuo+5fPRWys5cwaFqCZBhYM="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-smile/2.22.1": {
-   "jar": "sha256-n6RAg0VxtWRbsKCgRiImIyogmsKICeYiX8sWp/Ysffg=",
-   "module": "sha256-5zwp5wWxSuVwjxvUp4M784h1DM7DgVlWSCQtk/wZIg4=",
-   "pom": "sha256-251DjwT4Kgdd2C7b3DIoVw1gDreV4HUDr+iu0NEEH+Y="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.21.5": {
-   "jar": "sha256-h7KmooWprFGzqjOFrKRNOvTafw/1u0X04s9YdT8iTTk=",
-   "module": "sha256-giSx/iNorRFBA9U8YkCzPsqVy2rBP+IculFRxhqIDsA=",
-   "pom": "sha256-rjCA/QyQm0KR1PXAjgUOR9R1lP4yrEqVKhrLuMwd17o="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.5": {
-   "jar": "sha256-wmFDrFUD/VRb1ekGP0WiSZvomXFVmHXkfMho75NZ0Qs=",
-   "module": "sha256-vt0uMLCLU+l7ZFxEgg6r4Lw0hdweEhzK8oRVNiobX7o=",
-   "pom": "sha256-pcVAEOZRk1PLU4rPBUcLfPIGkRNxYvgIAAK6jUodjhI="
-  },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.1": {
    "jar": "sha256-zDoOVAeRqaHLzXWEdnuEVy/9oLcoI4VlWPR96mmujtE=",
    "module": "sha256-9BhDAoPmesN0h+Ny16vC+952P+OeAK06Y+hkQ1bRpG4=",
    "pom": "sha256-SDRavJ9jg35z7wr4MZOyaOBdHA5j4pNP3L144m6JMv8="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.21.5": {
-   "pom": "sha256-Ygh0HfGqg0/CsHgiPx26cuS2AnpY6vqYFvvGPH56Xq4="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.22.1": {
-   "pom": "sha256-suIjf6Sd89ODZlI0y30DqN3VzO8pw15zHyTAzvX6p4E="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.5": {
-   "pom": "sha256-S0Hyl4NxwA3DoZo8O5y1tIodakF/HHo/04OzPDMQeRE="
-  },
   "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.1": {
    "pom": "sha256-gWgEG1ExNxbE/aqgRjdrDv7nixxCznOipdHEr4oboLY="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.21.5": {
-   "jar": "sha256-yLGg0U/7P4+KHxgoVsiAOj7h18Guto3+4I8i2TTOEI8=",
-   "module": "sha256-JC0kd74WkJP03O+R+AW/Tm6qvq6bFi0VC0PGZ4s6vwA=",
-   "pom": "sha256-uC46UfeC+aNYhqXyCj6Wa8ZuHzl6drivM+6+/SjRjUU="
-  },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.3": {
    "module": "sha256-Kt37kDio5g8OlWOZLC3sdYpQxDvH8ECVnYXbbp1o04w=",
    "pom": "sha256-LIA9pFO2CM4OQ6FscvAaWf5Dg++oV6jxszQhc2bqJk0="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.5": {
-   "jar": "sha256-6UH5cY0WpklhTLBnEd4G2jRyKv/5zuC3cl/FMYY4MEw=",
-   "module": "sha256-sHkfYRkFFK8zZmAKR0DEmpI6w8fiPchZC9w11wwV5Kw=",
-   "pom": "sha256-jFvmbIvyBblO0PRTTZKlmG/oig/TrtEhJmVXMBAN/xo="
-  },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.1": {
    "jar": "sha256-hdpFt+XlZUGJY/+PDcsYQ2WwVXwVRokz9DGN3lw86EU=",
    "module": "sha256-Nnh3PCeslU+rY6R5QpXaaTWizdoLG3QOU9V2I/pbjH4=",
@@ -446,79 +186,53 @@
    "module": "sha256-uejotTdK9EYoqNK/PCmS1hHZl1kn5As6RYXL8xhoV2U=",
    "pom": "sha256-0REbllQi+h9TXIVx/NfBq6ZMjuBxfaVbDt2v/8QHsjk="
   },
-  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.21.5": {
-   "jar": "sha256-eVrD6jsqwLkXIrFOCjzsSBYWMFP7pGmll0uxs/9eOug=",
-   "module": "sha256-rSLg0EchgVM3GPCAyp15SWdY/wRKn+Rff7WMhwtSKpU=",
-   "pom": "sha256-YIPUjPoshe783eF5nFve+e90GbRYWYpe4U1/osxH7Ck="
-  },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.21.5": {
-   "jar": "sha256-h9ofdtI4Zfh990BljpbpBv1Cnl3zqPlJVRlV1tu1Epw=",
-   "module": "sha256-Fof9OSdTN3QZVW0VXj3qTQWcj3rolyY/cX1aalCdwlk=",
-   "pom": "sha256-2SEXsbKUsWrl1jhNmbqZj1CnAj08xYTghShmwrmQPME="
-  },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.22.1": {
-   "jar": "sha256-3DRBEP7Zd5vuVCkQRNHSCbrDHOmET1saIXzka9dIkfk=",
-   "module": "sha256-O4QG/Ljx1UH9+CUzptGWyKjJCCYJNEzwhA9ot9VY3Xs=",
-   "pom": "sha256-s0LmWTw8t40Id01WlJpvlZhFguaHium9wBobjVihX28="
-  },
   "com/fasterxml/jackson/module#jackson-modules-base/2.19.1": {
    "pom": "sha256-uyZ0KcR5L6jp8JcSsoxGbRtN5eIBrOXih8ET+KaWM0Y="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.21.5": {
-   "pom": "sha256-jtsH9sVH3ANTxb5UK6GxtEeRXpI5ARdMizYH+1Q7bWQ="
-  },
   "com/fasterxml/jackson/module#jackson-modules-base/2.22.1": {
    "pom": "sha256-I/4aRDPfBXDLP8bg/IZjbmI+W3s82J+00amwMu7flNI="
   },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.18.3": {
    "pom": "sha256-rehezbxjw22XyQcnNfQfeUGO+K0EA755gtr/9BxfruM="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.5": {
-   "pom": "sha256-OBg4tfHp+pnIJ1ar68DM0gvH2TdQEXzp0WxKdQ4eZsU="
-  },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.22.1": {
    "pom": "sha256-okGiHVaPw6pOwsRuyZ46Yis2ZdjY6dgXCZKtHGkx6W8="
   },
-  "com/fasterxml/woodstox#woodstox-core/7.1.1": {
-   "jar": "sha256-ArnQIunUdwT/inqFmg2/07KIKoMR63/x4YD3YMzaJxI=",
-   "pom": "sha256-r7XLRdQcH542dZCd5P7yQr3BzqRHagY0riD016VEM/8="
-  },
-  "com/github/ben-manes/caffeine#caffeine/2.9.3": {
-   "jar": "sha256-Hgp7vvHdeRZTFD8/BdDkiZNL9UgeWKh8nmGc1Gtocps=",
-   "module": "sha256-J9/TStZlaZDTxzF2NEsJkfLIJwn6swcJs93qj6MAMHA=",
-   "pom": "sha256-b6TxwQGSgG+O8FtdS+e9n1zli4dvZDZNTpDD/AkjI9w="
+  "com/github/openjson#openjson/1.0.13": {
+   "jar": "sha256-fUGEz4kfNZ7nIJWkzhy5zY88Z2Z23+cW6on6tNDm6VM=",
+   "pom": "sha256-bH6VO09at9+Uppnum6jk7NneKghLcombV2R6I3WJhqg="
   },
   "com/google/android#annotations/4.1.1.4": {
    "jar": "sha256-unNOHoTAnWFa9qCdMwNLTwRC+Hct7BIO+zdthqVlrhU=",
    "pom": "sha256-5LtUdTw2onoOXXAVSlA0/t2P6sQoIpUDS/1IPWx6rng="
   },
-  "com/google/api#api-common/2.67.0": {
-   "jar": "sha256-WYz5afttExCfy5LU857i3AV3wlORFxPjis1cQpXBY8U=",
-   "pom": "sha256-vCAy1DIaBwx6brXuUwozdbvIBRHocRejF/atmYXApOg="
+  "com/google/api#api-common/2.69.0": {
+   "jar": "sha256-kJWXfl3s1sbdfgh8GIailOYVJXThJjoIzrDQjLzeYrA=",
+   "pom": "sha256-S1RLYWkJLsUZgYA8mqjb026OU2piE4GgPOozjLSzTIE="
   },
-  "com/google/api#gapic-generator-java-bom/2.76.0": {
-   "pom": "sha256-l1rKoWvawn3Jztiwp8DkjOPWKmAWDMd4w4GmeCh7Dms="
+  "com/google/api#gapic-generator-java-bom/2.78.0": {
+   "pom": "sha256-Z3oTNwDLS+t0v1rXKp9idFSH/uZl/ShzCog6BiPCZSM="
   },
-  "com/google/api#gapic-generator-java-pom-parent/2.76.0": {
-   "pom": "sha256-Bf2kc7zhY15iiX0RWedoiwgRVaIsUGdjuoTevPtvl0s="
+  "com/google/api#gapic-generator-java-pom-parent/2.78.0": {
+   "pom": "sha256-wgnfExunLGfBL5WB09NvGS1aGRnUO5XLFGDwCPVYm9o="
   },
-  "com/google/api#gax-bom/2.84.0": {
-   "pom": "sha256-0neszmUFwHF6LlPYuPjVqydHTRsmqcTx3VAaxA0bn4o="
+  "com/google/api#gax-bom/2.86.0": {
+   "pom": "sha256-aOFFh2WQ8XzvERTO/YEyUh72gQwWrB/jFsadn3n1EMk="
   },
-  "com/google/api#gax-grpc/2.84.0": {
-   "jar": "sha256-7KrOp3ICEHg5+KoR3kMkY84rAwtBe6H3kXBsRxlLk1o=",
-   "pom": "sha256-HpO7/SH1/TFEzN68IG5RV0eRxzHdJcjmqBhtzZwElYs="
+  "com/google/api#gax-grpc/2.86.0": {
+   "jar": "sha256-Y/0OMnRlcbragZ2/RNsHyCVVZPYjd5ocErZTm32CS+0=",
+   "pom": "sha256-UKDabL1/31T7bPUmKbLfBzcsu4IGv8gxscaOniLpdPM="
   },
-  "com/google/api#gax-httpjson/2.84.0": {
-   "jar": "sha256-tLEBaD4XX9AMKtqOGlpDSEAs6VaNISXO4TnjWbuPdEU=",
-   "pom": "sha256-7vmqsy2ok0Q8YAyYsI6rUKBVGRIvz/c8BfTnOM4Ce5U="
+  "com/google/api#gax-httpjson/2.86.0": {
+   "jar": "sha256-K/pjhqOjJp5VPTMy/ysXIuLSolCiWeDCCFVQ02UuCPM=",
+   "pom": "sha256-viRYIzNCvd7EVvnOH1ngIelEdOxloZbF8lzqkyEqyro="
   },
-  "com/google/api#gax-parent/2.84.0": {
-   "pom": "sha256-xLjPYbKb0lNLgRQRIizIFV7TDS9RnSf1JpRYKsPlaks="
+  "com/google/api#gax-parent/2.86.0": {
+   "pom": "sha256-kWhc4DBblVYnXreO6hFBAyrPYlstbUp/AlL99WyrqGM="
   },
-  "com/google/api#gax/2.84.0": {
-   "jar": "sha256-urGGclBUf87ChIkDBsu0U0FG+uTNw118l8Syfa93eC4=",
-   "pom": "sha256-Ym3GMfGeDXxk3WhxNRBFhB/e/g3nYTowYWpgPHkiGl4="
+  "com/google/api#gax/2.86.0": {
+   "jar": "sha256-eFNR+/hFZDE5MHnbnx5Ez5+ASHk8SwwFS273K4uFrB0=",
+   "pom": "sha256-c4ddxJYZTmJUym5dLpWqrTJJRC/eXS+ob2XLwjb4964="
   },
   "com/google/api-client#google-api-client-appengine/2.9.1": {
    "jar": "sha256-fkNWY3r/N8CLK6ykLVQ/h28j4U6kGkQnXR0SOy4q/ws=",
@@ -538,45 +252,45 @@
    "jar": "sha256-XCsPm7ZOFstslwingveLLjA8harPlvcWkinxOMIMr5Q=",
    "pom": "sha256-GqGkM3rpdJ1CC0gIjL1jLX4iZNUn1z1O6n28iJ0vVh4="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1/3.32.0": {
-   "jar": "sha256-1t4GNwJSATipqyf76Nd82fHOSBxBKvysvrV+Rqwsp0s=",
-   "pom": "sha256-tVg6wuiCY2jeYLxYqmOiLi34Xk0K33+VNnl7vmF2vwE="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1/3.34.0": {
+   "jar": "sha256-NGbBYnVbyjbrJUbq0/cFS5X8MXsEdUfjZADzxtVil/s=",
+   "pom": "sha256-fLPmSmwhZtSefIPVGSmpXYQAiu5iWYuGkkZJNdhyyB4="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta1/3.32.0": {
-   "jar": "sha256-8SwC43jRCOuCmlLnmJJE5EhF8k/RZ2TfpNI6qDUisKk=",
-   "pom": "sha256-QZw5MURpxubQkRDZlor7X4kB99zp1vSI6OeeAupe7mM="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta1/3.34.0": {
+   "jar": "sha256-baSp3EAsLJ1p3al5t30d6CoxpLucR9yUwdw412msIaA=",
+   "pom": "sha256-5Xko6CNCR/8/5iDXxfdm0Oc91nFL4Eb1v1ETCdpA3Co="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta2/3.32.0": {
-   "jar": "sha256-AeNwwnCW6qZBNnY3TAVIsMf5cRImTyO4LjaN5CIbM2M=",
-   "pom": "sha256-MfiLMkZzOrAYURYyCpldchTHXX5mOdAjoW3KsGpslLs="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta2/3.34.0": {
+   "jar": "sha256-+ib6zz1oq5zWgr4r1ayjvGByB8dky7Wnxn3FycZSd2k=",
+   "pom": "sha256-V56I/46IhBUKhfIp818MLaTZlLGPK0tKKtKMZ2MsoUo="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1/3.32.0": {
-   "jar": "sha256-0DjI8q0Ux3en2/5fxIup3TjjdIsH+PwbMnt+ya+VJWs=",
-   "pom": "sha256-wbHcTxKmQ83gWDK61rm7ari0yEwO7peorAS9PknQghE="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1/3.34.0": {
+   "jar": "sha256-6lApsCECNZ3QaQ+6rFuqDhz6uENFBH3KaPFd3LvEzes=",
+   "pom": "sha256-hHTR2OYAS3nKLUe+n6S/8rb21PXEZVmpmj+mVz1LBu0="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1alpha/3.32.0": {
-   "jar": "sha256-jhJJjsq641I6M3F+8OyLojbssc3n07gx2a1viYxKc00=",
-   "pom": "sha256-mCBq+xOFS6zLi/HniiShhntKkFjsmAdeZ3F/AkrvN74="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1alpha/3.34.0": {
+   "jar": "sha256-UDGpxYtXxBCsJ62ynAXTHXuGIPKMtDpNO0ynsOFuyvI=",
+   "pom": "sha256-lLD8C9MNnd3l12ICmmnyLSF2HJO0sGsGuz1TUH4MoO0="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta/3.32.0": {
-   "jar": "sha256-sS9I2idXmTqvPUa2cPwz28OmoywjBpOkmehNMPLoyNM=",
-   "pom": "sha256-kjGqPjxozt/7y3r5mpTRFrQYmVFqxkvrxDzka9CuafE="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta/3.34.0": {
+   "jar": "sha256-2tkCiXt6BeAHdHj/6tk1ifuIRpra/q+zYcc4AFXWLyw=",
+   "pom": "sha256-AdVo3Ot0IuM5iSETPvSePD+3GVTsYIcx8pPn5LXaWt8="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta1/3.32.0": {
-   "jar": "sha256-Xjz8Ys7HWv9Cu+iG29d++7vBP/zmOflWWDFwJltusdg=",
-   "pom": "sha256-LrIvocElAQoh2HDUMFd848JT2e/v9sQwydzhXcSOiV4="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta1/3.34.0": {
+   "jar": "sha256-Ybenjo646+VfbCW0O/N4BLM6amyZ2JLKKNfKaf5cO64=",
+   "pom": "sha256-umdnzj8qDIiX/aSgAqNvPMJKZe4dhELHj2EUcW7BxDY="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta2/3.32.0": {
-   "jar": "sha256-C39FZgR/XzOLyTrPEj9pWQ62KjcSMApQZMhtCdyfsyE=",
-   "pom": "sha256-nEJOWlLDyChh+G/NW+90kXk1d81rA6KcbgE8V8DgeAE="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta2/3.34.0": {
+   "jar": "sha256-QNWjfZCFCXALmYcH9eqiJUHPkwI95iEd+UwV1Zvtf38=",
+   "pom": "sha256-oBkI5pOW/54wap1eSdwCdiELy2ywQUcF9rzTApIUQjI="
   },
-  "com/google/api/grpc#proto-google-common-protos/2.75.0": {
-   "jar": "sha256-++yQ12mA783P2StX2HmZxEjyHLFfNUb8iF+1+I4aJfI=",
-   "pom": "sha256-oSQCEHIS0s/ibRqxvMa+E/CJ9bnm7ObcQmU/qmqy9ng="
+  "com/google/api/grpc#proto-google-common-protos/2.77.0": {
+   "jar": "sha256-n0arc6FtZC6k0SceQvJ+eHdgeSSy/Ow/tWs7frUGtTk=",
+   "pom": "sha256-MYQ1jomfSCwCviDxEB0xsIo3WPajPtYjdJmE7pwT7uA="
   },
-  "com/google/api/grpc#proto-google-iam-v1/1.70.0": {
-   "jar": "sha256-pD93caXn9HUwRK9/vrOlLQ33Q3lT84kV4HPXitdrH0I=",
-   "pom": "sha256-ksbVm+dVn4Y3FBZvsq2WvXzss3aOjHD2jXXit+PPCGw="
+  "com/google/api/grpc#proto-google-iam-v1/1.72.0": {
+   "jar": "sha256-3ovATu9qU/jpiOD/SdEDi127yBcxwi6wMJesTGFEWDs=",
+   "pom": "sha256-zgJGSnR/MY2IUfckmYqbRYHlaRCsMRRosvV2hbd3HkY="
   },
   "com/google/apis#google-api-services-bigquery/v2-rev20260731-2.0.0": {
    "jar": "sha256-+P7op6L9YuasKElDw4mTmA1BEyUNdwJDxM6qw0QdWEk=",
@@ -589,16 +303,16 @@
   "com/google/auth#google-auth-library-bom/1.30.0": {
    "pom": "sha256-mSCzPghCOTmuWu2116O+wBWYvyZkSti6bnul2ov3ajY="
   },
-  "com/google/auth#google-auth-library-credentials/1.51.0": {
-   "jar": "sha256-vOZcptaJhVqI7y1FJU+PVB0m15NHJZPl+QbcrwUnTbE=",
-   "pom": "sha256-mNzCy7YiM4dbDAjhO8fggd6oPK+tvJI9fGHWh6pkxUU="
+  "com/google/auth#google-auth-library-credentials/1.53.0": {
+   "jar": "sha256-ms1vkDLA1+XaKQ30CCS+mG1NRAvIyC4Ke4MkaGJ0Sig=",
+   "pom": "sha256-hrw43VgJe6S0i/aeKH64LuXDAPNv2F2jTwKc2TWug5I="
   },
-  "com/google/auth#google-auth-library-oauth2-http/1.51.0": {
-   "jar": "sha256-o3CotuD3Tv9S1RkC1h+UDb3XcrJVE/XnOXCrcQMWJMY=",
-   "pom": "sha256-AOuJK9OIt/28zzVcoHrHYnjXpXbSX1kRY7aw7EhkJMk="
+  "com/google/auth#google-auth-library-oauth2-http/1.53.0": {
+   "jar": "sha256-VOgR9fpGOo1GKnB6fXDIQdCf3E60tLvRgil344EtWF0=",
+   "pom": "sha256-sW+Dq0kTIjz01CPnPLimtUJZj/PkRxBYN8UGpXCWHG0="
   },
-  "com/google/auth#google-auth-library-parent/1.51.0": {
-   "pom": "sha256-uYa5KgCEI4KwfclvJK5rYIYymWJ70SsC1ggQlGakhyk="
+  "com/google/auth#google-auth-library-parent/1.53.0": {
+   "pom": "sha256-VlsOlerQc+5+N6BIh+DE+8VHLvi4swRA0JU3R8H4fcE="
   },
   "com/google/auto/value#auto-value-annotations/1.11.0": {
    "jar": "sha256-WgVc5CVTM7M0bhqHA9pb+P8ElTIob9zTFxLWJKvhEd0=",
@@ -607,39 +321,39 @@
   "com/google/auto/value#auto-value-parent/1.11.0": {
    "pom": "sha256-Wg0dcYVS6KRdzOASjRtrliP6lxqCzSRXUyM7pyCMsp0="
   },
-  "com/google/cloud#first-party-dependencies/3.66.0": {
-   "pom": "sha256-r555cK1XtylNRNBcVtzxVYBQ+RdHry0fJ5yXJE+Fuk8="
+  "com/google/cloud#first-party-dependencies/3.68.0": {
+   "pom": "sha256-uz5UkBV5gmNMnvq+hN6Tsa4G5ZHogDXzL5EWgT+Q/v0="
   },
-  "com/google/cloud#google-cloud-bigquery/2.70.0": {
-   "jar": "sha256-vlEJOToqvsHEYybzQQANlBv8584FAkKD8fPzef5c0p4=",
-   "pom": "sha256-f9sZHJ8S89w3K1BwfiI5zlkMw4rRPwT4XnJiFcI3s/w="
+  "com/google/cloud#google-cloud-bigquery/2.72.0": {
+   "jar": "sha256-CMXTKjIpc5HeMM9gjeRcNUFHhrMHRNBVaN59o94Bhws=",
+   "pom": "sha256-avs8gRqdb/HeAfscorHXUKylFMu86GkbpRdgjUmj4KU="
   },
-  "com/google/cloud#google-cloud-bigquerystorage/3.32.0": {
-   "jar": "sha256-bUkVM8fnKfBdbKkLadaPkkJqvTyQrODrEYjU4xKFDYg=",
-   "pom": "sha256-ZHE+fQAy/vfoRwH0PRKon5z1yKikQxsi68F9iArVUwI="
+  "com/google/cloud#google-cloud-bigquerystorage/3.34.0": {
+   "jar": "sha256-6pbaAfazrYZeVdEg8fzGVskMtQ/KMnB+9wtKIhGaMQU=",
+   "pom": "sha256-yj3gw96zC9CCSVAeoc0uU7o4T2b3+/RGlvWfw3XPNYI="
   },
-  "com/google/cloud#google-cloud-core-bom/2.74.0": {
-   "pom": "sha256-wJ0OlnTVI6CwTXwNnV0FzxbotBdkWntotyElop+OcCs="
+  "com/google/cloud#google-cloud-core-bom/2.76.0": {
+   "pom": "sha256-Vmz7yq0YLEpTeiv0Og6FggJmLXhhe5/VdQd6bBsOcas="
   },
-  "com/google/cloud#google-cloud-core-http/2.74.0": {
-   "jar": "sha256-2u2RVeG9iwA1qHElsx6zPJgIc5c/SpRkTi78FPu0uHA=",
-   "pom": "sha256-yveA3nkPa62w79ch7t+IEtZa2Ab3daKfdPBEArnUnU8="
+  "com/google/cloud#google-cloud-core-http/2.76.0": {
+   "jar": "sha256-thI19+MW8lHWVxIDjU2aJqrZM8D13RfH+VxRK1SvW+8=",
+   "pom": "sha256-MyuVnHB5MS+e8yPXeRYUhbtIS7mh3U6Z0bsQOiL9r4E="
   },
-  "com/google/cloud#google-cloud-core-parent/2.74.0": {
-   "pom": "sha256-Z9EoHUa6LFEmR/isJpA9Cr1mmqzP1HyReP67Bd4jAmc="
+  "com/google/cloud#google-cloud-core-parent/2.76.0": {
+   "pom": "sha256-S/+XJpIuPHszR1az1g6YdQrwk4/9P2Q3IQxhzdsP7g8="
   },
-  "com/google/cloud#google-cloud-core/2.74.0": {
-   "jar": "sha256-x9ywj6SeMzSXmh1Au/8C/QUEMiBb3gS8dtI/m7iYTEs=",
-   "pom": "sha256-tSoBx/cAEELOh8I2suLeb6iM1jBv8ONStqzfjlYn6OY="
+  "com/google/cloud#google-cloud-core/2.76.0": {
+   "jar": "sha256-V52w6aAEkfTkTj2eaS20TBvo9Nw8/Q2uEJ+3Nlhu5c4=",
+   "pom": "sha256-94hBsp35zJi7AASz/Jgh5aCdiOKObHjIReytX+uQ2qI="
   },
   "com/google/cloud#google-cloud-shared-config/1.17.0": {
    "pom": "sha256-G6+ucuK+eVDVlWs5OFy5Z7I64enW9S8opGpfpEsvg7A="
   },
-  "com/google/cloud#google-cloud-shared-config/1.20.0": {
-   "pom": "sha256-b0iXmPHamHk940yy8TEMWwU2Q0wO1AZpH3bQZWb250E="
+  "com/google/cloud#google-cloud-shared-config/1.22.0": {
+   "pom": "sha256-h13IaM1u1mZXmt3CqbA9fo0HjS/mYfDXxbD/3rmMUQk="
   },
-  "com/google/cloud#google-cloud-shared-dependencies/3.66.0": {
-   "pom": "sha256-6xA+goYelwA1hdluVzTXGj3deCHZiTX8hs79jNx26bI="
+  "com/google/cloud#google-cloud-shared-dependencies/3.68.0": {
+   "pom": "sha256-xkZ67D38UyOn1qeHK7D8YvB7xpy3A68lJ7FDqh05t1c="
   },
   "com/google/cloud#native-image-shared-config/1.16.0": {
    "pom": "sha256-oC9dmGuHE9zoAhed38jE3fhUhpEs2ygKmLKmB0KEbiY="
@@ -647,11 +361,11 @@
   "com/google/cloud#native-image-shared-config/1.17.0": {
    "pom": "sha256-oI+9hHMAJ/x1SuKNAnOG+uhygGTdShtkKPnoIf4RKfs="
   },
-  "com/google/cloud#native-image-shared-config/1.20.0": {
-   "pom": "sha256-GYw62gcmsqGp2xujhzE253OkHnv8+OcdMTN67uquFZ0="
+  "com/google/cloud#native-image-shared-config/1.22.0": {
+   "pom": "sha256-PI/ZjzvEuGTAZ8pU5xiyuNTgaQCK1sn+/d4DBEE5s/M="
   },
-  "com/google/cloud#third-party-dependencies/3.66.0": {
-   "pom": "sha256-1K9+6yT+ZOL2jLMLkCWek2gSuIy1vgHWtH4vDBg4iME="
+  "com/google/cloud#third-party-dependencies/3.68.0": {
+   "pom": "sha256-1hWRpqKzNxaYChMmXqNrczhepGYcjZw5BYLOIpzWwRU="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
@@ -664,10 +378,6 @@
    "jar": "sha256-LL0Rm/GWHCh4gxCWPcgLpl9Yze7B3ROci9sSQPqiw28=",
    "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
   },
-  "com/google/errorprone#error_prone_annotations/2.10.0": {
-   "jar": "sha256-oknU0l37htQebIL8M131gBifDJ/uq9xTIz/B5QYHJKE=",
-   "pom": "sha256-1oDcn1eKd6bc2ZKywyUOsWinIUzyf48MrB8GUmcQwMw="
-  },
   "com/google/errorprone#error_prone_annotations/2.38.0": {
    "pom": "sha256-MAe++K/zro6hLYHD/qy08Vl5ss9cPjj8kYmpjeoUEWc="
   },
@@ -679,8 +389,9 @@
    "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
    "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
   },
-  "com/google/errorprone#error_prone_parent/2.10.0": {
-   "pom": "sha256-B4kah8SQ+QDBIJe+6V7By24HHIp9+BBmY4fgx3Lwifo="
+  "com/google/errorprone#error_prone_annotations/2.50.0": {
+   "jar": "sha256-RmdySHfx03pokgLaGR4j76dlfGLu+TzNrEBuzP5c3Qo=",
+   "pom": "sha256-caBoDSdzJLq0a+xLAPbxEcG3lKkx0NjNp5vLkkaYL5I="
   },
   "com/google/errorprone#error_prone_parent/2.38.0": {
    "pom": "sha256-5iRYpqPmMIG8fFezwPrJ8E92zjL2BlMttp/is9R7k0w="
@@ -691,6 +402,9 @@
   "com/google/errorprone#error_prone_parent/2.48.0": {
    "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
   },
+  "com/google/errorprone#error_prone_parent/2.50.0": {
+   "pom": "sha256-q/RaAZ2xJbUP9VE07Cr5SuNRl2EDit8KYLm9e0uLYlQ="
+  },
   "com/google/flatbuffers#flatbuffers-java/24.3.25": {
    "jar": "sha256-9bUANKU969qYCsqAO4sGlJ+TpAFjvB22zWlYHTcY41U=",
    "pom": "sha256-Ky8lE7P7ljm1Viy/s3MknJQEKo/IkSDQvchrVqja6XQ="
@@ -797,16 +511,64 @@
   "com/google/protobuf#protobuf-parent/4.33.6": {
    "pom": "sha256-jIBUwnp0ZtkWePDh3Q4HtPkznVps45q++Y02bMGhnVk="
   },
-  "com/googlecode/javaewah#JavaEWAH/1.1.13": {
-   "jar": "sha256-TA/aKx0xd1DX6jJONscLK8SDEMCqrme5jfCRXWltcRE=",
-   "pom": "sha256-lyWx/pxoENl3dQu4RBXqEILEtIjUqDn5cEu09ej8F/Q="
+  "com/googlecode/concurrent-trees#concurrent-trees/2.6.1": {
+   "jar": "sha256-BONySYTipcv1VgbPo3KlvT08XSohUzpwBOPN5Tl2H6U=",
+   "pom": "sha256-Q8K5sULnBV0fKlgn8QlEkl0idH2XVrMlDAeqtHU4qXE="
+  },
+  "com/googlecode/javaewah#JavaEWAH/1.2.3": {
+   "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
+   "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
   },
   "com/puppycrawl/tools#checkstyle/13.9.0": {
    "jar": "sha256-y+Dl6giMbyWOi59fOSeERr3OJROm6GCdrHzy/RxOjUw=",
    "pom": "sha256-UHcSTH8Uxplj6KEFLvscke0d0hX9xooSjjOmRJtbGck="
   },
-  "com/sun/activation#all/1.2.2": {
-   "pom": "sha256-GXPUmcwsEmSv8tbQUqHHFq5hPQGK4cL2EN1qTRwkV44="
+  "com/squareup/moshi#moshi-kotlin/1.15.2": {
+   "jar": "sha256-XDnNd+g7ERr5xUcIFzr5aon9OwnRUBmhHaNV6D6X11o=",
+   "module": "sha256-6ddoeYIDBJSDyuIM4wDO3/Ibu0NL7zjH+R7mqi8DTDE=",
+   "pom": "sha256-q2sPPkQKRQndlAu6HCZlj+tGqHaZxtZSZ+n/lsnRsDA="
+  },
+  "com/squareup/moshi#moshi/1.15.2": {
+   "jar": "sha256-dn91ksbGHraTVJom0zPBIfU4OCa9KHuJmGeqMm2uVeQ=",
+   "module": "sha256-2VLG3ZGntCbD8KUe3D986zSQrAH/GDAVJ63+x6eDfdk=",
+   "pom": "sha256-MXodP7cFQDG/6QzKibECSQH9m5/MqZFmws54U7X8e9k="
+  },
+  "com/squareup/okhttp3#okhttp-jvm/5.1.0": {
+   "jar": "sha256-pqrH8V08LDy9Kvfs9W+XQHFkpgSy24eVKZUOMc6mmbI=",
+   "module": "sha256-sulz7WEYTDMNpU5+YuW6STQLZkh1x8PiLfjvSWB8TXA=",
+   "pom": "sha256-aNCp1oSYz/jQM+gJUKihDamZiE6Y07RMiNDpsAUd4nA="
+  },
+  "com/squareup/okhttp3#okhttp/5.1.0": {
+   "module": "sha256-9Lg+E7Rr8Q9cccDL82M54X4ttXZwDaNElfulX063g24=",
+   "pom": "sha256-hwO2W8qKgsj6H3DHt4FTtAx5FrKQUS/PmA5/IaZQpzc="
+  },
+  "com/squareup/okio#okio-jvm/3.15.0": {
+   "jar": "sha256-SD3Dg7EEnSIIkjIqDWpDCEJfCbsFtIxD1Oqp/4KxzRY=",
+   "module": "sha256-mJRUqUrvvClwMoiPE1rNoUqf+0aWDn2EYDkl0mkkHuc=",
+   "pom": "sha256-B45C9oykYT/yWX+8VUHFzleM3MSIOdqJ2nynYFGL+3k="
+  },
+  "com/squareup/okio#okio/3.15.0": {
+   "module": "sha256-EWgmBmzrTTM2p05xcqM3UWF+w0S8UKNPmbDSSVmko50=",
+   "pom": "sha256-LXN4VBFATurDLwRzouB6sVFrmFCpKAzGGgi0eXkMzPg="
+  },
+  "com/squareup/okio#okio/3.7.0": {
+   "module": "sha256-88rgCfC2yEL7vFLOd1QsGdGdVu6ZpeVVZH8Lr8nVDPo=",
+   "pom": "sha256-H2KMRSg726uM4DwHps+3akeLjdrhgL2PNKusJz5Id24="
+  },
+  "com/squareup/retrofit2#converter-moshi/3.0.0": {
+   "jar": "sha256-ZGvu0DvXflHa0N9r0FwqOcvIVi2OG5uM+RJkgXgWEaY=",
+   "module": "sha256-6q95+rrp5+RoX5c4jCsBpT45OxD22f+XaCd3pbehA1o=",
+   "pom": "sha256-M1Z1NIxZWjxU06krIS02bpb5ZNHw2yy+DrO0J/dCdPQ="
+  },
+  "com/squareup/retrofit2#converter-scalars/3.0.0": {
+   "jar": "sha256-uXzwaSmoDUm8Yy5E8hnPCnGF/Ezuhh7JCtHQ5IIIQCM=",
+   "module": "sha256-gECNEiZVQbMCRDuw++YUb0BqglP+fDdudWulhAujnKQ=",
+   "pom": "sha256-B42x+Kgsb48K0vzzn7ia4bfUf1XQIlGEksToSN1QL8c="
+  },
+  "com/squareup/retrofit2#retrofit/3.0.0": {
+   "jar": "sha256-acai00UbbflUmpP6t0QJTr8HpLDOT0U9bI9XXvD+yaE=",
+   "module": "sha256-PeUoKbiYIVU06G7aJo2kSf/L+VsYcD2lKdmYgyd0hPc=",
+   "pom": "sha256-/BaPqJcZiIc331OurA9JgLP07z5hIeMww2YGHJlrBoA="
   },
   "com/sun/istack#istack-commons-runtime/4.1.2": {
    "jar": "sha256-f9Z5I2H03QD4xWr0ogzswAZt7qSo897Dg0ivI/wilu4=",
@@ -815,33 +577,38 @@
   "com/sun/istack#istack-commons/4.1.2": {
    "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
   },
-  "com/tngtech/archunit#archunit-junit5-api/1.5.0": {
-   "jar": "sha256-In9nAZ3COXcEmELFonRLVidcgD5m9EmzNOOKp/m/0AM=",
-   "pom": "sha256-4p4eOHDw3q44bgsp+S1OXkRTJ92YX4cyWgEfJWUPM5U="
+  "com/tngtech/archunit#archunit-junit5-api/1.5.1": {
+   "jar": "sha256-3JPfI+AROoKrkTpjE1/r6LVjo41+JqrhLDx0dYk+6yY=",
+   "pom": "sha256-19HbICi40hDbS9YGhS+KbEhiY+iTBO9bk3AjlDSmR8M="
+  },
+  "com/tngtech/archunit#archunit-junit5-engine-api/1.5.1": {
+   "jar": "sha256-2KTB5R/s9ZOrzxpSklpIUlyfoODZPZAY5YixIRNB/fM=",
+   "pom": "sha256-crD4Bm8hzPqcOiWfUD40KEkFiw2GGjxvdf43wUKWrwY="
   },
-  "com/tngtech/archunit#archunit-junit5-engine-api/1.5.0": {
-   "jar": "sha256-0hGqB8jRI8jFge40JYHt9crxEAQmjHq9JU84GpvNvF0=",
-   "pom": "sha256-yn7bmOVgP7iliHGq3B6TXa9Mjjf8E7FQ/WKe+FZ431I="
+  "com/tngtech/archunit#archunit-junit5-engine/1.5.1": {
+   "jar": "sha256-o6nbFC6jGnv9EkWAg53X/8g7KS9rCeMtICWsJL57wE0=",
+   "pom": "sha256-wLU9C/s6mVuB1I0PWS9TbX0O0vxsBiv/nvD8XxrC1l8="
   },
-  "com/tngtech/archunit#archunit-junit5-engine/1.5.0": {
-   "jar": "sha256-75fXSkS+n6OejZ7R0aQ8FM3CMyd3ZOjYHLtXdORhnQc=",
-   "pom": "sha256-mcqnLOJ2rpHO2dpPrw5dVigveW09Tc0TrrbkYVYx2jk="
+  "com/tngtech/archunit#archunit-junit5/1.5.1": {
+   "jar": "sha256-LMm/jPGc/0QAw4SCFuYmKg2FZfHDNxDYPZ4WgNNUxjc=",
+   "pom": "sha256-/PNt4LO4Hq6NsMN1/fFqTfah67vWfE8c1qNGSsomLSE="
   },
-  "com/tngtech/archunit#archunit-junit5/1.5.0": {
-   "jar": "sha256-ZI46gEPU3mlPgCrUVtUD9hCRwbAPlGD/cCaPnB2MaHY=",
-   "pom": "sha256-nTI3j6acTlaQTkCAiWwOk+oRxvhqihaWagl4Wn7WOh4="
+  "com/tngtech/archunit#archunit/1.5.1": {
+   "jar": "sha256-pNv8UckABa1qyZZ2cqfvtDqmkoKHpXI4so5g4KdcXG8=",
+   "pom": "sha256-nLZ81wS2yzvnb/p/4qAo87Z2+py0id5hqpHTJPOvaTM="
   },
-  "com/tngtech/archunit#archunit/1.5.0": {
-   "jar": "sha256-WrE5ZD+lCQrxgf+Nyeq0jLOMowbT4D5mrKzHWDGgj+k=",
-   "pom": "sha256-SENdJ8ApS4m7iC+P1pUjBZqf7GXrm7AVsELztpaxW4A="
+  "com/vanniktech#central-portal/0.37.0": {
+   "jar": "sha256-kwfvmBAa6J+8fOHaGUuOSmFD86UABRAaNMqvAzWTq80=",
+   "module": "sha256-P3kUIJpn7TZNapAUTmdLmaqE/EbMnvTClxHx8xJfmjM=",
+   "pom": "sha256-GUHRn2TZhNi0lask4dv0cnnRjg6MAFGnXObAyJ55fmE="
   },
-  "com/uber/nullaway#nullaway-bom/0.13.4": {
-   "module": "sha256-ddeLNWRK7kgHDoojh46hAZanYJwTsrEBXVwJWZwAsPY=",
-   "pom": "sha256-S9ibo4K1qUxlvs0tDPL2cUUgMKxJbRjtMM1EuGakM3g="
+  "com/vanniktech#gradle-maven-publish-plugin/0.37.0": {
+   "jar": "sha256-791n0gdCkJR0NgFPsI5z2St1PYjnRQgmUxgJGC2+w+g=",
+   "module": "sha256-I06UPxZEkvX58jEZC+ZrRaIgyQMxEuZBFUSAP0Wj1gg=",
+   "pom": "sha256-4f6Q6tPW4EYwJa7qWAJix4Z69ttwd98WUdJVJu1yloE="
   },
-  "com/univocity#univocity-parsers/2.9.1": {
-   "jar": "sha256-MWhRItXjkumGcu1gCalaTBYjyhGFVnvUTulFJ9RU5cM=",
-   "pom": "sha256-Uhd9Is0IslVxE1vkcRmL51f8yM++cbcEgdAaPcIW7ds="
+  "com/vanniktech/maven/publish#com.vanniktech.maven.publish.gradle.plugin/0.37.0": {
+   "pom": "sha256-ouTnHN/CnrFsIh8thmnQcIRYh+5uVePTVtukwqKAHA8="
   },
   "commons-beanutils#commons-beanutils/1.11.0": {
    "jar": "sha256-nkS6aOyaPyEob6Kou7ADtzXA9pEBu0MUS3n0+KqnRwk=",
@@ -855,6 +622,10 @@
    "jar": "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=",
    "pom": "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4="
   },
+  "commons-codec#commons-codec/1.22.1": {
+   "jar": "sha256-eKXXMvvXFeLRC9cVDS+AMLrlcmf4qsxciPZCy2wuXT8=",
+   "pom": "sha256-TPxaogES0THGlJ+Aux6K3OOf/qmlqTW0yaN7fJqrHJE="
+  },
   "commons-collections#commons-collections/3.2.2": {
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
    "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
@@ -863,109 +634,92 @@
    "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
    "pom": "sha256-yRq1qlcNhvb9B8wVjsa8LFAIBAKXLukXn+JBAHOfuyA="
   },
-  "dev/failsafe#failsafe-parent/3.3.2": {
-   "pom": "sha256-52onlGrLqFePJthfAjPMDzlGiw58KYXcbXxs4BBVLYQ="
-  },
-  "dev/failsafe#failsafe/3.3.2": {
-   "jar": "sha256-LF3Ieabax+o6eynXleJ71JuOeQiwXC8+VgU8GdeYUPU=",
-   "pom": "sha256-elPaR8MAdPlyXIyfzWg8a/gTZ9QnO9+653PzPDR8aCs="
+  "dev/equo/ide#solstice/1.8.2": {
+   "jar": "sha256-nslXwJZgBSDcmfN6EEp/TJkNQMLdN17pYOt8bNUMEvM=",
+   "module": "sha256-SrIVTJ83agthp6/i0djQJ+pvOQ08hyzkcKbZgqR+Wv4=",
+   "pom": "sha256-70jsrBwclJAdj/ML8J16CClTQCNnLdXiVyek6Vh+oFM="
   },
   "info/picocli#picocli/4.7.7": {
    "jar": "sha256-+G4w//0Q0rE7jKqNSyN6fuYfL/zPWxlB3nGLdl0jW/g=",
    "pom": "sha256-GxjTYxNN9mYx0rn3R1Bo1zQiW6OJzfkIKhvYvakNV9M="
   },
-  "io/github/classgraph#classgraph/4.8.186": {
-   "jar": "sha256-/eKGLk79J53+F/jismMp/sM2mZsLUHsN5cY3vKRRqSM=",
-   "pom": "sha256-knxB5BRoMY2mPdedPl+ZAg/ngK31G5yKSwDg3vlcSdI="
-  },
   "io/github/classgraph#classgraph/4.8.192": {
    "jar": "sha256-jT6dOGTlFDioozOR3EafBtLYeCeO/HhLeKxdTA1c/Ic=",
    "pom": "sha256-wOqOkikCo/a/anm8xHr4Zz421Bxbrvx+bmpDGR7ZJos="
   },
-  "io/grpc#grpc-alts/1.82.4": {
-   "jar": "sha256-XDaKFQnw5xw9Rnkuo2ZrS73U1fSYASy9BX0zwTkIEVc=",
-   "pom": "sha256-uU63bp8SBXHtSCeNV1TnDjc4ydBWHG0DE7I45mQX1Mg="
+  "io/grpc#grpc-alts/1.83.0": {
+   "jar": "sha256-Qj0pMrbb31Ais+2r1nhONhNSghlsM30E7Lb9B4puMY4=",
+   "pom": "sha256-nt2TfwVNDYpGpdaUDE5uH3pFzehBgK0oHn1ZRCcDCak="
   },
-  "io/grpc#grpc-api/1.82.4": {
-   "jar": "sha256-Z6EhH2azvbYTL8kcVhuYoPMmdZvyL9+KzDBFJbFUk0o=",
-   "pom": "sha256-O3L7LGhMZPNtFFyqRZyk2l/Xxhr4aFYKQwmm++25zC8="
+  "io/grpc#grpc-api/1.83.0": {
+   "jar": "sha256-xsTffeZBom8CmTwXaicVhYTD1GKOQLVKx9dQ5+ahvOs=",
+   "pom": "sha256-8uKJPNpZ7rNFl/8XhPbSX7Hn8lLPFt6hO9oC5d712qc="
   },
-  "io/grpc#grpc-auth/1.82.4": {
-   "jar": "sha256-cbIqccPm3ydKp8VD3B0lPbMpS1wof6khb0n7K8gNg88=",
-   "pom": "sha256-RV7mVXBXwtz9H5YWeYfF4CQUCMs59rWdNpKyk47frME="
+  "io/grpc#grpc-auth/1.83.0": {
+   "jar": "sha256-ERGm9wuiOMgGSdvCW89rv3J5gZgCCoF5dfBZ+qAHLiw=",
+   "pom": "sha256-UU+POqEoecq6rV0etSPev6H70pCDoWZW4e03tYKHhK4="
   },
   "io/grpc#grpc-bom/1.63.0": {
    "pom": "sha256-nqMKp9l0wA3Qo962cZSovF5pOkDvitBB+hR40Ts+vv0="
   },
-  "io/grpc#grpc-bom/1.82.4": {
-   "pom": "sha256-FMGYKrgBEmxJiORNpNvCa/UH5ffaSFPb7T/RcbZ6dlI="
-  },
-  "io/grpc#grpc-context/1.82.4": {
-   "jar": "sha256-xZxKQWaOGDO+1pyssNve9utps5mG+n3mQ4Jfr/WNEeo=",
-   "pom": "sha256-YfC20Pyp4zzFjjMy/gi4ffSobnVbphqTdGJxmiuybAQ="
-  },
-  "io/grpc#grpc-core/1.82.4": {
-   "jar": "sha256-X2K7ZRYX6NdCcGeX8d3rGiBYjnzHF8Rt33YNBAJzmro=",
-   "pom": "sha256-uEpkSi4s8cq2SdO4S5JqeeJqA9DHoDbnJSVA2g8PFCc="
-  },
-  "io/grpc#grpc-googleapis/1.82.4": {
-   "jar": "sha256-TAVqbw6nucGtrQ0baEY+izhN2oj5xrITxtndtyF5tL0=",
-   "pom": "sha256-a90SEfM8pNS6n8I2JfPg3n41Ji7LeVobkHBoWgWHS9g="
+  "io/grpc#grpc-bom/1.83.0": {
+   "pom": "sha256-+nfPKavhJO8M6InIonGcz0vnCSU8uQMbMLJhO19PXbk="
   },
-  "io/grpc#grpc-inprocess/1.82.4": {
-   "jar": "sha256-gRlQat+Lx/DZtvOgWLYDLAAvm+dsV/HwLwdD+EUPhoU=",
-   "pom": "sha256-0oKKH/bIceXpyJeBkLi7uix9U+RAsSnlQvCYDcYp9Kw="
+  "io/grpc#grpc-context/1.83.0": {
+   "jar": "sha256-x4GzF+uihn0UIhzmNwKZfM+l+K5lpyqRF0Wgn7HDJZY=",
+   "pom": "sha256-uCDJzHrPo8q8VjJJllzRIAacTUVkP3PjuniJnyWP+DA="
   },
-  "io/grpc#grpc-netty-shaded/1.82.4": {
-   "jar": "sha256-0buKUaevChCueU04MNmfIB6nppTfhhK9AQQl20J+9qQ=",
-   "pom": "sha256-lupxNMZGgHGVq+Ol1+5VYzvbk+0HSfn4ZX01UTpBwKs="
+  "io/grpc#grpc-core/1.83.0": {
+   "jar": "sha256-1p/uOHS6GvnLVdwGvWeFZ7PZDf8rotD9ZfUiQIUkb1k=",
+   "pom": "sha256-dJZX/OacvfRnsih5/Eao2G5QYps9xuK7E/Xxy0/iW5k="
   },
-  "io/grpc#grpc-protobuf-lite/1.82.4": {
-   "jar": "sha256-dmI5zsHyieQD8XsYOrXzG46EyQR1paG5zFzIYAMYmPE=",
-   "pom": "sha256-PnKxdIRe3LipFpbDCm6jppLxl9dh1maENIdB1iyM7oI="
+  "io/grpc#grpc-googleapis/1.83.0": {
+   "jar": "sha256-uwjB5FbPmCmkJFFAXza+DJencklHC8ys8GKDEygRVW0=",
+   "pom": "sha256-y7nFVGbupMl6RbZI4usFC6x7eLUqtfQfsWnWr8nEdx8="
   },
-  "io/grpc#grpc-protobuf/1.82.4": {
-   "jar": "sha256-3iMV0/zYQuw/b3BIpHbi/xLcEA+aCOFqKZAMPHM8Q8I=",
-   "pom": "sha256-16iQ0a0f6w9tRZzErDERBBBB7OEmRbcTbDhgrzywjeE="
+  "io/grpc#grpc-inprocess/1.83.0": {
+   "jar": "sha256-K+f9igefbgS647jOSuh00YRvDqJTsAH84Un35RMPGYU=",
+   "pom": "sha256-Xar3aXo/XXYspWj5MMyru0Nx5mopt4uevVk9zejjRrE="
   },
-  "io/grpc#grpc-stub/1.82.4": {
-   "jar": "sha256-7YJXYrGqQnNzrh/cqIIE1HVOVgHe7QE/Gcz+w2vdTJo=",
-   "pom": "sha256-Furb1323i4qWMshjBb+dqjIWpyoTauid0tgVe2W1QMA="
+  "io/grpc#grpc-netty-shaded/1.83.0": {
+   "jar": "sha256-yEY196s41+/Ffb1SdDSfd29ayI1p4uwkBbINQg93rmw=",
+   "pom": "sha256-eujbLdMSvPdyT5LdjKgblEVOpQ/7cOqCuBm+2SU1Uwo="
   },
-  "io/grpc#grpc-util/1.82.4": {
-   "jar": "sha256-fnyjpwMNNP3UX/01bInfDdSzUZK3kUTA5GBEbEjyKQc=",
-   "pom": "sha256-nSZGh948JfdLkTTHzYvdlLwf7WuV0qggeGmjeWKnG7Q="
+  "io/grpc#grpc-protobuf-lite/1.83.0": {
+   "jar": "sha256-r1iLyARpY7bVZ3CngEMDpoFbDmzx77P0ovT5USCeejs=",
+   "pom": "sha256-rnfbUYjyWhWYBDwBGt1MZcU0vd5KM0ynojkAqQOsgrY="
   },
-  "io/micrometer#micrometer-bom/1.16.5": {
-   "pom": "sha256-PmDAwxRRYkpywnRzAZIrk4dCr5WCa9P2W/MySYjQJjw="
+  "io/grpc#grpc-protobuf/1.83.0": {
+   "jar": "sha256-pHHO4moQxG6c4YaFS/x8MA2wuK7041paL/MNk/rzT2c=",
+   "pom": "sha256-/+Owa8rLUlnQziRR/t53CfZBlrn4uX5mCwl0jhhk3Vw="
   },
-  "io/micrometer#micrometer-core/1.9.17": {
-   "jar": "sha256-w1DP3HbAg1bxKmDoQPLb6u6nVAcS1YtUvs1sMCqGFHo=",
-   "pom": "sha256-A5aSALpYr0jxc6v17OILwK8Ic1BF+/4zAl9P2aiGqxY="
+  "io/grpc#grpc-stub/1.83.0": {
+   "jar": "sha256-tRsR9M9I5BOmdss5NFsanbiJQ/xk2wgb+OcR4W4laAs=",
+   "pom": "sha256-Z8UbfIZRZGTiUvvI+hgOEPcNf7IvqZNvdwumiGO3tMA="
   },
-  "io/moderne#jsonrpc/1.0.10": {
-   "jar": "sha256-fNip7vWiIlR3vWbQB5JqXOK+G0XIbWfndGbOODftWJg=",
-   "pom": "sha256-6EgR3d55Suda/xXr6Ki0iLdEmCfmdoxvJL1ppKituXM="
+  "io/grpc#grpc-util/1.83.0": {
+   "jar": "sha256-pp4VRQR7NQYnsxTddOmJtwNeDbjmf7fFGbV9ZkcRqS0=",
+   "pom": "sha256-lQidPutjs4ioekjXlSP2d7twgpPi1c9tHTg2wp/T3Qg="
   },
   "io/netty#netty-bom/4.1.110.Final": {
    "pom": "sha256-pJvhpK0fi/FwwdwWKLEYG1Hm2c8qJWRapyKZQJW7m/8="
   },
-  "io/netty#netty-bom/4.2.16.Final": {
-   "pom": "sha256-WdUPXJUeZFXEdP5SYbfYSyxUa5wfxzl2+yzWbbWEkzg="
+  "io/netty#netty-bom/4.2.17.Final": {
+   "pom": "sha256-CVGqNb3L9tvIevdaZ+mvQ8AWh+1XH3fC6RlUF8Ov6Wk="
   },
   "io/netty#netty-buffer/4.1.110.Final": {
    "jar": "sha256-RtdOeRJarMBVwx8YFS/cXUpWmqjWAJEgPQuqgzlzrDw=",
    "pom": "sha256-cQrBnMAc2A32vpo/qtPCIrShoy9LVRN74HtgmdXaNWI="
   },
-  "io/netty#netty-common/4.1.118.Final": {
-   "jar": "sha256-ZczpAezw+dZZHMd1B3JhSrQBqEQV3JrsnaTQRvD5p3w=",
-   "pom": "sha256-NCkEFeP3lhsZb3Y3yCphfRA4ESKRsxy7xHIA0doyboI="
+  "io/netty#netty-common/4.2.18.Final": {
+   "jar": "sha256-XZfK5WaWhYcjOWmO/hP3T+PNstzNs2ljsjUr2VrPcHA=",
+   "pom": "sha256-2HGU+APhvchLuNWpgqKLV7mdodbnHswXL1LkzQDkaRQ="
   },
   "io/netty#netty-parent/4.1.110.Final": {
    "pom": "sha256-aFra83Nmb8FUJ8gQ+K/zpP4ZSpfH7XS2nQfFSPDULxw="
   },
-  "io/netty#netty-parent/4.1.118.Final": {
-   "pom": "sha256-2Wba6618ch37+P7NlPB7Em9vyy0fhbnIeZn9mZ68aMg="
+  "io/netty#netty-parent/4.2.18.Final": {
+   "pom": "sha256-6rqKAefae5E+rLkVj5UprByCj5LO68W8El3akT2TaFU="
   },
   "io/opencensus#opencensus-api/0.31.1": {
    "jar": "sha256-8UdNR/S2sAFVitJ7lS417aXMcUZ4iHf8UpOMbroks4I=",
@@ -999,14 +753,6 @@
    "module": "sha256-n2xOamK43v0UFzrNt9spPQhjU7Ikkj7vYpP1gWGJPMo=",
    "pom": "sha256-IsF1wsGCNmdjDITnMiV2f1lwSS2ObL/7gaZXXbpHLSY="
   },
-  "io/projectreactor#reactor-bom/2025.0.5": {
-   "module": "sha256-cDXYCyd4P8iFB6PNi52z5dVwHdy5Gyne2oPemSe5vXY=",
-   "pom": "sha256-c6XvkM/Nrys9ke0mX+my222OHRaa8jqnxe6Yy6pdpns="
-  },
-  "io/quarkus/gizmo#gizmo/1.0.11.Final": {
-   "jar": "sha256-pUv7ttzOkpgTRZWzzR35YbxzJGiCXybuUpbytfiMC5k=",
-   "pom": "sha256-/9w5IIbOwtuB0m4uvTYDRxHokpwoQ1uUdpGWCFNrOP0="
-  },
   "io/swagger/core/v3#swagger-annotations-jakarta/2.2.55": {
    "jar": "sha256-1GRSGqwOmuLP6tnS9W6ejBEO9LFa2cBGQIoIekxYlSs=",
    "pom": "sha256-7Ibay7Se+ltg7cRzcmxSAlLkfTLTiJF9wTH+9Fk3SUw="
@@ -1030,10 +776,6 @@
   "io/swagger/core/v3#swagger-project-jakarta/2.2.55": {
    "pom": "sha256-6zNzJitnZsrHxghB8+f8lB4OQN4YcmlXBzy2z842MZo="
   },
-  "jakarta/activation#jakarta.activation-api/1.2.2": {
-   "jar": "sha256-oYepORA671hJp6+EvX4nvi0SDEEK8pFDc3X/4GH08J0=",
-   "pom": "sha256-XlD+k4BoRx9QSn78QHGCNCW1IOq8b4DHLZNevVRoMJE="
-  },
   "jakarta/activation#jakarta.activation-api/2.1.4": {
    "jar": "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=",
    "pom": "sha256-dXeXDcCfETGkpCdp4Xce0GLwjSL0DaMEH/PhbVsv3qg="
@@ -1125,10 +867,6 @@
    "jar": "sha256-4EulGVvNVV3JVlD3zGFNFR5LzVLSmhC4qiGX86uJq5s=",
    "pom": "sha256-RqSiUcpAbnjkhT16K66DKChEpJkoUUOe6aHyNxbwa5c="
   },
-  "javax/xml/bind#jaxb-api/2.2.12": {
-   "jar": "sha256-aKYh7BhIX5UdCax29D5X7uOU2+QsuPKkxZyTKW+p3MY=",
-   "pom": "sha256-Gs08hdTP48Sa4eKsKXdCujnaW7swo60OQXbqbGNI/O8="
-  },
   "net/bytebuddy#byte-buddy-agent/1.17.7": {
    "jar": "sha256-qbqIfcolKtYbfVFTKU805vO99LJzawQ3PRNhWmlfwP8=",
    "pom": "sha256-gU7kLWsBF/S40etrHWLBbbTAtZfYOzrY2qV4HrFF19w="
@@ -1143,17 +881,6 @@
   "net/java#jvnet-parent/3": {
    "pom": "sha256-MPV4nvo53b+WCVqto/wSYMRWH68vcUaGcXyy3FBJR1o="
   },
-  "net/java#jvnet-parent/4": {
-   "pom": "sha256-RxOVc1VJSVKXyP+Tm5oy4IuRMCAg/3c1htJ+SXq7j7s="
-  },
-  "net/java/dev/jna#jna-platform/5.19.1": {
-   "jar": "sha256-Ozhk9bRJ6cPCSxaGFSS2IrCGVj9E4M2DhMjvxaYFL4I=",
-   "pom": "sha256-PpYD9vDnpJyIN40qgryvU+M61n28kKjVon4JqXNvzlA="
-  },
-  "net/java/dev/jna#jna/5.19.1": {
-   "jar": "sha256-T7FB3Y72sFhf/O6kvElgL7xjEvqXfixIh5TqPmqv7K4=",
-   "pom": "sha256-kRt1SgO2avD+0rvf3DqGgHNg3QNq07SB71FixoXkVr8="
-  },
   "net/sf/saxon#Saxon-HE/12.9": {
    "jar": "sha256-jzqSFqU3NnEyKT6su6nfBi6s6PixahhK9Z4uSDnUzUE=",
    "pom": "sha256-+IDp0dQAyZwYkvWWTl/JIN0d7wViI1m5sFjzK1tCaXU="
@@ -1195,6 +922,12 @@
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
+  "org/apache#apache/38": {
+   "pom": "sha256-mwpfKN37S3UAo3AivugkXv3QRPuaPXn7gnVQkj7MxLU="
+  },
+  "org/apache#apache/39": {
+   "pom": "sha256-cXUu1MJDWh2Dhf4KTTMPOdBO/sifDRul0VmNOfc5ekQ="
+  },
   "org/apache#apache/6": {
    "pom": "sha256-Eu21CW4T9Aw2LQvUCQJYn6lYZQUSP6Jnmc5QsRb6W7M="
   },
@@ -1238,6 +971,9 @@
    "jar": "sha256-2sgH9lsHaY/zmxsHv+89h64/1G2Ru/iivAKyqDFhb2g=",
    "pom": "sha256-7I4J91QRaFIFvQ2deHLMNiLmfHbfRKCiJ7J4vqBEWNU="
   },
+  "org/apache/commons#commons-parent/103": {
+   "pom": "sha256-B0B4FfPBRBoHjhbl3eLer2UqPb378uujtWPVYSEHlL8="
+  },
   "org/apache/commons#commons-parent/34": {
    "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
   },
@@ -1262,17 +998,16 @@
   "org/apache/commons#commons-parent/92": {
    "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
-  "org/apache/commons#commons-parent/93": {
-   "pom": "sha256-qItfYWWmWb+DVEGDe8xcU+mf3nm5LPu4aYjOKVTNUmc="
-  },
-  "org/apache/commons#commons-text/1.15.0": {
-   "jar": "sha256-WNLaMPBYUSoef5FOOSQd7KTf9cJ6CFtO0vqp5yCAZ/Y=",
-   "pom": "sha256-XlFoaHvO2uoqqFVrizL1r6CO/Lwx0RuUfIZ2mHvJ0jk="
-  },
   "org/apache/commons#commons-text/1.3": {
    "jar": "sha256-gYWzpTEQktg+0fGEwtCTsxBdcmu9doZ8MrNRFUK7mag=",
    "pom": "sha256-3usrqXAeSV3DHTJjPrhrlLJLCpbg3Gf7h+cGLxUwJ6o="
   },
+  "org/apache/directory/api#api-parent/2.1.8": {
+   "pom": "sha256-vn3PG2mqTAWD0i/KTI8S50KZH3JOBJ7+jqIzizmHnfw="
+  },
+  "org/apache/directory/project#project/51": {
+   "pom": "sha256-5XxxI8G+vC3kKVaPvJ3wAZzys7clMeP3Iq3GwuVBJyA="
+  },
   "org/apache/geronimo/genesis#genesis-default-flava/2.0": {
    "pom": "sha256-CObhRvTiRSZt/53YALEodd0jZ9P2ejSrZgoSbIESFfg="
   },
@@ -1286,15 +1021,6 @@
    "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
    "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
   },
-  "org/apache/groovy#groovy-bom/4.0.32": {
-   "module": "sha256-08QLLNkYwSdv4jQJTUUSMXJhpfC/yA9nnkPHYaAE4B4=",
-   "pom": "sha256-5jGcOGI/f/qMCyMa/hS9N4Zhjs2x3HwQ+QD11xBvhf4="
-  },
-  "org/apache/groovy#groovy/4.0.32": {
-   "jar": "sha256-13gVyPMdUDvFASnyiJLmC2TjObSQ97q/nfcISM5GVpg=",
-   "module": "sha256-waauIHZFLdtgFoCN9z2+0+XJ2yGLrfHdBCE3Yr+dS+Y=",
-   "pom": "sha256-v5fnTHO8PVNbwFntPh6yUFPXXVmPYrThC2+uzIffLLM="
-  },
   "org/apache/httpcomponents#httpclient/4.5.13": {
    "jar": "sha256-b+kCalZsalABYIzz/DIZZkH2weXhmG0QN8zb1fMe90M=",
    "pom": "sha256-eOua2nSSn81j0HrcT0kjaEGkXMKdX4F79FgB9RP9fmw="
@@ -1385,18 +1111,14 @@
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/assertj#assertj-bom/3.27.7": {
-   "pom": "sha256-HAn2wEyQXh5c2yLV36XxGkluGeiB3ghQtSPtU6BRn1s="
+  "org/bouncycastle#bc-jdk18on-bom/1.84": {
+   "module": "sha256-iKuIhKXnQS6Y8JHBRu7BRNeej4yVjzgLwtTNDwrUaGk=",
+   "pom": "sha256-8O7pMr+yRrDfvrwIkmE2TGA9ut6tGPxV/WNCwXxW80w="
   },
   "org/checkerframework#checker-compat-qual/2.5.6": {
    "jar": "sha256-EdE0skXpysxHRRTS1mtbhhj4A5oUZc3FW7wLNOAAi3o=",
    "pom": "sha256-FxNsR1rgzd9LMvf66tVIbCzEWgZI69MH6uDbNUuWCLE="
   },
-  "org/checkerframework#checker-qual/3.19.0": {
-   "jar": "sha256-qCfEkYPzpjInfSegpGc2hss0FQdEe51XAmEJS9dIqmg=",
-   "module": "sha256-U+GJnd48UTyh79N2q/+sDmkH6OhKvV+WYkJjTJXk0Vc=",
-   "pom": "sha256-KbqcXOGpS3AL2CPE7WEvWCe1kPGaSXdf1+uPmX+Ko3E="
-  },
   "org/checkerframework#checker-qual/3.49.0": {
    "jar": "sha256-i52aNuqvfA/CZQPIPNl9jJwPnikTzCpukqwmxzXU3L4=",
    "module": "sha256-YA0Z+9XjfemEh8OYBF4UCmUc9brRx5xcl88MyYRMQuQ=",
@@ -1434,10 +1156,6 @@
   "org/codehaus/plexus#plexus/5.1": {
    "pom": "sha256-o0PkT/V5au0OpgvhFFTJNc4gqxxfFkrMjaV0SC3Lx+k="
   },
-  "org/codehaus/woodstox#stax2-api/4.2.2": {
-   "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
-   "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
-  },
   "org/conscrypt#conscrypt-openjdk-uber/2.6.2": {
    "jar": "sha256-+Kj1Agxmq8U6PTPLyFXvj8Bhh/plL7PA7abJTkM1suk=",
    "pom": "sha256-Y69dAmuNfoP4gbcU1U7wDZ0ONDIufFmSk0AEIZn9s1Q="
@@ -1468,133 +1186,140 @@
   "org/eclipse/ee4j#project/2.0.4": {
    "pom": "sha256-XO/uYuq5SfLTEapN1boARkYmDF3j39fIsx4mIg01dPk="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.1.12": {
-   "jar": "sha256-JKOPijOQP/yTeaIpgrtm8NCyfRqTLr5+7TI/kTU6RRM=",
-   "pom": "sha256-Qe7WSyDIVvsVEbT+BqwmpZ9jbUFICFvQGODke8Awu+0="
+  "org/eclipse/jetty#jetty-alpn-client/12.1.13": {
+   "jar": "sha256-JqqbNg76iMUJFfb2KRbVUn8k2891mVA4o7DZVTVT5Ac=",
+   "pom": "sha256-YNeC+CJjJEJKKE8oVYxPG0o/vuTyCXTjOXvS+UgXOhg="
   },
-  "org/eclipse/jetty#jetty-alpn/12.1.12": {
-   "pom": "sha256-HIISqV27gIsjVxHbQXcPZLLgEILdAbdFdEgwRurKiic="
+  "org/eclipse/jetty#jetty-alpn/12.1.13": {
+   "pom": "sha256-g5VvXwY15Bw/zgYXoTZqJy1tSTBEemZEiGOLe78ylZ4="
   },
-  "org/eclipse/jetty#jetty-annotations/12.1.12": {
-   "jar": "sha256-zlHSMUNc3XdDNqvLRKeBcZX9Ekh+0hMyfo1D2xcq9Gc=",
-   "pom": "sha256-z6A/JTLFp76SYUmsTOeKW1jTLouU+ItE2jF5Hs72nNw="
+  "org/eclipse/jetty#jetty-annotations/12.1.13": {
+   "jar": "sha256-OGUk16UhHORU5QQ6mvxVwfbyPezXQ6DZdk7j5W6Gobk=",
+   "pom": "sha256-UOb4MwL4EPDKHk646siQ1yWhHQg3cRBSPCLA5pbLlvg="
   },
-  "org/eclipse/jetty#jetty-client/12.1.12": {
-   "jar": "sha256-04iOE6iT+q/agIY8Tvjqb5/D1KWUNZl6YAQHwtiys9Y=",
-   "pom": "sha256-OI/CrUGWsEcGbwmYYNhRajpdd7aV7ibcGjL2qleDcl0="
+  "org/eclipse/jetty#jetty-client/12.1.13": {
+   "jar": "sha256-oIIWzBOI5FTV3apWa9PzxbesawF3c/NrN830YoGfhBU=",
+   "pom": "sha256-BBWw+plwTDs3sOcip23ykUuIwCpWsaY2y1NWYYYTj4Q="
   },
-  "org/eclipse/jetty#jetty-core/12.1.12": {
-   "pom": "sha256-nqpkHNv0IG7bApKpwZPuVtUv7Vuq1fdJjli6NmToRGo="
+  "org/eclipse/jetty#jetty-core/12.1.13": {
+   "pom": "sha256-VYk7PkRngmgkXybodnxH0YHkC5yE3qyfC52ngKG6mc8="
   },
-  "org/eclipse/jetty#jetty-http/12.1.12": {
-   "jar": "sha256-VHbhbvfiiIPbo2ae4GSRAh5Kmuupp2+QGj9cK7UlKj4=",
-   "pom": "sha256-bgPuJmgZ6Yxx0jKDjCk93oOQXoK8RbIHIIK8mb4kxdI="
+  "org/eclipse/jetty#jetty-http/12.1.13": {
+   "jar": "sha256-O7hL/dCZJFOYao90Itv1XPd5oKeA/4poBBu2EZ+5l/0=",
+   "pom": "sha256-VUOHJHJyz70q+TN5UcbtSyc8sn2W9lmtNDsakmZViJA="
   },
-  "org/eclipse/jetty#jetty-io/12.1.12": {
-   "jar": "sha256-qAmmpTStzPqgi8qUqlQyjjrIWJc8zdvadw9+ng9Qmfw=",
-   "pom": "sha256-SMaPqYI3xlbbZmpMPG71jmK4KSInPwXndlX4ANPvofU="
+  "org/eclipse/jetty#jetty-io/12.1.13": {
+   "jar": "sha256-lGM4pdtOkGugaY3NrjUDlHNgYs+RW18W6/eHvO5//64=",
+   "pom": "sha256-/VibO1hl/05B42nNt09disWB6d1tsG7PjvGOaBZ1buo="
   },
-  "org/eclipse/jetty#jetty-jndi/12.1.12": {
-   "jar": "sha256-pwE2j5gQQzEDg28PLAwPaiykn5UdJdFV5OUHghy1S0M=",
-   "pom": "sha256-y/5jacyoyARpwWeAMYiX02ozp0t9R7Zj/FppqX9LZ3Y="
+  "org/eclipse/jetty#jetty-jndi/12.1.13": {
+   "jar": "sha256-PNOI8Yz32jVR8WSypEUGIpzT8E4OfpN59L7xePHzADw=",
+   "pom": "sha256-KalxrcdQ4HQnQmyBUyIRGvtQLV/jcjEwzcNrQfipoDk="
   },
-  "org/eclipse/jetty#jetty-plus/12.1.12": {
-   "jar": "sha256-Dimoer9bZR935cPnxybw7O8wqbxXpeCqWqP3hM/Ap70=",
-   "pom": "sha256-FQwGJmvdQr7czrqM1JMDVQSbq34m6UuPM1707KcNSqU="
+  "org/eclipse/jetty#jetty-plus/12.1.13": {
+   "jar": "sha256-K445m6gRlRxErKUG3hw133cAIQZztULfwFm3o5N4XL8=",
+   "pom": "sha256-UQV39m7PXemkkRGIrdnxC2EzbBXfgcjoMomum6+SuVI="
   },
-  "org/eclipse/jetty#jetty-project/12.1.12": {
-   "pom": "sha256-VH0wCHuiHkP+WYaP1SotJ5Z6J5wYfkQAnY77UuYH0II="
+  "org/eclipse/jetty#jetty-project/12.1.13": {
+   "pom": "sha256-8gnAgRn8EiWExPweN4dfvtv2hFVjljNJ3SoA69JUpoQ="
   },
-  "org/eclipse/jetty#jetty-security/12.1.12": {
-   "jar": "sha256-/MAgbBrGa2Mu8ppZzPdsPzc3pi71RpSx0RHusubv6AQ=",
-   "pom": "sha256-U4FyvhR2cddMhkGrBGmOiu6g1VeyUjRlzX/QEGYtc+4="
+  "org/eclipse/jetty#jetty-security/12.1.13": {
+   "jar": "sha256-ZLFSFBWAl69A2zRaMbtxz+DUpsfBnLWc1MCpckWZnug=",
+   "pom": "sha256-sjUtW626agyz48NGoZ77GQiRvL0OKFmYOIyBNZIOqrE="
   },
-  "org/eclipse/jetty#jetty-server/12.1.12": {
-   "jar": "sha256-m6BLuNARREoQhzpRscuCl8BPcNtVyKjZ78w6m5eJZ4c=",
-   "pom": "sha256-Tu5M9deg/cJE25qcciRNg/R0EnPnl/8qm1bVPIhBU/A="
+  "org/eclipse/jetty#jetty-server/12.1.13": {
+   "jar": "sha256-l4Jl8axjfFBLU39dVuB9SkfnxLsHUtndZrefW+dUq/o=",
+   "pom": "sha256-0/zt3BS6U1LkbT97VsFUCkx+MmdiLU55SeWxPd0Xnas="
   },
-  "org/eclipse/jetty#jetty-session/12.1.12": {
-   "jar": "sha256-c66kzdkfICfaGgnNWVO2YWJQF5cdU9jh/zQvhUd1KwY=",
-   "pom": "sha256-vePNbJU36R+gzMfRnX8GrgMVtTrMe1cITr69CBNHon4="
+  "org/eclipse/jetty#jetty-session/12.1.13": {
+   "jar": "sha256-MOvV1jiV+XqtDWJqVntAVS1MK9mXit7cRueiO0ZS9ZU=",
+   "pom": "sha256-EA2M/GLkuzHvRRRXFbIm1t7XVz5uX/Gr3yiWsRPy1QA="
   },
-  "org/eclipse/jetty#jetty-util/12.1.12": {
-   "jar": "sha256-9vv6Yc/MoDL/gq2P87ZqFDdAR/FUhlIdvImmwN8ZzPI=",
-   "pom": "sha256-eCrCEhiwTfZ9iul15efruAnU5xqaOmns/3WTLSUJ2Dc="
+  "org/eclipse/jetty#jetty-util/12.1.13": {
+   "jar": "sha256-PkCOYP5xozeXkAT8Tke/08CKkxzzO0a2pdxNvdCIwv0=",
+   "pom": "sha256-N3uVvzwXLvbqpt8JAoccEKbCRcslNDOWkv3z13ihcLY="
   },
-  "org/eclipse/jetty#jetty-xml/12.1.12": {
-   "jar": "sha256-HHtjIOOtTMyoYez9E0fxCsYTDKLC63iKa13/OrDA9TI=",
-   "pom": "sha256-IGfK57Pw456rrKHIq9dICi/oRl8QKeTWoj4HNIFtfgE="
+  "org/eclipse/jetty#jetty-xml/12.1.13": {
+   "jar": "sha256-zPMN3eAya5aRgYo/eXofxEOgYzvxsEmJ7SOHt1dPHgE=",
+   "pom": "sha256-JJnDkCklL6lIQLzeDpWuc5ggtKMJetDIuVghsnHPRHg="
   },
-  "org/eclipse/jetty/compression#jetty-compression-common/12.1.12": {
-   "jar": "sha256-pWMHey12ACL8DeJB/sKevVsx7WKQYCNcOVsDifMEoUg=",
-   "pom": "sha256-nU7oYjRE57ET4TjLKpLIQZA7ooOUTnnydFaROgYFRIU="
+  "org/eclipse/jetty/compression#jetty-compression-common/12.1.13": {
+   "jar": "sha256-kb97c1YZhw/Taa7Z15Ny7Y5s26LktMRBMaKnj6FdRzc=",
+   "pom": "sha256-Sq5gPU5bUMcfnTWbb7NcQDL4JkboLbCQVeEpx4Xs7rY="
   },
-  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.12": {
-   "jar": "sha256-cTFev+0TGHVU2qp/3EGxQ/fT7r3ryLIwtBqWvLG8fQQ=",
-   "pom": "sha256-VawqTx4E0oKc4ariyPP6HIPy5q9RFV9M0rTWi6B9Buk="
+  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.13": {
+   "jar": "sha256-mHr8o3BqgllVM6tJtgKB932rpoikbyp7KslJjJSEvn0=",
+   "pom": "sha256-8fU30CQqMxoqLEZai5LIKxdoQ6NqzAfEzWB2AmH/Y7g="
   },
-  "org/eclipse/jetty/compression#jetty-compression/12.1.12": {
-   "pom": "sha256-PZkVaBblaU5Ww75Jyya/+Iq74w6oF+PFpcSkEI/M6K8="
+  "org/eclipse/jetty/compression#jetty-compression/12.1.13": {
+   "pom": "sha256-iPAc25dt2KP6ftl/HeGiISACh7TNBBvMaDw28X++WYc="
   },
-  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.12": {
-   "jar": "sha256-9w2bMP39lw6LvEYrnWtMuF+FBCjYZAUp/MHxkSspQbQ=",
-   "pom": "sha256-ol66wGz0s6h3jkR1/OJdv9U0l6Db6HxcmDtzrNnE2uQ="
+  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.13": {
+   "jar": "sha256-FcgsDs0b4I73dqBr8Tj1NRwlVNhP0CvXKqHQ3IjBCg4=",
+   "pom": "sha256-sWDp7rCl0KIq9CvQc8+/VZaPtrtZ6WliSCjvN2+ykDs="
   },
-  "org/eclipse/jetty/ee#jetty-ee/12.1.12": {
-   "pom": "sha256-7Nv00IM6KAAxPecyPerBeD+8d98Dnd6fRqrrUWDoZVY="
+  "org/eclipse/jetty/ee#jetty-ee/12.1.13": {
+   "pom": "sha256-gh4rt+ArjoPSVmoEj+4iJt05i6Azkl2wFoAVp8l1CdI="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.1.12": {
-   "jar": "sha256-xFup/3JIRe9YSPhs8WTIeCTUvhgJUha5y6ZqlKcrg7Y=",
-   "pom": "sha256-EnsSvgAuo4kcnCJ7BEdZKJVyTEtVwmjm9C33d+WpTyE="
+  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.1.13": {
+   "jar": "sha256-P8OgRcLy/N6HfKL/UxLIaoXGAyRIXMY7eEVsgJ/2no8=",
+   "pom": "sha256-mky45b6BIc+k7wH4l+O2suCvz+OTKxIoq8x7cvO6eIk="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.12": {
-   "jar": "sha256-gNBQOE7zHJIeD77t7Txw/I01opt5UVEanM+usGteKcc=",
-   "pom": "sha256-iM5nw6bIWP1QBTg4ul8E8UpZbZh9yGTCF+5gclJ1gu4="
+  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.13": {
+   "jar": "sha256-2R7RpaEgxXIaY8636Wl/tfH2UhRhpX0cKv3oxERx8Wk=",
+   "pom": "sha256-e5aSs4wq+/mTr1ead/Y84cQMfapZVofEKimGCFMoJwA="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.12": {
-   "jar": "sha256-AhN16oDYS1+dRiYJFvwEUNxPrlqVzoD4KJ6HoNsH3kc=",
-   "pom": "sha256-Zrs4kWuCCy+UOLo+oEx0qk/++fPFaJ8pPEl+iBYB6J0="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.13": {
+   "jar": "sha256-NhN0w79MyT1FJ1yi6fdKko5l5Tfl9Q2mRREzBqJ9vlM=",
+   "pom": "sha256-ONR65v53AJ4THd9f2xLgrUvNjtfUB/3JCg24NMmhViU="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.1.12": {
-   "jar": "sha256-hN4QFLt5+Vfw/GbT25srx+7BnwHIrOTiULRwevDu0PM=",
-   "pom": "sha256-Z6Aq3E3JYpzz/ZK1HDrOZRbDBTPFCrx5Dj+jDGebfDo="
+  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.1.13": {
+   "jar": "sha256-GNEozMQVWfeuHEH6Wo8Z7lgpv4Zw+mPpzooqvb9aT5o=",
+   "pom": "sha256-p4RZxrtK3GbbXgSoZNGK0t9hZO8u22cONnRxkz5bT5Q="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.1.12": {
-   "pom": "sha256-MUmlwSd9YfONJkjw3seW504+23kJ/f5VdCakwh80Zoo="
+  "org/eclipse/jetty/ee10#jetty-ee10/12.1.13": {
+   "pom": "sha256-7MwfPyuGvspVhKJNb8OwEw0QgO1uKOnYMTqrRsQwTm4="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.1.12": {
-   "jar": "sha256-MKGni9crhXUZaeCeIQXWJvlhdL0q1+gifW1MIjvEXAs=",
-   "pom": "sha256-ktTWlQjq1XQzl8Dgw0Pj615XSE2gPY7FSDhX/e/jN/w="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.1.13": {
+   "jar": "sha256-Moho8L9lCj+0z4F4yVZXRJgMyKnQyKWIDtGmvt+yYm0=",
+   "pom": "sha256-9rsLEZWPIHu4xwa4+Js0aPDT3OEI50PE7h/gk8b8xGo="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.1.12": {
-   "jar": "sha256-ePqKtdFMFRBTT1jG8WEsl16VjXlTAkPASt2VQtJ3G50=",
-   "pom": "sha256-S8SOowDK5qwAskMH3yWfbYnmilABwwvDqk97W7JUghY="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.1.13": {
+   "jar": "sha256-EHUhMZkcB8iVOSw9ROv7eQrf/Z5XXxPfRjYYWGolzSQ=",
+   "pom": "sha256-9+ftrBVzcD++xyOAphLNQ5QkiGicAeXjmQkx1QHTNjs="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.1.12": {
-   "jar": "sha256-tXaDu1GoGPTg6ZG3U1L+zp2QvwUrfiRtR/bAymFdffw=",
-   "pom": "sha256-YlNlomhF26VI7EwPNHa8TqjJtYbNccCkX0O5NIVo92o="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.1.13": {
+   "jar": "sha256-lQE5h4fNPcc8iRKQGDClgdNovDuZeVJ3hXfuBfcw9D8=",
+   "pom": "sha256-McRwyzvOQdJBHJxYhtRg+vcxlsvt4mh9djD13GIio7g="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.1.12": {
-   "jar": "sha256-g6WLTuO/bQKExQMEclz5O2lKZ7GxzBOa9yUAKW2/c1k=",
-   "pom": "sha256-X18/8G4cCG7jRjUtpnXwKQsBB5/vhswPoXuQt+AnpW0="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.1.13": {
+   "jar": "sha256-jZA6b4+aVgyuFsElRX6UuHpmEkNpdnO7fac/DFYOqsY=",
+   "pom": "sha256-2HLFvDziQoQXGfd8YWseQxmKo7yhXgHo1JzYo5sDQAM="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.1.12": {
-   "pom": "sha256-abtSUcFL16py+EZpBFW2bWldCMUR6Mea9RC4WUfylOY="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.1.13": {
+   "pom": "sha256-BOmDX3MyxqrllydcX1M4dY2pni5M7b96viKIpPGJC64="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.12": {
-   "jar": "sha256-FPLaVwd7rN2JL6RC1sdr+66lHndx9evzXtbaGLHlt78=",
-   "pom": "sha256-G2X2swM4ouPjcwl9Tm9MO4i0IcfS+gnJRfn/SsaWFmM="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.13": {
+   "jar": "sha256-e21HK0CkTwlFnegWiCoGZnhQyGZP1YUgG2NPpZcJVHk=",
+   "pom": "sha256-qDpAN9zj4J9/cDiZYDFIjf+MR9VM/ICXZX/C8gbCdC0="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.12": {
-   "jar": "sha256-oe8MeaS4ueTOlp5w2N6fvtR3ZiWGO9vV619p+3Agg5k=",
-   "pom": "sha256-ehxWbloDv96xKe9aIEBNyFat2szIKyItSvtvlaEIS5w="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.13": {
+   "jar": "sha256-/NOr8eR0l1H8haeznGFPhf6wfu4Ly+e4yxC5u7FZBNA=",
+   "pom": "sha256-QLPLVrtREWua9X7NziG52zGpoNKADjmaM3/cELOn/6M="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.12": {
-   "jar": "sha256-2RvsrnDnsV5iAPQNAiOdgxX4smyQ1Ks4NI/NrUHA6/U=",
-   "pom": "sha256-a7mHzuKpRzzsRrS5UXNsFX9FOO0a/Ql1eco2P5DrpAw="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.13": {
+   "jar": "sha256-2+Ia3r81fycDOyt2u2tArl7KpA/jukudEL9/R5X6k9w=",
+   "pom": "sha256-NDEMVNByvMfJcwpRrNOjOO2hRWzuNwk3htmxyxxXhs0="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.1.12": {
-   "pom": "sha256-Y1luuumazbOCu3V7EwQtuNIaIX8JFjeoZE4YdiOya8U="
+  "org/eclipse/jetty/websocket#jetty-websocket/12.1.13": {
+   "pom": "sha256-YH6j0AyaAMKLS2EctgyMAiYN+3KWGgzPv/ThxLmkNz8="
+  },
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.8.0.202609011348-r": {
+   "pom": "sha256-ysVspgJQZtG1GH+DT3Xn5zqV0wy00FQyzwnlErd2feA="
+  },
+  "org/eclipse/jgit#org.eclipse.jgit/7.8.0.202609011348-r": {
+   "jar": "sha256-zGOXb5LoBY0FpUPzIKYjeszy8Xt0WrIJRvJGrAtU39Y=",
+   "pom": "sha256-COjUghQksHuzaUZnAAs7LO7owNilQsvOyFMlz/QYkbs="
   },
   "org/eclipse/parsson#parsson/1.1.7": {
    "jar": "sha256-wh2wGPisbPeYk/Gvd/HNM3k3vRKub6PUsQ9aAIGe5Ww=",
@@ -1603,9 +1328,9 @@
   "org/eclipse/parsson#project/1.1.7": {
    "pom": "sha256-r171oT3deNwLoRUh3IOhKkVytRPILxAbsxDxGGxccU0="
   },
-  "org/functionaljava#functionaljava/5.0": {
-   "jar": "sha256-N3rRQOfSa6BPrfIZsJ1+HHS8AjL6QBCyDBx52xH5Zw4=",
-   "pom": "sha256-R9OA2YVT2vdCc5tRC/3ElIp0GHftyypTlvwpGZaJzgk="
+  "org/eclipse/platform#org.eclipse.osgi/3.24.300": {
+   "jar": "sha256-SncKpKeN9lOvhxBzyLTd1WiEiV9fxx0QxAtCiax8i58=",
+   "pom": "sha256-1veLGCOq+Buu5rHOTqA+7KYUwfVMxe5gkiRm6sX9VaA="
   },
   "org/glassfish/hk2#external/4.0.0-M3": {
    "pom": "sha256-h4t5Hl6qPIcE76MFUNGl5XF9yA0xS+a8szPMBWgC3WM="
@@ -1714,15 +1439,34 @@
   "org/glassfish/jersey/media#project/4.0.2": {
    "pom": "sha256-GHqOg3tV41BQZUIh56kT1Zy99gUPssg7tTLvbREmNO8="
   },
-  "org/hdrhistogram#HdrHistogram/2.1.12": {
-   "jar": "sha256-m0f7rkRP6qxLfgTw6ilFaeS8KCvGnYws4qw/I1dygeI=",
-   "pom": "sha256-f7PnkMFU0bXiMXC7jL9/cO8ICa8XIp8dywENd5llEIA="
+  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.13": {
+   "jar": "sha256-aCpHXQmzrBFSZysvcGyI9UtgSPbIijOmll973yTagEo=",
+   "module": "sha256-jud3yjAjzq9LVha3igj0CVK4vG7ZHv+FNOV8HUP2iqA=",
+   "pom": "sha256-PUBwPxxKb7poaeUFpCXMQjIPikkwv9bTKFIyLnTIW8I="
+  },
+  "org/graalvm/buildtools#junit-platform-native/1.1.13": {
+   "jar": "sha256-yVE40BS7nCXHCRPwmC1dKfwIgcln7upCKFwx1kd01lc=",
+   "module": "sha256-IyBHUEUJp4EcS6V2aSirkHes6qKVMnRwrnyjN46HdIk=",
+   "pom": "sha256-BkvkXTEHAg15By1fFF0lpGKXhchXOQVasLcnQOPeDms="
+  },
+  "org/graalvm/buildtools#native-gradle-plugin/1.1.13": {
+   "jar": "sha256-+ZFYSSwOGHqq5V2Gs3R44c0PdOo/69QslcMSq6oPqmc=",
+   "module": "sha256-C/zZ5n29YeNpl3wcsIifNDxOX9G091RvuY6jHmcrKgk=",
+   "pom": "sha256-SgCfpQgG8yWx8U3+Z9sj+3pZ2HPvY6jqsvo58XGJnW8="
+  },
+  "org/graalvm/buildtools#utils/1.1.13": {
+   "jar": "sha256-utgywX3a24VVaNdraccYlaI9gQNnV1SWQ/kRYUrLYmo=",
+   "module": "sha256-mxabXuo+cFONQC/GOfqNKs450rN3+iLaV1gsUXOxgUc=",
+   "pom": "sha256-5amzkCR2nYbwBeEvWzcf6RucP1I8Gy6T7zaUmtFpnh0="
+  },
+  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.13": {
+   "pom": "sha256-a/d3ruLp9NDEIqnqs4kl0VpCpkp6Xp0vW8m9Z2wIz1A="
   },
   "org/hibernate/search#hibernate-search-bom/8.4.0.Final": {
    "pom": "sha256-XC3/spXiWY2OZ6MBzD73SddpQwKAAM+M57wyErh1qgI="
   },
-  "org/infinispan#infinispan-bom/16.2.1": {
-   "pom": "sha256-i4oxvfLj/PIiZWkxsjMcku/AIZAcfTpj4HuJ2XuDQpA="
+  "org/infinispan#infinispan-bom/16.2.2": {
+   "pom": "sha256-P63XorAefCVdMAyrstbFqZZUFPOK1vQHSzmXINtPNYA="
   },
   "org/javassist#javassist/3.28.0-GA": {
    "jar": "sha256-V9Cp6ShvgvTqqFESUYaZf4Eb784OIGD/ChWnf1qd2ac=",
@@ -1732,52 +1476,30 @@
    "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
    "pom": "sha256-QieFHLcOQ/c6zti//mkt465EEsSmLc3/BV5RPuPYAaM="
   },
-  "org/jboss#jandex/2.4.2.Final": {
-   "jar": "sha256-PyzlXH1x50RYFIjcUQWAaqgITAjm6RagGbq4+GmJlPA=",
-   "pom": "sha256-6l4By7dQ+V1+DkR9PLk0NadCgZU9ldZTKzyEgHwo10c="
-  },
-  "org/jboss#jboss-parent/12": {
-   "pom": "sha256-nlb1shiYpucR6FdiGsHvts88PeFlpKowfbmYgmrU/98="
-  },
-  "org/jboss#jboss-parent/39": {
-   "pom": "sha256-BN/wdaAAlLYwYa9AfSgW2c3mZ5WsrjdqBUvf6Lox5mQ="
-  },
-  "org/jetbrains#annotations/26.1.0": {
-   "jar": "sha256-68euwlLtDH0tBMA51/AOafe4ax9JPHQdZ7PvMbmGsFQ=",
-   "module": "sha256-W07rjbph51OBYVPgxz9WKyDgF+OTk5UtTeTdMbdyYLs=",
-   "pom": "sha256-+NxQzzqsS87HQKkJVfKADkElHpxANjC3W3UtO271vuI="
-  },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.3.20": {
-   "jar": "sha256-l2+YnQtfXYDo6KitS3PaC/wn/dllufo4Nisr557MEzc=",
-   "pom": "sha256-DDWu7jcvB1FOvtN7lAe44RgdFCd1UTnlzudxnKBf5+g="
-  },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.3.20": {
-   "jar": "sha256-iHC6uEC4CHyWxN3AYIi0rt9RMcQIrzZ0MGME8flq8/Q=",
-   "pom": "sha256-YVQOWzoywLEZYkSWZZJMbNdVTqmu4IVb2OT1t/YQoKs="
-  },
-  "org/jetbrains/kotlin#kotlin-reflect/2.3.20": {
-   "jar": "sha256-40b6PD/0RR9fcHoxKIf9TIVV2kjMFfqdsrqTwz+J+BM=",
-   "pom": "sha256-iwC9L+srtVON85aVQXTZ3cDsVA00ElhjA1ObHpZVwzM="
+  "org/jetbrains#annotations/13.0": {
+   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
+   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.3.20": {
-   "jar": "sha256-b8232m5lz4zEPlqrq5S9zEiCXnkzaG+KG/aU64j44A4=",
-   "pom": "sha256-ZgmWdnA6CB/ZrEMTlmWIPlwUUCC2QHWd4FOdiRb/JH8="
+  "org/jetbrains/kotlin#kotlin-reflect/1.8.21": {
+   "jar": "sha256-imzVo88JKs7idM4sRE3Dbu/bYxV5hZ3U2FezMJpSnJE=",
+   "pom": "sha256-OdeNszIizbsythjHxSI9RFfMGXQoVtEWqFCQ5KlvYjo="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.3.20": {
-   "jar": "sha256-CuElBKUEDrrzdwOQhINCDRpWJN0dk/NXZl+Md8hIoB4=",
-   "module": "sha256-9Os0T8TR46KK4WwIbsPkL1I3O0ZtQwgYL7OG45LA76M=",
-   "pom": "sha256-yDwC2afi6VRzBJHDPC8dwDwnZi4ntWbsK0TS0Bhjm5g="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.21": {
+   "jar": "sha256-M9FI2w4R3r0NkGd9KCQrztkH+cd3MAAP1ZeGcIkDnYY=",
+   "pom": "sha256-m7EH1dXjkwvFl38AekPNILfSTZGxweUo6m7g8kjxTTY="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
-   "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
+   "jar": "sha256-PbdSowB08G7mxXmEqm8n2kT00rvH9UQmUfaYjxyyt9c=",
+   "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
-   "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
-   "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
-   "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.1.21": {
+   "module": "sha256-DTc1BD1ot6WvtE0n3mX4Cp0rIIRicJwu27SP1bOVrYo=",
+   "pom": "sha256-xVJAhso+SaZ5ht+P3M1mA3uvXzxaNYt2+d1gm+57tjg="
   },
-  "org/jooq#jooq-bom/3.21.4": {
-   "pom": "sha256-STo8squf5S9/kMRohvhpsLxOS+RbzxQZfn9jXuzkqbs="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.2.0": {
+   "jar": "sha256-ZdEthaO4ZcFg25FHhRcSpksQ2t1osi7qIqlb+KhnDco=",
+   "module": "sha256-pbmP3NnbAX1ULhlyJdzuGNZYpW3h2yzEHhMZbWsXaaQ=",
+   "pom": "sha256-jDyCEAfBNBFVhzm589U4LrgVUds4lc/7iVYeVsD03BY="
   },
   "org/json#json/20250517": {
    "jar": "sha256-PqYbKgbjHt8ckRNP6RBrDrsWYovhafPbdbx6Kwa0V5Y=",
@@ -1820,18 +1542,14 @@
    "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
    "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
   },
-  "org/junit#junit-bom/6.1.0": {
-   "module": "sha256-SCB/lc3sO/tc5sy/GNUqzlHoFfIRBp3BbgKDslWmTZo=",
-   "pom": "sha256-97Zl5dVzsBr21DTT0kUKpbdBtoPz8QFy8etEo9DQrAw="
-  },
-  "org/junit#junit-bom/6.1.1": {
-   "module": "sha256-QLwON45eR3J0jqqc5ZM0dNSI0lq8TpJQsEVT1hb7mug=",
-   "pom": "sha256-EKrIAzxbuWlykvg3Zdo6yRdSJL6ttrnXVfOLW0ymozU="
-  },
   "org/junit#junit-bom/6.1.2": {
    "module": "sha256-Wc4IX9W359LEsyupmjo+Hv/0F5kZ8enWbC3m7ndVZHg=",
    "pom": "sha256-m21qb6grPXYEiVXguweD1kx+dHEcUfG13Pw+zN0wO+I="
   },
+  "org/junit#junit-bom/6.1.3": {
+   "module": "sha256-n11X2tz6B/ezjvz7IrBS7OGIkiod92tamORKHfencBs=",
+   "pom": "sha256-qQAAQ2EKPpDIUud5prGo63JKnzEs9ffd1XhisBDGXcg="
+  },
   "org/junit/jupiter#junit-jupiter-api/5.12.2": {
    "jar": "sha256-C5ynKOS82a3FfyneuVVv+e1eCLTohDuHWrpOTj4E8JI=",
    "module": "sha256-VFfyRO3hjRFzbwfrnF8wklrrCW5Cw1m2oEqaDgOyKes=",
@@ -1902,6 +1620,19 @@
    "module": "sha256-sZqAeYwHWJr03/IA+F0JHqgtTHyRjgFEf6BeVZfXojs=",
    "pom": "sha256-13voFwjPmDbbegmQjm2eTZTFJ+CQvVlMxK8GcRudhT0="
   },
+  "org/junit/platform#junit-platform-console/1.12.2": {
+   "module": "sha256-wyknmZjLkMMLExQScmGDPXMYELn84YDBvixA2ARlB30=",
+   "pom": "sha256-Cj0Ib954Q6XeXk54Aw8/hHPy1ifOpksyIqFjjf8HuE4="
+  },
+  "org/junit/platform#junit-platform-console/1.13.4": {
+   "module": "sha256-2qbOLxpalEzJv1NUDN9r8BnVMa6QQAfiPNFQUdgvyXc=",
+   "pom": "sha256-vRDun7yI71A1oqoGznXdw8CFzJmJGwWLsSyn4+2/kg8="
+  },
+  "org/junit/platform#junit-platform-console/1.14.4": {
+   "jar": "sha256-j7opWpqs7WEwYreoSGdYtxQY4VRaN3XejfntdswGI4M=",
+   "module": "sha256-XU6DaZWx8BRFJX9WZo7Hgfrip+CIYkYY80WY4gEzQ+M=",
+   "pom": "sha256-ybT0MadZD2s8OWn79FwnVwhkXDAWJjEGvraegujAKi0="
+  },
   "org/junit/platform#junit-platform-engine/1.12.2": {
    "jar": "sha256-zvDvy1vS4F4rgI04urXGVQicDDABUnN250y2BqeRHsg=",
    "module": "sha256-+Xsxk2wRnAgtTQOM3resDmVvRR2eXX6Jg9IqJONvoQM=",
@@ -1926,183 +1657,47 @@
    "module": "sha256-mXF3mHBCsgZm+3oBxyduShBoIPLeF5/6CdlWM46LBZ8=",
    "pom": "sha256-EZenSsK01xFy9Wy5xLCeVMAB5q6J9Gp4c7OMbmtgi9U="
   },
-  "org/latencyutils#LatencyUtils/2.0.3": {
-   "jar": "sha256-oyqf+gay9OAcU2D4+d97xdlFSl03PNjzYTR/paVxZew=",
-   "pom": "sha256-jwwBU3kLhK9sCTFtVpvRBu4PAIuTk+gLpHj1v2Vziig="
-  },
-  "org/mockito#mockito-bom/4.11.0": {
-   "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
-  },
-  "org/mockito#mockito-bom/5.23.0": {
-   "pom": "sha256-Cvlh4F29XWlMpZx8mfNyRlJ/5QDpkpPeZb4zMEOP0ZU="
-  },
-  "org/mockito#mockito-core/5.23.0": {
-   "jar": "sha256-rilb69XRH6uXqyl4Fdx2FxiLhgA8vOPf1cDVw6bMSgw=",
-   "pom": "sha256-wC4pALknetv+EnVtfQuUcua55Zcq4fKNGaQaplE3d+M="
-  },
-  "org/mockito#mockito-junit-jupiter/5.23.0": {
-   "jar": "sha256-ZZOFJv3DEbs6HAAV6xyKC+gVFaqZjyK59OkvG2aOT2M=",
-   "pom": "sha256-tm0N+BqrLtL6U8mQ6pDC8fkVAxvIXkGGAt5M+40q1+g="
-  },
-  "org/mongodb#mongodb-driver-bom/5.8.0": {
-   "pom": "sha256-eXyVZmbLk8tf308DfysjUtqJIEGpHSoZN0qg873xBTQ="
-  },
-  "org/objenesis#objenesis-parent/3.5": {
-   "pom": "sha256-up+Z3fcpbWwF5EKdhEN52gFxrVboJ2RNdtVHu3PBz0o="
-  },
-  "org/objenesis#objenesis/3.5": {
-   "jar": "sha256-b1q9Qs8+vA8r2uc9vFeCD8Shy4kwSShB4p6an53MhuA=",
-   "pom": "sha256-BSjmTxaXywaZOnlRcXd8bSSkJcmuDdKY7GQBhO30Zag="
-  },
-  "org/openrewrite#rewrite-bom/8.43.0": {
-   "pom": "sha256-aTTMvsnwC5QFTU6bRoUsacosiUeinr4iC1/tgpsw3e8="
-  },
-  "org/openrewrite#rewrite-bom/8.83.0": {
-   "pom": "sha256-ogyU1TnWHSp7dtPWvlExkWKKP3L6jOCzCd7q5QRq0Uc="
-  },
-  "org/openrewrite#rewrite-bom/8.88.0": {
-   "pom": "sha256-e4M7Un9RQlYsb4arBC5yA7Q2R2/T+NGmvPxsJ1z7czM="
-  },
-  "org/openrewrite#rewrite-core/8.88.0": {
-   "jar": "sha256-Ucqt+irdawg4LgHtu84Vg7eTZQ9PKh2IttRxN0j9qPU=",
-   "pom": "sha256-k1IM2H4cWcFtn8hVlPFVCCm3BPsoiiAgt9IRntd0ZqQ="
-  },
-  "org/openrewrite#rewrite-docker/8.88.0": {
-   "jar": "sha256-HpNyt9KEGx2lqPb10Fu948E2O4LRIampMDGo7NRl5Fw=",
-   "pom": "sha256-pFi8PFkz+j7R62KcARanCRoomGTctaJbhT9igwldUTc="
-  },
-  "org/openrewrite#rewrite-gradle/8.88.0": {
-   "jar": "sha256-peK2/arlXZXRCF4qgF4tHGJa1jU+deV6RMQWSCOJERM=",
-   "pom": "sha256-vM2+coW2wefft2nd4/bUGuao5yW11qf9y8Fz/vSZ6Jw="
-  },
-  "org/openrewrite#rewrite-groovy/8.88.0": {
-   "jar": "sha256-IBjkP7ucwyEeAeyDV8J9voTUqHxelFP0P6tu4MnOx20=",
-   "pom": "sha256-gRlUz3Z3aErcBEr1TX2wprE22vHH0JE32v6T0YLunwQ="
-  },
-  "org/openrewrite#rewrite-hcl/8.43.0": {
-   "jar": "sha256-6XtijdTRnCMBseND0BS4Hi62zBNHq5eg70696Y+gZlI=",
-   "pom": "sha256-aOZIF6ywP9bSUdQKyNqQZUS+moBjWCAjp5h1Pgfk25Y="
+  "org/junit/platform#junit-platform-reporting/1.12.2": {
+   "module": "sha256-p4FDdu4O+adP1jE6OhzKl5v37COlfO1lV1uO37sopAw=",
+   "pom": "sha256-jovPrWALHWIaCKY73haURDVb1U56MKYaosRR5wjJ+pI="
   },
-  "org/openrewrite#rewrite-java-11/8.88.0": {
-   "jar": "sha256-J1B+BS8acJnbXUzDv8X8vvUTbCz/M9RF8wYuSNLg+sY=",
-   "pom": "sha256-bU5JznvejQiA3N7CyQ6rhq1RL65utS+/iJPoPI1Axg0="
+  "org/junit/platform#junit-platform-reporting/1.13.4": {
+   "module": "sha256-BJ+vutNT63I+gcZWWJ7L5cKeOIsfvAKmgY26n25MBug=",
+   "pom": "sha256-3DC9HyvGDTNSJpU+CcQxvSRjVTIFGpj2wT7OxU5Hkp8="
   },
-  "org/openrewrite#rewrite-java-17/8.88.0": {
-   "jar": "sha256-8zMbsAYaDzeGnoYKOPW0Dw3Fht2qCy15LAg+aTSWfhg=",
-   "pom": "sha256-wnj6y5fTSkfKfZQ8ToSJ2yrN378IQlUD49Cfq5pDDsU="
+  "org/junit/platform#junit-platform-reporting/1.14.4": {
+   "jar": "sha256-Sh0y8PCdKfBGylGoG4v7wPgpOSiSZy6i4s1TDNnEshI=",
+   "module": "sha256-wfgGctWud0DQoSbWr3DopE07E/dz2gil2llVp58WTgo=",
+   "pom": "sha256-NRYgNkshdYORskgk8AYfAAu2lpdDUCefOmGw1yxybfg="
   },
-  "org/openrewrite#rewrite-java-21/8.88.0": {
-   "jar": "sha256-JFtY2VJEbb/jjhwJjXe37qU/l4AVd0Mx1CRGPVRb/e4=",
-   "pom": "sha256-2HE44/EXBfGrO9c8NZTCUfzTEgLFIE6thSRGJGy4arA="
-  },
-  "org/openrewrite#rewrite-java-25/8.88.0": {
-   "jar": "sha256-lanrgrrmZ1o5AILsG/gpzmZnWUp8NvWaiY9kcfWKNX4=",
-   "pom": "sha256-bkL2Z6i+YbV9wffWHX6ejch0xB8vaHgG2Hh8ShzdiYE="
-  },
-  "org/openrewrite#rewrite-java-8/8.88.0": {
-   "jar": "sha256-WYH39YYg4fQdKf2/ZFiXv66u2NpWjs++AvFDS8PmCkE=",
-   "pom": "sha256-XyorTUtnvNMeicyIHrnNUVu6rzDfQbhdNJ5IIzcCYco="
-  },
-  "org/openrewrite#rewrite-java-lombok/8.88.0": {
-   "jar": "sha256-noKp1jzYmi5xVu2goBK7RTnGCzm4Qh0rwLTClhfGrgw=",
-   "pom": "sha256-aUrDGnVaLpnRBsAj4zc8E4S4TwUdcp1x3K6fm6Oo5jo="
-  },
-  "org/openrewrite#rewrite-java/8.88.0": {
-   "jar": "sha256-B4buCVYLr4W528IJbgAFB1MutxL15tdIH5mPnvj3+hw=",
-   "pom": "sha256-AN8USBAoTRKM5ngzZu6CCuuiREGEIdrvlnaBAJ3t1sg="
-  },
-  "org/openrewrite#rewrite-json/8.88.0": {
-   "jar": "sha256-Jyz0DDD7RQNi2jsMZhlFyY1J+wz1irqOXNWGXZYjzbc=",
-   "pom": "sha256-flXfblgemH9SPf7dHOSvhblP3HTG9zmXP8fac9tW5w4="
-  },
-  "org/openrewrite#rewrite-kotlin/8.88.0": {
-   "jar": "sha256-EJOGUlamZ6otb9A6wzK81aR6EXymLZcHZKKxZYrzBB0=",
-   "pom": "sha256-yTptG9/6G3uzJrCdT4ZdrVJ81lpdPWv3ElFZKJzhL80="
-  },
-  "org/openrewrite#rewrite-maven/8.88.0": {
-   "jar": "sha256-uyY7ZcfzAyUie1aANbi1Pqq4JCqJKfS5HBdl5DDqQj0=",
-   "pom": "sha256-sqdsHs10tAxfXlsiqlCZ0lqOpY69DeAeN8Rq3kHF7VY="
-  },
-  "org/openrewrite#rewrite-properties/8.88.0": {
-   "jar": "sha256-yOjQDPmplh3JLKXkaALVK7k0gxXMj9uDMyYcuPbcam0=",
-   "pom": "sha256-wfdPsdlOPzZEj13T1+1pQbo4+ftI2J4h1jadto1X43c="
-  },
-  "org/openrewrite#rewrite-templating/1.43.0": {
-   "jar": "sha256-TOubY5GqhjEp1J0bKFpISsl8TebnHpHuAdU/nyNVeqY=",
-   "module": "sha256-ZzOuR0OQzWzU1fj4FbvCWvxzTOqUaH3fonFNSPqRzNg=",
-   "pom": "sha256-gFLeRT9gQp6D1dFFwQ3IMywPXqN1bbyhNWlugCaKgEI="
-  },
-  "org/openrewrite#rewrite-toml/8.88.0": {
-   "jar": "sha256-Ihk58GwsF8qY3g8xegVHlUPkA2kDoFFEe2gPoTOBpXI=",
-   "pom": "sha256-jH1/zhn4ljgeh0qVMVhWa9F1H6Tk8EnfMqjpTbCneMs="
-  },
-  "org/openrewrite#rewrite-xml/8.88.0": {
-   "jar": "sha256-E+QGdqgnrc1fY3soRhcGhAlkWVZVXm1ScDwnn2CqHxc=",
-   "pom": "sha256-Ig6fuheP22gtHa3/9Bohapu7e6+cWvPQYrVss20YSPQ="
-  },
-  "org/openrewrite#rewrite-yaml/8.43.0": {
-   "pom": "sha256-72t+CkLZ1z/JSDj5GV7NAloMFwawqbmybz22VT3NDPc="
-  },
-  "org/openrewrite#rewrite-yaml/8.88.0": {
-   "jar": "sha256-Ciy+9ysgjNENJ8OiM+kJqX2AAYi5ydOGOhZx7O7Ec3Q=",
-   "pom": "sha256-XcHhhMMB/7I2sMPuco0KRfCgikrlC6TZk2D8ucQFxLg="
-  },
-  "org/openrewrite/meta#rewrite-analysis/2.37.0": {
-   "jar": "sha256-P42svKweHNsEnPy1htPALaco7bjLdbd5kRcPac2omnM=",
-   "pom": "sha256-VH2nN7m2sUBplv3r8ufucqrrYfqCTGoNLWS01m6Khnw="
-  },
-  "org/openrewrite/recipe#rewrite-github-actions/3.28.0": {
-   "jar": "sha256-mqMe67CyEBBXA+yTWQ2/SjwCuxL9RPxdoRoZi2EsTdg=",
-   "pom": "sha256-AD1BLGreBS9PNlEUCsLaoceds85S5GzP6V8+wJwIncs="
-  },
-  "org/openrewrite/recipe#rewrite-java-dependencies/1.60.0": {
-   "jar": "sha256-TePucBsCaabqUTD1PN+JXoFkwFOx5g8pq3GK6vC5r3s=",
-   "pom": "sha256-LMOzqDLFe3NP5FQ+Ygz6RDymRvTq8PCDHpY5VWRbdlE="
-  },
-  "org/openrewrite/recipe#rewrite-jenkins/0.37.0": {
-   "jar": "sha256-xFqdAM3lrPIeK0UY+iv/41AFiQUxqcoLGNrbDZBkSa8=",
-   "pom": "sha256-t3Dko8updP/zatL0qVknFhslm6xZtQNrapbG34YqUCE="
-  },
-  "org/openrewrite/recipe#rewrite-joda/0.10.0": {
-   "jar": "sha256-tTrkxV2A/ccOjZnvOwSHY4VYdfa1Zs0+2vscq/KWnbc=",
-   "pom": "sha256-yUjQt5l1QdFHXvHsepG2mU36j6LX+hnFXnq7t3gtCJs="
-  },
-  "org/openrewrite/recipe#rewrite-migrate-java/3.41.0": {
-   "jar": "sha256-TbJ01dCh3DVawP5Rg/LgOAZfIrOgWsk9fikYVrzC68k=",
-   "pom": "sha256-b3vwKxBDUAiYRRRetzONG+pOOljKWwQYwipnEkJY8V0="
-  },
-  "org/openrewrite/recipe#rewrite-recipe-bom/3.31.0": {
-   "pom": "sha256-IRCTY6z2z3rmDNnBaRzcrWfiLlmeBhg/FauAKI7Y8Fs="
-  },
-  "org/openrewrite/recipe#rewrite-recommendations/1.15.0": {
-   "jar": "sha256-l9lBb4GjtZnn+FEcNUYWwP+gh5lTsKikhMAedlpIToM=",
-   "pom": "sha256-2U/5/BgEFyv+9YWmTVXFVYvSXlIBGLD1WMWDeHzQNiQ="
-  },
-  "org/openrewrite/recipe#rewrite-static-analysis/2.40.0": {
-   "jar": "sha256-H8hakI5uOqn3Zmpdur8pZK4J6Cet6hwc+V62ZoOIA6M=",
-   "pom": "sha256-JKoZAZnEmLdqdqWwngsvpQK612G4UKjSTcfc/HQi7p4="
+  "org/mockito#mockito-bom/4.11.0": {
+   "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
-  "org/openrewrite/recipe#rewrite-terraform/3.0.0": {
-   "jar": "sha256-eRE9ddUSVt1mNDwzNfQAf6x7tfUuEcAbBme+dChn9fQ=",
-   "pom": "sha256-wty/DCXqoHDIMFh1EN5se/KMb8Ht22eHE6Sd9JGqwpk="
+  "org/mockito#mockito-core/5.24.0": {
+   "jar": "sha256-l6H4Na2EB1JVqjeAnkN57/VBJzwCxiAcutSb1ZUJMs0=",
+   "pom": "sha256-cYB0v8ujWS4yg6HLz/LrAWPd3XQuLtItVKeOr+2twGI="
   },
-  "org/openrewrite/recipe#rewrite-testing-frameworks/3.43.0": {
-   "jar": "sha256-uJ+azzs2qFYlp9fj8l1HBf4MpZnJb8I2RpFf9/6NR9s=",
-   "pom": "sha256-ck0bQJtso0yKlF46v6J2AiRMTAfSm/7R6z/R3ET1zNI="
+  "org/mockito#mockito-junit-jupiter/5.24.0": {
+   "jar": "sha256-kE1LqXaShHOd1yDs7/43kqZ+nA542KUK1GklKDOG4Eg=",
+   "pom": "sha256-QLFTyQTMU1zBjNj2earQHXe3J4kX+3ChY/Vz9ZB9Xhc="
   },
-  "org/openrewrite/tools#java-object-diff/1.0.1": {
-   "jar": "sha256-jc8DgdMGxSI86kwKy4Sv1WkexutB4Lajbdooigx+xNw=",
-   "pom": "sha256-WB1ijMi/jOggPdk0mFEiFkhqZeiG6KM7lLgZgdWrEe4="
+  "org/objenesis#objenesis-parent/3.3": {
+   "pom": "sha256-MFw4SqLx4cf+U6ltpBw+w1JDuX1CjSSo93mBjMEL5P8="
   },
-  "org/openrewrite/tools#jgit/1.4.2": {
-   "jar": "sha256-R0PhzrIaeXvBeG6Ws9hkVOm60tQ0cw1wUOlq7zRIVv4=",
-   "pom": "sha256-tyc2oU6oNIhh9GeB/6R4gcZnm5YGn5tNf6/TcwD3Ytc="
+  "org/objenesis#objenesis/3.3": {
+   "jar": "sha256-At/QsEOaVZHjW3CO0vVHTrCUj1Or90Y36Vm45O9pv+s=",
+   "pom": "sha256-ugxA2iZpoEi24k73BmpHHw+8v8xQnmo+hWyk3fphStM="
   },
   "org/opentest4j#opentest4j/1.3.0": {
    "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
    "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
    "pom": "sha256-m/fP/EEPPoNywlIleN+cpW2dQ72TfjCUhwbCMqlDs1U="
   },
+  "org/opentest4j/reporting#open-test-reporting-tooling-spi/0.2.3": {
+   "jar": "sha256-8NVLRvueUDsiq8ZcRaSAJarRYFGQOq7RH22XQSn3QlI=",
+   "module": "sha256-cSlMzKsEZ/JXpqqpzqQ6wqqKAhegYXUBRJrzzJOmryw=",
+   "pom": "sha256-bQSBT1jnVLaVFBkwzQirJww4Ea/XBJ7ReBPtYsBSLNM="
+  },
   "org/osgi#org.osgi.annotation.bundle/2.0.0": {
    "jar": "sha256-uclUbsW+PrwuhbpJGRUK121kWUgFKC/IlRM6R9Jkp64=",
    "pom": "sha256-i5z4pBKev1J48mNNNQnDcig5Ya0P3MhaJFuzXXoipcg="
@@ -2122,10 +1717,6 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm-analysis/9.10.1": {
-   "jar": "sha256-3t51ohMGtll07Nj4cRT/aXDwn7eUFXpMoJqyXIiMK/w=",
-   "pom": "sha256-U0+7hfZDwjMGkekmUuxA3Ul7Tyee8T2CnYWFiQXTO6M="
-  },
   "org/ow2/asm#asm-bom/9.10.1": {
    "pom": "sha256-cJRy1pz3hdS2ee7g5uBXXUsQRHbd81Jl7xEX5zwSnNQ="
   },
@@ -2137,18 +1728,10 @@
    "jar": "sha256-PfsNW2oQbNQLWyUOOZNfvy+Sf0R3VGpTaaOsYJzwUGs=",
    "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
   },
-  "org/ow2/asm#asm-util/9.10.1": {
-   "jar": "sha256-G7mdCR+6JZfcbVEZPpu88NhEfn7Za9jwGYsYFS8JZVw=",
-   "pom": "sha256-/OorrXho7RiUmi5xxAzybeFRbRZEDmP1hcPgXShcDSs="
-  },
   "org/ow2/asm#asm/9.10.1": {
    "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
    "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
   },
-  "org/projectlombok#lombok/1.18.46": {
-   "jar": "sha256-AfexoBXjPiti1fXzcFMwY1erFBX9GB/Lp3lPXRmMESY=",
-   "pom": "sha256-KU6YfPJrN+2d4bl9MgOQkNJ8WH0OBM6irkd2b6cDiZU="
-  },
   "org/reflections#reflections/0.10.2": {
    "jar": "sha256-k4otCP5UBQ12ELlE2N3DoJNVcQ2ea+CqyDjbwE6aKCU=",
    "pom": "sha256-tsqj6301vXVu1usKKoGGi408D29CJE/q5BdgrGYwbYc="
@@ -2157,16 +1740,26 @@
    "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
    "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
   },
+  "org/slf4j#slf4j-api/2.0.20": {
+   "jar": "sha256-fhRGSZs1lnXYqr5q8t6GuF5yrooqkywLQNDlulcJdDk=",
+   "pom": "sha256-LmJcP1U83dSfhVTOqZJsv3BnOz1oM0ZPDFoC9NkTBZQ="
+  },
   "org/slf4j#slf4j-bom/2.0.18": {
    "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
-  "org/slf4j#slf4j-nop/2.0.18": {
-   "jar": "sha256-QOa+J9WD2IQYPKRmzSAgMRJpHyoHWmUOno1cLlGqX0k=",
-   "pom": "sha256-u8QRbgk9rCG7p6zETjctKIvyMJub8DE/PJLTRs3kDnk="
+  "org/slf4j#slf4j-bom/2.0.20": {
+   "pom": "sha256-NRo9NPCIaUImjvzykXCMSN+tzn8mQ4N+/bSmlU1ObGI="
+  },
+  "org/slf4j#slf4j-nop/2.0.20": {
+   "jar": "sha256-ZSIIA5b7M56ZuuQNMpoG0Y0xkNyGQCCsTKlDUZ0P2Fs=",
+   "pom": "sha256-PO5jlDUhkLoc3ee/NwRTJDTVVj1TQ+TzAWyXes0BYu4="
   },
   "org/slf4j#slf4j-parent/2.0.18": {
    "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
+  "org/slf4j#slf4j-parent/2.0.20": {
+   "pom": "sha256-2THPmc/TVU0yKAnfA8Q++JcILNSA1v+RtE2PBnyjJMg="
+  },
   "org/slf4j#slf4j-simple/2.0.18": {
    "jar": "sha256-gmi9AYpXCbByCeDYymIho3WEuhvBK6mFuDNagsZIvdA=",
    "pom": "sha256-Pujj8RjAy41D7iyW2Q2CXGnYSSP0muShTVM6AHAkuZk="
@@ -2184,14 +1777,6 @@
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/springframework#spring-framework-bom/7.0.7": {
-   "module": "sha256-6apmYMEqVIBrM6sgp+h1Zd5Aq30HXHceyV2v6FAuNJU=",
-   "pom": "sha256-eXzUb/4oYGqLqEW0jslgo3irKX3BpFBmgedJ5yLsybA="
-  },
-  "org/springframework/security#spring-security-bom/7.0.5": {
-   "module": "sha256-x9gJrWe019T3wGUAEMGcjOQnsJQ7RMBVl8tCKiMlcM0=",
-   "pom": "sha256-7brA3IB3Yq46m7M7EtQDVo83pDYYjchBh6CT4iF9jeA="
-  },
   "org/testcontainers#testcontainers-bom/2.0.5": {
    "pom": "sha256-u7oTdgIfv04UZjph8QzRr/FKXXT7VfGhS+b9beg9fu8="
   },
@@ -2203,6 +1788,10 @@
    "jar": "sha256-hXkX0jGaTpLcHF4663Wg2shERe0xXnrD2Cu40rKYl38=",
    "pom": "sha256-nLthSu/sbVcp7MrdZMmhnpshg/w6Dgk8APN2rPptC0Q="
   },
+  "org/tukaani#xz/1.9": {
+   "jar": "sha256-IRswbPxE+Plt86Cj3a91uoxSie7XfWDXL4ibuFX1NeU=",
+   "pom": "sha256-CTvhsDMxvOKTLWglw36YJy12Ieap6fuTKJoAJRi43Vo="
+  },
   "org/xmlresolver#xmlresolver/5.3.3": {
    "jar": "sha256-H+TVuS9wjc24LbzhKRngFx5rXKYsbcpiIEg2JQmP618=",
    "module": "sha256-DeilBgQ5G2UDnI/6PxQRiSJ+x5rFMyPhPiunKIy3no4=",
@@ -2214,26 +1803,6 @@
   "org/yaml#snakeyaml/2.6": {
    "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
    "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
-  },
-  "tech/picnic/error-prone-support#error-prone-contrib/0.30.0": {
-   "pom": "sha256-1vSrzTcxshXja+qD7VYuFIM8oSKWYyD3JBxy+vMJmTE="
-  },
-  "tech/picnic/error-prone-support#error-prone-contrib/0.30.0/recipes": {
-   "jar": "sha256-LZNy5gD2zSLHtSvzaIBL1SvBYtsJhz+ByyIKCQYsvl4="
-  },
-  "tech/picnic/error-prone-support#error-prone-support/0.30.0": {
-   "pom": "sha256-795aPHV84wMXJrBOwcjRbk8uyUHg1b6M37Nmag9Abc4="
-  },
-  "tech/picnic/error-prone-support#error-prone-utils/0.30.0": {
-   "jar": "sha256-mIFmA6ugH4vni12811Nlieqd9Kv4R7LC7jLJi/MvRPI=",
-   "pom": "sha256-OK5rvvWoinfOFVA5dgLL40/8ypjdHniSDNboLQZ0BLc="
-  },
-  "tech/picnic/error-prone-support#refaster-support/0.30.0": {
-   "jar": "sha256-dhlCOiMmuotAq5s48cNTxSBFbm/vJ9M0uQekzxV0gYU=",
-   "pom": "sha256-IxtkV6dy8BBGYBq3cjPzMjTgFsOBv05CjBuZabzlddw="
-  },
-  "tools/jackson#jackson-bom/3.1.3": {
-   "pom": "sha256-9aDcUnRCPNLH+McXoAG6ttstsNhAFT42JevJ3pWM804="
   }
  }
 }
diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
index 052c2b283e42..cdf4bb484258 100644
--- a/pkgs/by-name/fr/freerouting/package.nix
+++ b/pkgs/by-name/fr/freerouting/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerouting";
-  version = "2.4.1";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "freerouting";
     repo = "freerouting";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u466KolTd2zXRXljLSsxQWTIiVKCdVVcwO2Nm0zc00A=";
+    hash = "sha256-AwcCUaksIxylElA8FTiUhHkBw56LeXNspCzZBeY51pk=";
   };
 
   gradleBuildTask = "dist";
