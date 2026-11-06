From: "Peter J. Jones" <peter@jonesbunch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: 26.10.0 -> 26.10.5
Date: Fri, 06 Nov 2026 10:06:20 +0000
Message-ID: <583958.patch.5ae584c373d0@nixpkgs.nixlore.dev>
In-Reply-To: <583958@nixpkgs.nixlore.dev>
References: <583958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583958/commits/5ae584c373d0d2b14a9ed726b577e16326d1699c
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextflow/deps.json   | 489 +++++++++++++--------------
 pkgs/by-name/ne/nextflow/package.nix |   4 +-
 2 files changed, 242 insertions(+), 251 deletions(-)

diff --git a/pkgs/by-name/ne/nextflow/deps.json b/pkgs/by-name/ne/nextflow/deps.json
index fb3e2425178b..f10873fb8954 100644
--- a/pkgs/by-name/ne/nextflow/deps.json
+++ b/pkgs/by-name/ne/nextflow/deps.json
@@ -37,13 +37,13 @@
    "jar": "sha256-K5p7H3JvuGIW29LIMh6r4CIdvVsb6BwY4ctTgRsQR1g=",
    "pom": "sha256-ZCXOwOp2ADXvp3J33oX4n6bb7RR6s92VuNLLxVNArM8="
   },
-  "io/nextflow#nextflow-plugin-gradle/1.0.0-beta.14": {
-   "jar": "sha256-sJQ738v+xxka8xYwIC/ahbyjZiMiuIY4W+bDqTxwbdE=",
-   "module": "sha256-p7Fict1iNNpbtkxCFXJwOdvIf+AGOcmZljEjVRWuI5s=",
-   "pom": "sha256-G4T1oPFNu4/pUXy2n5iNSpFnCDIjR5kCtFD+sNT0f1E="
+  "io/nextflow#nextflow-plugin-gradle/1.0.0-beta.16": {
+   "jar": "sha256-wnStWkZ+MEx9DmNnUALtMLmXIgBgxl3xlPd3xfR9mX4=",
+   "module": "sha256-C7rIWfZr6646k7WK6ViNmXKwUwUt+c/fMstipMHo3kQ=",
+   "pom": "sha256-S9Pv/Ym9KtmNBXnEaeTytqiK5yJHTXD4Hj89hBx6Rnk="
   },
-  "io/nextflow/nextflow-plugin#io.nextflow.nextflow-plugin.gradle.plugin/1.0.0-beta.14": {
-   "pom": "sha256-xAw3d/xHFSlQb3MVgmijULVxNaZvuFMiaKMjL+cLtbU="
+  "io/nextflow/nextflow-plugin#io.nextflow.nextflow-plugin.gradle.plugin/1.0.0-beta.16": {
+   "pom": "sha256-lqwCEL9dRlSTyMTu8UnLJk6Ier0VixR0m9gJJgNXIPE="
   },
   "jakarta/platform#jakarta.jakartaee-bom/9.1.0": {
    "pom": "sha256-35jgJmIZ/buCVigm15o6IHdqi6Aqp4fw8HZaU4ZUyKQ="
@@ -182,9 +182,10 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ch/artecat/grengine#grengine/3.0.2": {
-   "jar": "sha256-vwYoa7L8DR9sh0S4+Dz85Y13U2jMHoeathgL55v2fYE=",
-   "pom": "sha256-Um5mRoK4WHXHqiRhXGVf7oEhLp8g0gyj3FafXhDTBvU="
+  "ch/grengine#grengine/3.1.2": {
+   "jar": "sha256-/a1t4zIrU8ppEtb9ePcWB9UeeCv6P8YgfsZ2BTh602U=",
+   "module": "sha256-cinPejyITNfk/88n4KMmLTkk1scfHR4GwRTIWNVuPfQ=",
+   "pom": "sha256-NDQiU/chUHh9id5PSZgilU4/cCRMm75tWOMnK9zM2do="
   },
   "ch/qos/logback#logback-classic/1.5.38": {
    "jar": "sha256-r7Q5xh+ih8nhklUjsTuqsDYX5yRAajidSLYcLD5GtwA=",
@@ -213,20 +214,20 @@
   "com/azure#azure-core-http-netty/1.16.4": {
    "pom": "sha256-WYj86ccbxaFgh4duGHDyyib9wgMjbL60I8vOSyqW++0="
   },
-  "com/azure#azure-core-http-netty/1.16.7": {
-   "jar": "sha256-EabxfVue/vqrpI8FHBvurRI2ay3RwqXPAJK0LCQGrrQ=",
-   "pom": "sha256-Bo4UYE8WrzW/W8Z3Mm41F+9pcnr3Kv7Jg0dXjqvdgF0="
+  "com/azure#azure-core-http-netty/1.16.8": {
+   "jar": "sha256-aL+mKPxy4YyGAux6YbcA8kD7OXYQawUSzvy7OyA0C6Q=",
+   "pom": "sha256-BkyJQ1cQk8fOIp9aKafJgHoJRmHpnY7yTHV7wF9QsNE="
   },
   "com/azure#azure-core/1.58.0": {
    "pom": "sha256-IysAv3tYZEKT+6RaAmzhhT4PQHEXe9fgEVswZgZGsS0="
   },
-  "com/azure#azure-core/1.59.1": {
-   "jar": "sha256-2LGyHusKYOfR+Y1DVVMnjxqJhL7BNz1yKokLuqf/+6U=",
-   "pom": "sha256-7kmq6Vl1JvXE+qGDTmvB9EN00xfuZT94MnZDOv49jw8="
+  "com/azure#azure-core/1.60.0": {
+   "jar": "sha256-KzuXyROEd5aTQ/pxV4UlDSpulZGyBtNmEb/7I7cdpTw=",
+   "pom": "sha256-CvXfO0jXO+sX6Y3k/qmQ+ZD0pPMk0hCBvIZRlOzo2tU="
   },
-  "com/azure#azure-identity/1.18.6": {
-   "jar": "sha256-8V/XJfNlOSj3/2R66kulGlFW9/o0zmQ5pclR02C90WQ=",
-   "pom": "sha256-dWPev831mp2TlQMwE5nFFue8DSB4zlJB5C4i7ZVvaG4="
+  "com/azure#azure-identity/1.18.7": {
+   "jar": "sha256-cm6xym+gjSlafUWy54Ft4kmWqQfQNeU32qvnh5YH5Q4=",
+   "pom": "sha256-Tc5FJMn1xyFOcf1Kaz5mcBM3lJFQ418EXhq4qQJ1JbU="
   },
   "com/azure#azure-json/1.5.1": {
    "jar": "sha256-utIdXrMG2CuFlRtYodnlAamwmXDkUr7m1NRF/VqRxRk=",
@@ -290,9 +291,6 @@
   "com/fasterxml/jackson#jackson-base/2.18.3": {
    "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.9": {
-   "pom": "sha256-WFlgyN+6+wEIjVlhYhhgIhkHgagTgKvCBM8oBKagoSA="
-  },
   "com/fasterxml/jackson#jackson-base/2.19.2": {
    "pom": "sha256-/779Z5U5lKd12QJsscFvkrqB0cHBMX7oorma4AnSYUM="
   },
@@ -311,9 +309,6 @@
   "com/fasterxml/jackson#jackson-bom/2.18.3": {
    "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.9": {
-   "pom": "sha256-7x+R2C7Rihw1Z8MohDKi1vULa766GOvtksIfyxDyitQ="
-  },
   "com/fasterxml/jackson#jackson-bom/2.19.1": {
    "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
   },
@@ -418,10 +413,6 @@
    "module": "sha256-Jd8o9WC1kI6hAYUATV/Bkyk0hHBj5mcpJID2dbOx7eQ=",
    "pom": "sha256-FivnrZea9eDHOc1+0BiJ+Br0ggDJ+RJ5lqElrFGzSkc="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.18.9": {
-   "module": "sha256-AAemwVKvUr6QaoNaIExgM5joDE0E1sEBBoLyR+QZsBA=",
-   "pom": "sha256-II+vKoDrsSpengWgVZmd3xVvKtTmpV1nm+qZkg5O8MI="
-  },
   "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.5": {
    "module": "sha256-sHkfYRkFFK8zZmAKR0DEmpI6w8fiPchZC9w11wwV5Kw=",
    "pom": "sha256-jFvmbIvyBblO0PRTTZKlmG/oig/TrtEhJmVXMBAN/xo="
@@ -437,9 +428,6 @@
   "com/fasterxml/jackson/module#jackson-modules-java8/2.18.2": {
    "pom": "sha256-s6z7kQ0CPpOkGZr8zeH/nsX6sMVQ3E+WilBXEXrLCzY="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.18.9": {
-   "pom": "sha256-I9A17sv0z0Ivwxs0VSQ6juYY9R1tJTHvafpTHFFYEeE="
-  },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.21.5": {
    "pom": "sha256-OBg4tfHp+pnIJ1ar68DM0gvH2TdQEXzp0WxKdQ4eZsU="
   },
@@ -1481,9 +1469,9 @@
    "jar": "sha256-38QcgX+/p2BXr2/+Q3nbympeFrjoffi92iPzcXVsLQk=",
    "pom": "sha256-t2KD6r5Mkx+yr6OcEh9HCsHN6HCP0wVbDijqi652t5c="
   },
-  "com/microsoft/azure#msal4j/1.23.1": {
-   "jar": "sha256-QU1P48Zse7GnQQFPNS5fCoMpFycD5/uwAg0jKoyDhbE=",
-   "pom": "sha256-ogTc1j/EeDpCpWKTg63g1z3pdAKXl4Ji6+b/TVEY+SY="
+  "com/microsoft/azure#msal4j/1.26.0": {
+   "jar": "sha256-JTarToBNebz4ZSnjQT4n7cpUC9/iAw9QHqUqDeExKnA=",
+   "pom": "sha256-aKfBeCYooCeiqkxoTPe1mB8uold6m3dcUm7xGYfkrRM="
   },
   "com/networknt#json-schema-validator/1.5.9": {
    "jar": "sha256-4Li663j9G6AnRU7jl02KAvVER+qlENMFKCCn0hYNmuQ=",
@@ -2036,45 +2024,48 @@
   "io/netty#netty-bom/4.2.2.Final": {
    "pom": "sha256-Lu86Ht/SGuvTZ9lgvSNBhx7on3Bsksoa37lmT1QFJzs="
   },
-  "io/netty#netty-buffer/4.1.137.Final": {
-   "jar": "sha256-9HSxTHc08V4FQDlMtvOdZ3d7dYGkKRnkrInSU9Tv2Sk=",
-   "pom": "sha256-XqMCJykoMxo3dDww8Wa/u+bB8n4mjSyLPnPB4GcCq/M="
+  "io/netty#netty-buffer/4.1.138.Final": {
+   "jar": "sha256-W+8+ornoDF6NAxUcoWCb11/R4mSGO/Pi+NU4OSwPLDg=",
+   "pom": "sha256-PZwGTl+cEDgmk0R1GgkCIh0QS/2A4HcBs+IGNMnKsY0="
   },
   "io/netty#netty-codec-dns/4.1.137.Final": {
    "jar": "sha256-LZozzkG9n29gfflQOeQlGKH8oW+Dybv+cr61ffbiSJ8=",
    "pom": "sha256-QnIXQ/eAfxT71e6Om1pZ+ijvNtGN9LBVYPnozrLOqog="
   },
-  "io/netty#netty-codec-http/4.1.137.Final": {
-   "jar": "sha256-BTW7WnNkcr71yUjRXrJzxKufeWZW/Hxda5gq2SvdvUk=",
-   "pom": "sha256-iyDZ6aS1nvi1gTbmptk2KZFolg5G1moA8tYBI/YwdEc="
+  "io/netty#netty-codec-http/4.1.138.Final": {
+   "jar": "sha256-fZAA5TyON1BL5CuN17ZGp9HHOtLPgBUn/jxjAYgP4G8=",
+   "pom": "sha256-1U8nj5B8t5XbTguynuHPtEQpn0R6Gwo4inx8z94BIYI="
   },
-  "io/netty#netty-codec-http2/4.1.137.Final": {
-   "jar": "sha256-V23c+1G3jobxRcmlK2DlALGh1aJXyv7IqlQW/7oES0k=",
-   "pom": "sha256-AtP341IHfjZjvRiL9TqUShQ05BDqWC5XMe2sT5anDVg="
+  "io/netty#netty-codec-http2/4.1.138.Final": {
+   "jar": "sha256-x1ISMVNcJSkD2eQk4WL3ibW1WwsHmWKOpGaps9r0na4=",
+   "pom": "sha256-Ld03b8ivdfCXH+gPRMt36KN83HZi+NFzM9K7vYXApFo="
   },
-  "io/netty#netty-codec-socks/4.1.137.Final": {
-   "jar": "sha256-SmGQ4ImIwFi/7vK1ll5xlGQ5x3Gr9yHGj0A5tOewI+g=",
-   "pom": "sha256-zfe25Jfc6Y/mw6D+5l59uWl/vl1gleeJyqomyADn+CM="
+  "io/netty#netty-codec-socks/4.1.138.Final": {
+   "jar": "sha256-vBWtlhiKbu4tDF9/jkQ/qRb6MOdKZeIgsawKBFdN2oc=",
+   "pom": "sha256-cOisctYspl/wwspb2a15ub3yd0YiA0ZEWJEtL0jpfuc="
   },
-  "io/netty#netty-codec/4.1.137.Final": {
-   "jar": "sha256-mYe2pmCwprHw15FIXa4zGAs9HGNofABv5tP9Al6eN5g=",
-   "pom": "sha256-bTicq4aDRN/nKZ9aok+C/AosrA5D/SB90XizNMJ2Adg="
+  "io/netty#netty-codec/4.1.138.Final": {
+   "jar": "sha256-Ibm3cX2p7XA0x6nvT86koIgl6PUtd12k2Jg2Tt+ZMn8=",
+   "pom": "sha256-tg5QMjd0DqKWVFNHGvgytVPNnt6M9uEo4bSuZ8iOHfw="
   },
-  "io/netty#netty-common/4.1.137.Final": {
-   "jar": "sha256-0xkmsBrcwHr4b14nuBttbBFd8X02boNdH8P1oZJOflI=",
-   "pom": "sha256-FDsYZE+y5TO2YflxE9WOGBDcWv+FSfhn+FZD8mfpZMw="
+  "io/netty#netty-common/4.1.138.Final": {
+   "jar": "sha256-tOu4+kTNV5BzGSioP9DyWlMOQcQHwJO+9KAZbbMLaT8=",
+   "pom": "sha256-m0rEM2mm7YewyiQ+MDLCXvVSeDBMwROqg4kEjThA0k4="
   },
-  "io/netty#netty-handler-proxy/4.1.137.Final": {
-   "jar": "sha256-hD3hDEzvNMvBpTRAkPG1fbUy++vxQVWYYtpnX2tlbfQ=",
-   "pom": "sha256-CcIhMerpg7/29n8rkmrjJvqjMNGykEnceSzk3tSSVao="
+  "io/netty#netty-handler-proxy/4.1.138.Final": {
+   "jar": "sha256-/SZjXgavFbLdP3UCoZXcGfzUUSZJSKhwf7JvYOTVELk=",
+   "pom": "sha256-75ZqMRe6TLZOi5o2UzC3blZETymU3txBPKg5NgwB3xg="
   },
-  "io/netty#netty-handler/4.1.137.Final": {
-   "jar": "sha256-0OTG7kd59Z9qsvtdOI5PVxR8gicBZLN5RXZLub2pakQ=",
-   "pom": "sha256-SvaMELI73FduyDYVswBKVDPD3//s5YkYhuBr3IS8rkg="
+  "io/netty#netty-handler/4.1.138.Final": {
+   "jar": "sha256-p5+4FOAp2xfagrrqJaA0AXKvLFnxB/0gs5TB+ihoDyE=",
+   "pom": "sha256-zmh0sl6hwOd5pikseXzWMcMDi4Twmu55XwYhwIDFhPo="
   },
   "io/netty#netty-parent/4.1.137.Final": {
    "pom": "sha256-J+P3RID9xL/2Rpq56Zg/Sh5C+hWJo34TtewpDiqRPms="
   },
+  "io/netty#netty-parent/4.1.138.Final": {
+   "pom": "sha256-dO4f9S5Qw/0lqbaq0vEyyPP85On61rFQRJBdkRpE1VM="
+  },
   "io/netty#netty-resolver-dns-classes-macos/4.1.137.Final": {
    "jar": "sha256-ktClQpVEdfVj6lgiHYZIhLpnU8UMHxeYWxBF6ZC/CUw=",
    "pom": "sha256-I97kiQTS0IJry0q4wIWl+bPIGwD5mh+jS2jieso6mOk="
@@ -2089,48 +2080,48 @@
    "jar": "sha256-iY1jymLtaP9GVDxTRPlpQktBfx6NCC/iuwGBuhAUQZQ=",
    "pom": "sha256-xJAYqvV/xRGHPR85cu8v1guRsliZ5GtWg1+KND0+w+Y="
   },
-  "io/netty#netty-resolver/4.1.137.Final": {
-   "jar": "sha256-tM8q7t2fx8jEObv+V09jz+W4M5Loi7wHyg6EJLfP+VU=",
-   "pom": "sha256-xTRVRmu/yui4aUAgrf/pvPPIBSLEiKNaUY4KiXHB8qo="
+  "io/netty#netty-resolver/4.1.138.Final": {
+   "jar": "sha256-UMM4oOXJmXUT5zjw/LR9V5qeiFLTF7o2f10UHiEBh8A=",
+   "pom": "sha256-bsf0LW9z56D+KGhqKL+tuOKqXXKe0Fk/55AudP0jDKY="
   },
-  "io/netty#netty-tcnative-boringssl-static/2.0.81.Final": {
-   "jar": "sha256-0i3+ROEaq2+cw2yDtiHpuSWoMOFfzi+kBIMHnXSCB6k=",
-   "pom": "sha256-hkj7n8+Zg/InpdXSV66tZ576Eega+8ilWzaChBbIrxo="
+  "io/netty#netty-tcnative-boringssl-static/2.0.84.Final": {
+   "jar": "sha256-Ff4RGQbSixB12mNi22t2WQsjLdQA4UAc9K82/E8yGt0=",
+   "pom": "sha256-hvT47Idl2xQmN2TmRzB5Jjoduqj1mFGYE7v1XDFyzi4="
   },
-  "io/netty#netty-tcnative-classes/2.0.81.Final": {
-   "jar": "sha256-sxe/9cQf6losLu/rzCXF7khnJsk+WAIAvEyex/wz4fI=",
-   "pom": "sha256-MqCr9s2xXAAD7CQUF+RWHFTXtpLjfbNL2+z61fQIjBk="
+  "io/netty#netty-tcnative-classes/2.0.84.Final": {
+   "jar": "sha256-ekQ3q/mLDOwFOvREP+MhF30s/M/se8rU59i3VXG77E0=",
+   "pom": "sha256-fT6k91unEXGLKT9sokHdNwTEhyYtw5QV/Km7NEf+Pxc="
   },
-  "io/netty#netty-tcnative-parent/2.0.81.Final": {
-   "pom": "sha256-fPkRD8pzkxA5Ae5c22VBJq+if/S4nH3Qzar4rnnpY4Y="
+  "io/netty#netty-tcnative-parent/2.0.84.Final": {
+   "pom": "sha256-Q3EXg/zUhG6X1zkWvqXZRR9b/EkCuxmNJThFCnJreTA="
   },
-  "io/netty#netty-transport-classes-epoll/4.1.137.Final": {
-   "jar": "sha256-VQSVVLeZ3I5TvyNP/6NuAB97W2XDKZS5vVn8Y1bxxS8=",
-   "pom": "sha256-sQmHkSGgepzvpr6e+bpFxX4jMVMpf23fBijlcSBiyG0="
+  "io/netty#netty-transport-classes-epoll/4.1.138.Final": {
+   "jar": "sha256-o8rxgfOvFmWnzYtdQJ/+QlMI2km/kpdILfOUJBGncHw=",
+   "pom": "sha256-DQqa75AeXgZODGw1ylv6CtBjMlF8oTOKf2tKzG25hdA="
   },
-  "io/netty#netty-transport-classes-kqueue/4.1.137.Final": {
-   "jar": "sha256-iNCsIW+ce+aQqdAVd3hXDW9MYfiFhj2h/M7H/K7jVVc=",
-   "pom": "sha256-FsbGLBIfJKRug+A+RD8J9Fx4UZMsSTfmu+5Zegsfdaw="
+  "io/netty#netty-transport-classes-kqueue/4.1.138.Final": {
+   "jar": "sha256-fOWCxQ6kcknOtnvzbyHkA3M8bCe1idzH4tpHn0kMGwc=",
+   "pom": "sha256-CxynGKfSewyokyybxGbDYG2weQTLM4AsuOky8LPjiLs="
   },
-  "io/netty#netty-transport-native-epoll/4.1.137.Final": {
-   "pom": "sha256-JyPOzmrxwN4lAPL/A/3V+3JHbUOeOU2050ljLja9fjY="
+  "io/netty#netty-transport-native-epoll/4.1.138.Final": {
+   "pom": "sha256-lOIfRwDGh/gFBdDEFob/8emwSd8tEb+a4cvXFjpRL6Q="
   },
-  "io/netty#netty-transport-native-epoll/4.1.137.Final/linux-x86_64": {
-   "jar": "sha256-GF22BT4OlXPTb6TrZWeyYTmvqk2qe/WgaOZhVoMEVCs="
+  "io/netty#netty-transport-native-epoll/4.1.138.Final/linux-x86_64": {
+   "jar": "sha256-ZFUNGly7sukPfErukbUzRoYjgqtuV50IH7v0XpA4rPo="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.137.Final": {
-   "pom": "sha256-RM6VwxUNvHr/yTQN+XSL7cGiy9XvhbwibG7yarNZZq4="
+  "io/netty#netty-transport-native-kqueue/4.1.138.Final": {
+   "pom": "sha256-83exiSgK2GUZ0rKnooRxxpLByri7gok9U0XwTYkzTYs="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.137.Final/osx-x86_64": {
-   "jar": "sha256-KfluTzUN+UZ+XPSeg8C+J6CUpqH238G/Dgvpr4QzNyk="
+  "io/netty#netty-transport-native-kqueue/4.1.138.Final/osx-x86_64": {
+   "jar": "sha256-sjp/E4+GWoGQ2jx/OZQgR/WR2Cug05mE4LOnxXf3+y4="
   },
-  "io/netty#netty-transport-native-unix-common/4.1.137.Final": {
-   "jar": "sha256-gFbnY3+ZSPlTMUiUz5latmRxG2bHPEzVtZOuhPCxBIw=",
-   "pom": "sha256-fAuGa/CMGgDHudungQNE+KqiTlSK808ikmgeCky8q/k="
+  "io/netty#netty-transport-native-unix-common/4.1.138.Final": {
+   "jar": "sha256-jRrajxhdb22kzXn52u7znx20mQjP7IvCoftgJFiqI0E=",
+   "pom": "sha256-T+ohMZ/PLLuB424+Zrl3GBGR6JygkwU40P3OkNIWQ40="
   },
-  "io/netty#netty-transport/4.1.137.Final": {
-   "jar": "sha256-YlGtwqKSFXI4JzKi2xiNT08iUf1uu0nF1Eu/M9a/sac=",
-   "pom": "sha256-143rzcTl3jRvjqbMrkk8b8CpVgi5ArCiDQ9YYNhkzBw="
+  "io/netty#netty-transport/4.1.138.Final": {
+   "jar": "sha256-bAZMHK5NQQuSCr/AeVmknbG0d4qVR2FDc+l9McqwytY=",
+   "pom": "sha256-Ob40fBbYWNKodQWkp7UdTDT+eQnp+HpKjxDIjmZAoeM="
   },
   "io/opencensus#opencensus-api/0.31.1": {
    "jar": "sha256-8UdNR/S2sAFVitJ7lS417aXMcUZ4iHf8UpOMbroks4I=",
@@ -2911,216 +2902,216 @@
    "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
    "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
   },
-  "software/amazon/awssdk#annotations/2.53.1": {
-   "jar": "sha256-6m43rUmijFKN1wxkenF6ivpmKiecvLeZFwhVnaMA+wQ=",
-   "pom": "sha256-uucpt/jV7pWIDvQSgVdBEgzL4hXpmGz08EtN7hVcheQ="
+  "software/amazon/awssdk#annotations/2.57.1": {
+   "jar": "sha256-JSy1I/bHOsaHr8E+vUbzNQpz5isRn+YSAjmKj29MGk8=",
+   "pom": "sha256-6Ae1t6MQCwFKv0X2xsIAjHH0hybVpO9/VBuSU/NtwO8="
   },
-  "software/amazon/awssdk#apache-client/2.53.1": {
-   "jar": "sha256-p81ulvrshAE1VKC22Wu1qTGu8jbv5/ZDA+2kvZmGwDo=",
-   "pom": "sha256-BIJF4FfaZ4MPPzp8uJJyUZT0XwPJKbkFvfzHwV/EnYA="
+  "software/amazon/awssdk#apache-client/2.57.1": {
+   "jar": "sha256-BwUpK1EJKWcYspvyJV27ckn3yWz5075GOoHFanBfMu8=",
+   "pom": "sha256-cYPoSWa1C7r7jMqAoeeM3Wm02KKkyof0gyXqehibnzI="
   },
-  "software/amazon/awssdk#apache5-client/2.53.1": {
-   "jar": "sha256-cTpa+3str4gxQwAPGgtUtHsKHLmkcudOdf5bKYxC0mo=",
-   "pom": "sha256-GR0H+tVBogvbenSJzK9Wkf4+XEwPbU8TOTOcoAIpq4U="
+  "software/amazon/awssdk#apache5-client/2.57.1": {
+   "jar": "sha256-MlB+AdyLxzd+ausbt78iaWVy9TSwvYAqfuJwDjhv2S0=",
+   "pom": "sha256-X9IWLfBVT3bh5eJe+SalaniI8+Pn8V/eHXwCX91ramg="
   },
-  "software/amazon/awssdk#arns/2.53.1": {
-   "jar": "sha256-rPoB5dyEsgdrD2jK41cR9NmU/3q3dgFfTlyYG3C7MHU=",
-   "pom": "sha256-tUbjxkb7b3USdWNeFLOgEbBgAlwxNy4qk4x6z392WyM="
+  "software/amazon/awssdk#arns/2.57.1": {
+   "jar": "sha256-zHzqZX+1Gydfb6eA9KAbtdQyU7eZ9boVs3CDJOCLbgw=",
+   "pom": "sha256-xOBvU9Pb29yNRjOOeOO2GWGgzfh14W/fYbDrt7DNgQk="
   },
-  "software/amazon/awssdk#auth/2.53.1": {
-   "jar": "sha256-l/BpIj+d2nhn8BnTtlCH8G1yPfFWxF/izyLskhfBG/c=",
-   "pom": "sha256-v+h6ydmXzmFrh++SVF0GUkANkEBafcVRH46uI35jQas="
+  "software/amazon/awssdk#auth/2.57.1": {
+   "jar": "sha256-DX25zfFjHwqo/h2bFlp+gSMkrV59kBSetPb659DMUH0=",
+   "pom": "sha256-hEnBGN4RcXAIip6CW/+/wK8jzlvEVnuQ1MOdR4Rhtv8="
   },
-  "software/amazon/awssdk#aws-core/2.53.1": {
-   "jar": "sha256-lhlBCq4fpJzT1FuKwOT8YEHYuA+oS2yXRODaWpamARA=",
-   "pom": "sha256-JUSyG34501CzMrvWtXY3Yn2SSFaMoPZJJ7IcGEvFoTg="
+  "software/amazon/awssdk#aws-core/2.57.1": {
+   "jar": "sha256-73n+huOXyc+2wduq1GoYa3KRDc7Bytt/p6MZr8ycg08=",
+   "pom": "sha256-jrFXFeJMdBb0RlzDqHvbGpf2ASWpYTstWaGnhsf1CeI="
   },
-  "software/amazon/awssdk#aws-crt-client/2.53.1": {
-   "jar": "sha256-IvpBEMvGD16yJfoNwCPw6FtcOYCAP46oXC9upwukhk4=",
-   "pom": "sha256-hvtlRCg6MFAimFsY5z5MBqZOvmLEaU6ZKYzN3qr7Jm8="
+  "software/amazon/awssdk#aws-crt-client/2.57.1": {
+   "jar": "sha256-o2WcmvzAYQN+tgrZkkbm/HhfpLGc7iSSs5TPP25nQek=",
+   "pom": "sha256-o6h94CYFSbWhi/I/w8D1hwKXwSe4WJCTqsp/ttZpWxA="
   },
-  "software/amazon/awssdk#aws-json-protocol/2.53.1": {
-   "jar": "sha256-InKE3ABunJEvwnGGxbz0qWvXLLhnfLa4LX9yw3F0VQg=",
-   "pom": "sha256-+TZ04muM11byx4siNK2HyN/xw1mmjcmBjDejzdqgNBg="
+  "software/amazon/awssdk#aws-json-protocol/2.57.1": {
+   "jar": "sha256-F0zFeuukQn1n2badyfKsPUXOu9+ZDSk/AU3xXtA21/g=",
+   "pom": "sha256-VMzU45Oct0vz/GuX5V6oNPSZkffKm9fPVhSPuxcEcZ8="
   },
-  "software/amazon/awssdk#aws-query-protocol/2.53.1": {
-   "jar": "sha256-+Ix7rA1gXcE6hd6Tze46ESYV/e4gzvhRrva7fxRyXZA=",
-   "pom": "sha256-4STcQrvThV+a3922OPEgjOS+dIGClsLzerMbtRI2MRU="
+  "software/amazon/awssdk#aws-query-protocol/2.57.1": {
+   "jar": "sha256-jRXhUk453wnio1gvS70kFRkBP6nVXF8HiOow4QGh+Bg=",
+   "pom": "sha256-BwAiVGPieZPcB+slUCf0CCgZ6282SZb+VSkMB7JEQPw="
   },
   "software/amazon/awssdk#aws-sdk-java-pom/2.31.66": {
    "pom": "sha256-lnhpoZRGpSTZNm16fq456whvbgNaLHV7pN8msAGLFpY="
   },
-  "software/amazon/awssdk#aws-sdk-java-pom/2.53.1": {
-   "pom": "sha256-IA5RzLDrT0XrhGkbTij6o0NGR3O/ka/1bANAirfO8LY="
+  "software/amazon/awssdk#aws-sdk-java-pom/2.57.1": {
+   "pom": "sha256-syN322CJrLfN4JXku/X3N0pjY7Y3xzudkpAtTpmTstc="
   },
-  "software/amazon/awssdk#aws-xml-protocol/2.53.1": {
-   "jar": "sha256-bVRk/zHMVplZDjz/L/uDg5R+GwCtcjTBU9H7f9u+Fg4=",
-   "pom": "sha256-YckIJFMOHf8mVkhHVXWJBuvUuNJdec0jU8nJw4jhq7c="
+  "software/amazon/awssdk#aws-xml-protocol/2.57.1": {
+   "jar": "sha256-iYDSzVeIDf5sqWR0BQJyAw3MByMBP4gyXbsGIOwTOZ4=",
+   "pom": "sha256-iskWJEDvi+gZUjrJpDAjgPU/fWLAeqv918nfIZU/Yag="
   },
-  "software/amazon/awssdk#batch/2.53.1": {
-   "jar": "sha256-9Qy8mu2pdXQ7693kKPR6yajWsub3bl+SMXJc7ATgxFc=",
-   "pom": "sha256-ddJTYxTTTOCMwyd1jfhI5Pgp0xCGl9x+zooA3BnQWZc="
+  "software/amazon/awssdk#batch/2.57.1": {
+   "jar": "sha256-RoR5mN/tewZxUhJ3828hr4b+W+TUsBoYShpPokTIetI=",
+   "pom": "sha256-cb2TJ5YHawz6XMUc5NkfPKzkMJ175TQ8iBCH2ct6Kl8="
   },
-  "software/amazon/awssdk#bom-internal/2.53.1": {
-   "pom": "sha256-yzE4qzY49yNpr7IarfhAD4lU+2n9tU8jA3Vnnx7KiZo="
+  "software/amazon/awssdk#bom-internal/2.57.1": {
+   "pom": "sha256-mqf+DVaVGnoGn4pCKVC1HasVlcK6JPVA8yOBUC0uOgA="
   },
   "software/amazon/awssdk#bom/2.31.66": {
    "pom": "sha256-C+RbP47w4sUWz4KWoUpSY/7PSkLWkpbLhK+maJnzIHA="
   },
-  "software/amazon/awssdk#checksums-spi/2.53.1": {
-   "jar": "sha256-ipPfLcY0ux918VPOXVaoxt3iPa5iV8/vBkjpyT7k4QQ=",
-   "pom": "sha256-H6kohR0cvEtu2K0zWHiWQrO/7gFFzN8Ecpre0x/o/Ms="
+  "software/amazon/awssdk#checksums-spi/2.57.1": {
+   "jar": "sha256-U2OVRwOWdI/avVaeODPLLd51gsEf17qwJfI08bVBhyk=",
+   "pom": "sha256-oKbXRcRvQpY6PTh3qLpsLfLCLXKbLNuxfnbBgEMUR7o="
   },
-  "software/amazon/awssdk#checksums/2.53.1": {
-   "jar": "sha256-JTrS6mEU2fTUrqYXCv0GUED+6x3J4T5i6NpgOW6DgCs=",
-   "pom": "sha256-D6jIo0LsTh53T/0O9qAUNf+0PxN802JhMGdfPBn+/kE="
+  "software/amazon/awssdk#checksums/2.57.1": {
+   "jar": "sha256-tC2rOV48oyejTt3pNLRN9IGk1bxzi9CO8DJshhxgiy8=",
+   "pom": "sha256-/0wZxTq9oFNUCV0HGIWoR+cvB6CLBS/Dt4tp4xQbers="
   },
-  "software/amazon/awssdk#cloudwatchlogs/2.53.1": {
-   "jar": "sha256-kDkk1e3aTB3Hmm1xiWtDC/k6I6mc2eTgjZfXfz4FeY0=",
-   "pom": "sha256-0PbGP1XilSJ4Jqh1PtR2dPwyZYSgXL3uJJoCA1D3+Qo="
+  "software/amazon/awssdk#cloudwatchlogs/2.57.1": {
+   "jar": "sha256-7z/bQS4X2q2YA/ru/NJMGVleATH21RQgVLwFa8vQQ0o=",
+   "pom": "sha256-Go4xStZEkI42fxIvi/FW1puMM8F5YXvBguwgR1uSLt4="
   },
-  "software/amazon/awssdk#codecommit/2.53.1": {
-   "jar": "sha256-4qoYUF9sQ+7Ga7WIgTahnIES+qAgf9LNRXAeywAPQz4=",
-   "pom": "sha256-1hjVncb+ZtWBMn67mDif3HP8VRbWgxWzssbLzQYvcMo="
+  "software/amazon/awssdk#codecommit/2.57.1": {
+   "jar": "sha256-WSR2SzbRibtHERRnWVT9/3XohB8FdyGJlRDXYHzlTS8=",
+   "pom": "sha256-YJ6MASK3hsBLkg7ats1W1UHaZOWIcnt/a3q7ZlUZBzg="
   },
-  "software/amazon/awssdk#core/2.53.1": {
-   "pom": "sha256-GFc4tlWqWyUa7fnyqcWfEbIEsD3xMnwH03bmpiqJ0O0="
+  "software/amazon/awssdk#core/2.57.1": {
+   "pom": "sha256-9+eEluzgLOvOMLDZxdowG7y44OudYoqEdrLdqeO5Ego="
   },
-  "software/amazon/awssdk#crt-core/2.53.1": {
-   "jar": "sha256-L8Ur9TbLoznPUCrspVADIj+am8tqyNfk40v/cw/TLkc=",
-   "pom": "sha256-wI48VI6X62PaJx11aivR+RRY5ahNGQyB30m9RMs9fqs="
+  "software/amazon/awssdk#crt-core/2.57.1": {
+   "jar": "sha256-13qilwvi6zTlFQxdqXAHm6b9v/T55IwPsW6d7WLoZdM=",
+   "pom": "sha256-e8V57TviKf0c+uKwFxDddkHscoOJF0aLDMcIir2kG8Y="
   },
-  "software/amazon/awssdk#ec2/2.53.1": {
-   "jar": "sha256-gN+3M0mOYR7WzKv2yM5qeJKIotTlwnaxHsvxHjM2uVQ=",
-   "pom": "sha256-qA1ArKXyuI8SQsS73uJ/hFOm+WO6QLbws0k4iBA4Wp4="
+  "software/amazon/awssdk#ec2/2.57.1": {
+   "jar": "sha256-O0qE4ZA4D3JdTHmxOPu0ZJWmH65dZOgWOyZ7XcFbyns=",
+   "pom": "sha256-TONGLuGFHexlw5rwlxIRS9OMSvPORQmlCRTIcVropnM="
   },
-  "software/amazon/awssdk#ecs/2.53.1": {
-   "jar": "sha256-xmXh2/7MlOvLkO2nI8XlGC4ev0d/JpKLfDCUMiNAI/w=",
-   "pom": "sha256-3+gQhg8lFh/6cKZFGG9+zc8PHjovmNAi2xZhlEgzq/Y="
+  "software/amazon/awssdk#ecs/2.57.1": {
+   "jar": "sha256-Nz9NXzpnYoUKbs9uW7C+xtQzhvKRZ4TYNUeD5riFOJo=",
+   "pom": "sha256-Tifip+0LwSwdf2R3A9YnniZyzZDVwKi/KiJcIixaydo="
   },
-  "software/amazon/awssdk#endpoints-spi/2.53.1": {
-   "jar": "sha256-QVYNm+Bt2mXcutELz55yjmLq/Z9CmfX5q0PduBHDpCQ=",
-   "pom": "sha256-j5ckyRCMxE3eRnEHapouwPqzGeBR4KOpna4onzC93Io="
+  "software/amazon/awssdk#endpoints-spi/2.57.1": {
+   "jar": "sha256-7un1zBhzu7GvUXiWbUE9EZKmTJKBwGDdymnjElnUxSE=",
+   "pom": "sha256-fyLxoJfwraaXRaRHf7dFBCzW4BJMcTQdZPubX/t6l+A="
   },
-  "software/amazon/awssdk#http-auth-aws-eventstream/2.53.1": {
-   "jar": "sha256-Whpq1UE6Y8UFN6DPoClZSVrY+PlIYyDwzQEdssAIho0=",
-   "pom": "sha256-dAYhJvZPZhMAP6H8GF5dTsp3Fg1HKNqa1axPsRTSuv0="
+  "software/amazon/awssdk#eventstream/2.57.1": {
+   "jar": "sha256-UH0Yy0U43GNZIn9RaJKCL9OfaULQfJ4bLTlgddOACo4=",
+   "pom": "sha256-SRKUX4hUHtmafuV88fJ04uOW+QcPnuOWMC+F2fB0gU4="
   },
-  "software/amazon/awssdk#http-auth-aws/2.53.1": {
-   "jar": "sha256-MZn63ZAw7KSt2rJcKUDRPT9XXVjt7BG5Hz9Sk8vNY2M=",
-   "pom": "sha256-E85T9bj4HoF6YLcKEnqrzZMELmKXMHBRgGhSIGD2dKw="
+  "software/amazon/awssdk#http-auth-aws-eventstream/2.57.1": {
+   "jar": "sha256-ArByTtr5y2QCQJjP18jvxtMCjiB8iZjAiw9FdTp51w8=",
+   "pom": "sha256-ue6tT5rzgGu/QS67b9iks0PFKzuKrYxMDmFMXwlMtlI="
   },
-  "software/amazon/awssdk#http-auth-spi/2.53.1": {
-   "jar": "sha256-BoHgsQKOkYECoFyz720mhSHr4CuSXvo5QDpIApMFyLQ=",
-   "pom": "sha256-bxSVyMyZe/Fu92tcl4HN9AGzpbsag16jjhWwLdua9ts="
+  "software/amazon/awssdk#http-auth-aws/2.57.1": {
+   "jar": "sha256-12Swn0s2BQntQ67bWhVnIuTrF23RRk2Q7dFlRlL+VGk=",
+   "pom": "sha256-Q8spf97DH9Ud+e7t+Ohwf2124w/YOR89UWC4PmRpFGI="
   },
-  "software/amazon/awssdk#http-auth/2.53.1": {
-   "jar": "sha256-lNliPwl7A0mvDK0Br1Zr3qsSxF4eLAFSwM7iY7Ld+7M=",
-   "pom": "sha256-zmkcrD38Y3WiqKARtd2ZG4D85I4tcGF/U9UWnxrXicU="
+  "software/amazon/awssdk#http-auth-spi/2.57.1": {
+   "jar": "sha256-/rm1qqKPF8airBMQHieOHD+kIi8n6/7Nu/hZYwOws1w=",
+   "pom": "sha256-HtPt8Okwo40flDuuBATVW4CZ2BY6KQsGqejVZXeDGlY="
   },
-  "software/amazon/awssdk#http-client-spi/2.53.1": {
-   "jar": "sha256-ZxJ6EnPGFJcS8JT6f/A2cFRexxqU23bF0lZgUK+oTPI=",
-   "pom": "sha256-i+jDYVI3L2jQQM6V40435ifq4CKB6Sg5/Af3g8o1tyM="
+  "software/amazon/awssdk#http-auth/2.57.1": {
+   "jar": "sha256-FKdm5jFL+W/lGj/LV1yKwRpCEaRWNkuDetH1QZvd+F8=",
+   "pom": "sha256-dopqbR7mjo0p0cmrXJ9wIbcc1CT640YcZ18n4EsTgPs="
   },
-  "software/amazon/awssdk#http-clients/2.53.1": {
-   "pom": "sha256-Nfidnzv98gnhTnq1A8m1b1S/o7z1/x7e1OiXcQwLeYI="
+  "software/amazon/awssdk#http-client-spi/2.57.1": {
+   "jar": "sha256-psc9rC5NPGb0auq27ofK7gS0baExnQoL5a6VavHsfU8=",
+   "pom": "sha256-lJCKIu79Jw1Y7V56mFE1wnxBCi4T0AgCDqAZF/BgIdo="
   },
-  "software/amazon/awssdk#iam/2.53.1": {
-   "jar": "sha256-sVYFiFmEZ7m8Kf3fD0XXcSdbSmkX6Bby7HI4fTyvfoU=",
-   "pom": "sha256-s09Mg+4UBi3d8vp8jzzy9RCQE+7VNCEkHhYoqmngHCU="
+  "software/amazon/awssdk#http-clients/2.57.1": {
+   "pom": "sha256-cy+STZAY7Z1k7+af2ikXScDUM6cTyngF6gQqWU7zH7U="
   },
-  "software/amazon/awssdk#identity-spi/2.53.1": {
-   "jar": "sha256-aRA5VFP4/dFxHXyv3bhijqqD3TNKtsEil9e/fkJn56Q=",
-   "pom": "sha256-bp4vGAviwwYOG7xyRGyoOheAinMwvfi5CH3+XW1WlQI="
+  "software/amazon/awssdk#iam/2.57.1": {
+   "jar": "sha256-O4jh/fvtEfwqRNOlOSj6WlUH6+eaSVqzXBI1Lyc/vXs=",
+   "pom": "sha256-MWdH7zPVh4PQSn8Uo53sJB5NpCkopcIUwtzlAzTNAvM="
   },
-  "software/amazon/awssdk#json-utils/2.53.1": {
-   "jar": "sha256-QGMLE2E/ORREvNIyZVLed2ZxYF7u7C5Pom6pAZmneLo=",
-   "pom": "sha256-PSf0hGAM3vBpI8QTQHTkMMvVtb/ZDKJX15osK2KOVQ8="
+  "software/amazon/awssdk#identity-spi/2.57.1": {
+   "jar": "sha256-5fFMtcSuwMrCelo/36GiSoWedwcg+JE4u0orx3l+Dag=",
+   "pom": "sha256-X1hTbM0bmnsYJcHFaRv9ATvMF/lUHWL1u9I4pu1YuXk="
   },
-  "software/amazon/awssdk#metrics-spi/2.53.1": {
-   "jar": "sha256-C734dJBo02oKB21j/X3IJSmZjIDabUI0Wm7yvPDd2Sg=",
-   "pom": "sha256-xT+NTY97yoO2Hc/oxqpIG4dH7B2Xg+vxWjGny9mNlDI="
+  "software/amazon/awssdk#json-utils/2.57.1": {
+   "jar": "sha256-QjChwNCcfE+x/5UYnYP4rojCDCQ0NmimVMdeQJVClXo=",
+   "pom": "sha256-dUsOPXI5x9z/q0gTlmT42ZJ+mEdB5hQOeEG9HLwhSYA="
   },
-  "software/amazon/awssdk#netty-nio-client/2.53.1": {
-   "jar": "sha256-Ohm/KUqEREcEZgdd1WNn/52lGdn3hdT6AE0sgIgdES4=",
-   "pom": "sha256-MqQEnB7DN7DsihL2PdLrBk/cNUbCbEiF0CA6DB5EbVk="
+  "software/amazon/awssdk#metrics-spi/2.57.1": {
+   "jar": "sha256-MgzBeqsJ7RXwc+kzHi2gg19YUt2QL1f7ZpASg2JxVow=",
+   "pom": "sha256-zI7cWMvJpjr+UVnPjFC3xnBN3ZO7eukfm+VCXWiJjr8="
   },
-  "software/amazon/awssdk#profiles/2.53.1": {
-   "jar": "sha256-V0njl9QH8IEw5jFxx/LMoUIgqjs0Ilt4V8USHJiHf9k=",
-   "pom": "sha256-MjEBh9daiyxjowM7PJLtz/xXvDF1UG7tynC22nCaGsw="
+  "software/amazon/awssdk#netty-nio-client/2.57.1": {
+   "jar": "sha256-NCXYWM6Eqq2HdnU/P99WZsrHJmV423ERioJzgBo2Czs=",
+   "pom": "sha256-/5C8mYF9fPJgNAId9VpDVLk5+rtez6mI/f0HK2ri0uI="
   },
-  "software/amazon/awssdk#protocol-core/2.53.1": {
-   "jar": "sha256-6ZwbBkk+P/PZlV6vEieP5psYPIy/TBSm8RsvdjPSE4Q=",
-   "pom": "sha256-R9pFBeWdZS1lnRLXxWFZ+VuOenI44JHb8x8OYh5hihA="
+  "software/amazon/awssdk#profiles/2.57.1": {
+   "jar": "sha256-i6V/C/bziy2GUL3RZEFbZFxGjhFAL44d1G48mj9Mku8=",
+   "pom": "sha256-rPeQQKkk+BJrZuMksWQsWyOrJ2P1e1wbOnAtD4cncnI="
   },
-  "software/amazon/awssdk#protocols/2.53.1": {
-   "pom": "sha256-76zgCqnlnMjAxZOgmVF3RmrdWImH7saVr63BfdhdB9M="
+  "software/amazon/awssdk#protocol-core/2.57.1": {
+   "jar": "sha256-9gNUxykKWSnzz99FR0qdbLKNkRph1flk/2C1GWpYXh8=",
+   "pom": "sha256-eJndB9Z7ebui+vhEJnguzJH5/Ay7V6FX+n36wd/+DTw="
   },
-  "software/amazon/awssdk#regions/2.53.1": {
-   "jar": "sha256-M8grmKQ+WGvJceOkPWWWTrziLobiblcNvFm0QwaK4mM=",
-   "pom": "sha256-Dei94A07Ir40/PxcGzRi+A0ckgncsnn+vpgtFhbQxgM="
+  "software/amazon/awssdk#protocols/2.57.1": {
+   "pom": "sha256-XHmwk4KeRRZa6RBMr1K+obZceNFhP2Vdd2Dfj5xSI4Q="
   },
-  "software/amazon/awssdk#retries-spi/2.53.1": {
-   "jar": "sha256-e8uq5ZLfOyFFMMcswkA2GTeb27CaHymHKWGJFWNFLCk=",
-   "pom": "sha256-SNXQgvNwGbhN8qv7te1eQtUMaBwUN8d/FaD6xwP7AHA="
+  "software/amazon/awssdk#regions/2.57.1": {
+   "jar": "sha256-Vw7v16rsvrI36GdVLC3tniogHDEFbpCVVszix7GVtJ4=",
+   "pom": "sha256-KCRjlqot3W+LHE8U5UyFIfYY4MJGkY2BqWHZeQJl3cU="
   },
-  "software/amazon/awssdk#retries/2.53.1": {
-   "jar": "sha256-Q2ykGBi0bEQqjquyrEtNkRR6F+CQf+0x1lsTBnLhu0M=",
-   "pom": "sha256-4sgMZ8feMWJJUWoTyIAyQ0aF5Lf0hMAqCPz/8tbcOyM="
+  "software/amazon/awssdk#retries-spi/2.57.1": {
+   "jar": "sha256-LeHGAbOHkAFgW7W1I+6j8AuwnuisDygOYSlX210xSHE=",
+   "pom": "sha256-AvLsrzptTu91cNGzDntsTcZ17U8BMVw5g6wyO4stZKs="
   },
-  "software/amazon/awssdk#s3-transfer-manager/2.53.1": {
-   "jar": "sha256-eo3lPMd64AzM7HJ55cG7v+wIP8ksWE+kCcon4DrfMuI=",
-   "pom": "sha256-M37ksyxOHCBoHX6AR5v+G+vu/m+pZpoxjZtumgiS4AY="
+  "software/amazon/awssdk#retries/2.57.1": {
+   "jar": "sha256-YL0R9UAdOfTOCRVH5fNoq32XzfK8ZrAn0p/0SPL6K4s=",
+   "pom": "sha256-LrX8tvgmJqYAeN/G/DQU6iVmvpSADrpV/r9QxtLoc3A="
   },
-  "software/amazon/awssdk#s3/2.53.1": {
-   "jar": "sha256-Uq465iII5VF2/0sz+FopA2Yp9c4p5Z6rAC+H3mI29ow=",
-   "pom": "sha256-hIlsP2x4HVDF77/PC75uHcORs4N0SdJtj+uYbaEP6zo="
+  "software/amazon/awssdk#s3-transfer-manager/2.57.1": {
+   "jar": "sha256-/54fzG6ytyDi0N8W5bdXEF4jTnRA5Fk78+KxeREktVc=",
+   "pom": "sha256-kGhk6e7n2IMQBFumR1xB7NzxQXUhdQI4/Ql/DzEwS28="
   },
-  "software/amazon/awssdk#sdk-core/2.53.1": {
-   "jar": "sha256-X9sRX0y++iljAUmr7ZoHbFU6lOhgXUex3B+83VFNMcQ=",
-   "pom": "sha256-O6+jqnEJWvZhowJjM2dh+CV77xOgfSibylAVvMPoX/w="
+  "software/amazon/awssdk#s3/2.57.1": {
+   "jar": "sha256-IaZCgk5zCIyR6miLVXh9fBrFOhUpSrn7XQ57qfk3LvA=",
+   "pom": "sha256-YX3KgiDG9k1U3ziAFULhS+ATFaxvIKpOYmxLALR2Uns="
   },
-  "software/amazon/awssdk#services/2.53.1": {
-   "pom": "sha256-aWFCdpo7Abwpl1jzdjBy9wTIrxd/8m8Nir1pK3hWugc="
+  "software/amazon/awssdk#sdk-core/2.57.1": {
+   "jar": "sha256-5dIvLfHtGncySwkcB9vOq1Bcd8BCMyxBm1srSZw3r4g=",
+   "pom": "sha256-76l67UjVKwyi1tQBuuypejw7QqbZuoDymqkrVZhsKCM="
   },
-  "software/amazon/awssdk#ses/2.53.1": {
-   "jar": "sha256-ofJjns0i61y04TEKAbntbwk9PqmmolubR7OhTku17NE=",
-   "pom": "sha256-dM8QPccr8xi5KZLXaJ1yQNcbZBtRVFg9ZqAS3uY6z2Q="
+  "software/amazon/awssdk#services/2.57.1": {
+   "pom": "sha256-0mFqtOlt5ipgx6Xkb9xvb6MEbbAEGCI7HEhQW+R0GEs="
   },
-  "software/amazon/awssdk#sso/2.53.1": {
-   "jar": "sha256-CYHI8RocEgELdfNVErlGbbKrDbdG++5SfBP4a4NkpAQ=",
-   "pom": "sha256-v+fgn+/wZ92yDu2/t2ljc9fJg+b69WLNu91aLwv4YHc="
+  "software/amazon/awssdk#ses/2.57.1": {
+   "jar": "sha256-6q0GJ7vRD8u4wMcz4Kq7ji4uJWRQolcsAH7zt+EVaBQ=",
+   "pom": "sha256-mAnC+IKxbT8eqmBxPU+B2H2Tl39HNAlkJbvG2dtyO8U="
   },
-  "software/amazon/awssdk#ssooidc/2.53.1": {
-   "jar": "sha256-EyFcQJy6cJwmdDXHEukbVge4WPyMLjDHaDfbfnUK1NQ=",
-   "pom": "sha256-4WxmagAydrDA7WLIV5NGJHaPYrXNtBh+Z6sRfYj+3oI="
+  "software/amazon/awssdk#sso/2.57.1": {
+   "jar": "sha256-cpwA5/U2mV1Q5uvJ7LnkMCMjy6TMI0kMo3oHmhzao7o=",
+   "pom": "sha256-imCuF4AtSoC2IzrLJin4yLG116O2qXxkMGn2U4cXyD0="
   },
-  "software/amazon/awssdk#sts/2.53.1": {
-   "jar": "sha256-OIwtiXG2o9oStrZ3dI5JoB4DVlwgSsH/pVgl++JjDIc=",
-   "pom": "sha256-ZFRf/nWJGwqVCSjf+dETkxJDaTvZ43+oqz4OZle03B8="
+  "software/amazon/awssdk#ssooidc/2.57.1": {
+   "jar": "sha256-7mIY4NofWpkY3oGh0Ips6PrGfnRjxsSYvtvNyL0TdZY=",
+   "pom": "sha256-c91AzdQae1qyYTtIxeh8vt89GZDHKFFSQ0zI6FGUzV4="
   },
-  "software/amazon/awssdk#third-party-jackson-core/2.53.1": {
-   "jar": "sha256-fd/zYNyzM5ZNUySOiPLNjNv1prxfqT5a/Pfl2eNguH8=",
-   "pom": "sha256-Gt/+tlKNinMfzuqlQNqI7D3FbceLo4aWezuDQ9lLI4k="
+  "software/amazon/awssdk#sts/2.57.1": {
+   "jar": "sha256-Prx3UfCVjto5hjw2Rs4z437P/gMq41KBHc67n+NAavA=",
+   "pom": "sha256-ZqMTaHDO4bhS5WqnphIlDV4NT9H53dB1D6ssaaAsTT8="
   },
-  "software/amazon/awssdk#third-party/2.53.1": {
-   "pom": "sha256-X42GgAKgQ3vSZtT9xXlnTy7k3vhB/P2MyQCox5Ifgyg="
+  "software/amazon/awssdk#third-party-jackson-core/2.57.1": {
+   "jar": "sha256-rB1WT6oe3tEp0UBmyrQukKqZlcYVUaUnAR1ZYoUirf4=",
+   "pom": "sha256-D7H8PpLX86hYLS0CFhuF4HVjbC6uyukzuzKmhusA+c8="
   },
-  "software/amazon/awssdk#utils-lite/2.53.1": {
-   "jar": "sha256-oPR7XOz3r9wqpxlAcLhSd8pzPhfZHgxO0WpsVp6OtBc=",
-   "pom": "sha256-QmSRgEcDs34x9cCW4ySHuzFLZ9Cy2dhsgyrk+5grxmU="
+  "software/amazon/awssdk#third-party/2.57.1": {
+   "pom": "sha256-CLdpMKatHpS2hC1UOjbI9V9Rni0aJ9KskHeUUxoPC54="
   },
-  "software/amazon/awssdk#utils/2.53.1": {
-   "jar": "sha256-gYylme7MnIP4JKHxYZtpByCftw8CkqiMzpISFUR+iQw=",
-   "pom": "sha256-lHbebAm3vRo6APQ4spmx7MZC7jzKt1u5ZurIoaRELsE="
+  "software/amazon/awssdk#utils-lite/2.57.1": {
+   "jar": "sha256-+gxnwz4Wq+Vkir2eDa3zcjPgAvMpJ5vcEJOFsv2M638=",
+   "pom": "sha256-9KsD5TYKCjUfWNSiNUn8nkHSC9+UAR7QIqSisa/bwxs="
   },
-  "software/amazon/awssdk/crt#aws-crt/0.48.4": {
-   "jar": "sha256-H0gns3Q9BkYBIiuqjJJUk9gqGeOOV+WVkS8wzaNvYgA=",
-   "pom": "sha256-r7DJnYkz9vy/4GGQPTDIa3Yc84ppNd3QX/AuM6clejM="
+  "software/amazon/awssdk#utils/2.57.1": {
+   "jar": "sha256-TGX+JJof3RX1Ix/Z4F+VIFV3lWMdveSP/iBFWpf3774=",
+   "pom": "sha256-dfA1Smj+ZNA0otvtqL1pkDCNgOhLkfxZJo5C2zLx+v0="
   },
-  "software/amazon/eventstream#eventstream/1.0.1": {
-   "jar": "sha256-DDfY5pYRfwLDAhkbgRCw0Osg+kEvzjTDomnsc8Fs6CI=",
-   "pom": "sha256-+UYMt5Sgp69oJ377V2lWno5mUVJQJ2w35ip+i9SyV8w="
+  "software/amazon/awssdk/crt#aws-crt/0.48.5": {
+   "jar": "sha256-DbIUUcGA3IIdjJc+i2foVEmNNXpDaReDqZM2iQAV/ow=",
+   "pom": "sha256-dFlBff5EGOMxRHM2IDdqn9lNHSbfCgfWYUF/VCGKdTA="
   }
  },
  "https://s3-eu-west-1.amazonaws.com/maven.seqera.io": {
@@ -3199,15 +3190,15 @@
    "module": "sha256-iSinUqWuCfBOppWJd8oF4nmsZHA3DMWSJGyCyOsN8jU=",
    "pom": "sha256-1sjYiyj0qDCM033YKg0gdi86EIXEtCD5h22UpDL6eCs="
   },
-  "releases/io/seqera#sched-api/0.100.0": {
-   "jar": "sha256-P1kLDP1okCx8VKvpVlaktapDdKB0Lcgn2aOf9atOvUs=",
-   "module": "sha256-pj1lxUjePUSRbG2/Qr1W6ZOMFUwokRG5VKzQIdKyvjM=",
-   "pom": "sha256-LQu0H6XizaUewQb3v7uozqKosUlTBaYIfPQjjAPHSCA="
+  "releases/io/seqera#sched-api/0.113.0": {
+   "jar": "sha256-WCCfYVQkvZRseBXHq0kcVmD8fwNJuheMMMIBEO5wAEw=",
+   "module": "sha256-d0lwzer8/7b2Bcyd3vOpWiFo9faV0gPINJYWm44P2pI=",
+   "pom": "sha256-pEQrXQWGOxzFny+It2miMeL1hnqThtW45NM2b05bacY="
   },
-  "releases/io/seqera#sched-client/0.100.0": {
-   "jar": "sha256-BlBWetQUxtQlkLs1lrlPUJXjr7GaFDdG3bRtCm3kyiI=",
-   "module": "sha256-wcW+/o2pMHMkMuvng/6ybrhS8GOR/X3LWuryFhkADpU=",
-   "pom": "sha256-oy7RqPl/gCa8a14WqcAMMkXuLL6BVaFDf7+AhcVw8+U="
+  "releases/io/seqera#sched-client/0.113.0": {
+   "jar": "sha256-hin05JAB1M5nvnEN7EjzMmkv3bncsttG0oTfDhUAYRs=",
+   "module": "sha256-H4mShmr68oStQvVeLbFZuuP7+fPvZNxQASJh3up76yo=",
+   "pom": "sha256-30egYkaDIM7rbQK2RjKzHwt2n5ZGS4hDeKfDQRGX8kQ="
   },
   "releases/io/seqera#wave-api/1.31.1": {
    "jar": "sha256-zzozc4pUXpNNCLMHUsbtqVSehp6lBrlo6EJXyACeQ/A=",
diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index 71a5372ec37f..f47d97976ea8 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -19,7 +19,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextflow";
-  version = "26.10.0";
+  version = "26.10.5";
 
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextflow-io";
     repo = "nextflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-llpZJ2XsSuGjEeVW0M/dZBqGkEI4tQT0wDAJWwJrfss=";
+    hash = "sha256-xpDp6SkZTUyDXwWEpMkdWhBMLsDbNtYEXdldqyTT7i8=";
   };
 
   buildInputs = [
