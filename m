From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerouting: 2.2.4 -> 2.4.1
Date: Thu, 10 Sep 2026 03:21:34 +0000
Message-ID: <561794.patch.81afd6854020@nixpkgs.nixlore.dev>
In-Reply-To: <561794@nixpkgs.nixlore.dev>
References: <561794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561794/commits/81afd6854020f4132d6dc5a6378cb1c4b6f514b9
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerouting/deps.json   | 1925 ++++++++++++-----------
 pkgs/by-name/fr/freerouting/package.nix |   21 +-
 2 files changed, 1056 insertions(+), 890 deletions(-)

diff --git a/pkgs/by-name/fr/freerouting/deps.json b/pkgs/by-name/fr/freerouting/deps.json
index 59cf5e710014..93ce3b9efb38 100644
--- a/pkgs/by-name/fr/freerouting/deps.json
+++ b/pkgs/by-name/fr/freerouting/deps.json
@@ -19,31 +19,23 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.4.0": {
-   "pom": "sha256-qJGqi+ZCZ2IVBb6uY6jeAqGACX3PO/wnBZ38b510pEA="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/8.9.0": {
+   "pom": "sha256-KiSidLMlcjuB1QGv6fjuNTNJK+WK2VIVukcEh39e4Y0="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.5.0": {
-   "jar": "sha256-dU+ATAnfouuNU5YzEdK+aPG0pWIQEdy1UNcC6tKGUdk=",
-   "module": "sha256-Bf7t0gVQynxXCeUc7zgpPFADpcx/qrdU6dusW3Vd4KU=",
-   "pom": "sha256-UPJN+KOGtZ48rS2ylhjHOYgEgZAQYENCsX5jxubdPGU="
+  "com/diffplug/spotless#spotless-lib-extra/4.9.0": {
+   "jar": "sha256-HyB4zQvxKfI/aIGO8OrU6ZzrqKsAjmOKwDEbUHsBKZw=",
+   "module": "sha256-I50MaVyJBIeDyCJl4zMasKuy2R2M3KlK6mTFAn0trCs=",
+   "pom": "sha256-4wnu/KcMgWId/dV/l3tpBl8bLn/F1e5Ter3IWJqR7Js="
   },
-  "com/diffplug/spotless#spotless-lib/4.5.0": {
-   "jar": "sha256-mM2f5ktjmNp6kPL9kG7wq8Gg5tZvUZ/mrwilhde7bak=",
-   "module": "sha256-AlNtIagrdaWmOaPNQWCgg5oanDXy3EwP9FJBtHafXTU=",
-   "pom": "sha256-SvSliKd1rChPrVC/EUkkZwAE9rgKCSkT9QSOb9Gj2fI="
+  "com/diffplug/spotless#spotless-lib/4.9.0": {
+   "jar": "sha256-kJBhy1A+7QEskhkMHZAXa7on65jVopAG6tFoGlkG8m8=",
+   "module": "sha256-5ev03bdRVVuCANvKHdvU32eoI7dR1b71/s+m2wiZoyw=",
+   "pom": "sha256-ieleUBzLXDxf9VR8iyR3/Clbl34Nj34OULWTrue9sL4="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.4.0": {
-   "jar": "sha256-oHy1L8S4IhcWeW63AyMQakSjMZ7Itk5ugFb+gn+UOLo=",
-   "module": "sha256-lQhXXODePA1p+l+xrTWo2/iQKuoQVe/E0328FjyHMmc=",
-   "pom": "sha256-d0glMskp8EZGF/iXUT/CJNeuMlFeNIKaPO3F5WlH59s="
-  },
-  "com/github/ben-manes#gradle-versions-plugin/0.54.0": {
-   "jar": "sha256-GwK15/qy3AUq4vlHU+5tsezaQoE/dXGycpqURbROpdU=",
-   "module": "sha256-2WoCXAumonbmVKE4UxXPExZ9CN+2uQuwSQo5RTUvmsg=",
-   "pom": "sha256-WX6mffXE8mkYP1y+WZAa2cBuExeLVZHNII2bMwQZ2J8="
-  },
-  "com/github/ben-manes/versions#com.github.ben-manes.versions.gradle.plugin/0.54.0": {
-   "pom": "sha256-o07zaR8ZggeMe8ef2fuJojK3xzxFpYuBEVH+m/dgb+I="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.9.0": {
+   "jar": "sha256-quTS9fpQJs0gJ0xXYP0Be0mSMAMv6E39jkgquZYNN2Y=",
+   "module": "sha256-Rdxah2UCG19mXf3ilysGO5Zgt0tySYdVqUVDQ0PYAOc=",
+   "pom": "sha256-PNYQSZvqWU/zcOUC/g/oAAWXUNpyrGTsPlBnkM0hE0s="
   },
   "com/google/code/gson#gson-parent/2.10.1": {
    "pom": "sha256-QkjgiCQmxhUYI4XWCGw+8yYudplXGJ4pMGKAuFSCuDM="
@@ -60,37 +52,6 @@
    "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
    "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
   },
-  "com/jcraft#jsch.agentproxy.connector-factory/0.0.7": {
-   "jar": "sha256-tXaTDWqCJ2ESM2U1jZAoE1HYjOwt2EWRKHPBaWGE1ss=",
-   "pom": "sha256-lF56Y404MC7i80AGfeiMrtJADpoleZ3ypkxSiT/Bn4c="
-  },
-  "com/jcraft#jsch.agentproxy.core/0.0.7": {
-   "jar": "sha256-xcsh/teP0sWB5AJ25Ci2QH5IAe2wuqH37wwQJdBqOn8=",
-   "pom": "sha256-TqaBg8WkOU9XTdHWEb7NVPuFzcN/JbYksUXoEXbamyQ="
-  },
-  "com/jcraft#jsch.agentproxy.pageant/0.0.7": {
-   "jar": "sha256-YJt7nQCykCE5dURlK2SQRSCcQRZXkGErKw3290yN+yc=",
-   "pom": "sha256-vIcohgnVllCFP/GZEcVWyAU+sOBdvSALJg3GINgdanc="
-  },
-  "com/jcraft#jsch.agentproxy.sshagent/0.0.7": {
-   "jar": "sha256-/QP960AxKEaggnzOGy+Tdz0NHMwTS9uVPfrC0s1EsyE=",
-   "pom": "sha256-6iFoORPB3VDbNhEsiXMIam5gz9lbt527y5t4biN0aes="
-  },
-  "com/jcraft#jsch.agentproxy.svnkit-trilead-ssh2/0.0.7": {
-   "jar": "sha256-0PVPplDvcTAEbddSwc9Gst0fEAljLPgq0KLcbn3eD1c=",
-   "pom": "sha256-u9gSP7yf+LnLoLUUT85XF7m2Ul8CkFzefBY9wwCVLi4="
-  },
-  "com/jcraft#jsch.agentproxy.usocket-jna/0.0.7": {
-   "jar": "sha256-V7gWnEh3pIIKV9+exeUwbRldYz2QZy08wF6odrptSZk=",
-   "pom": "sha256-peH2EtT1ckKV+zhvIDm1RcXukdAY6MeFOoFKfu2WkiM="
-  },
-  "com/jcraft#jsch.agentproxy.usocket-nc/0.0.7": {
-   "jar": "sha256-IxKU9lj7hVwMjQcPwcZU0rgncqzAkujVulPprnF6cJY=",
-   "pom": "sha256-p4RfFCCwRqHcLfSEmmfo4mdxJt5pm688X0vTy3l9q4w="
-  },
-  "com/jcraft#jsch.agentproxy/0.0.7": {
-   "pom": "sha256-SiFwxOx95EbWQ6yuwF/ruLxSwM0PX+rZ9Ib3VRGS0R0="
-  },
   "com/squareup/moshi#moshi-kotlin/1.12.0": {
    "module": "sha256-KnvKZtbM8WhVy1oKp8lRWPaIklomPv5MIEsjclSGH6E=",
    "pom": "sha256-gwdSmAK8nLCHd24CabvdaSBG+kpz8ZDVgUpaj5JmJ24="
@@ -146,111 +107,52 @@
    "module": "sha256-PeUoKbiYIVU06G7aJo2kSf/L+VsYcD2lKdmYgyd0hPc=",
    "pom": "sha256-/BaPqJcZiIc331OurA9JgLP07z5hIeMww2YGHJlrBoA="
   },
-  "com/trilead#trilead-ssh2/1.0.0-build222": {
-   "jar": "sha256-Vj3ED1sX9OIVT6QaFq5/QMxJARvFQAsIcOuvYaR7nCI=",
-   "pom": "sha256-75Gy9XGcmybCOqVFwhjriwuar411/SQENmVQb7m0Gck="
-  },
-  "com/vanniktech#central-portal/0.36.0": {
-   "jar": "sha256-cNofh00Z8B5YtwU09UOd5foXGOK3FpRKgdv9zVGilug=",
-   "module": "sha256-RC1Dhx+ci130DeTZC15WTVa21SlW2K94i3RHfd0+2eE=",
-   "pom": "sha256-LcKW61aJ089lgF3fIWr9+exYZogPSAP25aU9jneZ7w4="
-  },
-  "com/vanniktech#gradle-maven-publish-plugin/0.36.0": {
-   "jar": "sha256-pa1FlEUDO6ppgKXXK6+wGhs+5/mM+VOXoGvA3QzUk3Q=",
-   "module": "sha256-bcNdxXp3tCkMN1q9LkAucNKrhGkUDYuGwxMfvhKbKzU=",
-   "pom": "sha256-lDiqPyVVlncW11It0orX0aMrdzrpi1szPm1YibRcmWo="
-  },
-  "com/vanniktech/maven/publish#com.vanniktech.maven.publish.gradle.plugin/0.36.0": {
-   "pom": "sha256-FZ4gZXzVQCzC6P1dPpjE4HWpx/eY/zrp7eHLhVPlKj0="
-  },
-  "commons-codec#commons-codec/1.20.0": {
-   "jar": "sha256-avZllfn2p7tYzmZRjWiI1AtUfDZtImLwZnbu4ZUo/2Y=",
-   "pom": "sha256-r/ZFxYzUGsUYTZds6O443laU2Zq4dk1u5/FPcOrV+Ys="
-  },
-  "de/regnis/q/sequence#sequence-library/1.0.4": {
-   "jar": "sha256-Uwefbn2LoiSnc4fZt/o+6LNvn0gqLxhr7iNUdNsM0oI=",
-   "pom": "sha256-St7mXSTvSwPtnrv/f77+TpCmkZ1uIGbQh1+s02AREzg="
-  },
-  "dev/equo/ide#solstice/1.8.1": {
-   "jar": "sha256-bluizOgTvh1xzNwuzz5JJxsU5pG/u7GhFM86MOdzsQ0=",
-   "module": "sha256-pnYDnqavCPJXtG4Hwr8VcaRqTUtbnMuGw/yY0H+v6hs=",
-   "pom": "sha256-arSo7K4qu9NrkZ0Lm5+yTBdxSPE+U2TJegxu4Ro/xCY="
-  },
-  "gradle/plugin/net/nemerosa#versioning/3.1.0": {
-   "jar": "sha256-ioN4R3z2FiGi2zTa+E5SUuDss0QHCaelmGE+d8HlXHQ=",
-   "pom": "sha256-44iuHyzRiDIJW7w7Q/jZYIwpDeFkqHXFjoSsUEWlAaE="
-  },
-  "net/i2p/crypto#eddsa/0.3.0": {
-   "jar": "sha256-TdoRINuFZkDb7AQUDtIyQiFaB1/hJ73voNz6KfsxJn0=",
-   "pom": "sha256-trE4eOS66Ldo1+pXMstNZqsvXp/nB8Chp3bN6d5SBRs="
-  },
-  "net/java/dev/jna#jna-platform/5.6.0": {
-   "jar": "sha256-ns6ovysbOZY5OdGLcEZO72DFCP7Ygg+dyroMNVGOq/c=",
-   "pom": "sha256-G+s1y0GE5skGp+Murr2FLdPaCiY5YumRNKuUWDI5Tig="
-  },
-  "net/java/dev/jna#jna/5.6.0": {
-   "jar": "sha256-VVfiNaiqL5dm1dxgnWeUjyqIMsLXls6p7x1svgs7fq8=",
-   "pom": "sha256-X+gbAlWXjyRhbTexBgi3lJil8wc+HZsgONhzaoMfJgg="
-  },
-  "net/java/dev/jna#platform/3.4.0": {
-   "jar": "sha256-6onVCQyDA7pOmgBW5tiiBCnz4CFBHpUL/Z66O25s8Vw=",
-   "pom": "sha256-jwwU9ikSwInYE4YBXnjPIS+elvZ1s7wOUZweLZKqiVA="
+  "com/vanniktech#central-portal/0.37.0": {
+   "jar": "sha256-kwfvmBAa6J+8fOHaGUuOSmFD86UABRAaNMqvAzWTq80=",
+   "module": "sha256-P3kUIJpn7TZNapAUTmdLmaqE/EbMnvTClxHx8xJfmjM=",
+   "pom": "sha256-GUHRn2TZhNi0lask4dv0cnnRjg6MAFGnXObAyJ55fmE="
   },
-  "net/nemerosa/versioning#net.nemerosa.versioning.gradle.plugin/3.1.0": {
-   "pom": "sha256-3Opp7NhR9dPaEyosVQyl4IekS2HrqbjynN2P8fOcVCA="
+  "com/vanniktech#gradle-maven-publish-plugin/0.37.0": {
+   "jar": "sha256-791n0gdCkJR0NgFPsI5z2St1PYjnRQgmUxgJGC2+w+g=",
+   "module": "sha256-I06UPxZEkvX58jEZC+ZrRaIgyQMxEuZBFUSAP0Wj1gg=",
+   "pom": "sha256-4f6Q6tPW4EYwJa7qWAJix4Z69ttwd98WUdJVJu1yloE="
   },
-  "org/ajoberstar/grgit#grgit-core/4.1.1": {
-   "jar": "sha256-xiaqQz1tE/JFvSyGW/RvGqNFdUC/0FqoRHSzoe5MIxk=",
-   "module": "sha256-GA51C4e+Jj7fOkCETQPlZ7XlAuwQnFOUF+PWvFYbI+M=",
-   "pom": "sha256-wkiIc3GeJd21UjYt7lY1OSwWNiCsFWACg9mf094XklM="
+  "com/vanniktech/maven/publish#com.vanniktech.maven.publish.gradle.plugin/0.37.0": {
+   "pom": "sha256-ouTnHN/CnrFsIh8thmnQcIRYh+5uVePTVtukwqKAHA8="
   },
-  "org/antlr#antlr-master/3.4": {
-   "pom": "sha256-AyizHZ8cfwY+N+APYsVsjl0D/qHVcpgsGtjm8YcvDu4="
+  "commons-codec#commons-codec/1.22.0": {
+   "jar": "sha256-0WT+efJiwy2bGKC1stMX0cJ2U9Xpj9K5mMJL+QHHLOQ=",
+   "pom": "sha256-2aVl2Xj6pp0rEZX7HsJ+YPKef+sJr7ha2sePKABo+P4="
   },
-  "org/antlr#antlr-runtime/3.4": {
-   "jar": "sha256-W3z1O3swsDQCP1gDDIFHxDPyvuD+feyPrmvr83CMWmM=",
-   "pom": "sha256-leQDwVx8oMqp7S+Ex1bJsBKT7onbcCzYmFqKOOEf/vo="
+  "dev/equo/ide#solstice/1.8.2": {
+   "jar": "sha256-nslXwJZgBSDcmfN6EEp/TJkNQMLdN17pYOt8bNUMEvM=",
+   "module": "sha256-SrIVTJ83agthp6/i0djQJ+pvOQ08hyzkcKbZgqR+Wv4=",
+   "pom": "sha256-70jsrBwclJAdj/ML8J16CClTQCNnLdXiVyek6Vh+oFM="
   },
-  "org/apache#apache/23": {
-   "pom": "sha256-vBBiTgYj82V3+sVjnKKTbTJA7RUvttjVM6tNJwVDSRw="
-  },
-  "org/apache#apache/35": {
-   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
-  },
-  "org/apache/commons#commons-parent/91": {
-   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
+  "io/github/ben-manes#gradle-versions-plugin/0.61.0": {
+   "jar": "sha256-mJ8+SRowHTvbWPAAas4bbZaErlgqnJQTn/Ts7BAuL0E=",
+   "module": "sha256-G0LzF0nBL+yVnhrcoNx8JhKdSFfDpDpSV+zjbsz/IIs=",
+   "pom": "sha256-VQGnKdnO2QESPQhj8ASaUGhP8L6M3dZeg8ZAdidBSBg="
   },
-  "org/apache/sshd#sshd-common/2.8.0": {
-   "jar": "sha256-gdCmJ0TBSR53vcjLqHh1Z4AvXjQc+6TIXGkAoDPZI1Q=",
-   "pom": "sha256-JIqw3VkR83i95/FxgY0SG63ZaLfcKCzypKOBXBcmT5o="
+  "io/github/ben-manes/versions#io.github.ben-manes.versions.gradle.plugin/0.61.0": {
+   "pom": "sha256-WVYFYj1mllFw0+LCjVqbI3eflzrk+AXy8ztzkBOsp4M="
   },
-  "org/apache/sshd#sshd-core/2.8.0": {
-   "jar": "sha256-LvYvH6+4PLIr8B7tY0u95g4XD1Bd8wzNS9iyUGoZZW4=",
-   "pom": "sha256-tHfcGFRfPCbIKjyFV//KSKgfINyafaCMK1QqSwiTTpE="
+  "org/apache#apache/37": {
+   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
   },
-  "org/apache/sshd#sshd/2.8.0": {
-   "pom": "sha256-iaBghZaN3+jjBCnvUInctxa3DM2EaCfgAoNEP/2hU8k="
+  "org/apache/commons#commons-parent/98": {
+   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/6.1.0.202203080745-r": {
-   "pom": "sha256-3/gbocif/btk7dP/uJ9keXBGV+wpuRxfAdmquDpaS1E="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.7.0.202606012155-r": {
+   "pom": "sha256-S4qHPLaFhEH/MSUDTbVU0leSL7cIIEeVtyAZDW+05iE="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.5.0.202512021534-r": {
-   "pom": "sha256-fjiAaoU2kaSdsW6sg2/mtiYnaUOxCLZ3VKPVx0D7vA4="
+  "org/eclipse/jgit#org.eclipse.jgit/7.7.0.202606012155-r": {
+   "jar": "sha256-onxHjV94vD2VRh8VOmDv3xYjknUCxopFetmplaNcWnw=",
+   "pom": "sha256-owH00aR2nxrSVstU54V6Uq8n59A+UMo8UPTLZDw98SY="
   },
-  "org/eclipse/jgit#org.eclipse.jgit.ui/6.1.0.202203080745-r": {
-   "jar": "sha256-ZbpBDeAaVXUYvVmOgHdALvPiHbe+uE4pcWusEEQwwSM=",
-   "pom": "sha256-3ORYL0xnGsdEd/tP34bKZ8GZ16SgLOxJTjYkbVkQ36A="
-  },
-  "org/eclipse/jgit#org.eclipse.jgit/6.1.0.202203080745-r": {
-   "pom": "sha256-LkpfRlmqrNsmlT0fQR7Co/pJWJuDyMsKfJakUYUh5Tg="
-  },
-  "org/eclipse/jgit#org.eclipse.jgit/7.5.0.202512021534-r": {
-   "jar": "sha256-FZe8eKjYwBFpdtRqlIcqLMKGVnDrpNsLn1GBGzSTbXI=",
-   "pom": "sha256-bJVN/BDxwwG9uiXT1jCfd0eYBDY891VuUei7NxRVXGQ="
-  },
-  "org/eclipse/platform#org.eclipse.osgi/3.24.100": {
-   "jar": "sha256-0g+JIDBZb7wsJdoArNvSdQ93zv1oE2wzo+J5uJSYZ6g=",
-   "pom": "sha256-+U4i9QNmKcxz7AM41+C5wFx2g70TZ4wWa8p/fIfm+oE="
+  "org/eclipse/platform#org.eclipse.osgi/3.24.200": {
+   "jar": "sha256-v+g/zR+gNOuamGs8tuXisY27rLZ+q9qtLaMoBOzYxlo=",
+   "pom": "sha256-sMVs+qxqcAh+RUJXzABLfTb7uYk9vu5N64fGISWGERY="
   },
   "org/gradle/toolchains#foojay-resolver/0.8.0": {
    "jar": "sha256-+Q5pNRY46QueyYSOdZ0hhjWQfAklQRkRUAN7CyLlFAw=",
@@ -264,109 +166,63 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/kotlin#kotlin-bom/2.0.21": {
-   "pom": "sha256-1Ufg3iVCLZY+IsepRPO13pQ8akmClbUtv/49KJXNm+g="
+  "org/jetbrains/kotlin#kotlin-bom/2.4.10": {
+   "pom": "sha256-O6/jfBQqdSfxEHgjrWQ66y84kz2yBZR7n/IdXdMSjow="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/2.0.21": {
-   "jar": "sha256-OtL8rQwJ3cCSLeurRETWEhRLe0Zbdai7dYfiDd+v15k=",
-   "pom": "sha256-Aqt66rA8aPQBAwJuXpwnc2DLw2CBilsuNrmjqdjosEk="
+  "org/jetbrains/kotlin#kotlin-reflect/2.4.10": {
+   "jar": "sha256-JaGu90VNRlSOyq9RAhsOUuOBQaYu11rxJNoQm3MkxOU=",
+   "pom": "sha256-QljwIS9L1y4wR/farOOODeLr/z9+kj6DZDH9j1sZGJ0="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.0.21": {
-   "jar": "sha256-cS9IB2Dt7uSKhDaea+ifarUjdUCLsso74U72Y/cr7jE=",
-   "pom": "sha256-TXE+dTi5Kh15cX6nHPHQI1eoThFFDEbLkuMgee40224="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.4.10": {
+   "jar": "sha256-56j+fKzzucg49rP8sm391B+ERVGjumf9P5WaDZ1cC+8=",
+   "pom": "sha256-kk1NXVO8CbyNA8JiMZ3QG3/YdtQfTP4wlvWFxC/2qkg="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
    "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.0.21": {
-   "jar": "sha256-FcjArLMRSDwGjRaXUBllR0tw39gKx5WA7KOgPPUeSh0=",
-   "pom": "sha256-MQ1tXGVBPjEQuUAr2AdfyuP0vlGdH9kHMTahj+cnvFc="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.4.10": {
+   "jar": "sha256-CDRrf0z7pAwRORYcnzC2gZn0Jc7PO2PeZ4OAY/NKBcc=",
+   "pom": "sha256-O0/XwE1zlcr+fh4d7oSSYb/gPGjQVFlBjLNWBXUM2ic="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.0.21": {
-   "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
-   "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.10": {
+   "jar": "sha256-TsApO8N1FCOyA/HYSTJRxXxC5z62N3prhWDQl0/wpt8=",
+   "module": "sha256-HASpjxIAyHBdAV3wiXchFYnuy8h88cTG0oqSaC/oRG4=",
+   "pom": "sha256-n4HyXpa5GRUzkt7VO9MyFudmJJCc/QgKPtsnjUT8NPA="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.2.0": {
-   "jar": "sha256-ZdEthaO4ZcFg25FHhRcSpksQ2t1osi7qIqlb+KhnDco=",
-   "module": "sha256-pbmP3NnbAX1ULhlyJdzuGNZYpW3h2yzEHhMZbWsXaaQ=",
-   "pom": "sha256-jDyCEAfBNBFVhzm589U4LrgVUds4lc/7iVYeVsD03BY="
-  },
-  "org/junit#junit-bom/5.13.4": {
-   "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
-   "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
-  },
-  "org/lz4#lz4-java/1.4.1": {
-   "jar": "sha256-8O+lzhMY8OPnNPNSONrMRBxlEMtvP+5tHP0+uuFeK+8=",
-   "pom": "sha256-Vig2NEoy0Fbmqt30mLSREhQfpAj0CQ71bIBnP+5ZgUs="
-  },
-  "org/openrewrite#plugin/7.32.2": {
-   "jar": "sha256-FQzvzcf0v0041LcH/W4stXLbixENtZk607DY4VxEBZ4=",
-   "module": "sha256-uZwKbtrtyZhyngrqlU/I82vFxF4+lP7zk6nKls8ONXU=",
-   "pom": "sha256-lxEplWjv98vBd7IdTzDeVDdY7Xbf/B85OOVxmV3XLF0="
-  },
-  "org/openrewrite#rewrite-bom/8.81.6": {
-   "pom": "sha256-TvJDYuygE/mwH4NrDf6muPoPH6me3Uax5zvOYUZqvf8="
-  },
-  "org/openrewrite/rewrite#org.openrewrite.rewrite.gradle.plugin/7.32.2": {
-   "pom": "sha256-Hv7oemImUDYKkDQRDpaRQhyHRIBvZpsi9RLzxoi9kOw="
-  },
-  "org/slf4j#jcl-over-slf4j/1.7.32": {
-   "jar": "sha256-YPO9pZIuORKInMoTEdGyJ3U2EL9gy05ekU6LLqoDJrQ=",
-   "pom": "sha256-XxjqwsVFj/zEAkFWEMO3jkmQAhaL+OyP4u/h3lBqJ1Y="
+  "org/junit#junit-bom/5.14.2": {
+   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
+   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
   },
-  "org/slf4j#slf4j-api/1.7.36": {
-   "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
+  "org/openrewrite#plugin/7.38.0": {
+   "jar": "sha256-EQv0rWjNbR8w/U+OGDJsEtx1c7w/qegxcwOM+Q60wpA=",
+   "module": "sha256-RFc6m3BSzSf0iDUk6w4nonJh1z26LjQNIlmoYJ+b238=",
+   "pom": "sha256-yWWNQSSIYEwRpFsEioZh79nRkAaM0QhFtOIIjug9wTA="
   },
-  "org/slf4j#slf4j-api/2.0.17": {
-   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
-   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
+  "org/openrewrite#rewrite-bom/8.88.0": {
+   "pom": "sha256-e4M7Un9RQlYsb4arBC5yA7Q2R2/T+NGmvPxsJ1z7czM="
   },
-  "org/slf4j#slf4j-bom/2.0.17": {
-   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
+  "org/openrewrite/rewrite#org.openrewrite.rewrite.gradle.plugin/7.38.0": {
+   "pom": "sha256-h+8/F5ugKbFnehhUvU66M8Q5HRRQ1FPTortn0Os4WIE="
   },
-  "org/slf4j#slf4j-parent/1.7.32": {
-   "pom": "sha256-WrNJ0PTHvAjtDvH02ThssZQKL01vFSFQ4W277MC4PHA="
+  "org/slf4j#slf4j-api/2.0.18": {
+   "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
+   "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
   },
-  "org/slf4j#slf4j-parent/1.7.36": {
-   "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
+  "org/slf4j#slf4j-bom/2.0.18": {
+   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
-  "org/slf4j#slf4j-parent/2.0.17": {
-   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
+  "org/slf4j#slf4j-parent/2.0.18": {
+   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
   },
-  "org/sonatype/oss#oss-parent/6": {
-   "pom": "sha256-tDBtE+j1OSRYobMIZvHP8WGz0uaZmojQWe6jkyyKhJk="
-  },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
   },
-  "org/springframework#spring-framework-bom/5.3.11": {
-   "module": "sha256-ZjK2+djzXWen0eEwFGgX3pexeksM12GsFx78EDavKds=",
-   "pom": "sha256-HNBfCB7CrRGtOFn0MMOZbBT8HwDcX+k4js4yWrlGuSo="
-  },
-  "org/testcontainers#testcontainers-bom/1.16.1": {
-   "pom": "sha256-UGG6hMmFNuWmtM4oD7zssA4zXzsExdSEYpFi/LRiR3g="
-  },
-  "org/tmatesoft/sqljet#sqljet/1.1.14": {
-   "jar": "sha256-qFlc0zYu/wjCa5E6PzwZjeZfdzPJk3Wz9JIDWjQfX0U=",
-   "pom": "sha256-aqUr7yL3Q45a79BnJh90yLH6Kk+t5Dp9zj9w6Asp2+8="
-  },
-  "org/tmatesoft/svnkit#svnkit/1.10.6": {
-   "jar": "sha256-xcp91U2EdvJDSxnpMwySbHbifT2bShAsJ8YXzYe25Sg=",
-   "pom": "sha256-bjy3A/VSiur6i7sFRFPjm4YPk/02b9DaV7GEp9PM7Wg="
-  },
   "org/tukaani#xz/1.9": {
    "jar": "sha256-IRswbPxE+Plt86Cj3a91uoxSie7XfWDXL4ibuFX1NeU=",
    "pom": "sha256-CTvhsDMxvOKTLWglw36YJy12Ieap6fuTKJoAJRi43Vo="
-  },
-  "se/patrikerdes#gradle-use-latest-versions-plugin/0.2.19": {
-   "jar": "sha256-f03gD8+KD8Q642k3QCcpcjpMP8s4YAim08J062Ovp4g=",
-   "pom": "sha256-DandyT01O4aikTW/HhUAtMErMAef/ZQBcwSsGiwhaG4="
-  },
-  "se/patrikerdes/use-latest-versions#se.patrikerdes.use-latest-versions.gradle.plugin/0.2.19": {
-   "pom": "sha256-4aWsuOnguyObmkgpxDYxMPZHXBvIuZjLKVsWg3iG554="
   }
  },
  "https://repo.maven.apache.org/maven2": {
@@ -374,9 +230,6 @@
    "jar": "sha256-9pwt46aVwRPRJayAU8kqaAo86dAuolhFCVzy1GJqdmM=",
    "pom": "sha256-WCLfSRg9+SK6Wa53Oi2Mzrhq4eIPQfGYcxMd0YJJT3o="
   },
-  "com/fasterxml#oss-parent/41": {
-   "pom": "sha256-r2UPpN1AC8V2kyC87wjtk4E/NJyr6CE9RprK+72UXYo="
-  },
   "com/fasterxml#oss-parent/43": {
    "pom": "sha256-5VhcwcNwebLjgXqJl5RXNvFYgxhE1Z0OTTpFsnYR+SY="
   },
@@ -401,23 +254,17 @@
   "com/fasterxml#oss-parent/79": {
    "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-base/2.12.5": {
-   "pom": "sha256-gve+rBcKLpw4Z9r5l6ecH+mEwAQb44DRspNQYkEqISk="
-  },
   "com/fasterxml/jackson#jackson-base/2.18.3": {
    "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
   },
   "com/fasterxml/jackson#jackson-base/2.19.1": {
    "pom": "sha256-tzFwCGYicYqn1sGsCpSbZVD5vRSkRnLBo/K457doLhQ="
   },
-  "com/fasterxml/jackson#jackson-base/2.21.1": {
-   "pom": "sha256-YNTrZqAAoz+jfny1HiVQ2r50Z6C4rGCAbX07qXKMzWQ="
+  "com/fasterxml/jackson#jackson-base/2.21.5": {
+   "pom": "sha256-T04r6gD/5XX17AVMB6T7w0wZVdhjXAGj6IATvyxx3v8="
   },
-  "com/fasterxml/jackson#jackson-base/2.21.2": {
-   "pom": "sha256-OMeJjHY7iZH/+9dpRZly4Bdr8MUFxzlRjHD3xX0W7tc="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.12.5": {
-   "pom": "sha256-OsaSx58vsDotQvL/fMrYO3bmgKH5y5L13020+DouyYA="
+  "com/fasterxml/jackson#jackson-base/2.22.1": {
+   "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
   },
   "com/fasterxml/jackson#jackson-bom/2.13.4.20221013": {
    "pom": "sha256-y2P4/5jHzL5THjdkviyR0nW4/P4pcs1nqn8KeBojmjY="
@@ -437,14 +284,17 @@
   "com/fasterxml/jackson#jackson-bom/2.19.2": {
    "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
-  "com/fasterxml/jackson#jackson-bom/2.21.1": {
-   "pom": "sha256-jXx43eEPTQjnKWzvCEzzC3etzqejbiPRUgeT/exj/yg="
-  },
   "com/fasterxml/jackson#jackson-bom/2.21.2": {
    "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
   },
-  "com/fasterxml/jackson#jackson-parent/2.12": {
-   "pom": "sha256-YqocFnmt4J8XPb8bbDLTXFXnWAAjj9XkjxOqQzfAh1s="
+  "com/fasterxml/jackson#jackson-bom/2.21.5": {
+   "pom": "sha256-V/4i3sZZ3gZVNX+tBYLvfIsv5aiQam8f8by70eRVSEY="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.22.0": {
+   "pom": "sha256-Yx1zbVKdGb+iUFTYuaRCZFh72NJEmuisGMcfDvLS8kQ="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.22.1": {
+   "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
   },
   "com/fasterxml/jackson#jackson-parent/2.13": {
    "pom": "sha256-K7qJl4Fyrx7/y00UPQmSGj8wgspNzxIrHe2Yv1WyrVc="
@@ -464,6 +314,9 @@
   "com/fasterxml/jackson#jackson-parent/2.21": {
    "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
+  "com/fasterxml/jackson#jackson-parent/2.22": {
+   "pom": "sha256-fUWn77ad8ge+18xUuHoLsBLxCVLAlVcKJztJSF2g0Sk="
+  },
   "com/fasterxml/jackson/core#jackson-annotations/2.19.1": {
    "module": "sha256-GpQP75txqcrROLbmRlagMsS82A2DieBXDbP478JMftA=",
    "pom": "sha256-19pMaD48eSc1pvS2xxwEF0XisdcDWQNQq5rPSufzyy0="
@@ -473,9 +326,10 @@
    "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
    "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.12.5": {
-   "module": "sha256-q+4Xd6yaLJWc0v7D/bXI4hid0CMYRM4Zciinfe2r7qU=",
-   "pom": "sha256-KOA9N9ygsxWoKSJRow0nyKZ+W5YGM1lYC4Qn7ZF8Fes="
+  "com/fasterxml/jackson/core#jackson-annotations/2.22": {
+   "jar": "sha256-Id21mIB9OlGodnBOuXnZKW4cam9Hqxgm/4jG1qEnotA=",
+   "module": "sha256-PSJwREjpjf1XjF31ZG3QqYrsBAgLCKMkXPi+uKJdy10=",
+   "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
   "com/fasterxml/jackson/core#jackson-core/2.18.3": {
    "module": "sha256-mDbVp/Iba8VNfybeh8izBd3g5PGEsqyJUOmhsd9Hw0A=",
@@ -485,132 +339,145 @@
    "module": "sha256-SZrw5ZPg0uFL2SnjRJnXIqbtT0KxsJ4inrzUgCzsF60=",
    "pom": "sha256-Ciaizbd+H4G9km0juNWGw5XPPYiRkyrXA3D9RhtIfRo="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.21.1": {
-   "jar": "sha256-Ht1fLkncpfjkUZlXwkt7MFC9HH7og5INozz/Ax/x98A=",
-   "module": "sha256-hP6s5gpMeONzf505lQh56H3rfrhw7P6UmjJFC5V3gv0=",
-   "pom": "sha256-Dz+1656JcESawMuY4vjntRPS1OxbGk8C4id45Pe6uNc="
+  "com/fasterxml/jackson/core#jackson-core/2.21.5": {
+   "jar": "sha256-tktYdBYrUDoOWKj3dYJm6N2fkb9J46Wa4LX0dYmiMbc=",
+   "module": "sha256-3hE/RTHe9Q/rEr4E5wdKj3b18+8pDPiGuQCGpOJ0Uw8=",
+   "pom": "sha256-N2IPWbeJFti+VjAcczhNFdVFwOIXQxvG0Seo2IDfQH0="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.21.2": {
-   "jar": "sha256-EuhlWxACZ7RNDxTQGx9QgqUQXmFhdNxDB74adh6SQHs=",
-   "module": "sha256-mO7k69IcgrUmtDiIjgOta245Zvxucizk433UWQ0+Sic=",
-   "pom": "sha256-urDlWZZJzLWrIanPnS5XGS3h5I5tI1JNwlPWL8c8ljQ="
+  "com/fasterxml/jackson/core#jackson-core/2.22.1": {
+   "jar": "sha256-lB/wKbzbk+g9IJzlFsGn+4u6wH0KL6Ei9b8ZSyzXtPQ=",
+   "module": "sha256-2nBmcafpaPNqosDDxCOXdRzkfMlSsmS8KnRG2iddjgs=",
+   "pom": "sha256-NFUcbI1ypKIhX9Bf3PL05pPv+Z5uVGMr1XzyZ0R44pM="
   },
   "com/fasterxml/jackson/core#jackson-databind/2.19.1": {
    "module": "sha256-XvVBTiXAofGXClB66vPoH8vMELeV2/fz8sO74iL0STw=",
    "pom": "sha256-0FgUkLOlW0piD5Dx88rShW5vLYEOTntMrvCANYU5qMA="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.1": {
-   "jar": "sha256-sBHrUgLZ7IieJ/HcvfbGPwanbnoWwKGzDGBI1VbJoo4=",
-   "module": "sha256-N6LHDjuXdNyGqlnQamQn5d51nuOA5m2VK+NLIse5tbM=",
-   "pom": "sha256-vUgX0LkXlK/29LEWtXa/7ckne+LWxlHJVm9VIiLGpVA="
+  "com/fasterxml/jackson/core#jackson-databind/2.21.5": {
+   "jar": "sha256-UHQYwPr9OLKyz7cEUhYw2mE6jkzIOBGVpvQYAXiD4sA=",
+   "module": "sha256-kg4qAhGjH1TS5+Tv/cWA0Cw0Eqb+/bYyqAVOYMR1g4E=",
+   "pom": "sha256-cu7sNq3UbNfRhf7YkmXNuXp/wFzzQTzipZRA7+GCOhI="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.22.1": {
+   "jar": "sha256-fc1+U77B9Wx60ni9HKCEC+vMWV1hzkTWqEOau3W5ZbI=",
+   "module": "sha256-BU8QUBvTY+X9iCI7aoKAEJ+L+gx2EGgeWGadVyC3GrI=",
+   "pom": "sha256-C8j5jHvXIyvJAyT8Y8L1b3rpLe4r8NwwNmn04t6MH2k="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-csv/2.21.5": {
+   "jar": "sha256-sni9IoBQk+Gz4xya1/onc9OsniUNqMtWa9kUM0zFGpY=",
+   "module": "sha256-QqeW7Mdnz86f5WVhSRZQHu+c284bsxhHL2eL8F8dWcY=",
+   "pom": "sha256-1SHE9w2jiR/Il+Ve3IsIq+OQwujk73XtV6a2WZQ9n1I="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.21.2": {
-   "jar": "sha256-jJgvAfFI2AXwqqwjOQESRHV+DffG/4lR8vo/QzuO2Ek=",
-   "module": "sha256-qODdfyv9PgmoyLc0nGEFb96cuGL4ZOvG8jGT5fYIXzg=",
-   "pom": "sha256-z44OzcNfAtoG4n9BV2ALqddknFJy5Na3le8qQvBwomI="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-smile/2.21.5": {
+   "jar": "sha256-GTt6fAwqKmY/gFqCIt/gPOlN4s7gclTIWmluZLEhlPI=",
+   "module": "sha256-PinT7JLOluqeyv/VTbjQxCw2FDZRV2wbZIamDIopEh4=",
+   "pom": "sha256-6KTPTG7EBHC3FaMEVTzPbuo+5fPRWys5cwaFqCZBhYM="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-csv/2.21.2": {
-   "jar": "sha256-aC+MeXfgKkJ0hCa/VJRuMuUuL4C4S2ZCgBqxK9VBNoo=",
-   "module": "sha256-1NZFR8dJevtT0mKa/YFxTXJYnEVp8JRu77aAqKeCDwM=",
-   "pom": "sha256-qJCcwZdmVy1tQ9qUzxOZs8EBXRJqCvW4L4UYAbyzKKA="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-smile/2.22.1": {
+   "jar": "sha256-n6RAg0VxtWRbsKCgRiImIyogmsKICeYiX8sWp/Ysffg=",
+   "module": "sha256-5zwp5wWxSuVwjxvUp4M784h1DM7DgVlWSCQtk/wZIg4=",
+   "pom": "sha256-251DjwT4Kgdd2C7b3DIoVw1gDreV4HUDr+iu0NEEH+Y="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-smile/2.21.2": {
-   "jar": "sha256-/XTGurbdotvIm6t1vlEIhLiTQO5CKithTCzw3N8jyHA=",
-   "module": "sha256-907nDdAZtSy3ORIZLQ40ZdOxxdZwNpv0ljP+QKXoSCE=",
-   "pom": "sha256-0JdO3yEFFI9YxnYcGvXpVpZxSHuqZVqyqtSUuTBq9ow="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.21.5": {
+   "jar": "sha256-h7KmooWprFGzqjOFrKRNOvTafw/1u0X04s9YdT8iTTk=",
+   "module": "sha256-giSx/iNorRFBA9U8YkCzPsqVy2rBP+IculFRxhqIDsA=",
+   "pom": "sha256-rjCA/QyQm0KR1PXAjgUOR9R1lP4yrEqVKhrLuMwd17o="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.21.2": {
-   "jar": "sha256-GCefSfcvq94DCpGrzg0rpd0msHejbT7RmCGOSI0tfW4=",
-   "module": "sha256-3m9iVDZj2qRIXGbT4PW8xX+tt7aIMcpemHh253Sd/Mw=",
-   "pom": "sha256-OnUdOjyurrLjxdCkAzWx8em5tR5OG7usgEGJUxI9Oxc="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.5": {
+   "jar": "sha256-wmFDrFUD/VRb1ekGP0WiSZvomXFVmHXkfMho75NZ0Qs=",
+   "module": "sha256-vt0uMLCLU+l7ZFxEgg6r4Lw0hdweEhzK8oRVNiobX7o=",
+   "pom": "sha256-pcVAEOZRk1PLU4rPBUcLfPIGkRNxYvgIAAK6jUodjhI="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.1": {
-   "jar": "sha256-XJT6VdS5O9Tqmsbyz0ko/1CCLRxD5SHnFdOr8jAxoG0=",
-   "module": "sha256-bNi1yDkDQ3xcbsxUInLMK/FZU518pwTxMUEzFhRyiFk=",
-   "pom": "sha256-6tuelFBSKzAEqh14/1aYG9Ds/QV2hq1hLR4oH0145nA="
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.1": {
+   "jar": "sha256-zDoOVAeRqaHLzXWEdnuEVy/9oLcoI4VlWPR96mmujtE=",
+   "module": "sha256-9BhDAoPmesN0h+Ny16vC+952P+OeAK06Y+hkQ1bRpG4=",
+   "pom": "sha256-SDRavJ9jg35z7wr4MZOyaOBdHA5j4pNP3L144m6JMv8="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.2": {
-   "jar": "sha256-0lVRgS+gwU83yrqpQB5j6tzqQs42MRGDr1Yi1byKG8c=",
-   "module": "sha256-Nbv6GN5I02+t9tOAcCICiJ27gVOEFFHTiTs/tZhUkCQ=",
-   "pom": "sha256-sUrUxGmsJiW4G4TTD/2hSKF0QiUI+DfHIbgIDfqfkYI="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.21.5": {
+   "pom": "sha256-Ygh0HfGqg0/CsHgiPx26cuS2AnpY6vqYFvvGPH56Xq4="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.21.2": {
-   "pom": "sha256-L7RDvIodHK0qXwJt8yz32s3VelVaVC/C5D8PMzC62G0="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.22.1": {
+   "pom": "sha256-suIjf6Sd89ODZlI0y30DqN3VzO8pw15zHyTAzvX6p4E="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.1": {
-   "pom": "sha256-/Evp2+ObbeFuOX8OT27t3OgZYwU4ls/q1cXGbhvx/w0="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.5": {
+   "pom": "sha256-S0Hyl4NxwA3DoZo8O5y1tIodakF/HHo/04OzPDMQeRE="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.2": {
-   "pom": "sha256-Z6nrQDTygtv09Ht5iBKUG+OJxgFLCdz02MJMp42fPpU="
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.1": {
+   "pom": "sha256-gWgEG1ExNxbE/aqgRjdrDv7nixxCznOipdHEr4oboLY="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.21.2": {
-   "jar": "sha256-5YG78/xWItFrVzZt1B4Q/FaSH7ICh53i70h/h92bMOc=",
-   "module": "sha256-MkCHqNbUxkhBqe1R7t3lhw8xQnR2wG1QGxTWcRjSZb4=",
-   "pom": "sha256-kS6F4iGHClCQbJcISkQrJTwJfpbZ8y/Xwk7/XOyAxCs="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.21.5": {
+   "jar": "sha256-yLGg0U/7P4+KHxgoVsiAOj7h18Guto3+4I8i2TTOEI8=",
+   "module": "sha256-JC0kd74WkJP03O+R+AW/Tm6qvq6bFi0VC0PGZ4s6vwA=",
+   "pom": "sha256-uC46UfeC+aNYhqXyCj6Wa8ZuHzl6drivM+6+/SjRjUU="
   },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.3": {
    "module": "sha256-Kt37kDio5g8OlWOZLC3sdYpQxDvH8ECVnYXbbp1o04w=",
    "pom": "sha256-LIA9pFO2CM4OQ6FscvAaWf5Dg++oV6jxszQhc2bqJk0="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.1": {
-   "jar": "sha256-TWM3iwprU3M/CG69MBAjuiEbk4fkF71YSlQAMgzQi40=",
-   "module": "sha256-gl9IVd1UnY/LbS6pPZd6kdBfjF+70xV/P0P9Iyi7dh4=",
-   "pom": "sha256-dMXOjKDqCO8xnVps5iQk39nLk9rcAe+YF4c/t/Zpm64="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.5": {
+   "jar": "sha256-6UH5cY0WpklhTLBnEd4G2jRyKv/5zuC3cl/FMYY4MEw=",
+   "module": "sha256-sHkfYRkFFK8zZmAKR0DEmpI6w8fiPchZC9w11wwV5Kw=",
+   "pom": "sha256-jFvmbIvyBblO0PRTTZKlmG/oig/TrtEhJmVXMBAN/xo="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.2": {
-   "jar": "sha256-oIPVfNHEoo/vzGvQcXQHeet/wcIqPBtARRtUd8RD8C8=",
-   "module": "sha256-OWVxUJp9tlv6x3emWatjRdujgYbax/yrWuizVVOYy94=",
-   "pom": "sha256-0Fd4iCjfgV6Y4BjJsAQBoR4boyctNNmEdqc2rG2X734="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.1": {
+   "jar": "sha256-hdpFt+XlZUGJY/+PDcsYQ2WwVXwVRokz9DGN3lw86EU=",
+   "module": "sha256-Nnh3PCeslU+rY6R5QpXaaTWizdoLG3QOU9V2I/pbjH4=",
+   "pom": "sha256-/hm0kL71yB/Zub/4wPgIh0fW9YaAzv9LsiiECjNCjKk="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.21.1": {
-   "jar": "sha256-GNeO1QQ1YV1xwW4VbtCNBDd2CCll2gu+uPeJhmNMZmU=",
-   "module": "sha256-pwoRJRh7vGtL74iGcyNM8Kk5S52p4j5JUFq1MwmimMA=",
-   "pom": "sha256-IgwXgQsW98q8xmLziifwpy1v/355fz4piMXuby4A4/s="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.22.1": {
+   "jar": "sha256-e583FpytBzO08+K64TXwqL0BsiWD87K0dt9DS80z5TQ=",
+   "module": "sha256-H5YXvZWkcphcOGwZNe/b9FxZ0lpBSrs+0LIngaqLCoQ=",
+   "pom": "sha256-1rwy0II4TGd/VXSGeOMk4FoWvKX5hZS+AoYiGKuL9eI="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.21.1": {
-   "jar": "sha256-q3oa8ekmH0mDVveOkPOdoo/1eeaq3nEKFgw1YSLtNWM=",
-   "module": "sha256-31frV4bwHW62Q4LYNR3pPhyUeTeXrQoe03L1d/wJOo8=",
-   "pom": "sha256-ftRXL7MBHucfe+CJ3DB0qdAulgO+/A1yo3/5+y4nN4g="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.22.1": {
+   "jar": "sha256-LXZLgqiowq+3ojJ36wrSXJAJvaohkCVSHX6E+g/f1K0=",
+   "module": "sha256-w3sH04gmrLK0Cf4MGtAM/Vl2bcYUtweE8S8mct0NJ2U=",
+   "pom": "sha256-m7wFKZkhLQa4lRB69lBuT0XfNhY4tbcDPABFhVwx02Q="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.21.1": {
-   "pom": "sha256-Ewlc9+HBs0sffD7J/GMpMcRDxzA0nfUZrlr2NKmctk8="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.22.1": {
+   "pom": "sha256-ovW5so5iP9R9huBTvGJiAL1XAUBAfdcXLbMM0CFKYi0="
   },
   "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.19.1": {
    "module": "sha256-hG4dNpaScxDoCFyMS4q7MnZktflKTJkW2k39jUklj/c=",
    "pom": "sha256-CnvXqaEln/hnJ4V6SZU8zv4uXQeSjijpbOfaDddt7Ss="
   },
-  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.21.1": {
-   "jar": "sha256-2Fn8VKVFeFIfq4dYFekMT7k9VHrxwwMR2tXrc2PkqDc=",
-   "module": "sha256-xnHMp9cRoWljA1jXcmFmjPuJxGzX3K+IP47eSNMnsSY=",
-   "pom": "sha256-UOyLNTE2r51JEYqXWo8iaGQVvokHlwtjOnWdE5lpthY="
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.22.1": {
+   "jar": "sha256-UUZXICDlNfIvxXJWPuWsdYp9JeaS6W60Rb1TdgXUzmk=",
+   "module": "sha256-uejotTdK9EYoqNK/PCmS1hHZl1kn5As6RYXL8xhoV2U=",
+   "pom": "sha256-0REbllQi+h9TXIVx/NfBq6ZMjuBxfaVbDt2v/8QHsjk="
   },
-  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.21.2": {
-   "jar": "sha256-4M8Wro+JsWcwzixWCR8ZVoL6EDaILACJpUnVTzpty2c=",
-   "module": "sha256-GaK/MxNsW2gpKueprtbrzJ1bOFJrQPcNk600SApQ6DI=",
-   "pom": "sha256-/hzkIDxzyvb9TJpVo/vdmWAQGHSxdB3V/uRkN7jJdPc="
+  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.21.5": {
+   "jar": "sha256-eVrD6jsqwLkXIrFOCjzsSBYWMFP7pGmll0uxs/9eOug=",
+   "module": "sha256-rSLg0EchgVM3GPCAyp15SWdY/wRKn+Rff7WMhwtSKpU=",
+   "pom": "sha256-YIPUjPoshe783eF5nFve+e90GbRYWYpe4U1/osxH7Ck="
   },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.21.2": {
-   "jar": "sha256-HxxESb3hd3jp6FcWZzY5I0J7EIYiYip9IyBqRlWGhk4=",
-   "module": "sha256-/ZJM7XMPpGmVonQ/4+vrH4Crcs+Ae1biPbXVIY5WgMo=",
-   "pom": "sha256-LM1FHM3zlG4bcxD0QsQXdhAyD+rOHMk762rqO+/3Zrw="
+  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.21.5": {
+   "jar": "sha256-h9ofdtI4Zfh990BljpbpBv1Cnl3zqPlJVRlV1tu1Epw=",
+   "module": "sha256-Fof9OSdTN3QZVW0VXj3qTQWcj3rolyY/cX1aalCdwlk=",
+   "pom": "sha256-2SEXsbKUsWrl1jhNmbqZj1CnAj08xYTghShmwrmQPME="
+  },
+  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.22.1": {
+   "jar": "sha256-3DRBEP7Zd5vuVCkQRNHSCbrDHOmET1saIXzka9dIkfk=",
+   "module": "sha256-O4QG/Ljx1UH9+CUzptGWyKjJCCYJNEzwhA9ot9VY3Xs=",
+   "pom": "sha256-s0LmWTw8t40Id01WlJpvlZhFguaHium9wBobjVihX28="
   },
   "com/fasterxml/jackson/module#jackson-modules-base/2.19.1": {
    "pom": "sha256-uyZ0KcR5L6jp8JcSsoxGbRtN5eIBrOXih8ET+KaWM0Y="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.21.1": {
-   "pom": "sha256-ITty+ZmSZYCcgOT4qIzt3H6PTPyx0GaKbGlQDe7rxZE="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.21.5": {
+   "pom": "sha256-jtsH9sVH3ANTxb5UK6GxtEeRXpI5ARdMizYH+1Q7bWQ="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.21.2": {
-   "pom": "sha256-qVLG+eo23+odRjGC1fBqdFLbZ1Hcso/BrdN0ir/6WN4="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.22.1": {
+   "pom": "sha256-I/4aRDPfBXDLP8bg/IZjbmI+W3s82J+00amwMu7flNI="
   },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.18.3": {
    "pom": "sha256-rehezbxjw22XyQcnNfQfeUGO+K0EA755gtr/9BxfruM="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.1": {
-   "pom": "sha256-gN/cby92+kwGXhHcdFMaAkRyRfFBWzoScCgf/NjJK1o="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.5": {
+   "pom": "sha256-OBg4tfHp+pnIJ1ar68DM0gvH2TdQEXzp0WxKdQ4eZsU="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.2": {
-   "pom": "sha256-T0KMISebw0vUTVHCeWdB53r9f523/0qTGkPHsBocRZU="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.1": {
+   "pom": "sha256-okGiHVaPw6pOwsRuyZ46Yis2ZdjY6dgXCZKtHGkx6W8="
   },
   "com/fasterxml/woodstox#woodstox-core/7.1.1": {
    "jar": "sha256-ArnQIunUdwT/inqFmg2/07KIKoMR63/x4YD3YMzaJxI=",
@@ -625,95 +492,95 @@
    "jar": "sha256-unNOHoTAnWFa9qCdMwNLTwRC+Hct7BIO+zdthqVlrhU=",
    "pom": "sha256-5LtUdTw2onoOXXAVSlA0/t2P6sQoIpUDS/1IPWx6rng="
   },
-  "com/google/api#api-common/2.63.0": {
-   "jar": "sha256-yfXRLgnTQUN4N9SgRRuttxCcz2Si/j6PuBv5NlzyQ6k=",
-   "pom": "sha256-pvcM94/H2ZCkxRwsM9XWOvXHMhtvc7erFClQrJ5Ba00="
+  "com/google/api#api-common/2.67.0": {
+   "jar": "sha256-WYz5afttExCfy5LU857i3AV3wlORFxPjis1cQpXBY8U=",
+   "pom": "sha256-vCAy1DIaBwx6brXuUwozdbvIBRHocRejF/atmYXApOg="
   },
-  "com/google/api#gapic-generator-java-bom/2.72.0": {
-   "pom": "sha256-sY12lkVbPQzZEXOcQpMwluatvtBKioZOkBsVITK7upk="
+  "com/google/api#gapic-generator-java-bom/2.76.0": {
+   "pom": "sha256-l1rKoWvawn3Jztiwp8DkjOPWKmAWDMd4w4GmeCh7Dms="
   },
-  "com/google/api#gapic-generator-java-pom-parent/2.72.0": {
-   "pom": "sha256-xax/GoGTaJJFBdSiMM/MLnv78lwgRqorjonMgrPAYTo="
+  "com/google/api#gapic-generator-java-pom-parent/2.76.0": {
+   "pom": "sha256-Bf2kc7zhY15iiX0RWedoiwgRVaIsUGdjuoTevPtvl0s="
   },
-  "com/google/api#gax-bom/2.80.0": {
-   "pom": "sha256-FIGmSUGFHrY1fWf3KxxcewLcTXLSoJb9vsTqfIPPb7w="
+  "com/google/api#gax-bom/2.84.0": {
+   "pom": "sha256-0neszmUFwHF6LlPYuPjVqydHTRsmqcTx3VAaxA0bn4o="
   },
-  "com/google/api#gax-grpc/2.80.0": {
-   "jar": "sha256-wjvfTkzF5npRabvHRoDJWztFh46V3tHNqMXQ0c2dQ68=",
-   "pom": "sha256-iYMbk80o2dJRI88FlmgYgMpNJk4BhH2d7/6oXuOYs/w="
+  "com/google/api#gax-grpc/2.84.0": {
+   "jar": "sha256-7KrOp3ICEHg5+KoR3kMkY84rAwtBe6H3kXBsRxlLk1o=",
+   "pom": "sha256-HpO7/SH1/TFEzN68IG5RV0eRxzHdJcjmqBhtzZwElYs="
   },
-  "com/google/api#gax-httpjson/2.80.0": {
-   "jar": "sha256-kyVR8kf7XlwQq+q6HQeiIx8UTvDeY4Q+jRldw7qnOt4=",
-   "pom": "sha256-dddDs6lBjXz5spkdjWZLrs/DtkG4caE9QlSDIPOYues="
+  "com/google/api#gax-httpjson/2.84.0": {
+   "jar": "sha256-tLEBaD4XX9AMKtqOGlpDSEAs6VaNISXO4TnjWbuPdEU=",
+   "pom": "sha256-7vmqsy2ok0Q8YAyYsI6rUKBVGRIvz/c8BfTnOM4Ce5U="
   },
-  "com/google/api#gax-parent/2.80.0": {
-   "pom": "sha256-K3tZZ62+ReT9D5p91GqpBBowJf7MJ+kKKsnR9TkHDyY="
+  "com/google/api#gax-parent/2.84.0": {
+   "pom": "sha256-xLjPYbKb0lNLgRQRIizIFV7TDS9RnSf1JpRYKsPlaks="
   },
-  "com/google/api#gax/2.80.0": {
-   "jar": "sha256-6tYKkNfNqHr6QmvSR+NYWPxpGPcnNKgrVXer8swKLak=",
-   "pom": "sha256-U/CuCZ6h1VjvvSmcgq2Ojo0D8ow6uFEU3aux4Wpja+U="
+  "com/google/api#gax/2.84.0": {
+   "jar": "sha256-urGGclBUf87ChIkDBsu0U0FG+uTNw118l8Syfa93eC4=",
+   "pom": "sha256-Ym3GMfGeDXxk3WhxNRBFhB/e/g3nYTowYWpgPHkiGl4="
   },
-  "com/google/api-client#google-api-client-appengine/2.9.0": {
-   "jar": "sha256-oidSwvRJQqzJB5yoe6Ng4rxBTgVLJoxTm1aVNlEqagY=",
-   "pom": "sha256-vdYkuedmWPH6e2BzGZKSZaq3pgdR2MPfpXaCH9bQDwg="
+  "com/google/api-client#google-api-client-appengine/2.9.1": {
+   "jar": "sha256-fkNWY3r/N8CLK6ykLVQ/h28j4U6kGkQnXR0SOy4q/ws=",
+   "pom": "sha256-pvUJN+jlIXC3upNjDT7GNKBdX17hJKBxpyYzURbnIsM="
   },
   "com/google/api-client#google-api-client-bom/2.7.2": {
    "pom": "sha256-o5uDySbr9qL5GIOI3FQpvHQcs90QFld1UyBnGD99M6w="
   },
-  "com/google/api-client#google-api-client-parent/2.9.0": {
-   "pom": "sha256-GwDMzYhN83uJVRy21pT2fqfLFAGCO6cODssVekUeQ9E="
+  "com/google/api-client#google-api-client-parent/2.9.1": {
+   "pom": "sha256-8iG0/7MR3ObotvoNuuIb4nMnMB4kwJW6QE3E7dSqf2I="
   },
-  "com/google/api-client#google-api-client-servlet/2.9.0": {
-   "jar": "sha256-+1yonbgyH9gRAGaH4XaNO1wnqZz8xGlxjtF0+E6arjg=",
-   "pom": "sha256-VPvrR2K9OlsSX4CZK7uJ1KNgWmuOLLDl4vhh7+r5rxw="
+  "com/google/api-client#google-api-client-servlet/2.9.1": {
+   "jar": "sha256-ff6ztN09eM7+Z9qpEWvng/MkARNBDMDrA0bKlqyd0ag=",
+   "pom": "sha256-uoXoGbqTQQihj39gcAHK1EFlgAhn17Y91OUvQMOdkUY="
   },
-  "com/google/api-client#google-api-client/2.9.0": {
-   "jar": "sha256-RhN3pckE6OTgCRzRtHUrye9YtyI9YIiG2WQkNtSyEnM=",
-   "pom": "sha256-26WuIKcu/3kVtBkdrj29yL9Ou6wBwt0q2AjsCgjiIW8="
+  "com/google/api-client#google-api-client/2.9.1": {
+   "jar": "sha256-XCsPm7ZOFstslwingveLLjA8harPlvcWkinxOMIMr5Q=",
+   "pom": "sha256-GqGkM3rpdJ1CC0gIjL1jLX4iZNUn1z1O6n28iJ0vVh4="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1/3.28.0": {
-   "jar": "sha256-KeRS/2dLYDyaFa9D4GBwow/l4VCNVZa4v0cB3wd66u8=",
-   "pom": "sha256-5nc/3c/RmBQV/zYtAUyYQhTTaSRMVkSIrP8dwXHikuI="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1/3.32.0": {
+   "jar": "sha256-1t4GNwJSATipqyf76Nd82fHOSBxBKvysvrV+Rqwsp0s=",
+   "pom": "sha256-tVg6wuiCY2jeYLxYqmOiLi34Xk0K33+VNnl7vmF2vwE="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta1/0.200.0": {
-   "jar": "sha256-93ncZyJGESfAOB0NTmIjZYo8+sSOv7kY3Z3mfTp0Hoc=",
-   "pom": "sha256-neYLlKScm1mlV8zzEEfaMKGiJT4tqodpXuf4ziRbo30="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta1/3.32.0": {
+   "jar": "sha256-8SwC43jRCOuCmlLnmJJE5EhF8k/RZ2TfpNI6qDUisKk=",
+   "pom": "sha256-QZw5MURpxubQkRDZlor7X4kB99zp1vSI6OeeAupe7mM="
   },
-  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta2/0.200.0": {
-   "jar": "sha256-J5OXnxJULuDe6YrC3OhpKDaWVFSohZAnQ8Ahk/G4jio=",
-   "pom": "sha256-RvQND2gKojLnpgVogu8UaGJflf+KJY3CLvXmfKsIBps="
+  "com/google/api/grpc#grpc-google-cloud-bigquerystorage-v1beta2/3.32.0": {
+   "jar": "sha256-AeNwwnCW6qZBNnY3TAVIsMf5cRImTyO4LjaN5CIbM2M=",
+   "pom": "sha256-MfiLMkZzOrAYURYyCpldchTHXX5mOdAjoW3KsGpslLs="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1/3.28.0": {
-   "jar": "sha256-PiB3p2cbynwQpJsv12OJXvDbHOQHzOjpInMJPEu7uDg=",
-   "pom": "sha256-0ep61VmalKcSorXeP3PfgQfJgQt/agWF8KLFJ9vipeY="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1/3.32.0": {
+   "jar": "sha256-0DjI8q0Ux3en2/5fxIup3TjjdIsH+PwbMnt+ya+VJWs=",
+   "pom": "sha256-wbHcTxKmQ83gWDK61rm7ari0yEwO7peorAS9PknQghE="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1alpha/3.28.0": {
-   "jar": "sha256-47M5V/+U6wFzyVoWhfOW+LUU3A09+j4oYIH6EI+tvUU=",
-   "pom": "sha256-s/bP2lwY5YTiKv247BAbl2FGA1LaJikRSKBEa1fKphU="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1alpha/3.32.0": {
+   "jar": "sha256-jhJJjsq641I6M3F+8OyLojbssc3n07gx2a1viYxKc00=",
+   "pom": "sha256-mCBq+xOFS6zLi/HniiShhntKkFjsmAdeZ3F/AkrvN74="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta/3.28.0": {
-   "jar": "sha256-+9a/bL5U7aRZjH8KlHMHpMeCpzc4NT+lowFYryIttF4=",
-   "pom": "sha256-uqPDlW4J4HqWyOTp6aRyJ7I/3lS6JJNaxusyVJV5nZc="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta/3.32.0": {
+   "jar": "sha256-sS9I2idXmTqvPUa2cPwz28OmoywjBpOkmehNMPLoyNM=",
+   "pom": "sha256-kjGqPjxozt/7y3r5mpTRFrQYmVFqxkvrxDzka9CuafE="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta1/0.200.0": {
-   "jar": "sha256-/YjJ9WVjI8gD2EHA24bqjFpLxGOgTWAybrut/tkLAl4=",
-   "pom": "sha256-3ukGwdvZpyBLc7Uljxvx401yxFngRHVBIualKk77t+g="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta1/3.32.0": {
+   "jar": "sha256-Xjz8Ys7HWv9Cu+iG29d++7vBP/zmOflWWDFwJltusdg=",
+   "pom": "sha256-LrIvocElAQoh2HDUMFd848JT2e/v9sQwydzhXcSOiV4="
   },
-  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta2/0.200.0": {
-   "jar": "sha256-7XhrdoaZQRQP9zrYqU5NqxwWzfA65Wh/1oFYDygFwqc=",
-   "pom": "sha256-u95d1piREwwJ0e/RgHS9zI5zll5CTa9o7ocp4480ZME="
+  "com/google/api/grpc#proto-google-cloud-bigquerystorage-v1beta2/3.32.0": {
+   "jar": "sha256-C39FZgR/XzOLyTrPEj9pWQ62KjcSMApQZMhtCdyfsyE=",
+   "pom": "sha256-nEJOWlLDyChh+G/NW+90kXk1d81rA6KcbgE8V8DgeAE="
   },
-  "com/google/api/grpc#proto-google-common-protos/2.71.0": {
-   "jar": "sha256-9tHGKBtEyTv1pDwmh91rcBHBU5ntsu3InRJIxDef6kI=",
-   "pom": "sha256-Sp57j5lQJRIbNAFh1rOXaPFr9LHiAMtY6NjEvndWuCc="
+  "com/google/api/grpc#proto-google-common-protos/2.75.0": {
+   "jar": "sha256-++yQ12mA783P2StX2HmZxEjyHLFfNUb8iF+1+I4aJfI=",
+   "pom": "sha256-oSQCEHIS0s/ibRqxvMa+E/CJ9bnm7ObcQmU/qmqy9ng="
   },
-  "com/google/api/grpc#proto-google-iam-v1/1.66.0": {
-   "jar": "sha256-JCr39LGmhpDIuOsXwz9MvF5cOcjnIhFFxlcL5GPoBCY=",
-   "pom": "sha256-8SF5l4qbnjtOgDwbP/keS/tve6rrvNtrdO1PcJamTTs="
+  "com/google/api/grpc#proto-google-iam-v1/1.70.0": {
+   "jar": "sha256-pD93caXn9HUwRK9/vrOlLQ33Q3lT84kV4HPXitdrH0I=",
+   "pom": "sha256-ksbVm+dVn4Y3FBZvsq2WvXzss3aOjHD2jXXit+PPCGw="
   },
-  "com/google/apis#google-api-services-bigquery/v2-rev20251012-2.0.0": {
-   "jar": "sha256-qy5pb1JteP0tlYFTO9VXzCxVoPX95HYi6PFYzA1dVD8=",
-   "pom": "sha256-svHdJJ9ucY98IWJ1QcintgHUQEeQRDwcz+nlLLlDwQg="
+  "com/google/apis#google-api-services-bigquery/v2-rev20260731-2.0.0": {
+   "jar": "sha256-+P7op6L9YuasKElDw4mTmA1BEyUNdwJDxM6qw0QdWEk=",
+   "pom": "sha256-w6LcVZNU7oxNsQW4YBvmuSd0fHQrrYpFHLt9LoUKKl0="
   },
   "com/google/apis#google-api-services-sheets/v4-rev20260213-2.0.0": {
    "jar": "sha256-riPMDgwoIeUm7aaQCRkULe+B7PhT2ol0vPT2prGwNhI=",
@@ -722,16 +589,16 @@
   "com/google/auth#google-auth-library-bom/1.30.0": {
    "pom": "sha256-mSCzPghCOTmuWu2116O+wBWYvyZkSti6bnul2ov3ajY="
   },
-  "com/google/auth#google-auth-library-credentials/1.47.0": {
-   "jar": "sha256-fGq8vZa1H3Dk1ZBE3qbM6HOlJ8qrjQjTmg2j9PWFqp8=",
-   "pom": "sha256-WIm5FeYi9WBpFue8SMFFiaxN6XatsbVdUZBEJ7Yhw4E="
+  "com/google/auth#google-auth-library-credentials/1.51.0": {
+   "jar": "sha256-vOZcptaJhVqI7y1FJU+PVB0m15NHJZPl+QbcrwUnTbE=",
+   "pom": "sha256-mNzCy7YiM4dbDAjhO8fggd6oPK+tvJI9fGHWh6pkxUU="
   },
-  "com/google/auth#google-auth-library-oauth2-http/1.47.0": {
-   "jar": "sha256-nQIECDRBlC3xLHKU703x//Xt54SmUsE4tslQF5BAbp4=",
-   "pom": "sha256-kbqgJmtyKMVR586UJ/VF46UBDILLlXlmftsM6XxdWug="
+  "com/google/auth#google-auth-library-oauth2-http/1.51.0": {
+   "jar": "sha256-o3CotuD3Tv9S1RkC1h+UDb3XcrJVE/XnOXCrcQMWJMY=",
+   "pom": "sha256-AOuJK9OIt/28zzVcoHrHYnjXpXbSX1kRY7aw7EhkJMk="
   },
-  "com/google/auth#google-auth-library-parent/1.47.0": {
-   "pom": "sha256-QEonKD8kn8p4IK98O9EUJ2YINVWkZEitQFb4AB1S714="
+  "com/google/auth#google-auth-library-parent/1.51.0": {
+   "pom": "sha256-uYa5KgCEI4KwfclvJK5rYIYymWJ70SsC1ggQlGakhyk="
   },
   "com/google/auto/value#auto-value-annotations/1.11.0": {
    "jar": "sha256-WgVc5CVTM7M0bhqHA9pb+P8ElTIob9zTFxLWJKvhEd0=",
@@ -740,36 +607,39 @@
   "com/google/auto/value#auto-value-parent/1.11.0": {
    "pom": "sha256-Wg0dcYVS6KRdzOASjRtrliP6lxqCzSRXUyM7pyCMsp0="
   },
-  "com/google/cloud#first-party-dependencies/3.62.0": {
-   "pom": "sha256-lJN8n0kh1RoazDsQYpOew8ZJEe35a5Nv1DLhX3++i0w="
+  "com/google/cloud#first-party-dependencies/3.66.0": {
+   "pom": "sha256-r555cK1XtylNRNBcVtzxVYBQ+RdHry0fJ5yXJE+Fuk8="
   },
-  "com/google/cloud#google-cloud-bigquery/2.66.0": {
-   "jar": "sha256-zLWJN/TiDsE8/1Hz2hxvITiO0S+UGDoNYyVUtLAKOac=",
-   "pom": "sha256-DH9kdpuX2HxumvUUvB/IlDuICN0FrPqGjDjhbYKhe0E="
+  "com/google/cloud#google-cloud-bigquery/2.70.0": {
+   "jar": "sha256-vlEJOToqvsHEYybzQQANlBv8584FAkKD8fPzef5c0p4=",
+   "pom": "sha256-f9sZHJ8S89w3K1BwfiI5zlkMw4rRPwT4XnJiFcI3s/w="
   },
-  "com/google/cloud#google-cloud-bigquerystorage/3.28.0": {
-   "jar": "sha256-4EJVe2qjkCT7jGSvR+DdpCtnLEERpYS03UHiHRzxE1E=",
-   "pom": "sha256-3rwVcwZIAKTQabAvaMkrGueiJn5BQrYJkXFqSP59h7c="
+  "com/google/cloud#google-cloud-bigquerystorage/3.32.0": {
+   "jar": "sha256-bUkVM8fnKfBdbKkLadaPkkJqvTyQrODrEYjU4xKFDYg=",
+   "pom": "sha256-ZHE+fQAy/vfoRwH0PRKon5z1yKikQxsi68F9iArVUwI="
   },
-  "com/google/cloud#google-cloud-core-bom/2.70.0": {
-   "pom": "sha256-JW9N5AEIHnHjbI6a/pK0vbn74dMSMdl1C5WiOIG/Kho="
+  "com/google/cloud#google-cloud-core-bom/2.74.0": {
+   "pom": "sha256-wJ0OlnTVI6CwTXwNnV0FzxbotBdkWntotyElop+OcCs="
   },
-  "com/google/cloud#google-cloud-core-http/2.70.0": {
-   "jar": "sha256-cE/KDrpa4+TCNpP/oqmxRZLCvOaawUjqnYmjL9dRMl0=",
-   "pom": "sha256-nI1dbPWBu5hZCy8SrlP8o/DtpvM1zWHi1fkuFxTgknU="
+  "com/google/cloud#google-cloud-core-http/2.74.0": {
+   "jar": "sha256-2u2RVeG9iwA1qHElsx6zPJgIc5c/SpRkTi78FPu0uHA=",
+   "pom": "sha256-yveA3nkPa62w79ch7t+IEtZa2Ab3daKfdPBEArnUnU8="
   },
-  "com/google/cloud#google-cloud-core-parent/2.70.0": {
-   "pom": "sha256-0UjXRZB8YFm5jPNKmY1sruCgFr7FL6bY6/1nzg5mALA="
+  "com/google/cloud#google-cloud-core-parent/2.74.0": {
+   "pom": "sha256-Z9EoHUa6LFEmR/isJpA9Cr1mmqzP1HyReP67Bd4jAmc="
   },
-  "com/google/cloud#google-cloud-core/2.70.0": {
-   "jar": "sha256-6utnHokzRrCgTbBIbhQnG+bIbrHDJarwSVw/ZboR5sY=",
-   "pom": "sha256-CaAVM3txg7t0k3Dkdnkv7StUqhyxi5tSfeZG19c/nFw="
+  "com/google/cloud#google-cloud-core/2.74.0": {
+   "jar": "sha256-x9ywj6SeMzSXmh1Au/8C/QUEMiBb3gS8dtI/m7iYTEs=",
+   "pom": "sha256-tSoBx/cAEELOh8I2suLeb6iM1jBv8ONStqzfjlYn6OY="
   },
   "com/google/cloud#google-cloud-shared-config/1.17.0": {
    "pom": "sha256-G6+ucuK+eVDVlWs5OFy5Z7I64enW9S8opGpfpEsvg7A="
   },
-  "com/google/cloud#google-cloud-shared-dependencies/3.62.0": {
-   "pom": "sha256-Uh+SeL2RIQtWkX/dJwpvEupmZlUw4Ed3lfneCcwcpww="
+  "com/google/cloud#google-cloud-shared-config/1.20.0": {
+   "pom": "sha256-b0iXmPHamHk940yy8TEMWwU2Q0wO1AZpH3bQZWb250E="
+  },
+  "com/google/cloud#google-cloud-shared-dependencies/3.66.0": {
+   "pom": "sha256-6xA+goYelwA1hdluVzTXGj3deCHZiTX8hs79jNx26bI="
   },
   "com/google/cloud#native-image-shared-config/1.16.0": {
    "pom": "sha256-oC9dmGuHE9zoAhed38jE3fhUhpEs2ygKmLKmB0KEbiY="
@@ -777,8 +647,11 @@
   "com/google/cloud#native-image-shared-config/1.17.0": {
    "pom": "sha256-oI+9hHMAJ/x1SuKNAnOG+uhygGTdShtkKPnoIf4RKfs="
   },
-  "com/google/cloud#third-party-dependencies/3.62.0": {
-   "pom": "sha256-nr/uL+qBmqG6sD6f1t+CF6kPgEAz+IuoE/ypYWPIkKg="
+  "com/google/cloud#native-image-shared-config/1.20.0": {
+   "pom": "sha256-GYw62gcmsqGp2xujhzE253OkHnv8+OcdMTN67uquFZ0="
+  },
+  "com/google/cloud#third-party-dependencies/3.66.0": {
+   "pom": "sha256-1K9+6yT+ZOL2jLMLkCWek2gSuIy1vgHWtH4vDBg4iME="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
@@ -792,14 +665,15 @@
    "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
   },
   "com/google/errorprone#error_prone_annotations/2.10.0": {
+   "jar": "sha256-oknU0l37htQebIL8M131gBifDJ/uq9xTIz/B5QYHJKE=",
    "pom": "sha256-1oDcn1eKd6bc2ZKywyUOsWinIUzyf48MrB8GUmcQwMw="
   },
   "com/google/errorprone#error_prone_annotations/2.38.0": {
    "pom": "sha256-MAe++K/zro6hLYHD/qy08Vl5ss9cPjj8kYmpjeoUEWc="
   },
-  "com/google/errorprone#error_prone_annotations/2.41.0": {
-   "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
-   "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
+  "com/google/errorprone#error_prone_annotations/2.47.0": {
+   "jar": "sha256-U2S8byLnLpgZXkBqWNO6HAn/oR3qBylZLLhw3C3kBW0=",
+   "pom": "sha256-2AyImkpvcR9pRfvueeBewkexeKVn6dWr9Y6ybr8KB1I="
   },
   "com/google/errorprone#error_prone_annotations/2.48.0": {
    "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
@@ -811,8 +685,8 @@
   "com/google/errorprone#error_prone_parent/2.38.0": {
    "pom": "sha256-5iRYpqPmMIG8fFezwPrJ8E92zjL2BlMttp/is9R7k0w="
   },
-  "com/google/errorprone#error_prone_parent/2.41.0": {
-   "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
+  "com/google/errorprone#error_prone_parent/2.47.0": {
+   "pom": "sha256-I2ipkMemMJXh0NREWdWkCS8Osx+FYr0SzfDhyHe2poU="
   },
   "com/google/errorprone#error_prone_parent/2.48.0": {
    "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
@@ -828,8 +702,8 @@
   "com/google/guava#guava-bom/33.2.1-jre": {
    "pom": "sha256-idCHDWKYHE6gWxx/R17+9JxHZoXSE4Do8Fdd1P7xXvw="
   },
-  "com/google/guava#guava-bom/33.5.0-jre": {
-   "pom": "sha256-lrSg0pEG5KVpKcsaDAF0+YJAF1+tz1rlm8yi/PG/ORE="
+  "com/google/guava#guava-bom/33.6.0-jre": {
+   "pom": "sha256-/PJ1Q96kxHV9O3ZIsv0X2f6lNv2GVajr8SAd9QlA1zw="
   },
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
@@ -837,28 +711,28 @@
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
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
   },
-  "com/google/http-client#google-http-client-apache-v2/2.1.0": {
-   "jar": "sha256-i8hRgtIr9eo5ozxrXkzzjAvDFmpH1kh53hF6Xq20Q5s=",
-   "pom": "sha256-QJLK5/RKKG941m1JT5hzsWWgdGTingpSeZm/Vc45k38="
+  "com/google/http-client#google-http-client-apache-v2/2.2.0": {
+   "jar": "sha256-qmLvpGaghCa/3x36wit2c4B1BXqgn0QySlaVhaksFEE=",
+   "pom": "sha256-aJnNYh0Vf4pk6RZ8sdURF/B+WCI+3Hb8+gipFrGy3H8="
   },
   "com/google/http-client#google-http-client-appengine/2.0.0": {
    "pom": "sha256-hmpcwusJQ+N7U/MKEb4jjOGWSlZ19Nq96A9TBKYYBIY="
   },
-  "com/google/http-client#google-http-client-appengine/2.1.0": {
-   "jar": "sha256-ddruN8NUyHxAwyRT6L6UJZfsrzs4t6xJdDEvjOSz0gc=",
-   "pom": "sha256-bQ1ACXIh/bhCz2TSnimGGQMA3/PyI71dgnsUKOqzrcM="
+  "com/google/http-client#google-http-client-appengine/2.2.0": {
+   "jar": "sha256-Yg/lvGM6z2JEbL5INmT8NpFpW6+nBsNfEjiniP4gGsY=",
+   "pom": "sha256-oPm+4TkwDPjEND+RQtdsK8K75hEGnxhpO8qx9UseW1g="
   },
   "com/google/http-client#google-http-client-bom/1.43.3": {
    "pom": "sha256-K9C6F9zatcBDtHXQR3XKphHUINxWEIsY402T0nmwJrk="
@@ -866,22 +740,22 @@
   "com/google/http-client#google-http-client-bom/2.0.0": {
    "pom": "sha256-dI8IS3urWpyChJVOfIzvtRj+XXTc+FBbCYWMZh5Txr8="
   },
-  "com/google/http-client#google-http-client-bom/2.1.0": {
-   "pom": "sha256-f2Ng6ZLuV7ldpibIe6GuFH0YoLHzPb1+2DEXQhEAglg="
+  "com/google/http-client#google-http-client-bom/2.2.0": {
+   "pom": "sha256-wi1qk4I5GrHAnIK6E6tfRhH7bP82xqWVpQsGxThWP1k="
   },
-  "com/google/http-client#google-http-client-gson/2.1.0": {
-   "jar": "sha256-PPcse4g3WjS/chxmT0LtyOCW4jcOQSbJuJM8PJLlkfM=",
-   "pom": "sha256-QY6j0ajD+MYQrl39G6ZbZP+4I4QybojcKoVfGlLXY6k="
+  "com/google/http-client#google-http-client-gson/2.2.0": {
+   "jar": "sha256-MkLcfpHTVdEYo1XF1YYnG+3+uEw/L2+i87m0JQOk3Fk=",
+   "pom": "sha256-Epux0zx7QHZu5kVl5AKq4L03ia/UXO+wNBCwJa2j/7w="
   },
   "com/google/http-client#google-http-client-parent/2.0.0": {
    "pom": "sha256-a9nQvKow+LhcbYMz8OAAHX0YAV4V0gaK5msdw9Zyc9c="
   },
-  "com/google/http-client#google-http-client-parent/2.1.0": {
-   "pom": "sha256-Tk7Y7RasAhog0XEkig7XnZ6GC0X8TFUbpyJyD8+WJ88="
+  "com/google/http-client#google-http-client-parent/2.2.0": {
+   "pom": "sha256-ybuk7POLDnwMINpI+zpbJJzat4FmlzTmEsIVCI7ohgw="
   },
-  "com/google/http-client#google-http-client/2.1.0": {
-   "jar": "sha256-IKoJSPbOtc+psrOt3dm36ZCrQCMOCECBZCy7gSNdPu8=",
-   "pom": "sha256-UdWEULoBL8KeIshnHQGh5SeBlxK2sgDlMI1GvjSxpMc="
+  "com/google/http-client#google-http-client/2.2.0": {
+   "jar": "sha256-Ns6nB5xVCusS+nNmoa5l1QPq8VvPxPUBJP3iqPeE5Wg=",
+   "pom": "sha256-ZdkLrxrslK7ASeMK17p+2/tQ2Mt0d97sC0HuZau2Ric="
   },
   "com/google/j2objc#j2objc-annotations/3.1": {
    "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
@@ -909,24 +783,28 @@
   "com/google/protobuf#protobuf-bom/3.25.1": {
    "pom": "sha256-Q3hpcMGst8EZyWH1PqhWpLwL9r8M7/qwrSqE8mLPFlQ="
   },
-  "com/google/protobuf#protobuf-bom/4.33.2": {
-   "pom": "sha256-bKXx5DgMUyPLEDsDTt8RYMn7tnau3l2ZifTe8XLHxNg="
+  "com/google/protobuf#protobuf-bom/4.33.6": {
+   "pom": "sha256-GGpoENQV4YYUVTMTCLB1x/mmpzlow0YyHiv6ytPpsVs="
   },
-  "com/google/protobuf#protobuf-java-util/4.33.2": {
-   "jar": "sha256-gQ7PiV/eieDw8Lw08/7Av6lJyBc+lBwV+fK7nw7XZEo=",
-   "pom": "sha256-vMXSp16QONMEfq0iqeLJBsX1eLX6JjNgTP/ciZioxbQ="
+  "com/google/protobuf#protobuf-java-util/4.33.6": {
+   "jar": "sha256-jkDejlIncOg+tEW/rQ+1Xt5kZI+vcDZ/J+YsSleLkLQ=",
+   "pom": "sha256-E+20StVDCfsYOg5eLJXU3faIV/+38lQ4oEpfeBsAW4U="
   },
-  "com/google/protobuf#protobuf-java/4.33.2": {
-   "jar": "sha256-xbWCqhJ/tixfwwdzKdUi37eTC06aYlwIdgtoGyulqrc=",
-   "pom": "sha256-GnLGjsB6XAN3R0sZl6NjrYNHpfIGuHHbQLOIt/LngZY="
+  "com/google/protobuf#protobuf-java/4.33.6": {
+   "jar": "sha256-wkskZOz+msHUTjqP4oH8oJ5q0spz29aJ3X1tcZ35h7U=",
+   "pom": "sha256-/61VaM9LJIhTM7ZqBdBnr4y5DVWXatfjBjCw1ahDTS4="
   },
-  "com/google/protobuf#protobuf-parent/4.33.2": {
-   "pom": "sha256-yMIhEseGDm7dx+ywHOkXb8u0BJ7aWwomvj1LufvYAhE="
+  "com/google/protobuf#protobuf-parent/4.33.6": {
+   "pom": "sha256-jIBUwnp0ZtkWePDh3Q4HtPkznVps45q++Y02bMGhnVk="
   },
   "com/googlecode/javaewah#JavaEWAH/1.1.13": {
    "jar": "sha256-TA/aKx0xd1DX6jJONscLK8SDEMCqrme5jfCRXWltcRE=",
    "pom": "sha256-lyWx/pxoENl3dQu4RBXqEILEtIjUqDn5cEu09ej8F/Q="
   },
+  "com/puppycrawl/tools#checkstyle/13.9.0": {
+   "jar": "sha256-y+Dl6giMbyWOi59fOSeERr3OJROm6GCdrHzy/RxOjUw=",
+   "pom": "sha256-UHcSTH8Uxplj6KEFLvscke0d0hX9xooSjjOmRJtbGck="
+  },
   "com/sun/activation#all/1.2.2": {
    "pom": "sha256-GXPUmcwsEmSv8tbQUqHHFq5hPQGK4cL2EN1qTRwkV44="
   },
@@ -937,38 +815,50 @@
   "com/sun/istack#istack-commons/4.1.2": {
    "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
   },
-  "com/tngtech/archunit#archunit-junit5-api/1.4.2": {
-   "jar": "sha256-1RVEzEjhycgFZw2jh24ouysH6QmE9eST0VsGHRHbtx4=",
-   "pom": "sha256-w20V+8fAQOsZfozhjET4d4xd7IzoUuXAL0lbJITq7W0="
+  "com/tngtech/archunit#archunit-junit5-api/1.5.0": {
+   "jar": "sha256-In9nAZ3COXcEmELFonRLVidcgD5m9EmzNOOKp/m/0AM=",
+   "pom": "sha256-4p4eOHDw3q44bgsp+S1OXkRTJ92YX4cyWgEfJWUPM5U="
   },
-  "com/tngtech/archunit#archunit-junit5-engine-api/1.4.2": {
-   "jar": "sha256-erpADbEkEysUKjh+3Sok5E79wUtMo7KpGBUsV3DRaf0=",
-   "pom": "sha256-0gzTmpWUeisN5vVPluY2q4E3kXB7y1sPvCnKLavXc5g="
+  "com/tngtech/archunit#archunit-junit5-engine-api/1.5.0": {
+   "jar": "sha256-0hGqB8jRI8jFge40JYHt9crxEAQmjHq9JU84GpvNvF0=",
+   "pom": "sha256-yn7bmOVgP7iliHGq3B6TXa9Mjjf8E7FQ/WKe+FZ431I="
   },
-  "com/tngtech/archunit#archunit-junit5-engine/1.4.2": {
-   "jar": "sha256-lk99cEJhWtj3rESdF0KFrPwvuq9ccG337eeDf7fOKEU=",
-   "pom": "sha256-vTs/jEXOt4bLLTU3J35QiAsjgEux0K9VBeOgxZKE94U="
+  "com/tngtech/archunit#archunit-junit5-engine/1.5.0": {
+   "jar": "sha256-75fXSkS+n6OejZ7R0aQ8FM3CMyd3ZOjYHLtXdORhnQc=",
+   "pom": "sha256-mcqnLOJ2rpHO2dpPrw5dVigveW09Tc0TrrbkYVYx2jk="
   },
-  "com/tngtech/archunit#archunit-junit5/1.4.2": {
-   "jar": "sha256-zSZB30HHBZ4h1GMcB8C6KEkVphhrhn9MAHXVa+Q8nkw=",
-   "pom": "sha256-Ivkt37EdweOiUrNRvjP4gYWvw4koGsFQE5ZN2PL/QGk="
+  "com/tngtech/archunit#archunit-junit5/1.5.0": {
+   "jar": "sha256-ZI46gEPU3mlPgCrUVtUD9hCRwbAPlGD/cCaPnB2MaHY=",
+   "pom": "sha256-nTI3j6acTlaQTkCAiWwOk+oRxvhqihaWagl4Wn7WOh4="
   },
-  "com/tngtech/archunit#archunit/1.4.2": {
-   "jar": "sha256-bYrfaaPxCevhs5V2T+sH+Rnp4OKrXi6hQdLmJRun0X8=",
-   "pom": "sha256-BWGCmFRShtaX+m0Gb2Wuv/f2jo7IjL8sPn13zhjyZjY="
+  "com/tngtech/archunit#archunit/1.5.0": {
+   "jar": "sha256-WrE5ZD+lCQrxgf+Nyeq0jLOMowbT4D5mrKzHWDGgj+k=",
+   "pom": "sha256-SENdJ8ApS4m7iC+P1pUjBZqf7GXrm7AVsELztpaxW4A="
   },
-  "com/uber/nullaway#nullaway-bom/0.13.2": {
-   "module": "sha256-33K0LrlU5MraCGQfmgqy2yPtZOnXHDd1IkH0Bsdx5sY=",
-   "pom": "sha256-zMKscMWKcWlfGEk6HtLIjfmEYBsQxQt6IeOPEsMRmos="
+  "com/uber/nullaway#nullaway-bom/0.13.4": {
+   "module": "sha256-ddeLNWRK7kgHDoojh46hAZanYJwTsrEBXVwJWZwAsPY=",
+   "pom": "sha256-S9ibo4K1qUxlvs0tDPL2cUUgMKxJbRjtMM1EuGakM3g="
   },
   "com/univocity#univocity-parsers/2.9.1": {
    "jar": "sha256-MWhRItXjkumGcu1gCalaTBYjyhGFVnvUTulFJ9RU5cM=",
    "pom": "sha256-Uhd9Is0IslVxE1vkcRmL51f8yM++cbcEgdAaPcIW7ds="
   },
+  "commons-beanutils#commons-beanutils/1.11.0": {
+   "jar": "sha256-nkS6aOyaPyEob6Kou7ADtzXA9pEBu0MUS3n0+KqnRwk=",
+   "pom": "sha256-z/nqsddRJkvXdbbj6+0WUHlMrJzYvhxBa0jjpcYTnZM="
+  },
+  "commons-codec#commons-codec/1.11": {
+   "jar": "sha256-5ZnVMY6Xqkj0ITaikn5t+k6Igd/w5sjjEJ3bv/Ude30=",
+   "pom": "sha256-wecUDR3qj981KLwePFRErAtUEpcxH0X5gGwhPsPumhA="
+  },
   "commons-codec#commons-codec/1.18.0": {
    "jar": "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=",
    "pom": "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4="
   },
+  "commons-collections#commons-collections/3.2.2": {
+   "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
+   "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
+  },
   "commons-logging#commons-logging/1.2": {
    "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
    "pom": "sha256-yRq1qlcNhvb9B8wVjsa8LFAIBAKXLukXn+JBAHOfuyA="
@@ -980,92 +870,103 @@
    "jar": "sha256-LF3Ieabax+o6eynXleJ71JuOeQiwXC8+VgU8GdeYUPU=",
    "pom": "sha256-elPaR8MAdPlyXIyfzWg8a/gTZ9QnO9+653PzPDR8aCs="
   },
-  "io/github/classgraph#classgraph/4.8.184": {
-   "jar": "sha256-blZOKc7JWjkiaKYJ8JBx1WGZOD2QascOkXU6eZjRo+g=",
-   "pom": "sha256-N7I1NJqAx1rokS+gCO3unouINL52mortCLp0xbCvgeA="
+  "info/picocli#picocli/4.7.7": {
+   "jar": "sha256-+G4w//0Q0rE7jKqNSyN6fuYfL/zPWxlB3nGLdl0jW/g=",
+   "pom": "sha256-GxjTYxNN9mYx0rn3R1Bo1zQiW6OJzfkIKhvYvakNV9M="
+  },
+  "io/github/classgraph#classgraph/4.8.186": {
+   "jar": "sha256-/eKGLk79J53+F/jismMp/sM2mZsLUHsN5cY3vKRRqSM=",
+   "pom": "sha256-knxB5BRoMY2mPdedPl+ZAg/ngK31G5yKSwDg3vlcSdI="
   },
-  "io/grpc#grpc-alts/1.81.0": {
-   "jar": "sha256-08vTjS8QxqbNqjLv7PO37qexDR+uvgrkaeDfu6JSCp0=",
-   "pom": "sha256-j2q5aXL4x5JF+2dDRLuqJBFx1CvjZ4qxZQX+xdAKvyA="
+  "io/github/classgraph#classgraph/4.8.192": {
+   "jar": "sha256-jT6dOGTlFDioozOR3EafBtLYeCeO/HhLeKxdTA1c/Ic=",
+   "pom": "sha256-wOqOkikCo/a/anm8xHr4Zz421Bxbrvx+bmpDGR7ZJos="
   },
-  "io/grpc#grpc-api/1.81.0": {
-   "jar": "sha256-Pmplm6PtzaxzDIV7J3JeLk2YXCJBBV6DJutP4PlXPVM=",
-   "pom": "sha256-LQI/jWYRPKZkkWzMgW7fNqfR7CtwJY2ioEE9OeWmnGw="
+  "io/grpc#grpc-alts/1.82.4": {
+   "jar": "sha256-XDaKFQnw5xw9Rnkuo2ZrS73U1fSYASy9BX0zwTkIEVc=",
+   "pom": "sha256-uU63bp8SBXHtSCeNV1TnDjc4ydBWHG0DE7I45mQX1Mg="
   },
-  "io/grpc#grpc-auth/1.81.0": {
-   "jar": "sha256-fxuBFHpzHz8JfGCcy3buh1NQAnoJjkkOxUI3tmTY3f8=",
-   "pom": "sha256-5aUobx15Vv6lZQlNIZblHABlgkQkZBtIoJruSTa96gw="
+  "io/grpc#grpc-api/1.82.4": {
+   "jar": "sha256-Z6EhH2azvbYTL8kcVhuYoPMmdZvyL9+KzDBFJbFUk0o=",
+   "pom": "sha256-O3L7LGhMZPNtFFyqRZyk2l/Xxhr4aFYKQwmm++25zC8="
+  },
+  "io/grpc#grpc-auth/1.82.4": {
+   "jar": "sha256-cbIqccPm3ydKp8VD3B0lPbMpS1wof6khb0n7K8gNg88=",
+   "pom": "sha256-RV7mVXBXwtz9H5YWeYfF4CQUCMs59rWdNpKyk47frME="
   },
   "io/grpc#grpc-bom/1.63.0": {
    "pom": "sha256-nqMKp9l0wA3Qo962cZSovF5pOkDvitBB+hR40Ts+vv0="
   },
-  "io/grpc#grpc-bom/1.81.0": {
-   "pom": "sha256-f1HXvBXFyaFOI+W3MUKZzKcdMjuqba9rug/02A48Kyk="
+  "io/grpc#grpc-bom/1.82.4": {
+   "pom": "sha256-FMGYKrgBEmxJiORNpNvCa/UH5ffaSFPb7T/RcbZ6dlI="
   },
-  "io/grpc#grpc-context/1.81.0": {
-   "jar": "sha256-Bd5pUwb5De0B1BsIO3UA6xPcU3Ywl6yMWwJkhC3wZnk=",
-   "pom": "sha256-lHnsy7omzjRapqL7w3+f0NhixyByAiqFqL5OB1p+B6Y="
+  "io/grpc#grpc-context/1.82.4": {
+   "jar": "sha256-xZxKQWaOGDO+1pyssNve9utps5mG+n3mQ4Jfr/WNEeo=",
+   "pom": "sha256-YfC20Pyp4zzFjjMy/gi4ffSobnVbphqTdGJxmiuybAQ="
   },
-  "io/grpc#grpc-core/1.81.0": {
-   "jar": "sha256-P/4akd7fBgMmnOWXRpv4L5NHexKWip4NgPvUB+W6bpk=",
-   "pom": "sha256-D21czlUF1mQoOYVE+11J7oCSKsAlbsyC/iXJqXclQOY="
+  "io/grpc#grpc-core/1.82.4": {
+   "jar": "sha256-X2K7ZRYX6NdCcGeX8d3rGiBYjnzHF8Rt33YNBAJzmro=",
+   "pom": "sha256-uEpkSi4s8cq2SdO4S5JqeeJqA9DHoDbnJSVA2g8PFCc="
   },
-  "io/grpc#grpc-googleapis/1.81.0": {
-   "jar": "sha256-3LxmO86SLKVgBTNhlTZ828fVMmevqLSSUf5PmzsF+8c=",
-   "pom": "sha256-rtHMp2VZilTkabfaBAFu3xixppYQPaG9Yp+FH73ysf4="
+  "io/grpc#grpc-googleapis/1.82.4": {
+   "jar": "sha256-TAVqbw6nucGtrQ0baEY+izhN2oj5xrITxtndtyF5tL0=",
+   "pom": "sha256-a90SEfM8pNS6n8I2JfPg3n41Ji7LeVobkHBoWgWHS9g="
   },
-  "io/grpc#grpc-inprocess/1.81.0": {
-   "jar": "sha256-Et0kOoyvMrAAlUYKb5UxosVoWy5wH9FiyxkxrwTdfc4=",
-   "pom": "sha256-h9bj4vcenWM0RuIZXhGmHkopSnJKcnpY+4CmKCU/xbo="
+  "io/grpc#grpc-inprocess/1.82.4": {
+   "jar": "sha256-gRlQat+Lx/DZtvOgWLYDLAAvm+dsV/HwLwdD+EUPhoU=",
+   "pom": "sha256-0oKKH/bIceXpyJeBkLi7uix9U+RAsSnlQvCYDcYp9Kw="
   },
-  "io/grpc#grpc-netty-shaded/1.81.0": {
-   "jar": "sha256-N7wEoAMR8mhybJLa2fghHSRVGkQu8Z28yQfVdR027xI=",
-   "pom": "sha256-H0LXSv6Df497AsgehYh11ILiqMYIpN1hEg00TjdTN6Q="
+  "io/grpc#grpc-netty-shaded/1.82.4": {
+   "jar": "sha256-0buKUaevChCueU04MNmfIB6nppTfhhK9AQQl20J+9qQ=",
+   "pom": "sha256-lupxNMZGgHGVq+Ol1+5VYzvbk+0HSfn4ZX01UTpBwKs="
   },
-  "io/grpc#grpc-protobuf-lite/1.81.0": {
-   "jar": "sha256-G/YpSwmSXMaqgrH9h1BlABDkXgyIlyZwvcMTXHSqq0w=",
-   "pom": "sha256-YzUSGK3BUIwoUsdo2hD8WSa4k0cO4Z7MSV7LnDk73qQ="
+  "io/grpc#grpc-protobuf-lite/1.82.4": {
+   "jar": "sha256-dmI5zsHyieQD8XsYOrXzG46EyQR1paG5zFzIYAMYmPE=",
+   "pom": "sha256-PnKxdIRe3LipFpbDCm6jppLxl9dh1maENIdB1iyM7oI="
   },
-  "io/grpc#grpc-protobuf/1.81.0": {
-   "jar": "sha256-0nSvdLdqeEYZTgJ5cI1IkAwZBw8GkkGkA0us1CkY3x0=",
-   "pom": "sha256-XSLUIwt+AvvBy+AFAL+YIPjrk/vNb+5+pAqv9UDI454="
+  "io/grpc#grpc-protobuf/1.82.4": {
+   "jar": "sha256-3iMV0/zYQuw/b3BIpHbi/xLcEA+aCOFqKZAMPHM8Q8I=",
+   "pom": "sha256-16iQ0a0f6w9tRZzErDERBBBB7OEmRbcTbDhgrzywjeE="
   },
-  "io/grpc#grpc-stub/1.81.0": {
-   "jar": "sha256-lj51zGPDZZ7o5MuVZDbO/dURdh9OhaZ0yu6zBSdE450=",
-   "pom": "sha256-PUsDcbO7o3TKWdxUk08CXr0rsWskGnNev14ImbzMRj8="
+  "io/grpc#grpc-stub/1.82.4": {
+   "jar": "sha256-7YJXYrGqQnNzrh/cqIIE1HVOVgHe7QE/Gcz+w2vdTJo=",
+   "pom": "sha256-Furb1323i4qWMshjBb+dqjIWpyoTauid0tgVe2W1QMA="
   },
-  "io/grpc#grpc-util/1.81.0": {
-   "jar": "sha256-XvP1VDKevBi3ymXeFSiaz3I6JrjAvU5QL0HkGr5aNH8=",
-   "pom": "sha256-Ru8Ts0zzqDSsT2h2ZVaECcHpyBFUskhb2gvKrBYXzk4="
+  "io/grpc#grpc-util/1.82.4": {
+   "jar": "sha256-fnyjpwMNNP3UX/01bInfDdSzUZK3kUTA5GBEbEjyKQc=",
+   "pom": "sha256-nSZGh948JfdLkTTHzYvdlLwf7WuV0qggeGmjeWKnG7Q="
   },
-  "io/micrometer#micrometer-bom/1.16.4": {
-   "pom": "sha256-MzctnkRE2kislUebqJKUK21O/ftHKZNcPV11MjfJfck="
+  "io/micrometer#micrometer-bom/1.16.5": {
+   "pom": "sha256-PmDAwxRRYkpywnRzAZIrk4dCr5WCa9P2W/MySYjQJjw="
   },
   "io/micrometer#micrometer-core/1.9.17": {
    "jar": "sha256-w1DP3HbAg1bxKmDoQPLb6u6nVAcS1YtUvs1sMCqGFHo=",
    "pom": "sha256-A5aSALpYr0jxc6v17OILwK8Ic1BF+/4zAl9P2aiGqxY="
   },
-  "io/moderne#jsonrpc/1.0.5": {
-   "jar": "sha256-g8gVdFaAxVzw6lnzhh1GqACNDJUfRultuugpXOFz9Aw=",
-   "pom": "sha256-9IC6GVfphsKSAV0bbhHDIVDggyuGoCir6XDHy5khXJE="
+  "io/moderne#jsonrpc/1.0.10": {
+   "jar": "sha256-fNip7vWiIlR3vWbQB5JqXOK+G0XIbWfndGbOODftWJg=",
+   "pom": "sha256-6EgR3d55Suda/xXr6Ki0iLdEmCfmdoxvJL1ppKituXM="
   },
   "io/netty#netty-bom/4.1.110.Final": {
    "pom": "sha256-pJvhpK0fi/FwwdwWKLEYG1Hm2c8qJWRapyKZQJW7m/8="
   },
-  "io/netty#netty-bom/4.2.12.Final": {
-   "pom": "sha256-Sx6sh5HJMaM9ni+4wINDJVLPh0adtBm30kNBeONPBww="
+  "io/netty#netty-bom/4.2.16.Final": {
+   "pom": "sha256-WdUPXJUeZFXEdP5SYbfYSyxUa5wfxzl2+yzWbbWEkzg="
   },
   "io/netty#netty-buffer/4.1.110.Final": {
    "jar": "sha256-RtdOeRJarMBVwx8YFS/cXUpWmqjWAJEgPQuqgzlzrDw=",
    "pom": "sha256-cQrBnMAc2A32vpo/qtPCIrShoy9LVRN74HtgmdXaNWI="
   },
-  "io/netty#netty-common/4.1.110.Final": {
-   "jar": "sha256-mFHsZlSLng1BFkzpiUPN1LvjBfaN29JOrlLkUBoNexo=",
-   "pom": "sha256-fUF/UzUwTa4eoIoGWGA4yD/orYTB01uqFe0RkhzveSA="
+  "io/netty#netty-common/4.1.118.Final": {
+   "jar": "sha256-ZczpAezw+dZZHMd1B3JhSrQBqEQV3JrsnaTQRvD5p3w=",
+   "pom": "sha256-NCkEFeP3lhsZb3Y3yCphfRA4ESKRsxy7xHIA0doyboI="
   },
   "io/netty#netty-parent/4.1.110.Final": {
    "pom": "sha256-aFra83Nmb8FUJ8gQ+K/zpP4ZSpfH7XS2nQfFSPDULxw="
   },
+  "io/netty#netty-parent/4.1.118.Final": {
+   "pom": "sha256-2Wba6618ch37+P7NlPB7Em9vyy0fhbnIeZn9mZ68aMg="
+  },
   "io/opencensus#opencensus-api/0.31.1": {
    "jar": "sha256-8UdNR/S2sAFVitJ7lS417aXMcUZ4iHf8UpOMbroks4I=",
    "pom": "sha256-VW9CfhIJDvs2pgh/dBCr/kXeEBByktlvpj5BdRdOy3Y="
@@ -1074,60 +975,60 @@
    "jar": "sha256-PqmVtVpAaL4imJtwzCmk14jC0yjR1QYTp6mv0T/dLQo=",
    "pom": "sha256-6+IsQiIX1mLHzumUdvC1LIBXftRFeGrCmSUb76pMB1s="
   },
-  "io/opentelemetry#opentelemetry-api/1.57.0": {
-   "jar": "sha256-iLv8P8yBrzKZ5/ac3cyWcuQQ/890Nei1CkdM8uRUtBA=",
-   "module": "sha256-voyJqtxY6N+ikKkQM1HQapbZgAqEFGbno1SmWwopHOo=",
-   "pom": "sha256-JtNDol9Abj8lTm/cciYEd28H6CPvKRF60bPASTwwzdc="
+  "io/opentelemetry#opentelemetry-api/1.62.0": {
+   "jar": "sha256-1YFDkowEkjNlPmvxKC/4p2fr3V5qgrPzNhWMMOQLQx0=",
+   "module": "sha256-3sZlS6yjl9tbhCU/lVxy7jjsw/tU4PakD972W/wNBaQ=",
+   "pom": "sha256-bWkzn2rJr+h74eAYWXvwiLn+UxlN570wxppNkFlUAEo="
   },
-  "io/opentelemetry#opentelemetry-bom/1.57.0": {
-   "module": "sha256-943/GSRFhXMZjnece+bv+ZxfggMS78NxC3cptL8OgZw=",
-   "pom": "sha256-ZfcLMUBA70UVQ7Hc5smzyGwMZyFzx43Mlk38Ga5K7sw="
+  "io/opentelemetry#opentelemetry-bom/1.62.0": {
+   "module": "sha256-WZ+fFjLlgDOk3KJTVbez+FS8xcYBpLjtroitJZ+FrWk=",
+   "pom": "sha256-2FT3moa+aCGEzx1/ch+nRIPccjSoQ0FyzPhDA2o0T5g="
   },
-  "io/opentelemetry#opentelemetry-common/1.57.0": {
-   "jar": "sha256-vsdwlUb6Eq/ikh02mFnVwNl2b/mn4ob0QSQbjmXBV4k=",
-   "module": "sha256-FLW9A2HJU5dC7lbJ2d0dY7PJrTU2ZLHhG6xvSyudIzk=",
-   "pom": "sha256-ZJTJvyNq4c9coaFLP4VEeuJDIC4g9fAEGfdoMAl/l70="
+  "io/opentelemetry#opentelemetry-common/1.62.0": {
+   "jar": "sha256-1jEL695n1lwVGWlnKNhgQAUxXtCKsUBxlW/Agm/XGBU=",
+   "module": "sha256-GcLUHrFPEwDeo5kaCJWt7bbd2MZLslebhHZFJcbNfz0=",
+   "pom": "sha256-uMw+jmcffo48UoN+sAtx1LiRvk9Jx4BD5xRoZeCmZgA="
   },
-  "io/opentelemetry#opentelemetry-context/1.57.0": {
-   "jar": "sha256-3DxrZJcMJF92Dor1Iz1IYvgpyIoKHwE1eANac5Dc0pA=",
-   "module": "sha256-veKUbQisbGPlgG/DSxKJwuI5VRpU96fn3tFmlPgizx8=",
-   "pom": "sha256-LS71BdmEG1eTx85bM+A+T64aPh+ckQrxe5xx1hChOyg="
+  "io/opentelemetry#opentelemetry-context/1.62.0": {
+   "jar": "sha256-jshsNgkiK5tjB79AFUwfHCiNHxitoBVUCed5etvb5Rc=",
+   "module": "sha256-9daH8rdGQ6t1hsJ+KC0CB5F83Nt4vH80q+rAZv8g6KY=",
+   "pom": "sha256-w3qdfiIKJ0fJG9qqlkjImYMV8oKdSqAe9BH+EifRlro="
   },
   "io/perfmark#perfmark-api/0.27.0": {
    "jar": "sha256-x7R4UD7FJOVd8ZtCTUbSfIporrgBZk+t1PBptx9S0PY=",
    "module": "sha256-n2xOamK43v0UFzrNt9spPQhjU7Ikkj7vYpP1gWGJPMo=",
    "pom": "sha256-IsF1wsGCNmdjDITnMiV2f1lwSS2ObL/7gaZXXbpHLSY="
   },
-  "io/projectreactor#reactor-bom/2025.0.4": {
-   "module": "sha256-2MirWYt8mqqRXnIoXeI7LMzD+QVdbca/TPaIdS7EMlI=",
-   "pom": "sha256-lglSINQsckFPfE9c1r26OuZdFhcdg48g0zZrFE7GsSA="
+  "io/projectreactor#reactor-bom/2025.0.5": {
+   "module": "sha256-cDXYCyd4P8iFB6PNi52z5dVwHdy5Gyne2oPemSe5vXY=",
+   "pom": "sha256-c6XvkM/Nrys9ke0mX+my222OHRaa8jqnxe6Yy6pdpns="
   },
   "io/quarkus/gizmo#gizmo/1.0.11.Final": {
    "jar": "sha256-pUv7ttzOkpgTRZWzzR35YbxzJGiCXybuUpbytfiMC5k=",
    "pom": "sha256-/9w5IIbOwtuB0m4uvTYDRxHokpwoQ1uUdpGWCFNrOP0="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.49": {
-   "jar": "sha256-P8nRK1SI+XpK0o1O7VhkI3ZX8Hfo2L0iQbJ8Alfkh+E=",
-   "pom": "sha256-RUu9Kkyf0YNVH4ZEdMn0GlIzjFwLAzKgkGZeRoadV04="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.55": {
+   "jar": "sha256-1GRSGqwOmuLP6tnS9W6ejBEO9LFa2cBGQIoIekxYlSs=",
+   "pom": "sha256-7Ibay7Se+ltg7cRzcmxSAlLkfTLTiJF9wTH+9Fk3SUw="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.49": {
-   "jar": "sha256-qsF6nXCVmXWBf8MuuR/uxlHRklGVd3ufHNvS+7PnM2w=",
-   "pom": "sha256-2wHTNEYR8CPqa0D41UAbbXu16p1QxR/Ensv6jZ0c1Js="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.55": {
+   "jar": "sha256-PXJ4anEz2/hWndoZVJ4O8+DWjQHTtN0iGpbrGykmPV8=",
+   "pom": "sha256-xo4Tm1MZT0y/0B35qYtakbl0QUp6XkkLJvV0cOPI9g0="
   },
-  "io/swagger/core/v3#swagger-integration-jakarta/2.2.49": {
-   "jar": "sha256-aZBT/erSQvHwBo3WkehMjZYT6d1txJvaGHJ83T+hg90=",
-   "pom": "sha256-8r5aS0TmYt+10DaS6MRHEXFHVoAi3v/ACtZK8jPfhCs="
+  "io/swagger/core/v3#swagger-integration-jakarta/2.2.55": {
+   "jar": "sha256-zQnV9ZzJ/rDa41hqteDhoGIVEOCNDUBZv0ba9SbuO2M=",
+   "pom": "sha256-sWFdOdjMOGg5UnRG/nOI6XbeLC/O7RR3p5IwQXa0Nfw="
   },
-  "io/swagger/core/v3#swagger-jaxrs2-jakarta/2.2.49": {
-   "jar": "sha256-hNEu65/s4N8rnmJ8Em0Zs1j1i9yDtXVo6RWrzSnVFB8=",
-   "pom": "sha256-NG6/8o+0qg+ABE0nW3fttooFsAcbfrjRaBK17FrTwW4="
+  "io/swagger/core/v3#swagger-jaxrs2-jakarta/2.2.55": {
+   "jar": "sha256-5QQfB8yJojiA/5YhApEJX1E8qY8XIchDu36KRB/yHDI=",
+   "pom": "sha256-OGryCAylJhoablCJIunq9jVq2mrd7pscafH1cZeLPMs="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.49": {
-   "jar": "sha256-3PrhA2LV3mNzWakfwX/c185eWYu5Upw6ZCf2mByzlZU=",
-   "pom": "sha256-PnXkv38/do2WutmsYIWMO6BxhW2CZol0WSEkUPp+EzM="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.55": {
+   "jar": "sha256-+DV31AkDAaSTQt1zcIrOdD6kb+OC6SKp6JI2jEXMao0=",
+   "pom": "sha256-18ormt8bxW/YVjjxD1xoXGjSZKwLOCH9Qyh4U3Qsjis="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.49": {
-   "pom": "sha256-E/AFAsAZy44iWljSMs1/t5F8KET+rVonvzT4RzJa9Yk="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.55": {
+   "pom": "sha256-6zNzJitnZsrHxghB8+f8lB4OQN4YcmlXBzy2z842MZo="
   },
   "jakarta/activation#jakarta.activation-api/1.2.2": {
    "jar": "sha256-oYepORA671hJp6+EvX4nvi0SDEEK8pFDc3X/4GH08J0=",
@@ -1141,10 +1042,25 @@
    "jar": "sha256-sB9VVSKEz7FJQR5k6rynXpQtJtLheGsykUJQ5DMK+qI=",
    "pom": "sha256-n8Zqhzdd+EQ6umvcwdT/B/EmVCWDeFpIKpJioZv+jq4="
   },
+  "jakarta/enterprise#jakarta.enterprise.cdi-api/4.0.1": {
+   "jar": "sha256-vq90xPJhgYkwnj9KCcQ+/6tjPdlqofbcWKa6fuAEJxc=",
+   "pom": "sha256-i0Hh01UQWPe+A2ChrlfpMlAuFqDjiKAluthwW4FjUUY="
+  },
+  "jakarta/enterprise#jakarta.enterprise.cdi-parent/4.0.1": {
+   "pom": "sha256-X0kLdPY9vWy/0VpVeWSRzAP0tapSl5qJMxwQq/a13Bc="
+  },
+  "jakarta/enterprise#jakarta.enterprise.lang-model/4.0.1": {
+   "jar": "sha256-U6yv5ltu8Blfobig7yZQ5aoCTDLLQFnE3zctazIInNM=",
+   "pom": "sha256-HIxXS33140lAhNJHF5lO798m0rnh6DppQbUJb07KicE="
+  },
   "jakarta/inject#jakarta.inject-api/2.0.1": {
    "jar": "sha256-99yYBi/M8UEmq7dRtk+rEsMSVm6MvchINZi//OqTr3w=",
    "pom": "sha256-5/1yMuljB6V1sklMk2fWjPQ+yYJEqs48zCPhdz/6b9o="
   },
+  "jakarta/interceptor#jakarta.interceptor-api/2.1.0": {
+   "jar": "sha256-73h9P3E/xv9PAs1LDb7Qj5PYrzQAyQy7Q/tLXAWDcQs=",
+   "pom": "sha256-0RTaY7IJPwvZwqllegFs5w/ro3YFCAalxZldiRPffV8="
+  },
   "jakarta/json#jakarta.json-api/2.1.3": {
    "jar": "sha256-vJNBQoBeodeU8UQFY5ZaOGGiqft0FOzT/kTyZQBzRBQ=",
    "pom": "sha256-QWpzlxOFoL5D+dqKR3qmT0gUrFIYfYjz4k8hW3+J394="
@@ -1169,10 +1085,28 @@
    "jar": "sha256-wDTrGvsViYfbtTpf6gyt9hHI2ujardWcRNnVq3ASnO8=",
    "pom": "sha256-PVolnfvSuUDklcMFy6K2BhWSPcgXjgMrfvYMuyQThDk="
   },
+  "jakarta/transaction#jakarta.transaction-api/2.0.1": {
+   "jar": "sha256-UMCnx2DBOubAQqzxgrKPAEdBPblbRjb7iHm8/6tbqHU=",
+   "pom": "sha256-X+NJmBwVb7viY4jVmUn9rBa7jXh57mGzTEnHtc4PLyM="
+  },
   "jakarta/validation#jakarta.validation-api/3.1.1": {
    "jar": "sha256-Y84AFWOIw2XzrBvnH8+vEUaC/AxFICC1325+wjbhQqs=",
    "pom": "sha256-qxnpAKv5Awo3+DI+Ws66WNQK+I47UqBYuOA95II1ync="
   },
+  "jakarta/websocket#jakarta.websocket-all/2.1.1": {
+   "pom": "sha256-J9vJgkpicx4a2/XKfTEkJS+MAjPlVs7aiACjDNGPO7U="
+  },
+  "jakarta/websocket#jakarta.websocket-all/2.2.0": {
+   "pom": "sha256-c2mmRXQR4ktb7ZRjX0/BlaolhWPJZlgeHNvcGUXaWMQ="
+  },
+  "jakarta/websocket#jakarta.websocket-api/2.2.0": {
+   "jar": "sha256-VB0AQ2y8oKXh9qRXyfcKZPAL0vg+EO2JwrNyvDSEO34=",
+   "pom": "sha256-Pgyq3oTB4XCRnwvxLre3zow659BtZFHTtK4T0Zb4ffg="
+  },
+  "jakarta/websocket#jakarta.websocket-client-api/2.1.1": {
+   "jar": "sha256-6P6MHf+Ug4WkYdvIXexUZ8vjUPBl7BoPO/7VO3nnsQI=",
+   "pom": "sha256-OC2FVbzLdeOu+epfSndOuByFpSs2SlKdkyah59L0jdo="
+  },
   "jakarta/ws/rs#all/4.0.0": {
    "pom": "sha256-7B9Q3ekvC3vd2CpbZdwj3xHhWicr4fOs45WHiW/Ofps="
   },
@@ -1212,13 +1146,17 @@
   "net/java#jvnet-parent/4": {
    "pom": "sha256-RxOVc1VJSVKXyP+Tm5oy4IuRMCAg/3c1htJ+SXq7j7s="
   },
-  "net/java/dev/jna#jna-platform/5.18.1": {
-   "jar": "sha256-rRTBsexPQ9OWIxIZ36Y16/go9zjqyfiQ6hvAd5WJLZo=",
-   "pom": "sha256-OdU4qVmaRHR3CDiGXtQs+j5rPRMIbLHld7i7QxSNGmU="
+  "net/java/dev/jna#jna-platform/5.19.1": {
+   "jar": "sha256-Ozhk9bRJ6cPCSxaGFSS2IrCGVj9E4M2DhMjvxaYFL4I=",
+   "pom": "sha256-PpYD9vDnpJyIN40qgryvU+M61n28kKjVon4JqXNvzlA="
+  },
+  "net/java/dev/jna#jna/5.19.1": {
+   "jar": "sha256-T7FB3Y72sFhf/O6kvElgL7xjEvqXfixIh5TqPmqv7K4=",
+   "pom": "sha256-kRt1SgO2avD+0rvf3DqGgHNg3QNq07SB71FixoXkVr8="
   },
-  "net/java/dev/jna#jna/5.18.1": {
-   "jar": "sha256-JgxLHiKx254RDuRBxPE84RX4QfpIxB14dQmGIUs5VVc=",
-   "pom": "sha256-mLYq5v8oDXR/s1n8QuSP7RE9Rbw3Kagj3DC4MIqAZkU="
+  "net/sf/saxon#Saxon-HE/12.9": {
+   "jar": "sha256-jzqSFqU3NnEyKT6su6nfBi6s6PixahhK9Z4uSDnUzUE=",
+   "pom": "sha256-+IDp0dQAyZwYkvWWTl/JIN0d7wViI1m5sFjzK1tCaXU="
   },
   "org/antlr#antlr4-master/4.13.2": {
    "pom": "sha256-Ct2gJmhYc/ZRNgF4v/xEbO7kgzCBc5466dbo8H6NkCo="
@@ -1230,18 +1168,36 @@
   "org/apache#apache/13": {
    "pom": "sha256-/1E9sDYf1BI3vvR4SWi8FarkeNTsCpSW+BEHLMrzhB0="
   },
+  "org/apache#apache/16": {
+   "pom": "sha256-n4X/L9fWyzCXqkf7QZ7n8OvoaRCfmKup9Oyj9J50pA4="
+  },
+  "org/apache#apache/18": {
+   "pom": "sha256-eDEwcoX9R1u8NrIK4454gvEcMVOx1ZMPhS1E7ajzPBc="
+  },
+  "org/apache#apache/19": {
+   "pom": "sha256-kfejMJbqabrCy69tAf65NMrAAsSNjIz6nCQLQPHsId8="
+  },
   "org/apache#apache/21": {
    "pom": "sha256-rxDBCNoBTxfK+se1KytLWjocGCZfoq+XoyXZFDU3s4A="
   },
+  "org/apache#apache/23": {
+   "pom": "sha256-vBBiTgYj82V3+sVjnKKTbTJA7RUvttjVM6tNJwVDSRw="
+  },
   "org/apache#apache/31": {
    "pom": "sha256-VV0MnqppwEKv+SSSe5OB6PgXQTbTVe6tRFIkRS5ikcw="
   },
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
   },
+  "org/apache#apache/34": {
+   "pom": "sha256-NnGunU0GKuO7mFcxx2CIuy9vfXJU4tME7p9pC5dlEyg="
+  },
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
+  "org/apache#apache/6": {
+   "pom": "sha256-Eu21CW4T9Aw2LQvUCQJYn6lYZQUSP6Jnmc5QsRb6W7M="
+  },
   "org/apache/arrow#arrow-bom/17.0.0": {
    "pom": "sha256-wXZw7focPy/jfqxzX8qYhVPL8L58WQ1zfD/DzctjlsM="
   },
@@ -1275,12 +1231,34 @@
    "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
    "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
   },
+  "org/apache/commons#commons-lang3/3.7": {
+   "pom": "sha256-Fr9j6G9eoEBOie0PZUsJFb6gAwEprqlTHXQ2m3H3ZNo="
+  },
+  "org/apache/commons#commons-lang3/3.8.1": {
+   "jar": "sha256-2sgH9lsHaY/zmxsHv+89h64/1G2Ru/iivAKyqDFhb2g=",
+   "pom": "sha256-7I4J91QRaFIFvQ2deHLMNiLmfHbfRKCiJ7J4vqBEWNU="
+  },
   "org/apache/commons#commons-parent/34": {
    "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
   },
+  "org/apache/commons#commons-parent/39": {
+   "pom": "sha256-h80n4aAqXD622FBZzphpa7G0TCuLZQ8FZ8ht9g+mHac="
+  },
+  "org/apache/commons#commons-parent/42": {
+   "pom": "sha256-zTE0lMZwtIPsJWlyrxaYszDlmPgHACNU63ZUefYEsJw="
+  },
+  "org/apache/commons#commons-parent/45": {
+   "pom": "sha256-nIhiPs+pHwEsZz7kYiwO60Nn5eDSItlg92zSCLGk/aY="
+  },
+  "org/apache/commons#commons-parent/47": {
+   "pom": "sha256-io7LVwVTv58f+uIRqNTKnuYwwXr+WSkzaPunvZtC/Lc="
+  },
   "org/apache/commons#commons-parent/79": {
    "pom": "sha256-Yo3zAUis08SRz8trc8euS1mJ5VJqsTovQo3qXUrRDXo="
   },
+  "org/apache/commons#commons-parent/84": {
+   "pom": "sha256-kjn7lxAdsnBw5Jg9ENM6DpHPZ2ytkb9TgVQiw1Ye+bE="
+  },
   "org/apache/commons#commons-parent/92": {
    "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
@@ -1291,51 +1269,116 @@
    "jar": "sha256-WNLaMPBYUSoef5FOOSQd7KTf9cJ6CFtO0vqp5yCAZ/Y=",
    "pom": "sha256-XlFoaHvO2uoqqFVrizL1r6CO/Lwx0RuUfIZ2mHvJ0jk="
   },
+  "org/apache/commons#commons-text/1.3": {
+   "jar": "sha256-gYWzpTEQktg+0fGEwtCTsxBdcmu9doZ8MrNRFUK7mag=",
+   "pom": "sha256-3usrqXAeSV3DHTJjPrhrlLJLCpbg3Gf7h+cGLxUwJ6o="
+  },
+  "org/apache/geronimo/genesis#genesis-default-flava/2.0": {
+   "pom": "sha256-CObhRvTiRSZt/53YALEodd0jZ9P2ejSrZgoSbIESFfg="
+  },
+  "org/apache/geronimo/genesis#genesis-java5-flava/2.0": {
+   "pom": "sha256-58U1i7u8J9qlsyf2O8EmUKdd3J+axtS/oSeJvh8sKds="
+  },
+  "org/apache/geronimo/genesis#genesis/2.0": {
+   "pom": "sha256-ue0vndQ0YxFY13MI7lZIYiwinM7OFyLF43ekKWkj2uY="
+  },
   "org/apache/groovy#groovy-bom/4.0.27": {
    "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
    "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
   },
-  "org/apache/groovy#groovy-bom/4.0.31": {
-   "module": "sha256-tTtEY1VohufF/ixU8mw1vqG0hmUJhIDetVfr0fH/XHM=",
-   "pom": "sha256-1M/IWQeCE841jaj0W5wABASzG2a/atcGXDdi8Bj+fiA="
+  "org/apache/groovy#groovy-bom/4.0.32": {
+   "module": "sha256-08QLLNkYwSdv4jQJTUUSMXJhpfC/yA9nnkPHYaAE4B4=",
+   "pom": "sha256-5jGcOGI/f/qMCyMa/hS9N4Zhjs2x3HwQ+QD11xBvhf4="
   },
-  "org/apache/groovy#groovy/4.0.31": {
-   "jar": "sha256-5amX66Ihh0nmhvP+0nnn7d988bt9pHknAvmvrVf0iXg=",
-   "module": "sha256-JZ14uUikCwHQfbEKodOhonwaGY2po0JdQNY0b2h2voE=",
-   "pom": "sha256-73/I5prussHU7U3xvNtf2C7PrPn9dXS+4PibmYTXS9o="
+  "org/apache/groovy#groovy/4.0.32": {
+   "jar": "sha256-13gVyPMdUDvFASnyiJLmC2TjObSQ97q/nfcISM5GVpg=",
+   "module": "sha256-waauIHZFLdtgFoCN9z2+0+XJ2yGLrfHdBCE3Yr+dS+Y=",
+   "pom": "sha256-v5fnTHO8PVNbwFntPh6yUFPXXVmPYrThC2+uzIffLLM="
+  },
+  "org/apache/httpcomponents#httpclient/4.5.13": {
+   "jar": "sha256-b+kCalZsalABYIzz/DIZZkH2weXhmG0QN8zb1fMe90M=",
+   "pom": "sha256-eOua2nSSn81j0HrcT0kjaEGkXMKdX4F79FgB9RP9fmw="
   },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
    "pom": "sha256-8YNVr0z4CopO8E69dCpH6Qp+rwgMclsgldvE/F2977c="
   },
+  "org/apache/httpcomponents#httpcomponents-client/4.5.13": {
+   "pom": "sha256-nLpZTAjbcnHQwg6YRdYiuznmlYORC0Xn1d+C9gWNTdk="
+  },
   "org/apache/httpcomponents#httpcomponents-client/4.5.14": {
    "pom": "sha256-W60d5PEBRHZZ+J0ImGjMutZKaMxQPS1lQQtR9pBKoGE="
   },
+  "org/apache/httpcomponents#httpcomponents-core/4.4.13": {
+   "pom": "sha256-xVTnAI5FF8fvVOAFzIt09Mh6VKDqLG9Xvl0Fad9Rk2s="
+  },
+  "org/apache/httpcomponents#httpcomponents-core/4.4.14": {
+   "pom": "sha256-IJ7ZMctXmYJS3+AnyqnAOtpiBhNkIylnkTEWX4scutE="
+  },
   "org/apache/httpcomponents#httpcomponents-core/4.4.16": {
    "pom": "sha256-8tdaLC1COtGFOb8hZW1W+IpAkZRKZi/K8VnVrig9t/c="
   },
   "org/apache/httpcomponents#httpcomponents-parent/11": {
    "pom": "sha256-qQH4exFcVQcMfuQ+//Y+IOewLTCvJEOuKSvx9OUy06o="
   },
+  "org/apache/httpcomponents#httpcore/4.4.13": {
+   "pom": "sha256-j4Etn6e3Kj1Kp/glJ4kypd80S0Km2DmJBYeUMaG/mpc="
+  },
+  "org/apache/httpcomponents#httpcore/4.4.14": {
+   "jar": "sha256-+VYgnkUMsdDFF3bfvSPlPp3Y25oSmO1itwvwlEumOyg=",
+   "pom": "sha256-VXFjmKl48QID+eJciu/AWA2vfwkHxu0K6tgexftrf9g="
+  },
   "org/apache/httpcomponents#httpcore/4.4.16": {
    "jar": "sha256-bJs90UKgncRo4jrTmq1vdaDyuFElEERp8CblKkdORk8=",
    "pom": "sha256-PLrYSbNdrP5s7DGtraLGI8AmwyYRQbDSbux+OZxs1/o="
   },
-  "org/apache/logging/log4j#log4j-api/2.26.0": {
-   "jar": "sha256-gg3nu69DDq8uPlzLkvI+IIV5fFrE1Pf8bItmD776Hbw=",
-   "module": "sha256-oSTwJk9jCkX7b0GfRhR0KXi1tRco8J5kAwNfHWPcTCE=",
-   "pom": "sha256-pLhyPB5gXu3Cs5bdtTL6BhryQufi4mmOytUCsMNcV7I="
+  "org/apache/logging/log4j#log4j-api/2.26.1": {
+   "jar": "sha256-8YEKRwTMzgGdArugKdwCpPKsDJl/ZHtGXn1AnBkn+CI=",
+   "module": "sha256-Xtk/b7UzS/fuUpQ9GmVLw6Hz8Qdlri/Uu9OHMzvmZ4o=",
+   "pom": "sha256-yKuGj5xTIjO9EvMRzqkKP23mXqB6eqRww+K7+Dtcefs="
+  },
+  "org/apache/logging/log4j#log4j-bom/2.26.1": {
+   "pom": "sha256-RBWtGJ3QTbVJWKQ+I7N8w5eh7e6eiIIUuL1H++gZBy4="
   },
-  "org/apache/logging/log4j#log4j-bom/2.26.0": {
-   "pom": "sha256-1K8Y0C3O/GV/Wkl/M5wUuf3lVGhsfIHF+Acr4WXbdXg="
+  "org/apache/logging/log4j#log4j-core/2.26.1": {
+   "jar": "sha256-LsjDv1ptfIm+hiARai/Jc/fdoa0CYa05PE1HJu39Pcs=",
+   "module": "sha256-A7/Yrb4wasRgAeyd5mj45dJPZlnyEvxk5iobZypaL2o=",
+   "pom": "sha256-Gj/ZpEZ8OrmxJ+cUG+8Sm2JCj+Ey9/klw69/Uk3XqLU="
   },
-  "org/apache/logging/log4j#log4j-core/2.26.0": {
-   "jar": "sha256-QGuzEyxHpdMi5cVx/rB4fKhElkafNG61Hx7y7kVJmQI=",
-   "module": "sha256-l9KA4YMBLdiYgQpxdqI4EntnyCUX7CvUXCPEHOB5kLs=",
-   "pom": "sha256-pAJ6Ewgiftxul2LUHNIAqueglUL917rrR6l0EJ5WduM="
+  "org/apache/logging/log4j#log4j/2.26.1": {
+   "pom": "sha256-6kcFcl/ZS/XevikR1Op68giYYD9oNU5kskYaDySeRF0="
   },
-  "org/apache/logging/log4j#log4j/2.26.0": {
-   "pom": "sha256-5fqx/dFG24mAzuDdE4P1+vinkmYG+si9qpv+8XyY1cQ="
+  "org/apache/maven#maven-parent/34": {
+   "pom": "sha256-Go+vemorhIrLJqlZlU7hFcDXnb51piBvs7jHwvRaI38="
+  },
+  "org/apache/maven/doxia#doxia-core/1.12.0": {
+   "jar": "sha256-XknNgnvrvOpYKdOziD0XrRzhXr1jlK61CtUNff2Tn80=",
+   "pom": "sha256-sDiPdIoIheE+fCxFOSH4u53U+1sZBb50VoVHbPNFbqM="
+  },
+  "org/apache/maven/doxia#doxia-logging-api/1.12.0": {
+   "jar": "sha256-mFMGFiwKn0wwnUYQlEfzDwK/b8m8FqPgOdWeHavQGS8=",
+   "pom": "sha256-ndmbQ1AiOEZYUxBpTERjGLFpK6dG7XFzdtWWGaJxI7Q="
+  },
+  "org/apache/maven/doxia#doxia-module-xdoc/1.12.0": {
+   "jar": "sha256-6HMboApO3TSyDv+eSnKcIEXGLLeWw+SRaSYH3kR2qwE=",
+   "pom": "sha256-+2nZW+S1WvLzsKm2jj6OYgY+aVlMH86+cFpaTbCZbSU="
+  },
+  "org/apache/maven/doxia#doxia-modules/1.12.0": {
+   "pom": "sha256-q4/2u0eTz7pZsU+zg/81GjSbEJHQccZrH8vKco1QW9w="
+  },
+  "org/apache/maven/doxia#doxia-sink-api/1.12.0": {
+   "jar": "sha256-XcpqqqnnDYoHZuFD3c+dsJ3l/eD7zHjLY11052TfzKU=",
+   "pom": "sha256-JrUf3babXKbgRM2ii40cGje2+v0M+5v7FakZ3lfGcdU="
+  },
+  "org/apache/maven/doxia#doxia/1.12.0": {
+   "pom": "sha256-LQKgvWTzMbdnzudFWzGTxvuCEQFDoRmFiryWh5il/Ck="
+  },
+  "org/apache/xbean#xbean-reflect/3.7": {
+   "jar": "sha256-EE5em7WmafhnIvMigZYHAPfsjjIJ71GyPrm20j0WKcs=",
+   "pom": "sha256-l5XBUyLF0ZrzNu69nhZPp9WJfEsASn1m4hY1oXPnSKk="
+  },
+  "org/apache/xbean#xbean/3.7": {
+   "pom": "sha256-6nFxMt6EBLYvyQl6HzIVxwXVJdRXvppfEmU63GjDOrc="
   },
   "org/apiguardian#apiguardian-api/1.1.2": {
    "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
@@ -1369,13 +1412,35 @@
   "org/codehaus/mojo#mojo-parent/95": {
    "pom": "sha256-T98apG0ftyLhVQi07et7ZRNExuKXdM0rdsvsOoTCOhE="
   },
+  "org/codehaus/plexus#plexus-classworlds/2.6.0": {
+   "jar": "sha256-Uvd8XsSfeHycQX6+1dbv2ZIvRKIC8hc3bk+UwNdPNUk=",
+   "pom": "sha256-RppsWfku/6YsB5fOfVLSwDz47hA0uSPDYN14qfUFp7o="
+  },
+  "org/codehaus/plexus#plexus-component-annotations/2.1.0": {
+   "jar": "sha256-veNhfOm1vPlYQSYEYIAEOvaks7rqQKOxU/Aue7wyrKw=",
+   "pom": "sha256-BnC2BSVffcmkVNqux5EpGMzxtUdcv8o3Q2O1H8/U6gA="
+  },
+  "org/codehaus/plexus#plexus-container-default/2.1.0": {
+   "jar": "sha256-bc6xJGsYgVO9y2+WLVQ9Ud22csygfK2Up4+6vJ7fCjk=",
+   "pom": "sha256-i4wg5jC9zHlcyYUCTEwQRcFHvhFgUsLJdeMMYI9/O0U="
+  },
+  "org/codehaus/plexus#plexus-containers/2.1.0": {
+   "pom": "sha256-lNWu2zxGAjJlOWUnz4zn/JRLe9eeTrq5BzhkGOtaCNc="
+  },
+  "org/codehaus/plexus#plexus-utils/3.3.0": {
+   "jar": "sha256-dtF0eSVA4nda+U0D0Q+y08d24s0KwOv0J9PlcAcruc4=",
+   "pom": "sha256-ecl5IHP97jzb69YadrqMLdEWJKn4XRKLrla9oZ4gR1w="
+  },
+  "org/codehaus/plexus#plexus/5.1": {
+   "pom": "sha256-o0PkT/V5au0OpgvhFFTJNc4gqxxfFkrMjaV0SC3Lx+k="
+  },
   "org/codehaus/woodstox#stax2-api/4.2.2": {
    "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
    "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
   },
-  "org/conscrypt#conscrypt-openjdk-uber/2.5.2": {
-   "jar": "sha256-6vU32Y4DPQ8EUc0bjMdOAte1XsiC2mPIgGDYBrqJw0g=",
-   "pom": "sha256-tf1UhzL5MlRdd3iQ65lSIr/oZiMjUb6QgTfjnDxnLYs="
+  "org/conscrypt#conscrypt-openjdk-uber/2.6.2": {
+   "jar": "sha256-+Kj1Agxmq8U6PTPLyFXvj8Bhh/plL7PA7abJTkM1suk=",
+   "pom": "sha256-Y69dAmuNfoP4gbcU1U7wDZ0ONDIufFmSk0AEIZn9s1Q="
   },
   "org/eclipse#yasson/3.0.4": {
    "jar": "sha256-9lgoX54+GjmZ4uqSaV/DOJKyWDBdKtr7cphegUUt3Qc=",
@@ -1400,45 +1465,136 @@
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/ee4j#project/2.0.2": {
-   "pom": "sha256-u3XRp9b+0FWVGEblmCIl13LW3sDxvYrl2nlIuwt+trk="
+  "org/eclipse/ee4j#project/2.0.4": {
+   "pom": "sha256-XO/uYuq5SfLTEapN1boARkYmDF3j39fIsx4mIg01dPk="
+  },
+  "org/eclipse/jetty#jetty-alpn-client/12.1.12": {
+   "jar": "sha256-JKOPijOQP/yTeaIpgrtm8NCyfRqTLr5+7TI/kTU6RRM=",
+   "pom": "sha256-Qe7WSyDIVvsVEbT+BqwmpZ9jbUFICFvQGODke8Awu+0="
+  },
+  "org/eclipse/jetty#jetty-alpn/12.1.12": {
+   "pom": "sha256-HIISqV27gIsjVxHbQXcPZLLgEILdAbdFdEgwRurKiic="
+  },
+  "org/eclipse/jetty#jetty-annotations/12.1.12": {
+   "jar": "sha256-zlHSMUNc3XdDNqvLRKeBcZX9Ekh+0hMyfo1D2xcq9Gc=",
+   "pom": "sha256-z6A/JTLFp76SYUmsTOeKW1jTLouU+ItE2jF5Hs72nNw="
+  },
+  "org/eclipse/jetty#jetty-client/12.1.12": {
+   "jar": "sha256-04iOE6iT+q/agIY8Tvjqb5/D1KWUNZl6YAQHwtiys9Y=",
+   "pom": "sha256-OI/CrUGWsEcGbwmYYNhRajpdd7aV7ibcGjL2qleDcl0="
+  },
+  "org/eclipse/jetty#jetty-core/12.1.12": {
+   "pom": "sha256-nqpkHNv0IG7bApKpwZPuVtUv7Vuq1fdJjli6NmToRGo="
+  },
+  "org/eclipse/jetty#jetty-http/12.1.12": {
+   "jar": "sha256-VHbhbvfiiIPbo2ae4GSRAh5Kmuupp2+QGj9cK7UlKj4=",
+   "pom": "sha256-bgPuJmgZ6Yxx0jKDjCk93oOQXoK8RbIHIIK8mb4kxdI="
   },
-  "org/eclipse/jetty#jetty-core/12.1.9": {
-   "pom": "sha256-r9UO4FZ0xU+t2nrR7NquKIW/zZUk7mZCRZ/hlzdbGRc="
+  "org/eclipse/jetty#jetty-io/12.1.12": {
+   "jar": "sha256-qAmmpTStzPqgi8qUqlQyjjrIWJc8zdvadw9+ng9Qmfw=",
+   "pom": "sha256-SMaPqYI3xlbbZmpMPG71jmK4KSInPwXndlX4ANPvofU="
   },
-  "org/eclipse/jetty#jetty-http/12.1.9": {
-   "jar": "sha256-hX6vXngj+e6RCZ21vt0Xm30+k2U6wojicyFUQjEBTfA=",
-   "pom": "sha256-FWo4BBTUpZ2ds0V0tD6lHPoAe2JY/GdCKl80LYSYN/k="
+  "org/eclipse/jetty#jetty-jndi/12.1.12": {
+   "jar": "sha256-pwE2j5gQQzEDg28PLAwPaiykn5UdJdFV5OUHghy1S0M=",
+   "pom": "sha256-y/5jacyoyARpwWeAMYiX02ozp0t9R7Zj/FppqX9LZ3Y="
   },
-  "org/eclipse/jetty#jetty-io/12.1.9": {
-   "jar": "sha256-kEwWgOdHBXlMFfnfKpzPsVUVK90wZ1If1lIt8Am/qdk=",
-   "pom": "sha256-wvDbPhLrX8VyiTjRBDVfyPjAgxSCmS+9cjWSvmXDjLk="
+  "org/eclipse/jetty#jetty-plus/12.1.12": {
+   "jar": "sha256-Dimoer9bZR935cPnxybw7O8wqbxXpeCqWqP3hM/Ap70=",
+   "pom": "sha256-FQwGJmvdQr7czrqM1JMDVQSbq34m6UuPM1707KcNSqU="
   },
-  "org/eclipse/jetty#jetty-project/12.1.9": {
-   "pom": "sha256-DTLtTUrelkjaB0MvKy2hR9fIdw8Kzp8rtdjMLtR0FgA="
+  "org/eclipse/jetty#jetty-project/12.1.12": {
+   "pom": "sha256-VH0wCHuiHkP+WYaP1SotJ5Z6J5wYfkQAnY77UuYH0II="
   },
-  "org/eclipse/jetty#jetty-security/12.1.9": {
-   "jar": "sha256-ANzT+SWNfrQfwcHLy6ozoaR3EHg+MK1RKBbwwFFCMUI=",
-   "pom": "sha256-KzRMG5YkQtZmc6xsznS55bbG4SUvSSHRfYEXX/lXASo="
+  "org/eclipse/jetty#jetty-security/12.1.12": {
+   "jar": "sha256-/MAgbBrGa2Mu8ppZzPdsPzc3pi71RpSx0RHusubv6AQ=",
+   "pom": "sha256-U4FyvhR2cddMhkGrBGmOiu6g1VeyUjRlzX/QEGYtc+4="
   },
-  "org/eclipse/jetty#jetty-server/12.1.9": {
-   "jar": "sha256-Xfw3NgVs2UGng7IeUMmDwjXBsKWT1LDSlUlmFzo/aj4=",
-   "pom": "sha256-p2+tFTOu3VMVqMGipmta81MkLJYlXxKOpJGjemtHhkM="
+  "org/eclipse/jetty#jetty-server/12.1.12": {
+   "jar": "sha256-m6BLuNARREoQhzpRscuCl8BPcNtVyKjZ78w6m5eJZ4c=",
+   "pom": "sha256-Tu5M9deg/cJE25qcciRNg/R0EnPnl/8qm1bVPIhBU/A="
   },
-  "org/eclipse/jetty#jetty-session/12.1.9": {
-   "jar": "sha256-EhqcLJunJ011H+Pg1UCGEslbRt8u0gkQz+zO1a57Flk=",
-   "pom": "sha256-v39/qozGpNU+B4BYNmr9maOYKP8gtQ5cJxGa93wbTjE="
+  "org/eclipse/jetty#jetty-session/12.1.12": {
+   "jar": "sha256-c66kzdkfICfaGgnNWVO2YWJQF5cdU9jh/zQvhUd1KwY=",
+   "pom": "sha256-vePNbJU36R+gzMfRnX8GrgMVtTrMe1cITr69CBNHon4="
   },
-  "org/eclipse/jetty#jetty-util/12.1.9": {
-   "jar": "sha256-uyKDWNSuRcAE2Untw5feHriqvHrcX5ucvIMzNucKI70=",
-   "pom": "sha256-OiHk+TJOVSySXYDYoHGc32gvKjD4RMSMtwlNhLlL6gE="
+  "org/eclipse/jetty#jetty-util/12.1.12": {
+   "jar": "sha256-9vv6Yc/MoDL/gq2P87ZqFDdAR/FUhlIdvImmwN8ZzPI=",
+   "pom": "sha256-eCrCEhiwTfZ9iul15efruAnU5xqaOmns/3WTLSUJ2Dc="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.9": {
-   "jar": "sha256-cnXUveew55CSm/ujDvssE89Os2JL8DAU9NEjNmoRaOc=",
-   "pom": "sha256-7UO6VWIVewVIQbUhGBIp9zI/eXUPmOY6F5FtGWhuZjo="
+  "org/eclipse/jetty#jetty-xml/12.1.12": {
+   "jar": "sha256-HHtjIOOtTMyoYez9E0fxCsYTDKLC63iKa13/OrDA9TI=",
+   "pom": "sha256-IGfK57Pw456rrKHIq9dICi/oRl8QKeTWoj4HNIFtfgE="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.1.9": {
-   "pom": "sha256-gP+OudwLk1Eg9qWLWofHUMCvxDBx43NO/fvOgBD1V+E="
+  "org/eclipse/jetty/compression#jetty-compression-common/12.1.12": {
+   "jar": "sha256-pWMHey12ACL8DeJB/sKevVsx7WKQYCNcOVsDifMEoUg=",
+   "pom": "sha256-nU7oYjRE57ET4TjLKpLIQZA7ooOUTnnydFaROgYFRIU="
+  },
+  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.12": {
+   "jar": "sha256-cTFev+0TGHVU2qp/3EGxQ/fT7r3ryLIwtBqWvLG8fQQ=",
+   "pom": "sha256-VawqTx4E0oKc4ariyPP6HIPy5q9RFV9M0rTWi6B9Buk="
+  },
+  "org/eclipse/jetty/compression#jetty-compression/12.1.12": {
+   "pom": "sha256-PZkVaBblaU5Ww75Jyya/+Iq74w6oF+PFpcSkEI/M6K8="
+  },
+  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.12": {
+   "jar": "sha256-9w2bMP39lw6LvEYrnWtMuF+FBCjYZAUp/MHxkSspQbQ=",
+   "pom": "sha256-ol66wGz0s6h3jkR1/OJdv9U0l6Db6HxcmDtzrNnE2uQ="
+  },
+  "org/eclipse/jetty/ee#jetty-ee/12.1.12": {
+   "pom": "sha256-7Nv00IM6KAAxPecyPerBeD+8d98Dnd6fRqrrUWDoZVY="
+  },
+  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.1.12": {
+   "jar": "sha256-xFup/3JIRe9YSPhs8WTIeCTUvhgJUha5y6ZqlKcrg7Y=",
+   "pom": "sha256-EnsSvgAuo4kcnCJ7BEdZKJVyTEtVwmjm9C33d+WpTyE="
+  },
+  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.12": {
+   "jar": "sha256-gNBQOE7zHJIeD77t7Txw/I01opt5UVEanM+usGteKcc=",
+   "pom": "sha256-iM5nw6bIWP1QBTg4ul8E8UpZbZh9yGTCF+5gclJ1gu4="
+  },
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.12": {
+   "jar": "sha256-AhN16oDYS1+dRiYJFvwEUNxPrlqVzoD4KJ6HoNsH3kc=",
+   "pom": "sha256-Zrs4kWuCCy+UOLo+oEx0qk/++fPFaJ8pPEl+iBYB6J0="
+  },
+  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.1.12": {
+   "jar": "sha256-hN4QFLt5+Vfw/GbT25srx+7BnwHIrOTiULRwevDu0PM=",
+   "pom": "sha256-Z6Aq3E3JYpzz/ZK1HDrOZRbDBTPFCrx5Dj+jDGebfDo="
+  },
+  "org/eclipse/jetty/ee10#jetty-ee10/12.1.12": {
+   "pom": "sha256-MUmlwSd9YfONJkjw3seW504+23kJ/f5VdCakwh80Zoo="
+  },
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.1.12": {
+   "jar": "sha256-MKGni9crhXUZaeCeIQXWJvlhdL0q1+gifW1MIjvEXAs=",
+   "pom": "sha256-ktTWlQjq1XQzl8Dgw0Pj615XSE2gPY7FSDhX/e/jN/w="
+  },
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.1.12": {
+   "jar": "sha256-ePqKtdFMFRBTT1jG8WEsl16VjXlTAkPASt2VQtJ3G50=",
+   "pom": "sha256-S8SOowDK5qwAskMH3yWfbYnmilABwwvDqk97W7JUghY="
+  },
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.1.12": {
+   "jar": "sha256-tXaDu1GoGPTg6ZG3U1L+zp2QvwUrfiRtR/bAymFdffw=",
+   "pom": "sha256-YlNlomhF26VI7EwPNHa8TqjJtYbNccCkX0O5NIVo92o="
+  },
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.1.12": {
+   "jar": "sha256-g6WLTuO/bQKExQMEclz5O2lKZ7GxzBOa9yUAKW2/c1k=",
+   "pom": "sha256-X18/8G4cCG7jRjUtpnXwKQsBB5/vhswPoXuQt+AnpW0="
+  },
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.1.12": {
+   "pom": "sha256-abtSUcFL16py+EZpBFW2bWldCMUR6Mea9RC4WUfylOY="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.12": {
+   "jar": "sha256-FPLaVwd7rN2JL6RC1sdr+66lHndx9evzXtbaGLHlt78=",
+   "pom": "sha256-G2X2swM4ouPjcwl9Tm9MO4i0IcfS+gnJRfn/SsaWFmM="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.12": {
+   "jar": "sha256-oe8MeaS4ueTOlp5w2N6fvtR3ZiWGO9vV619p+3Agg5k=",
+   "pom": "sha256-ehxWbloDv96xKe9aIEBNyFat2szIKyItSvtvlaEIS5w="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.12": {
+   "jar": "sha256-2RvsrnDnsV5iAPQNAiOdgxX4smyQ1Ks4NI/NrUHA6/U=",
+   "pom": "sha256-a7mHzuKpRzzsRrS5UXNsFX9FOO0a/Ql1eco2P5DrpAw="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket/12.1.12": {
+   "pom": "sha256-Y1luuumazbOCu3V7EwQtuNIaIX8JFjeoZE4YdiOya8U="
   },
   "org/eclipse/parsson#parsson/1.1.7": {
    "jar": "sha256-wh2wGPisbPeYk/Gvd/HNM3k3vRKub6PUsQ9aAIGe5Ww=",
@@ -1480,32 +1636,32 @@
    "jar": "sha256-ZcCruUbSqzoSN8YQ8kvxXwRpYVHpyvvhr6bO5S++1e0=",
    "pom": "sha256-V9aw+yZOT3V7k1nvKC2cmXhG74JSSlA3Kj6GN8WKYe0="
   },
-  "org/glassfish/jaxb#jaxb-bom-ext/4.0.8": {
-   "pom": "sha256-6ESpnoa32YNk9gAHYS8fv6T069eONF4aujZY9vDvbzg="
+  "org/glassfish/jaxb#jaxb-bom-ext/4.0.9": {
+   "pom": "sha256-8bl82lzgJEeipa5UjKBWLAmnG5EIPAKiYNvyNqxmNJA="
   },
-  "org/glassfish/jaxb#jaxb-bom/4.0.8": {
-   "pom": "sha256-FyRwUOLbTdcd0mhgCQIutE//sLxeNxqaGMW/eYj2QCc="
+  "org/glassfish/jaxb#jaxb-bom/4.0.9": {
+   "pom": "sha256-pPfemUCluPrtNJHTbb5wzuZ0Uv56hk81AeZUERDzfR4="
   },
-  "org/glassfish/jaxb#jaxb-core/4.0.8": {
-   "jar": "sha256-pqfMeGUXkQvDK5wkS+WfxlBeTUvQAHswtZlxqCbckNc=",
-   "pom": "sha256-nZzskwRMedf+KNrBr3xBaVE6rVS09Yiz6CQ3HmNlqhc="
+  "org/glassfish/jaxb#jaxb-core/4.0.9": {
+   "jar": "sha256-awFN8l0iyERswt8KN4xbITd0fxl6cx2Z6yTHVrJvfo0=",
+   "pom": "sha256-+QDM5DwGWuj4ATI8Gthb/aVvwqjqaAjHBUsQaSC5ksQ="
   },
-  "org/glassfish/jaxb#jaxb-parent/4.0.8": {
-   "pom": "sha256-ekGNM50dgSxSbzw6rhICjrLEtVn/RmmmVtfZqjPYFng="
+  "org/glassfish/jaxb#jaxb-parent/4.0.9": {
+   "pom": "sha256-+mM/q81Mkl5U+S7evaE7BI1jQSSUCnZN+7COcxJIGm8="
   },
-  "org/glassfish/jaxb#jaxb-runtime-parent/4.0.8": {
-   "pom": "sha256-ewMP0m18WOCKhUwbOhqhyszQTGaapduSYZn9c1M4izg="
+  "org/glassfish/jaxb#jaxb-runtime-parent/4.0.9": {
+   "pom": "sha256-PiKl0qtVnG6O+jzqptR3C5v0r+HJOsqSQhfUeUIiJno="
   },
-  "org/glassfish/jaxb#jaxb-runtime/4.0.8": {
-   "jar": "sha256-vSiobiX68OjlCEx1CKoTPgS6Y64eUw5bZYV3yKVM3ZQ=",
-   "pom": "sha256-7KKuGDQouvxIphNgqHyeowLoCiLW9AbUQTOkwPgW54U="
+  "org/glassfish/jaxb#jaxb-runtime/4.0.9": {
+   "jar": "sha256-k+Cbcxa2r2jW4gg+TCl9ryjolX9F1yUHevgSwLEsOas=",
+   "pom": "sha256-1lga0jSVtXO747JTd0sjc1wAVXoaAASjq3sj8FVqZvQ="
   },
-  "org/glassfish/jaxb#jaxb-txw-parent/4.0.8": {
-   "pom": "sha256-AF9cxMD8Lwsi5XC2a979P8JR9EEtNXK7sQnv3j1ZXao="
+  "org/glassfish/jaxb#jaxb-txw-parent/4.0.9": {
+   "pom": "sha256-rm3dHBLXcIhX7PwYTRJfrcdisryp5n5iVRadyTUXz6A="
   },
-  "org/glassfish/jaxb#txw2/4.0.8": {
-   "jar": "sha256-y125snzUPkW8qRmsO38T7ruj4JFslCpS9PN/6nS6ffw=",
-   "pom": "sha256-yIx7fj0N+2sJz+ibciHgkyIE54MnadDCRM3cssDHy8M="
+  "org/glassfish/jaxb#txw2/4.0.9": {
+   "jar": "sha256-1jQ+WUXYcmbKTol0oKKoduG9FHoA+2XtPy4aOgDzqCo=",
+   "pom": "sha256-sPRrhp71rPlXdQbuAx8isAofN4ScLHG4oCJI8Svn5FY="
   },
   "org/glassfish/jersey#project/4.0.2": {
    "pom": "sha256-B+gRzkC/ePfHJYgDYvynnpWpg33eVof/w4l3Faxunc0="
@@ -1562,11 +1718,15 @@
    "jar": "sha256-m0f7rkRP6qxLfgTw6ilFaeS8KCvGnYws4qw/I1dygeI=",
    "pom": "sha256-f7PnkMFU0bXiMXC7jL9/cO8ICa8XIp8dywENd5llEIA="
   },
-  "org/hibernate/search#hibernate-search-bom/8.3.0.Final": {
-   "pom": "sha256-rTA228LCnKccrDyAWDr4NCKYNkfYqA9LmJmd7n00RZQ="
+  "org/hibernate/search#hibernate-search-bom/8.4.0.Final": {
+   "pom": "sha256-XC3/spXiWY2OZ6MBzD73SddpQwKAAM+M57wyErh1qgI="
+  },
+  "org/infinispan#infinispan-bom/16.2.1": {
+   "pom": "sha256-i4oxvfLj/PIiZWkxsjMcku/AIZAcfTpj4HuJ2XuDQpA="
   },
-  "org/infinispan#infinispan-bom/16.1.3": {
-   "pom": "sha256-/eUzwbp3B2nw2ogRH5xgKBDYYOsWHFqIdFcMM/s1pqw="
+  "org/javassist#javassist/3.28.0-GA": {
+   "jar": "sha256-V9Cp6ShvgvTqqFESUYaZf4Eb784OIGD/ChWnf1qd2ac=",
+   "pom": "sha256-w2p8E9o6SFKqiBvfnbYLnk0a8UbsKvtTmPltWYP21d0="
   },
   "org/javassist#javassist/3.30.2-GA": {
    "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
@@ -1603,23 +1763,6 @@
    "jar": "sha256-b8232m5lz4zEPlqrq5S9zEiCXnkzaG+KG/aU64j44A4=",
    "pom": "sha256-ZgmWdnA6CB/ZrEMTlmWIPlwUUCC2QHWd4FOdiRb/JH8="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.5.21": {
-   "pom": "sha256-v4t4ZayTWUd1D0MNS/zFzRyunE2CajZDIFpWt8MT/Lg="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.0": {
-   "jar": "sha256-TIidHZgD9fLrbBWSprfmI2msdmDJ7uFauhb+wFkWNmY=",
-   "pom": "sha256-36lkSmrluJjuR1ux9X6DC6H3cK7mycFfgRKqOBGAGEo="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.5.21": {
-   "pom": "sha256-gsZSmUwC7jzyem2WYamabSsISkqXIqB/OrrsqtszV6E="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.0": {
-   "jar": "sha256-BbYoBEQbDJoZILa31c9zKaTiS2JYR44ysfBGygGQCUY=",
-   "pom": "sha256-K7bHVRuXx7oCn5hmWC56oZ1jq/1M1T2j/AxGLzq1/CY="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.5.21": {
-   "pom": "sha256-1pWpUhukRFiLhsTtlhAigxkbIn+b7mYpQbxh9mau10w="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.3.20": {
    "jar": "sha256-CuElBKUEDrrzdwOQhINCDRpWJN0dk/NXZl+Md8hIoB4=",
    "module": "sha256-9Os0T8TR46KK4WwIbsPkL1I3O0ZtQwgYL7OG45LA76M=",
@@ -1633,8 +1776,8 @@
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
    "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
-  "org/jooq#jooq-bom/3.21.1": {
-   "pom": "sha256-d8xEW2KWx5IiK5AEzd8XEYbSa9vOOWcqs9jEazb+dqg="
+  "org/jooq#jooq-bom/3.21.4": {
+   "pom": "sha256-STo8squf5S9/kMRohvhpsLxOS+RbzxQZfn9jXuzkqbs="
   },
   "org/json#json/20250517": {
    "jar": "sha256-PqYbKgbjHt8ckRNP6RBrDrsWYovhafPbdbx6Kwa0V5Y=",
@@ -1657,6 +1800,10 @@
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
+  "org/junit#junit-bom/5.12.2": {
+   "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
+   "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
+  },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
@@ -1665,111 +1812,119 @@
    "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
    "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
   },
-  "org/junit#junit-bom/5.14.2": {
-   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
-   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
+  "org/junit#junit-bom/5.14.3": {
+   "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
+   "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
+  },
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
+  },
+  "org/junit#junit-bom/6.1.0": {
+   "module": "sha256-SCB/lc3sO/tc5sy/GNUqzlHoFfIRBp3BbgKDslWmTZo=",
+   "pom": "sha256-97Zl5dVzsBr21DTT0kUKpbdBtoPz8QFy8etEo9DQrAw="
+  },
+  "org/junit#junit-bom/6.1.1": {
+   "module": "sha256-QLwON45eR3J0jqqc5ZM0dNSI0lq8TpJQsEVT1hb7mug=",
+   "pom": "sha256-EKrIAzxbuWlykvg3Zdo6yRdSJL6ttrnXVfOLW0ymozU="
   },
-  "org/junit#junit-bom/5.8.2": {
-   "module": "sha256-QM+tmT+nDs3yr3TQxW2hSE7iIJZL6Pkyz+YyvponM/o=",
-   "pom": "sha256-g2Bpyp6O48VuSDdiItopEmPxN70/0W2E/dR+/MPyhuI="
+  "org/junit#junit-bom/6.1.2": {
+   "module": "sha256-Wc4IX9W359LEsyupmjo+Hv/0F5kZ8enWbC3m7ndVZHg=",
+   "pom": "sha256-m21qb6grPXYEiVXguweD1kx+dHEcUfG13Pw+zN0wO+I="
   },
-  "org/junit#junit-bom/6.0.3": {
-   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
-   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
+  "org/junit/jupiter#junit-jupiter-api/5.12.2": {
+   "jar": "sha256-C5ynKOS82a3FfyneuVVv+e1eCLTohDuHWrpOTj4E8JI=",
+   "module": "sha256-VFfyRO3hjRFzbwfrnF8wklrrCW5Cw1m2oEqaDgOyKes=",
+   "pom": "sha256-VmKCFmSJvUCxLDUHuZXkj44CXgmgXn0W3SuY3GQs994="
   },
   "org/junit/jupiter#junit-jupiter-api/5.13.4": {
    "module": "sha256-/kZNN/XIEKgF/zGRmBZcrDPCVY4iYQIdjzEqglpIZx8=",
    "pom": "sha256-xWBTV9MRgTZCxABEHgR7ynF8rcFXs/5+GJhbxv8jLls="
   },
-  "org/junit/jupiter#junit-jupiter-api/5.14.2": {
-   "jar": "sha256-cEzaGFcxa7eRGZsaG/gXOwd4uTioRFyFvhFUxfiBOgo=",
-   "module": "sha256-Cw9Y0AG0zPQduv9mL/CPBGQLn1FWshXS3FfO6TaS6CY=",
-   "pom": "sha256-NXvqCt8V4DrCyOrfIEW5NCUPr4SAlAmWNZm89HXeszg="
+  "org/junit/jupiter#junit-jupiter-api/5.14.4": {
+   "jar": "sha256-qhrghf2S39v4XYZ+YOWa3FmbrBg7Rvx+BpgZi/QmrT8=",
+   "module": "sha256-1Tlq6LtUXoOOb9/soPkjsF7ETc954DcMiedrQD335oA=",
+   "pom": "sha256-TBdRif13Tc2QyyPPyrLOnb8vXQoW1+83AufPzWQRp2I="
   },
-  "org/junit/jupiter#junit-jupiter-api/5.8.2": {
-   "jar": "sha256-GAjuh+D3GM1uJfO3WvwXlWrIo+3EjH6bq58Z+aeeOAE=",
-   "module": "sha256-fpr03/9iZ6zd0VfZ4Rug1dyRszL6dLxMZZOeRReht3A=",
-   "pom": "sha256-yb3jYieVswp3NTHoXFgy+NyKp37N0xPu4jXJg8v9Anc="
+  "org/junit/jupiter#junit-jupiter-engine/5.12.2": {
+   "jar": "sha256-9XbAa4rM3pmFBjuLyAUmy5gO7CTe4LciH8jd16zmWAA=",
+   "module": "sha256-0W0wjmqiWjCz75JNnf5PiJqb/ybqvXLvMO6oH864SBU=",
+   "pom": "sha256-PHGRdFCb6dsfqBesY7eLIfH2fQaL5HHaPQR4G9RAKqM="
   },
   "org/junit/jupiter#junit-jupiter-engine/5.13.4": {
    "module": "sha256-zu7m0ANKc4E1vZ84IM/gicZWkWPGI7qOPptE9yCP0ho=",
    "pom": "sha256-E4Nt6C2Xf/JSCPXgypvfEzFV3C7+0Wr2Dfrojp3KzUc="
   },
-  "org/junit/jupiter#junit-jupiter-engine/5.14.2": {
-   "jar": "sha256-Ak2bBtMbkPucWnwLxiz6LUnGc6aKenW+m1JUi6YoNQk=",
-   "module": "sha256-VB9i/FQLJZxofAveUbVBhLcvlGJIpA6C5J9kVXYSsGU=",
-   "pom": "sha256-2j/YDMHhYiWQKIDDwXB/O4laEdqcYjMISgSzlcDh/QE="
+  "org/junit/jupiter#junit-jupiter-engine/5.14.4": {
+   "jar": "sha256-4eNc9lGuFjVjjUMepEEtXGWTi+VBUERPB7pllYYEKxE=",
+   "module": "sha256-4224yr82OMrd4YHaEf4+oAw6EekUsxyOBAyxzQpjVnA=",
+   "pom": "sha256-EjKXQcZV/1AQo9R1i7NLmOV6yPlxpvoPuHLG1gq4foQ="
   },
-  "org/junit/jupiter#junit-jupiter-engine/5.8.2": {
-   "jar": "sha256-dTt3Js3RWLs0ztuUwWHiKRiW9HgyoentpT2XACCoGE4=",
-   "module": "sha256-pWIExxbCN5lwyo4/4qcuOgMM2QJzKNPOFFfdEMAVDn4=",
-   "pom": "sha256-Ckt92UuvnF+7ZaLpFz0IUii9ACQhNkgCWtBnAk8cZrs="
+  "org/junit/jupiter#junit-jupiter-params/5.12.2": {
+   "jar": "sha256-shn/qUm5CnGqO2wrYGRWuCvKCyCJt0Wcj/RhFW/1mw8=",
+   "module": "sha256-x3KP8z0SJgBzLq09DW+K3XRd4+lEFRmHE5WuiZymFHQ=",
+   "pom": "sha256-pcfvF8refV90q2IHK7xrxxy9AWgGJGvOQl/LvBEISTw="
   },
   "org/junit/jupiter#junit-jupiter-params/5.13.4": {
    "module": "sha256-/DZvvmB5ma/IzwK53KldHgKgawzocqRWBanZaMJG9LQ=",
    "pom": "sha256-wPNik+IEJzLWJu4HWMrlLDeMKklXnUW9CBUojyDdTGw="
   },
-  "org/junit/jupiter#junit-jupiter-params/5.14.2": {
-   "jar": "sha256-BthnOrFhdBF+uup8ydwIgJ23o5T12T79JANi2IPQHfA=",
-   "module": "sha256-9VHVeJrqNQzfsYFkyp2a/1bgyYIsfG32HTF3ZL6LQA0=",
-   "pom": "sha256-CuKLm95MW9YCVeCb7vGRXAfvL5gdO49HyLSIeVGJFuY="
+  "org/junit/jupiter#junit-jupiter-params/5.14.4": {
+   "jar": "sha256-KPKo2rW50lmxj6awulpvMCy8cN2HX0IDLqnjr+oJqHA=",
+   "module": "sha256-uIRYK+Mjt9O1EU28KA2xOxXdBwA5CwMXuY1rl/nY4MY=",
+   "pom": "sha256-qxorS7W3Skrqwf0iDM861g8nm7ehU7awuCMs0+2B9is="
   },
-  "org/junit/jupiter#junit-jupiter-params/5.8.2": {
-   "jar": "sha256-0cItb+VINWjAjIkT80q9IwNJDDSAzmwYouoxxl5EECo=",
-   "module": "sha256-UCPk4+wVbsa9PPZV8wcM/Fo+iq1dUbS74CWnkulJjXM=",
-   "pom": "sha256-tGngEBcBfYW8AlIlMCBS+kXPK1n5QVhCRzlGtPpJx8Y="
+  "org/junit/jupiter#junit-jupiter/5.12.2": {
+   "jar": "sha256-OFSzrUNJBrgn/sR0qg2NqLVunlbV/H8uIPw/EuxL6JQ=",
+   "module": "sha256-ioIpqKD4Se/BzD/9XPlN4W6sgAYcX5M5eoXAk8nX6nA=",
+   "pom": "sha256-ka2OSkvzBCMslByQFKyRNnvroTHx21jVv+SZx5DUbxc="
   },
   "org/junit/jupiter#junit-jupiter/5.13.4": {
    "module": "sha256-RpRiJ8KWfRZZ6VX1PTTshzGBHUr0AcKsfWRveTx44fk=",
    "pom": "sha256-q3sscJnzXPorMVmhpaQLlO414hKyWo172XwSJ7+u5Y4="
   },
-  "org/junit/jupiter#junit-jupiter/5.14.2": {
-   "jar": "sha256-7gTJsMUyE2pLxKhTH+VKIsY3uTppC8BkcYNXWE0eca4=",
-   "module": "sha256-yjO7T4OBTaS6iffR9w0zNieo/Pab5G2cf9973XACpr8=",
-   "pom": "sha256-6IK8iSW+9JsonGrn/GcKd0zmT3eer9dHuKo9ioqGfjo="
+  "org/junit/jupiter#junit-jupiter/5.14.4": {
+   "jar": "sha256-pXPJqZr3PhiJ0dPtfhIGfIXP9qghuWoZFuXMzMN1rlg=",
+   "module": "sha256-hOYzUerPVhvxLgRgGfCtso6N9U+WC2tRcspZTT59+xk=",
+   "pom": "sha256-R0SH2q7xXjv2oKgLg4jtECq25qoIQyy0U9E9dZaAOdY="
   },
-  "org/junit/jupiter#junit-jupiter/5.8.2": {
-   "jar": "sha256-T1wcxkMiRM0W42qg4Ct0vONKgf+VoT1j1QlR7Ezj9L0=",
-   "module": "sha256-2d9Hs8dDGIOrHx8dggwpgOvL11PtxMgrmb9ewsUzrS4=",
-   "pom": "sha256-Q/Vic+es8z4PW10Qecf/pCRTHwHieUqdZHOt/RCkXS4="
+  "org/junit/platform#junit-platform-commons/1.12.2": {
+   "jar": "sha256-5oOgHoXfq+pSDAVqxgFaYWJ1bmAuxlPA2oXiM/CvvBg=",
+   "module": "sha256-ZMeQwnpztFz8b4TMtotI92SQNIZ+Fo1iJ1TUlmkrwic=",
+   "pom": "sha256-TyuKkGXJCcaJLYYi1VO2qwpwMhYkSZ47acEon1nswHc="
   },
   "org/junit/platform#junit-platform-commons/1.13.4": {
    "module": "sha256-Gnot58eYmV+5eyRNbvnpnDpXmbV6D7rNaElrp+6BWdc=",
    "pom": "sha256-RKWQ1nrsTSdskMUVj+EEePITPwoj7DLPqzqlXUK4aIM="
   },
-  "org/junit/platform#junit-platform-commons/1.14.2": {
-   "jar": "sha256-kRf5qtxmOsVQrl6B2NOrnx4Juy40wW5goesWM6F7zAY=",
-   "module": "sha256-LIpzAEQQ2y0nkUEBq+hnLcackhHD0ziuNHHZSisratI=",
-   "pom": "sha256-b6pnFLuLb4V7Gz7Tthz5EOv9rZPyWDJ506T9RWVa+cU="
+  "org/junit/platform#junit-platform-commons/1.14.4": {
+   "jar": "sha256-VcigwGmsG8Th+Luya16ulcvRDk/xsjJIRBq2GmBzgeE=",
+   "module": "sha256-sZqAeYwHWJr03/IA+F0JHqgtTHyRjgFEf6BeVZfXojs=",
+   "pom": "sha256-13voFwjPmDbbegmQjm2eTZTFJ+CQvVlMxK8GcRudhT0="
   },
-  "org/junit/platform#junit-platform-commons/1.8.2": {
-   "jar": "sha256-0uAV/KcTDnmvL0YI3FRBXksQtZLXczPey0saJ0wYUFA=",
-   "module": "sha256-NChH0wRv6kNVlWkttPBdXwOeDh0eIE9NV1WQJVcIJiY=",
-   "pom": "sha256-zoUuNMahhKpsgO6N8EcXE6dAgTQTTwjjwcPdh8a1mrc="
+  "org/junit/platform#junit-platform-engine/1.12.2": {
+   "jar": "sha256-zvDvy1vS4F4rgI04urXGVQicDDABUnN250y2BqeRHsg=",
+   "module": "sha256-+Xsxk2wRnAgtTQOM3resDmVvRR2eXX6Jg9IqJONvoQM=",
+   "pom": "sha256-lICxinlldp0Ag8LLcRBUI/UwKo8Ea7IEfm2/8J84NJA="
   },
-  "org/junit/platform#junit-platform-engine/1.14.2": {
-   "jar": "sha256-WkXEMHY6JsbFVHHhktivu2RDlWvBFrfmeWuNeJpaFG0=",
-   "module": "sha256-rJRHEJU5b12sFYUmoSVj/dUEkq57Km9JH62ixRsHS+s=",
-   "pom": "sha256-k2qlp7HfWDlzoyJ/y9uV6nTjHhvrGOqGmS7JBlPwqGo="
+  "org/junit/platform#junit-platform-engine/1.14.4": {
+   "jar": "sha256-PH8/hKZ0eu8Ntr1f3Spsj+NxMuZTyTm9Zzhzd69m2Rw=",
+   "module": "sha256-9UQm5AbZfpqapokboWJ+Jb6gxUhZNV9U0ai0SKyq2vE=",
+   "pom": "sha256-GArxVHKsackZAvu9IQVm54qC/W005j0/utpof1FhTmQ="
   },
-  "org/junit/platform#junit-platform-engine/1.8.2": {
-   "jar": "sha256-C30AD4w+jl99a4GWSZNue5k4MU6HyPmDgFIY6ldWflk=",
-   "module": "sha256-66d7Nu/fdaZ/RkODM4JfnkSPVQ1SHnJJ2VA1hYDuY2s=",
-   "pom": "sha256-AWhkMmYGDtko71qBgjAD7PrnmpqMC7/Xb0IBxsnXccU="
+  "org/junit/platform#junit-platform-launcher/1.12.2": {
+   "jar": "sha256-3M8sH6Cpd8U60JSthZv93dUk2XWUt2MHrXh95xmFdX8=",
+   "module": "sha256-UKBqBDdOMA57hhWIxdwNAhQh4Z8ToL2ymwYX/y/ehdE=",
+   "pom": "sha256-YZFFzSFdMiJTcr5iW7ooaD10FC/uGl39scZLUv6cC1E="
   },
   "org/junit/platform#junit-platform-launcher/1.13.4": {
    "module": "sha256-EV93RVdA4MPFOYvN2EHIqmmcLYACsRAPKuemQ9lAWSg=",
    "pom": "sha256-OuOHauC4fbi96hJ5ryuXjaKfE4selfYFoD2aUtE529I="
   },
-  "org/junit/platform#junit-platform-launcher/1.14.2": {
-   "jar": "sha256-HfxXdiDdEx6Ddl9mKsqhCaLfV1KgOZ8DTIaKyHMyOvI=",
-   "module": "sha256-TlbYQ96bbUO3CC/Ux0IHDSp9+rUZL7oaKQCYDwa+MTk=",
-   "pom": "sha256-BFn8NaM0Pr/qeOt5MvpB7OdtgyQ3A1MAsEjnpC6A5wk="
-  },
-  "org/junit/platform#junit-platform-launcher/1.8.2": {
-   "jar": "sha256-giFWQJ/YPmguTFGZs0YAVCmbU4oFjCxtD1ybalvbdZQ=",
-   "module": "sha256-4XQA7HvnYIwfiI1yG0MAHpc2wVDUD5jIoLzalWPYyus=",
-   "pom": "sha256-tfancaautzyJpud/Vtcp9LqOta/dDxD0TbRNaq25UJU="
+  "org/junit/platform#junit-platform-launcher/1.14.4": {
+   "jar": "sha256-do1i8bKlI3E7cC21NgnCMK9iu9ZF/CwHp9eU302jIig=",
+   "module": "sha256-mXF3mHBCsgZm+3oBxyduShBoIPLeF5/6CdlWM46LBZ8=",
+   "pom": "sha256-EZenSsK01xFy9Wy5xLCeVMAB5q6J9Gp4c7OMbmtgi9U="
   },
   "org/latencyutils#LatencyUtils/2.0.3": {
    "jar": "sha256-oyqf+gay9OAcU2D4+d97xdlFSl03PNjzYTR/paVxZew=",
@@ -1789,19 +1944,12 @@
    "jar": "sha256-ZZOFJv3DEbs6HAAV6xyKC+gVFaqZjyK59OkvG2aOT2M=",
    "pom": "sha256-tm0N+BqrLtL6U8mQ6pDC8fkVAxvIXkGGAt5M+40q1+g="
   },
-  "org/mongodb#mongodb-driver-bom/5.6.5": {
-   "pom": "sha256-JL0tifFAIOonRYQymYaqO/26sen4oH0JEyKBmtsq8qE="
-  },
-  "org/objenesis#objenesis-parent/3.3": {
-   "pom": "sha256-MFw4SqLx4cf+U6ltpBw+w1JDuX1CjSSo93mBjMEL5P8="
+  "org/mongodb#mongodb-driver-bom/5.8.0": {
+   "pom": "sha256-eXyVZmbLk8tf308DfysjUtqJIEGpHSoZN0qg873xBTQ="
   },
   "org/objenesis#objenesis-parent/3.5": {
    "pom": "sha256-up+Z3fcpbWwF5EKdhEN52gFxrVboJ2RNdtVHu3PBz0o="
   },
-  "org/objenesis#objenesis/3.3": {
-   "jar": "sha256-At/QsEOaVZHjW3CO0vVHTrCUj1Or90Y36Vm45O9pv+s=",
-   "pom": "sha256-ugxA2iZpoEi24k73BmpHHw+8v8xQnmo+hWyk3fphStM="
-  },
   "org/objenesis#objenesis/3.5": {
    "jar": "sha256-b1q9Qs8+vA8r2uc9vFeCD8Shy4kwSShB4p6an53MhuA=",
    "pom": "sha256-BSjmTxaXywaZOnlRcXd8bSSkJcmuDdKY7GQBhO30Zag="
@@ -1809,143 +1957,138 @@
   "org/openrewrite#rewrite-bom/8.43.0": {
    "pom": "sha256-aTTMvsnwC5QFTU6bRoUsacosiUeinr4iC1/tgpsw3e8="
   },
-  "org/openrewrite#rewrite-bom/8.79.0": {
-   "pom": "sha256-TUuYOjiEJuq35xusJeIPGD69dLHqXfjV1dXQDZlTR7c="
+  "org/openrewrite#rewrite-bom/8.83.0": {
+   "pom": "sha256-ogyU1TnWHSp7dtPWvlExkWKKP3L6jOCzCd7q5QRq0Uc="
   },
-  "org/openrewrite#rewrite-bom/8.81.6": {
-   "pom": "sha256-TvJDYuygE/mwH4NrDf6muPoPH6me3Uax5zvOYUZqvf8="
+  "org/openrewrite#rewrite-bom/8.88.0": {
+   "pom": "sha256-e4M7Un9RQlYsb4arBC5yA7Q2R2/T+NGmvPxsJ1z7czM="
   },
-  "org/openrewrite#rewrite-core/8.81.6": {
-   "jar": "sha256-QEXRMhoktibFtFav6jnvf4LF319QVpHR9kypVVpf9Z4=",
-   "pom": "sha256-xe1TTDqh9ZVyHR2rUtslp7scJrS3KkfIQNFjm7SJfb4="
+  "org/openrewrite#rewrite-core/8.88.0": {
+   "jar": "sha256-Ucqt+irdawg4LgHtu84Vg7eTZQ9PKh2IttRxN0j9qPU=",
+   "pom": "sha256-k1IM2H4cWcFtn8hVlPFVCCm3BPsoiiAgt9IRntd0ZqQ="
   },
-  "org/openrewrite#rewrite-docker/8.81.6": {
-   "jar": "sha256-nlbJXJ9l07bpVwaEvCQXojKy6aNMI0ocHv1RrzHboy0=",
-   "pom": "sha256-nxu3nlEj4lgcqufIJtwPMZ2PKWn99W/c4slgQBw4HsI="
+  "org/openrewrite#rewrite-docker/8.88.0": {
+   "jar": "sha256-HpNyt9KEGx2lqPb10Fu948E2O4LRIampMDGo7NRl5Fw=",
+   "pom": "sha256-pFi8PFkz+j7R62KcARanCRoomGTctaJbhT9igwldUTc="
   },
-  "org/openrewrite#rewrite-gradle/8.81.6": {
-   "jar": "sha256-fUTvKL/axS1FPLgKEe1CdZQsIKlgzU1ZWRWrL/8Lz+0=",
-   "pom": "sha256-SIBua9EZnHI4Vr6f/SVHYL/15s8Q7onRO4VLNoSMbZI="
+  "org/openrewrite#rewrite-gradle/8.88.0": {
+   "jar": "sha256-peK2/arlXZXRCF4qgF4tHGJa1jU+deV6RMQWSCOJERM=",
+   "pom": "sha256-vM2+coW2wefft2nd4/bUGuao5yW11qf9y8Fz/vSZ6Jw="
   },
-  "org/openrewrite#rewrite-groovy/8.81.6": {
-   "jar": "sha256-uWPXUVbTT4SnFY17fJdIEw0z525mPIViPXeqav3E9BQ=",
-   "pom": "sha256-F7DwQ8daXkoH5JelJXRA8fxO07FVTHwVtbN5pYQTpDE="
+  "org/openrewrite#rewrite-groovy/8.88.0": {
+   "jar": "sha256-IBjkP7ucwyEeAeyDV8J9voTUqHxelFP0P6tu4MnOx20=",
+   "pom": "sha256-gRlUz3Z3aErcBEr1TX2wprE22vHH0JE32v6T0YLunwQ="
   },
   "org/openrewrite#rewrite-hcl/8.43.0": {
    "jar": "sha256-6XtijdTRnCMBseND0BS4Hi62zBNHq5eg70696Y+gZlI=",
    "pom": "sha256-aOZIF6ywP9bSUdQKyNqQZUS+moBjWCAjp5h1Pgfk25Y="
   },
-  "org/openrewrite#rewrite-java-11/8.81.6": {
-   "jar": "sha256-PKHjfNuhe+lBRAluzwgRqDZinYG2XTXHu5KTPb1P7+E=",
-   "pom": "sha256-rT2oaAGGj5lR9zlQwIMD2vappuwR1g5XynuXo5+REuQ="
+  "org/openrewrite#rewrite-java-11/8.88.0": {
+   "jar": "sha256-J1B+BS8acJnbXUzDv8X8vvUTbCz/M9RF8wYuSNLg+sY=",
+   "pom": "sha256-bU5JznvejQiA3N7CyQ6rhq1RL65utS+/iJPoPI1Axg0="
   },
-  "org/openrewrite#rewrite-java-17/8.81.6": {
-   "jar": "sha256-peIWpBwE01aopCgTDyQWlcbhXgq1HlRaBvw5lg2t+cI=",
-   "pom": "sha256-acbDVjzV23rOB3dPHZKjHO0St5DeW9FlqJ3GQQNYMhQ="
+  "org/openrewrite#rewrite-java-17/8.88.0": {
+   "jar": "sha256-8zMbsAYaDzeGnoYKOPW0Dw3Fht2qCy15LAg+aTSWfhg=",
+   "pom": "sha256-wnj6y5fTSkfKfZQ8ToSJ2yrN378IQlUD49Cfq5pDDsU="
   },
-  "org/openrewrite#rewrite-java-21/8.81.6": {
-   "jar": "sha256-MBnNScsv22azKT0+Fuoms66vs84mq8rTLl/SvSG/aOY=",
-   "pom": "sha256-7lvxYmP2sPZX76NInuIxUjPz53EpLIipDLvb7oBXAoE="
+  "org/openrewrite#rewrite-java-21/8.88.0": {
+   "jar": "sha256-JFtY2VJEbb/jjhwJjXe37qU/l4AVd0Mx1CRGPVRb/e4=",
+   "pom": "sha256-2HE44/EXBfGrO9c8NZTCUfzTEgLFIE6thSRGJGy4arA="
   },
-  "org/openrewrite#rewrite-java-25/8.81.6": {
-   "jar": "sha256-pwepwj5L/LGb0iHFYzcaVC+CAQWqJLZZxy4/LElEXKc=",
-   "pom": "sha256-lzXUzjxMNpz/zNG4wdOOHBWPB6T3ZzybH/VDztaequc="
+  "org/openrewrite#rewrite-java-25/8.88.0": {
+   "jar": "sha256-lanrgrrmZ1o5AILsG/gpzmZnWUp8NvWaiY9kcfWKNX4=",
+   "pom": "sha256-bkL2Z6i+YbV9wffWHX6ejch0xB8vaHgG2Hh8ShzdiYE="
   },
-  "org/openrewrite#rewrite-java-8/8.81.6": {
-   "jar": "sha256-lq++Cn4vAbMxZPEMfGCmVoPxZkEkyaqq51Eljovt6dE=",
-   "pom": "sha256-aG+3+ZmZ3eCvI1QQvj+m1D8fzijxt/bzNJN88Kg/2yU="
+  "org/openrewrite#rewrite-java-8/8.88.0": {
+   "jar": "sha256-WYH39YYg4fQdKf2/ZFiXv66u2NpWjs++AvFDS8PmCkE=",
+   "pom": "sha256-XyorTUtnvNMeicyIHrnNUVu6rzDfQbhdNJ5IIzcCYco="
   },
-  "org/openrewrite#rewrite-java-lombok/8.81.6": {
-   "jar": "sha256-r/cn7ffHcsFXFKeEEWrVLO+L3+o8YKes+q+zod1ml5k=",
-   "pom": "sha256-iEOa/jCr8b0j/tLjS0Bs7IILHDokAu7h6WX7AhYTuKs="
+  "org/openrewrite#rewrite-java-lombok/8.88.0": {
+   "jar": "sha256-noKp1jzYmi5xVu2goBK7RTnGCzm4Qh0rwLTClhfGrgw=",
+   "pom": "sha256-aUrDGnVaLpnRBsAj4zc8E4S4TwUdcp1x3K6fm6Oo5jo="
   },
-  "org/openrewrite#rewrite-java/8.81.6": {
-   "jar": "sha256-CyEKcOmewSYQxG2J+Zh8MVLs2+bljsfBiG1gfYcOuq4=",
-   "pom": "sha256-+wJHa/zCsk3oXtba4+36FxSXNjeBfJ5lhs+xewaIA/k="
+  "org/openrewrite#rewrite-java/8.88.0": {
+   "jar": "sha256-B4buCVYLr4W528IJbgAFB1MutxL15tdIH5mPnvj3+hw=",
+   "pom": "sha256-AN8USBAoTRKM5ngzZu6CCuuiREGEIdrvlnaBAJ3t1sg="
   },
-  "org/openrewrite#rewrite-json/8.81.6": {
-   "jar": "sha256-X8Wk5H4jZW0eG9n6p/oF25V5Ny50C9axtXLoyRGEAOw=",
-   "pom": "sha256-LD7Upq0Bxwpm/L1rOy9z9+r6KTzaPLWDZV8i2S1J69Q="
+  "org/openrewrite#rewrite-json/8.88.0": {
+   "jar": "sha256-Jyz0DDD7RQNi2jsMZhlFyY1J+wz1irqOXNWGXZYjzbc=",
+   "pom": "sha256-flXfblgemH9SPf7dHOSvhblP3HTG9zmXP8fac9tW5w4="
   },
-  "org/openrewrite#rewrite-kotlin/8.81.6": {
-   "jar": "sha256-FTWeKjHsA2X9xtIQJrp+CyziqXg7PU6DRPl0fkE25cc=",
-   "pom": "sha256-sh+ou/7jHh7Y18MOxfNvvhPOawub6wNffbn5znFaU6k="
+  "org/openrewrite#rewrite-kotlin/8.88.0": {
+   "jar": "sha256-EJOGUlamZ6otb9A6wzK81aR6EXymLZcHZKKxZYrzBB0=",
+   "pom": "sha256-yTptG9/6G3uzJrCdT4ZdrVJ81lpdPWv3ElFZKJzhL80="
   },
-  "org/openrewrite#rewrite-maven/8.81.6": {
-   "jar": "sha256-KvnYbc18hpy7Kb/CakB17u8+IuA32saGI/0mUi0CNcs=",
-   "pom": "sha256-ovtowv1L4qT4BRkBXEIicx30xitDYl6PbxsoL9czKlo="
+  "org/openrewrite#rewrite-maven/8.88.0": {
+   "jar": "sha256-uyY7ZcfzAyUie1aANbi1Pqq4JCqJKfS5HBdl5DDqQj0=",
+   "pom": "sha256-sqdsHs10tAxfXlsiqlCZ0lqOpY69DeAeN8Rq3kHF7VY="
   },
-  "org/openrewrite#rewrite-properties/8.81.6": {
-   "jar": "sha256-I1JrER+2xBJ3vhixCFritWQKfujwPp1f41m4/hs+UMU=",
-   "pom": "sha256-weNDft1XuuLC2gCs1Yyl/DVcHYWOux+8FfcB36121c4="
+  "org/openrewrite#rewrite-properties/8.88.0": {
+   "jar": "sha256-yOjQDPmplh3JLKXkaALVK7k0gxXMj9uDMyYcuPbcam0=",
+   "pom": "sha256-wfdPsdlOPzZEj13T1+1pQbo4+ftI2J4h1jadto1X43c="
   },
-  "org/openrewrite#rewrite-templating/1.41.6": {
-   "jar": "sha256-tYRt09zoo1kVmbttz/88mScRQS5d/yqhEaSA6yULfQ4=",
-   "module": "sha256-uwn9/eUklyFdRsV727y7JiqZT/pi9B2nyBl51NTnU6A=",
-   "pom": "sha256-NP7dtTwDvcxN36Nsf0qW6hq3KB3RHxNE4qKXC1uXvd0="
+  "org/openrewrite#rewrite-templating/1.43.0": {
+   "jar": "sha256-TOubY5GqhjEp1J0bKFpISsl8TebnHpHuAdU/nyNVeqY=",
+   "module": "sha256-ZzOuR0OQzWzU1fj4FbvCWvxzTOqUaH3fonFNSPqRzNg=",
+   "pom": "sha256-gFLeRT9gQp6D1dFFwQ3IMywPXqN1bbyhNWlugCaKgEI="
   },
-  "org/openrewrite#rewrite-toml/8.81.6": {
-   "jar": "sha256-YC1sr2cYJf8aj9fR1WOXryxmKw+9H5azykGtyOv0sew=",
-   "pom": "sha256-fxjewocEUV/RmlwSvxfvygCKBgXIren1j1ugf8N0p08="
+  "org/openrewrite#rewrite-toml/8.88.0": {
+   "jar": "sha256-Ihk58GwsF8qY3g8xegVHlUPkA2kDoFFEe2gPoTOBpXI=",
+   "pom": "sha256-jH1/zhn4ljgeh0qVMVhWa9F1H6Tk8EnfMqjpTbCneMs="
   },
-  "org/openrewrite#rewrite-xml/8.81.6": {
-   "jar": "sha256-2WCaEYF8Vc2qFZfWCMLPuv9+kbao++Nbt2vLmMq4TTs=",
-   "pom": "sha256-9yWwRArkvayAQlkSSk71yqt7ZDISomxLIjzou8Gtqbg="
+  "org/openrewrite#rewrite-xml/8.88.0": {
+   "jar": "sha256-E+QGdqgnrc1fY3soRhcGhAlkWVZVXm1ScDwnn2CqHxc=",
+   "pom": "sha256-Ig6fuheP22gtHa3/9Bohapu7e6+cWvPQYrVss20YSPQ="
   },
   "org/openrewrite#rewrite-yaml/8.43.0": {
    "pom": "sha256-72t+CkLZ1z/JSDj5GV7NAloMFwawqbmybz22VT3NDPc="
   },
-  "org/openrewrite#rewrite-yaml/8.81.6": {
-   "jar": "sha256-0Up9p/LWh8PcHIFzGR3fVUuBBbsy0d7vcaFPlQ+txoQ=",
-   "pom": "sha256-7YMo6Xo71laVKpep7DjopCziULS+5+qCzaOd/DEwSIg="
+  "org/openrewrite#rewrite-yaml/8.88.0": {
+   "jar": "sha256-Ciy+9ysgjNENJ8OiM+kJqX2AAYi5ydOGOhZx7O7Ec3Q=",
+   "pom": "sha256-XcHhhMMB/7I2sMPuco0KRfCgikrlC6TZk2D8ucQFxLg="
   },
-  "org/openrewrite/meta#rewrite-analysis/2.32.3": {
-   "jar": "sha256-xZ9HK68zNExkchMLKkPpTCbFb9tilvIs2zwiMcFSp+k=",
-   "pom": "sha256-32coWrIdmTGoXPzCwVpqKrpiSlhPwBwfKvnDaC/5IBw="
+  "org/openrewrite/meta#rewrite-analysis/2.37.0": {
+   "jar": "sha256-P42svKweHNsEnPy1htPALaco7bjLdbd5kRcPac2omnM=",
+   "pom": "sha256-VH2nN7m2sUBplv3r8ufucqrrYfqCTGoNLWS01m6Khnw="
   },
-  "org/openrewrite/recipe#rewrite-github-actions/3.22.0": {
-   "jar": "sha256-Gb56RUrqY/rHKv/QNZnTy7OjW4+TaR3B0gYglB2Vitc=",
-   "pom": "sha256-B+JPpwkd80YqCR17W+hExGspOwhjstsF4mkffCa6+1U="
+  "org/openrewrite/recipe#rewrite-github-actions/3.28.0": {
+   "jar": "sha256-mqMe67CyEBBXA+yTWQ2/SjwCuxL9RPxdoRoZi2EsTdg=",
+   "pom": "sha256-AD1BLGreBS9PNlEUCsLaoceds85S5GzP6V8+wJwIncs="
   },
-  "org/openrewrite/recipe#rewrite-gradle/0.1.0": {
-   "jar": "sha256-zVNmLi3Jm23kY7gVIgIL5v/+RcfYg/CcBbGRGK2smQo=",
-   "module": "sha256-wmim/2z964nkbU5EMJJusk9KDWP9W1SuwToHwFS2zUI=",
-   "pom": "sha256-wcBz4Mvu80uZ3fMWix5Xq5z9BBVt/xlAGwyB0I1ercA="
+  "org/openrewrite/recipe#rewrite-java-dependencies/1.60.0": {
+   "jar": "sha256-TePucBsCaabqUTD1PN+JXoFkwFOx5g8pq3GK6vC5r3s=",
+   "pom": "sha256-LMOzqDLFe3NP5FQ+Ygz6RDymRvTq8PCDHpY5VWRbdlE="
   },
-  "org/openrewrite/recipe#rewrite-java-dependencies/1.54.5": {
-   "jar": "sha256-nlJJYiq7SlaumZkAhWcGNeA+rsjngUF56LKHf7n5kdY=",
-   "pom": "sha256-7XkXmEZYOoWs77GGCRKC3kwfd+anW2PTl+6nuvAtMIU="
+  "org/openrewrite/recipe#rewrite-jenkins/0.37.0": {
+   "jar": "sha256-xFqdAM3lrPIeK0UY+iv/41AFiQUxqcoLGNrbDZBkSa8=",
+   "pom": "sha256-t3Dko8updP/zatL0qVknFhslm6xZtQNrapbG34YqUCE="
   },
-  "org/openrewrite/recipe#rewrite-jenkins/0.34.10": {
-   "jar": "sha256-VE9JX9rnfaid6h3IWhE7ESCrmMY2MRQLi4SaTCyzRH4=",
-   "pom": "sha256-lWUATS1OozA6bmF8up7THv1M1LPkVePRefsR8aioSFY="
+  "org/openrewrite/recipe#rewrite-joda/0.10.0": {
+   "jar": "sha256-tTrkxV2A/ccOjZnvOwSHY4VYdfa1Zs0+2vscq/KWnbc=",
+   "pom": "sha256-yUjQt5l1QdFHXvHsepG2mU36j6LX+hnFXnq7t3gtCJs="
   },
-  "org/openrewrite/recipe#rewrite-joda/0.8.3": {
-   "jar": "sha256-rNprMglEuukiGCbcCWVBMapWUQUwFCxjxQpIldd6TU0=",
-   "pom": "sha256-/L1gcnflCabD5H7oqEi8BKVgZ36kXtN/SnDJpXXkXXM="
+  "org/openrewrite/recipe#rewrite-migrate-java/3.41.0": {
+   "jar": "sha256-TbJ01dCh3DVawP5Rg/LgOAZfIrOgWsk9fikYVrzC68k=",
+   "pom": "sha256-b3vwKxBDUAiYRRRetzONG+pOOljKWwQYwipnEkJY8V0="
   },
-  "org/openrewrite/recipe#rewrite-migrate-java/3.34.1": {
-   "jar": "sha256-+Cv/+4W2sqETw8/s7FNIKXIB1eFNpnEse/5mw0XpnHI=",
-   "pom": "sha256-qm3lPq3fMouOLFWbwoNan4aK6mJ82EO6Jk+kUaSejxs="
-  },
-  "org/openrewrite/recipe#rewrite-recipe-bom/3.28.0": {
-   "pom": "sha256-+NgK/p6NgPNDa0ttXDDjWNQEKAuBlnAhNabBkIDSROE="
+  "org/openrewrite/recipe#rewrite-recipe-bom/3.31.0": {
+   "pom": "sha256-IRCTY6z2z3rmDNnBaRzcrWfiLlmeBhg/FauAKI7Y8Fs="
   },
   "org/openrewrite/recipe#rewrite-recommendations/1.15.0": {
    "jar": "sha256-l9lBb4GjtZnn+FEcNUYWwP+gh5lTsKikhMAedlpIToM=",
    "pom": "sha256-2U/5/BgEFyv+9YWmTVXFVYvSXlIBGLD1WMWDeHzQNiQ="
   },
-  "org/openrewrite/recipe#rewrite-static-analysis/2.34.1": {
-   "jar": "sha256-+PPXRPM4KMyXR/vlH0r8oXF0muoGmLSfid2SvA4Aavg=",
-   "pom": "sha256-mKA7p3qElaQ2FRREDWNNqDUgM1wanqKU5r02z9cQNQc="
+  "org/openrewrite/recipe#rewrite-static-analysis/2.40.0": {
+   "jar": "sha256-H8hakI5uOqn3Zmpdur8pZK4J6Cet6hwc+V62ZoOIA6M=",
+   "pom": "sha256-JKoZAZnEmLdqdqWwngsvpQK612G4UKjSTcfc/HQi7p4="
   },
   "org/openrewrite/recipe#rewrite-terraform/3.0.0": {
    "jar": "sha256-eRE9ddUSVt1mNDwzNfQAf6x7tfUuEcAbBme+dChn9fQ=",
    "pom": "sha256-wty/DCXqoHDIMFh1EN5se/KMb8Ht22eHE6Sd9JGqwpk="
   },
-  "org/openrewrite/recipe#rewrite-testing-frameworks/3.35.3": {
-   "jar": "sha256-2t2Tk3EjGO0dO/yKMdjV7hb7tPWNAsLv6QHwaF07iyc=",
-   "pom": "sha256-8w5Yijr2AiwcWTpJpPG97jZJ7Bj8MS6xosfxcdSpkwc="
+  "org/openrewrite/recipe#rewrite-testing-frameworks/3.43.0": {
+   "jar": "sha256-uJ+azzs2qFYlp9fj8l1HBf4MpZnJb8I2RpFf9/6NR9s=",
+   "pom": "sha256-ck0bQJtso0yKlF46v6J2AiRMTAfSm/7R6z/R3ET1zNI="
   },
   "org/openrewrite/tools#java-object-diff/1.0.1": {
    "jar": "sha256-jc8DgdMGxSI86kwKy4Sv1WkexutB4Lajbdooigx+xNw=",
@@ -1955,10 +2098,6 @@
    "jar": "sha256-R0PhzrIaeXvBeG6Ws9hkVOm60tQ0cw1wUOlq7zRIVv4=",
    "pom": "sha256-tyc2oU6oNIhh9GeB/6R4gcZnm5YGn5tNf6/TcwD3Ytc="
   },
-  "org/opentest4j#opentest4j/1.2.0": {
-   "jar": "sha256-WIEt5giY2Xb7ge87YtoFxmBMGP1KJJ9QRCgkefwoavI=",
-   "pom": "sha256-qW5nGBbB/4gDvex0ySQfAlvfsnfaXStO4CJmQFk2+ZQ="
-  },
   "org/opentest4j#opentest4j/1.3.0": {
    "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
    "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
@@ -1983,42 +2122,54 @@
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
-  "org/ow2/asm#asm-bom/9.9.1": {
-   "pom": "sha256-6XiDGaZk6tWHmD4Lwx7j2oY3Ohn0LcIhDtqMmbTUcAE="
+  "org/ow2/asm#asm-bom/9.10.1": {
+   "pom": "sha256-cJRy1pz3hdS2ee7g5uBXXUsQRHbd81Jl7xEX5zwSnNQ="
   },
-  "org/ow2/asm#asm-tree/9.9.1": {
-   "jar": "sha256-DzVVCWtyC4ILusqwtRVYm+4CAL7gmb2hTFYXOK6De6E=",
-   "pom": "sha256-Z/7kRrpRKHEwBzjw+Vb2GlAKhS9oYf9w8KPHvwwPpAU="
+  "org/ow2/asm#asm-commons/9.10.1": {
+   "jar": "sha256-bQq++3y/ly6hbts37BSDU3JQUGOkX5dqt+qIntlJeJU=",
+   "pom": "sha256-zrLEPzonPbiK+GUtie1jEvPpGhoeD/xveCMWknjPeVw="
   },
-  "org/ow2/asm#asm-util/9.9.1": {
-   "jar": "sha256-xeu76vaBJq8JS0L6SAD1m8RBOr0C2Vua761yLNJX4gc=",
-   "pom": "sha256-Unlp0IpNdfm9r5y/ODfphpaimJC8AX2V/Kb/gQ8NcEw="
+  "org/ow2/asm#asm-tree/9.10.1": {
+   "jar": "sha256-PfsNW2oQbNQLWyUOOZNfvy+Sf0R3VGpTaaOsYJzwUGs=",
+   "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
   },
-  "org/ow2/asm#asm/9.9.1": {
-   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
-   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
+  "org/ow2/asm#asm-util/9.10.1": {
+   "jar": "sha256-G7mdCR+6JZfcbVEZPpu88NhEfn7Za9jwGYsYFS8JZVw=",
+   "pom": "sha256-/OorrXho7RiUmi5xxAzybeFRbRZEDmP1hcPgXShcDSs="
+  },
+  "org/ow2/asm#asm/9.10.1": {
+   "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
+   "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
   },
   "org/projectlombok#lombok/1.18.46": {
    "jar": "sha256-AfexoBXjPiti1fXzcFMwY1erFBX9GB/Lp3lPXRmMESY=",
    "pom": "sha256-KU6YfPJrN+2d4bl9MgOQkNJ8WH0OBM6irkd2b6cDiZU="
   },
-  "org/slf4j#slf4j-api/2.0.17": {
-   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
-   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
+  "org/reflections#reflections/0.10.2": {
+   "jar": "sha256-k4otCP5UBQ12ELlE2N3DoJNVcQ2ea+CqyDjbwE6aKCU=",
+   "pom": "sha256-tsqj6301vXVu1usKKoGGi408D29CJE/q5BdgrGYwbYc="
+  },
+  "org/slf4j#slf4j-api/2.0.18": {
+   "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
+   "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
+  },
+  "org/slf4j#slf4j-bom/2.0.18": {
+   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
-  "org/slf4j#slf4j-bom/2.0.17": {
-   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
+  "org/slf4j#slf4j-nop/2.0.18": {
+   "jar": "sha256-QOa+J9WD2IQYPKRmzSAgMRJpHyoHWmUOno1cLlGqX0k=",
+   "pom": "sha256-u8QRbgk9rCG7p6zETjctKIvyMJub8DE/PJLTRs3kDnk="
   },
-  "org/slf4j#slf4j-nop/2.0.17": {
-   "jar": "sha256-Nxb4NknsZhYaLt79T0nfNNHdHFHNz5QZlsaYcmDwqCk=",
-   "pom": "sha256-5eVI3OjByXkTin6WyjVFEPoM4QPwpt9TofWyXpKYubI="
+  "org/slf4j#slf4j-parent/2.0.18": {
+   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
-  "org/slf4j#slf4j-parent/2.0.17": {
-   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
+  "org/slf4j#slf4j-simple/2.0.18": {
+   "jar": "sha256-gmi9AYpXCbByCeDYymIho3WEuhvBK6mFuDNagsZIvdA=",
+   "pom": "sha256-Pujj8RjAy41D7iyW2Q2CXGnYSSP0muShTVM6AHAkuZk="
   },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
@@ -2033,13 +2184,13 @@
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/springframework#spring-framework-bom/7.0.6": {
-   "module": "sha256-BWbzrij/gW5oNkc2w5s4RxXqE3tyIXwRJOzv4qPDdiQ=",
-   "pom": "sha256-AVb6cRO+cu6/NI3E8orgclxeKnDz1E4juMDrdn8Cp2k="
+  "org/springframework#spring-framework-bom/7.0.7": {
+   "module": "sha256-6apmYMEqVIBrM6sgp+h1Zd5Aq30HXHceyV2v6FAuNJU=",
+   "pom": "sha256-eXzUb/4oYGqLqEW0jslgo3irKX3BpFBmgedJ5yLsybA="
   },
-  "org/springframework/security#spring-security-bom/7.0.4": {
-   "module": "sha256-IGHRbZIcWfeguZwYX8SS4sPr2xJdmxUKmOZ3Cj2j8Fk=",
-   "pom": "sha256-BlSaYT3cB0LHi3NyVnFlU+3Ae1QVDJdFFAn/ksxSF70="
+  "org/springframework/security#spring-security-bom/7.0.5": {
+   "module": "sha256-x9gJrWe019T3wGUAEMGcjOQnsJQ7RMBVl8tCKiMlcM0=",
+   "pom": "sha256-7brA3IB3Yq46m7M7EtQDVo83pDYYjchBh6CT4iF9jeA="
   },
   "org/testcontainers#testcontainers-bom/2.0.5": {
    "pom": "sha256-u7oTdgIfv04UZjph8QzRr/FKXXT7VfGhS+b9beg9fu8="
@@ -2052,29 +2203,37 @@
    "jar": "sha256-hXkX0jGaTpLcHF4663Wg2shERe0xXnrD2Cu40rKYl38=",
    "pom": "sha256-nLthSu/sbVcp7MrdZMmhnpshg/w6Dgk8APN2rPptC0Q="
   },
+  "org/xmlresolver#xmlresolver/5.3.3": {
+   "jar": "sha256-H+TVuS9wjc24LbzhKRngFx5rXKYsbcpiIEg2JQmP618=",
+   "module": "sha256-DeilBgQ5G2UDnI/6PxQRiSJ+x5rFMyPhPiunKIy3no4=",
+   "pom": "sha256-JhradtnmZ2AI3Kw3ek1FiXSRZrYGVZ9Z8uRepi2Ldew="
+  },
+  "org/xmlresolver#xmlresolver/5.3.3/data": {
+   "jar": "sha256-sMSHrS8+VYvo2CnJFtJFjRCspqW6+npNBSS3CEXkilw="
+  },
   "org/yaml#snakeyaml/2.6": {
    "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
    "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
   },
-  "tech/picnic/error-prone-support#error-prone-contrib/0.29.0": {
-   "pom": "sha256-isaD2tWURXBrMYszMTEX3lS1IN5TwT2v4/DJotuMgio="
+  "tech/picnic/error-prone-support#error-prone-contrib/0.30.0": {
+   "pom": "sha256-1vSrzTcxshXja+qD7VYuFIM8oSKWYyD3JBxy+vMJmTE="
   },
-  "tech/picnic/error-prone-support#error-prone-contrib/0.29.0/recipes": {
-   "jar": "sha256-ljDnrSAOlNZTWRS0ZrBWBHQauZlMTO64XjugX9lksKk="
+  "tech/picnic/error-prone-support#error-prone-contrib/0.30.0/recipes": {
+   "jar": "sha256-LZNy5gD2zSLHtSvzaIBL1SvBYtsJhz+ByyIKCQYsvl4="
   },
-  "tech/picnic/error-prone-support#error-prone-support/0.29.0": {
-   "pom": "sha256-oBFPB3Qje3UEY+dTHcHFTJ1NulHkQ5z/pTGgiyBATys="
+  "tech/picnic/error-prone-support#error-prone-support/0.30.0": {
+   "pom": "sha256-795aPHV84wMXJrBOwcjRbk8uyUHg1b6M37Nmag9Abc4="
   },
-  "tech/picnic/error-prone-support#error-prone-utils/0.29.0": {
-   "jar": "sha256-+VSvxMxMsl7qQtElgrc766sgbAYz8Hel0Sbxi8ESsR4=",
-   "pom": "sha256-s1eIbBMiysPrVc9SCkaklRIZNl9I+w9+tX1kUWPDaSw="
+  "tech/picnic/error-prone-support#error-prone-utils/0.30.0": {
+   "jar": "sha256-mIFmA6ugH4vni12811Nlieqd9Kv4R7LC7jLJi/MvRPI=",
+   "pom": "sha256-OK5rvvWoinfOFVA5dgLL40/8ypjdHniSDNboLQZ0BLc="
   },
-  "tech/picnic/error-prone-support#refaster-support/0.29.0": {
-   "jar": "sha256-pWCuetZrFqp8ZEZlwBhR9PavQux17xBituE+CmhErSw=",
-   "pom": "sha256-/P8JHThW9LIekGELZjb1txmMeslGEt97m0np1twQxvw="
+  "tech/picnic/error-prone-support#refaster-support/0.30.0": {
+   "jar": "sha256-dhlCOiMmuotAq5s48cNTxSBFbm/vJ9M0uQekzxV0gYU=",
+   "pom": "sha256-IxtkV6dy8BBGYBq3cjPzMjTgFsOBv05CjBuZabzlddw="
   },
-  "tools/jackson#jackson-bom/3.1.2": {
-   "pom": "sha256-vg5eRYB/TeVRTR55M/rPc4gSGz3ZvzGjqz+HogBlCqI="
+  "tools/jackson#jackson-bom/3.1.3": {
+   "pom": "sha256-9aDcUnRCPNLH+McXoAG6ttstsNhAFT42JevJ3pWM804="
   }
  }
 }
diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
index b97c5dc1653f..052c2b283e42 100644
--- a/pkgs/by-name/fr/freerouting/package.nix
+++ b/pkgs/by-name/fr/freerouting/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  makeBinaryWrapper,
+  makeWrapper,
   makeDesktopItem,
   jdk25,
-  gradle,
+  gradle_9,
   copyDesktopItems,
   jre25_minimal,
 }:
@@ -32,25 +32,25 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerouting";
-  version = "2.2.4";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "freerouting";
     repo = "freerouting";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-stsU8QwXSrjVpEeMhgrbAKfjIzTDF32uVxluBTbF7ag=";
+    hash = "sha256-u466KolTd2zXRXljLSsxQWTIiVKCdVVcwO2Nm0zc00A=";
   };
 
   gradleBuildTask = "dist";
 
   nativeBuildInputs = [
-    makeBinaryWrapper
+    makeWrapper
     jdk25
-    gradle
+    gradle_9
     copyDesktopItems
   ];
 
-  mitmCache = gradle.fetchDeps {
+  mitmCache = gradle_9.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
   };
@@ -60,6 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
   gradleFlags = [ "--no-configuration-cache" ];
 
   postPatch = ''
+    # Fix reproducibility: mock git revision, honor SOURCE_DATE_EPOCH, and normalize username
+    substituteInPlace build.gradle \
+      --replace-fail "commandLine('git', 'rev-parse', 'HEAD')" "commandLine('echo', 'v${finalAttrs.version}')" \
+      --replace-fail "def buildDateTime = new Date()" \
+        "def buildDateTime = new Date((System.getenv('SOURCE_DATE_EPOCH') ?: '0').toLong() * 1000); TimeZone.setDefault(TimeZone.getTimeZone('UTC'))" \
+      --replace-fail "System.properties['user.name']" "'nixbld'"
+
     # Disable telemetry and contact options by default
     substituteInPlace src/main/java/app/freerouting/settings/UserProfileSettings.java \
       --replace-fail 'public Boolean isTelemetryAllowed = true;' 'public Boolean isTelemetryAllowed = false;'
