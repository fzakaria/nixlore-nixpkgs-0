From: "gale" <git@galewebsite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimevr: 20.1.0 -> 21.0.0
Date: Tue, 14 Jul 2026 17:44:26 +0000
Message-ID: <541889.patch.7a74fafbc86f@nixpkgs.nixlore.dev>
In-Reply-To: <541889@nixpkgs.nixlore.dev>
References: <541889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541889/commits/7a74fafbc86fefa0d33c29ccff793b684188db45
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimevr-server/deps.json      | 200 ++++++++++++------
 pkgs/by-name/sl/slimevr-server/no-grgit.patch |  36 ++--
 pkgs/by-name/sl/slimevr/gui-no-git.patch      |   4 +-
 .../no-java-tool-options-warning.patch        |  10 +-
 pkgs/by-name/sl/slimevr/package.nix           |   6 +-
 5 files changed, 153 insertions(+), 103 deletions(-)

diff --git a/pkgs/by-name/sl/slimevr-server/deps.json b/pkgs/by-name/sl/slimevr-server/deps.json
index 5d0e9bd0d8d5..c829362ff326 100644
--- a/pkgs/by-name/sl/slimevr-server/deps.json
+++ b/pkgs/by-name/sl/slimevr-server/deps.json
@@ -531,55 +531,86 @@
    "jar": "sha256-mZCiA5d49rTMlHkBQcKGiGTqzuBiDGxFlFESGpAc1bU=",
    "pom": "sha256-wm4JftyOxoBdExmBfSPU5JbMEBXMVdxSAhEtj2qRZfw="
   },
-  "io/ktor#ktor-events-jvm/2.3.9": {
-   "jar": "sha256-QGw59U3lHZQ+8LTcLthWTh2dAvoBXeL6BWI4AML2HIM=",
-   "module": "sha256-WgYQ9dxhmiBfONZzUqD20qXnFY2GHlf/XHpp/6cEWNE=",
-   "pom": "sha256-2Zq3wheCmWAaJG53BPx1dSUWZ1NeiDgpNSKrDpzSOcs="
-  },
-  "io/ktor#ktor-events/2.3.9": {
-   "module": "sha256-MvAB55ymxBYrsipIRvIdGBEPloEgtpay74LosYzAz5g=",
-   "pom": "sha256-73GICXQmgLF8GA8zKJa5nMACeLKjWgztz110+1xwNLI="
-  },
-  "io/ktor#ktor-http-cio-jvm/2.3.9": {
-   "jar": "sha256-rgF0pMgUvtrXgVgRUwvo9q748C9DobzDQFdJ545M0nE=",
-   "module": "sha256-bIXTiBs3zKDrJ6b4VgKqXJJ02B1hMwahMZ6+DhxxMds=",
-   "pom": "sha256-jPnYSgxnG5aDJltROn80OR7iqvuBx6Zjz06OPAEd56s="
-  },
-  "io/ktor#ktor-http-cio/2.3.9": {
-   "module": "sha256-Pakptk01EA79n4MwCtgX1X/IpAibPzOG2AA5l33MsGc=",
-   "pom": "sha256-lGX9WjX4RxqIwSGlHniLHYnnZvbNQoWztwuGDF6JVyQ="
-  },
-  "io/ktor#ktor-http-jvm/2.3.9": {
-   "jar": "sha256-dqYd7yephR18Yt14IeKf+a+ipj1INBW9FkMj3n7jSeE=",
-   "module": "sha256-IrcQgRcCWBdZv8xXfrPgbm1D0XYUqqyyrMBRKDecsAw=",
-   "pom": "sha256-rv8ur5x8vlXmoj+qDV39MKx+etJvF90oaOh7+wayfRg="
-  },
-  "io/ktor#ktor-http/2.3.9": {
-   "module": "sha256-4AxlLf6stQVYvnqM8uGTZLN05WFVtk3TODyDMQR1S1U=",
-   "pom": "sha256-2OL7EPMr9EKkUZT2jzKkAoiyKUdtwaAgBy+9W9nE4DM="
-  },
-  "io/ktor#ktor-io-jvm/2.3.9": {
-   "jar": "sha256-SevXoWUuOsqfBGLQVK90nd+tj2z1q3LViiw3nLTwFQE=",
-   "module": "sha256-zxJVkHt8mOzh2leM7kledvwVW30jTmgTGPUjBpKYt7E=",
-   "pom": "sha256-2skMC2W7UywojCeem8Bn8cg++PVse0Xg90p1294vVuw="
-  },
-  "io/ktor#ktor-io/2.3.9": {
-   "module": "sha256-yGRM0vkYYzcM5UZfYUkzKcovxHUx5rtrOs+i3kjm92g=",
-   "pom": "sha256-jtSz4Y2gP4h0GusTT60B03I2V0Prm7xa7s2h3RWdTJA="
-  },
-  "io/ktor#ktor-network-jvm/2.3.9": {
-   "jar": "sha256-VUVPmTFzkbxW3l4lhpKWw4KTCgrqpolfeozdCdV0Lws=",
-   "module": "sha256-Fn1KWTPwdruL65rf3tPl28FfftmdNqCp/sOgYStE0AM=",
-   "pom": "sha256-eXvPIxERoaqhvlTIP+yrZ9hqfOP3E3oGrh7+eKXypP0="
-  },
-  "io/ktor#ktor-network/2.3.9": {
-   "module": "sha256-HWJ+/Oa1PyC5AXhdTZR7D/sA9Y5OCatpzA+fzJKmQ3w=",
-   "pom": "sha256-xNkuWQsPrkpBmBXGWLVJhBNwmSZrCEV5OBu2M+lK5Sg="
-  },
-  "io/ktor#ktor-serialization-jvm/2.3.9": {
-   "jar": "sha256-NMC5ioiIY7KVWZWB1aTSgRaeLwIePRX8CVAkEzg24q8=",
-   "module": "sha256-5jt5N2oVWSHGXaS4oYt4wub04dglxILNvGG99cZYIMw=",
-   "pom": "sha256-uQ/i6vohNFqx8+gXpHDawsrSh662d/SS0B678AL4pwU="
+  "io/ktor#ktor-client-cio-jvm/2.3.13": {
+   "jar": "sha256-EmMaNEB1N9kibDmeT38u5uRbrxOJ6/4gRVnsETdXORM=",
+   "module": "sha256-R6zuzdqmC1MElLvHs3oL2y55vQcs8xsUwNuNm16Wr0E=",
+   "pom": "sha256-ay+zqtOes8xwiLDzXAUFeS0h3rUfVf99yN9KT359XTQ="
+  },
+  "io/ktor#ktor-client-cio/2.3.13": {
+   "module": "sha256-9PVdt9vr6OAaOYBW90l9ILaaabIBmOYThdPVkm4gsg4=",
+   "pom": "sha256-CaZcCZ82VDAHAKRnyRAiuLRBfsE3Wz/t3ytn+mZLAy4="
+  },
+  "io/ktor#ktor-client-core-jvm/2.3.13": {
+   "jar": "sha256-cFKEm6Q4PKn21TnbKCUuKgK5HRi0lYyAZHq6d++iT0U=",
+   "module": "sha256-LU06PKzsco9xeNIv7lfjnLgF01v4vencMfLK3E7MDhM=",
+   "pom": "sha256-0iA6Nq6x4meOngnMyMnhzac49uFOBIZayCVgn7TxzTU="
+  },
+  "io/ktor#ktor-client-core/2.3.13": {
+   "module": "sha256-CT+lqT2VqYpxDpLjkjak8te/yGJQWmmKJYZlR6SzxDQ=",
+   "pom": "sha256-H44Mf4ZXUPyi6Ev/QJR8xppxumMzYrvv2xfvlaOpFVs="
+  },
+  "io/ktor#ktor-events-jvm/2.3.13": {
+   "jar": "sha256-h6+6cMbcPpAqFL0ocsfQfmcoau0qJYZ+g7ddj8+boHI=",
+   "module": "sha256-BxhS7u5W17127DyBabh81z5ddfcu/unUzh5NMvtnu6U=",
+   "pom": "sha256-UviuYgKkQwaOHms8x6fXGYROaPjUTPSffTJv384ZJrg="
+  },
+  "io/ktor#ktor-events/2.3.13": {
+   "module": "sha256-S5lutwMtwkayXbYbbF+TLg1FuFriTEb9vF2WCfLiILA=",
+   "pom": "sha256-nrFton34PCr1bpKbR2amfklCba/NgS37JyLJWqOLlpI="
+  },
+  "io/ktor#ktor-http-cio-jvm/2.3.13": {
+   "jar": "sha256-xjGSrfYO15mWhCosbpMXzkumI083BoY0DYcYnqpGAJs=",
+   "module": "sha256-67t9jXBjl3IVSKw6UHa/9aaqeKUVD7XpsdVgwfgi8K0=",
+   "pom": "sha256-emRnKb2ebrlimTDTGcTlmA9Olwvmz7gct5s5CBrHeNw="
+  },
+  "io/ktor#ktor-http-cio/2.3.13": {
+   "module": "sha256-lNp+4OV7phKeBVKlmXV5ipa6jnEi6lNuWao49IKlQ00=",
+   "pom": "sha256-SReCUyE1ulqj3wYUbcWTf0VmDoD26XlLd5XT4s/jFa8="
+  },
+  "io/ktor#ktor-http-jvm/2.3.13": {
+   "jar": "sha256-o4m/WKqgAcYMKJGV2+pAwJLejsS6xVM/NKpx0kaBECk=",
+   "module": "sha256-k3N04hKJpCOzdKvwV7aWalM3QpvjWX67nGpf56YyAPQ=",
+   "pom": "sha256-CYRRmDO4oLD8xjbj0OPWOT6OK5faYulgEuc4oluR20Q="
+  },
+  "io/ktor#ktor-http/2.3.13": {
+   "module": "sha256-XmzRRofyfx2vio/l1qBDxLQc3A7jQolUbZqgnbcPm5s=",
+   "pom": "sha256-W1ZQ9tmmQZqjvxlJy0sOnkl464d/qLX9XE8qD+BOJUo="
+  },
+  "io/ktor#ktor-io-jvm/2.3.13": {
+   "jar": "sha256-zVRjOB/Z6ZLgm1nrDwHmokFROo5RXCt93s9ha7qow/Y=",
+   "module": "sha256-CJbQiwd0/p1RJQpUpu7uR8ADgh85R/E+rNdpZ18sTEY=",
+   "pom": "sha256-sz22wa1OUijZKzapUDtbjmxr3WmHNy1iq0HZysi8Fa0="
+  },
+  "io/ktor#ktor-io/2.3.13": {
+   "module": "sha256-3ANRyWWYZuCAcbOKk1OYvOe/cvMR9y8pYX1hvASBm0s=",
+   "pom": "sha256-4DsxhciavjolCbj6W3v3W9Dwtt1sBqB8SATSm8z+2MY="
+  },
+  "io/ktor#ktor-network-jvm/2.3.13": {
+   "jar": "sha256-F/xTd0wZPBFENFe/XbyZkeldrKCbLYzUdQUN+gxx8oA=",
+   "module": "sha256-pXrjGBZLTruuIqaLt9SLRPa3AgbuMJoQUVFE9zlpAIY=",
+   "pom": "sha256-onJOGOlRtV6xzNM+EedS4xN66oBdj7Bbz5FCrsMlWmw="
+  },
+  "io/ktor#ktor-network-tls-jvm/2.3.13": {
+   "jar": "sha256-gJmLbGFxhFvsF7HBzylxJRTnbGtDwq1opCYeVV/ZC7I=",
+   "module": "sha256-QQtVjwyP1eqDM+2Qy3tWt3zsiwArIBrTU3Doqbp4h0A=",
+   "pom": "sha256-/C0FMsGZdPsAadOkgfQmmw8FqYRt/ayVwZvnjhLma1w="
+  },
+  "io/ktor#ktor-network-tls/2.3.13": {
+   "module": "sha256-OWJ5NUTrue685c/NcLMsegxctCYFqdO1unsxVe0R+uk=",
+   "pom": "sha256-JW8HfGH1gMZccuDCPEzsVc4j0fJw1PJNqist70+8gBg="
+  },
+  "io/ktor#ktor-network/2.3.13": {
+   "module": "sha256-3hy8BvRe8O1GoZbTcwn444XdfUDcpRETmJoq0alIpJ8=",
+   "pom": "sha256-lBmC+fCHmfb7qMlPpvq4NmHC+KwD/GUE4aFUEHJUZNI="
+  },
+  "io/ktor#ktor-serialization-jvm/2.3.13": {
+   "jar": "sha256-LwduAi/3gV3stYEPrD28mnV836Fw+NmQJXhnJo79kaM=",
+   "module": "sha256-EKyTaAOSJ3lFZJde7vbGIJHot2uuFbsOLofebqDfono=",
+   "pom": "sha256-jpHbTuOHT/cQSAojz6ZD4coZ7wblK7apiJhWBYsldO0="
+  },
+  "io/ktor#ktor-serialization/2.3.13": {
+   "module": "sha256-902eceCUjB6VptXVJGm1pJWS4FGyNeGMNwFJ+iYlI1U=",
+   "pom": "sha256-lRPe/dNKEuK6Hia0jCnKD0Tia+x7pmja0DjPepSGKk8="
   },
   "io/ktor#ktor-serialization/2.3.9": {
    "module": "sha256-C4PT1kZjRvF7XTedtnnVQajoUMzD21Nq7Zrn2SFviFw=",
@@ -621,23 +652,36 @@
    "module": "sha256-L68IP2f5P5Qcmp41Ags9F1PLKY4tAMmjrL8YwwT+c+Y=",
    "pom": "sha256-CTimOqpIVQ5u6GJajtRS8o7+1BXoaUNmIeyujgZ/Qzw="
   },
-  "io/ktor#ktor-utils-jvm/2.3.9": {
-   "jar": "sha256-mH/r2kVD7/sdDg1ZBbLut7t3fJ9DLjnRIkFTxcbyNfE=",
-   "module": "sha256-Mwl+WxKFnjPIJYrZedrsZbdH6Dp/4z4qan51n8tVvGc=",
-   "pom": "sha256-sSbiYOBihXUK2TJHX0prVfxlHKw4XsQpDoz7mK1ejGY="
+  "io/ktor#ktor-utils-jvm/2.3.13": {
+   "jar": "sha256-ei1rkwjR0lfHHVoMYfWDj1wPBwj6aI3kh5wgquhyiro=",
+   "module": "sha256-vfckGnRIV3Tfu3p0nZc7vD/l3Yk3+vBriP63znusMSo=",
+   "pom": "sha256-F9CghnF9HgdeOkTLcaPq1gcjrp5uF/kHKc9ttrDvFpY="
+  },
+  "io/ktor#ktor-utils/2.3.13": {
+   "module": "sha256-u083BbBlzWqiE5OgwXAib1+m1j+VrhQxRcngnp5yL4E=",
+   "pom": "sha256-Ky7P4P6iWw6SxLzQ6t5sEU6SloZ5FkUN05k1b+Smytg="
   },
   "io/ktor#ktor-utils/2.3.9": {
    "module": "sha256-dkr1rxi1+CwLssTTS8cqhT1IANOfFl+oF34hfuDZ9Vo=",
    "pom": "sha256-GiP4cvHRdU7rHCzq/d1JSShxrTpiCSMnIgTCDud4X4g="
   },
-  "io/ktor#ktor-websockets-jvm/2.3.9": {
-   "jar": "sha256-rlniIJf1vDfrBWpf4NarGVKiVGjVfuSNCKlTsEmsOMo=",
-   "module": "sha256-qNVObtccVsXhVWErhYYwBYvV8vdmUc1u35775UQBP9M=",
-   "pom": "sha256-rqUJP2K2HwCJe0PjleNt2qrBM74A40ML1a1tsSng9uc="
+  "io/ktor#ktor-websocket-serialization-jvm/2.3.13": {
+   "jar": "sha256-21lWMJiLt67VZQXyc3dOHr4zO8RQ8/cK6yJ+0ogNQVU=",
+   "module": "sha256-tliyzN8sDqv5HzXmHU/16yFXtYTIBZPAnijcZ94KQp4=",
+   "pom": "sha256-1ifZJPmhyC0ppAi3bfmln3ICi/BjgIqz3sJXOHif52M="
+  },
+  "io/ktor#ktor-websocket-serialization/2.3.13": {
+   "module": "sha256-dg247lPnbGMfInrgTqXQEMA7rJ8A2sEdzLfejKgh0wA=",
+   "pom": "sha256-nRUPlsE6ojV3CGd8vRNFwGBrdAiNbN+CG1ZQK8er76U="
   },
-  "io/ktor#ktor-websockets/2.3.9": {
-   "module": "sha256-uhRGT5h1Nik+ztLdI07ztLUQKqhbKOnG2T+rSB7GFTU=",
-   "pom": "sha256-Gk52XnvtAwaY8phvbgzlsT94IGVj4RurRr77r7B0/PQ="
+  "io/ktor#ktor-websockets-jvm/2.3.13": {
+   "jar": "sha256-fcPDCH1GpunToRdmUL9W9sy9R9G8YVt0R3dEImNXnns=",
+   "module": "sha256-lQxgqyI+1l0aNJNTSq+XPOTNE236q3OlsE3v0bmyme4=",
+   "pom": "sha256-j0XgNMzGN/OnA/VyH8Jsq+6HQ2vnayXQVEI3V/D7wBE="
+  },
+  "io/ktor#ktor-websockets/2.3.13": {
+   "module": "sha256-sR6w9K3zF3IPU4AM6sZslDlhVMGGteLs9gy+QdXG4ng=",
+   "pom": "sha256-/ao4rw23fQPX2bd0Y+CxxFZifNFFGU7eot9Uh9eDUeQ="
   },
   "io/netty#netty-buffer/4.1.106.Final": {
    "jar": "sha256-1QZ72+R21jy0MpOCKDKnSafDijjBxRYQfHPSV8Ob7SE=",
@@ -698,26 +742,26 @@
    "jar": "sha256-HTFpZEVpdyBScJF1Q2kIKmZRvUl4G2AF3rlOVnU0Bvk=",
    "pom": "sha256-O5Wj083TqkuRqzJ921ob/gPYHic3lONqoUQEcdXXDl4="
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
   "net/java/dev/jna/jna-platform/maven-metadata": {
    "xml": {
     "groupId": "net.java.dev.jna",
-    "lastUpdated": "20250930184734",
-    "release": "5.18.1"
+    "lastUpdated": "20260612165939",
+    "release": "5.19.1"
    }
   },
   "net/java/dev/jna/jna/maven-metadata": {
    "xml": {
     "groupId": "net.java.dev.jna",
-    "lastUpdated": "20250930184731",
-    "release": "5.18.1"
+    "lastUpdated": "20260612165939",
+    "release": "5.19.1"
    }
   },
   "org/apache#apache/16": {
@@ -909,6 +953,9 @@
    "jar": "sha256-NnFCeBKZvA+RIMHe7A5ik0oa+ep/AaqpxaU1TcXY19k=",
    "pom": "sha256-5hhz7dWo3QMaa6l1nAXRVpBlnmEuPUjB7RInN9q0SYY="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.7.1": {
+   "pom": "sha256-uSWqmIxApceqDHeyE3P+sYw5QUkmvVHHbvRENPW66cI="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
   },
@@ -929,11 +976,24 @@
    "module": "sha256-CMuvMyW1Tg+O+NqF5OtZb32Ub4Q+XRYAOFRj8yaKTvA=",
    "pom": "sha256-+IkY2/qHh8TRcasCVToUrR3viqmwxcLCDMmUVdMkHiI="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-jdk8/1.7.1": {
+   "module": "sha256-sJV+aTzxwefUrWJGqm4weV2/S/t1jB5LMv25wkQJuXM=",
+   "pom": "sha256-x3kWU2lOpaVLnN1HCAgtv7i9apeKX0IYSxFBz7SjDnU="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-jdk8/1.8.1": {
    "jar": "sha256-2M+0w2PJHHczU7EVvUprWgRgjnkW/iNdOp2H78uZbAE=",
    "module": "sha256-Ifl7EL6TJkGBfTULclRP+LoyQYf/uREMbo2IESdv2TM=",
    "pom": "sha256-3uCuamO2M1ETIAqW2eHHgJ32DQ1CS7/xy7tTsxQWWvk="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-slf4j/1.7.1": {
+   "module": "sha256-I8EQcq7URvsrZsj57aP4mWbe09mP9bnfCg3LeTwBX/o=",
+   "pom": "sha256-HEWyu0XLYIIjT06yJj46XBxzQ4Rm6NUlr2gZCxbIklM="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-slf4j/1.8.1": {
+   "jar": "sha256-cuELwT27MkpWx0R2xIzu4HsHbbWY+SYBe+djkrnn+zo=",
+   "module": "sha256-X8jvr3vGkS1yLchCQBoTMMvwcUSlkXvIvulJX8tqmhE=",
+   "pom": "sha256-RJqCH80/zFLz1YP4kANiu1j/yHOXN8zIYoxCRLCgq88="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.10.0": {
    "pom": "sha256-Lpc+Tfw7xjjdLmg9qVncK5eSMpe/O49gx/8A1h6sOwc="
   },
diff --git a/pkgs/by-name/sl/slimevr-server/no-grgit.patch b/pkgs/by-name/sl/slimevr-server/no-grgit.patch
index 4ec98d852b1f..7d029e933f33 100644
--- a/pkgs/by-name/sl/slimevr-server/no-grgit.patch
+++ b/pkgs/by-name/sl/slimevr-server/no-grgit.patch
@@ -1,35 +1,25 @@
-diff --git a/build.gradle.kts b/build.gradle.kts
-index 79534cdf..4f298e66 100644
---- a/build.gradle.kts
-+++ b/build.gradle.kts
-@@ -1,3 +1,2 @@
- plugins {
--	id("org.ajoberstar.grgit")
- }
 diff --git a/server/desktop/build.gradle.kts b/server/desktop/build.gradle.kts
-index 9ebb84a7..6130e45f 100644
+index d72fd8d3..7463cd05 100644
 --- a/server/desktop/build.gradle.kts
 +++ b/server/desktop/build.gradle.kts
-@@ -13,7 +13,6 @@ plugins {
- 	application
- 	id("com.gradleup.shadow")
- 	id("com.github.gmazzo.buildconfig")
--	id("org.ajoberstar.grgit")
- }
- 
- kotlin {
-@@ -86,12 +85,10 @@ buildConfig {
+@@ -88,18 +88,9 @@ buildConfig {
  	useKotlinOutput { topLevelConstants = true }
  	packageName("dev.slimevr.desktop")
  
+-	val gitCommitHash = providers.exec {
+-		commandLine("git", "rev-parse", "--short=8", "HEAD")
+-	}.standardOutput.asText.get().trim()
 -	val gitVersionTag = providers.exec {
 -		commandLine("git", "--no-pager", "tag", "--sort", "-taggerdate", "--points-at", "HEAD")
--	}.standardOutput.asText.get().split('\n').first()
--	buildConfigField("String", "GIT_COMMIT_HASH", "\"${grgit.head().abbreviatedId}\"")
-+	val gitVersionTag = "@version@"
+-	}.standardOutput.asText.get().trim()
+-	val gitIsClean = providers.exec {
+-		commandLine("git", "status", "--porcelain")
+-	}.standardOutput.asText.get().trim().isEmpty()
+-	buildConfigField("String", "GIT_COMMIT_HASH", "\"${gitCommitHash}\"")
+-	buildConfigField("String", "GIT_VERSION_TAG", "\"${gitVersionTag}\"")
+-	buildConfigField("boolean", "GIT_CLEAN", gitIsClean.toString())
 +	buildConfigField("String", "GIT_COMMIT_HASH", "\"NOT AVAILABLE\"")
- 	buildConfigField("String", "GIT_VERSION_TAG", "\"${gitVersionTag.trim()}\"")
--	buildConfigField("boolean", "GIT_CLEAN", grgit.status().isClean.toString())
++	buildConfigField("String", "GIT_VERSION_TAG", "\"@version@\"")
 +	buildConfigField("boolean", "GIT_CLEAN", "true")
  }
  
diff --git a/pkgs/by-name/sl/slimevr/gui-no-git.patch b/pkgs/by-name/sl/slimevr/gui-no-git.patch
index f6d9ee12764f..fd5a517ec547 100644
--- a/pkgs/by-name/sl/slimevr/gui-no-git.patch
+++ b/pkgs/by-name/sl/slimevr/gui-no-git.patch
@@ -3,10 +3,10 @@ index 2171bccd..b4db20b9 100644
 --- a/gui/vite.config.ts
 +++ b/gui/vite.config.ts
 @@ -5,14 +5,10 @@ import { execSync } from 'child_process';
- import path from 'path';
  import { visualizer } from 'rollup-plugin-visualizer';
+ import jotaiReactRefresh from 'jotai/babel/plugin-react-refresh';
  
--const commitHash = execSync('git rev-parse --verify --short HEAD').toString().trim();
+-const commitHash = execSync('git rev-parse --verify --short=8 HEAD').toString().trim();
 -const versionTag = execSync('git --no-pager tag --sort -taggerdate --points-at HEAD')
 -  .toString()
 -  .split('\n')[0]
diff --git a/pkgs/by-name/sl/slimevr/no-java-tool-options-warning.patch b/pkgs/by-name/sl/slimevr/no-java-tool-options-warning.patch
index fec9cc51deb5..bf04b0d41694 100644
--- a/pkgs/by-name/sl/slimevr/no-java-tool-options-warning.patch
+++ b/pkgs/by-name/sl/slimevr/no-java-tool-options-warning.patch
@@ -1,13 +1,13 @@
 diff --git a/gui/electron/main/index.ts b/gui/electron/main/index.ts
-index 0210e5eb..a52bbb5b 100644
+index 52bd95fd..26ad5fe9 100644
 --- a/gui/electron/main/index.ts
 +++ b/gui/electron/main/index.ts
-@@ -361,7 +361,7 @@ function createWindow() {
+@@ -371,7 +371,7 @@ function createWindow() {
  }
  
  const checkEnvironmentVariables = () => {
--  const to_check = ['_JAVA_OPTIONS', 'JAVA_TOOL_OPTIONS'];
-+  const to_check = ['_JAVA_OPTIONS'];
+-  const disallowedVars = ['_JAVA_OPTIONS', 'JAVA_TOOL_OPTIONS'];
++  const disallowedVars = ['_JAVA_OPTIONS'];
  
-   const set = to_check.filter((env) => !!process.env[env]);
+   const set = disallowedVars.filter((env) => !!process.env[env]);
    if (set.length > 0) {
diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
index 8a19904fad5b..031769b7c244 100644
--- a/pkgs/by-name/sl/slimevr/package.nix
+++ b/pkgs/by-name/sl/slimevr/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "slimevr";
-  version = "20.1.0";
+  version = "21.0.0";
 
   src = fetchFromGitHub {
     owner = "SlimeVR";
     repo = "SlimeVR-Server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8ti1uyDtgf9JuWurAkE0Twj3/ROOd9ai94htEvoVo50=";
+    hash = "sha256-LOlK4K61/dDK4oiTuk4PDWMWjuWeTZVBhOLImRuL3dg=";
     # solarxr
     fetchSubmodules = true;
   };
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-Y8TSsoXqRxexar9uFKHiIuogAuLSTMqK9blFbMVTwOE=";
+    hash = "sha256-6BTvNGDOGjF/k+eLk8WK9nmnJ2wonP6xyRXPB4xaveA=";
   };
 
   patches = [
