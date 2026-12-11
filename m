From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modrinth-app-unwrapped: 0.21.6 -> 0.24.0
Date: Fri, 11 Dec 2026 08:30:44 +0000
Message-ID: <600678.patch.2e6d35ede865@nixpkgs.nixlore.dev>
In-Reply-To: <600678@nixpkgs.nixlore.dev>
References: <600678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600678/commits/2e6d35ede86534a39a2f8650e258faf75f6692af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://modrinth.com/news/changelog?filter=app

diff: https://github.com/modrinth/code/compare/v0.21.6...v0.24.0
(cherry picked from commit d6ff8c6bf43ced439cecd2bd701491dbe586ed84)
---
 .../mo/modrinth-app-unwrapped/deps.json       | 190 ++++++++++++++++++
 .../gradle-from-path.patch                    |  29 ++-
 .../mo/modrinth-app-unwrapped/package.nix     |  66 ++++--
 .../passthrough-environment.patch             |  24 +++
 pkgs/by-name/mo/modrinth-app/package.nix      |  10 +-
 5 files changed, 298 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/mo/modrinth-app-unwrapped/passthrough-environment.patch

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/deps.json b/pkgs/by-name/mo/modrinth-app-unwrapped/deps.json
index 6deeec399330..07e3de9a0e19 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/deps.json
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/deps.json
@@ -171,25 +171,172 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
+  "com/fasterxml#oss-parent/55": {
+   "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
+  },
+  "com/fasterxml#oss-parent/61": {
+   "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
+  },
+  "com/fasterxml#oss-parent/68": {
+   "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.19.1": {
+   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.19.2": {
+   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
+  },
+  "com/fasterxml/woodstox#woodstox-core/7.1.0": {
+   "jar": "sha256-gSZpIKHNxHMGqKK0cmyZ7Imz+/McJHDk9eR32dhXyp8=",
+   "pom": "sha256-+ZXFCx0gl18KjW8OUyK8jRPHiuPcGCcXdoQUlypmzIU="
+  },
   "com/google/code/gson#gson-parent/2.13.2": {
    "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
   },
+  "com/google/code/gson#gson-parent/2.14.0": {
+   "pom": "sha256-grD2aUxXWKuLsH4FYwII1Q9YnUteBP0KBG1Zzfe6PR0="
+  },
   "com/google/code/gson#gson/2.13.2": {
    "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
    "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
   },
+  "com/google/code/gson#gson/2.14.0": {
+   "jar": "sha256-LL0Rm/GWHCh4gxCWPcgLpl9Yze7B3ROci9sSQPqiw28=",
+   "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
+  },
   "com/google/errorprone#error_prone_annotations/2.41.0": {
    "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
    "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
   },
+  "com/google/errorprone#error_prone_annotations/2.48.0": {
+   "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
+   "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
+  },
   "com/google/errorprone#error_prone_parent/2.41.0": {
    "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
   },
+  "com/google/errorprone#error_prone_parent/2.48.0": {
+   "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
+  },
+  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.2.2": {
+   "pom": "sha256-2iNbZWFdkJ47OC3zgoyzzoilrt3KsXPtT/k/PNCXm3c="
+  },
+  "com/gradleup/shadow#shadow-gradle-plugin/9.2.2": {
+   "jar": "sha256-rqYDnab2KTcMEKFxcOjz2o1nPhS++FgL0aZc3kSQc9A=",
+   "module": "sha256-4tXqtRULxjBI6WcI6t6/0XbmOfIsgFFoBVszcQdo3YI=",
+   "pom": "sha256-bO3IWZV0n5H/XNb8Z3H6PfZ4qlZSIl5uoFjNnXmVjGo="
+  },
+  "commons-io#commons-io/2.20.0": {
+   "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
+   "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
+  },
+  "jakarta/platform#jakarta.jakartaee-bom/9.1.0": {
+   "pom": "sha256-35jgJmIZ/buCVigm15o6IHdqi6Aqp4fw8HZaU4ZUyKQ="
+  },
+  "jakarta/platform#jakartaee-api-parent/9.1.0": {
+   "pom": "sha256-p3AsSHAmgCeEtXl7YjMKi41lkr8PRzeyXGel6sgmWcA="
+  },
+  "org/apache#apache/35": {
+   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
+  },
+  "org/apache/ant#ant-launcher/1.10.15": {
+   "jar": "sha256-XIVRmQMHoDIzbZjdrtVJo5ponwfU1Ma5UGAb8is9ahs=",
+   "pom": "sha256-ea+EKil53F/gAivAc8SYgQ7q2DvGKD7t803E3+MNrJU="
+  },
+  "org/apache/ant#ant-parent/1.10.15": {
+   "pom": "sha256-SYhPGHPFEHzCN/QoXER3R5uwgEvwc3OUgBsI114rvrA="
+  },
+  "org/apache/ant#ant/1.10.15": {
+   "jar": "sha256-djrNpKaViMnqiBepUoUf8ML8S/+h0IHCVl3EB/KdV5Q=",
+   "pom": "sha256-R4DmHoeBbu4fIdGE7Jl7Zfk9tfS5BCwXitsp4j50JdY="
+  },
+  "org/apache/commons#commons-parent/85": {
+   "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
+  },
+  "org/apache/groovy#groovy-bom/4.0.27": {
+   "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
+   "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
+  },
+  "org/apache/logging/log4j#log4j-api/2.25.2": {
+   "jar": "sha256-n9Zsn+C+oG+pZmwUeYmkbK+qkrSoh1NpfTlFzEMzjLs=",
+   "module": "sha256-WPeF66u6zDA/Ow5aSF91X9qzKQ9p5JsDT4lj0ngjZV4=",
+   "pom": "sha256-CVYJaiUCQIyVioMXTytqV9yy5bB7uRTISHMrRLirvcM="
+  },
+  "org/apache/logging/log4j#log4j-bom/2.25.2": {
+   "pom": "sha256-Tym32cLZcP0qZpcXa/fd3EFQifYNaW0ov98xsk6S8Rw="
+  },
+  "org/apache/logging/log4j#log4j-core/2.25.2": {
+   "jar": "sha256-5Q23cBQw/5B5gYUO9SekHVGlPdABf1Oghgr8urhXAnc=",
+   "module": "sha256-JRQSc3eFDwR83jJbc7efriEzKSK+tkmiUzr9CEIlihE=",
+   "pom": "sha256-L/9GPTmclAgtmCLCG/v0cOEFHbt9S0XyWw54G8Xg9BI="
+  },
+  "org/apache/logging/log4j#log4j/2.25.2": {
+   "pom": "sha256-HYBXBY0LBcj3clyhrbpoc5y+rHWJjsoGpIymEVRsA+w="
+  },
+  "org/apache/maven#maven-api-annotations/4.0.0-rc-3": {
+   "jar": "sha256-XTSQ9yrTp+gr6IsnYp83xZ/SUxuuURw7E4ZkINXYYr0=",
+   "pom": "sha256-83HUqkRgxMwP4x0W20WC2+eGHvzS5nqvGEPimR8Xx0I="
+  },
+  "org/apache/maven#maven-api-xml/4.0.0-rc-3": {
+   "jar": "sha256-8+OzZCNzxp1MdEHUDroHZeHXROmStiGURS9epUUd/bo=",
+   "pom": "sha256-XxSOOelo08K3a4426hN3mJ8KeetDpqWa5yPZElzLXGE="
+  },
+  "org/apache/maven#maven-xml/4.0.0-rc-3": {
+   "jar": "sha256-BjxCTLR/dRZBJdXuolFnuTHdaU40Jo1QJHN050IR3Rk=",
+   "pom": "sha256-nZZekiyqwDYkl9J7v6UaRI+UydcTYjZnnGhSNwb3KYI="
+  },
   "org/apiguardian#apiguardian-api/1.1.2": {
    "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
+  "org/codehaus/plexus#plexus-utils/4.0.2": {
+   "jar": "sha256-iVcnTnX+LCeLFCjdFqDa7uHdOBUstu/4Fhd6wo/Mtpc=",
+   "pom": "sha256-UVHBO918w6VWlYOn9CZzkvAT/9MRXquNtfht5CCjZq8="
+  },
+  "org/codehaus/plexus#plexus-xml/4.1.0": {
+   "jar": "sha256-huan8HSE6LH3r2bZfTujyz1pKlRhtLHQordnDPV0jok=",
+   "pom": "sha256-uKO6h7WsMXVJUEngIXiIDKJczJ6rGkR9OKGbU3xXgk4="
+  },
+  "org/codehaus/plexus#plexus/20": {
+   "pom": "sha256-p7WUsAL8eRczyOlEcNCQRfT9aak61cN1dS8gV/hGM7Q="
+  },
+  "org/codehaus/woodstox#stax2-api/4.2.2": {
+   "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
+   "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
+  },
+  "org/eclipse/ee4j#project/1.0.7": {
+   "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
+  },
+  "org/jdom#jdom2/2.0.6.1": {
+   "jar": "sha256-CyD0XjoP2PDRLNxTFrBndukCsTZdsAEYh2+RdcYPMCw=",
+   "pom": "sha256-VXleEBi4rmR7k3lnz4EKmbCFgsI3TnhzwShzTIyRS/M="
+  },
+  "org/jetbrains#annotations/13.0": {
+   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
+   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
+  },
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.2.20": {
+   "jar": "sha256-hSTqyQ9+jg8TZog/LGyCDJO/ph3z12hXyNPoA89nMV0=",
+   "pom": "sha256-e2qAtqLSZ2oEIvaWg4EyMVQlUfYbMgxochz7nh9ZCdA="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.2.20": {
+   "jar": "sha256-iDbM/9NYX63amQEkSyDUKQHS881YEFjYQ04v+rzzo+c=",
+   "module": "sha256-yRj1IU0CGnLjdn8nVul9EDpSbgTxQj2jZj79+1hH25U=",
+   "pom": "sha256-SosIbmQxvPYjY39Ssv8ZLhrbkTg4dC5cDupwqN7kKcQ="
+  },
+  "org/junit#junit-bom/5.11.4": {
+   "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
+   "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
+  },
+  "org/junit#junit-bom/5.13.1": {
+   "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
+   "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
+  },
+  "org/junit#junit-bom/5.13.2": {
+   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
+   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
+  },
   "org/junit#junit-bom/5.14.0": {
    "module": "sha256-etPdstdOanfWWuiaykXUaMl7+ZFba8UvRJ1nXk5vmzU=",
    "pom": "sha256-9apHs2ZIPo0fm+8Q5noMZvZq/A8zHJ+WaxMQutYND28="
@@ -229,6 +376,21 @@
    "module": "sha256-pJlI15aokT/22Jl1ITnUl2YxQ7AS3fgEqxzlMuC/1zw=",
    "pom": "sha256-q41bLHzlSaDJEsG9E7yNV0dYOcLneiLlb4DxniPcdQI="
   },
+  "org/lwjgl#lwjgl-nfd/3.4.3": {
+   "jar": "sha256-N99C1AqBTqqXy2D0SoLVp8IOGDYg/pOZVAQMN2cKy74=",
+   "pom": "sha256-Xs6GUniTHhN9lpOH3ZXHYRyv05xmFrfrnNJ1EjIVjwI="
+  },
+  "org/lwjgl#lwjgl-sdl/3.4.3": {
+   "jar": "sha256-3LM6vL2UZVMXa7ZovoDXrcYMudkZq1xx+wH8UcrMTI8=",
+   "pom": "sha256-9bx8et8FyCpn+urkaT1wy+dH+MGch8IVc49P76BbE+M="
+  },
+  "org/lwjgl#lwjgl/3.4.3": {
+   "jar": "sha256-Ru7KVHGDPDz12jwdoBW0Hjuz6xbdPaA/NmiG2hAJZ1E=",
+   "pom": "sha256-119y53vSBpx+hNPlIZmNP9fl9ywtMaGolsvjIoUnV7w="
+  },
+  "org/mockito#mockito-bom/4.11.0": {
+   "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
+  },
   "org/opentest4j#opentest4j/1.3.0": {
    "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
    "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
@@ -237,13 +399,41 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
+  "org/ow2/asm#asm-commons/9.8": {
+   "jar": "sha256-MwGhwctMWfzFKSZI2sHXxa7UwPBn376IhzuM3+d0BPQ=",
+   "pom": "sha256-95PnjwH3A3F9CUcuVs3yEv4piXDIguIRbo5Un7bRQMI="
+  },
+  "org/ow2/asm#asm-tree/9.10.1": {
+   "jar": "sha256-PfsNW2oQbNQLWyUOOZNfvy+Sf0R3VGpTaaOsYJzwUGs=",
+   "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
+  },
+  "org/ow2/asm#asm-tree/9.8": {
+   "jar": "sha256-FLeIDLfIXu0QHicQQy/D/7gydVMqaolNxMQJXUmtWfE=",
+   "pom": "sha256-cUnn+qDhkSlvh5ru2SCciULTmPBpjSzKGpxijy4qj3c="
+  },
   "org/ow2/asm#asm-tree/9.9": {
    "jar": "sha256-QhePN3XJxj+eXhRGdH0ptOyk2RvW515cQ8+jcqR9OMY=",
    "pom": "sha256-0BeI7Y5ujiSsr2y0p73MJzNBYlL6oAIylZ4+Lp3xv0Q="
   },
+  "org/ow2/asm#asm/9.10.1": {
+   "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
+   "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
+  },
+  "org/ow2/asm#asm/9.8": {
+   "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
+   "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
+  },
   "org/ow2/asm#asm/9.9": {
    "jar": "sha256-A9madK0e5ccTNO9nQ39O9P40iMqnyW2GRavHPI4gF9Q=",
    "pom": "sha256-z4Ye8edF1XFUr3muFN80DtU0Hl3NAVfO/NLrfxqgXFc="
+  },
+  "org/springframework#spring-framework-bom/5.3.39": {
+   "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
+   "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
+  },
+  "org/vafer#jdependency/2.13": {
+   "jar": "sha256-FFxghksjansSllUNMaSap1rWEpWBOO4NRxufywu+3T4=",
+   "pom": "sha256-3Ip1HRudXz2imiihDmKF62+3Q/TW46MleRsZX9B4eXs="
   }
  }
 }
diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/gradle-from-path.patch b/pkgs/by-name/mo/modrinth-app-unwrapped/gradle-from-path.patch
index 70cd2dac4a11..ecc4de24c50a 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/gradle-from-path.patch
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/gradle-from-path.patch
@@ -1,5 +1,5 @@
 diff --git a/packages/app-lib/build.rs b/packages/app-lib/build.rs
-index 10ed29b9..97c832e1 100644
+index 10ed29b99..97c832e1d 100644
 --- a/packages/app-lib/build.rs
 +++ b/packages/app-lib/build.rs
 @@ -1,7 +1,7 @@
@@ -34,3 +34,30 @@ index 10ed29b9..97c832e1 100644
          .current_dir(dunce::canonicalize("java").unwrap())
          .status()
          .expect("Failed to wait on Gradle build");
+diff --git a/packages/modrinth-sandbox/build.rs b/packages/modrinth-sandbox/build.rs
+index f3467ea55..ba4301693 100644
+--- a/packages/modrinth-sandbox/build.rs
++++ b/packages/modrinth-sandbox/build.rs
+@@ -108,21 +108,11 @@ fn store_cached_jar(jar: &Path, cached_jar: &Path) -> io::Result<()> {
+ }
+ 
+ fn build_agent(out_dir: &Path) {
+-    let gradle_path = dunce::canonicalize(
+-        #[cfg(target_os = "windows")]
+-        "agent\\gradlew.bat",
+-        #[cfg(not(target_os = "windows"))]
+-        "agent/gradlew",
+-    )
+-    .unwrap();
+-
+     let mut build_dir_str = OsString::from("-Dorg.gradle.project.buildDir=");
+     build_dir_str.push(out_dir.join("agent"));
+-    let exit_status = Command::new(gradle_path)
++    let exit_status = Command::new("@gradle@")
+         .arg(build_dir_str)
+         .arg("shadowJar")
+-        .arg("--no-daemon")
+-        .arg("--console=rich")
+         .current_dir(dunce::canonicalize("agent").unwrap())
+         .status()
+         .expect("Failed to wait on Gradle build");
diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index d93096b5eba5..2589be423ef7 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -7,13 +7,14 @@
   fetchFromGitHub,
   gradle_9,
   jdk17,
+  libseccomp,
   makeBinaryWrapper,
   makeShellWrapper,
   nix-update-script,
   nodejs,
   openssl,
   pkg-config,
-  pnpm_10,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   replaceVars,
@@ -29,17 +30,18 @@
 let
   gradle = gradle_9.override { java = jdk; };
   jdk = jdk17;
+  pnpm = pnpm_12;
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "modrinth-app-unwrapped";
-  version = "0.21.6";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "modrinth";
     repo = "code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SBrnyAqbsgAhzF/7p3OalvhJVN/LyHRo9I7m3MEWVxg=";
+    hash = "sha256-hvmZNz5n7f9U8aLayWQabMQoe4DH9LAEjxHn1N3spJg=";
   };
 
   patches = [
@@ -61,15 +63,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # `gradle.fetchDeps` doesn't seem to pick up a few integrations here
     # Thankfully that's fine, since it's only for development
     ./remove-spotless.patch
+
+    # The apps sandbox doesn't propagate env vars like `LD_LIBRARY_PATH` by default.
+    # They are crucial for Minecraft to find the correct system libraries on NixOS.
+    # Tracking Issue: https://github.com/modrinth/code/issues/8540
+    # Upstream PR: https://github.com/modrinth/code/pull/8567
+    ./passthrough-environment.patch
   ];
 
-  # Let the app know about our actual version number
   postPatch = ''
+    # Let the app know about our actual version number
     substituteInPlace {apps/app,packages/app-lib}/Cargo.toml apps/app-frontend/package.json \
       --replace-fail '1.0.0-local' '${finalAttrs.version}'
+
+    # Ignore running pnpm version not matching the declared version.
+    # Pnpm will try to to download the correct version otherwise.
+    # See: https://pnpm.io/settings/cli#pmonfail
+    echo 'pmOnFail: warn' >> pnpm-workspace.yaml
   '';
 
-  cargoHash = "sha256-YQz/DbTZVx1zpct0d4IMBB++RqFg26zmg2Px/xCPa8A=";
+  cargoHash = "sha256-hLYEfi4KvrD0G/RdylnuZRa3l/19yTPmdZLphrGhQok=";
 
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
@@ -77,10 +90,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   pnpmDeps = fetchPnpmDeps {
+    inherit pnpm;
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-soooHZJ4OQ+MshWMIhpPURZkMMkpFkZa6AEaiEAm3ts=";
+    fetcherVersion = 5;
+    hash = "sha256-ji0BhElj/9ZOcg5yhdTMQI0Znoz8O0tgyrAYSXWSKo0=";
   };
 
   nativeBuildInputs = [
@@ -90,8 +103,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gradle
     nodejs
     pkg-config
+    pnpm
     pnpmConfigHook
-    pnpm_10
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     makeBinaryWrapper
@@ -102,8 +115,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     sqlite
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1
-  ++ lib.optional stdenv.hostPlatform.isDarwin zstd;
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libseccomp
+    webkitgtk_4_1
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ zstd ];
 
   gradleFlags = [
     "-Dfile.encoding=utf-8"
@@ -124,12 +140,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     TURBO_BINARY_PATH = lib.getExe turbo;
-    # Cidre requires a target version of at least 10.15
-    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-mmacosx-version-min=10.15";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Gradle can't connect to its daemon in the sandbox otherwise.
+    # See: https://github.com/NixOS/nixpkgs/issues/581487
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
   };
 
-  preGradleUpdate = ''
-    cd packages/app-lib/java
+  # App has multiple gradle projects with different sets of dependencies.
+  # Merge them together when updating `deps.json`.
+  gradleUpdateScript = ''
+    runHook preBuild
+    runHook preGradleUpdate
+
+    (cd packages/app-lib/java && gradle nixDownloadDeps)
+    (cd packages/modrinth-sandbox/agent && gradle nixDownloadDeps)
+
+    runHook postGradleUpdate
   '';
 
   # Required for the exe wrapper above
@@ -139,6 +166,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export NIX_GRADLEFLAGS_COMPILE="''${nixGradleFlags[@]}"
 
     cp packages/app-lib/.env.prod packages/app-lib/.env
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Pnpm < 12.19 bin shims fail in the darwin sandbox under macOS's /bin/sh.
+    # See: https://github.com/pnpm/pnpm/issues/17750
+    patchShebangs --build $(find . -type d -path '*/node_modules/.bin')
   '';
 
   postInstall =
@@ -177,10 +209,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "ModrinthApp";
     platforms = with lib.platforms; linux ++ darwin;
-    # This builds on architectures like aarch64, but the launcher itself does not support them yet.
-    # Darwin is the only exception
-    # See https://github.com/modrinth/code/issues/776#issuecomment-1742495678
-    broken = !stdenv.hostPlatform.isx86_64 && !stdenv.hostPlatform.isDarwin;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode # mitm cache
diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/passthrough-environment.patch b/pkgs/by-name/mo/modrinth-app-unwrapped/passthrough-environment.patch
new file mode 100644
index 000000000000..dd533bd8567a
--- /dev/null
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/passthrough-environment.patch
@@ -0,0 +1,24 @@
+diff --git a/packages/modrinth-sandbox/src/backend/linux/bubblewrap.rs b/packages/modrinth-sandbox/src/backend/linux/bubblewrap.rs
+index 1f378f83d..39ee4b3e9 100644
+--- a/packages/modrinth-sandbox/src/backend/linux/bubblewrap.rs
++++ b/packages/modrinth-sandbox/src/backend/linux/bubblewrap.rs
+@@ -113,6 +113,7 @@ const SYSTEM_FILES_RO: &[&str] = &[
+     "/etc/alternatives",
+     "/etc/resolv.conf",
+     "/run/systemd/resolve",
++    "/run/opengl-driver",
+     "/usr/share/ca-certificates",
+     "/etc/ca-certificates",
+     "/etc/ssl",
+diff --git a/packages/modrinth-sandbox/src/minecraft.rs b/packages/modrinth-sandbox/src/minecraft.rs
+index f4eca44cb..0705bd2eb 100644
+--- a/packages/modrinth-sandbox/src/minecraft.rs
++++ b/packages/modrinth-sandbox/src/minecraft.rs
+@@ -220,6 +220,7 @@ const MINECRAFT_PASSTHROUGH_ENVIRONMENT: &[&str] = &[
+ #[cfg(target_os = "linux")]
+ const MINECRAFT_PASSTHROUGH_ENVIRONMENT: &[&str] = &[
+     "PATH",
++    "LD_LIBRARY_PATH",
+     "LANG",
+     "LANGUAGE",
+     "LC_ALL",
diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 385620608668..5f9e75bcaf3f 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   addDriverRunpath,
   alsa-lib,
+  bubblewrap,
   flite,
   glib,
   glib-networking,
@@ -33,6 +34,7 @@
   libxext,
   libxcursor,
   libx11,
+  xdg-dbus-proxy,
   xrandr,
 }:
 
@@ -92,7 +94,13 @@ symlinkJoin {
     gappsWrapperArgs+=(
       --prefix PATH : ${lib.makeSearchPath "bin/java" jdks}
       ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        --prefix PATH : ${lib.makeBinPath [ xrandr ]}
+        --prefix PATH : ${
+          lib.makeBinPath [
+            bubblewrap
+            xdg-dbus-proxy
+            xrandr
+          ]
+        }
         --set LD_LIBRARY_PATH $runtimeDependencies
       ''}
     )
