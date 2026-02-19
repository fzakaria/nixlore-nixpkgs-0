From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] keyguard: 2.3.3 -> 2.3.4
Date: Thu, 19 Feb 2026 22:53:42 +0000
Message-ID: <492288.patch.d8019c3b7f31@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/d8019c3b7f310edcd6fd13e118724f3f2d631b5b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/deps.json   | 869 ++++++++++++++-------------
 pkgs/by-name/ke/keyguard/package.nix |   6 +-
 2 files changed, 450 insertions(+), 425 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index 265dea7973f0..ceb18b185f2b 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -2,13 +2,13 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://dl.google.com/dl/android/maven2": {
-  "androidx/activity#activity-compose/1.12.2": {
-   "module": "sha256-pZJU96p3GRIwZ8zeHE6k6R63ezNkKvfjO56uKn3foS8=",
-   "pom": "sha256-qGFmmNnjkd5hbp8iMYtE7KDUD/UnNXMpyIORhG3YC/w="
+  "androidx/activity#activity-compose/1.12.3": {
+   "module": "sha256-Y6vhDGYC0g/z9pyYd8LkX7f6rj6n8NFW6miXDD+T7A0=",
+   "pom": "sha256-FkToc2bmv2RoGsn6N1ARkSYuI7ZfsZ7pn4fZ3ANg1VU="
   },
-  "androidx/activity#activity/1.12.2": {
-   "module": "sha256-EjVtLiZrkw8/gedDEvXR1lwQL/V/ugc3WB4ZTPJ47Jc=",
-   "pom": "sha256-iccimeo7jvtD9jGyGYpEwLMSHmERBihkCulpbN1ZLRw="
+  "androidx/activity#activity/1.12.3": {
+   "module": "sha256-4EAH4J24hWV/U0cTLmN8um+KH6nF65Hsy9+q1FOEFrs=",
+   "pom": "sha256-SBJc8T28WVY0RccPXScdGiinEKc+E0GVUNdcohAvF+k="
   },
   "androidx/annotation#annotation-experimental/1.4.1": {
    "module": "sha256-KsL3EG4S8mNCW0pN/ICYlEf7iVZ1/pAthnWap0/RK30=",
@@ -72,29 +72,29 @@
    "module": "sha256-v/9LDjPLqtkw2ftaMObNNcPSrb24Rt8uuceKADhBB4c=",
    "pom": "sha256-SaDxmRPra1qLygAXrWN5qth88KA9qJcjPf5jgOSEhdc="
   },
-  "androidx/camera#camera-camera2/1.5.2": {
-   "module": "sha256-5d3ICA0H9g6cxpCggZBp4NAIgl1LeR1vXWL0JBh0Uwg=",
-   "pom": "sha256-UeSlEI6nMFGeTFnoxO5BPstBAHUm7PkcM9X8mfBzsVs="
+  "androidx/camera#camera-camera2/1.5.3": {
+   "module": "sha256-PiHLETbKUoJvcaf8zswxahq7zVxeYcggTl8S21qsHAU=",
+   "pom": "sha256-708f7ELa5RGM2ZC1+O78TscT12FVjvTJ9SLxilE20vQ="
   },
-  "androidx/camera#camera-core/1.5.2": {
-   "module": "sha256-z3dLVUXO3jnXJsd2Aow/uj16qe05le7cWraIAZXR4gs=",
-   "pom": "sha256-7WC3iQTu8zz8kFGW9ip1OJnKubKgAWn6k3krl/4yxkU="
+  "androidx/camera#camera-core/1.5.3": {
+   "module": "sha256-0aLiTAVGmo7LdidS1XLOAoCsai5Z5Yrp0qNmkEE4l8U=",
+   "pom": "sha256-/pptlg130stpBjn1DZYCkioONEoSz9Wjm10HxX9/mnM="
   },
-  "androidx/camera#camera-extensions/1.5.2": {
-   "module": "sha256-UEYoZ9/gc9Syj6Bo/+3fIFkTTZWQB5k8p04Q7725x9Y=",
-   "pom": "sha256-zNYw15SkP5c7gkP/7zGWDE2IEQG2Y9/WkrcgDu/9Ir8="
+  "androidx/camera#camera-extensions/1.5.3": {
+   "module": "sha256-NVKHyj73svPUy1gq5Q7j4kr6jEhxQzM+sCcIThMSxcY=",
+   "pom": "sha256-uAHyzekaCdIr1lMBnwnIm80vPbTzEoJoKQixDbV7hvg="
   },
-  "androidx/camera#camera-lifecycle/1.5.2": {
-   "module": "sha256-tSnBN7PFbtduTVTYbPvzIswLVdIj5/CCjzAiY5XaCDo=",
-   "pom": "sha256-Et7w1/P1Clw/IXcecj0fiZv6w7ajpvbNbQsW0+z49Dg="
+  "androidx/camera#camera-lifecycle/1.5.3": {
+   "module": "sha256-xxOQ/fTiZgatTVYFMH0kPytAxwIR2whbUImSvAaObnQ=",
+   "pom": "sha256-f2CIBcyu0978bUtRfdnqps3hQAJ5SIGIde1brqn+i7Y="
   },
-  "androidx/camera#camera-video/1.5.2": {
-   "module": "sha256-pUF+XaJYBTcp0pRcpJ61znLNpuYNWvBg2Fa0jvW5xiw=",
-   "pom": "sha256-4udVWc11ZXRcxV8HhXI8m8ZAP6MdnTXQodqSVyN+uzU="
+  "androidx/camera#camera-video/1.5.3": {
+   "module": "sha256-mscmkDjPTkjBorZfcvKjuo2HXB1g6NPHF4hXTwwbhQA=",
+   "pom": "sha256-EAMxEthDuHKVVzXmYaBnLJcvj+DzkWPjGktb7w0s9pM="
   },
-  "androidx/camera#camera-view/1.5.2": {
-   "module": "sha256-+/p1CNGqTpqvYuvo9U922DMHVJl+i/IMMCixsMWy+Dc=",
-   "pom": "sha256-hacVJTrO0XIEzEbeqJ3KCS2r23F6qcdYLXLo+fZQHaU="
+  "androidx/camera#camera-view/1.5.3": {
+   "module": "sha256-iLicwHfHPu4IrokCQJeF8hxklr/I/KTRRCHm2GUuibc=",
+   "pom": "sha256-WK9sOwKDlIP78csNNkx8VHVLcAAqnpfXgvXjYbKUgHU="
   },
   "androidx/collection#collection-jvm/1.5.0": {
    "jar": "sha256-cLNZJOS6vN/6N9Dlde4DnFai2XEjNCYkxItgMjNwQ0E=",
@@ -112,41 +112,41 @@
    "module": "sha256-v+t72E8/fdp71ztnCdSh9h9aN/hDcouuCKBn49+aCu8=",
    "pom": "sha256-LWXI0LNtS0+q3ESv+breI9hx1xWe7fKz8C2AKzS3elc="
   },
-  "androidx/compose/animation#animation-android/1.11.0-alpha01": {
-   "module": "sha256-9oLHBmlFxSSRXFnMYTmKBkhyoPxM4vvQ4qGizc4DvbI=",
-   "pom": "sha256-UsNLz1ZoroFYeVmu/xZYVClfVJk17ZnlXLqOUcrGwYA="
+  "androidx/compose/animation#animation-android/1.11.0-alpha03": {
+   "module": "sha256-eeH3sdUdzYoS9uXmVuyYpZgyPAsnUphPnFQwjuzBeRI=",
+   "pom": "sha256-g7DNxLDd4RPU0Y+tIBYgDl5kIHa83Zq4Dkqr2VHhTQY="
   },
-  "androidx/compose/animation#animation-core-android/1.11.0-alpha01": {
-   "module": "sha256-GzYgTqKuA5WsPbNKJP+swCTSqS7jjI422riwv2aZ+8k=",
-   "pom": "sha256-eSsGiOXxamBQxyjEgpLv6HB9ORmcGc76YDpZDdwBWUI="
+  "androidx/compose/animation#animation-core-android/1.11.0-alpha03": {
+   "module": "sha256-649tPDMRWC4J1qnETbWcfzavUmAu02o4ixaUOkCL4/g=",
+   "pom": "sha256-sfwbOHfhfp2LhtVnZZQWQ5mJxvOa4zbYA06npwNRxBI="
   },
-  "androidx/compose/animation#animation-core/1.11.0-alpha01": {
-   "module": "sha256-K2ZmuEqhnDy+JK/W/LvrKe6MEABhfDGGmZFNYpcZaoE=",
-   "pom": "sha256-FzTKuaiRE8w9MU9TragRcTlfHb+krHBzuWYNwXOJM1o="
+  "androidx/compose/animation#animation-core/1.11.0-alpha03": {
+   "module": "sha256-xbNngWBNXVyybbkYdbPnT48cBdGNHBbe5Ilr+GiSfwA=",
+   "pom": "sha256-CkAtabPVpJ2htxq2rlwlo+eY8vPkJYHu1TuNgY0xMaE="
   },
-  "androidx/compose/animation#animation/1.11.0-alpha01": {
-   "module": "sha256-xN3Fq5fYQrQUmiuk6+wXFVswe7jedEqWn3OIXN8RXjc=",
-   "pom": "sha256-9cRv9h2vPIIIxivYJ3WpczN6VPp1/v2MiUJcxydQG1w="
+  "androidx/compose/animation#animation/1.11.0-alpha03": {
+   "module": "sha256-t88A7z3lVwVunbeqRVGIEBnnQiBmpVd0HqEEX2TJeSo=",
+   "pom": "sha256-NGEruWOj/wLJPQYhD064wwoUnatKRZWuOc0vh5drrIs="
   },
-  "androidx/compose/foundation#foundation-android/1.11.0-alpha01": {
-   "module": "sha256-IsVEYnPw/3xYcocnze+Pr/D8+kKgzmpNtMyvNQKKzCs=",
-   "pom": "sha256-mRuNZK7GFHzmFxZ9ptUjUN6XpUO9Y2vtkgxLthqUDU0="
+  "androidx/compose/foundation#foundation-android/1.11.0-alpha03": {
+   "module": "sha256-pPGuV2zBxPEFuUbW2vzH1l8b5KujubmdUcHHGEAY1h0=",
+   "pom": "sha256-OzTqUDw13tkjKgqncpU4XsFd9fnPNkqC5baftj6e1Js="
   },
-  "androidx/compose/foundation#foundation-layout-android/1.11.0-alpha01": {
-   "module": "sha256-ngVWOgIaj94uekD8SC2HaJJjrL4YPKcg2+3v3Nk/71U=",
-   "pom": "sha256-/bUlfxbn5/w1gvUUGttwKy2LDkvw5gkxX3Oi4dDMIzA="
+  "androidx/compose/foundation#foundation-layout-android/1.11.0-alpha03": {
+   "module": "sha256-OHHmLIL2gmuSWvM5v/7SpkeY2VmxIbDrZOgsEIO1c5I=",
+   "pom": "sha256-oCMYst59pcoCmZmQONprkhTwRAb+jkX0rPmghA+vS58="
   },
-  "androidx/compose/foundation#foundation-layout/1.11.0-alpha01": {
-   "module": "sha256-Tfzlj4GZSmO0VBWF+nKwWR/6OUGkjhtfcN/f3OfuEtQ=",
-   "pom": "sha256-hTjRs1/bkpP1fbipcmtmk5q8mNaL4JiFi1LzBq+ShDA="
+  "androidx/compose/foundation#foundation-layout/1.11.0-alpha03": {
+   "module": "sha256-7AWphMqON6cb2YFr66Fiy2IiD1MSbJNaMTeHN/Jrl74=",
+   "pom": "sha256-WCXWRf5p15HwbwREGNLQDcTy+P2j4TXnejA21Q12h04="
   },
-  "androidx/compose/foundation#foundation/1.11.0-alpha01": {
-   "module": "sha256-4Au13WpA5FDipAwBtKA786oHVUAPZ9qZKla53zdtvFk=",
-   "pom": "sha256-Cn2ih4eCkbcr/ifsKttkcejMDO/M3iM++Y7pOLBLMlc="
+  "androidx/compose/foundation#foundation/1.11.0-alpha03": {
+   "module": "sha256-gqStMAzh3WCAbj7r4/uKMDVT1j4Zo2oXG2nlg9xRoz8=",
+   "pom": "sha256-onvQHUGXWijJcapohKX5XeMtH1R+HR7y4HLbBvnFdQQ="
   },
-  "androidx/compose/material#material-android/1.11.0-alpha01": {
-   "module": "sha256-1SsmmJLqLnYmyG+bOtmFue4KmmEjdmzhtZurBUyUS18=",
-   "pom": "sha256-wyc3KLLvtEz71j0ahDimhWsSZsVeKM2UQi8dNQEW0EI="
+  "androidx/compose/material#material-android/1.11.0-alpha03": {
+   "module": "sha256-9GY4NL48M8UGHRsJVhOmJxamTPMO5i/BQ8bm88h0PUg=",
+   "pom": "sha256-AnU8p1PhQM9EREhLKVpjDIsbExKG9+SIQQz+n6xddVE="
   },
   "androidx/compose/material#material-icons-core-android/1.7.6": {
    "module": "sha256-eietGojQmSEqfhomiis0BXeFUrAtAgvl8Gprn2o+yUI=",
@@ -164,89 +164,89 @@
    "module": "sha256-7NczNuE23rRe267g3qEPelSQHh54FcS9FicJeXmJN4M=",
    "pom": "sha256-rFSvA/qAXWNsC/pFi+Fqw1mL+7NtvsGA9loGGFA/o70="
   },
-  "androidx/compose/material#material-ripple-android/1.11.0-alpha01": {
-   "module": "sha256-9NMQziwKdTBJR8TOaBMjgI9dEdJJOXgxYQrYxDybiDg=",
-   "pom": "sha256-vfzps/wQzkQPpQK0slGdK7z6hK0turfQZ4kQpK28lUI="
+  "androidx/compose/material#material-ripple-android/1.11.0-alpha03": {
+   "module": "sha256-Ldw/+hSoyKF80axK50hWsE6H3OttsuhNozYubA7SdD0=",
+   "pom": "sha256-qG+jVHLEvOisPFIflVjxWVP4wf4FSXycElkszhRDevM="
   },
-  "androidx/compose/material#material-ripple/1.11.0-alpha01": {
-   "module": "sha256-saRZgeoouHscF/0+XESAPvuNaJX/xvjjeIws7zTenGk=",
-   "pom": "sha256-jy+X6cBHCQI2bm6605MUNLf2HiArHvKP9Fii2LfoIgM="
+  "androidx/compose/material#material-ripple/1.11.0-alpha03": {
+   "module": "sha256-sugubkeRVYpmWbwi+80psvXkfgmfUrRMobIKV1ndvR8=",
+   "pom": "sha256-Czu5JN+f836fzWFSHJd3s4LYQkzhct/AqqGdp64AAU0="
   },
-  "androidx/compose/material#material/1.11.0-alpha01": {
-   "module": "sha256-hVea887nxj/C3tM1FWn9DUpPXfmDyjxMuF+U7HyeFxo=",
-   "pom": "sha256-xHmGBwW0B40Gs2RSwcl/61R/vz8nmaciyvgsliaNGS0="
+  "androidx/compose/material#material/1.11.0-alpha03": {
+   "module": "sha256-Gn/Fv1ydmUGwnTVcSWwZFrttLRdwePGWl3Jp3OpAC9M=",
+   "pom": "sha256-IJ3Hv6BTWQjSAAgpTTSvM0y4GPYKs9yB4VygJ1e/PM4="
   },
-  "androidx/compose/material3#material3-android/1.5.0-alpha10": {
-   "module": "sha256-h0O/Y0xZ6llPrb5cOJSH7wlVunKhySm/fdahkK3yfD8=",
-   "pom": "sha256-HFIeFkBqu0CvXcT0o+Lus9UXCwpU6AEXYr2Q+7mbJeg="
+  "androidx/compose/material3#material3-android/1.5.0-alpha12": {
+   "module": "sha256-9sr038hawOwPKyuCLpCVql8/ECGNOnmbtAMyGmwl/nc=",
+   "pom": "sha256-sDDt5fu2Ng890BchSdbt43HJg08198KsX2Eoa/vIalc="
   },
-  "androidx/compose/material3#material3/1.5.0-alpha10": {
-   "module": "sha256-0IJfi0eMA5pdYPTwBCQpvV7Nkyx0pWHcnRJe5pUrlpU=",
-   "pom": "sha256-tAy8aDozUiFSzjQZpaTuraR/OwRq4hPJRjbKIN6c4rg="
+  "androidx/compose/material3#material3/1.5.0-alpha12": {
+   "module": "sha256-pOEzDkKsdPUme9E9rJ8105NZiFZFA0qi9rqp/dceFbo=",
+   "pom": "sha256-AMf4uoKMUR+qbyOqLsNP3BWFfBm6BKwhc+Z+5zMj1/s="
   },
-  "androidx/compose/runtime#runtime-android/1.11.0-alpha01": {
-   "module": "sha256-48s7zBaB2RpfNIHJ9rHWX5BI1jDc7YvgfZ0P5DHb9IU=",
-   "pom": "sha256-MI1qyntEDbgUNbrq8gHufr+jBKHs4KHazwCWFum/UhA="
+  "androidx/compose/runtime#runtime-android/1.11.0-alpha03": {
+   "module": "sha256-QAS7JvumGss4lqo0oKFYL+2/WauBQMwsysdJZC5aLVo=",
+   "pom": "sha256-WOnYOepGf4RPHPKZ1O8OD5XjDxo3X/GdeltXC5fLJnM="
   },
-  "androidx/compose/runtime#runtime-annotation-android/1.11.0-alpha01": {
-   "module": "sha256-/IeepSVyA8GtdqeuC62UFboL23qk5kqf5ms9uvpYZd0=",
-   "pom": "sha256-NZ9HyWUGDQnYkutH9OAMky3yAte0KUZbkS9YBPog1e0="
+  "androidx/compose/runtime#runtime-annotation-android/1.11.0-alpha03": {
+   "module": "sha256-AWXSF0wOyj+j0pI6Ulx0WDbyrI1NjJPDniIZOKJ1eCs=",
+   "pom": "sha256-mXD61z+lkoqK4rrdCmTG/oAkULyYVJycI92hxwIGPfI="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.11.0-alpha01": {
+  "androidx/compose/runtime#runtime-annotation-jvm/1.11.0-alpha03": {
    "jar": "sha256-+J3ai81zh20PwWVohEsr15RD7nymKBCHTSXH3Ko5S9Y=",
-   "module": "sha256-DMhlZA3o9aZ4k4JpQ9d2VElJsG1FkOLfZdBxW0/UmTI=",
-   "pom": "sha256-Q6o4C1X0QE1PpZr1ZfEOwGm5rIPONU2dbuf7KUlu2yU="
+   "module": "sha256-4C6LlxoUEiKbAE6+R79iXiLqOlkklVl7JBqphvgZ1sQ=",
+   "pom": "sha256-VAvOrRqyiBpEWgcvmfnmYlhmr+d7liIKTqA2oOwXyjo="
   },
-  "androidx/compose/runtime#runtime-annotation/1.11.0-alpha01": {
-   "jar": "sha256-XUzoJpn1AaDI4eZyZY8fgIlTTgaYm/JTvfqxHixzBZU=",
-   "module": "sha256-bUtT1TjgiziNze9p71CrMjVv5TY70jMzEBGspJvlYK0=",
-   "pom": "sha256-h93O5ebb02ODiCmWbpVpzoPAc0noPSeteWCHrou+6UE="
+  "androidx/compose/runtime#runtime-annotation/1.11.0-alpha03": {
+   "jar": "sha256-X7cr2oRcHymJ9+EOgWSsVU0WLcg5OJa1O57p9tN70V0=",
+   "module": "sha256-RQdGT0bJ5+D0x7+QogZOJFqvXco8iqhuAOVfiIqcCeM=",
+   "pom": "sha256-K7fHpdsXmjDcoS2CefWJ8JkijEwexR8nUJxA4Nsg5dE="
   },
-  "androidx/compose/runtime#runtime-desktop/1.11.0-alpha01": {
-   "jar": "sha256-AXB+Axbtkp2NIhyonFbJ98kJ1eFesQti7QmZffppuPU=",
-   "module": "sha256-fJAGWnEnNH8yVgIoY1hACfG3WiB5AHZJLuKNHJtfcCc=",
-   "pom": "sha256-oMuXvW8wWhW/aYmyqX9zQGd2urNGL8rGlmccfuHxzS0="
+  "androidx/compose/runtime#runtime-desktop/1.11.0-alpha03": {
+   "jar": "sha256-gAnNzxEDoQGOP+yHxOgKVE0Plyh5ChE2Ji+27cY8Wl4=",
+   "module": "sha256-W/J7Xn8f/EUmwD0pIIRrHWwY5mT15aQA4O15JEoQizU=",
+   "pom": "sha256-BMWnRZ61zhO9gnRtiiQclqUzdkUWXIx0OmRBCW6bghE="
   },
-  "androidx/compose/runtime#runtime-retain-android/1.11.0-alpha01": {
-   "module": "sha256-QD/k7KBLw9/y9TMogrUvqeTF3u0AOfuiSVbSrZsAzXc=",
-   "pom": "sha256-fdvWczC+A98H64tc7a8vk4CcYCQATlQKD/BPX+RYDZ0="
+  "androidx/compose/runtime#runtime-retain-android/1.11.0-alpha03": {
+   "module": "sha256-y7+/kIqVr8rinz9LQJHbjHT4LxtAOjoJtUtv7JWTbXA=",
+   "pom": "sha256-UI3eH5z2VjQrHHpwwFLY0hi4zLfM95y0lyfjh3OOM/8="
   },
-  "androidx/compose/runtime#runtime-retain-desktop/1.11.0-alpha01": {
-   "jar": "sha256-Rj7pwek9G5E0WL/syW0SijV0qAL0HIyXgdcyDDtV7Ys=",
-   "module": "sha256-c6HyFiOX2IgTM/cjAvnie57hJWmoPYFmU4ZhvVyjozo=",
-   "pom": "sha256-ptLtKzOjTE420RKgmV8rpkQP/9J0Hq/g0c0b39wSQvw="
+  "androidx/compose/runtime#runtime-retain-desktop/1.11.0-alpha03": {
+   "jar": "sha256-AgW/XwUYgjJMF/jgOKfFkvHKm5TfqyoPMAwSbHoDzUQ=",
+   "module": "sha256-ODsFgHezBMe0ec620p7MpbtwobRMRKwUDrlqiC7Ca5w=",
+   "pom": "sha256-K4UHxAcYez7Z6dJOP+uos91l9U7Cy1XGSYh44JJS2vw="
   },
-  "androidx/compose/runtime#runtime-retain/1.11.0-alpha01": {
-   "jar": "sha256-rxY11W6En8ruAC2dqeHeZsy3FULLodGWdkRBGU3BVEM=",
-   "module": "sha256-chOZtGSZmmCSTg2Xshhrp3BacWxvadGBC/4meq8Vs6U=",
-   "pom": "sha256-GEEJ40mYMXlXxVKLbUKeyBs8r+ut+HP0kiW0mgINTMA="
+  "androidx/compose/runtime#runtime-retain/1.11.0-alpha03": {
+   "jar": "sha256-eXb85gvFEnxTR4l8i29gEaY+aJrth2uO2NUZnGg3/do=",
+   "module": "sha256-ib2o4O8ziWluCBzPNap03d2Qs1w1eNZNbaI3VWUUwME=",
+   "pom": "sha256-1XqB8ZF6iNWgjz6QEKqlCyJY5ZYia71A9YwdriAvUx8="
   },
-  "androidx/compose/runtime#runtime-saveable-android/1.11.0-alpha01": {
-   "module": "sha256-/e1Tabq2V+60aKVXmpjENI7kC16aPDMhxK2CiB+7/Ls=",
-   "pom": "sha256-Uopn5tXuFPH95pFoyW7FrMrb/VG2sSYIKMCWXTVeuAA="
+  "androidx/compose/runtime#runtime-saveable-android/1.11.0-alpha03": {
+   "module": "sha256-hcIeG5Z7PERpXtAgrYfOCw6MMLSrLso0TkGREJfihws=",
+   "pom": "sha256-Lky9WhrpLk+qvQ4LA5KNesS4iUQA0Pfc7KobV9vorKc="
   },
   "androidx/compose/runtime#runtime-saveable-android/1.7.0": {
    "module": "sha256-FPU88sgBBcde61vxmQRDmtXfpDJ93ZRIKdy3KDraCWA=",
    "pom": "sha256-NB5w5ZLSQyjAvfAz9nk5Wz1r6Ps/T/hh2GBkvUrZw3E="
   },
-  "androidx/compose/runtime#runtime-saveable-desktop/1.11.0-alpha01": {
-   "jar": "sha256-7yTiTMjJw7mHEAf731ie2aquz5WXmma3SEgG+fDiTZE=",
-   "module": "sha256-Vjp9kQaAeqlrsehU7wgpxkmiseTYS0ykPYttxUPgkjk=",
-   "pom": "sha256-DuFti3Ev/O9BoTYKBxwiUSZuIu5BqUKUebXn0n87Iyk="
+  "androidx/compose/runtime#runtime-saveable-desktop/1.11.0-alpha03": {
+   "jar": "sha256-mKQOPLeVTLreM38yPt6yYBsRz22F9iXqkNbt1oegYWo=",
+   "module": "sha256-s5q8WghC/B5GYacZZzkiJyqbh6W7kDZatfw1ov9UJsQ=",
+   "pom": "sha256-kGaYW6c6K4WAYFHXSJpbZ6el67x6+Bkel/tE6s+k98o="
   },
-  "androidx/compose/runtime#runtime-saveable/1.11.0-alpha01": {
-   "jar": "sha256-+ivj7IPEsSm8t6mxXOH8sNHXYzTn7dt7jzXOmt97CBE=",
-   "module": "sha256-hBbdSFRwMBAbXazKwNDJ9PQOfAE8VTGfEs8ogMdNdmE=",
-   "pom": "sha256-IkKAzMHMfIZoA28Y1onRL7WxRPYFcE+D30caBP3kJ1Y="
+  "androidx/compose/runtime#runtime-saveable/1.11.0-alpha03": {
+   "jar": "sha256-tsbzy7D8Am+Wt/9C21CAzpBPf7aX+hm15BKlUP2+1g8=",
+   "module": "sha256-4swWXaKm/mobxKPTHohqENtFQaW6Py5oSyol68MJ/Ts=",
+   "pom": "sha256-Z4q4vjCeQiJWQFFPcAopkAtMm+qtCNUhXhbNoJj7meA="
   },
   "androidx/compose/runtime#runtime-saveable/1.7.0": {
    "module": "sha256-V096AtKqST7Zo0pfOFZyJm6XS77qNQMnRU6gCL3S7Zc=",
    "pom": "sha256-UG3TGS4UUkxsHClvNFl7hGoyZPqtF820AuHszCJNDko="
   },
-  "androidx/compose/runtime#runtime/1.11.0-alpha01": {
-   "jar": "sha256-n+xUo2/+U8IdcQtyCqHpEIdOfyWrDH5DOCBF9Y6TC+U=",
-   "module": "sha256-AZaPnAxYKTQJFFzmjLItQbBpmZFaqHzGAxmpOwPvmHQ=",
-   "pom": "sha256-0vPdxSpqf3+X15yFuYlBZsG5SzVL3mSyFcgJ0aoTnbk="
+  "androidx/compose/runtime#runtime/1.11.0-alpha03": {
+   "jar": "sha256-ZFiIBjUdkEIviMJYd0E43yAMmUR0rKo4Jwvw52sXKAI=",
+   "module": "sha256-jsteuP/Tn5Iq2Ek5ja2D9eJmFdaMjDFv3G+DvtYw6MY=",
+   "pom": "sha256-EHNLYq/mIvGF9L/6sx+SyF4kesaNKMb0aYQl3GZW60Y="
   },
   "androidx/compose/runtime#runtime/1.7.0": {
    "module": "sha256-e5NRsP9t+SdtAtQPEnZa5Vv1xt+4/430x338oTj7n8E=",
@@ -256,81 +256,81 @@
    "module": "sha256-sR6bZBtlR39obhm0mdqkNbr0INE7t56Y2wXsAYktsi4=",
    "pom": "sha256-0vrrNhehR8vOsH6B2tI8+wHi/QiJ3hO5kJWQChpe030="
   },
-  "androidx/compose/ui#ui-android/1.11.0-alpha01": {
-   "module": "sha256-pgiRY16uyCJ8OGNzZR/Y3BcWOUhCFAS/Oovphh4oYhg=",
-   "pom": "sha256-GmegWG2wZyu/ULSPmjwvo4xcTwzEf7Fp38ay9n+ThXA="
+  "androidx/compose/ui#ui-android/1.11.0-alpha03": {
+   "module": "sha256-65ckKZpw5gTp3RAznlHuxRQ/kAlcbGzkEuvxKPmNLEQ=",
+   "pom": "sha256-JP0mfpnBMNsDUD7DNMsV7XyhZmbybnnubDJzUQA3ZK0="
   },
-  "androidx/compose/ui#ui-geometry-android/1.11.0-alpha01": {
-   "module": "sha256-u7KcdaFaKncXEsU7qrH2EnIz012K3ojXcnJ91prVOSA=",
-   "pom": "sha256-ItYm0VJZ/30Aqj7BfW/2W+vQEGjQiizfM7/gv5+2rT8="
+  "androidx/compose/ui#ui-geometry-android/1.11.0-alpha03": {
+   "module": "sha256-vQhx8IQqp+bW0cPHheh06LKVmvGFFV86yLDh6zMIi+0=",
+   "pom": "sha256-squIRNxvkwzuyfYC/e/RtPG5ii/2pHe7Bx5U4VftfiI="
   },
   "androidx/compose/ui#ui-geometry/1.0.1": {
    "module": "sha256-4v6ktWj/k+NAvEsYyKPCqbr98+EhDZ7TADbB2YiL42k=",
    "pom": "sha256-a8eueqmlaUSxbzq4pWXDMtMHt5ZHH2wPUepXvtq7wgg="
   },
-  "androidx/compose/ui#ui-geometry/1.11.0-alpha01": {
-   "module": "sha256-cJHla91+1MYg8sOLNGv0r6fVR8EtV30sQ0NWPr0Ipko=",
-   "pom": "sha256-vxLLfdYpzzd9s/qEQEUD13uEQTjRlh/dzVAhWW3F6hA="
+  "androidx/compose/ui#ui-geometry/1.11.0-alpha03": {
+   "module": "sha256-jYMvcP6L/GvgAX+S5ykH01Fka8OIv+sv40pvL0dHWx8=",
+   "pom": "sha256-D1ZTSDKNfkuwA9Q547MozSkpi4AgECbnffxt8gvOEPQ="
   },
-  "androidx/compose/ui#ui-graphics-android/1.11.0-alpha01": {
-   "module": "sha256-jfYSLV8BXwsejTBXDBuA+QsLpJ7A383ef7NPQH5OXr0=",
-   "pom": "sha256-+sX8viMZVHFDsybQqmiKlinWLBQ+kBjz5ztiELM+3l4="
+  "androidx/compose/ui#ui-graphics-android/1.11.0-alpha03": {
+   "module": "sha256-EpuZu+PMKxyYOzS3S5lcRudxn1H31LdohPNGg2ha1dc=",
+   "pom": "sha256-uBpa1P5tTWn4aMm8DOO89xVB8AnVS7kF/nCEXlIw2mY="
   },
   "androidx/compose/ui#ui-graphics/1.0.1": {
    "module": "sha256-rZzkDe7HIbiYjEOrhH2APQC+6Ixnz8g43uVlaR8125U=",
    "pom": "sha256-GONZWSUbahn/IUhSZDDJtpPpDm2Zv6ebCEm9lJ1e5VY="
   },
-  "androidx/compose/ui#ui-graphics/1.11.0-alpha01": {
-   "module": "sha256-uyjydaynl5EOEqyhP4Topu/S3xuTHcJ+yccjTTaxOC4=",
-   "pom": "sha256-VVw+fGtkwZ3MP1oVOcvsw6xKsdVwj8cOXf2DRyU9nqo="
+  "androidx/compose/ui#ui-graphics/1.11.0-alpha03": {
+   "module": "sha256-WBFyNHafLc6RDKybcRNwKbJBJ7uGHlhTx/z/ZNfRnMo=",
+   "pom": "sha256-DTZ/e/VdQPWNJj/GDi3ASD/oGs6396XJ4NaQdUlV3qE="
   },
-  "androidx/compose/ui#ui-text-android/1.11.0-alpha01": {
-   "module": "sha256-s+UWB+/pqOAWSYM5PW4MIU+V3IoXluGibMPHU2MxK2g=",
-   "pom": "sha256-3X5XbIoq1Zomy98uFIFYMDqAj6p/55nkj75JPSqgDnQ="
+  "androidx/compose/ui#ui-text-android/1.11.0-alpha03": {
+   "module": "sha256-TfwYX1QyEG0zNivkiaVaUAwEVcTiG2g/ArD+PZJ8V5Y=",
+   "pom": "sha256-5NuTNSgisk+JhKfo8r1fRXrXw6G3LFDCAky5Q7LN/uE="
   },
   "androidx/compose/ui#ui-text/1.0.1": {
    "module": "sha256-Q6HslNPOzF870g8cU1UasDoLpyivGHGnS/I5xBh5Xxs=",
    "pom": "sha256-sclCzOWe1DTUcgZ7yUk4f7XLxgJ/dAsCWQzrjggKgbw="
   },
-  "androidx/compose/ui#ui-text/1.11.0-alpha01": {
-   "module": "sha256-PLBhoRaZG317ktJzb1pkss80GgPjGiRyn+2ZGA3keC0=",
-   "pom": "sha256-SSeBP5mRMoWvpI46X7eSRZ4PvZmJVRRMv5Ky+cUzPKQ="
+  "androidx/compose/ui#ui-text/1.11.0-alpha03": {
+   "module": "sha256-080ZxOdrqmNWt/SbhtUmc0qDY3mQ1F4ekPqa60oZIdQ=",
+   "pom": "sha256-UwnfViF+J0IJGN7KRnd7aJYnt8xRaWzopKYC13/S5+4="
   },
-  "androidx/compose/ui#ui-tooling-preview-android/1.11.0-alpha01": {
-   "module": "sha256-oehfDBjTowMavCLyKztI5DP4WgN62L52X9/5WFpYF0I=",
-   "pom": "sha256-B18Meh6BhyktA2dqoD0eWP6PXgi9PiRPl8GicXYwqxw="
+  "androidx/compose/ui#ui-tooling-preview-android/1.11.0-alpha03": {
+   "module": "sha256-KMi32Yc3J7aAbzvqGw8GHUQsyXgLqiNni7D2iQXDMnk=",
+   "pom": "sha256-BpSWGt8Kc/vjnaN/j76idZFO1KnpSUlfl30uUhGXU0M="
   },
-  "androidx/compose/ui#ui-tooling-preview/1.11.0-alpha01": {
-   "module": "sha256-+t09kG8qgFP37vh5122hE+Sp9bfrL1OxpzPxFF/CxHU=",
-   "pom": "sha256-lpWOQOW0rjbG+e6J8oB/302R9NikDhkx+V3dqOY5O3Q="
+  "androidx/compose/ui#ui-tooling-preview/1.11.0-alpha03": {
+   "module": "sha256-Q1Diw33X4ME8JmDrUX40nFzjQ6vXctJy4ombvRI79/0=",
+   "pom": "sha256-9g2o9L76qT0Yazjr1pJi+67a/z8Z4tt5K284yvDrp0I="
   },
-  "androidx/compose/ui#ui-unit-android/1.11.0-alpha01": {
-   "module": "sha256-4dEmbeIB1sipYABgRmh/+d9+Dybwqg1ADX0CRJWSTGs=",
-   "pom": "sha256-C0i6yYvS50SBY9Fg7aQJE7L9xdQi8kSNNpyo1Pzij7Q="
+  "androidx/compose/ui#ui-unit-android/1.11.0-alpha03": {
+   "module": "sha256-wWXLhgSyYGSqncrSk6rAAXVclY/v7qM6LXfqaa83WLk=",
+   "pom": "sha256-e0elY3wTE9hyvYmT40XPQwmsHxIpkJRoM81wfqm5DU0="
   },
   "androidx/compose/ui#ui-unit/1.0.1": {
    "module": "sha256-PbEuW0fW9tqR7Ub+uQL+URKCyEbk7xr/u5FHefprEII=",
    "pom": "sha256-jrCYEDVgGvGhTFv4p/Ae99S0702VciEhxhF/o9CO7lk="
   },
-  "androidx/compose/ui#ui-unit/1.11.0-alpha01": {
-   "module": "sha256-qJdYyUlYQl6Wjtny2fG9K+lR9PqT3i072d9oC6B+Am4=",
-   "pom": "sha256-fGtNKwFdWw4WtGu08w9fPbycv7ERzziIxF0UGf2YINs="
+  "androidx/compose/ui#ui-unit/1.11.0-alpha03": {
+   "module": "sha256-yYZPE7oPbxsugOcMm86iWicnHZWU0ooxSu7it05488I=",
+   "pom": "sha256-rbwCyFmnuVORMBA+6zhc0Oy79LjYP8s7qSOb7ZNV6Mo="
   },
-  "androidx/compose/ui#ui-util-android/1.11.0-alpha01": {
-   "module": "sha256-aAPm1eSr77fvnvfHvBOuJKGDaO3nVbpA/TOfb3ihdf4=",
-   "pom": "sha256-aAIsjy5oRIbk8W+1TKgyHnlCn8nK+ACDUkpXZweRiYo="
+  "androidx/compose/ui#ui-util-android/1.11.0-alpha03": {
+   "module": "sha256-iEm8wLOcSIjnA/xik6ptJfTtQ6QRwfeQSCVSt9nTp/k=",
+   "pom": "sha256-DdxS+xmls12r/92wQR3SvVOAr8daA7kiVxDHq5aspyY="
   },
-  "androidx/compose/ui#ui-util/1.11.0-alpha01": {
-   "module": "sha256-FqS5bHnISwSF5tezGrNTdruVDcDtj0Ltf6TWI7JCt3Q=",
-   "pom": "sha256-GjNpFpfsR2wwfsVoz8bubbUdlah89O5wb9DqBGPs3Ik="
+  "androidx/compose/ui#ui-util/1.11.0-alpha03": {
+   "module": "sha256-w1Vh0bhvwl8nJf/iR2gl10oV9L6OwEsUsn2RH4yloaQ=",
+   "pom": "sha256-J7QMxgJ1SrL148i40glo7nwvIsDj5FwG5mYVgT697BY="
   },
   "androidx/compose/ui#ui/1.0.1": {
    "module": "sha256-VwMaasm2DltWeS6/XN5uFoEv9WbtkZDL0YiwC0bBN3k=",
    "pom": "sha256-IfZaw0n3m8YNhGbQ64DNBj8YUvRMrKShyfN8GandvWY="
   },
-  "androidx/compose/ui#ui/1.11.0-alpha01": {
-   "module": "sha256-2lJCLh3yAWTQH7EeBdi7KtLOLmtK4b3bEQpjGZk2Sws=",
-   "pom": "sha256-SyMyIMs5TwVqebk1wcguu1/45txyD4Z3sl9BwJ2OLGY="
+  "androidx/compose/ui#ui/1.11.0-alpha03": {
+   "module": "sha256-WAv6/saodXHWvI7oZdXWvxpowb67163kAh4I2TtU3Uc=",
+   "pom": "sha256-UVuklXGpoP2RS9az1LLvzM44EoqgIWZqSJpynOSQk70="
   },
   "androidx/core#core-google-shortcuts/1.1.0": {
    "module": "sha256-UOPdyUI2kQ5hRYijrCmm/XZbg526DMWDmkmNMYKX+I8=",
@@ -563,17 +563,17 @@
   "androidx/localbroadcastmanager#localbroadcastmanager/1.0.0": {
    "pom": "sha256-oAAEH1ofeSg8UXXhu2DPNoN4D0Acap00++l1ElP6b/k="
   },
-  "androidx/navigationevent#navigationevent-android/1.0.1": {
-   "module": "sha256-MM1uvecTRhLJOL6KyKG7UPyGiraQCjCegi1etXdHP20=",
-   "pom": "sha256-45CQfgZe+MNCy4izl06lcnLYIhJNxF0zufp5R8SJ5Q0="
+  "androidx/navigationevent#navigationevent-android/1.0.2": {
+   "module": "sha256-Qn0tBgZVTxADC8iYbujj7NufkKeZ91x9gPF8NHho9VQ=",
+   "pom": "sha256-6hyPWTuUdy1qlTr2o3NGkO+Si99B9jhcPt4LLK52N9M="
   },
-  "androidx/navigationevent#navigationevent-compose-android/1.0.1": {
-   "module": "sha256-SBG714SXiBiftTi6xFePvdTXdCQiHsu+bAyqwSU7dqk=",
-   "pom": "sha256-OQziKphXlHvIvoJ6tmaTAa5jDGe+utDdu/9uoC2sU+g="
+  "androidx/navigationevent#navigationevent-compose-android/1.0.2": {
+   "module": "sha256-ssDJOJFE5mGsDnMvsm2h94KhXWuldauLEcchp9gdgaI=",
+   "pom": "sha256-H4gPrcx30oHrscvKmn1M8kLYGomv0zT+67TUMTWzJsU="
   },
-  "androidx/navigationevent#navigationevent-compose/1.0.1": {
-   "module": "sha256-KALUd6Dw9CZ9+voyMRd2gsasxDouET6vN7hgAqHFwRc=",
-   "pom": "sha256-zIkB0X4mBgv69cACJvAMqesF5dOpBlpifyPq30OU0B0="
+  "androidx/navigationevent#navigationevent-compose/1.0.2": {
+   "module": "sha256-pEsV/ji2lKgbMxfiXuIE6k/Ouo+fg+uEKgmkvu+PKZg=",
+   "pom": "sha256-ClhMslr+DeELit6aDVFPevU6JGnzIwCnYprOFgY44wg="
   },
   "androidx/navigationevent#navigationevent-desktop/1.0.0-rc01": {
    "jar": "sha256-goOJbYf20+Id1bEnhebHyjt/FcvE0DkbIK0j5UtSBRU=",
@@ -584,10 +584,10 @@
    "module": "sha256-hJVBipgbbhZIw0zk3MGetdlJBh3zOSc5WpBYZJyeAog=",
    "pom": "sha256-uKIgBLAycoS5/Dw4frFUq1aN7VWDlXftJBkapPmDztk="
   },
-  "androidx/navigationevent#navigationevent/1.0.1": {
+  "androidx/navigationevent#navigationevent/1.0.2": {
    "jar": "sha256-PXBoRNxJYGyxqjzX1rJ/R/GA38TG1Le4DqR4/4jcvZM=",
-   "module": "sha256-NrRI1xJsSW2bEryrKNzWguxI7IP6x+VizS5LZSeB7xE=",
-   "pom": "sha256-h9uD3BBM9BeKnov3Wy44nbkXa1iDoTuNeiqEEGkG99k="
+   "module": "sha256-hA2TsFuCeQbhZfcXoDeKDszN6z4NEUkOoU1atbEIJic=",
+   "pom": "sha256-GwQqB6oi1U8GaFw38JPepPJtnvrlsgEDlLDGWE6IgUM="
   },
   "androidx/print#print/1.0.0": {
    "pom": "sha256-YkgsBZSEG+4ku5lqu2y3syCmo7d9yp8KC6T+O+VTCqc="
@@ -1101,8 +1101,8 @@
    "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
    "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.3.4": {
-   "pom": "sha256-5q1aqJMEwGwpBwpX+G2/4crk6/Jgq6TfqM0jB3dSlXg="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.3.5": {
+   "pom": "sha256-6zHCk1pgbpppADJCiD+/U2SclHxa4orGy6g+JvsMNRA="
   },
   "com/google/errorprone#error_prone_annotations/2.27.0": {
    "jar": "sha256-JMkjNyxY410LnxagKJKbua7cd1IYZ8J08r0HNd9bofU=",
@@ -1134,8 +1134,8 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.11.0-alpha01": {
-   "pom": "sha256-RSoZkV86EWHuFuwIgnYnulH4/5+Qo+j5iwf6mP7uxb8="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.11.0-alpha02": {
+   "pom": "sha256-MU2vfNXg5KBkAF+cfuVA2xRoE9ywWMiBM4tHjynNKLw="
   },
   "org/jetbrains/kotlin#abi-tools-api/2.2.21": {
    "jar": "sha256-I5kB8xfBibS0zIvF6WaUPcGeOSWVOeZouqXX7xjrkWo=",
@@ -1576,30 +1576,35 @@
    "jar": "sha256-8d0j+K40qOkTZnI5kerQ1kmdGj6RY85VDCALAtdqhys=",
    "pom": "sha256-JlupWajhPDoGEz8EtTkWnBAY2v/U0z9TxFOrTLOG9XA="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.3.4": {
-   "pom": "sha256-5q1aqJMEwGwpBwpX+G2/4crk6/Jgq6TfqM0jB3dSlXg="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.3.5": {
+   "pom": "sha256-6zHCk1pgbpppADJCiD+/U2SclHxa4orGy6g+JvsMNRA="
   },
-  "com/google/devtools/ksp#symbol-processing-aa-embeddable/2.3.4": {
-   "jar": "sha256-fBgymdBy+aeXWFx1r6jI2tT5LYt9lhIyyWo4QPfR24E=",
-   "pom": "sha256-/aTXENrHut7eJx8lxeMGU45keskeEUM3QhJBbCbVw8g="
+  "com/google/devtools/ksp#symbol-processing-aa-embeddable/2.3.5": {
+   "jar": "sha256-V1z6wqb00KtiLrbH5HPU0Z9YexHoeHM+uDpLD9/xtnk=",
+   "pom": "sha256-sNRWU0K1ZPuSXqED3cF9xDGarbh48sZ7DeWU5kQu3jU="
   },
   "com/google/devtools/ksp#symbol-processing-api/2.3.4": {
    "jar": "sha256-ogZEVp7MAUZ9Pv5Pi5eHqHGc4n7RK2o0da4dgr+xag4=",
    "module": "sha256-CeHgekumVOL2LGcXt5q6UBzRwss5Y4mYBHk8hSZXRcA=",
    "pom": "sha256-i2CIr7LQAKVuOyzUNR7Bd8yCySDeOAshZye6ImIsSh8="
   },
-  "com/google/devtools/ksp#symbol-processing-common-deps/2.3.4": {
+  "com/google/devtools/ksp#symbol-processing-api/2.3.5": {
+   "jar": "sha256-ogZEVp7MAUZ9Pv5Pi5eHqHGc4n7RK2o0da4dgr+xag4=",
+   "module": "sha256-LLOemUDUIF0GGk0zCJ0FkPytXQNQ6T3CNxOd4LrlgrY=",
+   "pom": "sha256-1TuhIleJh3IPAuRJb2VVOjrAhi6Yfo/TPKt2fnaGZfA="
+  },
+  "com/google/devtools/ksp#symbol-processing-common-deps/2.3.5": {
    "jar": "sha256-YY22G1qnU4OO+G5ybnPzWb6MKbbNRn42hxvBfqhnNdA=",
-   "module": "sha256-4ui18pwyYied8RhQwA3Y7qZ5VGmrDrh48TpP5iASBHE=",
-   "pom": "sha256-D1026RIIPU4Ih2EbOkxdRNJKNRylWMprcztSzy3mzQM="
+   "module": "sha256-Sc7EWjxSMV0J9pMIDp+Me05Eg16Tlg1rxC+Hi5gyrTg=",
+   "pom": "sha256-KrbIwowFjErZJVkoIb7UAtcqyO2Hd8JPx4uNRsIKf7A="
   },
-  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.3.4": {
-   "jar": "sha256-EUAFlhEAHWHWv6iNm26eFZpvk5eXLBiDunWjag/RiYs=",
-   "module": "sha256-ZNxa9DCsnHuM2Dk1jnxsYV0Sb3l3Z9WuTFT5bYdV1Nw=",
-   "pom": "sha256-wTexjcryswzt0whrGQ0ttWv7kk3fSRq+xABoX6kT5kk="
+  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.3.5": {
+   "jar": "sha256-Q8cnGGSR7pSCsFkBNNa1pPzMQdhYq8gELc84+2to2yo=",
+   "module": "sha256-3T5ygkMhkqDGNFm/oG5zfqmWdqnO/MK/MMPfQfuMUGU=",
+   "pom": "sha256-dp/pMzxQy0Xrif/G8exXD/JiUXHi0IJqkNYirMZnc5w="
   },
-  "com/google/devtools/ksp#symbol-processing/2.3.4": {
-   "pom": "sha256-aca5FnrBekZ5p2QL7buycogKvU9/6o3Bab+42yyravA="
+  "com/google/devtools/ksp#symbol-processing/2.3.5": {
+   "pom": "sha256-dXf0aXXXoV6rcr2Ab4TzPLgRUZFMfM93f7oE/SYreOg="
   },
   "com/google/errorprone#error_prone_annotations/2.11.0": {
    "pom": "sha256-AmHKAfLS6awq4uznXULFYyOzhfspS2vJQ/Yu9Okt3wg="
@@ -2196,11 +2201,28 @@
    "module": "sha256-4CIocRU3cyeBEx4o2ej7ixD2GWoFDEFv8gtWdlJMows=",
    "pom": "sha256-U8IQKP+BBqdUQbw8bdnlefd9qCRaOhcqNrwdPIpJxR4="
   },
+  "io/github/kdroidfilter#composenativetray-jvm/1.0.4": {
+   "jar": "sha256-fdOyU44yQJNkB3uTfxu3mNtuTSuMBD5r2Tgrkyt4MKw=",
+   "module": "sha256-0Ci0XdOeEeQxL8FxTuAfkOfDb5ZMwJoGiS+w5UatadI=",
+   "pom": "sha256-vHzn67Kgc0N3qXrSU0SJ+auF/Nr2ZGhOi4mILWLgY4E="
+  },
+  "io/github/kdroidfilter#composenativetray/1.0.4": {
+   "module": "sha256-wV5MA8ZRl2xvpei7zdYz9r7OrRzbiWF3J4TIaei8UfU=",
+   "pom": "sha256-b2n68NsqCaMFti8TRSWd4R709iEd60cTlww0Lbm9eWw="
+  },
+  "io/github/kdroidfilter#platformtools.core-jvm/0.7.1": {
+   "module": "sha256-ulIw0F9s54bJijOELWtyu4ybc7gxFUdETgIA44wDfMQ=",
+   "pom": "sha256-Ft4YP/Nw8ZAHYDeeJRi6Yx0PZyGCXk0YH7KEx9cFE3c="
+  },
   "io/github/kdroidfilter#platformtools.core-jvm/0.7.4": {
    "jar": "sha256-2YH0dLp7Lk9ymfCt8cfQVF1Tx/BxbqXh2uFTqQPuWBc=",
    "module": "sha256-535ga1GLa78jQxCAOnWJEaXpFbFScK36cQOklaO52mw=",
    "pom": "sha256-MID9+r/i4uOuh2rvK7EUJgbi3KDZRaYKD2uT0fengU0="
   },
+  "io/github/kdroidfilter#platformtools.core/0.7.1": {
+   "module": "sha256-ycvngLvcKTECE6bP7gC3hZZElLlpQjhZ5FkEQkjY6yc=",
+   "pom": "sha256-IdjOaKJZ0RWaCVLV9RpQAXcomx9ppANGWxrE7a8shgo="
+  },
   "io/github/kdroidfilter#platformtools.core/0.7.4": {
    "jar": "sha256-reaoCgAWiypY8gdevCv+myB3p4MqZbg7zJjnmcLz+68=",
    "module": "sha256-BnBl7qWfisbpZ4lo6j23VKVCxmzo7apZntzt0eF93tk=",
@@ -2819,107 +2841,107 @@
    "module": "sha256-5Z+aDYcs4zt44W18XqY2lgRuYXKTSozo1Cdyawd5GTQ=",
    "pom": "sha256-+01/UV0FOzQ9G+gAao4Ehw3SFbi1L89/DJvIv+7WgMY="
   },
-  "org/jetbrains/compose#compose-gradle-plugin/1.11.0-alpha01": {
-   "jar": "sha256-/GPmlVeWs4+rorx1z/26T1VHNLgNE8VoMVuzIJCYbUw=",
-   "module": "sha256-SDqZTgls18F0rr6lpFaiFxnmg8ttXEDkKnLEVG0sOyU=",
-   "pom": "sha256-poVXHglvnnM7DAzdArDe1MVUOG35hvTs5DIx1Bz8hhA="
-  },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.11.0-alpha01": {
-   "jar": "sha256-8hP9OdeUNzC+pmM9gcKzVljopdMxfk6VeSJ4eivDkhM=",
-   "module": "sha256-Cjejqkik6crJERbX0YAj5Qv8IK0ly9Vs0dF16bkTkXE=",
-   "pom": "sha256-jh8YAMVpHc1Bs9W5lEx1DFOImgeRCNn0IrAx6toYwsQ="
-  },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.11.0-alpha01": {
-   "pom": "sha256-lRiX1AecAikQivvWay3HTkuCsKwuJ9o/25Fnp2/C4Mg="
-  },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.11.0-alpha01": {
-   "jar": "sha256-ncJqdKBZXZrXAoSeL0sRP4Oj5Xk4TE+FNT4pjWgIQfU=",
-   "module": "sha256-wR2nWR0DhlMhJjC6C6Xlq4f3zNTAofOF/uX3P07uLEg=",
-   "pom": "sha256-5XA89GQ+4NQoXkeMAiSi8i0CIb7TJyRbHO4cuD/QHp0="
-  },
-  "org/jetbrains/compose/animation#animation-core/1.11.0-alpha01": {
-   "jar": "sha256-YlqY7eDXEHzYsrJXowWzY2aI9BDTQj2Nd76OvKCKcgE=",
-   "module": "sha256-Kg6caIjwAXO9Ttw/uDOAFRnYwFuTr1MTu8nupD3iCKI=",
-   "pom": "sha256-lie3xvDQ7T3NMOZ6Wh8A4TCLakCxL7iawj3m3dg51GY="
-  },
-  "org/jetbrains/compose/animation#animation-desktop/1.11.0-alpha01": {
-   "jar": "sha256-XFea4+FKF5rk2aqp+R4RV8FjxHFnKMjiS/t/IoF0qd8=",
-   "module": "sha256-S1QYYFbp2m0+Y1yI7rt6O9B/EHkUP7vdzUQulezgDRo=",
-   "pom": "sha256-oFkv3vc3LcYWD7Qi9vCFZRH2znKuaLMXGblocZ/Iumw="
-  },
-  "org/jetbrains/compose/animation#animation/1.11.0-alpha01": {
-   "jar": "sha256-JEboZEL36nNcZba2FmqJ1KhKioUL2vgwxPdEzHXbl3g=",
-   "module": "sha256-e5GLHjDG7ncL0ipA98npMRJcX7bRwLyGU/TRsVLQ/JE=",
-   "pom": "sha256-DkhFzvKJUKxLI8uOuHmk8UgbIjU7xmw3z6z1ILhdo5c="
-  },
-  "org/jetbrains/compose/annotation-internal#annotation/1.11.0-alpha01": {
-   "jar": "sha256-6o74Dj9D8P9r/jZxRGjkP9WMp6Sb8BVU53X2FxEqfy8=",
-   "module": "sha256-Hem+/RzUubddYO7xAQclWe0hlAIgzg+ErAtslfzuqM8=",
-   "pom": "sha256-kyL2D8EzyzOtopKh66ENLcPNnUMwh+lyo8Cb3Hkqr48="
-  },
-  "org/jetbrains/compose/collection-internal#collection/1.11.0-alpha01": {
-   "jar": "sha256-Hhtt/IjLu7CvqDxsbM34EJ/6SjybKeGA14qSA+2IulI=",
-   "module": "sha256-bINf9u0O+3PtdalmcYRmcEPnIlOIFsrePSfqbClfQJM=",
-   "pom": "sha256-nGJ8mwdyjMDfjoeLMXgjvA/VfPByX6HaxWRELtsDQCE="
-  },
-  "org/jetbrains/compose/components#components-resources-android/1.11.0-alpha01": {
-   "module": "sha256-zm13zgD3qW0MvELxXNzzKy+FJrfyrk9iyFLYIyfWYM4=",
-   "pom": "sha256-1R9pu+C6srY7NBjhcQUAPhUgBCjd3RjtlDDE7+LcLCw="
-  },
-  "org/jetbrains/compose/components#components-resources-desktop/1.11.0-alpha01": {
-   "jar": "sha256-elPKIE+Hzbr2PMJo0Sr1Ose5kQUZkXoWeohLOPxQVZ4=",
-   "module": "sha256-LjKoZDyjMxRQi66T4O+GfKWgncs7XAy39MdVil004ts=",
-   "pom": "sha256-YH+qLLVdOx8cW+81p7pIviEincZgsKzFmhFHwBIKvmU="
-  },
-  "org/jetbrains/compose/components#components-resources/1.11.0-alpha01": {
-   "jar": "sha256-fS8C1ezIZbjJuBzDAm20wLoszxgMG+aESJblZYEEW5o=",
-   "module": "sha256-Rluzab2w0693yrT+JGrNy27x2ailXTv4jmiANpKdq50=",
-   "pom": "sha256-pxbc+Z78W7UTv9ysfdESRiYJIvt9HaMVYI9fTKIZf90="
-  },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.0-alpha01": {
-   "pom": "sha256-6zX+48k4TPMPkLXD9sUaD4/91uwxfulpVFvX7q13mUA="
+  "org/jetbrains/compose#compose-gradle-plugin/1.11.0-alpha02": {
+   "jar": "sha256-bPrrgGIf40G6et88thJUOO7hVUc8tJoQhG2pgGjjzLI=",
+   "module": "sha256-3vFAUnJMfh34NitxEsV3xLX8B/sOxrBZNTZ97m65nr8=",
+   "pom": "sha256-SoEkH2hy9NEcMj1VVXxqmm8hsCXItqXH6kbvcHooX5U="
+  },
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.11.0-alpha02": {
+   "jar": "sha256-SJ5dxY8cu+GCdv4T+zeg86zLIFQSFChMxQMxoyZYh84=",
+   "module": "sha256-cfdyqLbsaWmxN86P07veDQimNSWk+JUL83QvZ4nCEHU=",
+   "pom": "sha256-Tn13xM8D9zdHM5grKdLcsdfXKISSdIpbqFPNBCxP4h0="
+  },
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.11.0-alpha02": {
+   "pom": "sha256-i3B+g3V2Ilv2R8OgfG15a5GL1G/PfmasO9ayaV4UvKk="
+  },
+  "org/jetbrains/compose/animation#animation-core-desktop/1.11.0-alpha02": {
+   "jar": "sha256-QXRugfMgmj/B5/25zySiC4bKlvYHw2NYlEKV0pXEQE4=",
+   "module": "sha256-f0TogsjVgN7PkH2Az67h/rlJs3R7+Io5KPGRAK5FiF0=",
+   "pom": "sha256-peuhw2RNBSS6TdZucuD7IFE8bSNPYEPUOU/NR28WyNA="
+  },
+  "org/jetbrains/compose/animation#animation-core/1.11.0-alpha02": {
+   "jar": "sha256-jyeBkT7IU2R25GzcOBGC1qAnrIDAGY7vGoEYs+v4wIc=",
+   "module": "sha256-kh6FQHxANZ+APDxrxvP7AjXM9+HWJ17Ge1+wa9lebvY=",
+   "pom": "sha256-w1z8fEeysc3yZM1KOaWwO0gGHFKttgahZ5mprtLjuyI="
+  },
+  "org/jetbrains/compose/animation#animation-desktop/1.11.0-alpha02": {
+   "jar": "sha256-VvZeSnkhUZbTwzPKcSYezbzy/+70zcS9LuHuy7wZomg=",
+   "module": "sha256-nnumctfY5IJhD2S8wPjtoI9zBxajffEVZzt/3nDPyHQ=",
+   "pom": "sha256-D6WPiuNakYPP/XTjVYjL/vK2/UcKeuogQX0YMl0D2Jg="
+  },
+  "org/jetbrains/compose/animation#animation/1.11.0-alpha02": {
+   "jar": "sha256-R1+ISL30cFKWeMvvDC9Em6FciWh79DwldpIQ8gZzrFQ=",
+   "module": "sha256-x8EzOOoQM/kFoywYO6WpA9ef9Qp2S4KhxMXxdDdAEO0=",
+   "pom": "sha256-OyJA9F54KswL+PXLuSc+8OtRTOOD+cXzpXZakzssWn0="
+  },
+  "org/jetbrains/compose/annotation-internal#annotation/1.11.0-alpha02": {
+   "jar": "sha256-W5d4D16GuXccYieOq7lRLw+EImViqRoQGHScvgZUAvM=",
+   "module": "sha256-d1XT/baIGiMsJQaysgeJaYETs8h1F+Bb4FLUrgtIFbU=",
+   "pom": "sha256-Kq1QWsshQXVpcsxcLe0hnHVkcFGE9G/dzVF/dh+24E0="
+  },
+  "org/jetbrains/compose/collection-internal#collection/1.11.0-alpha02": {
+   "jar": "sha256-6vHKDBKzevWbJ3RdX2qCOv6N2M9WwWZEri2UGfTIsbg=",
+   "module": "sha256-evtwaKHtIoT2QMf5lYteJ2VbwbxkoJflslgfNFaNuQc=",
+   "pom": "sha256-A4IxewhBnYh5ESe9AZy8j4B8eJx74QHuwbktIlUFtmU="
+  },
+  "org/jetbrains/compose/components#components-resources-android/1.11.0-alpha02": {
+   "module": "sha256-eMbKIxXZyn7J04Li+uuXnaJdOH0HuEW53M0wlwTvVrQ=",
+   "pom": "sha256-4AXSqpTwoRPCWPHHtbUEjasjEd+PCMKL764Nr6Ild6I="
+  },
+  "org/jetbrains/compose/components#components-resources-desktop/1.11.0-alpha02": {
+   "jar": "sha256-vMW7KvZGH9W+CdHh8e/qZqa2Lm6YlOlULFP5pR8OfQY=",
+   "module": "sha256-nosw+lwpnecaGLzVk6mfgcwy8zLPNgANCmCVJGpRRUE=",
+   "pom": "sha256-mDSMfQRUrOh5unhaRIATY7hn6DiOgJt9sngXBW8Uc84="
+  },
+  "org/jetbrains/compose/components#components-resources/1.11.0-alpha02": {
+   "jar": "sha256-l0640hW4pKrOZwkdYrYyRH5nIWVoINod++sX32KiWiQ=",
+   "module": "sha256-a3LxJIm6X6njDGqyebYoMKlioD6wpzldxiplXLwuGRY=",
+   "pom": "sha256-rNQjErxX+vDvaKRzB5Vg01czlVulyWDTzTLBRuHE7jA="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.0-alpha02": {
+   "pom": "sha256-MlCvSHntvR/QXLVmajuaZH3CcApw5srsmN52d6hUpfw="
   },
   "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.8.2": {
    "pom": "sha256-S290UtIXCU0UQhfHocanMKEPZ2oLfu/nhdcmMuotNMQ="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.11.0-alpha01": {
+  "org/jetbrains/compose/desktop#desktop-jvm/1.11.0-alpha02": {
    "jar": "sha256-4uLpZyo2ddh4wjrmtc3e5KNp3ud3SSQ7SfExCWeT6ek=",
-   "module": "sha256-Pf1M2vwBNO62lLUKTAHv0RiHe8Ut8S8ca5BBcaIRvLU=",
-   "pom": "sha256-HziuZgwfLcORy3E985lj90K0CfzQ1a03ps3bZKDnlWM="
-  },
-  "org/jetbrains/compose/desktop#desktop/1.11.0-alpha01": {
-   "module": "sha256-j9JrDxVDofc4pQHe5PgdBozz+c8tp4R0vpaRngcttVI=",
-   "pom": "sha256-gTm5kgkbsLpWtFG62lEBDUsE9mR8TQC0Q087xu3d7RE="
-  },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.11.0-alpha01": {
-   "jar": "sha256-CNb8knvIliVzSkPJ9pmYQGJTeHv2dQifbZbs56FqbW4=",
-   "module": "sha256-vmFBISY0uaxdiFy9JU1PFPqJvDFF+AsZL+qS1xJnZfw=",
-   "pom": "sha256-nxN0sAvMF4AJUve+9+g54UleP13DNhVW8wYSiSWrBXk="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.11.0-alpha01": {
-   "jar": "sha256-S+ar9GoZlH6aWPZSBdNBTAU903MQ0BBmythKBEcVWKs=",
-   "module": "sha256-iP18LIyOMB8L9w2w+b/ugz6/ViZ15QcZnStHBK5gYnQ=",
-   "pom": "sha256-XaWtl39LJRwnEykUD/WoVmUvqQKpDcEeifk+kjQwLlE="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout/1.11.0-alpha01": {
-   "jar": "sha256-daYVmcWaofgEF11vviTRXLpAu2KV+Ba4mq015Km4iVA=",
-   "module": "sha256-LNrJ9yanitmOk4seqzVHqsm390yuIuRSmk40ijrCmrg=",
-   "pom": "sha256-5cC1nt1f6+Z7lXSVfOhlqo3VFYC+L8kOtk9fa/Z1JR4="
-  },
-  "org/jetbrains/compose/foundation#foundation/1.11.0-alpha01": {
-   "jar": "sha256-qFTIzwhUpN39CSmXWuUOInoJvMy2/BbQiZF3Vy19rNA=",
-   "module": "sha256-si2lkTH/k32A0OyufR1p6cQrbzqAY2UUpQX3q9s/CeE=",
-   "pom": "sha256-4QM3RvCG0yiBiMRivQuUTweuf/FtKK4awvdO4O8O6kE="
-  },
-  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.0.0": {
-   "jar": "sha256-NVGyox2E7Pla0UDP3FsEs7a1Br8VZhh63vm5GgXGawQ=",
-   "module": "sha256-BESHhjuIvcse0ymXqNij1sVogVgHfYUKmbNSihWuJWI=",
-   "pom": "sha256-KjpWO0MhAFxK+EbO3aCr2EA/avxtSdojD7q4EOrvB+k="
-  },
-  "org/jetbrains/compose/material#material-desktop/1.11.0-alpha01": {
-   "jar": "sha256-b8NvGWmqnWHXtjlwY7K/M1LcG+FV+LRjgNpeI6mWLQQ=",
-   "module": "sha256-T8741tlmi3ICPFN4gTeeeGBj9pJ9jLnBS59UpVBFAuw=",
-   "pom": "sha256-Nu+y1t9/pq52DUv96oITjOsfGUoU4+YagGKrr8brBKA="
+   "module": "sha256-wfyYAcVbN0h090zqY+O2IoHaS+D7UUqkPC6AfLmbMO4=",
+   "pom": "sha256-B0JpPb1oQRIZWI85WbxQb1kv9di27/FfWEioK2DQsHM="
+  },
+  "org/jetbrains/compose/desktop#desktop/1.11.0-alpha02": {
+   "module": "sha256-PIkisxtjPK2/0bEyBixPX3nwQfiMqpRmo+5twdpglKU=",
+   "pom": "sha256-0moyqgwz2RgEfNW05gYh+rbXye5Mjtd4bmZerr/a6hU="
+  },
+  "org/jetbrains/compose/foundation#foundation-desktop/1.11.0-alpha02": {
+   "jar": "sha256-HYmSGGSm3vb3efKfsRm0rrRwrmiWBFIDmrRZ/HldBXg=",
+   "module": "sha256-lF5aLNvRTQg2ZvXR9LY0zzxNIkP5EwrwK+vbxlHhH9E=",
+   "pom": "sha256-Fmf6C2dT/i70PMDiwjX9HxJDGRSUaOBty3nwpFAMWMQ="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.11.0-alpha02": {
+   "jar": "sha256-21Oe49CwaRHgH7QPx4V5eWKoElxXs8gvi2kEcmJ4cdY=",
+   "module": "sha256-Yqlki7RYceNEDa/NH2FKeXBC2/IO2UF7TYAK2qk3Qn0=",
+   "pom": "sha256-4G16jmPi4FdPRAatkJkUdF/ALC85Jyv4d0Je94fszMs="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout/1.11.0-alpha02": {
+   "jar": "sha256-OAGmXyeGltBFKuPofrZ4LnSBImBBM5iO+ZbeC9/69mU=",
+   "module": "sha256-+oNedTnzlsBgb/HBPPskcH7yqS4qVefuf6ohfkTuqzE=",
+   "pom": "sha256-wyibdj1MAqoBQc3FaiXueo44TgTZswBAU9E3zKirLjc="
+  },
+  "org/jetbrains/compose/foundation#foundation/1.11.0-alpha02": {
+   "jar": "sha256-n41Vi7kIvZ9ejOl7L/Gp9Syrp4OtJL6SkKsUaiOTfwI=",
+   "module": "sha256-4PaPhZkedjeqnt7uXi85On7wShlV2Bh4K6FSc9zA25I=",
+   "pom": "sha256-JpKyw+vc58o9Bx4oFbnyC7fVlMI4ydiRWdTd4Hetg/0="
+  },
+  "org/jetbrains/compose/hot-reload#hot-reload-gradle-plugin/1.1.0-alpha04": {
+   "jar": "sha256-H8Gkbs4ETzk+TFBA9OzC1tOYTjYTmFJ1YgVZ/slLgM0=",
+   "module": "sha256-K6C8tuXX4V4I2afzv18x2y9AjzJ2CHBtoEgri9WsOhQ=",
+   "pom": "sha256-YmGZQUWShZpIfb3lp/vEPSy9BYiekiLLoXCN/4i2H+A="
+  },
+  "org/jetbrains/compose/material#material-desktop/1.11.0-alpha02": {
+   "jar": "sha256-tGKrlKcpO7oWPMEwHo/aGpAJwJT9Ab2VdA62rKrKdME=",
+   "module": "sha256-vU9Zv/AjSecZ9jEeDJkr+14aNL1ur/hMOGXBKryMmqU=",
+   "pom": "sha256-WJGmZn1INgHpkSUxQGQk0mIQbhX/xVrAJZLv9l79dkg="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
@@ -2941,139 +2963,147 @@
    "module": "sha256-sfqa12veAdmGn5uwxxKc0rByeU8jfgTRXj73yKZqSHI=",
    "pom": "sha256-3NyiJy7t6vlAZmO5s4zMl8cXnoWqHKeJMuxhIuVZlYw="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.11.0-alpha01": {
-   "jar": "sha256-UB+RUBTxTzT/hJsBXt8Px7IM4MuTfUSiiq/+rqzjJ6s=",
-   "module": "sha256-gmHcnLKkj6ToyYEg4vAnzRzThY+Ao3gr3LxWbkBzECU=",
-   "pom": "sha256-ZyEOURIRy+0d6Q7VIa6kI7aO3iBmVkmUUXgRseECrYo="
+  "org/jetbrains/compose/material#material-ripple-desktop/1.11.0-alpha02": {
+   "jar": "sha256-4RrP5Q08NNDxOgnY5IC9K9Aot/GRAcWSNe2iVIbHriY=",
+   "module": "sha256-fHOmsaOlLIqgAZAcs+z9n2LOCINhq9IVuobLgJ3uHak=",
+   "pom": "sha256-SzmgH4zKWjMTORljL/CISFYbefhnCNDbAcRpsWv/g9s="
   },
-  "org/jetbrains/compose/material#material-ripple/1.11.0-alpha01": {
-   "jar": "sha256-DrlOORitE+peDW9PBOd3iUrBJF9VWzAUIVXAVwTE2/4=",
-   "module": "sha256-CSxfJ+4VCyDiNR8La4d8E+0gx/mfyAmLLwEO7aJNwQ8=",
-   "pom": "sha256-/eoQarZoGFICq7PfEp6ZcA836rsFBbJRpMA+OK2kJb4="
+  "org/jetbrains/compose/material#material-ripple/1.11.0-alpha02": {
+   "jar": "sha256-hMsSUSbxgYuavR5hhLA8gBWE6rjtVKtijNlq6w6Vi84=",
+   "module": "sha256-SauvZPkmCWzxB0RuVpZ6wONKbQyk1Aam7NG0hYYuQHc=",
+   "pom": "sha256-Ekmxg4SQL4G917TQYxFNXJRKMcUgjoOKAf/XIaY5vHI="
   },
-  "org/jetbrains/compose/material#material/1.11.0-alpha01": {
-   "jar": "sha256-HAXC5IKrbMtQVmZwkGQQOvaJimZabGvO/GNeQJtAG48=",
-   "module": "sha256-v0+L51rHjoYU/f5dpYmMi7b71jZIuFHbJdnvwgFqy84=",
-   "pom": "sha256-0sKm+9KmIhb5IjvKtujmbat/irNb+jpe+yaabR+14UQ="
+  "org/jetbrains/compose/material#material/1.11.0-alpha02": {
+   "jar": "sha256-jBwnWyR+qy3SPay9aKzyPGT3JA3HZABwjkqU/d03rHI=",
+   "module": "sha256-c4HjfbQ1zOX5EKEP8TfUSh5XaEf8FEhQysinTwPz4bw=",
+   "pom": "sha256-RrxqhAYwdiKb0ezM6DgiFIyhV4tmeNy1YcWTcLaekgI="
   },
-  "org/jetbrains/compose/material3#material3-desktop/1.11.0-alpha01": {
-   "jar": "sha256-qrlsbdCWWYYTk0QHNj6/HdBtt/vrMwnF0YnJraYhRbA=",
-   "module": "sha256-jaZmnrK1BnHSQhgkWCPSTndCEgil5Bf23rSuM7BY7Wk=",
-   "pom": "sha256-c3Rm1wbocMSwAD6oXhqtyh/w3Ea/koH+ivYBrRgyqlQ="
+  "org/jetbrains/compose/material3#material3-desktop/1.11.0-alpha02": {
+   "jar": "sha256-tWXgwkrpsFIdeEHAF0I8MV7/K+lmo+D2Zj/cuQeL2I4=",
+   "module": "sha256-3hboQX83kx1ur2N+nvEZuXp6XiAMO8rwSzNHPdaYJgE=",
+   "pom": "sha256-39AR+h+rmwdyTCBhuQs9tm1E/DxBltohQyXtXXrdjuo="
   },
-  "org/jetbrains/compose/material3#material3/1.11.0-alpha01": {
-   "jar": "sha256-PNK1kEFDDITC7ue7mRSPcJ/k6xvz8BEc2u0jmBKm5R8=",
-   "module": "sha256-LxaWMXYQg9GM4MneSakeldgG/8vakL4+VqFzpxsKoBY=",
-   "pom": "sha256-+BQVfSrPmTGCRkav3E5MfNJWngAklcpwph09usQZ3tA="
+  "org/jetbrains/compose/material3#material3/1.11.0-alpha02": {
+   "jar": "sha256-WJtEpykShNbpiS+I6wyZxi/qqR2K13Sd87rGtH8W5ns=",
+   "module": "sha256-O9NkcPaOsm0tLqpo/HaQwKXBVZTtOgupjjzpFMr8r+w=",
+   "pom": "sha256-jYu5S8RvD78hWKMhpEfFF5oVvZBNEjv2Rwv32Ka9jkA="
   },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.11.0-alpha01": {
+  "org/jetbrains/compose/runtime#runtime-desktop/1.11.0-alpha02": {
    "jar": "sha256-t8ADxiSZ47twqzM805LBvwGYI6GNRnJc3uFfK7Dov6s=",
-   "module": "sha256-CCO0tdezo3y5MiMLnIX1GbUuaRghryeU6z0W1FYjZG4=",
-   "pom": "sha256-vBlIxMe2lKKc4aXBsGfpxd77nv0Xz+g8gFNXfbBzWZU="
+   "module": "sha256-UY/TPFB3s1FF28w+adbPCoheQ4/Yt/EoCVPow4k2DZs=",
+   "pom": "sha256-kqYLu/8WIHuTvJVmP5TMQ1sIFQ3OE2vAeRLSavmiuZY="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.11.0-alpha01": {
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.11.0-alpha02": {
    "jar": "sha256-jESEmfklRX9ZCdXWF9Kln70JZ3Nw2aq5px6dDmknQ8s=",
-   "module": "sha256-DLQjXUAPiAsghGnSiA6HzsVPz1M1VnHYK7ZI1FfkZ8E=",
-   "pom": "sha256-fNc9DBbTtkQO8I/nfdYhLmXqgv0BMMqVGxWlv7meNwo="
+   "module": "sha256-HIPTivJqiqUOioNcc63IStVHXcag3XIP24azsc3AQOo=",
+   "pom": "sha256-pY465e68hlcRHLGTbmvlz3PVM0WsAmUqfkRF3t8/T2o="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.11.0-alpha01": {
-   "jar": "sha256-AixKeFgUKW1OIi9Ye1tERjmmRhhqvw2qqRoA8DC+rL4=",
-   "module": "sha256-AWqaoIhlcLWyPvikxEfy/NSsG6EcWXx+YcCb9Fu9dOk=",
-   "pom": "sha256-oDCwlncv7FNkiFVVNjvyeS8O8G2+2kpbvV5vg7lksR0="
+  "org/jetbrains/compose/runtime#runtime-saveable/1.11.0-alpha02": {
+   "jar": "sha256-4vwazciNws2JBlzaZelNWGDlG/GE7qBMQXnxda7oin4=",
+   "module": "sha256-hBcagWx+Gi5WZaGYqZorgDZAvAzex16mRQEMex9/i84=",
+   "pom": "sha256-alVmFmt0tv46IryP8fjGj42Xtubgwq2Gs1k+JQgR5bk="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.8.0-rc01": {
    "module": "sha256-omkTSIkqQd6WrRyMiJg5nBjBjoIqw7/9wzf8Z/oSV+k=",
    "pom": "sha256-qo6egoMD5MH1T5/EDz0Q9++ZFulL/qOYL99XbAOyGos="
   },
-  "org/jetbrains/compose/runtime#runtime/1.11.0-alpha01": {
-   "jar": "sha256-7Pnaa1zVNw/QGULnuXFBV/rK5oo4HpxEJIEXVmLePbM=",
-   "module": "sha256-cQK4u1+4s9iGZ+Ho/soWstpWdUQ+v2lG+ow1+w2F/vs=",
-   "pom": "sha256-bVyw2bGKjAzU1cr7Nmsr8b4HSytK4sDFkC7K/E73rGg="
-  },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.11.0-alpha01": {
-   "jar": "sha256-av1/IJvpJ/xg/xwj0hSNFO2jNXKj8+Gq5lM3r3pzeho=",
-   "module": "sha256-Mdsd4OK21xEHn+zofGx9IZiOJ4QrfCsvqk4FzcHczKY=",
-   "pom": "sha256-CmMoOTLlithugs2E3m4DOSvTf3KfGeIZzVwM+6v5uoo="
-  },
-  "org/jetbrains/compose/ui#ui-backhandler/1.11.0-alpha01": {
-   "jar": "sha256-bgnBQ3iz4ezt5XD1ceStbpJVGsmWCrqjq8B//k8yOBk=",
-   "module": "sha256-VgFNE/TdepnflfXwtFNCUwiyRM+ejAAQp1UUnEL3UZQ=",
-   "pom": "sha256-og+tI/N80eDeyR7S3MnFNFlqxGDIwcokRoKa2smsS6Q="
-  },
-  "org/jetbrains/compose/ui#ui-desktop/1.11.0-alpha01": {
-   "jar": "sha256-n+ATF1gfpBLrj7Xh/FEiL+VBN75h8zA0fHuBZxFXxbw=",
-   "module": "sha256-TZ9OPLer5oBC9QjprGPChH+sVwG7FLotzcY4BSYwSXc=",
-   "pom": "sha256-SDvQYmEy4Pq917fTFlKerdt+r0HbpRHCVbJff6uD5oc="
-  },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.11.0-alpha01": {
-   "jar": "sha256-YAsNeAZSEmID4UD9hx5S48GAHhZLIA05gl9dxSwxlI4=",
-   "module": "sha256-YtwVWnO4/kqkdO2vmXrDcFlF9A0gkmRi3/wQLPO/NRo=",
-   "pom": "sha256-pTrSote2mysL8T+u1wlLKAu5Vd/ZsyOb36Kr66P3E+c="
-  },
-  "org/jetbrains/compose/ui#ui-geometry/1.11.0-alpha01": {
-   "jar": "sha256-oMvKkKH02CNPXyQQMFlLsoA4apzd7ssboEOW871SF0s=",
-   "module": "sha256-O38H1ACJ0aQGKFMVueHF0rOZj/u71pusRgAaqfHGJrw=",
-   "pom": "sha256-ES3V3ZsXUyG6hRr3vq8/vNwmHIdIacUxuzc/MJLRQoo="
-  },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.11.0-alpha01": {
-   "jar": "sha256-76eFegrDp0IAQV8jWZkjbk/BRpOM2ao2STlOndFiIaE=",
-   "module": "sha256-zU+oVmTJKqK3aeuRmmpyR/BeiHFJdPD1F49IYQhm8FQ=",
-   "pom": "sha256-FX8+UbWWyjqZC8gdKr168AtNnBXt+fhnuw9oK5bow30="
-  },
-  "org/jetbrains/compose/ui#ui-graphics/1.11.0-alpha01": {
-   "jar": "sha256-NFJutnVmr8jdx8lCWy3+HWXFpuTWqHMjc/YQKP1ni0k=",
-   "module": "sha256-6vLuCYiijNvTBwWBxDLS0EMY1DcCjHkprG1cvZ+W1/g=",
-   "pom": "sha256-KdJrmYiAyzjNGFqlaaITCaO+j4X+cFEENEe3zrn2qfM="
-  },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.11.0-alpha01": {
-   "jar": "sha256-Uvo8HAeeQ5Su30/NQpcXqlNts6Ap5QDXC9ZBrIhr3Mw=",
-   "module": "sha256-2yxRolmfKgpcEOSQLyU+iqNJDO7bdMGw7JNexQuORXI=",
-   "pom": "sha256-LFnwOqf8vow2ORDHTLgJ3aXNk5cdwbJVygVztOqK1no="
-  },
-  "org/jetbrains/compose/ui#ui-text/1.11.0-alpha01": {
-   "jar": "sha256-OmhcNXB+bcCk9dKL6EOO0l0rayOy7m22XlA9w4TDXzg=",
-   "module": "sha256-3e/3xqsjhoqnDB8bDnTVbk/EFVqBeGppXIrJiF49q7I=",
-   "pom": "sha256-sw+MAOaWQm/uyrN5iIYmOWtmZ+h+10p2Xbmno6Q5+No="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.11.0-alpha01": {
-   "jar": "sha256-/OglTJPaY6dshLADTDRQM61+HepCyh1ZKzUpCH/FZpQ=",
-   "module": "sha256-WDMzi+evtzaIxxnPVltxN+43gq/NjpljiHf6pAgGgfM=",
-   "pom": "sha256-XQ5Kk+amTGlefVle6FqzX3E2dgFgPJlGKQnLhbZnq2c="
-  },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.11.0-alpha01": {
-   "jar": "sha256-mu8bK0I/eMalu2COTbVmhx0fCgvdysH0GmvTbPMFESQ=",
-   "module": "sha256-qVK3arwCYnYJgHqCo6kg1NPiG9LvCjJ9nSzwkpiG74c=",
-   "pom": "sha256-qSQQRzoE3h8L1Uzp2bUIp3ABfzYnStNg7mvXAz2AFMs="
-  },
-  "org/jetbrains/compose/ui#ui-uikit/1.11.0-alpha01": {
+  "org/jetbrains/compose/runtime#runtime/1.11.0-alpha02": {
+   "jar": "sha256-kYwMgl9CuUFEiwHu4iOKS+XdKCMy4HNRzXaS5bapgoc=",
+   "module": "sha256-4lOUe4YzmUgtEMhZJqw434pZ0LcFktRHNPdYTlBHIv0=",
+   "pom": "sha256-qsmG38iD2WbLbyGbkvLFXJsqu/5qMXfRFNYcKcEKpd8="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.11.0-alpha02": {
+   "jar": "sha256-Fq0gw9K5fijmFDXj2f1F8OFefMrN7wH8nHV5JC4M3mE=",
+   "module": "sha256-xfJ/G19sIpqCElUeE7dGXCKym4KBSirO95UsF9FREWM=",
+   "pom": "sha256-AO/xB1vRs/BJfsgAAwQPoBXsnHj9BiZcnPILHukAvtM="
+  },
+  "org/jetbrains/compose/ui#ui-backhandler/1.11.0-alpha02": {
+   "jar": "sha256-5F7G0bs/BdgKCc835iMHngj5jjKVzK5B+fo6zCge05k=",
+   "module": "sha256-ry+INT6ptCh+PkbJKvNxoggvoDmyCV6sCyaBDKnqWIU=",
+   "pom": "sha256-RbBP2OQFKdv92/Ku2gJBUIAakRV3w3JovFW/yP42VHY="
+  },
+  "org/jetbrains/compose/ui#ui-desktop/1.11.0-alpha02": {
+   "jar": "sha256-8Ox933vXHri1tbsbOCgr3CsNXhMIQbTAvhVG/oj5Jps=",
+   "module": "sha256-uGOqwemPzBJRtBo7rl5n7B5Ka/6xZ9AQ+gbNVqmJYmg=",
+   "pom": "sha256-PAd7bm+3cm5RV3VcDrNoC8uw1r5eO1LY4R2NLLpnf3U="
+  },
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.11.0-alpha02": {
+   "jar": "sha256-gapQCZ8tY65CytVoBBzxAkjnjBlwH38xys2pQ2nE+RM=",
+   "module": "sha256-Ka5XaKl7RC0mFcbt3e20Ch3FxCaQmIUEQ+z2D7zNUHg=",
+   "pom": "sha256-v9PfeFSm3tt91YGoGm3gstT0Nmw4Ujso/FtQRywJTmk="
+  },
+  "org/jetbrains/compose/ui#ui-geometry/1.11.0-alpha02": {
+   "jar": "sha256-1oXOPgOOtHw+0mhM6V3yDnV32hEr9+zTWPlO3f++ooM=",
+   "module": "sha256-KKzX20FHsiGJmqcwxrRU7R3Q3ui7uMbWhod291LwocM=",
+   "pom": "sha256-qpIAwPJ/+0Jhp/7jKEHdarHP/hbnXkck1BSvgztiZ5w="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.11.0-alpha02": {
+   "jar": "sha256-8lqjMo35CKMVeSGfmlLA5nMnudtisULKrF+gHBznLeg=",
+   "module": "sha256-4wvF8g3a1kHEbQvK9Rk6fM/kwEG+65xAZoklCmMoEXU=",
+   "pom": "sha256-YgRR66YVu2okrOvq9KSrdDwBQ6c8vvfVZvaBKlcLYFY="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.11.0-alpha02": {
+   "jar": "sha256-sVd90kKOy/Ze9QFqO47eco+OV04UotpUk3cYi3V9HvE=",
+   "module": "sha256-9OkUVKfg4GROqESBc0n8LE8xBQJVjqWoGpQXp/QYC3w=",
+   "pom": "sha256-6Ew+MYbLy51lsAQhf1oklOEoVXldZ3Kmiei4is/x+58="
+  },
+  "org/jetbrains/compose/ui#ui-text-desktop/1.11.0-alpha02": {
+   "jar": "sha256-y10+DcEC7hYsAt1nBOtuj5y0iem8kQXEI2a07pwFKEc=",
+   "module": "sha256-EEn0izKZ2PQjOMynbsVCqLJ+9Xtyz3XSGQHTRILYImI=",
+   "pom": "sha256-2hSwVbSRkT9DRLzh1oInl1fIEZ0v2GayLNKxPTbkzfk="
+  },
+  "org/jetbrains/compose/ui#ui-text/1.11.0-alpha02": {
+   "jar": "sha256-tNJuFjRRpdz9bNtSgXsXb8YkBk18hDY+gAzWMw5Rw/c=",
+   "module": "sha256-lgNQ1rIJ1DOqZxnJ4h8k58Di3rkQX9rfWln2x64EiRc=",
+   "pom": "sha256-B7A+x6dQE0lG8zuqzHErX0RV+NRojGfhETBvwZ5LfZY="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.11.0-alpha02": {
+   "jar": "sha256-oIw35vNxgxazZOQzlloYPGN2yC3cbsXjbCbd/GzhBD0=",
+   "module": "sha256-/wbRzPUPA3e3g88iXGC0VuZlglzL6rCFZKot7WP9+go=",
+   "pom": "sha256-98UNCn5soShN4IdN2BRHHXTa+r6JsB+HiPxfYOdEx3w="
+  },
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.11.0-alpha02": {
+   "jar": "sha256-fmSpiXh0jIfy5kSxUTh70j2Ut9rnURFNEQlU/A3r2aM=",
+   "module": "sha256-akYm8Xmil58dJnSeX1O//u6mkfulY3/f3nulNTYtPD4=",
+   "pom": "sha256-xtR/De93hLkrjtuqvrwzWgSroL6WesynfPFllQ92Pjs="
+  },
+  "org/jetbrains/compose/ui#ui-uikit/1.11.0-alpha02": {
    "jar": "sha256-50RvAIm1JYQJHqw9n19sT2FfllK7+MU8GC+J1FbB19Q=",
-   "module": "sha256-oKTDj6xCCPPkEsSm/vvt1zLCFHWUCNcY+Ce421EUaII=",
-   "pom": "sha256-glJbLxrjH4Ve2L8Q7Rh3/g2deUZMZzVdjEoFR3lXFWs="
-  },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.11.0-alpha01": {
-   "jar": "sha256-OoB/8YG5lZClXqEg+aBZW5pL2AyEydemV54nIEHj4KA=",
-   "module": "sha256-OF6FhNA7ap7QGbAsIaEoaqY7x9rjN479u/cf2+SizrM=",
-   "pom": "sha256-mkU59dcOiRe5zxvnBgLzdxa2BoaaxGBl2/lwgttKRpM="
-  },
-  "org/jetbrains/compose/ui#ui-unit/1.11.0-alpha01": {
-   "jar": "sha256-a7Ys1Xhj5nphn7WMkKLjJ2x8R//BVhahqFRxoQxIh58=",
-   "module": "sha256-KB/1ppAZHSB5huetoIn5Kxi/9emRUtW7JgXDKtF91f0=",
-   "pom": "sha256-78qlKYeByTmLc8kjWUpFvTzc3mLQijOYWIJd0TEOcv0="
-  },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.11.0-alpha01": {
-   "jar": "sha256-ct4h8/pYJTNkR57YiGF1nAj7Ms+IZkQ8d5/7qaSIPwg=",
-   "module": "sha256-CXlr/60pbYuAepSC1eXpoULDi0H1Hy8O6yt8/V28GR8=",
-   "pom": "sha256-R7iqO91zXzpKPcsUwAg4NWLZiASwpSZKnr4ZWqu48D0="
-  },
-  "org/jetbrains/compose/ui#ui-util/1.11.0-alpha01": {
-   "jar": "sha256-cKP9cMhOy4dr9RCEwtnYhftldgjYyDLPXxf3ojuh6Hc=",
-   "module": "sha256-WBn0/X6m4Fyla1lD2ThOuXRbXajmM3QSPwLsoQ1O0tY=",
-   "pom": "sha256-NU8EIsoC3oqPn4SDoOvDWvD3mUgmJnOg6RICocVB6Fg="
-  },
-  "org/jetbrains/compose/ui#ui/1.11.0-alpha01": {
-   "jar": "sha256-62pXf3iHnDx0wqqBVdtY4OkfIDnom1V14Rab7vy2Qoo=",
-   "module": "sha256-b+7WjOfDKTM3fFilF/vjXuFMPGEuOI6nOc2wEM2fKrU=",
-   "pom": "sha256-1Fai3dnMUbWhcwaUaI9QxFNMi6GDNKs9zycbmhzD8oY="
+   "module": "sha256-pytYnOLNPW5NS7iqR9IYs6NOHkSA2SAjI/7aM/gdYaw=",
+   "pom": "sha256-JEFov+jDwOkIUyMk2r9pxfcSzIg1CSBJwRAeQ6gWdcM="
+  },
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.11.0-alpha02": {
+   "jar": "sha256-1uBXxPS+IH670+V1/ZHoJ5usSxt0QW5csM9fQxU51io=",
+   "module": "sha256-vARSZJsNVqaI/SFsQIjxuEWydqD31PSkxEiUdun3TFg=",
+   "pom": "sha256-CuAyuCcIv3WoZV0745nwbYph8jcaFjjUmtK07uC+lec="
+  },
+  "org/jetbrains/compose/ui#ui-unit/1.11.0-alpha02": {
+   "jar": "sha256-czm5BdLz6GZixc3d7mHa8/3XNQ7oyReLt4mkZr4/jsI=",
+   "module": "sha256-YoANGOxbIqlGhRgZvCQu6B12gmB3pdfYpFTuowNDHk8=",
+   "pom": "sha256-mQk/4GD6CJGXhsERff3hIOmk1XtYwY4E7pMLOGFIURE="
+  },
+  "org/jetbrains/compose/ui#ui-util-desktop/1.11.0-alpha02": {
+   "jar": "sha256-BXSOE4e2PLWsj3monEefTe3YHMsnb2C0h1amjZn/yC8=",
+   "module": "sha256-w7sjvOQZ6oIvgt2jr5EoIva+XoJ1lW6/2/fyiSqsL00=",
+   "pom": "sha256-5DgtPFmB/c3P7dRI8n/k7duVaTKTODY2Ybwy3nDKRhI="
+  },
+  "org/jetbrains/compose/ui#ui-util/1.11.0-alpha02": {
+   "jar": "sha256-uq3Ti35OiIFRGa2Ccsxmbj2z8BggQRAatpnULXNyeAU=",
+   "module": "sha256-NBfxL3Vhd2xG7X1XgyUltuoNpyRusNybAOLkQDRtA7U=",
+   "pom": "sha256-vfgfVhrWDsvJaWG1N9sHQJP4ves/hVoLGIhCZowtG/c="
+  },
+  "org/jetbrains/compose/ui#ui/1.11.0-alpha02": {
+   "jar": "sha256-/5CpJDvXYv7Oqvnj548Qg32BVEX93QvxBpWKIheylTc=",
+   "module": "sha256-PiYr/pWzJ6awnaPR2Fu7DpD7p7OyQWqX97Ig8qmikKc=",
+   "pom": "sha256-o9qSezPxty0zSeau+eU6nc18uHqDJGG7TkYS6XbxYMQ="
+  },
+  "org/jetbrains/intellij/deps/kotlinx#kotlinx-coroutines-bom/1.8.0-intellij-14": {
+   "pom": "sha256-HUFjTSKbHviGsEg6F+S225NrRkP5QBqzS+UWCc+6YD0="
+  },
+  "org/jetbrains/intellij/deps/kotlinx#kotlinx-coroutines-core-jvm/1.8.0-intellij-14": {
+   "jar": "sha256-7wQ4Vu+POHA5FpYPrBacNZ2Y1f69Vx1n/M3+dbo3jeM=",
+   "module": "sha256-Z3M5jeX7L0MyuzdL5AGgNdLxTBM4/rNEYR81hFmZx/c=",
+   "pom": "sha256-zgsI7fz5rY8Sp2+ZcAUQqOX0Md4tqrFvnwOsUkJbK64="
   },
   "org/jetbrains/kotlin#abi-tools-api/2.3.10-RC": {
    "jar": "sha256-FRHeSPkD7pB233FQnRydv2p3blR4tzPgrfuFtUfZkhQ=",
@@ -3394,14 +3424,10 @@
    "pom": "sha256-QlA7zusRzeFIh3T7DE+chWM6juD6XSLTNyYMLfUKkrY="
   },
   "org/jetbrains/kotlinx#atomicfu/0.27.0": {
+   "jar": "sha256-oiN62Ro9NklP+yVW9MWYicgfeuO177RF0S7NCQs3xuk=",
    "module": "sha256-umecB1fjmeaKmfl9c4QosvtwB3F93/Dx3uuoYrr0RpA=",
    "pom": "sha256-e3Fbn9t9MTr8hRjV/Kv0LrSfzNbNf/RHNqEF6AmUBdg="
   },
-  "org/jetbrains/kotlinx#atomicfu/0.28.0": {
-   "jar": "sha256-09oifhoGwZVcEQFM3vpZlpqwygUHqB6ooP0Fq2xNvJw=",
-   "module": "sha256-U1VoySkaPadwXEtAU16s7fhrJI31cKxSZpyQfUu4VYs=",
-   "pom": "sha256-yboB7z5omdQs8HDVm6OdVy/FhjvylscpqZciwGR99so="
-  },
   "org/jetbrains/kotlinx#kotlinx-browser/0.5.0": {
    "jar": "sha256-pZr+a8slswkUsKLQrp7Zunrc+vmRG3MkpaW9mBUK8QI=",
    "module": "sha256-x4N0GbmT1yzN0Te0FRZzh7l0qfbKRFDn9JuBQ+Za86Y=",
@@ -3424,9 +3450,6 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.10.2": {
    "pom": "sha256-+vDGU45T3cBJmmNmTY52PCFlgLLhjnIsy98bQxpq/iY="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
-   "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
   },
@@ -3438,11 +3461,6 @@
    "module": "sha256-6eSnS02/4PXr7tiNSfNUbD7DCJQZsg5SUEAxNcLGTFM=",
    "pom": "sha256-ZY9Xa5bIMuc4JAatsZfWTY4ul94Q6W36NwDez6KmDe8="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.6.4": {
-   "jar": "sha256-wkyLsnuzIMSpOHFQGn5eDGFgdjiQexl672dVE9TIIL4=",
-   "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
-   "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
    "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
@@ -3598,27 +3616,27 @@
    "module": "sha256-P5j9AD7azty/SCtgHTy8ZxnpXE7n9vspohlwkUkJjIw=",
    "pom": "sha256-kVpAWb16DNBtGkid9T0u8/V992N0ABl0Dr13l8Un6Yw="
   },
-  "org/jetbrains/runtime#jbr-api/1.5.0": {
-   "jar": "sha256-ZX7efX+OF1yQmyPKoQ/NTUpREwT9k4qpzIRXtDeJUNU=",
-   "pom": "sha256-/jziiqT0Ga0GcErRyoIzTQ6HFmfKWxE8UVfnUXzhMh4="
+  "org/jetbrains/runtime#jbr-api/1.9.0": {
+   "jar": "sha256-fjcoTjO1swTuYXTcqpLblJslfMTImRyoZefa9RE9gnk=",
+   "pom": "sha256-M7lsUL7ccqirVffzfSN8X+MwugWvMRZHeKGpgP1N3E8="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.9.37": {
-   "jar": "sha256-ja8onspL0RRHxaR7i7+u4Ef6uxQ3tDPpqeJ2MElor9k=",
-   "pom": "sha256-r7uncDqPq0GkQgmn7vTKLKyBTKJ6BF1g0O4zywk5Xjs="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.9.40": {
+   "jar": "sha256-VjMtGqeGZqy1G5GeecIojhD4KELLkqtzIpsCNZRM/fI=",
+   "pom": "sha256-glRhS3l9v9Qz0tkiiuTClIjlTzD9oArRDGQZ5uWQnmI="
   },
   "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.9.4.2": {
    "jar": "sha256-bi6GlwC5lL5fRjFIDmdTNXmXETE0iyrlUjbddNJyIWE=",
    "pom": "sha256-k6Jnui8eKqWK/PvEZXpogmQnbXPYBOI1pzhcO1lEVMk="
   },
-  "org/jetbrains/skiko#skiko-awt/0.9.37": {
-   "jar": "sha256-kHtHB8vAuCuHTQ8W6PErR1FurglxJKLNU9zp14GcltY=",
-   "module": "sha256-S3oEdp60G05A1yZbmw8tA9RON0txbxM3jTodgWpSkgg=",
-   "pom": "sha256-q+ieYCqjfKoLsYypYwya4J8Fpgbouod8/3s2c8giWoQ="
+  "org/jetbrains/skiko#skiko-awt/0.9.40": {
+   "jar": "sha256-BaPltFmyP5KSrFdgrb+0A0nazpkHvjKhEBHK8rDfEAk=",
+   "module": "sha256-Fv7SvwRB0CQ5bXZA7jBNUWiRsF/vEt1VLUxKPvoUFXs=",
+   "pom": "sha256-N5ILQ3mM8VxBqUhH14hIf84ygGqu31B4tH6HDiuBg44="
   },
-  "org/jetbrains/skiko#skiko/0.9.37": {
-   "jar": "sha256-cnPbKwiENaMKptPPRl8cgtCR4cU43r13F6OXirP4l9o=",
-   "module": "sha256-4EOcMa16ei4a1hcwSTEIvDYQybS8DHat+ZEMbK0F+Vc=",
-   "pom": "sha256-aGh+4KTwmjfRJXSu2K5MuYfZPnL0kHoRGC8ZqPJh2K8="
+  "org/jetbrains/skiko#skiko/0.9.40": {
+   "jar": "sha256-YqEQBKlNK4I7mJNkAFGSk7cppyj3VFDaxJPht2QRTJg=",
+   "module": "sha256-8d8yj5ajHt3SeEVqzL5SgFsFzMrWbhEMw6F0MiKj2+Q=",
+   "pom": "sha256-tqgf1kDx33uN8/wcleMs1PB9MYEJKl5Mw7iHNQzY3oM="
   },
   "org/jgrapht#jgrapht-core/1.5.2": {
    "jar": "sha256-36WW6fDQg48bXoHdDNYOOnbCwpCsJaCgKf/eWM9eTBQ=",
@@ -3803,6 +3821,13 @@
   "org/tensorflow#tensorflow-lite-metadata/0.2.0": {
    "jar": "sha256-6fGLikHwF+kDPLDthciiuiMHKSzf4l6uNlkj56MdKnA=",
    "pom": "sha256-D+MTJug7diLLzZx11GeykfAf/jzG4+dmUawFocHHo2A="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.11.0-alpha02": {
+   "pom": "sha256-INXuoJ8sUBzIGbUKGbGv2Bsa5pT5vadziMS7cd6ZOb4="
+  },
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-arm64/0.9.40": {
+   "jar": "sha256-L9JHTj02sANpf1Kclv9nk4v3iDOu2twWDp68OYTyJx0=",
+   "pom": "sha256-c2q1pyWFqoRuQlR3eYBCexNZoVDXHiB7ti/i0IbSsQk="
   }
  }
 }
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index bc0bc295ab21..1e80a9299b5d 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "2.3.3";
+  version = "2.3.4";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20260125.1";
-    hash = "sha256-ALVf0ECUSxXFS7U5fxn6X10jSHf7tBk7cYm2/+Bk5HE=";
+    tag = "r20260201";
+    hash = "sha256-7n6/YgRzte2qsgQEfqppdpp5t8+xBjfOKjvNotAgJB0=";
   };
 
   postPatch = ''
