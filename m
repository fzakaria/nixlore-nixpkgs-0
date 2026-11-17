From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smithy-cli: 1.72.1 -> 1.75.0
Date: Tue, 17 Nov 2026 01:54:38 +0000
Message-ID: <589277.patch.73ad5f6ecc19@nixpkgs.nixlore.dev>
In-Reply-To: <589277@nixpkgs.nixlore.dev>
References: <589277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589277/commits/73ad5f6ecc1982ae07ffca77fab2c038567386ad
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smithy-cli/deps.json   | 1807 +++++++++++++-----------
 pkgs/by-name/sm/smithy-cli/package.nix |   18 +-
 2 files changed, 964 insertions(+), 861 deletions(-)

diff --git a/pkgs/by-name/sm/smithy-cli/deps.json b/pkgs/by-name/sm/smithy-cli/deps.json
index e9616bdc8218..b174fb72252e 100644
--- a/pkgs/by-name/sm/smithy-cli/deps.json
+++ b/pkgs/by-name/sm/smithy-cli/deps.json
@@ -7,12 +7,19 @@
    "module": "sha256-5QqQzU+Px5+zvLc5Ep4QDbYVm+uLL34W1kqtV3kl8mk=",
    "pom": "sha256-qYanHRSsQJymLwvcKYGnn/uGRDbbn7I0CPX+C+M+G9k="
   },
-  "com/google/code/gson#gson-parent/2.8.9": {
-   "pom": "sha256-sW4CbmNCfBlyrQ/GhwPsN5sVduQRuknDL6mjGrC7z/s="
+  "com/google/code/gson#gson-parent/2.11.0": {
+   "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
   },
-  "com/google/code/gson#gson/2.8.9": {
-   "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
-   "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
+  "com/google/code/gson#gson/2.11.0": {
+   "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
+   "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
+  },
+  "com/google/errorprone#error_prone_annotations/2.27.0": {
+   "jar": "sha256-JMkjNyxY410LnxagKJKbua7cd1IYZ8J08r0HNd9bofU=",
+   "pom": "sha256-TKWjXWEjXhZUmsNG0eNFUc3w/ifoSqV+A8vrJV6k5do="
+  },
+  "com/google/errorprone#error_prone_parent/2.27.0": {
+   "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
   },
   "gradle/plugin/org/gradle/crypto#checksum/1.4.0": {
    "jar": "sha256-GZuCZMulLIpIqibHExIveIFOPB6AGmrwsgoaUdXFsJQ=",
@@ -34,175 +41,165 @@
   "org/gradle/crypto/checksum#org.gradle.crypto.checksum.gradle.plugin/1.4.0": {
    "pom": "sha256-HzWQYt4QGbCRu7QhGghr4U0xCMX2mXisy9AbZRUFN0w="
   },
-  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/5.2.0": {
-   "jar": "sha256-SKlcMPRlehDfloYC01LJ2GTZemYholfoFQjINWDE/q4=",
-   "module": "sha256-fxo3x8yLU7tmBAqrbAacidiqWOJ/+nH3s2HGROtaD7A=",
-   "pom": "sha256-uB9ZcQ4lOEW0+Pbe27BWPWfD5/UPg7AiQZXjo2GAtH8="
+  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.7.13": {
+   "jar": "sha256-CW1ZltTISwtdGJ1Oos9CD2AAWhzUw+npbLC6OlOgo8Y=",
+   "module": "sha256-eoztQCszP77rDWyj1lz81Anhals03C0D0uEpA8wbplM=",
+   "pom": "sha256-n2KjWz5+e+78xYtWwMQRbs7mwPVbZswxN/NBr3BuiLk="
   },
-  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/5.2.0": {
-   "pom": "sha256-pXu0ObpCYKJW8tYIRx1wgRiQd6Ck3fsCjdGBe+W8Ejc="
+  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/6.7.13": {
+   "pom": "sha256-dw0+RyFkz721+PimzQCLB+jCX0hO19O9gjtXrlpCUto="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
-   "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
-   "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
-  },
-  "org/jetbrains/kotlin#kotlin-assignment/2.0.21": {
-   "module": "sha256-8638yrZURNtqqzwNfSVoZG7AyS8kWCh/KLKu5POXNtw=",
-   "pom": "sha256-QBfCQqfb3Oca6ApXB7S/OyOoIr8jpodahFp7UTYhzQ8="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21": {
+   "module": "sha256-MJC06HMFTNwpmRrpTJL6Ra+0wUXUYEQdgDuvbvFlu7g=",
+   "pom": "sha256-bhMeAkxZd1A7f/HyCsQz8zMqUDQpZduqJR/2D9A42lY="
   },
-  "org/jetbrains/kotlin#kotlin-assignment/2.0.21/gradle85": {
-   "jar": "sha256-USUeNCELiNTJCAXKZS6Xe93IR4OkVAY5ydIQkJhbrOY="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.21/gradle96": {
+   "jar": "sha256-RKB7kgPrLHXOstMzJ/ibmR8tNQlalqDxwiSgEsVGU2c="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.0.21": {
-   "jar": "sha256-gBILdN8DYz1veeCIZBMe7jt6dIb2wF0vLtyGg3U8VNo=",
-   "pom": "sha256-/iTcYG/sg+yY3Qi8i7HPmeVAXejpF8URnVoMt++sVZ0="
+  "org/jetbrains/kotlin#kotlin-assignment/2.4.21": {
+   "module": "sha256-u2Yi+38gxSvBunysvmTkp7d+ZO/NyQ+QiS+hgLQf/Og=",
+   "pom": "sha256-gmLPgdFUZNoEfFLP2cYkNfGJXwFIUEXSxYvuilsGOP0="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.0.21": {
-   "jar": "sha256-j8orSvbEzyRWXZp/ZMMXhIlRjQSeEGmB22cY7yLK4Y4=",
-   "pom": "sha256-zL2XaTA2Y0gWKVGY5JRFNPr7c9d4+M1NQ588h7CQ9JQ="
+  "org/jetbrains/kotlin#kotlin-assignment/2.4.21/gradle96": {
+   "jar": "sha256-AhC2vp84ZPA5MDGyciABIAfwU4JTdSGNUGYdcjDwlNY="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.0.21": {
-   "jar": "sha256-n6jN0d4NzP/hVMmX1CPsa19TzW2Rd+OnepsN4D+xvIE=",
-   "pom": "sha256-vUZWpG7EGCUuW8Xhwg6yAp+yqODjzJTu3frH6HyM1bY="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.21": {
+   "jar": "sha256-+RckmZf+SNHrEgSQa0yryCML8yodn7OF5SMRrKpuvGg=",
+   "pom": "sha256-Ssn+OicGn5rYfcNu3hX8BjNWY9SuRvrAmha7CQ4WA4w="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.0.21": {
-   "jar": "sha256-COYFvoEGD/YS0K65QFihm8SsmWJcNcRhxsCzAlYOkQQ=",
-   "pom": "sha256-+Wdq1JVBFLgc39CR6bW0J7xkkc+pRIRmjWU9TRkCPm0="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.21": {
+   "jar": "sha256-xc1qSb0HK1Ka4QgJERwWp6oPkhR+ldKINUAX/WV5lGE=",
+   "pom": "sha256-S5CeQtVSQlICeNU5fsoe3ViSH+EolC7v+VptonnC6yc="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.0.21": {
-   "jar": "sha256-Nx6gjk8DaILMjgZP/PZEWZDfREKVuh7GiSjnzCtbwBU=",
-   "pom": "sha256-8oY4JGtQVSC/6TXxXz7POeS6VSb6RcjzKsfeejEjdAA="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.21": {
+   "jar": "sha256-dc1ZVkBWl1WeaSXrxYCESaLhIALU8BcnUoGtPUwMeYU=",
+   "pom": "sha256-YZ0XyIUyGUnqoWevCELK2Peqg6SpyhBR5d4E0RpsD0A="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.0.21": {
-   "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
-   "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.21": {
+   "jar": "sha256-CVkDxMRxO/kaVi0ibXugRkz1Qk52NC1Ife7ElEUasps=",
+   "pom": "sha256-wvGAZfoY9eku/xTzQCnk9wBSARBwZVEgeWrbznFnrWU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.0.21": {
-   "jar": "sha256-W0cHoy5GfvvhIsMY/2q9yhei/H2Mg/ZgN8mhILbcvC8=",
-   "pom": "sha256-P+CLlUN7C074sWt39hqImzn1xGt+lx1N+63mbUQOodg="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.21": {
+   "jar": "sha256-XDhrD6KHWESXsH1ir5VOMNBZB+bahnIhEk0LuTaYm70=",
+   "pom": "sha256-sPa4ejXUvnrgblVO/bJh6kvF1Z+igsI+4oBh0wgF3dY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.0.21": {
-   "jar": "sha256-Uur1LOMDtSneZ6vDusE+TxNZY1dUPfqDHE1y0tYxDlA=",
-   "module": "sha256-z29dNExVVVS/rGQFHq0AhcvUM4Z2uqP8h7UD6eSrvjQ=",
-   "pom": "sha256-gV5yqZ4ZFD1mLSTkYlKlnOdWMC18W9/FlIF9fMexI3g="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21": {
+   "module": "sha256-uK4cnuWXYUXU/XklAS5WmeLfXff+lhO6xB1ZQEpY6BU=",
+   "pom": "sha256-KnfqRcIebOBqzp8lEW2YnpCQjaROtwH/ftp9vNunshk="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.0.21/gradle85": {
-   "jar": "sha256-Uur1LOMDtSneZ6vDusE+TxNZY1dUPfqDHE1y0tYxDlA="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.21/gradle96": {
+   "jar": "sha256-Q7jHPz5PEjsaXkvI5ivZsljfqEEp5lZL67A8X62oTSM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.0.21": {
-   "jar": "sha256-UzVXQrV7qOFvvfCiBDn4s0UnYHHtsUTns9puYL42MYg=",
-   "pom": "sha256-OMyaLLf55K/UOcMQdvgzFThIsfftITMgCDXRtCDfbqs="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.21": {
+   "jar": "sha256-RVnZLFwXWKPh7FcogisFmy60rr7xPHAe6Gx2iKzxZNU=",
+   "pom": "sha256-PG7/IWbrRqhHS3vMyqfRylB0JgyGbMS7K6NnghanvBU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.0.21": {
-   "jar": "sha256-wfTqDBkmfx7tR0tUGwdxXEkWes+/AnqKL9B8u8gbjnI=",
-   "module": "sha256-YqcNAg27B4BkexFVGIBHE+Z2BkBa6XoQ2P2jgpOI0Uk=",
-   "pom": "sha256-1GjmNf3dsw9EQEuFixCyfcVm6Z1bVIusEMIjOp7OF74="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.21": {
+   "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
+   "module": "sha256-3dK7jzGafEaLovtaQEt5XGngZr1a0tVltHuG+iozdgY=",
+   "pom": "sha256-fN1ptF14bsCXunuUbNvH1ac2SG8/WnoY9DGuhsyHIjA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.0.21": {
-   "jar": "sha256-lR13mJs1cAljH/HvsSsBYczzKcUpxUalKfih0x+bwDw=",
-   "module": "sha256-6qn9n4b71E/2BwoZfce90ZgPDUHo20myUoA9A6pMVaw=",
-   "pom": "sha256-5RVeYOyr2v1kUmVKaYALyyp37n0fxucH+tOo5p8HTCw="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21": {
+   "module": "sha256-pBKuyru0DH7S+tUxHQEU1MoOOpaQZYrTxMrtYZ5ADZQ=",
+   "pom": "sha256-ITieEcdO3FUrBhW7y5bSRz3O2SYX6qtZbY11V5GPbhc="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.0.21": {
-   "module": "sha256-D5iXoGwHo+h9ZHExzDSQofctGuVMEH8T9yJp1TRLCHo=",
-   "pom": "sha256-RenM7OM+TY36mUHMkS81RYIBqdPwQ3IMMket3lf0f/Y="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.21/gradle96": {
+   "jar": "sha256-0KEZEpNsiAHxdzpH6PxRg1pqtWjXPk4dGIKBlVp/V1s="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.0.21/gradle85": {
-   "jar": "sha256-nfXH/xOx/GislFDKY8UxEYkdb2R73ewPQ5iz5yJb9tk="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.21": {
+   "module": "sha256-BPanOiw0IXrDFZm47V/yS4Xr1BDTIkLrJ5ZceyE/VsM=",
+   "pom": "sha256-YkwMhps/zxZlr+ycXFGoB74KjJg5MeuxiFSN3NsFV4A="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.0.21": {
-   "module": "sha256-8JRUh/5RlZ/fi2oUQXB6Ke1fGsMaIxx/3r4sPd0i/fE=",
-   "pom": "sha256-Z1AT1Mvu4JyIkgriuiRvmfKKeJuHT2NASeAS+j7r9Mg="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.21": {
+   "jar": "sha256-YuvjL89pYAElsoOI8KgHgSdnhNkOFNMzu9UIC0gHIgw=",
+   "pom": "sha256-GGpTzm8hjkNHKAjcMsq2J+GcFE3yUXOYeUvbU9LfFKA="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.0.21": {
-   "jar": "sha256-R1eJEWW2mPvazo9NpvK8DpiOrvnvNnE1SIZajycGmv0=",
-   "pom": "sha256-Y/6HvSI1sSlAnHIqCbYsIKe3eueQGeIgMSSK9zawPFQ="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.4.21": {
+   "jar": "sha256-4YWL8ftbuxc4xPoPnPtQK5Ecq/MTpd5MrmhtbFDXSBQ=",
+   "pom": "sha256-mIIVYRPZb3kREBpyHM4q3v4sjZrMiET7Y5e4UjU42zc="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.0.21": {
-   "jar": "sha256-ResIo5Kfl8SKkpEsliV3nRVAvG8/IS+56UYg0DJrzAA=",
-   "pom": "sha256-ZpB3PnZJ0dD61V0GCaTiHh68mF3Q+iYenG/9OJhnBh0="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.4.21": {
+   "module": "sha256-dTlaTDcBChwAPJMwk5VJvRuVUxisTUaI/cyyM16+3CQ=",
+   "pom": "sha256-Cdwj9HuBaKoKjWT9mm4x7meWjFRUTl8gbADrb37GXag="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.0.21": {
-   "module": "sha256-kJCVCx7oa4b+KWmV2AKG6opPN5+yshjoVvzt0ErS1Hk=",
-   "pom": "sha256-7lYZBmzLB5zDMy4kcnQ1n9dQXeLVQPuRtyd5ICW2Siw="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.4.21/gradle96": {
+   "jar": "sha256-/eCRAw9GU+oojUrWIrNm872vlFMg/SUidmoJ7X8ViCE="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.0.21/gradle85": {
-   "jar": "sha256-HSNuNiIzuaJx5QsiOlDI2+rdA1C2OiRkYIJWhS2jaKM="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.21": {
+   "jar": "sha256-vYJQIQWEy2WYR9zpzaZg+OmQbl3vf7686pPcbctqiKM=",
+   "module": "sha256-A7DfZ8DNdKlIpFxbA8S7z7MaubmHn7OArffBh7ZZS38=",
+   "pom": "sha256-uSsj7JxESyV4uYUkR1Ze/HLCSz6ne0w79OZE9oXu7wc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.0.21": {
-   "jar": "sha256-8xzFPxBafkjAk2g7vVQ3Vh0SM5IFE3dLRwgFZBvtvAk=",
-   "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
-   "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.21": {
+   "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
+   "pom": "sha256-smsctkgAAVGdRlBYbNxgVOotLUhv8zJDHFQ+uPdvQc4="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.0.21": {
-   "jar": "sha256-W28UhUj+ngdN9R9CJTREM78DdaxbOf/NPXvX1/YC1ik=",
-   "pom": "sha256-MiVe/o/PESl703OozHf4sYXXOYTpGxieeRZlKb36XVo="
+  "org/jetbrains/kotlin#kotlin-util-io/2.4.21": {
+   "jar": "sha256-WCEXXyRXjKjx70BbyYKzZo8/QPGl3Si7MoPdUhWpItE=",
+   "pom": "sha256-oW+JiqjGhtwLg9VWrErez8rbtmYspUf8p4Ar9TbW09M="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.0.21": {
-   "jar": "sha256-Dv7kwg8+f5ErMceWxOR/nRTqaIA+x+1OXU8kJY46ph4=",
-   "pom": "sha256-4gD5F2fbCFJsjZSt3OB7kPNCVBSwTs/XzPjkHJ8QmKA="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.21": {
+   "jar": "sha256-pH+IO4L8O5n+PWZkmLIjEmKK+1zBubJugYgXW+LaYGA=",
+   "pom": "sha256-oPfzFcn2C1NFjMHgNKfFXhdhnOfbUdtD77fTzay7XGw="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.0.21": {
-   "jar": "sha256-oTtziWVUtI5L702KRjDqfpQBSaxMrcysBpFGORRlSeo=",
-   "pom": "sha256-724nWZiUO5b1imSWQIUyDxAxdNYJ7GakqUnmASPHmPU="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.4.21": {
+   "jar": "sha256-8B951UlolB36g6Ulrhc76TRgu4WwvyzJ/wb26whkaR4=",
+   "pom": "sha256-l7WUld6Sx4nGlj5OcNVUXOzNLw+rZ9fOcvfFqHuUgDA="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
-   "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
+   "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.6.4": {
-   "jar": "sha256-wkyLsnuzIMSpOHFQGn5eDGFgdjiQexl672dVE9TIIL4=",
-   "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
-   "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
+   "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
+   "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
+   "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
-  "org/jreleaser#jreleaser-gradle-plugin/1.25.0": {
-   "jar": "sha256-ftul1XXPwrwzQpuzxxz/jIn6XnSxRrP6oAdyjwAC0CI=",
-   "pom": "sha256-GiTwINdZKewVqE0EiqQ1xWEuiIXszMNBw7cgGZVmIsM="
+  "org/jreleaser#jreleaser-gradle-plugin/1.26.0": {
+   "jar": "sha256-nuFhubb8vifYomUs9fFdxJdAmLjigyl5g857J1Xvbr4=",
+   "pom": "sha256-iY1P8hIRr5VNJ7qSkDAEAT9hOZPVA8jX5dhk2Bdhb5A="
   },
-  "org/jreleaser#org.jreleaser.gradle.plugin/1.25.0": {
-   "pom": "sha256-IsZEYs9PCCMeZi/9IwSSof2SACCpFVWErKobFkuglxw="
+  "org/jreleaser#org.jreleaser.gradle.plugin/1.26.0": {
+   "pom": "sha256-4OZJKzzMTz71DZPx+R0Vq5eMrEPkfyoa/WLXx10p2jw="
   },
   "org/kordamp/gradle#base-gradle-plugin/0.46.10": {
    "jar": "sha256-0gS9FVYp4/yn9lmLSfAtwzHmi/YPwx5qkYzV9R8hcf4=",
    "pom": "sha256-7PILFk47meL67i812Qh38yWN0b9hd0uwKVyYUlVsLRI="
   },
-  "org/sonatype/oss#oss-parent/7": {
-   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
-  },
-  "software/amazon/smithy#smithy-build/1.72.1": {
-   "module": "sha256-ItAN6FeGycTcBMDd/PgBE4LGeIQZGxEZ+aSy3hIr26w=",
-   "pom": "sha256-bn4c/8ZyrgI399KzMRdqIPi4e7i6K7Mfrow2eQ+YeQo="
+  "software/amazon/smithy#smithy-build/1.75.0": {
+   "module": "sha256-RuAINqr5XGVduoTfhMJIYB6rR+k1U8DOS7GjLyZIZ1s=",
+   "pom": "sha256-vZNHcqKtGxe7p8rj41Yksb07++Ktj73b1c2eWcETDM0="
   },
-  "software/amazon/smithy#smithy-cli/1.72.1": {
-   "module": "sha256-bx01BAjcAoBjHsSWzmp+8+t3B6zcQnemOtt0CaenA7w=",
-   "pom": "sha256-M9/D/PqRutdiC24UaRSQlwtt4DNtytO6kkaMo4P6djs="
+  "software/amazon/smithy#smithy-cli/1.75.0": {
+   "module": "sha256-+nMD7JiHimJT3aID/6FvNFa2gFowxbLKRtKZMATkCN0=",
+   "pom": "sha256-QlENZnIjNjG5j81Ssn83VOtxFLuNQU7bC4wlIykLb6c="
   },
-  "software/amazon/smithy#smithy-model/1.72.1": {
-   "module": "sha256-7jJeTTtq8g7R9AgS8WCbBhUxahmoIgh9LPwjZp4d7FU=",
-   "pom": "sha256-VP/nQ18fVj9GJ2B2jRz0T/3+VuE1dZR1LFIA3CoUW08="
+  "software/amazon/smithy#smithy-model/1.75.0": {
+   "module": "sha256-+dgE0RSMGSVV+0l8aePbq4gIC4U5BDFjPByF4gEmmy8=",
+   "pom": "sha256-iXTTcbP9Q7fHsX6SRgBT4kYCAHjo5xoUjirrMg2At7E="
   },
   "software/amazon/smithy/smithy-build/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202240",
-    "release": "1.72.1"
+    "lastUpdated": "20261112194311",
+    "release": "1.75.0"
    }
   },
   "software/amazon/smithy/smithy-cli/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202242",
-    "release": "1.72.1"
+    "lastUpdated": "20261112194305",
+    "release": "1.75.0"
    }
   },
   "software/amazon/smithy/smithy-model/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202300",
-    "release": "1.72.1"
+    "lastUpdated": "20261112194310",
+    "release": "1.75.0"
    }
   }
  },
@@ -224,20 +221,31 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#spotless-lib-extra/4.7.0": {
-   "jar": "sha256-vciax56nfFUzRzZDf6MuhsUW1aCbayIXgORXl2Pe6mw=",
-   "module": "sha256-AFuJ+A/N+YczpVVnUO23+fLPkMBMHMu7+A5RML0W478=",
-   "pom": "sha256-laJic+i5Lo37eI16VItXUsmhRLDZAzJnSwCmv1R+0zE="
+  "com/diffplug/spotless#spotless-lib-extra/4.10.2": {
+   "jar": "sha256-qA1noQ+cq1Y/9COWXC6dEN7wcCiHHxzBn+H5jrY/rMQ=",
+   "module": "sha256-goyEXXK61kjlB1SI3/Pqz8hfln7/6oBrY/J1TjOiAtk=",
+   "pom": "sha256-XVE3WpaIfRYlJPw3OBdhctFFNkpLBDCGgQQZD4aKmWg="
   },
-  "com/diffplug/spotless#spotless-lib/4.7.0": {
-   "jar": "sha256-jF4uWKFEj1pjFvAb7cnQ9N3aOOiEwFYyTn28RDMVRns=",
-   "module": "sha256-49pdAIRCM2IzAulHWNjzEJE8/fmDXiFmEcG/Rhj0ECo=",
-   "pom": "sha256-ngcUx2+Ybr5vFPHHoAMfw94G0IHv6ml7JHSe/hHGTBc="
+  "com/diffplug/spotless#spotless-lib/4.10.2": {
+   "jar": "sha256-gDn7ywFu9ATeLZk5SGw+jlZ9VnJ8KzxhoaXNR14FEis=",
+   "module": "sha256-WIw9W9rV5vgB484/++NL8/eFKG8O+ClgwW5zUqFAOVE=",
+   "pom": "sha256-76R5U3Ncq5EyaDVHI9srlS9WSY109poBVoTEg6aPGzs="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/8.7.0": {
-   "jar": "sha256-t2RIUI5I74DVOsiaEDicHfyecL7tgSHNaFVfpsuzLtM=",
-   "module": "sha256-cYKaVUWLRCHqEM18dHuYJVHrhJpNOwL3GkYEidxizA8=",
-   "pom": "sha256-fvGO4r+vYaYWhp3Ifyiyw7roBGXfkbcWhPZheHU2kMI="
+  "com/diffplug/spotless#spotless-plugin-gradle/8.10.2": {
+   "jar": "sha256-vR1H6Bg4/5QlGzghMxQaBiNDeQFkplidHxuQ1sQgwsk=",
+   "module": "sha256-QjNK5L1Amg3a0uy5xY9JbvWXTZU/DCpFTbqrZFqUbqw=",
+   "pom": "sha256-JMNaxsCLS5pRI8oJ1E74En5uIx93hOBjEQDcfCRYhD4="
+  },
+  "com/dylibso/chicory#chicory/1.7.5": {
+   "pom": "sha256-y7/nExWs0MF5Lp3syx0xAuUaVuGwsSMvfWrkK99r04E="
+  },
+  "com/dylibso/chicory#runtime/1.7.5": {
+   "jar": "sha256-zbsr1ONT6s/3jaXdNFRpQxbqptKVCqs9FRfcpBrkoLI=",
+   "pom": "sha256-Gi2sZonyRT3M5K4qYJYOZrkSUm5q1Zl3K20w/HjEWJ4="
+  },
+  "com/dylibso/chicory#wasm/1.7.5": {
+   "jar": "sha256-FlWKZrrAT34A6gaVD1LYfOLP/1NaVLrCEV8sE+CzBQs=",
+   "pom": "sha256-uOQsGSjLkndZ901AYDuehiykgKpaY+KcJgDihDg+e/k="
   },
   "com/ethlo/time#itu/1.14.0": {
    "jar": "sha256-XPQKsMx3goqyuHWx8+zXHIKV13IZM0dqvC4I/dzqFko=",
@@ -271,6 +279,9 @@
   "com/fasterxml/jackson#jackson-base/2.22.0": {
    "pom": "sha256-JSCeuNzVprRyMLP8EZzxwDgB9pg7lSliS37/aBPwFyY="
   },
+  "com/fasterxml/jackson#jackson-base/2.22.1": {
+   "pom": "sha256-P19ZfHR02Q/icGBHfyQ7gEvscF3GD+yk3ifKMmOGRIo="
+  },
   "com/fasterxml/jackson#jackson-bom/2.17.2": {
    "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
   },
@@ -283,6 +294,9 @@
   "com/fasterxml/jackson#jackson-bom/2.22.0": {
    "pom": "sha256-Yx1zbVKdGb+iUFTYuaRCZFh72NJEmuisGMcfDvLS8kQ="
   },
+  "com/fasterxml/jackson#jackson-bom/2.22.1": {
+   "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
+  },
   "com/fasterxml/jackson#jackson-parent/2.17": {
    "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
   },
@@ -301,41 +315,71 @@
    "pom": "sha256-OMO6UqDq3j4+rMWxNJnVbhA4zLrY7Eu3lCbcIUMrRtA="
   },
   "com/fasterxml/jackson/core#jackson-core/2.22.0": {
-   "jar": "sha256-0ujdTfHg9ht4bqBnkvW/QjXYJ48Vjzvm6ZfpVZMcDJg=",
    "module": "sha256-YIIVtvFyn7S4gI73UdJki62kTgivii0JzOI5UFeV7l8=",
    "pom": "sha256-WqFPSdI2n4hbfD3D6oLoqtscCTZ26GCIPmiHFQ5z0/Q="
   },
+  "com/fasterxml/jackson/core#jackson-core/2.22.1": {
+   "jar": "sha256-lB/wKbzbk+g9IJzlFsGn+4u6wH0KL6Ei9b8ZSyzXtPQ=",
+   "module": "sha256-2nBmcafpaPNqosDDxCOXdRzkfMlSsmS8KnRG2iddjgs=",
+   "pom": "sha256-NFUcbI1ypKIhX9Bf3PL05pPv+Z5uVGMr1XzyZ0R44pM="
+  },
   "com/fasterxml/jackson/core#jackson-databind/2.22.0": {
-   "jar": "sha256-NSCgNR8pRpnj4bejfHpyav2B4aia5wKsfUf/NH/S7L8=",
    "module": "sha256-McdjazHtpftn3FUh4gHzyV2WiWX+YMECdW4xmy0YD28=",
    "pom": "sha256-dryzSDZ2c9C158+siWGxi9AIGrPBUaFui+UiEL7CMTY="
   },
+  "com/fasterxml/jackson/core#jackson-databind/2.22.1": {
+   "jar": "sha256-fc1+U77B9Wx60ni9HKCEC+vMWV1hzkTWqEOau3W5ZbI=",
+   "module": "sha256-BU8QUBvTY+X9iCI7aoKAEJ+L+gx2EGgeWGadVyC3GrI=",
+   "pom": "sha256-C8j5jHvXIyvJAyT8Y8L1b3rpLe4r8NwwNmn04t6MH2k="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-toml/2.22.0": {
-   "jar": "sha256-eekYEOyvAxIImFnHSeNKFUZl2boVSLxwniXqotv5fB0=",
    "module": "sha256-/3skrFLkvsMiKnsyTR3hlSETMYna/5iLRiG/4+bPQUo=",
    "pom": "sha256-eT+g9SICYPpmYbUWkadg0xVexLad5Hy0QsP22mJubus="
   },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-toml/2.22.1": {
+   "jar": "sha256-mbF4DfLU0aAwoz0BuFTQ+k0XZ/rcnPmX3Kx5DS7tYhM=",
+   "module": "sha256-clhN9NhMZLJhai5bFwKUexLxPX9lazpht0b2VUayrzw=",
+   "pom": "sha256-jyQSQytc6Gkw4AMrb9fCXKi+29LFw4K8pnBoBFzKPpU="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.22.0": {
-   "jar": "sha256-v36Ln3N4eWNsM3S0/QXF7xTNfJuNhAQ4vlXAPc1Uchg=",
    "module": "sha256-lAqeWfGd5RKx/rhYc1aKpUIBVQaV08uKmFty0akQ/v0=",
    "pom": "sha256-tM737TEUL8Bxg3xic3Qr22L+He3WkXNxWUZ5nmH2dWM="
   },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.22.1": {
+   "jar": "sha256-JDqcZ7PXxA0TcZ2vCig4lC0+lp/q/WssriTusCwddeI=",
+   "module": "sha256-0t/i1agWLsmcb4HfrzgVuxH8I/Fyf6RxUoMRryiHwXE=",
+   "pom": "sha256-1zfqNs9YNSRno2FDUuWIzy7F1wKZpfSxF5SyWuVrC3A="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.0": {
-   "jar": "sha256-vNv5ScnVvegj0USxcHqxN8eGbzLe5Yh6wl+jBJZTwIs=",
    "module": "sha256-ZTcXAr8d8cXKABslmhZtVDWTANYsjIPli2qzb084oY8=",
    "pom": "sha256-FOSjqe2qtj38ImQMmJSdvZ6OvCzJBr6wvSpNqsU+vVw="
   },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.22.1": {
+   "jar": "sha256-zDoOVAeRqaHLzXWEdnuEVy/9oLcoI4VlWPR96mmujtE=",
+   "module": "sha256-9BhDAoPmesN0h+Ny16vC+952P+OeAK06Y+hkQ1bRpG4=",
+   "pom": "sha256-SDRavJ9jg35z7wr4MZOyaOBdHA5j4pNP3L144m6JMv8="
+  },
   "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.0": {
    "pom": "sha256-WaZfMuW/aY6i89RizK4XEqNR4VEJgiAIi5wzLyNpjMw="
   },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.22.1": {
+   "pom": "sha256-gWgEG1ExNxbE/aqgRjdrDv7nixxCznOipdHEr4oboLY="
+  },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.0": {
-   "jar": "sha256-yLP1aFVSPtfq5oXKKS0tvpf/IgWt8v6RoHWePuB1TUw=",
    "module": "sha256-23MyjrwA9Z0hzyKzS2O0i0CMtoX8Iih0lszyewul+z0=",
    "pom": "sha256-DekC1FGLtdtaO+KWeRHkmbPKRiyweE/h9HcXa2uCB3I="
   },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.22.1": {
+   "jar": "sha256-hdpFt+XlZUGJY/+PDcsYQ2WwVXwVRokz9DGN3lw86EU=",
+   "module": "sha256-Nnh3PCeslU+rY6R5QpXaaTWizdoLG3QOU9V2I/pbjH4=",
+   "pom": "sha256-/hm0kL71yB/Zub/4wPgIh0fW9YaAzv9LsiiECjNCjKk="
+  },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.22.0": {
    "pom": "sha256-inDeHu8ntNOzDZ5gLQQF8lBJ94o26BtHbF6gjk+YSGo="
   },
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.22.1": {
+   "pom": "sha256-okGiHVaPw6pOwsRuyZ46Yis2ZdjY6dgXCZKtHGkx6W8="
+  },
   "com/fasterxml/uuid#java-uuid-generator/5.2.0": {
    "jar": "sha256-VyTWoPJ9uQ1Fr4hPRSC85YHynuviGEDQfK4itnC7jrs=",
    "pom": "sha256-t98GxGZykb6F0cG3fZs4O5tSUCM01XoLM9c3rUplT4I="
@@ -388,9 +432,9 @@
    "jar": "sha256-OTb2fY59+j7t7+RQ/1iHF0kwiYLGuLcGU1qIQ5HfT7A=",
    "pom": "sha256-MXithX0gGmwpZy4rFGrAuj7MUlNquZaUpGuxJfoBxrk="
   },
-  "com/github/luben#zstd-jni/1.5.7-11": {
-   "jar": "sha256-5FwYgyKTk0kk5PLx3ZfuIIOnTe9Gyu7qE0bPgXo3zqQ=",
-   "pom": "sha256-G1LopmHm9hiekyIi9V7K98sBDJau1ExUreTY4uzGIzo="
+  "com/github/luben#zstd-jni/1.5.7-15": {
+   "jar": "sha256-iK8FxQlRwsjQ/hDHs0UXNiBPzDieqtAedn56zGTnX+I=",
+   "pom": "sha256-Qq4Qt4gbUhkBBUbFd1eNV6I/aaMeO6ycD6u5q0/9LNM="
   },
   "com/github/sbaudoin#yamllint/1.6.1": {
    "jar": "sha256-YccXmoNkEmHOiqN5S+SlSktSwxI5MT7AAJMi173S18A=",
@@ -417,9 +461,6 @@
    "jar": "sha256-NvvT8cJzecO6hCCsLLC0JBH3vDs9+L3RHY1+AkocKMo=",
    "pom": "sha256-3xNRAY7s8q4QI4m0IVkgmGS6fkOsWrnxkqK96rkKj7U="
   },
-  "com/google/code/findbugs#jsr305/2.0.1": {
-   "pom": "sha256-AsEsPCrhLdR1IZ/2kcgqTZ6iH0S8WUoYEpW/bUPc+7A="
-  },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
@@ -512,20 +553,20 @@
    "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
    "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
   },
-  "com/googlecode/libphonenumber#libphonenumber-parent/9.0.32": {
-   "pom": "sha256-tzqucIIgPIieferVyDh0ksGtknssAXexbXhsRyVSkGs="
+  "com/googlecode/libphonenumber#libphonenumber-parent/9.0.33": {
+   "pom": "sha256-j6NtG27BMD3rH4+aC7iGlrvjbWgDeoOch8Ep05n2z1c="
   },
-  "com/googlecode/libphonenumber#libphonenumber/9.0.32": {
-   "jar": "sha256-ACDGKmAVCaZ4h+gPyLNUvk4DxC1S30VzbzIWeAuZMco=",
-   "pom": "sha256-rSE7SiFr1saU++U+fRmtkruOta1S4kiv0JiXC99qqyg="
+  "com/googlecode/libphonenumber#libphonenumber/9.0.33": {
+   "jar": "sha256-Q5DZnAhFe2IBUCgwcPujJ1+xjCCFLtgjKz6DmQd4jQo=",
+   "pom": "sha256-CfVdGdFnrVJUpsDg+S+bqvjWrcDKvdEHqavcIu35lLk="
   },
-  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.4.3": {
-   "pom": "sha256-YDfZgtLWI9EoaElTvpdUdV+0lh8u+DS5tby0Msu1AA0="
+  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.6.1": {
+   "pom": "sha256-T5fP/LW+ix7URygSLLZqIegrfau5jlOJTmDR3dRc3iw="
   },
-  "com/gradleup/shadow#shadow-gradle-plugin/9.4.3": {
-   "jar": "sha256-oOJOFqHPG/8p5f/BYLnmdSIhO0BUsBYpftTq4DPqdN8=",
-   "module": "sha256-oQhJYEyRadM19Hjt0M89yF1nK8yQzJmF1zIOpX3GJiU=",
-   "pom": "sha256-rF82rPW6MbnH+X9v41/RfMjgF0aiFhrjqfpc2W6kfzo="
+  "com/gradleup/shadow#shadow-gradle-plugin/9.6.1": {
+   "jar": "sha256-cFO8Q2bPgHmPIF439PZJzeUWCB5eZTo8SepnALIEexE=",
+   "module": "sha256-2r7oRq2BjQEs6wAtYfrDT7STf3Tu60yWRRkxiiomDSU=",
+   "pom": "sha256-TyBfM3n3wluZqUwe6OgKqiEdORMFKYBbWLId9N7y0Qc="
   },
   "com/graphql-java#graphql-java/26.0": {
    "jar": "sha256-xewYsT4b0UMAzKZTWJRiHk7cMb2mPZtHN3AI3T6ewF4=",
@@ -560,9 +601,9 @@
    "module": "sha256-/ccJZrzS41x5Tc4sF7mZwuZpUOFYUx6Z3BUfsOvCllM=",
    "pom": "sha256-oX8TWPGK17qq5NszR8IAtPOu3Q2cd25yrPYplNTH+9E="
   },
-  "com/networknt#json-schema-validator/3.0.4": {
-   "jar": "sha256-/2wk9cuIsBkQnuak54k45xPw/f6FWKxlvJgDQ8BfhgU=",
-   "pom": "sha256-eYRY2jFNm9LGfx1Dks4qQGT6CmhGLWUYetg73DOl0sI="
+  "com/networknt#json-schema-validator/3.0.6": {
+   "jar": "sha256-9vcnNwu8U95tEyFxC36QKId0BC5p47tpktaAEEj1aAA=",
+   "pom": "sha256-u4lROv6cIiMW3TyA9wkUzeLVz26n4BjZKRGS6IUgv58="
   },
   "com/nimbusds#nimbus-jose-jwt/10.9.1": {
    "jar": "sha256-MxUuqD7FDSJwb9rzsHrLzXFvmmjtyr3XxNAoQ8vc3PY=",
@@ -611,6 +652,10 @@
    "jar": "sha256-0WT+efJiwy2bGKC1stMX0cJ2U9Xpj9K5mMJL+QHHLOQ=",
    "pom": "sha256-2aVl2Xj6pp0rEZX7HsJ+YPKef+sJr7ha2sePKABo+P4="
   },
+  "commons-codec#commons-codec/1.22.1": {
+   "jar": "sha256-eKXXMvvXFeLRC9cVDS+AMLrlcmf4qsxciPZCy2wuXT8=",
+   "pom": "sha256-TPxaogES0THGlJ+Aux6K3OOf/qmlqTW0yaN7fJqrHJE="
+  },
   "commons-collections#commons-collections/3.2.2": {
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
    "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
@@ -647,24 +692,24 @@
    "jar": "sha256-+G4w//0Q0rE7jKqNSyN6fuYfL/zPWxlB3nGLdl0jW/g=",
    "pom": "sha256-GxjTYxNN9mYx0rn3R1Bo1zQiW6OJzfkIKhvYvakNV9M="
   },
-  "io/github/classgraph#classgraph/4.8.184": {
-   "jar": "sha256-blZOKc7JWjkiaKYJ8JBx1WGZOD2QascOkXU6eZjRo+g=",
-   "pom": "sha256-N7I1NJqAx1rokS+gCO3unouINL52mortCLp0xbCvgeA="
+  "io/github/classgraph#classgraph/4.8.191": {
+   "jar": "sha256-Q0uaRn2R7kwaMq1oc5y1K8YRVS5BbEjhzy+UhravTS0=",
+   "pom": "sha256-+Ki640W2CUnCXGHbWsqZ4JBuITfM/rsUm8pAXwc4pwE="
   },
-  "io/github/openfeign#feign-core/13.13": {
-   "jar": "sha256-DxSkTZozwcS3JdTzouR6GA2znsouXYYPjbpIGQr4Jp4=",
-   "pom": "sha256-f4vL9ElwnX28nhRjq8wdScrKLgWqZmSieU+WZcMB7M8="
+  "io/github/openfeign#feign-core/13.14": {
+   "jar": "sha256-GseNNr0InJJgnNBbcGvDUV5NVLEl/KwnPF5NNhG8LnU=",
+   "pom": "sha256-9o4ove5WpGHaX63NdW0AH7RLbWAEMq6J45RozplFq/g="
   },
-  "io/github/openfeign#feign-httpclient/13.13": {
-   "jar": "sha256-BNy2e2948vPUk+4GdHOgnn7tKzC0/OcVeaM9RADG6Qk=",
-   "pom": "sha256-TSgoycV1eQDh3T+haMBjuMuMNPCGj9b50GsOfkKRUjI="
+  "io/github/openfeign#feign-httpclient/13.14": {
+   "jar": "sha256-ODVNDledhXT8FDgREg5ceUwSBmQLjvUtyf+qlAgGwY8=",
+   "pom": "sha256-e4BJ/v0CkYENsPeol1GmGDkSN8Bp/tUUDK4wyrINtks="
   },
-  "io/github/openfeign#feign-jackson/13.13": {
-   "jar": "sha256-MZIC6eK5Nln8nHun7FG7xuWq+0RZWFgyWk5YTwK5QOU=",
-   "pom": "sha256-W6RFBi7hkc6AXPnJqb8fNlWt9nwuRGuuHq74z5ni26o="
+  "io/github/openfeign#feign-jackson/13.14": {
+   "jar": "sha256-vgK7U4+ZtH/dMKtzjz6yj5ynD/QECa5/RR0u0wdrjmc=",
+   "pom": "sha256-fQuD2xldZuT9RFqYtNq36jaFnrrjtdOlUXZczYFt/uM="
   },
-  "io/github/openfeign#feign-parent/13.13": {
-   "pom": "sha256-5q7haC8e3/7hEcZYFQK4TwbX2yRTvUC0DiU8a6HezJc="
+  "io/github/openfeign#feign-parent/13.14": {
+   "pom": "sha256-yrNarMm0TXxCQ0BVqH2i2ZUScdV78Dnz01fbHddS56Y="
   },
   "io/github/openfeign/form#feign-form/3.8.0": {
    "jar": "sha256-sh03Mhs5CZXJC127T/DDPwnRzHdoIHzA2pEK0gv1iWE=",
@@ -676,127 +721,127 @@
   "io/netty#netty-bom/4.2.0.Final": {
    "pom": "sha256-+q0GIXkS4qfLmTtFIAp5y9JRyXsEMzuLm5njcK8Vfbk="
   },
-  "io/netty#netty-buffer/4.2.15.Final": {
-   "jar": "sha256-E2H9nJuoW5gxz1ShsuRd3DzjSnaJMXJsCZ0/XvDv5KM=",
-   "pom": "sha256-65fBAZy/5xAdObyuO9p4EgYJLijqCaZ9hDk1RHMry98="
+  "io/netty#netty-buffer/4.2.17.Final": {
+   "jar": "sha256-DSSReOwCBLNaatPlrIpsLss+tJbGza5AuOyk+jy2oMc=",
+   "pom": "sha256-ZY9RfdSebTnBvtNQCW14GiXMDyUtHj6Q9jo7oL7dL10="
   },
-  "io/netty#netty-codec-base/4.2.15.Final": {
-   "jar": "sha256-LG051ycGKLjPwxZvvXqT1ZWVjlnEYbwy3bODyMkb+BE=",
-   "pom": "sha256-Yo9jcdvZkUKSeNM/py8joObWy4+0mp9gi96pLeox8r8="
+  "io/netty#netty-codec-base/4.2.17.Final": {
+   "jar": "sha256-O5K8O30jH6b0iJsrkoHK5rY0QouBIfsbm1/MuhVD01I=",
+   "pom": "sha256-NKj3XuimbVdMRxDKIFZ4h7qBLN9ZaVT0+Di8OMJZLI8="
   },
-  "io/netty#netty-codec-classes-quic/4.2.15.Final": {
-   "jar": "sha256-7B1dqQbqATl0HNjFcJB8OZ31mV5IorB/4xVScuC+IaY=",
-   "pom": "sha256-MHjw1yca8wNUZQr9McvX1s6w+8jKUAlWM3G5OxQVtz0="
+  "io/netty#netty-codec-classes-quic/4.2.17.Final": {
+   "jar": "sha256-VC5xj92PpPbVe++fkaX6ASAJQMuLOB/Uwh+1wXAnbHE=",
+   "pom": "sha256-iMfERBObOZZM3g5CjGVaGM4ByMOKOlMnH+BroET+Apk="
   },
-  "io/netty#netty-codec-compression/4.2.15.Final": {
-   "jar": "sha256-StqlzdTS6bULI+TD7/Quc95utAhIcYs6qEzVtFTabOg=",
-   "pom": "sha256-Wmcscj2X0KkT+k+S+5LzPVa3/k4/+fAT38vV+mnOcC4="
+  "io/netty#netty-codec-compression/4.2.17.Final": {
+   "jar": "sha256-Qlsoeh82mGpcjt12N5pJ3s35nShPNFTz+mB6Bzv7LBg=",
+   "pom": "sha256-tZofiTwHlh53WACmTuneh6Kgq1aA5yj9volzeLw3S38="
   },
-  "io/netty#netty-codec-dns/4.2.15.Final": {
-   "jar": "sha256-xeLAW0+uujzzdMxq8p1vSn6WnXyiIr6VjggAx5oC7k4=",
-   "pom": "sha256-0GczlcAyODSWQ8m+W7tng3iAy+xeXHE45vppqdxq2RE="
+  "io/netty#netty-codec-dns/4.2.17.Final": {
+   "jar": "sha256-OU9GSagkaDc18ospnQpIyv8FmuMOZU4qv4s/OSr003Q=",
+   "pom": "sha256-4NG7z/OUOqV9kwZG+POGg0rO01gx8DOXADRa8837jdM="
   },
-  "io/netty#netty-codec-http/4.2.15.Final": {
-   "jar": "sha256-dq5X6HrzezxBBxQPULkkSxRWFjpqIlUQg498WkRY7CI=",
-   "pom": "sha256-L2DNcK6TJT2XPGLgJ1FFD2dMJpDgBSvTo6SBnhApDe8="
+  "io/netty#netty-codec-http/4.2.17.Final": {
+   "jar": "sha256-pb3pGsgquQV532VZwL1+pq43Rg4/GBFqtBIhlCg7Nmk=",
+   "pom": "sha256-tXIO6iR6ewrpMvhnk8ECqeKzQj692EMsKBEarKe7nbk="
   },
-  "io/netty#netty-codec-http2/4.2.15.Final": {
-   "jar": "sha256-SpsFK9gVx2XZwF4nsyq70yosfD4zZMy5ks5x2homvA0=",
-   "pom": "sha256-/OSCZmOPHU6pbqH0Fr4mD6Ora0ryv3ovOrfP3V5VZUk="
+  "io/netty#netty-codec-http2/4.2.17.Final": {
+   "jar": "sha256-RQr5dCTPWNLXKtTUdtnikPL99p+hgcKJpubdF2u4ans=",
+   "pom": "sha256-/8YIHi4+OO2mkVnYC/yzGxAIydOjCTgJ6cZnku0zFvo="
   },
-  "io/netty#netty-codec-http3/4.2.15.Final": {
-   "jar": "sha256-8vlrdVcxfBN43Y2EtNmxhl2yhcXmZbEiDqUZ6fhokp0=",
-   "pom": "sha256-6NFDHsCI9gJtj6A60MDsascBbC2SdwktCheeUUBPXFM="
+  "io/netty#netty-codec-http3/4.2.17.Final": {
+   "jar": "sha256-n8+Yc+MbKJnEB7QtMgqvav62mAfmPZqGXDkbQzn6JMc=",
+   "pom": "sha256-iVg2OQ+L+TkRYH5V4RQwYPfSqGdy44HR0dV0mdFffnk="
   },
-  "io/netty#netty-codec-marshalling/4.2.15.Final": {
-   "jar": "sha256-u8ZVtSUzh/Vmsl1BhRUpUfASH7Ov7yw1LnqlK5+5ZdM=",
-   "pom": "sha256-adEoNDr92lR7EVWv2nDxq+G/YKVqjrvLOpFiqKnZuUo="
+  "io/netty#netty-codec-marshalling/4.2.17.Final": {
+   "jar": "sha256-7l/+1jjaa34rRWdVm9X3ixj2Nc2qTzttI6onzPbLV8I=",
+   "pom": "sha256-oBdpyv1YWIECwj7jpjS+y0SdX0Fmk+XmyDWImnxYyZg="
   },
-  "io/netty#netty-codec-native-quic/4.2.15.Final": {
-   "pom": "sha256-q3K9s3OGerJU1MPWz6BB53C2EeWLk8Xgo0hV873fGoU="
+  "io/netty#netty-codec-native-quic/4.2.17.Final": {
+   "pom": "sha256-8ymGUzuD/axSyfvDjTyUcORxq/6YOMFKzEtskXcGM8U="
   },
-  "io/netty#netty-codec-native-quic/4.2.15.Final/linux-aarch_64": {
-   "jar": "sha256-WajlmqnTqIbNf64w+z06GOvuQPqdwIuD64i+5Yz0Z3Q="
+  "io/netty#netty-codec-native-quic/4.2.17.Final/linux-aarch_64": {
+   "jar": "sha256-NQukyHy40gZtiV9RFgXhR52iwl4r9cLPXctM00/KrnU="
   },
-  "io/netty#netty-codec-native-quic/4.2.15.Final/linux-x86_64": {
-   "jar": "sha256-hQ7Vn6xmebXiBb9TGHtF268tEF7l9mlEBkXSrNiVJOw="
+  "io/netty#netty-codec-native-quic/4.2.17.Final/linux-x86_64": {
+   "jar": "sha256-kiWwaYUOIjgSY1m2060A3xyMUozlEjaCuAkMCew3vb8="
   },
-  "io/netty#netty-codec-native-quic/4.2.15.Final/osx-aarch_64": {
-   "jar": "sha256-zhj/7M7yGts8rKVTQGHJIe91BmLykCj93mLWUZbWOp0="
+  "io/netty#netty-codec-native-quic/4.2.17.Final/osx-aarch_64": {
+   "jar": "sha256-prW+5VUlnmuVXsxF8EJaAAMy011UWpqX5XMPDpOcAGU="
   },
-  "io/netty#netty-codec-native-quic/4.2.15.Final/osx-x86_64": {
-   "jar": "sha256-EJmZI78I/146dRBr2NvFteTQa15hT4wTWYHstDd8lEo="
+  "io/netty#netty-codec-native-quic/4.2.17.Final/osx-x86_64": {
+   "jar": "sha256-2MSFia36/XmNHEs5ltmxnce9nxeFUkuCE4ji23OlLdI="
   },
-  "io/netty#netty-codec-native-quic/4.2.15.Final/windows-x86_64": {
-   "jar": "sha256-QK26bfYFMCv5ikpGK7ACxGl/YJWM6nz+w48Pq2Mx63o="
+  "io/netty#netty-codec-native-quic/4.2.17.Final/windows-x86_64": {
+   "jar": "sha256-FUCIjHbVXv+YiZ1/HNEJ/d2hN5kuFw7kCWhxiG4V9Lg="
   },
-  "io/netty#netty-codec-protobuf/4.2.15.Final": {
-   "jar": "sha256-7POiRpU3SzVEcA2U21aHXakMHfvh5Dx0TcwV4eiZigE=",
-   "pom": "sha256-jgC64Kk0jBh7Ei9/Ap4aDrulRD+H9irXJykFTydtjjk="
+  "io/netty#netty-codec-protobuf/4.2.17.Final": {
+   "jar": "sha256-RLL8xLwdbAHtr+aubIp958PFutWWl6k7a4eaRaeKU4c=",
+   "pom": "sha256-5MpHeibHiA0GKmHjajenDI+ebmA/AIkEtyPoa1sm6+I="
   },
-  "io/netty#netty-codec-socks/4.2.15.Final": {
-   "jar": "sha256-QjDUNIEkHkk4KoPaL6nVmAxXAmaPxapamANGzgPTCCg=",
-   "pom": "sha256-D/H+JESYJyLD+RGScWm5oYvjaUwAm4nZIslzsKhF9+M="
+  "io/netty#netty-codec-socks/4.2.17.Final": {
+   "jar": "sha256-a1dgzFEs7h91FeJQEIkkcfOZUEX4TNbB0bbmzuU0czw=",
+   "pom": "sha256-1r3GU5ZTYQdL75D3sNK7jkMdenkIVy2/UfoW4+M3u5Q="
   },
-  "io/netty#netty-codec/4.2.15.Final": {
-   "jar": "sha256-FTsRoWZFlzOvefsNRmfzC/o5eSiW9omyHJOkpAkTh+o=",
-   "pom": "sha256-sLXSrAj8Ig2Mb1FncT9DRkPiLEXBjsAT7EYSzQ2cTh0="
+  "io/netty#netty-codec/4.2.17.Final": {
+   "jar": "sha256-rHb5ckRqL3KBhEH3RtDnPFhRmkaHv2gNK2h9fcXiji4=",
+   "pom": "sha256-aJc96flZHDqZ1DGp/h09uTiREDh6QsZnuKI0ZS/rPZE="
   },
-  "io/netty#netty-common/4.2.15.Final": {
-   "jar": "sha256-eCBqp/bRl8qpJikUCMAYiba5EMoPdAF9P8vazPlWKVk=",
-   "pom": "sha256-5tiUFFbAqD6Bq1eWqdEXrE62BVYbi6OeTbEY55k/Ro0="
+  "io/netty#netty-common/4.2.17.Final": {
+   "jar": "sha256-UCquKmaA6byjVYo/oJjwbcTYc0C4txTpJabWkIccCSo=",
+   "pom": "sha256-AQCBby8WPRbQwDUYHW+0bXRfbe7XWcJXZ6/mG+vXhfQ="
   },
-  "io/netty#netty-handler-proxy/4.2.15.Final": {
-   "jar": "sha256-oGqqqhoubrJoJOU1Zr/QILqTCpOQ1XofC79XMW41c3M=",
-   "pom": "sha256-/0kUYzjiXguLbdhw4hg9BiyGcFueHuSiQxbIH18ZGuI="
+  "io/netty#netty-handler-proxy/4.2.17.Final": {
+   "jar": "sha256-lAib6mum8ySHJfK/IzqivHCsFUfCG5vfx1SPcQqEWqA=",
+   "pom": "sha256-rhPXgsGespmpK3TmKQJW4TBkApOXxABm1tKJQrMzBZI="
   },
-  "io/netty#netty-handler/4.2.15.Final": {
-   "jar": "sha256-mbWeS+pyIg0q7VLfi6832XQxsGreCxNSJs33MWiXXqs=",
-   "pom": "sha256-omoi2DUluf+cHSF+YhGjWFvWiDVLpbW8dmY8n7BasZU="
+  "io/netty#netty-handler/4.2.17.Final": {
+   "jar": "sha256-TfEcdSC1VsXiyEuTkYJpnUj8uwnpemu14cC2g1In0SY=",
+   "pom": "sha256-uPjpdMyDKE9AC1j0PbXZRkBHYBJ2Xk6cRvjvFN1cmgQ="
   },
-  "io/netty#netty-parent/4.2.15.Final": {
-   "pom": "sha256-4GUVjGqeWiONLlBYvbQeSqO4PJsLV9pPW8kCntRa568="
+  "io/netty#netty-parent/4.2.17.Final": {
+   "pom": "sha256-BKQoCXj1WLSvpQra6FaQLOX82S+jBGgjOuacZk2No2c="
   },
-  "io/netty#netty-resolver/4.2.15.Final": {
-   "jar": "sha256-JDGEl/KjpkWWT+1Bj0iHm6ETZcq44fjWbEf6faFe8Zo=",
-   "pom": "sha256-rcbfcXVa/IHdpi0ourEVeXVxbXcGrZZx94Y034FzOHo="
+  "io/netty#netty-resolver/4.2.17.Final": {
+   "jar": "sha256-ektZm5wMKaUF07cxHxQt+IP7J9D2dJWny69TOw5FZiM=",
+   "pom": "sha256-zKGd7t6cS8E+De+ABnxHLKHbjaJqLOOsZQsgdmqIZHg="
   },
-  "io/netty#netty-tcnative-boringssl-static/2.0.77.Final": {
-   "jar": "sha256-c6InJlbhdIP2X87HjA6T7RTV9YS9pafVHqWmNtXPYO8=",
-   "pom": "sha256-d4liDA3zFl/JBeS30awTchW90+z6N8B1eGeSufsNokQ="
+  "io/netty#netty-tcnative-boringssl-static/2.0.81.Final": {
+   "jar": "sha256-0i3+ROEaq2+cw2yDtiHpuSWoMOFfzi+kBIMHnXSCB6k=",
+   "pom": "sha256-hkj7n8+Zg/InpdXSV66tZ576Eega+8ilWzaChBbIrxo="
   },
-  "io/netty#netty-tcnative-classes/2.0.77.Final": {
-   "jar": "sha256-1JImkwgzYAG3p+ygJwMoLD10yMO0/gjFB4z+/u2n408=",
-   "pom": "sha256-zhFqFKzdkRWdOSF4Ww3mLGKkeW+PQNGe2k4ptrnf9Dc="
+  "io/netty#netty-tcnative-classes/2.0.81.Final": {
+   "jar": "sha256-sxe/9cQf6losLu/rzCXF7khnJsk+WAIAvEyex/wz4fI=",
+   "pom": "sha256-MqCr9s2xXAAD7CQUF+RWHFTXtpLjfbNL2+z61fQIjBk="
   },
-  "io/netty#netty-tcnative-parent/2.0.77.Final": {
-   "pom": "sha256-ppIc9a05f3dgUNlUMCC/wHNZMv3z8ksUHes+fcDEwLE="
+  "io/netty#netty-tcnative-parent/2.0.81.Final": {
+   "pom": "sha256-fPkRD8pzkxA5Ae5c22VBJq+if/S4nH3Qzar4rnnpY4Y="
   },
-  "io/netty#netty-transport-classes-epoll/4.2.15.Final": {
-   "jar": "sha256-vlCUB/1xpLgzeFZ8YTQg21RNZZu1It97JTodvoyil/4=",
-   "pom": "sha256-w2AsL/4gFAb1LjkIYcjNwpCglQsjU82uppNqnFZWVo4="
+  "io/netty#netty-transport-classes-epoll/4.2.17.Final": {
+   "jar": "sha256-TiHYouNCnZ3pZ6cW1YEZ9XWFeGvS9yE79bJ3cEJSad4=",
+   "pom": "sha256-2aSKwASWubZqO738QwdbjlXbcM3skxejRVxnkENvBqo="
   },
-  "io/netty#netty-transport-native-epoll/4.2.15.Final": {
-   "pom": "sha256-nkXMVKRyv81Jtb0wbBBh9iUg9b3E5K/It+E/46y3iIA="
+  "io/netty#netty-transport-native-epoll/4.2.17.Final": {
+   "pom": "sha256-tax9OXwUoSbg4MF4smKtluMP717f4w6EgOP4zrlSktY="
   },
-  "io/netty#netty-transport-native-epoll/4.2.15.Final/linux-aarch_64": {
-   "jar": "sha256-WkAenftPk343oiIfa5HaJaAI6sHwjd1LsNntIODjJmg="
+  "io/netty#netty-transport-native-epoll/4.2.17.Final/linux-aarch_64": {
+   "jar": "sha256-3vBinJ6Z8NiW6BDZQlLl6wIn491mCl7It7S786iyXUE="
   },
-  "io/netty#netty-transport-native-epoll/4.2.15.Final/linux-x86_64": {
-   "jar": "sha256-VEDjj1yihY/ujXiY5lKR4FtmVzbJ6KFMgy5wdRH126Y="
+  "io/netty#netty-transport-native-epoll/4.2.17.Final/linux-x86_64": {
+   "jar": "sha256-wpWx1/RuPHN1yT+kyKvMOUQ5jF5OtT4xWHy78L9VnU8="
   },
-  "io/netty#netty-transport-native-unix-common/4.2.15.Final": {
-   "jar": "sha256-ueqfxa1eugTpmv3/dbLrl7Xd+yrXcuLy712PJ388vXY=",
-   "pom": "sha256-PHTmq7oFksjigPJiOU192YMbOsxHf5gXpYbWxCCpryU="
+  "io/netty#netty-transport-native-unix-common/4.2.17.Final": {
+   "jar": "sha256-4BqkZ7kQTeVKV8CMKQ9wsi5T7JfPVYPIfBEhcO9YMsw=",
+   "pom": "sha256-r+Q85tAao6kVvv/mlnFJbkFuGZF7JfZsPnXR9vtdH9E="
   },
-  "io/netty#netty-transport/4.2.15.Final": {
-   "jar": "sha256-n7Zx6WZRBmzxoo2tPxOCx8md9bgybUohTZo3WzEfjcE=",
-   "pom": "sha256-Ta4gEvr/cYZwdwOzlST6fCAu9Br65bk4Sgk3zDwEFLo="
+  "io/netty#netty-transport/4.2.17.Final": {
+   "jar": "sha256-0kCc46c1y6tBiNDqXYKr7YI6ageoOJ9Jr0qeEkOlYrw=",
+   "pom": "sha256-mS952b5aFfLvBSUMRXtEZ42hZZ3qXW/KbiXaGfsESaI="
   },
-  "io/opentelemetry#opentelemetry-api/1.63.0": {
-   "jar": "sha256-Bzd9bz+yzPuLi3EykL9IdZ+SGNTnJGfzzO5ViVkm7ks=",
-   "module": "sha256-2Q6XOTY6cY5X1afoK6hvKOlg3V8x3pPz/yqN7fyo728=",
-   "pom": "sha256-h/FGhfFqWPWDzp2bdHDacL+qmkl5Nsy2lHZVwEOUbmo="
+  "io/opentelemetry#opentelemetry-api/1.65.0": {
+   "jar": "sha256-/6rZM0rEHAK2ggsZ2lidE9ynLXxmY8yWIcPKZJAfeZU=",
+   "module": "sha256-wUdgcYwbD6vpZVYdZO2jTNX81qnbDrMdRS0syPTtcZQ=",
+   "pom": "sha256-odB6+cZDxBlCo1Ue/vnavqNfMbhs0PB6V3Ii4/wqf+Q="
   },
   "io/opentelemetry#opentelemetry-bom-alpha/1.62.0-alpha": {
    "module": "sha256-Ctvdj3xQJMDsVFs1xdcG2fwMZWceK/rXhhZC1yyAf/4=",
@@ -810,55 +855,55 @@
    "module": "sha256-WZ+fFjLlgDOk3KJTVbez+FS8xcYBpLjtroitJZ+FrWk=",
    "pom": "sha256-2FT3moa+aCGEzx1/ch+nRIPccjSoQ0FyzPhDA2o0T5g="
   },
-  "io/opentelemetry#opentelemetry-common/1.63.0": {
-   "jar": "sha256-bgq0+oayWBhIMozCXAAYjWsIJvA5BVrshTUuvPZLBd8=",
-   "module": "sha256-dncrCur9uc45KlrxHKIh7YPpjmZSRnTSry+6Vb1eXjs=",
-   "pom": "sha256-Hld689hiXpJnga1QcR/E9KLOBEpb39AynJLITKDpZb0="
-  },
-  "io/opentelemetry#opentelemetry-context/1.63.0": {
-   "jar": "sha256-+W0T0dtL8JDus20MTiEeBIoe9IpZ2DNWmzOq5LR2Cnc=",
-   "module": "sha256-80QrXj7sQCCIUwfP63yME8hibZXWxO2ySb5YO7NAzW0=",
-   "pom": "sha256-SYxXGnjCe6S9eE118Tl/MxrdvuHtR3D9DGEcj4cXauQ="
-  },
-  "io/opentelemetry#opentelemetry-exporter-common/1.63.0": {
-   "jar": "sha256-8oh0YFWpEY0kpmLNdSbNXrSV/zfl5OVHmKdRtLvlbiA=",
-   "module": "sha256-2eL/Kuw9QVypRERgzBpQ4rknQuPRQ2PxeAlmUeBor7s=",
-   "pom": "sha256-goSXfpSRoKe70JLqByPU1a7qhpQ9lUnabqyIvtBzznA="
-  },
-  "io/opentelemetry#opentelemetry-exporter-otlp-common/1.63.0": {
-   "jar": "sha256-mH+4QeqcSxNpn8XBr8hCxeg7OOGCIoIc355kScTNVIM=",
-   "module": "sha256-JvLAx5R9dba03L5U/Mg4S1W/GxAawJgY86x7biXPZsE=",
-   "pom": "sha256-icuZt6FKZTkNDx19n38FgpSz2ph8MaJLh0gh8I5RW20="
-  },
-  "io/opentelemetry#opentelemetry-exporter-otlp/1.63.0": {
-   "jar": "sha256-SHflYPDKA2dc+5ntVFfA0YdelTOB4CnxmCgKyoodD0c=",
-   "module": "sha256-nifMnK1THaSEVDFGe2RUvPpzFDisVfMWrpVhsF8iL0c=",
-   "pom": "sha256-/Voim9MP6Cjr0CeZQbTl68znCNSSeKJDFAeoRfgIJTw="
-  },
-  "io/opentelemetry#opentelemetry-exporter-sender-jdk/1.63.0": {
-   "jar": "sha256-sB+w+YDNM5gQT6whOm/GRtLOio+LS05JpsqgRRTKSJU=",
-   "module": "sha256-/y3MLFnC9L8Ys1A39YH4loHuyAuBh8tBWPk+FPtmBTg=",
-   "pom": "sha256-uYGt1YAg9sW1QvUcaUh9zHS2fgE17XHk83dB1kvrPkY="
-  },
-  "io/opentelemetry#opentelemetry-sdk-common/1.63.0": {
-   "jar": "sha256-dezJN7athO/YOPRF7n+BDxI8VNjFfsu+yRlvAJ/hjNY=",
-   "module": "sha256-0xQgVHOVHI+tuhEbihduEPQxmEYojuDGwTBtwllY+wo=",
-   "pom": "sha256-aeJ8+qsG8HUj7l82HjoJjIu8MnkCbLfUskweOIAIpcQ="
-  },
-  "io/opentelemetry#opentelemetry-sdk-logs/1.63.0": {
-   "jar": "sha256-hcTyB/KkNzIa94ZORfkmN7fKXpyWERA+L/MivJ5sS9c=",
-   "module": "sha256-LITncsbuRaow672xVAPdRN5oXAmNefFGGrRUcq88ksw=",
-   "pom": "sha256-ym1S0m68B7G1HLQMm1AViQIjK1dbH3rKAXLAggz97MU="
-  },
-  "io/opentelemetry#opentelemetry-sdk-metrics/1.63.0": {
-   "jar": "sha256-IUD/gr41bg13ogb19/SGjSLUnv1JdtAN7i/FLx2MZw4=",
-   "module": "sha256-gwX/Y2T8bvlcpORBieAf5l+9IvQjuFDbCSLNvOCUmDQ=",
-   "pom": "sha256-bFxEo4eFUZGwv610UwuLosCIKpFT018PyiVV+cyOPO4="
-  },
-  "io/opentelemetry#opentelemetry-sdk-trace/1.63.0": {
-   "jar": "sha256-s62EwonUIdiuAGLXggQzhbhOA5S4WfYyncAtriSF58M=",
-   "module": "sha256-VfoteiI7K8+TWOCEd0rouXEk+o0I+oPF2svAuO8Aq8k=",
-   "pom": "sha256-Nc70uQz6KJN1NDjd2rHjMqnlRgNmDBwcNfPegQoQs5Y="
+  "io/opentelemetry#opentelemetry-common/1.65.0": {
+   "jar": "sha256-viqMPkWKOzuN4GcMn2ZJYktLbxDzveZNPTQKAp6GRU4=",
+   "module": "sha256-SjPrBi41MMA+mS9moZYhMAqt4xZD+kwszGpUYbR0KPk=",
+   "pom": "sha256-e/UioAi1uWXJRoSJzPG/qe/F/etKuqFlf3ZLpOH2jgg="
+  },
+  "io/opentelemetry#opentelemetry-context/1.65.0": {
+   "jar": "sha256-fXY9cBQS3BDVxw3oIXol0IvOG3/o/j48aBhWjhTBqr8=",
+   "module": "sha256-vMVWr5fMHQi6rMA7eUsmLO4mysk6ht1uOrWDDvlqIbg=",
+   "pom": "sha256-QqjDz6HyUwzZTsUrlqwXxqR5lnCdr7cI4quTGQ16864="
+  },
+  "io/opentelemetry#opentelemetry-exporter-common/1.65.0": {
+   "jar": "sha256-wXAF2Cv476MAMosVCZ+kEA7/IAOKHbbFDmBPWS92Qec=",
+   "module": "sha256-W/cWFvV2ohJnNppzGKK8GkGqkTfGC5Mui1tHcd2j668=",
+   "pom": "sha256-y6ib1+9XgpW5k58yjDa22fj5GwCHExwYaErYwRo5U1Q="
+  },
+  "io/opentelemetry#opentelemetry-exporter-otlp-common/1.65.0": {
+   "jar": "sha256-gh6gSHMbIXl94zjOv+ToxDlBTPiisTEQwtXGkji+Qx0=",
+   "module": "sha256-QesD+6ZELIiSHwLb4Zw3P6dUrMI+16yliWp/dMNtN4Q=",
+   "pom": "sha256-y0wPe6+mgeMc9WkT5fPi5VhSJ2XDJhOZemOppuCpUgU="
+  },
+  "io/opentelemetry#opentelemetry-exporter-otlp/1.65.0": {
+   "jar": "sha256-72zV/p3gHKorwGKiEyLS5L8Hx9u5aMIf70NzMl+8RS0=",
+   "module": "sha256-aITTZhyS/ngh5CG1LKzx3vMfufGfZw08ILfh96LK98g=",
+   "pom": "sha256-UJn6FYfOTEolPwv/OdFlzVrBeDjTarQDUOsraGGUb7c="
+  },
+  "io/opentelemetry#opentelemetry-exporter-sender-jdk/1.65.0": {
+   "jar": "sha256-RTdijHbkz7sVfzcb2Lkqdg7aj06WCgKquqzYnse8Dl8=",
+   "module": "sha256-dEPMZ2ZyVb75qw3zMKNmpJh3Rs2ymeDzaTix1GRCSIQ=",
+   "pom": "sha256-koy9yTESOu1cUfrrU3/OYeQlZtGcLaNYTb9+SxfvBOw="
+  },
+  "io/opentelemetry#opentelemetry-sdk-common/1.65.0": {
+   "jar": "sha256-t3Vogd8UAALEz1I5Maxst3qY8tQ4anpZ9NPGTayfBRo=",
+   "module": "sha256-RNoNGoy9v+HPlrkkCjauZVh0lzqIT2oNC830hFpDfq8=",
+   "pom": "sha256-LKndqOBNDekVDZt8csSQ5KXjeC17RYK9ni+/LMBkIsE="
+  },
+  "io/opentelemetry#opentelemetry-sdk-logs/1.65.0": {
+   "jar": "sha256-eiL7MRAYQnBaVyVv+9fuYPWt51pRlEo7QxacLrcVg1g=",
+   "module": "sha256-tMvj2adIW7tqMi1g/x9p1nulk2WZdbWTbk64yx0QyiQ=",
+   "pom": "sha256-taCGY0zObl0oVllW/rcbvJ54kcKi73IeuXiBozsFgAw="
+  },
+  "io/opentelemetry#opentelemetry-sdk-metrics/1.65.0": {
+   "jar": "sha256-buch8bsKLP/JuxwALfWNbU0NmRbl+ZaMMIj7s6p9gqg=",
+   "module": "sha256-wI0J+6tEX8IwZsXKgKqAGbEXpFd+s8vMDoj7lcBRj20=",
+   "pom": "sha256-jAC0ZAVAq8JqwUe+ouDHzqsTkrwawHmPl/cksnwA2n4="
+  },
+  "io/opentelemetry#opentelemetry-sdk-trace/1.65.0": {
+   "jar": "sha256-/keal1u+GlmJw3hm6gZSBCMKuDUCXH2pks+QZTZQQFU=",
+   "module": "sha256-rBIxgJkWx7KQPzqfVMxiymD1XdZCoCn9QBt0pjuR3iI=",
+   "pom": "sha256-GY/ndZxV/RzEA5YZRNL1/kFipkVslLS+510ljXp+Y9E="
   },
   "io/opentelemetry/instrumentation#opentelemetry-instrumentation-bom-alpha/2.28.1-alpha": {
    "module": "sha256-0HK9MSFw5EXYOL3g/92bp7WOrSBpzXjUSqf1nrPN9PU=",
@@ -943,43 +988,43 @@
   "io/swagger#swagger-project/1.6.16": {
    "pom": "sha256-8pK/n5UkUJligXplngL9EjkUEndT3M+GU3p6tHmNkj4="
   },
-  "io/swagger/core/v3#swagger-annotations/2.2.50": {
-   "jar": "sha256-ZuVx0ZoqxhhCAHGU99rSIfahMGccDZm/hUJ572RYoWs=",
-   "pom": "sha256-+SSblg01DCCWmV4lJd+D28pis12IPj8Aag8dGSvQutY="
+  "io/swagger/core/v3#swagger-annotations/2.2.52": {
+   "jar": "sha256-8IbFygHrCi+LZwnYkiA2KaD8/20hcB/C+QDyiNEunEM=",
+   "pom": "sha256-7h0J9uPJqD9h8K1LIbrd7bO3dv8Yo/FM65IIP8nS4aA="
   },
-  "io/swagger/core/v3#swagger-core/2.2.50": {
-   "jar": "sha256-qklhlU5gvDZ0nZXbuLhb4HSitJFicNPSM5Rrb6wFWwE=",
-   "pom": "sha256-K/PRjnnRCJA5pwmgSm/PRtzEwE7Ra9XyAfZF3d8QH28="
+  "io/swagger/core/v3#swagger-core/2.2.52": {
+   "jar": "sha256-0jfLu1vKdsKOxBWVVusCcnvAES3JyfdfZRQJ53kMGhQ=",
+   "pom": "sha256-U8t6/LoaSaFiLmj8Z0g/731z782g5gZUQHVGBPQm3a0="
   },
-  "io/swagger/core/v3#swagger-models/2.2.50": {
-   "jar": "sha256-jADAVoGQUIuyF/bqWu1IPJtDKirTVumx0/XZ4gTxZO0=",
-   "pom": "sha256-B6HTzUvzEzF1d3H1QSItnnaLX+XVy4DTBTpIInMPeiQ="
+  "io/swagger/core/v3#swagger-models/2.2.52": {
+   "jar": "sha256-BF8fB04uaXRRhyoLQB5rIw/o7SSHuwRzBy2ja92C0jM=",
+   "pom": "sha256-aDcaWpbDBnc/k+NMdJPm6Sq3yxPV5UbUlYnYDshhZ+E="
   },
-  "io/swagger/core/v3#swagger-project/2.2.50": {
-   "pom": "sha256-JQDbGtHS4zx130Cn/CtSrqgs5yAlJ0RBqmmwZHpLk34="
+  "io/swagger/core/v3#swagger-project/2.2.52": {
+   "pom": "sha256-WEppsfqlPLjtkJ/4Z+llf7vP6iQiQmqot/ptivCG5mY="
   },
-  "io/swagger/parser/v3#swagger-parser-core/2.1.44": {
-   "jar": "sha256-JaV9BZ/w2H9jm9ddLmsak9mWaWcjQMeaC18OBrvbg58=",
-   "pom": "sha256-8JJ++2PtzP7VrDo60SraNVEKV41l5dAShyrqKcMLCcE="
+  "io/swagger/parser/v3#swagger-parser-core/2.1.46": {
+   "jar": "sha256-nPZnX56Yb6KQ1vgsRN3ESduZ4nFYWFqC0TRfcdlM9Rw=",
+   "pom": "sha256-vHtzLNatDe01CGWPrtGj9q4V/Pvw2A7/yypQ6cN5RaU="
   },
-  "io/swagger/parser/v3#swagger-parser-project/2.1.44": {
-   "pom": "sha256-PYxXUCz6JrSXWTxNHnYoRXm4C3WTEex01myR/D9G69w="
+  "io/swagger/parser/v3#swagger-parser-project/2.1.46": {
+   "pom": "sha256-RKW/KFuQ9ikVfB+V+St4amuYpeefx2nLhQjDF/DEU0E="
   },
-  "io/swagger/parser/v3#swagger-parser-safe-url-resolver/2.1.44": {
-   "jar": "sha256-Kn8TF42NC9RFLhKJgI2G7XoCKSzL57VOdww1QhnU8Lw=",
-   "pom": "sha256-LnuAIWoWfmIoV2NfR+iWWEAo/OrH/GiBKgQYk7Yijuk="
+  "io/swagger/parser/v3#swagger-parser-safe-url-resolver/2.1.46": {
+   "jar": "sha256-3fZfN5O2BgulQ9T4tIdmjRW7187z1TXyI93fdycfje0=",
+   "pom": "sha256-d15qmPx/95AqCYpwQ4ap1jiMF3xY386Ue8AHIJfWh5E="
   },
-  "io/swagger/parser/v3#swagger-parser-v2-converter/2.1.44": {
-   "jar": "sha256-ACX7dlMQjhy6SrFMZxsvg9rq5lE73TzlO1ghPhtKznU=",
-   "pom": "sha256-OvyP/uHcvgYpp9Q7+429f167EUjeaWF87amZCh3LOQI="
+  "io/swagger/parser/v3#swagger-parser-v2-converter/2.1.46": {
+   "jar": "sha256-hRJgyO6yceajCNygDyMdU41WjTIbMpn9DdmE585gXVI=",
+   "pom": "sha256-1zKBQqRYCggEF34dO+czohtsb06IMetqGZya1PRGccg="
   },
-  "io/swagger/parser/v3#swagger-parser-v3/2.1.44": {
-   "jar": "sha256-nFOZ3IMk7gzDGjEa4VhpwW/UgWN9pPUJALPOLG5jWhg=",
-   "pom": "sha256-M954jfLAvyJuA1NXIiF3zeEx5WOt3dRQKNW+TWgaOKQ="
+  "io/swagger/parser/v3#swagger-parser-v3/2.1.46": {
+   "jar": "sha256-FuB6r+Zh1zeXdjPHFtK+I6gFXGhjBXdllQojRxmA8rQ=",
+   "pom": "sha256-zJ4MagTCLMKoszT2APiNC6GNqhfkZUBUtn9VeHOkWaU="
   },
-  "io/swagger/parser/v3#swagger-parser/2.1.44": {
-   "jar": "sha256-f6KKuBN2E4WO/xbkdEyrcFQ9VQVRdgP5D0Ey/t0xa7U=",
-   "pom": "sha256-NxGTKFEA1gXQY64l8HkpuEuJxry6pv1TRp+rwMxHuqI="
+  "io/swagger/parser/v3#swagger-parser/2.1.46": {
+   "jar": "sha256-6HyoxtKxY80wdaGytF5ZPEiy/6Joum5oIjk1gYg10OU=",
+   "pom": "sha256-kGVU4PajRWW5UN9wS3Cy+YLqNVyry/QzpL8k1YaXcjE="
   },
   "jakarta/activation#jakarta.activation-api/2.1.3": {
    "pom": "sha256-slSZQMF7aGWjT2E1t3Iu2Mv+9tC2wNs3LDDwNGvIzVg="
@@ -1017,24 +1062,28 @@
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
   },
+  "javax/validation#validation-api/1.1.0.Final": {
+   "jar": "sha256-8517pyU+NfWsSAgewbwoxd+bMqxLfbIIU+Wo52v3sO0=",
+   "pom": "sha256-uGNJEebL5sFLML0G44N9fmko/H4clieN7GFwi2qu4hw="
+  },
   "joda-time#joda-time/2.10.5": {
    "jar": "sha256-Tuc+f/ji3w1ONAjPGhUnpZ8mXdn7Q/ubLrgY2H+TdZ4=",
    "pom": "sha256-e68nY7sOgdUYq6BpP2KTddt0ltAhBuTYCMUeD4wxTT0="
   },
-  "net/datafaker#datafaker/2.6.0": {
-   "jar": "sha256-eJlTomMEM/nEUhlhZQtBQqBus1uHjTz9V94Vc89i1qw=",
-   "pom": "sha256-zYyR9Q9SK3Tkn4L8V0+IbO40KKjLJb6TjqktLJsfxM4="
+  "net/datafaker#datafaker/2.7.0": {
+   "jar": "sha256-6QAZfAHbpcSdqcBtOiA9chACqvDmyh19eEnvA9VDb0M=",
+   "pom": "sha256-wH4IcMCHA6vdpfJYs234kIxl55eEzKmQruBQLaM3JhA="
   },
   "net/java/dev/jna#jna/5.19.1": {
    "jar": "sha256-T7FB3Y72sFhf/O6kvElgL7xjEvqXfixIh5TqPmqv7K4=",
    "pom": "sha256-kRt1SgO2avD+0rvf3DqGgHNg3QNq07SB71FixoXkVr8="
   },
-  "net/javacrumbs/json-unit#json-unit-core/5.1.2": {
-   "jar": "sha256-GEYH7+bTFBUPKwNzovmj9AwgcVlNlI/crWcVtN13TWY=",
-   "pom": "sha256-FDtd6780ulUhKZ/2Reemhuz/JAV8e3enZSR0fQhUSdw="
+  "net/javacrumbs/json-unit#json-unit-core/6.1.0": {
+   "jar": "sha256-HnXXhmddeoyHGApYTTTOTm+A9gaIYpFyMo9bX3OIa9o=",
+   "pom": "sha256-UfUGcOsdfGB0I8M+AuMh4YtsMsB9svFFcoY++LH6A9M="
   },
-  "net/javacrumbs/json-unit#json-unit-parent/5.1.2": {
-   "pom": "sha256-Avd919kC/I3FpLN2fnPC+tfsXQoqqD/VoPsImPEugt4="
+  "net/javacrumbs/json-unit#json-unit-parent/6.1.0": {
+   "pom": "sha256-AIAiOI8FRtJUlZlC5F/yoWgNTiKp6bZg6wVQoEamXL4="
   },
   "net/minidev#accessors-smart/2.6.0": {
    "jar": "sha256-IiyfVHuyCpn8SGQDo5g1LRMG+2cbOKvX7KtkAd8XDmE=",
@@ -1078,6 +1127,9 @@
   "org/apache#apache/38": {
    "pom": "sha256-mwpfKN37S3UAo3AivugkXv3QRPuaPXn7gnVQkj7MxLU="
   },
+  "org/apache#apache/39": {
+   "pom": "sha256-cXUu1MJDWh2Dhf4KTTMPOdBO/sifDRul0VmNOfc5ekQ="
+  },
   "org/apache#apache/9": {
    "pom": "sha256-SUbmClR8jtpp87wjxbbw2tz4Rp6kmx0dp940rs/PGN0="
   },
@@ -1100,9 +1152,9 @@
    "jar": "sha256-HBUOPS30tCN7R+KP6iB5+w2jJFeNXMpqX+0uN6Ygguw=",
    "pom": "sha256-W7ihmK21l8MCBLTxwzb9s9KBZTZAPprTNJqyAAMuVEU="
   },
-  "org/apache/commons#commons-jexl3/3.6.3": {
-   "jar": "sha256-CHaxxTlufXp+/aQYcs6CEMooQ1sjqExjROzuOQsTTQE=",
-   "pom": "sha256-IcpRo6TTEvuzPBVYBCif3wLzOo+TLHSyg+VsdMx1ZSk="
+  "org/apache/commons#commons-jexl3/3.7.0": {
+   "jar": "sha256-p+COwy2EZXHlUnHFR8ELfexqlESH3cKXlnCHkiGmP+U=",
+   "pom": "sha256-A8w8uxyXR33k319cb5ThDrB7aP7iChAHHzWJw30Cd/U="
   },
   "org/apache/commons#commons-lang3/3.20.0": {
    "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
@@ -1115,6 +1167,9 @@
   "org/apache/commons#commons-parent/102": {
    "pom": "sha256-Gjd1+ksmWRCUHKfwnGsN9LMPYeMB8D2+u/01xJynQK8="
   },
+  "org/apache/commons#commons-parent/103": {
+   "pom": "sha256-B0B4FfPBRBoHjhbl3eLer2UqPb378uujtWPVYSEHlL8="
+  },
   "org/apache/commons#commons-parent/22": {
    "pom": "sha256-+4xeVeMKet20/yEIWKDo0klO1nV7vhkBLamdUVhsPLs="
   },
@@ -1203,24 +1258,24 @@
   "org/apache/logging#logging-parent/11.3.0": {
    "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
   },
-  "org/apache/logging/log4j#log4j-api/2.26.0": {
-   "jar": "sha256-gg3nu69DDq8uPlzLkvI+IIV5fFrE1Pf8bItmD776Hbw=",
-   "module": "sha256-oSTwJk9jCkX7b0GfRhR0KXi1tRco8J5kAwNfHWPcTCE=",
-   "pom": "sha256-pLhyPB5gXu3Cs5bdtTL6BhryQufi4mmOytUCsMNcV7I="
+  "org/apache/logging/log4j#log4j-api/2.26.1": {
+   "jar": "sha256-8YEKRwTMzgGdArugKdwCpPKsDJl/ZHtGXn1AnBkn+CI=",
+   "module": "sha256-Xtk/b7UzS/fuUpQ9GmVLw6Hz8Qdlri/Uu9OHMzvmZ4o=",
+   "pom": "sha256-yKuGj5xTIjO9EvMRzqkKP23mXqB6eqRww+K7+Dtcefs="
   },
   "org/apache/logging/log4j#log4j-bom/2.24.3": {
    "pom": "sha256-sXq38yj0WGt+cfjJT8NaXaK86AcFpdYwBAIsGSiDNVg="
   },
-  "org/apache/logging/log4j#log4j-bom/2.26.0": {
-   "pom": "sha256-1K8Y0C3O/GV/Wkl/M5wUuf3lVGhsfIHF+Acr4WXbdXg="
+  "org/apache/logging/log4j#log4j-bom/2.26.1": {
+   "pom": "sha256-RBWtGJ3QTbVJWKQ+I7N8w5eh7e6eiIIUuL1H++gZBy4="
   },
-  "org/apache/logging/log4j#log4j-core/2.26.0": {
-   "jar": "sha256-QGuzEyxHpdMi5cVx/rB4fKhElkafNG61Hx7y7kVJmQI=",
-   "module": "sha256-l9KA4YMBLdiYgQpxdqI4EntnyCUX7CvUXCPEHOB5kLs=",
-   "pom": "sha256-pAJ6Ewgiftxul2LUHNIAqueglUL917rrR6l0EJ5WduM="
+  "org/apache/logging/log4j#log4j-core/2.26.1": {
+   "jar": "sha256-LsjDv1ptfIm+hiARai/Jc/fdoa0CYa05PE1HJu39Pcs=",
+   "module": "sha256-A7/Yrb4wasRgAeyd5mj45dJPZlnyEvxk5iobZypaL2o=",
+   "pom": "sha256-Gj/ZpEZ8OrmxJ+cUG+8Sm2JCj+Ey9/klw69/Uk3XqLU="
   },
-  "org/apache/logging/log4j#log4j/2.26.0": {
-   "pom": "sha256-5fqx/dFG24mAzuDdE4P1+vinkmYG+si9qpv+8XyY1cQ="
+  "org/apache/logging/log4j#log4j/2.26.1": {
+   "pom": "sha256-6kcFcl/ZS/XevikR1Op68giYYD9oNU5kskYaDySeRF0="
   },
   "org/apache/maven#maven-api-annotations/4.0.0-rc-5": {
    "jar": "sha256-H3MlwBoKxaUgbK/wn6OIUgxlBdq4UBePRS0saq09PIM=",
@@ -1277,6 +1332,9 @@
   "org/apache/maven#maven-parent/48": {
    "pom": "sha256-zJ7thLkKlsvDOu/syT+suaSflgrWeJCRYsV5NWz+Esk="
   },
+  "org/apache/maven#maven-parent/49": {
+   "pom": "sha256-ypBiAe403gnnZjLF3sBKm4aO44zmjBNLdl/Rhx0dPu0="
+  },
   "org/apache/maven#maven-repository-metadata/3.9.16": {
    "jar": "sha256-vD3UE7iaFraV81pdBJa1jqJ4fDC3tgYsEw0k1tdkcg8=",
    "pom": "sha256-HAGLvWzVE7Q99d1kyCV5sUxBTTX5ngagw4eLBa4HCRI="
@@ -1298,44 +1356,44 @@
   "org/apache/maven#maven/4.0.0-rc-5": {
    "pom": "sha256-hRSh6zmY8SItJFgJCcRXbVzw31PUBp27tMptNDE4AvU="
   },
-  "org/apache/maven/resolver#maven-resolver-api/2.0.18": {
-   "jar": "sha256-aD5GBkP145WPs5qRZTytBM2HToPmQycvRRUWTXD/n34=",
-   "pom": "sha256-LCU1WXwGQQbYCIWE1D8DNYgadzNiiS3IcAh46vTj6rc="
+  "org/apache/maven/resolver#maven-resolver-api/2.0.22": {
+   "jar": "sha256-rD8dypHVCJqltKaC1BIUG8kLCjQlZhTj2ecAxjZVVRk=",
+   "pom": "sha256-h+h/4ac6GMlMDhfWm4M/QJjL5FDzlUdkmv0u+25ThuQ="
   },
-  "org/apache/maven/resolver#maven-resolver-connector-basic/2.0.18": {
-   "jar": "sha256-BE4kkBODV8Z2S+zjxfMAyR0/2Y01Z+qplJbCDkgU2qM=",
-   "pom": "sha256-vgJ9eWzwhkJxYj5avK9uM5bZhBfrUdb0fFbpxO18OUY="
+  "org/apache/maven/resolver#maven-resolver-connector-basic/2.0.22": {
+   "jar": "sha256-EXYF5vS8JN0ODpzzAsnZsj7j1u4otK9ugrWubgkDhQ4=",
+   "pom": "sha256-utMQDgSPbmQcUTxBZea405FryxUfycKHC2BqoMwjdEw="
   },
-  "org/apache/maven/resolver#maven-resolver-impl/2.0.18": {
-   "jar": "sha256-XEWjWTodTU1aYc2kg+Qy2U7GKiy2QkjCi2wYTwFaL2s=",
-   "pom": "sha256-SnvIGvT69hU6gThza76GaZ9vLQR7lfiY9nTy/G1qzRQ="
+  "org/apache/maven/resolver#maven-resolver-impl/2.0.22": {
+   "jar": "sha256-P+qIfJxAn73uo5IZ+6xyS2g7rRlifaIK31Qt1/U/+/8=",
+   "pom": "sha256-jTrjK/4UG0pBKFGu/qKXDJc4DzLQXYs0s/E9+gKQt1I="
   },
-  "org/apache/maven/resolver#maven-resolver-named-locks/2.0.18": {
-   "jar": "sha256-Afl4VT3DU8SbqtM5aEOa2EESzpGhlqpCfySVUBfPYj4=",
-   "pom": "sha256-B1IfF4S1UTr32GtLaT7cMAktSgYB5v8zbexV3TGGSKg="
+  "org/apache/maven/resolver#maven-resolver-named-locks/2.0.22": {
+   "jar": "sha256-h7E2kTx2IBTQuxjqgy5vg1GImGjIpFvGLiLUvKt3r2E=",
+   "pom": "sha256-GLjq4JsYLxs3xWFOvVdyhaxLdUKtqSMJOSyVH2uAytY="
   },
-  "org/apache/maven/resolver#maven-resolver-spi/2.0.18": {
-   "jar": "sha256-xaK01FBLaHFqt4FC3M+Ht4rOGmc5Z/zTczRV8wSBaZY=",
-   "pom": "sha256-aRNhIf5bstiLKvQv7U+9TxRea7y+YU0Hr5z+lTYNBss="
+  "org/apache/maven/resolver#maven-resolver-spi/2.0.22": {
+   "jar": "sha256-F6H3PvV19x6rhaFqebfE8T1fSKxnxHP52PqelOGOmu0=",
+   "pom": "sha256-RYiy4kEutDgn5qoKCS9ju8ub+Hiq1Q9jXfxH+wiiBq4="
   },
-  "org/apache/maven/resolver#maven-resolver-supplier-mvn3/2.0.18": {
-   "jar": "sha256-sGb/Key927Iv5f3GFeLetPLwEqBnhsBjgXwyK9RueP4=",
-   "pom": "sha256-elWluShQUtfY5fj8PByVosUwoJuehR7sddspbpLyw5Q="
+  "org/apache/maven/resolver#maven-resolver-supplier-mvn3/2.0.22": {
+   "jar": "sha256-8p9WHEqM0GWBHP+JpJlnUXW1oFuwW/bulq0UPOtF8Zk=",
+   "pom": "sha256-VOD+sIGz0mhN/1NuBFFbvk/ganRGY2ygl4zJ7q9yDSg="
   },
-  "org/apache/maven/resolver#maven-resolver-transport-apache/2.0.18": {
-   "jar": "sha256-PdsNvcn02e2OgC82xefSzTXBElsgW6kS7G5WiOhcVYo=",
-   "pom": "sha256-XNG8pCz/+wx41zOghMsCB+mycW8Dadg1cBvZmMMDrFk="
+  "org/apache/maven/resolver#maven-resolver-transport-apache/2.0.22": {
+   "jar": "sha256-3lQacsDn/b5mxdz0WMG8s4iwp5Vbkj1Ridm6KtFKkGA=",
+   "pom": "sha256-3fD7ZIiNb56lCbH1IdJaZre33rOpj1wlKtcKWXqXbZQ="
   },
-  "org/apache/maven/resolver#maven-resolver-transport-file/2.0.18": {
-   "jar": "sha256-3lRuezRV4IENZF0T8lnRfi/yRpyt0XJNxbyw59Gi3RA=",
-   "pom": "sha256-c2RZYNJ2NQeG3mt7xl2WdgC26nWHZsAA8vbr49cBDAg="
+  "org/apache/maven/resolver#maven-resolver-transport-file/2.0.22": {
+   "jar": "sha256-iFYy1/4g4RuiWUvKzbpHVcP4Npi2Ki4YCmYoI14vCCU=",
+   "pom": "sha256-H0KpA6yre+PCPiUYYUaAPTyLahB7M8f2dkihnVuepnU="
   },
-  "org/apache/maven/resolver#maven-resolver-util/2.0.18": {
-   "jar": "sha256-L8cnDdKlNV03aKahQlz6wcPrkPmvr3um+nCXSP4Lc/Q=",
-   "pom": "sha256-EXXJHApNtUe89fiWgGZ/BJL/xj4W8jKTRL4mFWmj6h4="
+  "org/apache/maven/resolver#maven-resolver-util/2.0.22": {
+   "jar": "sha256-8zMgUnAteQjQb7RgWgxDJ+vTAG0ARwVUchhxDfL5goo=",
+   "pom": "sha256-WpmDUuLHrMy/0UE5ry23ctQLJ2SIHtusut+UzQ1PtFc="
   },
-  "org/apache/maven/resolver#maven-resolver/2.0.18": {
-   "pom": "sha256-JevJq3zVZWT4acF4gl8aFvk56libyQbSvL8gL5OAo1I="
+  "org/apache/maven/resolver#maven-resolver/2.0.22": {
+   "pom": "sha256-d5W73hjRSj0JcdgkJ6b061WoMw5Tfp3LKi5mowFaa8Y="
   },
   "org/apache/tika#tika-core/2.9.4": {
    "jar": "sha256-zFqrEp3XAZDpJ0Cul2BcC1Vj341rZrGvl7jFn1iKL9Q=",
@@ -1377,21 +1435,21 @@
    "module": "sha256-iKuIhKXnQS6Y8JHBRu7BRNeej4yVjzgLwtTNDwrUaGk=",
    "pom": "sha256-8O7pMr+yRrDfvrwIkmE2TGA9ut6tGPxV/WNCwXxW80w="
   },
-  "org/bouncycastle#bcpg-jdk18on/1.84": {
-   "jar": "sha256-wOYwOg11iQQPQAlQ7O6HoUuBMS6E7RXlOQ67DEVm3as=",
-   "pom": "sha256-JCtTnGIwc2CGYUD9b3KOt7ARqFStRf9DZ9yDUtOhnjA="
+  "org/bouncycastle#bcpg-jdk18on/1.85": {
+   "jar": "sha256-OUJjZ9wkffqumxJTRXo5KYtrmmwoo5uQi8qCnjFTI90=",
+   "pom": "sha256-S1A2x8+aDVLdcuSW82GxYM1bi6APD4QjjqUvQnL2eGU="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.84": {
-   "jar": "sha256-yH8W7Z5exhvJQVHp82RqxE5QzUSBIc6ENn+kt+x+wbs=",
-   "pom": "sha256-wSge1er48+QFVX56UgXLbzzfdT+E3psagVx16965mSo="
+  "org/bouncycastle#bcpkix-jdk18on/1.85": {
+   "jar": "sha256-yfgrLU6ZxLvfzPaE5SzAbqBqC1Z7/Q0I+cWj9BcFWZY=",
+   "pom": "sha256-mwUrDLhct9i7CVavzHTzHIFPHGfgNJjhynT4/oYR2Vc="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.84": {
-   "jar": "sha256-ZNbFphIfzZJxUt0YLL7Tmv4P2mQalw2bzAycsYWLJzE=",
-   "pom": "sha256-znq7SpG6XSpz/fF6PfR2LjYFoDksx5g+8vGuFs04TMM="
+  "org/bouncycastle#bcprov-jdk18on/1.85": {
+   "jar": "sha256-IK8mv2Bgu4AFzCOJkWgSweDpmNxI0s7XExuJRhtUz/c=",
+   "pom": "sha256-pI6XjWskwYPEgy9cSdccH4QVa5nG+ppBCq+zc6JUvnw="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.84": {
-   "jar": "sha256-s3ThaWNCH7nPsBzCDXrY/S+LgYjj7vDsColl4kX3YZo=",
-   "pom": "sha256-Cwy4GmXuFzfVEoY1Cp5WSJM2uPmQgZj+vQSUJD7qKXg="
+  "org/bouncycastle#bcutil-jdk18on/1.85": {
+   "jar": "sha256-WQ9V7V1oUpI5iYpKXE9zC2439F0c+j++UfhIWr4yxC0=",
+   "pom": "sha256-nxx5oSp8A9eIYOBXUNzEToVeICBcevfP+/KaaUSNheo="
   },
   "org/checkerframework#checker-qual/3.12.0": {
    "jar": "sha256-/xB4WsKjV+xd6cKTy5gqLLtgXAMJ6kzBy5ubxtvn88s=",
@@ -1469,8 +1527,8 @@
   "org/eclipse/ee4j#project/2.0.4": {
    "pom": "sha256-XO/uYuq5SfLTEapN1boARkYmDF3j39fIsx4mIg01dPk="
   },
-  "org/eclipse/jetty#jetty-bom/12.1.9": {
-   "pom": "sha256-jDNl1cK3yBMcJGaAcUuUSVm1kg/rMyg0V05ZoU03hL0="
+  "org/eclipse/jetty#jetty-bom/12.1.12": {
+   "pom": "sha256-IiSyUXxabbm9WRQdKPSUF5uJuxZ7Cu/aPA2f7Xza5MM="
   },
   "org/eclipse/jetty#jetty-bom/9.4.57.v20241219": {
    "pom": "sha256-+tJov0t7m/0ZBcUQhu4gN8TjhTcfjErSWLN+uqn5Wss="
@@ -1478,16 +1536,16 @@
   "org/eclipse/jgit#org.eclipse.jgit-parent/5.13.5.202508271544-r": {
    "pom": "sha256-GNUj6cdVC2R4EbdYjacO2krRr/DioIx3cDa9eTDNzM8="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.7.0.202606012155-r": {
-   "pom": "sha256-S4qHPLaFhEH/MSUDTbVU0leSL7cIIEeVtyAZDW+05iE="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.7.1.202607240634-r": {
+   "pom": "sha256-O/RKKe9ukBmDx7MfGQkaaEumdP6n1a3V3zF9DvoJxoc="
   },
   "org/eclipse/jgit#org.eclipse.jgit/5.13.5.202508271544-r": {
    "jar": "sha256-Yc42OxD4HpfKKVQ2ig9t25nWIIoM8LrmImAb+AL03Wc=",
    "pom": "sha256-gU1+WzfzmLIEBFo8yibyHLkG+aTSJd81mIZvB/9mGFM="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.7.0.202606012155-r": {
-   "jar": "sha256-onxHjV94vD2VRh8VOmDv3xYjknUCxopFetmplaNcWnw=",
-   "pom": "sha256-owH00aR2nxrSVstU54V6Uq8n59A+UMo8UPTLZDw98SY="
+  "org/eclipse/jgit#org.eclipse.jgit/7.7.1.202607240634-r": {
+   "jar": "sha256-WRq8yElVpq0zY+yQS9p5zxRCdwbvtOBv/re8NgFQOYA=",
+   "pom": "sha256-4c9HhuyN3iB/5lh/QQ8lwsaHe+Oh3TCZ02dC3qgQUWs="
   },
   "org/eclipse/platform#org.eclipse.osgi/3.24.200": {
    "jar": "sha256-v+g/zR+gNOuamGs8tuXisY27rLZ+q9qtLaMoBOzYxlo=",
@@ -1529,24 +1587,28 @@
    "module": "sha256-mhBVNzjTWME+a69Zeb8sGlSQ7uScLcas8xcPzKCSDd4=",
    "pom": "sha256-SgSmgTO/MkYfR7ilPI7p30zi9JoNrZeUvOhxe+5brDE="
   },
-  "org/jacoco#org.jacoco.agent/0.8.13": {
-   "jar": "sha256-nbPJ1ddPqHCyYbZKMIJBLhvW4i6fqY9HN7G/+K+cxk0=",
-   "pom": "sha256-auuUf988z1Qlydq41oPWu+MPCSjEWnAuYlWMblXmRLc="
+  "org/hdrhistogram#HdrHistogram/2.2.2": {
+   "jar": "sha256-ItHUMWxOwTpotVnpjIJW1pBxWTcx2pYTZkD4ZPoU+tg=",
+   "pom": "sha256-JiM0ZTf3BvIgWbkRcgnLBoGwJBFFs1x10sXj7EGCZ2Y="
   },
-  "org/jacoco#org.jacoco.ant/0.8.13": {
-   "jar": "sha256-ZDS4VS/z0OSi+70Tpu+xJODJykU4F8YsA96DkNh//RE=",
-   "pom": "sha256-I4tCPVxuZQ9LQPF1T42iYQDHpzYz5d1RKIxzgHRj744="
+  "org/jacoco#org.jacoco.agent/0.8.15": {
+   "jar": "sha256-gWB62qWwOmh6BASd7msH6WZXCMPm97BiaJLKllm+WHw=",
+   "pom": "sha256-R+sksVd+Rzy7pjQ5m8Vv57NmsYQBv5EdDYdx9W8iiWY="
   },
-  "org/jacoco#org.jacoco.build/0.8.13": {
-   "pom": "sha256-mUw64c/KZ2WWj+Pt5PN5mGrrLn61GiAUyqSgnXGo9KM="
+  "org/jacoco#org.jacoco.ant/0.8.15": {
+   "jar": "sha256-VPtq+XyVNS197rSRE9etY/GQ6qjMmujgaP2y8qbeAJ4=",
+   "pom": "sha256-ltFoij6HI1Od426us/B4nsBZFFhdaerg9FPCkktVmgo="
   },
-  "org/jacoco#org.jacoco.core/0.8.13": {
-   "jar": "sha256-UUwj32z9AV19g8EKeS41q2int+gvPWo6RIF2LBMuM6k=",
-   "pom": "sha256-73/2F3zZcB1QXv6C9N1P6l5fcssEesK088qitBbaD08="
+  "org/jacoco#org.jacoco.build/0.8.15": {
+   "pom": "sha256-OiyJ+AwqucrxtAOmLaS8vZCe5S6lN0c5EmelzclowSM="
   },
-  "org/jacoco#org.jacoco.report/0.8.13": {
-   "jar": "sha256-gTMoCgqkQ1i+nRNrUjcDQvRVzLlEquB0OCIKd2YleKI=",
-   "pom": "sha256-EBBlOpAAx+qoVqJx+E0HH/Rt6nojdbhKitmiOz5lPOg="
+  "org/jacoco#org.jacoco.core/0.8.15": {
+   "jar": "sha256-reHg/bTNgNhTe1fG7bcKE2DEf9xRjCDGUxRRdHm8TQ0=",
+   "pom": "sha256-eyg7Nbsr2juCe02onOlo0lfR2Y3YWU18jLWy9tjNmxU="
+  },
+  "org/jacoco#org.jacoco.report/0.8.15": {
+   "jar": "sha256-ZqeeNu3Heh6/ZonnapduEqtPGvUVy9CVVYQPundXFPQ=",
+   "pom": "sha256-oeqQHKBFR/HcJOdd3hBLOnFx/50MK49DsxU74JrDwIo="
   },
   "org/jdom#jdom2/2.0.6.1": {
    "jar": "sha256-CyD0XjoP2PDRLNxTFrBndukCsTZdsAEYh2+RdcYPMCw=",
@@ -1556,84 +1618,85 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
-   "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
-   "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
+  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.4.21": {
+   "jar": "sha256-I96HZATQXwjsQL0fYoRZpvQhTyPoIDP773C5m3HSR78=",
+   "pom": "sha256-pc9ZG3isfe+Dueh+A6+/9HITa+NH8Wrj5j5Lnr2ozgQ="
   },
-  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.0.21": {
-   "jar": "sha256-VNSBSyF3IXiP2GU5gSMImi/P91FQ17NdjnMKI34my9E=",
-   "pom": "sha256-rIU9chaJ+vEV8RiBCjU2/CcvE1to0CdFOqpW6eY79wc="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.21": {
+   "jar": "sha256-xc1qSb0HK1Ka4QgJERwWp6oPkhR+ldKINUAX/WV5lGE=",
+   "pom": "sha256-S5CeQtVSQlICeNU5fsoe3ViSH+EolC7v+VptonnC6yc="
   },
-  "org/jetbrains/kotlin#kotlin-build-common/2.0.21": {
-   "jar": "sha256-cLmHScMJc9O3YhCL37mROSB4swhzCKzTwa0zqg9GIV0=",
-   "pom": "sha256-qNP7huk2cgYkCh2+6LMBCteRP+oY+9Rtv2EB+Yvj4V0="
+  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.21": {
+   "jar": "sha256-nnG6ibbSbkagh9T4tkvC8Kd0KC6nefwIsmUn0KgNT+g=",
+   "pom": "sha256-nZtGJ9W3u4YxRXBhJ18hUk2HS4ZVUK3exPOwKdgmWBc="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.0.21": {
-   "jar": "sha256-j8orSvbEzyRWXZp/ZMMXhIlRjQSeEGmB22cY7yLK4Y4=",
-   "pom": "sha256-zL2XaTA2Y0gWKVGY5JRFNPr7c9d4+M1NQ588h7CQ9JQ="
+  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.21": {
+   "jar": "sha256-0YSfm5gDP1MzkFQJB0ypDmoOFyWM0OuL76R9eV5pWEE=",
+   "pom": "sha256-V/PEMN/sLldbsbZAVUEqzhLU7V2aAuuXqF3Uf1NwHvE="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.0.21": {
-   "jar": "sha256-um6iTa7URxf1AwcqkcWbDafpyvAAK9DsG+dzKUwSfcs=",
-   "pom": "sha256-epPI22tqqFtPyvD0jKcBa5qEzSOWoGUreumt52eaTkE="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.21": {
+   "jar": "sha256-MVKz4fuqTUjzaBc0osDvxDg1mkjIo8XKwA2HRnDeE3c=",
+   "pom": "sha256-bvXLkOLY6nX6+exmjTBra+dijxHr1Bh4qCyuPhfb7fs="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.0.21": {
-   "jar": "sha256-n6jN0d4NzP/hVMmX1CPsa19TzW2Rd+OnepsN4D+xvIE=",
-   "pom": "sha256-vUZWpG7EGCUuW8Xhwg6yAp+yqODjzJTu3frH6HyM1bY="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.21": {
+   "jar": "sha256-7xlBnHZeeshARGX6Amyo/E27ioIt4Px5qlPI3OKfHQI=",
+   "pom": "sha256-4WINKxgxnPdJXcZ2l6sDuiOn1tnaaFKFiEp6iqCK6JE="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.0.21": {
-   "jar": "sha256-COYFvoEGD/YS0K65QFihm8SsmWJcNcRhxsCzAlYOkQQ=",
-   "pom": "sha256-+Wdq1JVBFLgc39CR6bW0J7xkkc+pRIRmjWU9TRkCPm0="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.21": {
+   "jar": "sha256-dc1ZVkBWl1WeaSXrxYCESaLhIALU8BcnUoGtPUwMeYU=",
+   "pom": "sha256-YZ0XyIUyGUnqoWevCELK2Peqg6SpyhBR5d4E0RpsD0A="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.0.21": {
-   "jar": "sha256-Nx6gjk8DaILMjgZP/PZEWZDfREKVuh7GiSjnzCtbwBU=",
-   "pom": "sha256-8oY4JGtQVSC/6TXxXz7POeS6VSb6RcjzKsfeejEjdAA="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.21": {
+   "jar": "sha256-CVkDxMRxO/kaVi0ibXugRkz1Qk52NC1Ife7ElEUasps=",
+   "pom": "sha256-wvGAZfoY9eku/xTzQCnk9wBSARBwZVEgeWrbznFnrWU="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.0.21": {
-   "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
-   "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.21": {
+   "jar": "sha256-ez7yRnTlvP/K38TkMgLqMUGUk57LzdkKR3Cy8bBODQc=",
+   "pom": "sha256-lSNqOn6ZU1ReL/fG3A6n/+snVgAA8gq+idxTeQ/sPH4="
   },
-  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.4.0": {
-   "jar": "sha256-mq3FHFiOdsjPPYPUCQ5GpLaH8u2qH99lqp/kQiMpSSc=",
-   "pom": "sha256-chmTkfj8cneq1l3owN3xiekzupPXw21DBBuEVqPITCk="
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.4.10": {
+   "jar": "sha256-IzqqhMomjibW06mc4wQB5twRGnrhDgoLR5TOY1HXrcQ=",
+   "pom": "sha256-aUkVuGhi29YGDGkjlpBZTx9S3yVDuxEKARZmJCpBBgs="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
    "pom": "sha256-V5BVJCdKAK4CiqzMJyg/a8WSWpNKBGwcxdBsjuTW1ak="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/2.0.21": {
-   "jar": "sha256-OtL8rQwJ3cCSLeurRETWEhRLe0Zbdai7dYfiDd+v15k=",
-   "pom": "sha256-Aqt66rA8aPQBAwJuXpwnc2DLw2CBilsuNrmjqdjosEk="
+  "org/jetbrains/kotlin#kotlin-reflect/2.4.21": {
+   "jar": "sha256-fJ6L2jyvqFtlaSBlrNIleLKEMpK05LqoNhvckXV0bog=",
+   "pom": "sha256-7VNdMhWAzK0PhFQ4ESYpcTDxqoLFMyLhH0n5Ohj3W2Q="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/2.0.21": {
-   "jar": "sha256-x88d6VXfIqFihyImvQZ3yaDItmMKLi1z0R0UfNDFO3M=",
-   "pom": "sha256-cWKsEOFFTpJ2c7FcrQMp2jgvt1jmVPWfy0AHRZ2eyEE="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/2.4.21": {
+   "jar": "sha256-/08/m9YM4UVsnP8NkC3TOlS3EVbq2TyHQ7pNm8N7ges=",
+   "pom": "sha256-YWJQX0xqVL+eItz8lb4Q3bdN8A0EhyTBDlwlmgXqwTQ="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.0.21": {
-   "jar": "sha256-nBEfjQit5FVWYnLVYZIa3CsstrekzO442YKcXjocpqM=",
-   "pom": "sha256-lbLpKa+hBxvZUv0Tey5+gdBP4bu4G3V+vtBrIW5aRSQ="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.21": {
+   "jar": "sha256-pljPWQKhUloGwmSl5CtDfpemZ53e74ymQSRvJwz2oBM=",
+   "pom": "sha256-Ql0Wg6kD0IWhcYEikYJCrWrQJGx5KDeGaXOV5NOoyAE="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.0.21": {
-   "jar": "sha256-+H3rKxTQaPmcuhghfYCvhUgcApxzGthwRFjprdnKIPg=",
-   "pom": "sha256-hP6ezqjlV+/6iFbJAhMlrWPCHZ0TEh6q6xGZ9qZYZXU="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.21": {
+   "jar": "sha256-Z4F+7uE9ofgn96ublh4wDCpsYSwpDf67Etsur88IE7M=",
+   "pom": "sha256-W/FXbxUZ707gezVHC/ebkh07AhK1K84uIzPojsVL4lc="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.0.21": {
-   "jar": "sha256-JBPCMP3YzUfrvronPk35TPO0TLPsldLLNUcsk3aMnxw=",
-   "pom": "sha256-1Ch6fUD4+Birv3zJhH5/OSeC0Ufb7WqEQORzvE9r8ug="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.21": {
+   "jar": "sha256-qaL0qrLQHr7DqLqRxMwHpFiSBYZzeOmIVPKj0Ozw8xo=",
+   "pom": "sha256-zw/TNOI/QdGljRx4S2Hoq7PI/0HzSMYxln+YyNawOdQ="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.0.21": {
-   "jar": "sha256-btD6W+slRmiDmJtWQfNoCUeSYLcBRTVQL9OHzmx7qDM=",
-   "pom": "sha256-0ysb8kupKaL6MqbjRDIPp7nnvgbON/z3bvOm3ITiNrE="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.21": {
+   "jar": "sha256-V5ToS7g7hVVAwRBZl6WWN0XXwV0SZUuwcwS7EVVkp8s=",
+   "pom": "sha256-WPEcp+0hLrJr+EQW7jmncUYY8Epd0RnAnTcIy7w893E="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.0.21": {
-   "jar": "sha256-iEJ/D3pMR4RfoiIdKfbg4NfL5zw+34vKMLTYs6M2p3w=",
-   "pom": "sha256-opCFi++0KZc09RtT7ZqUFaKU55um/CE8BMQnzch5nA0="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.21": {
+   "jar": "sha256-8AvAU4ZdfChk4mCHzlC2Dui90w+aJSiQ0ho04105jxc=",
+   "pom": "sha256-+d5oz0nzViUv5K+RhfHdOipc9sojbaA0Uqg1E+Ij2/w="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.0.21": {
    "module": "sha256-b134r2M2AKa5z7D8x2SvPVEZ83Zndne5G2rugWsdMKs=",
    "pom": "sha256-X0As+413MZW5ZwUBJMnom1+EsXJGThiUkpeJv1xMLyk="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.0": {
-   "pom": "sha256-36lkSmrluJjuR1ux9X6DC6H3cK7mycFfgRKqOBGAGEo="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.21": {
+   "module": "sha256-rq5PJGiOHdfr7mSKsrEr5oXL4z6ccrwUOXMKeU1uLVs=",
+   "pom": "sha256-YCAuh/OAVQGHZZTDStpja30zekYlFu3BOEKKbOEpbBU="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.21": {
    "pom": "sha256-m7EH1dXjkwvFl38AekPNILfSTZGxweUo6m7g8kjxTTY="
@@ -1654,209 +1717,218 @@
    "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
    "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
-   "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.21": {
+   "jar": "sha256-vYJQIQWEy2WYR9zpzaZg+OmQbl3vf7686pPcbctqiKM=",
+   "module": "sha256-A7DfZ8DNdKlIpFxbA8S7z7MaubmHn7OArffBh7ZZS38=",
+   "pom": "sha256-uSsj7JxESyV4uYUkR1Ze/HLCSz6ne0w79OZE9oXu7wc="
+  },
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.21": {
+   "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
+   "pom": "sha256-smsctkgAAVGdRlBYbNxgVOotLUhv8zJDHFQ+uPdvQc4="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
+   "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.6.4": {
-   "jar": "sha256-wkyLsnuzIMSpOHFQGn5eDGFgdjiQexl672dVE9TIIL4=",
-   "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
-   "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
+   "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
+   "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
+   "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
-  "org/jreleaser#jreleaser-artifactory-java-sdk/1.25.0": {
-   "jar": "sha256-GZc0hIFT+htn/gP1j7R4/4OPCPUB2a4xZZUg34a1jck=",
-   "pom": "sha256-gSqlspTW6iRmsLX5dYd8VLdGFtZNw5Nf0reyi9mlYjk="
+  "org/jreleaser#jreleaser-artifactory-java-sdk/1.26.0": {
+   "jar": "sha256-zne0VOUPDJG2C3Io5gsXxxB+HvGIsKf9WuasYPMNe5o=",
+   "pom": "sha256-BsTLDtNZ/x2aW/MNIwhnIIxG+fh9i4kqUl50E81GllE="
   },
-  "org/jreleaser#jreleaser-azure-java-sdk/1.25.0": {
-   "jar": "sha256-Bzcsaw5xaks5cvqVHfeMEA1YGM9sZNQXrY0xIKOMeJg=",
-   "pom": "sha256-SaH8PUtPQ/RF/8MzMmLgXYorwvNYY4k20qDpB4iJ0JI="
+  "org/jreleaser#jreleaser-azure-java-sdk/1.26.0": {
+   "jar": "sha256-esnwjV1DntJKmaeXHVjBFTxYEWuo8vaZKEoHRSCPYXQ=",
+   "pom": "sha256-gnISBC0+rapQRK0bPRdYkxVfgWaAWxLh9Tuv/vhGxBs="
   },
-  "org/jreleaser#jreleaser-bluesky-java-sdk/1.25.0": {
-   "jar": "sha256-gY6ldoYuG0u5IsZJofZnM8mRx4noN8qXKCy0dD2jzWg=",
-   "pom": "sha256-lr0DOQThHt9d9pNCd3yCA+gfveNNQQ9zLbg2IPTGaAk="
+  "org/jreleaser#jreleaser-bluesky-java-sdk/1.26.0": {
+   "jar": "sha256-VrSpcAJ4sYSKois+Z4Gnq+8Tx//2j/z39M58H7u406s=",
+   "pom": "sha256-DRGJ+4XIyP7vt3WO5vay2p2c8Ay/gMCMeTnXdTYh99k="
   },
-  "org/jreleaser#jreleaser-codeberg-java-sdk/1.25.0": {
-   "jar": "sha256-xMY0L0ahk4d1QVog8v5GTm8c1GXwNRNW8eJ8kuNJ//s=",
-   "pom": "sha256-3nfNqyfqO+Ed4s+quND4kqAlPMRq8lj5o80sEzkRUWc="
+  "org/jreleaser#jreleaser-codeberg-java-sdk/1.26.0": {
+   "jar": "sha256-6m+gE3cnXgDL8AeN1iJvBlJcthVi/uZ25AcjsxH2d3w=",
+   "pom": "sha256-BxtPCzj0/xYk6OC6MXMiVGFpq8N5wTqP35fBSqgabLM="
   },
-  "org/jreleaser#jreleaser-command-java-sdk/1.25.0": {
-   "jar": "sha256-rKq7pUpjI9B+IZL1HuxQKBjJr94qWI9swez90dMlMBQ=",
-   "pom": "sha256-7U6bN3DiWYPWdkMHE3rOLe6fbVKhMZuvSialGi20/S8="
+  "org/jreleaser#jreleaser-command-java-sdk/1.26.0": {
+   "jar": "sha256-bQ7PjM2ODvPCLR9/RKq004hJifR0rZzf34J9rDHBLlc=",
+   "pom": "sha256-ZqAbgKDszdDmlGUy2TQNtwXog99AExtUAx3ZTIqIZZw="
   },
-  "org/jreleaser#jreleaser-config-json/1.25.0": {
-   "jar": "sha256-JsPQmGYeWJkYhDX/UlXGBHvAZ27+psDdEC7Xom+QbPA=",
-   "pom": "sha256-gSKdshaOA4tqtRtjIkBlekjY1vqKFcIrlqO8cFoJiSw="
+  "org/jreleaser#jreleaser-config-json/1.26.0": {
+   "jar": "sha256-huGkykuzf3MBM0KHKCkwn5fD7X76gXckgagmyZUM0Zs=",
+   "pom": "sha256-qQq4uu2zF/QxEoB1vRyWez7JopfvnHwymZGn5J0L6pw="
   },
-  "org/jreleaser#jreleaser-config-toml/1.25.0": {
-   "jar": "sha256-hBZMjCft8g0T9pKrJCHpADBMXiyB7WUqpRWbViN/NwM=",
-   "pom": "sha256-TJacwKXUG61M1HukVZjkxE6N9dmlQvVy0igT7Xz1vPE="
+  "org/jreleaser#jreleaser-config-toml/1.26.0": {
+   "jar": "sha256-MBjn/ldWb3IdDfRfGH7fJ02abXxa++JQMEHOStpNSrs=",
+   "pom": "sha256-AnP2DBJlWg/Ccy1pNImr9TzA1reHRMoSdNeW4M/1EAU="
   },
-  "org/jreleaser#jreleaser-config-yaml/1.25.0": {
-   "jar": "sha256-d6aF64lwEPn3THuOjNdfAafZROveOCMXM//uxwdZzHw=",
-   "pom": "sha256-w04ZOlZSIG+dQPCMuXcVIKnYBgmu/P+gB9E7yDJ72Sc="
+  "org/jreleaser#jreleaser-config-yaml/1.26.0": {
+   "jar": "sha256-hGSEfIzknxsDgJtsyGCM3mz1gl3BMJas1lp27bVYS7Y=",
+   "pom": "sha256-5+XkNg613MzJIbZJ+yW6ggN2Q3AiaW/TTIXj6EICNnE="
   },
-  "org/jreleaser#jreleaser-discord-java-sdk/1.25.0": {
-   "jar": "sha256-RKGtrUHPdUxdAeOjhKH5wR50m+3WSSNOfOUF9SVQDh0=",
-   "pom": "sha256-itss0zpLgl4FazVB5/AOPP327PKJmz/uX1OT005XRdY="
+  "org/jreleaser#jreleaser-discord-java-sdk/1.26.0": {
+   "jar": "sha256-i9guMV3wSqrwLiUa+mY4pXt1tr1ipYTaw4hJEvjKy2o=",
+   "pom": "sha256-QQwKXNwYn/M85VGTfatSDG30x20exsj1B8PSAtmF5sI="
   },
-  "org/jreleaser#jreleaser-discourse-java-sdk/1.25.0": {
-   "jar": "sha256-HFZpTn0R69iZsoikkdjm4WXplXG6mNWh80p0wvqh848=",
-   "pom": "sha256-83SBVpxDVf+D0q4I2GuTT5qGDidw1JW/IzwdLaA9RRU="
+  "org/jreleaser#jreleaser-discourse-java-sdk/1.26.0": {
+   "jar": "sha256-KRC6poICa5jEspGl05kFlnSwCu6x6kWianHYW8n6x+o=",
+   "pom": "sha256-LvPU6xnn5C9FgbMpT4Q/g68UKxxxcAHjayMD3WJP9Tc="
   },
-  "org/jreleaser#jreleaser-engine/1.25.0": {
-   "jar": "sha256-VqM+XXD4rWsSotCv2FUL7KU1b0/tlpLEfKJJRjPcyOU=",
-   "pom": "sha256-kn9g4QDIXQ08Jq/dSv5hSEsT2px+nOKi2ViOQt0u28M="
+  "org/jreleaser#jreleaser-engine/1.26.0": {
+   "jar": "sha256-dCMLzjBf2ASXAXmsvWD0sHrHMcsDdhp3nCkYK71w3Pc=",
+   "pom": "sha256-vAI+Ywu1XpbRsOg2lnCkGPCP3t8MMsF45lP53FLujCA="
   },
-  "org/jreleaser#jreleaser-forgejo-java-sdk/1.25.0": {
-   "jar": "sha256-bt3ozeo9bhFhpByItvYbeZSnYEfViS4rX4Yj80l9hcs=",
-   "pom": "sha256-9uuvpS29sb1L2UDzltVkK64+5XbEjqAGWVj5vBEx6A0="
+  "org/jreleaser#jreleaser-forgejo-java-sdk/1.26.0": {
+   "jar": "sha256-TRNLS+czODC3gYNBKULFxMhYzwH+8Zi4/B1tlIx7kXU=",
+   "pom": "sha256-pVz6Mo7Q4QTvXnXctOv3tSnzuDQJ+LusWZpFRvmem/A="
   },
-  "org/jreleaser#jreleaser-ftp-java-sdk/1.25.0": {
-   "jar": "sha256-qLFh6bE9J4iGd0N5Sjdqsd6vXEIZW0z8w4ampSV6a7Q=",
-   "pom": "sha256-4w9AFHY9tnUljts0kn1CUDYW7d3wW6fAy47SNoBxgVk="
+  "org/jreleaser#jreleaser-ftp-java-sdk/1.26.0": {
+   "jar": "sha256-oz/W7kzFCc3UjQYuE2hOSs8OqlkXr76KkPmIhF4vruQ=",
+   "pom": "sha256-341AzFj151gko1r41M4TOJHf0T5KJQx1s70YqNeXeg4="
   },
-  "org/jreleaser#jreleaser-genericgit-java-sdk/1.25.0": {
-   "jar": "sha256-03TUdXq9jhq5nHY5+Yq4vL8ECXihdp0SA/6cUd/7MUM=",
-   "pom": "sha256-+RKTgB4a++BZMMHTbQXb0q42la7oIDZVoWYk5J4AvUI="
+  "org/jreleaser#jreleaser-genericgit-java-sdk/1.26.0": {
+   "jar": "sha256-Hzpa4b3eXSfoN6D7VJC/hHnOcERuYellu42MROIDdHw=",
+   "pom": "sha256-X/xdw/OpdFidmzkr+hqpRiLFcyCocgsPEkxU8LPCQAY="
   },
-  "org/jreleaser#jreleaser-git-java-sdk/1.25.0": {
-   "jar": "sha256-ryQIAuAqax+uKiCuOIT2w47bTTnmjFQYGAxhuSvUk38=",
-   "pom": "sha256-Dq2W+IXIeierAwMspvDgjpwdkcFNh9xTuKI+qBvPlOA="
+  "org/jreleaser#jreleaser-git-java-sdk/1.26.0": {
+   "jar": "sha256-ff5AXrxmMPeVxd/ODZubA0n5fGYJbmepOEfnlI/z8RI=",
+   "pom": "sha256-KT9GnGVG9SjGSlfS0qKT87Vf4wa0wajhzJRwlRvsT/8="
   },
-  "org/jreleaser#jreleaser-gitea-java-sdk/1.25.0": {
-   "jar": "sha256-QFDsgK4VO6q6QT/7VuGCEBuJDua8lGWWBhYGCx9wz+8=",
-   "pom": "sha256-rr/CIDu3EqY2C/U7chWMV0S9HIEblD1xgOZMDGFqR4c="
+  "org/jreleaser#jreleaser-gitea-java-sdk/1.26.0": {
+   "jar": "sha256-D7/k2095X0PRYwT4TqqPRUFScXRgzD0fb3lcLVvdtr4=",
+   "pom": "sha256-WK8GK4UQIs24FllHpF5COMFssphhFw1Rj8oGxJ+s9Cc="
   },
-  "org/jreleaser#jreleaser-github-java-sdk/1.25.0": {
-   "jar": "sha256-aVcGMboJiWDw2hPqNiX+awIU0rxj9pZTtXEPTRBjhHI=",
-   "pom": "sha256-mq5yEcZCW7mQwOfV+aOMoBZzfmS3B+Pho4WKX46KGH8="
+  "org/jreleaser#jreleaser-github-java-sdk/1.26.0": {
+   "jar": "sha256-h80QCIThEWMpcVnrJL+Su2mqKznfOKloYKqWzX0N7YU=",
+   "pom": "sha256-Y4P3g1xWTnNQTasjk1VEIez1HfUvSbHwGiWJNSOp03M="
   },
-  "org/jreleaser#jreleaser-gitlab-java-sdk/1.25.0": {
-   "jar": "sha256-cCpfb50VrR5Ay1zYOM08iLoc0snvY8noraqB62ylBb4=",
-   "pom": "sha256-YxdPYtddPmw/b6VUOzN8pmB6fUWv6ReHGtamWmDcPmg="
+  "org/jreleaser#jreleaser-gitlab-java-sdk/1.26.0": {
+   "jar": "sha256-lMR7qPygWAh+Yyn8XXp7MOCvfFzlbaPBhnEAXg82CaM=",
+   "pom": "sha256-FLDPvaS7WV7FsehXnZbWMofSFUEC3aY9X5Era+k4C48="
   },
-  "org/jreleaser#jreleaser-gitter-java-sdk/1.25.0": {
-   "jar": "sha256-Fc1IVXhyntGPOvk1ucKg8X74DW0wc3rjpEeG0D/vyc8=",
-   "pom": "sha256-5y3NxkGOg26dNngYQK7Ba4HzIkCHZkzycCE8z2bdXEA="
+  "org/jreleaser#jreleaser-gitter-java-sdk/1.26.0": {
+   "jar": "sha256-feMj7PcwHJGuoaN2xvgks/2uruZmZpDJdNu84ezGrvs=",
+   "pom": "sha256-N1oqCNtStKwcfmFqXKac+zOj0OSOr0oe2spdAAUpxJ8="
   },
-  "org/jreleaser#jreleaser-google-chat-java-sdk/1.25.0": {
-   "jar": "sha256-UMQdr68so8RpEZZr0ndiIG9ViNZ5FY8HqRmpm3vI7Ds=",
-   "pom": "sha256-mmpTt+UJdPIbXiDut57sxeKdmpat5M9crUjqqMy7Hp4="
+  "org/jreleaser#jreleaser-google-chat-java-sdk/1.26.0": {
+   "jar": "sha256-UU4EZrPYf0OfkLC6welUG/0ZzCDBwlB1sijOxSpwcKY=",
+   "pom": "sha256-Baqu3rCpUlEMChAnanyNPyYU3SuWTycxGvCaMaSoph4="
   },
-  "org/jreleaser#jreleaser-http-java-sdk/1.25.0": {
-   "jar": "sha256-O+aLOyeABMcucWP3tmjL8fRR9rlYBT8c7xi3lUfIKJ8=",
-   "pom": "sha256-HR5hK69AfvyOFoyTUjyxh1sA3c745PjVipeuvLAkNdM="
+  "org/jreleaser#jreleaser-http-java-sdk/1.26.0": {
+   "jar": "sha256-D/+0256rRpjOeYJJVD+igQ65A8Vvdh3HnnWVqdOsahg=",
+   "pom": "sha256-MxtoTjwEl2sU1YzTbazY+bxcOG62MDa/GPqVPshp0eI="
   },
-  "org/jreleaser#jreleaser-java-sdk-commons/1.25.0": {
-   "jar": "sha256-s/+i5zQEZsahxynNxzovnxSTz4WHgN12FoZcR5MSQRo=",
-   "pom": "sha256-aXtGHgmg+GV6KdwCzHmQMnRcUaZQ0Dnbo2KAtLRDhCI="
+  "org/jreleaser#jreleaser-java-sdk-commons/1.26.0": {
+   "jar": "sha256-0Jrmt6s85EZEBosxc2bkoPVRtmPSXShx/qL6SRhJNxo=",
+   "pom": "sha256-zH0lo8SmY39MmetQ3JDLnCWjayhJj+m56B0yxFxrYtQ="
   },
-  "org/jreleaser#jreleaser-linkedin-java-sdk/1.25.0": {
-   "jar": "sha256-fVEj0fFJeM0CYCIkDjSC9UuokZXSiHRosOb+0YLcOvk=",
-   "pom": "sha256-RBOZYO/FXMW8OLx/D+QV9R4dirMS0oyI2LMzSKYW6Tw="
+  "org/jreleaser#jreleaser-linkedin-java-sdk/1.26.0": {
+   "jar": "sha256-F5hJ/NjChzMFaM93+Gr+Qz8uSTIs8ffurOVW+5EQrZE=",
+   "pom": "sha256-/P4n0PEZDSU9b8T4ZdtZMaNDDDY/LsIm6ua2CvMR9QI="
   },
-  "org/jreleaser#jreleaser-logger-api/1.25.0": {
-   "jar": "sha256-W9lg/XJzoM5byCKElqx+m7XIKH902jXYljFNGgNg2FU=",
-   "pom": "sha256-89n+5/bRrMYB744w83DOUw1l3uDh291D4+TO5kEYv+c="
+  "org/jreleaser#jreleaser-logger-api/1.26.0": {
+   "jar": "sha256-DLJhA1O+5CrXdV2Q5R3M05Sz5tWO30GwgFrxojsFy94=",
+   "pom": "sha256-h23k6VzFbB95zVErQ80f1iVhvBCDDgL0ExWezLABETo="
   },
-  "org/jreleaser#jreleaser-mastodon-java-sdk/1.25.0": {
-   "jar": "sha256-YbuBn9mVTJcP86q9jtoPdejzWf7/l2/aj8VVmzNTBL8=",
-   "pom": "sha256-FnIAROdMl8q+QRJLrcYATMZnekJO87aMlrTIf1k7dDY="
+  "org/jreleaser#jreleaser-mastodon-java-sdk/1.26.0": {
+   "jar": "sha256-/3yEHREYZ2w+HIOThYO0HrSzK5966Pm0tJjHeKBw4ck=",
+   "pom": "sha256-/ECHxmzJb3QYkVo+8L5DA7AEChvtigNUzuFgiALH7CE="
   },
-  "org/jreleaser#jreleaser-mattermost-java-sdk/1.25.0": {
-   "jar": "sha256-WIKJUTkonguxhR1gFdQLDsWhVpf5JJ6Ox9YNG4KuKOQ=",
-   "pom": "sha256-aqAZrgBSLZ04rMVtjRvZoeyguHHTx6ihjae1RQL9bVM="
+  "org/jreleaser#jreleaser-mattermost-java-sdk/1.26.0": {
+   "jar": "sha256-Z7a3Ch42REnjHjz81oWB8eD5syDVl/QOas0+Tz8ugtk=",
+   "pom": "sha256-VLBzmPTi9mWMG2V1Che+/R2FMuSHBuiF4VDGBFEbcWM="
   },
-  "org/jreleaser#jreleaser-mavencentral-java-sdk/1.25.0": {
-   "jar": "sha256-q9X6Z6sFnqx/llJqNRwnp8/wi+pzZn0ucTehg8fODVs=",
-   "pom": "sha256-nkfinxllwBzDwc0P72EGXzfn+5GNgdW2/v8UCIP7SOo="
+  "org/jreleaser#jreleaser-mavencentral-java-sdk/1.26.0": {
+   "jar": "sha256-Z7QCv01REJ731ghbmYu9AXRd0qwQwhcqKISoh278vCM=",
+   "pom": "sha256-ITJol8G2bR39C0F+s+fUagtEfEQLuDhtjoK5kpcvXmk="
   },
-  "org/jreleaser#jreleaser-model-api/1.25.0": {
-   "jar": "sha256-G11wepve1+L3IsIhC/0GqzdeISZtuENSOMw6/YcD94Q=",
-   "pom": "sha256-6+V9bekoXdtu9vF6iwGy/wF6LguEWRxeYfdxCGBA0sU="
+  "org/jreleaser#jreleaser-model-api/1.26.0": {
+   "jar": "sha256-0pzBvqiVR9CqzsC6H4FbJL3hWC7Qb5o+TC6I+fMmMXo=",
+   "pom": "sha256-XijY6dI2VI7cTGpXtEvVEPNkgHfUB2u7mBYE9wq50fQ="
   },
-  "org/jreleaser#jreleaser-model-impl/1.25.0": {
-   "jar": "sha256-dSxKY+CsfndJCLu8VE3aDCmgOLIp76cDE4YWI1jAfkE=",
-   "pom": "sha256-hiGH5X44CHNTUhfvUh03dIyiyNWf2pisK+1DH7tBqoY="
+  "org/jreleaser#jreleaser-model-impl/1.26.0": {
+   "jar": "sha256-jdyZAOmGsuFhHUuY3/yXnfqyV241R6V6fPBTZtpb2aw=",
+   "pom": "sha256-I2b9T4lsdheRa+cROtBhDu+cExdIkdsWHEXQJoM+gEU="
   },
-  "org/jreleaser#jreleaser-nexus2-java-sdk/1.25.0": {
-   "jar": "sha256-OAvI4gqu2+fiHjdu3eJa7FrV8twSEwLkBeLmp0wckno=",
-   "pom": "sha256-DIHZlly1xqE7bo4p2WOfqyJ81KdRVZmIpkR9rS0G448="
+  "org/jreleaser#jreleaser-nexus2-java-sdk/1.26.0": {
+   "jar": "sha256-HO7iYz/Iul6jyAgtt1gYDUZXLcmV6AYFa0RH16RBXVQ=",
+   "pom": "sha256-3O3p8q5JVZTAb5YRoy6U89v95r+oJzoSQzXnRHbwriw="
   },
-  "org/jreleaser#jreleaser-nexus3-java-sdk/1.25.0": {
-   "jar": "sha256-+/Ja08XhvmeHnOK+H7wXx8bXS9/jM/XLmUqefZAm2PQ=",
-   "pom": "sha256-gsq9f2CK2YadRNzAbZ/VsHtsW7mdlEcxZ1bC1c1Uq0o="
+  "org/jreleaser#jreleaser-nexus3-java-sdk/1.26.0": {
+   "jar": "sha256-MpE1ajr+YgzeywkVJ/N0Cq/d4uiH0ASUCc+foiEZSbQ=",
+   "pom": "sha256-A9RgBXBts74WAl884x/yvPKUSI1M3QWv6nX8nOEvxYI="
   },
-  "org/jreleaser#jreleaser-opencollective-java-sdk/1.25.0": {
-   "jar": "sha256-+0kkEijRtzUJKPq1/gC8VY6lCn0Keb+P1BGu7dV0QYA=",
-   "pom": "sha256-hiZPpme5hw3hEMyzaC2WgZz8Z6/8F7RCrGdPhUK7ELE="
+  "org/jreleaser#jreleaser-opencollective-java-sdk/1.26.0": {
+   "jar": "sha256-ZprMfBe2G8UrA4ypNPT+RvTYwwNNQ4CoR+6I+E+sxDQ=",
+   "pom": "sha256-f2csygu7slrbSfYJZNz4AMXvamAEuKDteLKuqG+ULp0="
   },
-  "org/jreleaser#jreleaser-reddit-java-sdk/1.25.0": {
-   "jar": "sha256-7CMw7yvcU7BGLZ1AzzaGQmQYyHRLqGkwYWbEDNzkpRs=",
-   "pom": "sha256-X7+exrdcF/bJMHQKb0YNN+YML2NN3GzOg8aoPAo2qq8="
+  "org/jreleaser#jreleaser-reddit-java-sdk/1.26.0": {
+   "jar": "sha256-Algmc8tR+UWd6cv5erwaQrFYt9LPuMwEF4GwPav3QzY=",
+   "pom": "sha256-a+8vDchCn53dq0y6Y3gLPyZvMWGzXt84hoIrcQt8pdg="
   },
-  "org/jreleaser#jreleaser-resource-bundle/1.25.0": {
-   "jar": "sha256-/ODK2lOwDXrDzsBjB7QNyncObg8YqMYigktqt2NwHt4=",
-   "pom": "sha256-jlNBH5+h31nHxml8qqZ5ZQn7wzsdUa5Xn6vH5SABh6U="
+  "org/jreleaser#jreleaser-resource-bundle/1.26.0": {
+   "jar": "sha256-uiths6pPb5DlWmjSExOWAIOUc6YTd2qPvy87YA38cVc=",
+   "pom": "sha256-ZB1R0rwh0fwAnYYNcWYtgjl/hIvhOj+zejWEkacDXfg="
   },
-  "org/jreleaser#jreleaser-s3-java-sdk/1.25.0": {
-   "jar": "sha256-XzwCvardfLPCjG9wxDgdD5q+3KuknvnXEVNUheXuf7g=",
-   "pom": "sha256-Ms1T5sOGri3KyN1yXNhkSbYwEIUcBhgaKTtw4gYdJ1I="
+  "org/jreleaser#jreleaser-s3-java-sdk/1.26.0": {
+   "jar": "sha256-Lxyj7xVDvNZSxaI9GexI4y1a0Grh1GnNwq8hRTB/eqA=",
+   "pom": "sha256-qBRqSdai1lT8m08tdF4kGTRuYJx2HMsXrMMnLsBASs4="
   },
-  "org/jreleaser#jreleaser-sdkman-java-sdk/1.25.0": {
-   "jar": "sha256-A7MGAKcfd+h7BhXidip7rlJsFg5K/LJGwsZQhuH+N+M=",
-   "pom": "sha256-bJDK1OQrvyNMuO3qJXExXWpONcnluLpunpAWbV7G5GI="
+  "org/jreleaser#jreleaser-sdkman-java-sdk/1.26.0": {
+   "jar": "sha256-D6MTE60ZH1DUkrpnqp7nSgMmDv2RTNgObH4aWH5AjP4=",
+   "pom": "sha256-QjGYepP8nXtEC83At079qvdPxILqbm283WOBZ+JU6u4="
   },
-  "org/jreleaser#jreleaser-signing-java-sdk/1.25.0": {
-   "jar": "sha256-HbdVq3UiPLrGI4oBkTwyI949R7FyKxNwMWLf8EOXh90=",
-   "pom": "sha256-DnHqLriSq5XV/c2p7e9EYBTEhPM20XAZKpJUaRmFsQg="
+  "org/jreleaser#jreleaser-signing-java-sdk/1.26.0": {
+   "jar": "sha256-8ZSzoXBJ5+u41F3EdyIChAb9nhBXEpa2iLfXPqapZl4=",
+   "pom": "sha256-BjXL3Cgx4yqLABEoMoNp4+9rg+c7GAUZic8wHTESfzQ="
   },
-  "org/jreleaser#jreleaser-slack-java-sdk/1.25.0": {
-   "jar": "sha256-/1ns/RHhjCV/FJKfPJRYltD3UD4XMGW3ozHfSGDsvzM=",
-   "pom": "sha256-AHsG6DolCg/3NYY85/aSmsunCYgLf73Ekesw7B1l8SY="
+  "org/jreleaser#jreleaser-slack-java-sdk/1.26.0": {
+   "jar": "sha256-wA5ywpFbty05qtLGL7LMVyG3jTJAnSiez835W49DHqA=",
+   "pom": "sha256-pEui+SjKbT1WAatdoc0TMntYf5lXzSL76bLRxyPJFJc="
   },
-  "org/jreleaser#jreleaser-smtp-java-sdk/1.25.0": {
-   "jar": "sha256-dCCWVCZvvjzS2iv9pWQPFj18+CvHh8ZIThvsZIJ6U/A=",
-   "pom": "sha256-8/xezIV59af3vLzgJylPgsQnfILgBZHuQJ+MkOA0vsU="
+  "org/jreleaser#jreleaser-smtp-java-sdk/1.26.0": {
+   "jar": "sha256-DX9r4XHeLjmHZStv85iDjqZ2sq0E6L+JIeyRxzz7yoQ=",
+   "pom": "sha256-eqaLOWkFChvYTuUYtuPBoBWWjlINdwqNwtAHXKb70h8="
   },
-  "org/jreleaser#jreleaser-ssh-java-sdk/1.25.0": {
-   "jar": "sha256-uOh/+7EAHWzeIFaaNAOV88wVecPtISZaqO7IwIedVRE=",
-   "pom": "sha256-lcZK+1Jyou+7AnVN3Zsp7JGdesrU6lG8pbw6XSGTWD8="
+  "org/jreleaser#jreleaser-ssh-java-sdk/1.26.0": {
+   "jar": "sha256-Ok64ixxkZXpka0yc8Mf5HQmTTK7dp9EdI6gNPttfN5Q=",
+   "pom": "sha256-41HUacthL6GYAhpAlrv/Mj0q+xKqFkY5I/ovBMZcOWw="
   },
-  "org/jreleaser#jreleaser-teams-java-sdk/1.25.0": {
-   "jar": "sha256-pcMDtl/2IENdty/iKj1lsdxBruHry7iEKWi5uwouSpc=",
-   "pom": "sha256-qUHXeLEftzR+gkYzt/MnEOkIWQH8CHKKXaMvHwa5fY4="
+  "org/jreleaser#jreleaser-teams-java-sdk/1.26.0": {
+   "jar": "sha256-iJIczQ3+bvJLu70/RR2+QX3RfEdbfq/U9WHwf/py+dk=",
+   "pom": "sha256-shtV1U4iOctqIckshICrkAoli09dzMgXWZ5yUd86S0g="
   },
-  "org/jreleaser#jreleaser-telegram-java-sdk/1.25.0": {
-   "jar": "sha256-xwJSZSwVhqXltO/UUq+ccAne0vO1XcMeJY4/e0ZOVW4=",
-   "pom": "sha256-XrtTQ0WI03cbHSNJB2FBmdPsMQXBW9R9psRE9iYbhng="
+  "org/jreleaser#jreleaser-telegram-java-sdk/1.26.0": {
+   "jar": "sha256-U5/xfkaOfG51eTfrrOFdFpINxUJgTd2JIVjLMMBOBlA=",
+   "pom": "sha256-NJauMwzV8o0uDjkuW1oHjLdTRe7MAngmsRxx55Bt1Cg="
   },
-  "org/jreleaser#jreleaser-templates/1.25.0": {
-   "jar": "sha256-lGNDU89lmbOLzNQb266LGgVW0fRX0Z+7dA7iECWsCe4=",
-   "pom": "sha256-Me2gnRyvksu3VDyz0sStdQQICsArd8kyijKtmEDSXig="
+  "org/jreleaser#jreleaser-templates/1.26.0": {
+   "jar": "sha256-+HDLSWR/efuc/Z8BR2SMIcS6pLr/LXM+dqom+g8uxlk=",
+   "pom": "sha256-qIPy72hqLzlwjfc/2FKHZGQgSK+z6poxyuIxPEbGz+8="
   },
-  "org/jreleaser#jreleaser-tool-java-sdk/1.25.0": {
-   "jar": "sha256-VXJ3FgHvkqUZza+wNa6uv9HSUsMRev+y4LdvlNmPws8=",
-   "pom": "sha256-mO3bDCnQBeTdiH63NOuEbPoW91/ZJAl99yem3O9Lmrc="
+  "org/jreleaser#jreleaser-tool-java-sdk/1.26.0": {
+   "jar": "sha256-EWiYMcwHrsR6VFjwwR8Y1pv27UVT5Mie4ZY0EYDP7ic=",
+   "pom": "sha256-6N/8kJvVjcEcDOVlVwJavUJI0K+JlN5hQ18a0Ey4I00="
   },
-  "org/jreleaser#jreleaser-twitter-java-sdk/1.25.0": {
-   "jar": "sha256-s4VrXjIBd41msCXzM2te2O/f7FaMWmJ8d/do7XWE1MI=",
-   "pom": "sha256-4kqNvsHh1qoRtMpJY8fHq6NL7eJyJXD9sSO7I+5uKXQ="
+  "org/jreleaser#jreleaser-twitter-java-sdk/1.26.0": {
+   "jar": "sha256-UzOpWob/DcVrDdLCksjGu6OaMjFrSNJ0P1TwAxBb/FA=",
+   "pom": "sha256-QLFC6IoqzO78QWZ0+RB05JB7P672v/S2adcMWLFWgaU="
   },
-  "org/jreleaser#jreleaser-utils/1.25.0": {
-   "jar": "sha256-AGM83ydPOa6xorjbwMnpheXSoB65HFq0JOxVmsoKG88=",
-   "pom": "sha256-gg/D0/hIVYWe7mKpFYr0gzKC31/hn/DfK7chVOGy/SU="
+  "org/jreleaser#jreleaser-utils/1.26.0": {
+   "jar": "sha256-EfwFt9O3PIqxq0cZp7L4hs8+CgayfdQERWkHbwzdVUs=",
+   "pom": "sha256-hcGNUy+65FhV1Ot7UaZMM7syxnBr5dax0GfzTn4Azz4="
   },
-  "org/jreleaser#jreleaser-webhooks-java-sdk/1.25.0": {
-   "jar": "sha256-oLiuSEYpac2rJqUv0sqCpij6OSPIX9OC2huuoFFjB/Y=",
-   "pom": "sha256-mn/B+FqhVk+QWruARLks4dge0VCbt70K2B6vSsSjwbU="
+  "org/jreleaser#jreleaser-webhooks-java-sdk/1.26.0": {
+   "jar": "sha256-64lU9U+LMM+j0DPoS3eVws9UOk8iXbk8rdm8YdJKhq4=",
+   "pom": "sha256-TDRfhkmsf7asDSFKQHx5FPgJbB3FcT724RcqtchhuZE="
   },
-  "org/jreleaser#jreleaser-zernio-java-sdk/1.25.0": {
-   "jar": "sha256-Bb5rfphSz1bC/5Vym7v2nqC6ae8TI8ieDVeQRoWM/b0=",
-   "pom": "sha256-YrmN5q9FK3NKR7tScq/fyWgpUgXSS8St5h7yynHFZSE="
+  "org/jreleaser#jreleaser-zernio-java-sdk/1.26.0": {
+   "jar": "sha256-rgqa/7NNPmbdb/h26WGkDeXj5UsljLQawBYmJG8qrws=",
+   "pom": "sha256-bZbnZjqhqcgB3uBnW3Wt5xGby5Ss8I+8xUvkUHNzatQ="
   },
-  "org/jreleaser#jreleaser-zulip-java-sdk/1.25.0": {
-   "jar": "sha256-keDUIEjdhgGiWpXdwNEtAC4Fz/BS5HIYiTUyojsmFB4=",
-   "pom": "sha256-QYeHs5+i4Wbled6u4O32/BrFFu9dWi6WVYJ0QfWHqaU="
+  "org/jreleaser#jreleaser-zulip-java-sdk/1.26.0": {
+   "jar": "sha256-cd0LLjY39VaUhq+nDIjG34dm0f4T54Pls31bmDLk93I=",
+   "pom": "sha256-ezCa6UHIZUAh/Dkhi9O0ICSiHovqss7SWSZeHyJ0Qbo="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -1915,54 +1987,54 @@
    "module": "sha256-SCB/lc3sO/tc5sy/GNUqzlHoFfIRBp3BbgKDslWmTZo=",
    "pom": "sha256-97Zl5dVzsBr21DTT0kUKpbdBtoPz8QFy8etEo9DQrAw="
   },
-  "org/junit#junit-bom/6.1.1": {
-   "module": "sha256-QLwON45eR3J0jqqc5ZM0dNSI0lq8TpJQsEVT1hb7mug=",
-   "pom": "sha256-EKrIAzxbuWlykvg3Zdo6yRdSJL6ttrnXVfOLW0ymozU="
+  "org/junit#junit-bom/6.1.3": {
+   "module": "sha256-n11X2tz6B/ezjvz7IrBS7OGIkiod92tamORKHfencBs=",
+   "pom": "sha256-qQAAQ2EKPpDIUud5prGo63JKnzEs9ffd1XhisBDGXcg="
   },
-  "org/junit/jupiter#junit-jupiter-api/6.1.1": {
-   "jar": "sha256-sauSWHijxXwDuvXnHfuJvYmoEs0kQnba7ubgRSK1KYE=",
-   "module": "sha256-DPphWvdG/c+sbDaaZk03OmXP6qhmkfL+upwy426KNII=",
-   "pom": "sha256-FKY+fL6bxikIFGqvzehEXsAxNEuWy666c8xlwlx/0nk="
+  "org/junit/jupiter#junit-jupiter-api/6.1.3": {
+   "jar": "sha256-VV1s8g+hcQiE3QG4bMV4U5e6c+Ia2i1LeE9fGhTcr8Q=",
+   "module": "sha256-rZkJwfqIpXmyghoJGhlsRahLzQ9PxzV5kP3HPTgByKU=",
+   "pom": "sha256-qdY0faAym/EY6YeGF+ULVTfrnsPF/NCIUmUHE4MtGsE="
   },
-  "org/junit/jupiter#junit-jupiter-engine/6.1.1": {
-   "jar": "sha256-eGwN2nnAqVKzo4jmmilzKtAxochAdKF2ji2/ChkJY3E=",
-   "module": "sha256-uVKtkEFxZbDvmnzDfyeUUe1WBDidYFeprKmD0UgDoo8=",
-   "pom": "sha256-UALjrPUSvULRBwqqXF9totgI2IOzuZijTDtStSaGHn8="
+  "org/junit/jupiter#junit-jupiter-engine/6.1.3": {
+   "jar": "sha256-QUVZ54u/o72y6rAJrDqx4iNprDERfCcKC9Zm2hFcXGw=",
+   "module": "sha256-Ymop8obDbQ9vNkCWRDceEqP+K/y7iB4T+CZayd6Wu3c=",
+   "pom": "sha256-BR/GXZfBXnzWRoMTaK+K/sWQsAjIBNKTr/EUx0oeJTA="
   },
-  "org/junit/jupiter#junit-jupiter-params/6.1.1": {
-   "jar": "sha256-sxebeLnsNoV523F6DZU179ByDHepOuXeC2Hbch8tFsg=",
-   "module": "sha256-C9S60cI+rTUcIo/M9pSjLYfWt67zr/UWdAVXR/iRkls=",
-   "pom": "sha256-I3AKurvUwbLttlPluui2z/JMZyao5IcCH7ygJiVROi4="
+  "org/junit/jupiter#junit-jupiter-params/6.1.3": {
+   "jar": "sha256-BcUc7bosBql3Bwc5HgBs7oJYdpN96lgLlKJlzhRdSTk=",
+   "module": "sha256-nsd5X0rrklePtNQ7anPDJP/yFsqXHzkQM1BziCx4oWc=",
+   "pom": "sha256-EPfoW1zlMBTJRrFMdQsJCXvtGJLsryzqBdEqq26Gd9I="
   },
-  "org/junit/platform#junit-platform-commons/6.1.1": {
-   "jar": "sha256-hMoX3xSCOS4MkfqkP+xUp/gxLmAf1sloI/6ZhR6dW+I=",
-   "module": "sha256-Uo88W1S2LCpzc17hSpb/UaoPyK6dmUIwbmStt3GYcWk=",
-   "pom": "sha256-g7zwl/CfKUxR48MyN0DLNOiaZoZMmI0f84qQMN551f8="
+  "org/junit/platform#junit-platform-commons/6.1.3": {
+   "jar": "sha256-pHdK6SPBCVRANK6ufHYs8Bf7zdE0JAO6kOCSGYS2CMM=",
+   "module": "sha256-pvEhhhY0G1mfaqApo3aMb5VqsdMhbtclDkvl15rfzn0=",
+   "pom": "sha256-paOhrslhE7HpU1RcPYxRF/8CIMVvcpPG//fTWxzTfBQ="
   },
-  "org/junit/platform#junit-platform-engine/6.1.1": {
-   "jar": "sha256-OuIsp7mQqiX/VmsiSzHsWkCH2XKMm/h5xE7G4koB23w=",
-   "module": "sha256-SIfxINOWyC+fCyyYEv79CYlHO+/z/KAFGmNEqTPCcb4=",
-   "pom": "sha256-LyXqmoXbNa40NYWuL9oYyyRsuXhc1gnhwIhFkvIUQX8="
+  "org/junit/platform#junit-platform-engine/6.1.3": {
+   "jar": "sha256-Ia1606Nb7aFjh5eTF74YM6cqcdgS+aZu5LmnuvtWM0w=",
+   "module": "sha256-cPUCCttMkVdQJUmagEsmbo/C0Ceqbnj+v6NyvjqIzvU=",
+   "pom": "sha256-UZTa0l2HiYVkaknfcb2YXo0t1Ma2dlcXCTrIoxvbMuQ="
   },
-  "org/junit/platform#junit-platform-launcher/6.1.1": {
-   "jar": "sha256-peErdDz5YN975cWpNCiw2eLfdsqSgnYvXdxHwNcXAFA=",
-   "module": "sha256-Ohmtc0k1d/8+TRCM4smptRmGSN9CvUlus2hzvGokvUo=",
-   "pom": "sha256-XxJXK57YgA6JbVM7vCoSdmJBBgzs8YF1X5EJoPIHQIU="
+  "org/junit/platform#junit-platform-launcher/6.1.3": {
+   "jar": "sha256-HexksfwLfEehEwKqW0032BYMBBs5bicGdwnOd1YBp7Y=",
+   "module": "sha256-YtIZijp3nFQxa76DnlFiOzpr0RHmctWG3Zo7uyIlaeY=",
+   "pom": "sha256-La87Q2C6ngc0QhDM8ptr6XA9Crxm3kEh9l2QEZ/plso="
   },
-  "org/mock-server#mockserver-client-java/7.2.0": {
-   "jar": "sha256-dQNmOu2p+0UyeHBAyGslpPHXgaKTLzFSz+KtC1jZKtw=",
-   "pom": "sha256-cQZdmKPPfw1VpGwDg44Wiz44UMqAakR55oexGkmny6M="
+  "org/mock-server#mockserver-client-java/7.6.0": {
+   "jar": "sha256-vyzNvImAG7nAvsNA9XwkY7ZJTdoilFIGDhhOV/Ywb7I=",
+   "pom": "sha256-9f6TLq511Vys2klM8M/bmZopBcIKz+/1K2vxiVhk6Pg="
   },
-  "org/mock-server#mockserver-core/7.2.0": {
-   "jar": "sha256-bRusj7Rl5AJkrQW3I5WaEibQw+axBkahSz7v5N8H+uc=",
-   "pom": "sha256-zSo38o2ITKQsViTP68eSaaQ4S3ONmXM0ycfslOc+tuw="
+  "org/mock-server#mockserver-core/7.6.0": {
+   "jar": "sha256-Z/7QN9xnCqw1GBNCLTndnO0pNg2zbZMWFsBy8AICiAk=",
+   "pom": "sha256-8QReYgOC2FljC68KAIlacl+3giEkFrVw9HNDQRpcNU4="
   },
-  "org/mock-server#mockserver-netty/7.2.0": {
-   "jar": "sha256-t7AGSLtE9bVwh4nlAefwwlcLXuAYFE6mzruhQLqWdsE=",
-   "pom": "sha256-tgO6ZHvwa4c2qv3NUEuEcD1U0wd/t9T5rSFio2f3P2w="
+  "org/mock-server#mockserver-netty/7.6.0": {
+   "jar": "sha256-PNjVTIj8PCl/zM6dRXPPn7H9hYkIXC4Cji5OD0vzK/8=",
+   "pom": "sha256-NTzhsngT0v8h64akDX6KA9cSWPo/xz3qWxTxKrVxljQ="
   },
-  "org/mock-server#mockserver/7.2.0": {
-   "pom": "sha256-Kzrgk3T3G4srbWCCxlnAciwgia0k4l3PNVWq0dcZimI="
+  "org/mock-server#mockserver/7.6.0": {
+   "pom": "sha256-gibMQD4Qx/WBSIQ7AfyEP7cf/Bktqbd9vCNwBzFRG6E="
   },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
@@ -1994,20 +2066,23 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm-bom/9.8": {
-   "pom": "sha256-DaHcsibmzf2ttNrFkZFruRe1c3RnTZG9LxMAMTe0FSA="
+  "org/ow2/asm#asm-bom/9.10.1": {
+   "pom": "sha256-cJRy1pz3hdS2ee7g5uBXXUsQRHbd81Jl7xEX5zwSnNQ="
   },
-  "org/ow2/asm#asm-commons/9.8": {
-   "jar": "sha256-MwGhwctMWfzFKSZI2sHXxa7UwPBn376IhzuM3+d0BPQ=",
-   "pom": "sha256-95PnjwH3A3F9CUcuVs3yEv4piXDIguIRbo5Un7bRQMI="
+  "org/ow2/asm#asm-bom/9.9.1": {
+   "pom": "sha256-6XiDGaZk6tWHmD4Lwx7j2oY3Ohn0LcIhDtqMmbTUcAE="
   },
-  "org/ow2/asm#asm-tree/9.8": {
-   "jar": "sha256-FLeIDLfIXu0QHicQQy/D/7gydVMqaolNxMQJXUmtWfE=",
-   "pom": "sha256-cUnn+qDhkSlvh5ru2SCciULTmPBpjSzKGpxijy4qj3c="
+  "org/ow2/asm#asm-commons/9.10.1": {
+   "jar": "sha256-bQq++3y/ly6hbts37BSDU3JQUGOkX5dqt+qIntlJeJU=",
+   "pom": "sha256-zrLEPzonPbiK+GUtie1jEvPpGhoeD/xveCMWknjPeVw="
   },
-  "org/ow2/asm#asm/9.8": {
-   "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
-   "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
+  "org/ow2/asm#asm-tree/9.10.1": {
+   "jar": "sha256-PfsNW2oQbNQLWyUOOZNfvy+Sf0R3VGpTaaOsYJzwUGs=",
+   "pom": "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE="
+  },
+  "org/ow2/asm#asm/9.10.1": {
+   "jar": "sha256-7YJdEKsTmcjAy2aeaIzwyMgmKbTIOZtYNSto6SyhD8s=",
+   "pom": "sha256-4bHDgyyjrAqeVjxAX0x2ARi1VWpJINruFAWIhhl+CU0="
   },
   "org/ow2/asm#asm/9.9.1": {
    "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
@@ -2036,15 +2111,22 @@
    "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
    "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
   },
+  "org/slf4j#slf4j-api/2.0.19": {
+   "jar": "sha256-6R/21yBgnnoZT/51jD7VyE55hheuB7Cg9qT+IpdBtLs=",
+   "pom": "sha256-sEpIQ+qimWaAfMlQip8lE/pWPQ0HlMsO3WqNLI9GINA="
+  },
   "org/slf4j#slf4j-bom/2.0.16": {
    "pom": "sha256-BWYEjsglzfKHWGIK9k2eFK44qc2HSN1vr6bfSkGUwnk="
   },
   "org/slf4j#slf4j-bom/2.0.18": {
    "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
-  "org/slf4j#slf4j-jdk14/2.0.18": {
-   "jar": "sha256-q2/+aMqooOOu1mAiBhtsurx2dGeE7/PDq0rwsN19uwI=",
-   "pom": "sha256-dG6NWPMhHlf27/Vyf8o0ErtVZ42nPQOiXSoZ8lJVApc="
+  "org/slf4j#slf4j-bom/2.0.19": {
+   "pom": "sha256-4UqasYD2AkfzR942m3pEzNWR0MR/TZa8ZEBWxPg7UaA="
+  },
+  "org/slf4j#slf4j-jdk14/2.0.19": {
+   "jar": "sha256-Nr/DWF0ZRWgh4nvlbJjTdrNVufxuMF63oQWps4m4FE0=",
+   "pom": "sha256-GV/IlfB2z1snklbu9Ldh2whxAiwIjZOWIm15VFE3hq0="
   },
   "org/slf4j#slf4j-parent/1.7.32": {
    "pom": "sha256-WrNJ0PTHvAjtDvH02ThssZQKL01vFSFQ4W277MC4PHA="
@@ -2055,6 +2137,9 @@
   "org/slf4j#slf4j-parent/2.0.18": {
    "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
+  "org/slf4j#slf4j-parent/2.0.19": {
+   "pom": "sha256-RSgx75b76+ZNhV3VyY7GCG10eKnlaEIsg0PG2gCydQ0="
+  },
   "org/snakeyaml#snakeyaml-engine/3.0.1": {
    "jar": "sha256-C2OMiAYRIhXgLljpXL2emmnUvVQJkfR1U9BTkZmUzJQ=",
    "pom": "sha256-A1Wc/HGvjvSvgzhdJdk78438ekMWm4Pe/HCs394Uttk="
@@ -2095,16 +2180,23 @@
    "jar": "sha256-hpgdL1CrFe6+GpD4Q6GV8o8L0e5SJV12pz7AtLfsec0=",
    "pom": "sha256-+jUpmw0MRzE9cDZKddILmsOoh0Q8Yyx+z1C6ffiHG+U="
   },
-  "org/xmlunit#xmlunit-core/2.12.0": {
-   "jar": "sha256-sml+UuOoJOCHSzaYsMT2dsc2MBvCjoKFtnq1OFYE1P4=",
-   "pom": "sha256-wGBihxLa4boR0f33W3XdCuE7vJZQ8zFC1qVzmTWHOy8="
+  "org/xerial/snappy#snappy-java/1.1.10.8": {
+   "jar": "sha256-UEhdBgN/6j1uQMloOG/uymM4zJhy4lVJWT/z6zUs78w=",
+   "pom": "sha256-cT0yT3H0/W7Mo+F5CpYfWX1dTTlwJCX+ap+SkiaZ/6M="
+  },
+  "org/xmlunit#xmlunit-core/2.13.0": {
+   "jar": "sha256-DI9zvjvdTrwiAg+GyJ4IvRUjA21nZcHo7qyvIuMRIZs=",
+   "pom": "sha256-te01DZF8qLjLwAAaMsOj/5rCRph52oCdVdiy/0Kkmhw="
+  },
+  "org/xmlunit#xmlunit-parent/2.13.0": {
+   "pom": "sha256-jFwg0BmVsmKENqGGOahipr473fP8l8LQ53c5lIeMxBQ="
   },
-  "org/xmlunit#xmlunit-parent/2.12.0": {
-   "pom": "sha256-WCtCHp/i/LSkO36xJgt5xG2L+tGORxYp8ntnLhmLrBI="
+  "org/xmlunit#xmlunit-placeholders/2.13.0": {
+   "jar": "sha256-jYf+09CUdFzb47sZShdZwJaBygpWrmxjNHxb+OwCwfk=",
+   "pom": "sha256-d5gO+CyJAB6T/s6Uz8Gn6bXTyCpFYo9/iBDoCv4ng/k="
   },
-  "org/xmlunit#xmlunit-placeholders/2.12.0": {
-   "jar": "sha256-6gZirIEJ6KCllZ704X8Y6nJLp3+Csrvu+v83hvAfSLw=",
-   "pom": "sha256-kq2X6mPq6Dzsl0oJqOoyQFVGhsiIae+KLRRFWSL/Xug="
+  "org/yaml#snakeyaml/2.2": {
+   "pom": "sha256-6YLq3HiMac8uTeUKn2MrGCwx26UGEoMNNI/EtLqN19Y="
   },
   "org/yaml#snakeyaml/2.5": {
    "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
@@ -2114,234 +2206,239 @@
    "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
    "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
   },
-  "software/amazon/awssdk#annotations/2.46.17": {
-   "jar": "sha256-mPn2tBeBYg1LYlz4S8GAhg1YJKKUAS5wdP939J4Sk5I=",
-   "pom": "sha256-ewY0/59YcqbQXZPck5ILu6Bj7A/oo9FGI/WW1DM1p+4="
+  "software/amazon/awssdk#annotations/2.54.6": {
+   "jar": "sha256-dg+GHCR008fCL4bNUWTlf/Dp5LySTtYIZbz/jGPA3/A=",
+   "pom": "sha256-O2/TDoQQ7iG7r5SWJcEBIFwMpjymk55UrgB1tjAVxac="
   },
-  "software/amazon/awssdk#apache5-client/2.46.17": {
-   "jar": "sha256-Xbz5bYfHW/pOS7QkOqLzrAQbdpbd/Tr17xWTdXaMWHw=",
-   "pom": "sha256-oNPDW4nV3mG0Rjw2tYLXNy4hH/ziAPkvsvjNQ7pCvzU="
+  "software/amazon/awssdk#apache5-client/2.54.6": {
+   "jar": "sha256-9dBOAH0rTJ/3w5pxmFaSqVKD7qMn3HtgJOBdlmewLhY=",
+   "pom": "sha256-hJw79hS64nKyFnMPyPMVEL7zLvSCxp8cAR3/9/4Tn5Q="
   },
-  "software/amazon/awssdk#arns/2.46.17": {
-   "jar": "sha256-9921ZB93uACUN91ieDNL+B2ZLbgxvXpNs7c9ZvOmEMU=",
-   "pom": "sha256-9L/9Oxw9JyL7tvPR4s9fxdtEKl7qYQbZnYvbS8Y65gE="
+  "software/amazon/awssdk#arns/2.54.6": {
+   "jar": "sha256-j1DOMBn7vacvm1qUmSfnv/dHYVeygnmJtJllZ7epBg0=",
+   "pom": "sha256-GKm0rRROm3+W8NZFmLrni3bdpJSvWkEnevrnJKWZdJ0="
   },
-  "software/amazon/awssdk#auth/2.46.17": {
-   "jar": "sha256-6kafB4p/uUXwX8Dhiy8fnp9tf6l/gio6QTxTxuCNyJw=",
-   "pom": "sha256-lssBq45DVKNB5FuUu0j2hkkpIbdmwM2OG8gX+8Rrd/w="
+  "software/amazon/awssdk#auth/2.54.6": {
+   "jar": "sha256-MCLi9Bz0T7r6pSZyiFCwE1V0mxHpvTzZPoi/wfq0jrE=",
+   "pom": "sha256-RWB/c6HpJyx6Lg5cunkAceAw4mfOyHudKmAHeO6L4cY="
   },
-  "software/amazon/awssdk#aws-core/2.46.17": {
-   "jar": "sha256-MoEDGrI1BGJt27dqIZLyjaIgkUcunuTN361y9/NTVGc=",
-   "pom": "sha256-y/jpV2lPMaxIGmU0lW5rzw4zYH4yKU2NNlBOv+L+4Wk="
+  "software/amazon/awssdk#aws-core/2.54.6": {
+   "jar": "sha256-4yRqfLHqvft5dQtp7ISIFACvq0s6+cbcuG+ZmEl1p54=",
+   "pom": "sha256-6U3oro4WT1Hc59OsA0aKDYykobhJMP9yjXZQaTV+E4o="
   },
-  "software/amazon/awssdk#aws-query-protocol/2.46.17": {
-   "jar": "sha256-RYb5v+7jS6COo35cbvZwZLA3095AHx+BIbAZB2klHIk=",
-   "pom": "sha256-sorzETAfmgRZm29KGLe5bOLaMXrUfis5tuVP3I329XY="
+  "software/amazon/awssdk#aws-query-protocol/2.54.6": {
+   "jar": "sha256-JG+Yzg+hXU4Jb7WZ9NoSXJYIJgzpGRUk/XRhbsIPf0k=",
+   "pom": "sha256-YxM4ikO2msKQAixjmhyYB3eKVv9nC6MMnrisuKy4ZcM="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.46.17": {
-   "pom": "sha256-iFemWizNsOc/EdFgPu+23zZd+fu5ll40ReXupGTSh3E="
+  "software/amazon/awssdk#aws-sdk-java-pom/2.54.6": {
+   "pom": "sha256-nY64sSgaiWgyCGl/2gDpHGa/S3iD8FpEppATU39lyUE="
   },
-  "software/amazon/awssdk#aws-xml-protocol/2.46.17": {
-   "jar": "sha256-jL/aBpik30vpgCY32itaaLjTJWRa1XuDyy5x7BKZtjw=",
-   "pom": "sha256-hG/78ag4goJa+/C/+ORHvl5Zf9vGT/YPJOfD1NE+6lc="
+  "software/amazon/awssdk#aws-xml-protocol/2.54.6": {
+   "jar": "sha256-9EnElbSqPulgJ5ghYCb0LBVeQ8xoZ9/fRZ7bG4jJI9c=",
+   "pom": "sha256-3Osbx1nmU6u2+t4oKpb4i9RxKsRZi3tObaPVqHpXAcg="
   },
-  "software/amazon/awssdk#bom-internal/2.46.17": {
-   "pom": "sha256-a/9tN/D6n4IHFfUOjkERp4OJNrxMmEtqqEd3BtkDTtY="
+  "software/amazon/awssdk#bom-internal/2.54.6": {
+   "pom": "sha256-eqhuMCgvhMCXwt2f+U6ar9LQG+3rbpcu2yH1aSOZtyg="
   },
-  "software/amazon/awssdk#checksums-spi/2.46.17": {
-   "jar": "sha256-fJ4zi+sNVJXEnHDE8y4JdCMIJAWiRAGjk6aMCQV91Zw=",
-   "pom": "sha256-i6D/R+V6DTxv0utGgn9yr8DERUo5FYKYU4Qr1/0aElc="
+  "software/amazon/awssdk#checksums-spi/2.54.6": {
+   "jar": "sha256-PkKuMWB8dEh7k2s3/dKbeLnxVfZ5gAIFiOL291s1slE=",
+   "pom": "sha256-0gp4hSx3UJGn7KCcYjt28+nG+/oYD0p97Mo7oArRm+E="
   },
-  "software/amazon/awssdk#checksums/2.46.17": {
-   "jar": "sha256-eFoGLiGNGIRvXOS6MmiSSn8p7ZryaYc7zqhhH+MfykU=",
-   "pom": "sha256-7/0OxzwFC4HLhteW/Va9VeMenXRIZO3Klck0xz0n4y4="
+  "software/amazon/awssdk#checksums/2.54.6": {
+   "jar": "sha256-DBis/bngebXfdW8qathJLomvpngoLFF9J83wFP5QXhk=",
+   "pom": "sha256-D0Bidd144r0jJ7TWXwnXDr23CvUMhNqZ9Fh+nyw9UTQ="
   },
-  "software/amazon/awssdk#core/2.46.17": {
-   "pom": "sha256-dGkNfBE0WOlOnu/Kw+rDcAxDvhuNqMqgIYLKBPMe7Uo="
+  "software/amazon/awssdk#core/2.54.6": {
+   "pom": "sha256-/I9NRxr9BIGy5r39wxpbTMyzT42fEE3UBmTknn7jCKQ="
   },
-  "software/amazon/awssdk#crt-core/2.46.17": {
-   "jar": "sha256-8fFvFWpC9JIKApFISJ7PD3MXqAorTMoBAmSZP4rwmv0=",
-   "pom": "sha256-5bpqR6eSdLi08hiyTb0PeZL4S//vw4XxgLnQE4P+FIk="
+  "software/amazon/awssdk#crt-core/2.54.6": {
+   "jar": "sha256-m9ZGfa+cacRvJu7oUhz3yq73g/08IbdQiNsEJ7oQquo=",
+   "pom": "sha256-1iuxAUKL7FM9xlcAON7PmnlanA4VWP0KnRtnP4l2EnA="
   },
-  "software/amazon/awssdk#endpoints-spi/2.46.17": {
-   "jar": "sha256-qk6cq30p2SibwA4Yqe7yrnk5yx1MvI7mOJCjYOYRFDc=",
-   "pom": "sha256-UigutQmWxuzD+SE27/n106n4pJ59oqvXktwkzI5UReo="
+  "software/amazon/awssdk#endpoints-spi/2.54.6": {
+   "jar": "sha256-vt6aGt61fV003f2Q90gHkrj4Fr7ybR7DnFX3lXfF384=",
+   "pom": "sha256-VEdFMUyW6RPtoAw0zs0Qyv4Ibdv3tjjjvmoFpc8ZU6c="
   },
-  "software/amazon/awssdk#http-auth-aws-eventstream/2.46.17": {
-   "jar": "sha256-2JztTrjjKibKkxrEJHRyoB0Axg9DEya2ARAIQqGRQJY=",
-   "pom": "sha256-3Wy/CpxsIxA5M8MOeiMrQS0g7+uvxoUEhyBpI09oJto="
+  "software/amazon/awssdk#http-auth-aws-eventstream/2.54.6": {
+   "jar": "sha256-IuBMkRd6mEOnI5hM10IgPuRZylR/pb1B2/efGvlhvjE=",
+   "pom": "sha256-fEjN5DS2DmnQTtCS1/UnXT3zXxPxutcdMjTBOxQNGsw="
   },
-  "software/amazon/awssdk#http-auth-aws/2.46.17": {
-   "jar": "sha256-1YixTBkRKel81/bI1TwitGmuTd89bNQH74xkQuYF0oI=",
-   "pom": "sha256-G4B9/+Eg2sh5BdlGF0HI204Ed2/fMa68ykrSlHDpK6g="
+  "software/amazon/awssdk#http-auth-aws/2.54.6": {
+   "jar": "sha256-yF6pewEOTUHtZbBWPLngbNuNwulEoQT5yjoW8q/2zqk=",
+   "pom": "sha256-RmUKeYNK52HYGY7QnmqKZUNJTnrFW9+s2f1e9OvsiPw="
   },
-  "software/amazon/awssdk#http-auth-spi/2.46.17": {
-   "jar": "sha256-L+jMA65RgKhUr6T2DwwbObTlHXU+81irhRCfGE8Ln8o=",
-   "pom": "sha256-WC28Czd7eyxHrhculuYsg9E3w3vNYt/WnA7xUqzLyGM="
+  "software/amazon/awssdk#http-auth-spi/2.54.6": {
+   "jar": "sha256-ON9lBuCdXbOwdjYRspxk7UcuRkjZLAt8xGwOKvbNwnA=",
+   "pom": "sha256-bTEMkskUWWi8QOiAccVSy+Wk+rxNZ31pQX+tu/uETBo="
   },
-  "software/amazon/awssdk#http-auth/2.46.17": {
-   "jar": "sha256-XVKpv7tJHE9QUSNGHIDBrP4eC64azcSUuWZwifUtpgc=",
-   "pom": "sha256-Vjpbt7O+4o2D4n/eRGiWHGO6oc1BLVJS8G8V9MfHI4k="
+  "software/amazon/awssdk#http-auth/2.54.6": {
+   "jar": "sha256-SDGjnggHccbGQfN8rtpn83owmlMB/YT+nr0b9vPAWFI=",
+   "pom": "sha256-7UjY1/BYzgCyLVLkk66SxoHOJOlndRi4414IhRS6kGA="
   },
-  "software/amazon/awssdk#http-client-spi/2.46.17": {
-   "jar": "sha256-ugs9N7MMl3t19OlZKX6Y2uMZEqFFOdMOdLnZ7AKpUYI=",
-   "pom": "sha256-yThHcWX3AgEM1dSOnl2FDgXxJ8nt9lnHWCRmkRUJ/3k="
+  "software/amazon/awssdk#http-client-spi/2.54.6": {
+   "jar": "sha256-4xSZh0j573JgaIMakwJhG6EL3NTiS/+F1aKt0HX3+A4=",
+   "pom": "sha256-7BdbvGKjSv0rSoV1o7NQ0h6IxBOBdvoRA2VuwZ8D/14="
   },
-  "software/amazon/awssdk#http-clients/2.46.17": {
-   "pom": "sha256-sby68EjlxP44WHJ2YSt+UbfA4DhLDEoWsnDyolBM6o4="
+  "software/amazon/awssdk#http-clients/2.54.6": {
+   "pom": "sha256-+ZNSOEDS7iVdz9upmWwXTHO0w9Ix8pIaCk7Q94cwRuA="
   },
-  "software/amazon/awssdk#identity-spi/2.46.17": {
-   "jar": "sha256-b8Tr3AMInZfV1+syuvmop3ul2wEs4UzMnNNyq0lMcyY=",
-   "pom": "sha256-UmYyBLEYNOI/XET1R+GH+XdaVFM+CD352Lk1JIY6tO8="
+  "software/amazon/awssdk#identity-spi/2.54.6": {
+   "jar": "sha256-Ut7+Ul5lnUrKHUisq9nBD7TVVoNW2X8+71y7LTpuzgI=",
+   "pom": "sha256-lMlDT9sCYfTb9m/9TKTAOvKTHv3SrCEJm4XtNlTBTX0="
   },
-  "software/amazon/awssdk#json-utils/2.46.17": {
-   "jar": "sha256-cuxVCUgu/cjs5lbOFmtNTcNJ+SU+Lz/Oo/bM39XJSRM=",
-   "pom": "sha256-3TwE5DgSbcIlnqugJPnEblcBT4dEXN8ixCBhxZ6nUac="
+  "software/amazon/awssdk#json-utils/2.54.6": {
+   "jar": "sha256-HmkIWQx1JbgWXNMHW4bFag6H+DM2BIQTDzreZxkOSgI=",
+   "pom": "sha256-PEpwOgYUbfZL6Ggo/gcgRFc1xVtvCUUHBrFU4IkVwQ8="
   },
-  "software/amazon/awssdk#metrics-spi/2.46.17": {
-   "jar": "sha256-Zro35eBhgPoPIRjzseN4CsRukBoukFX/CHQ3/aBKBwI=",
-   "pom": "sha256-Ug6eMUIPqlA9J3itIdqcraJBDgvzU67VmtK3PpSK7PY="
+  "software/amazon/awssdk#metrics-spi/2.54.6": {
+   "jar": "sha256-qdx8aQNus2jLWm2FfKYW+awzgGNoqltVRDYGt0b0XGQ=",
+   "pom": "sha256-34ntBmjlpWr7vqTAyDNAFMHcTrteHClh/VuGvoZW9fQ="
   },
-  "software/amazon/awssdk#profiles/2.46.17": {
-   "jar": "sha256-xTfikO7Msh5/FeqAldTh747S9Fr6S0Z8ykMu3gLOVUE=",
-   "pom": "sha256-vtwG9aFD28jlm4cqvRmIW9C890Ua6H/4gY3z0OLpG3I="
+  "software/amazon/awssdk#profiles/2.54.6": {
+   "jar": "sha256-TlkOqzpXcMqliCprZR4AxCOS3KqvHnjYlHmS094YV5o=",
+   "pom": "sha256-QuK91zCms/U/CqBSVZezM7HIRjLxpppRIN/ZJ01U/CE="
   },
-  "software/amazon/awssdk#protocol-core/2.46.17": {
-   "jar": "sha256-tNBHEn9n8lQXIE2P09RgMCoLK8dsoSR3ovgFErxTJ8k=",
-   "pom": "sha256-8wbSrCp2Y+4CrsUJmZDRD7e/aqSwIwOmd9EhM8rPO68="
+  "software/amazon/awssdk#protocol-core/2.54.6": {
+   "jar": "sha256-m3OT1xii/dpjPQSGLRfDn/wLOp/gBIq8Tm51G0X7qBk=",
+   "pom": "sha256-QcpR/WgFg+dRBxU/amWS87B1DCOcw/6lv04+XjpTHM0="
   },
-  "software/amazon/awssdk#protocols/2.46.17": {
-   "pom": "sha256-X6QSDi9kioE53zh0d4PjyI9U8eStFx97hNwvu6Zel9w="
+  "software/amazon/awssdk#protocols/2.54.6": {
+   "pom": "sha256-GFk/AmPY+ZuJx8OmroTnIqqRPaZajuhEpaSY4xC0eio="
   },
-  "software/amazon/awssdk#regions/2.46.17": {
-   "jar": "sha256-ImJRCe2Nn3A7l6NP17tD6nhd4shgXAexKauALId1vtE=",
-   "pom": "sha256-pePxJ5SVIts6zIdm1DoAzbT1sYHpWZNwFvsGFMe2kGo="
+  "software/amazon/awssdk#regions/2.54.6": {
+   "jar": "sha256-qT1/++HaURUNQcBmgWvsQx1FWGhfhIgbhhIaibb8yDA=",
+   "pom": "sha256-B+wLMdqGAQzLgNn7QnXJ88mmf80zxA05V83qMHzO6BA="
   },
-  "software/amazon/awssdk#retries-spi/2.46.17": {
-   "jar": "sha256-UmAUoVYEUT0OKKIB3kJS3/UuLRL83BwSTnzZQauOaZg=",
-   "pom": "sha256-Wt42HvH6zyrYHkqRuV0HN9cw8OQlV67WAzBkUMI4yu8="
+  "software/amazon/awssdk#retries-spi/2.54.6": {
+   "jar": "sha256-SjaT90PR0FbbWKk0sYbPFEqTmhOR6jfVU2GkyYV/sn4=",
+   "pom": "sha256-47z2+vTE51zHzDYh4RuTlTBoHkjWyx5IN57G3du7QB4="
   },
-  "software/amazon/awssdk#retries/2.46.17": {
-   "jar": "sha256-0TmgsTcFV4Lg4nMklZLATvRuTjZeuwufYSHGNMwICvg=",
-   "pom": "sha256-VLfRo4f8GXCN0yXsd0AIyXee4ChlQSuGNUWHLQxEWM8="
+  "software/amazon/awssdk#retries/2.54.6": {
+   "jar": "sha256-ZC9en2g9TRnDMPJy81WAPdQBFQ2Hg1tvOI4Nszkjb2I=",
+   "pom": "sha256-jjox56+nBsDqWU4WtOhdI8uSB9J42bjkKmTZLnifXJk="
   },
-  "software/amazon/awssdk#s3/2.46.17": {
-   "jar": "sha256-6Y8OEcnvoyG8G8pNBdAY7DVM8/FKc1AWgZyiP+nlkyI=",
-   "pom": "sha256-77/xXev17aLEDS1Qa2bJmG0CY6pVkKFu7gojXvPFlv4="
+  "software/amazon/awssdk#s3/2.54.6": {
+   "jar": "sha256-Uhcc6xKJ5TxcaWT0TkgcA9/qmpAfybIroNXhPvkzLFw=",
+   "pom": "sha256-pTbnxsXkttM0f23MZzXc5cxefxTpgsWbY0eEDtxBIHk="
   },
-  "software/amazon/awssdk#sdk-core/2.46.17": {
-   "jar": "sha256-Ep+p4XsoR5E/fpXjpH3nUfhDSCWUc8Ng4X9hhPcQfoU=",
-   "pom": "sha256-6OFANb2Q8/6k61J/Z/Mn5vDMfaUv/5BGRvsLmp830Vc="
+  "software/amazon/awssdk#sdk-core/2.54.6": {
+   "jar": "sha256-0j2FN84jnPvBEPrZVUW1xa3a682vv5PeTvergTZrckA=",
+   "pom": "sha256-ewFISpVKE1W1x4b1ALCkVLp79yxzlsHFR0tfz9wQdB0="
   },
-  "software/amazon/awssdk#services/2.46.17": {
-   "pom": "sha256-Cn9a0x3vnjs1LLXXWjs5GTk7HYppfXex54oT8JhKW64="
+  "software/amazon/awssdk#services/2.54.6": {
+   "pom": "sha256-CNERX37Y9SSrho0jefr3j1VsoX0/QqCN5cxXQi4kXhg="
   },
-  "software/amazon/awssdk#third-party-jackson-core/2.46.17": {
-   "jar": "sha256-cCaJyE1BJNuVjmWBEqhM+s6ZM/f9IKxa2iSX0cVK57s=",
-   "pom": "sha256-hD4khtAf64v5AVVyDPh+VpbSvlqmT80q3eCk13tF9nc="
+  "software/amazon/awssdk#third-party-jackson-core/2.54.6": {
+   "jar": "sha256-+gbs+B42+MSrQ27NGN4/tgGnFSKufTRABkvloT8Q+9g=",
+   "pom": "sha256-N5nXcGa+yiRzNWDIOOMeCwmhxurHiH3LraB8PspkZh4="
   },
-  "software/amazon/awssdk#third-party/2.46.17": {
-   "pom": "sha256-JGVDTpGMoRY47P1rk6WovaI3P0EiJRcxtNTjSdcpXms="
+  "software/amazon/awssdk#third-party/2.54.6": {
+   "pom": "sha256-dDr7/KOQNU/C92Z5TF2LF+m5Q6APvwpt5NVavMPxAHs="
   },
-  "software/amazon/awssdk#utils-lite/2.46.17": {
-   "jar": "sha256-HVvMGSnHrbnYLT9m6VtBBgK9Vnx3BPjHOspOYsNatd0=",
-   "pom": "sha256-bshWrcHcc8uUsVC8AKIANOEy/D0ESDy3x3LxozqMU1g="
+  "software/amazon/awssdk#utils-lite/2.54.6": {
+   "jar": "sha256-DIJ/qefImU9ZTBRu6XZ1BfE7672XLUd9zkAmNXztpjc=",
+   "pom": "sha256-2ugwtwIsCT0BJTQ7izg/4X7H9+XucZztbNJ6sD4cfwI="
   },
-  "software/amazon/awssdk#utils/2.46.17": {
-   "jar": "sha256-T57ijua22XcfrRi6wQy4Bte+vAsKv7ZRX8e0lS+7hQc=",
-   "pom": "sha256-cXqOteCaWp6AQY08fK1WvmYs0TgVYmdFOwSVCMcW6iQ="
+  "software/amazon/awssdk#utils/2.54.6": {
+   "jar": "sha256-TB1mTLkT/Y9ixZejdwLZX63qASdvAcXXwex/6fkp+8I=",
+   "pom": "sha256-QzjJC6YU0YoJpsdHEgtgvHKL5sDYYjx45WD6PaYptgs="
   },
   "software/amazon/eventstream#eventstream/1.0.1": {
    "jar": "sha256-DDfY5pYRfwLDAhkbgRCw0Osg+kEvzjTDomnsc8Fs6CI=",
    "pom": "sha256-+UYMt5Sgp69oJ377V2lWno5mUVJQJ2w35ip+i9SyV8w="
   },
-  "software/amazon/smithy#smithy-build/1.72.1": {
-   "jar": "sha256-NUYs6Zagio7nKVAa98CQeM4zssbR4MOqltxBs48nysg=",
-   "module": "sha256-ItAN6FeGycTcBMDd/PgBE4LGeIQZGxEZ+aSy3hIr26w=",
-   "pom": "sha256-bn4c/8ZyrgI399KzMRdqIPi4e7i6K7Mfrow2eQ+YeQo="
-  },
-  "software/amazon/smithy#smithy-cli/1.72.1": {
-   "jar": "sha256-1JNqFhu0xlcIkuK0grJFVPGUOPzOKdB9aRFfJ55AvNA=",
-   "module": "sha256-bx01BAjcAoBjHsSWzmp+8+t3B6zcQnemOtt0CaenA7w=",
-   "pom": "sha256-M9/D/PqRutdiC24UaRSQlwtt4DNtytO6kkaMo4P6djs="
-  },
-  "software/amazon/smithy#smithy-diff/1.72.1": {
-   "jar": "sha256-7cMlfB0IyMBLskKqoYFcYGVVpI4/zT3K8vmzzzouxiQ=",
-   "module": "sha256-cfE3zSlcmiXR52h7pqcbvwwL5Qs0ZueGNMsk1/eXtCk=",
-   "pom": "sha256-PL2XnWpxXJotP3orHunaItE0PLalwzNJNzj+wDkFDlU="
-  },
-  "software/amazon/smithy#smithy-model/1.72.1": {
-   "jar": "sha256-OWpLaG9fYV6ilF6JCnz/i1fZtJx3NnbPVWVPaWfrkVY=",
-   "module": "sha256-7jJeTTtq8g7R9AgS8WCbBhUxahmoIgh9LPwjZp4d7FU=",
-   "pom": "sha256-VP/nQ18fVj9GJ2B2jRz0T/3+VuE1dZR1LFIA3CoUW08="
-  },
-  "software/amazon/smithy#smithy-syntax/1.72.1": {
-   "jar": "sha256-Jp8U0K0j/BKaiEgaGLC+dn/qFDwRv0Zr4q/etjFmgMQ=",
-   "module": "sha256-dpBwINhJRTKBX5MrE7nIbYJmfaFctbcJyeAVnTf+Qco=",
-   "pom": "sha256-X82YDOjvFIg7cyZBSnfPg0WpWP61u4uKokGPuP0jwxE="
-  },
-  "software/amazon/smithy#smithy-utils/1.72.1": {
-   "jar": "sha256-fKe+RwN8rw5bpgjj6Jl44l8PrAzUZ44PTLxQdm6Z6CA=",
-   "module": "sha256-VtNjFpus5LU2fj0Mx274C8+NwEU8/M7qycxfwz22Q1o=",
-   "pom": "sha256-V8jkDj2CHxHIqkmwzMD3D5ntBscPp0PD1YdgbikDy50="
-  },
-  "software/amazon/smithy/gradle#smithy-base/1.4.0": {
-   "jar": "sha256-GmLXu3t0KaNKoQayYhIAJjDETHfsCW1xrg6u92IF6sQ=",
-   "module": "sha256-dgzHrOLif2TtGqcQmUTxZPMygc0YINxA/THy/s2VOPQ=",
-   "pom": "sha256-iQZac2iU43AsVrep/ejihsmWEjtBZqXrwEyohMLNf48="
-  },
-  "software/amazon/smithy/gradle#smithy-jar/1.4.0": {
-   "jar": "sha256-TyLYibMkDM7ecKZEcJUXxkWEDj1FqaigcMIs9p1iW84=",
-   "module": "sha256-ejVxzGFZFGIMzkWmSM5Mt3axV8zP+6iOqXBhWF2vYik=",
-   "pom": "sha256-JEKbF5fa4TmNU9VquFFfRiSoKPLo9XyDYWQhUMqDHf4="
-  },
-  "software/amazon/smithy/gradle/smithy-jar#software.amazon.smithy.gradle.smithy-jar.gradle.plugin/1.4.0": {
-   "pom": "sha256-/AkHcAM/axEJ98ttGK+cHZGSDX1NB4U83Dh+iTkMQxg="
+  "software/amazon/smithy#smithy-build/1.75.0": {
+   "jar": "sha256-TYMmS+7nnnFq0ejD1e6F+YL1JFUOjYb+yibspAaw3Oo=",
+   "module": "sha256-RuAINqr5XGVduoTfhMJIYB6rR+k1U8DOS7GjLyZIZ1s=",
+   "pom": "sha256-vZNHcqKtGxe7p8rj41Yksb07++Ktj73b1c2eWcETDM0="
+  },
+  "software/amazon/smithy#smithy-cli/1.75.0": {
+   "jar": "sha256-lET9TjwQLN2d1miiQmZUbIj6U0pDKHMjCevwqXv9fOU=",
+   "module": "sha256-+nMD7JiHimJT3aID/6FvNFa2gFowxbLKRtKZMATkCN0=",
+   "pom": "sha256-QlENZnIjNjG5j81Ssn83VOtxFLuNQU7bC4wlIykLb6c="
+  },
+  "software/amazon/smithy#smithy-diff/1.75.0": {
+   "jar": "sha256-cx0QLgWMpxNVscoHSOYK1qyJwCqB73JCZO3LByXFEU0=",
+   "module": "sha256-TSUB9hkLVlYwpaQc+T/gQhDgMl54W9mGZsT3dAL6doA=",
+   "pom": "sha256-HXJ4PsY0sGRKlkmP1t0Er5y29lq7Le1rjEVVyNuS3/0="
+  },
+  "software/amazon/smithy#smithy-jmespath/1.75.0": {
+   "jar": "sha256-B9BI3rOqE/sRiDMlFMAo4C2nnf8VGIWoxi6hXyVHau4=",
+   "module": "sha256-JJbOJZ1k7V3lPuwfXxAULWLrjreWdwD4Pi9WzL1eLYc=",
+   "pom": "sha256-cNh/8zQ38Ku4vhGVT5vnZG8tVyn4Lu/2m+pwBrFj0dw="
+  },
+  "software/amazon/smithy#smithy-model/1.75.0": {
+   "jar": "sha256-oOeceLLSo/uURwHzRZJjfCXIqHhWiiOsCkJo84FGOug=",
+   "module": "sha256-+dgE0RSMGSVV+0l8aePbq4gIC4U5BDFjPByF4gEmmy8=",
+   "pom": "sha256-iXTTcbP9Q7fHsX6SRgBT4kYCAHjo5xoUjirrMg2At7E="
+  },
+  "software/amazon/smithy#smithy-syntax/1.75.0": {
+   "jar": "sha256-x2BsZiEbZKFaQfVYCWuXyRXyM82q9H9kNZ8hEsr1xyA=",
+   "module": "sha256-dtYvLe77Ln4mFvjAlvQVGMFAtbUNEsWG/78VolWHBgw=",
+   "pom": "sha256-rfCOeAtc5vPO2v19M3j4/ETQSXvc0EzgWmBvHazab0c="
+  },
+  "software/amazon/smithy#smithy-utils/1.75.0": {
+   "jar": "sha256-QIVCNmVLkSK7mQecP0vorwCd7bIPXhHqFKGd6x3mKlI=",
+   "module": "sha256-3npkTbV2l6EoEiaTMUHm5i00VwuZPyZvL1/eybeN240=",
+   "pom": "sha256-UhYsTWziUe51UqjF58QTFW2RRnA3zaHABWYrgvr4PbE="
+  },
+  "software/amazon/smithy/gradle#smithy-base/1.5.0": {
+   "jar": "sha256-EQKpcP+qFhlQ7AK87vTj3qHzdRAyyf4KVuvT2OxTaQE=",
+   "module": "sha256-XwVje9SkIWiQtCMFfYeSlc45vfkixHmUpEnG3CK+Glw=",
+   "pom": "sha256-lYJ+8WRzuc0zcC8p/8Pw8ik4+mNToTvToVa5vZqYj7I="
+  },
+  "software/amazon/smithy/gradle#smithy-jar/1.5.0": {
+   "jar": "sha256-efqb5Bo9tcbTnmzejSaXh15jPwgnTEVadRKjMVzcpyg=",
+   "module": "sha256-5g+x8VQ0rt09gdq3uYE6fIiiOev8k1kmzMJ3vP69VsI=",
+   "pom": "sha256-F+VYIBzmsAIeZcUf1O2+XLVO+o+iKLZsqwv8TEfkpNY="
+  },
+  "software/amazon/smithy/gradle/smithy-jar#software.amazon.smithy.gradle.smithy-jar.gradle.plugin/1.5.0": {
+   "pom": "sha256-rQKKOj68hN4iIMYWYNFtzQNmzIQ3TfDWwSPWlZrHoo0="
   },
   "software/amazon/smithy/smithy-build/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202240",
-    "release": "1.72.1"
+    "lastUpdated": "20261112194311",
+    "release": "1.75.0"
    }
   },
   "software/amazon/smithy/smithy-cli/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202242",
-    "release": "1.72.1"
+    "lastUpdated": "20261112194305",
+    "release": "1.75.0"
    }
   },
   "software/amazon/smithy/smithy-model/maven-metadata": {
    "xml": {
     "groupId": "software.amazon.smithy",
-    "lastUpdated": "20260716202300",
-    "release": "1.72.1"
+    "lastUpdated": "20261112194310",
+    "release": "1.75.0"
    }
   },
-  "tools/jackson#jackson-base/3.1.1": {
-   "pom": "sha256-75pEgrb7rCJ9/pEV4dTbnklneY+Wx1V834wfgAEevk0="
+  "tools/jackson#jackson-base/3.1.4": {
+   "pom": "sha256-fZGrdBvITsjqRhIwgROkBPRd1xuRQzmF3SxMeErwVHk="
   },
-  "tools/jackson#jackson-bom/3.1.1": {
-   "pom": "sha256-/RzCHWCtM7mjD+V0KN1EfeFxIIyi/AnBefgBxL666aY="
+  "tools/jackson#jackson-bom/3.1.4": {
+   "pom": "sha256-LDuEZyWVFPJJQewb1DhjxhKQRfZTrQamcAJaqEgekE4="
   },
-  "tools/jackson/core#jackson-core/3.1.1": {
-   "jar": "sha256-TNJwvuGhqjS+GNp4Jo84eTVbbqCRVL7/SWgxeFthlMk=",
-   "module": "sha256-w0ObCBaUetNN59dBUfBSXqfYpvO4gxKPO6n4JTY9aLw=",
-   "pom": "sha256-i21iN9kCtvILlbgqTs2Jlh7olMtmUYklcdAPWo4PBTY="
+  "tools/jackson/core#jackson-core/3.1.4": {
+   "jar": "sha256-O9oc1u/wqNR738rq58K9UxHWyO1JTvXz5RApu0Sqm98=",
+   "module": "sha256-t/NF4XpYsftSDAuQZyDzpMvBXRyYv6FDvArcO+C6p1k=",
+   "pom": "sha256-2GpjpOxPevlSwYut5dXMIPSHMD0GZbPtS8bABzxzRXE="
   },
-  "tools/jackson/core#jackson-databind/3.1.1": {
-   "jar": "sha256-qAMCyAywKAPjPXszAaDWGRRtMZHShea705+hfTql8ko=",
-   "module": "sha256-yjtB9c93dLh9npfY9qJTMhKSPbEmuAt/dgo7YSZ+h80=",
-   "pom": "sha256-ln/w1AlPpq8QoMoZffVuHsvEJIyCesDqapSIhbJFmhM="
+  "tools/jackson/core#jackson-databind/3.1.4": {
+   "jar": "sha256-FANL/fOStuvsG0u2wd4p1gTwqpclElmhnV8Zr4cZuyA=",
+   "module": "sha256-ZoAHTAVpGtIDrwTR75vofiBRIUuPBWTf2qyg169/qqA=",
+   "pom": "sha256-BXInoHzUStFT+ofbvYIqWJzAb19dIvuJIYkB1kuM7KQ="
   },
-  "tools/jackson/dataformat#jackson-dataformat-yaml/3.1.1": {
-   "jar": "sha256-baEpfRAgwkVpftczArBSNm/6SDRLzwVlvBDxxJ84Bxc=",
-   "module": "sha256-Iuk2DiK6TzXodRKClzvxI6Xei+5sJKa08IPp1Gr8cw4=",
-   "pom": "sha256-k/l+uxzbUuvavDMkxxGSZ5Tl9A0rOLXFJpYEFhUFKCE="
+  "tools/jackson/dataformat#jackson-dataformat-yaml/3.1.4": {
+   "jar": "sha256-9YO9FrbTmg7JAON5SFB2FrtlHK6lj7iCVg1+Y+++Vts=",
+   "module": "sha256-+I0AIb+jeuvSq73O2Yj4pzT1IXDvixNbZM5Yoi/NSWk=",
+   "pom": "sha256-sB31Wy7Gk5W/iHPfUfUqXGV3GO1EKUBLP4o/4DL7cVY="
   },
-  "tools/jackson/dataformat#jackson-dataformats-text/3.1.1": {
-   "pom": "sha256-eAaH5gCT7YolrECGsn0IIU7SWbZGPxjFGugA+m/W6cM="
+  "tools/jackson/dataformat#jackson-dataformats-text/3.1.4": {
+   "pom": "sha256-7laYJzuxKT3SRQjHEwKPUmEGxuTF9lRTVYhG8st/WjY="
   }
  }
 }
diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
index 881e436f0419..d71818d87367 100644
--- a/pkgs/by-name/sm/smithy-cli/package.nix
+++ b/pkgs/by-name/sm/smithy-cli/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gradle,
+  gradle_9,
   jre,
   makeWrapper,
   nix-update-script,
@@ -13,27 +13,33 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "smithy-cli";
-  version = "1.72.1";
+  version = "1.75.0";
 
   src = fetchFromGitHub {
     owner = "smithy-lang";
     repo = "smithy";
     tag = finalAttrs.version;
-    hash = "sha256-IBqh2ATKi5MfaCjvXz7KE2p3lGJa8Sn3YhOuwaW1/sk=";
+    hash = "sha256-o7hGzMiLqu1qKUyUV81egrS1LDv4lIjfwG1xK7mBzVg=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
   nativeBuildInputs = [
-    gradle
+    gradle_9
     makeWrapper
   ];
 
   # Required on Darwin to avoid SocketException during Gradle operations
   __darwinAllowLocalNetworking = true;
 
-  mitmCache = gradle.fetchDeps {
+  # Java's dual-stack sockets prevent Gradle from connecting to its daemon
+  # inside the Darwin sandbox.
+  env = lib.optionalAttrs stdenvNoCC.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+
+  mitmCache = gradle_9.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
   };
@@ -101,7 +107,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "CLI for the Smithy interface definition language (IDL)";
-    homepage = "https://smithy.io/";
+    homepage = "https://smithy.io";
     changelog = "https://github.com/smithy-lang/smithy/releases/tag/${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
