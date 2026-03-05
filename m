From: =?utf-8?q?Tim_H=C3=A4ring?= <tim.haering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stirling-pdf: 2.4.5 -> 2.6.0
Date: Thu, 05 Mar 2026 15:59:04 +0000
Message-ID: <496929.patch.c26a892ada69@nixpkgs.nixlore.dev>
In-Reply-To: <496929@nixpkgs.nixlore.dev>
References: <496929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496929/commits/c26a892ada69d2c05b0405a7de911ac629da968d
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/deps.json        | 2622 +++++++++--------
 .../st/stirling-pdf/fix-desktop-file.patch    |   22 +
 pkgs/by-name/st/stirling-pdf/package.nix      |   26 +-
 3 files changed, 1506 insertions(+), 1164 deletions(-)
 create mode 100644 pkgs/by-name/st/stirling-pdf/fix-desktop-file.patch

diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
index 14c517b0bff8..da1cb057d41b 100644
--- a/pkgs/by-name/st/stirling-pdf/deps.json
+++ b/pkgs/by-name/st/stirling-pdf/deps.json
@@ -5,69 +5,94 @@
   "net/shibboleth#parent/11.3.5": {
    "pom": "sha256-eiTicASF7qCHNw8dym/gKR14k9OMEaq/6Xd4T9k7gIw="
   },
-  "net/shibboleth#parent/11.3.7": {
-   "pom": "sha256-YRcPQwIPF4uF3+DWUpS4TkMy9/tmUYiaO8p/4abw634="
+  "net/shibboleth#parent/17.1.6": {
+   "pom": "sha256-aNv/XNcQQnaE2RkPqDD+f6Qeh4bw3L4KnFCJ4eOHw8g="
   },
-  "net/shibboleth/utilities#java-support/8.4.2": {
-   "jar": "sha256-yuOop5yHil1sW0ml/TzqlMTX+YYhtfDZqp+3XaXFIxs=",
-   "pom": "sha256-5ydppKt4Y2/xwNt3CPd7o1yikQ6JrEDOCki4BN50iU0="
+  "net/shibboleth#shib-networking/9.1.6": {
+   "jar": "sha256-Ww5GLaPgvmLBGQR4SLTo5a8OJfXjCby05QaTioYzj74=",
+   "pom": "sha256-8FG81s/DfZGF1YpnTOh5iZ2doFWhbbPBLJqsHK6C2oU="
+  },
+  "net/shibboleth#shib-security/9.1.6": {
+   "jar": "sha256-kOubnfH+6FFByJ+2YsT6oP4h3YYpT36OFmq4mPasZ9A=",
+   "pom": "sha256-Dr66teDUxKCJjrIIgYn8noqlTCVVamzF+QDmoPWEeOE="
+  },
+  "net/shibboleth#shib-shared-parent/9.1.6": {
+   "pom": "sha256-j4sB3+mRMM0/QoznqI6NOrx3sqxXVUrdc8b16RMcpWg="
+  },
+  "net/shibboleth#shib-support/9.1.6": {
+   "jar": "sha256-xlSJQYwyKJxfp6f+sa2NUHXk4K0U/RcLlZ61krU/BVo=",
+   "pom": "sha256-riBk/pidZt1CAKUWtTE5YzWAT+16mEIWTwpdDVSf7PU="
+  },
+  "net/shibboleth#shib-velocity/9.1.6": {
+   "jar": "sha256-mVU61oIHyVUhkSilUh3Oxi1HbaVlCao6VIpmI0AtdhU=",
+   "pom": "sha256-8UOidJfxQAGbjkNG+XagOfJISPIJFrwzHNj15ygbo4Q="
   },
   "org/opensaml#opensaml-bom/4.3.0": {
    "pom": "sha256-TfzHzZaiZFxuKN+fFm8OWysaRKoQmzEAzbDuF+AeAtI="
   },
-  "org/opensaml#opensaml-core/4.3.2": {
-   "jar": "sha256-QtjxDjv80u1zajcpIwPcVrdna3I9CldLXhW0YfreeJ8=",
-   "pom": "sha256-u9eYbWEIe2sCKUehAexyxM1Q/SMSm4wnE+WvpQ7zQ54="
+  "org/opensaml#opensaml-core-api/5.1.6": {
+   "jar": "sha256-NY2Z8rkgSj9EplQqKhGzzoCTKLq3xveKjQnpk7W2EjI=",
+   "pom": "sha256-KLydV1CtSAjvRiPnua7lbNwvXWbYbSxsSfB7X3nt1hg="
   },
-  "org/opensaml#opensaml-messaging-api/4.3.2": {
-   "jar": "sha256-gAPl6yhKX8n5I4Y+W55R4VEKTZyVO3dF/G5AUwROZ3A=",
-   "pom": "sha256-04qIyb+SwHc4dPiOI+qLaeVt84373Vyiq3s85+jozkY="
+  "org/opensaml#opensaml-core-impl/5.1.6": {
+   "jar": "sha256-p9Py9PeDT6qobb8jK9uLX3/bdjOwaqiWInmWicl+rPw=",
+   "pom": "sha256-lDTcZGlRP9OnrTuvPCOxCk0DUjg1YHhLR6OcPGHUt+0="
+  },
+  "org/opensaml#opensaml-messaging-api/5.1.6": {
+   "jar": "sha256-O4XvHBaRIIm85hCbzXBxJASSFmTzI+ODrO7A7AeXly4=",
+   "pom": "sha256-A7jojHwsel7XGAp7fbM3FXZ9I85amClvWzjZ26meNd4="
   },
   "org/opensaml#opensaml-parent/4.3.0": {
    "pom": "sha256-Xp2y8tw5OINadvUzSZfXnIeBURyLaMH232s4QwaQAxk="
   },
-  "org/opensaml#opensaml-parent/4.3.2": {
-   "pom": "sha256-mzgDyI0od7zRfa64L6EAuaQwCaQym9ZAd2nTFFIQVas="
+  "org/opensaml#opensaml-parent/5.1.6": {
+   "pom": "sha256-1k/F9INWa1g1+d2UHHFgbJftsIKD3OI7Cn+ezOQxV9Q="
+  },
+  "org/opensaml#opensaml-profile-api/5.1.6": {
+   "jar": "sha256-dur3E8hULBZJZYzwDkXs08GYEvJmy9swbarhG/b2o+c=",
+   "pom": "sha256-b6x+EVSFJyNYQzzZ0a4vY9UbjQMZokb7lIdmlK+wI8s="
+  },
+  "org/opensaml#opensaml-saml-api/4.3.0": {
+   "pom": "sha256-hrUKkkxqSM1wzsy+3khWt4PS+uJUWQkK///VY860nV8="
   },
-  "org/opensaml#opensaml-profile-api/4.3.2": {
-   "jar": "sha256-yvPpXhwb9FzuEKJAYX0uvJHFa9b4PEqn++jBihR8opM=",
-   "pom": "sha256-ju/kO89nVDO2PvrI/AxHICbAhpLxKJSXX2/he+dSiVg="
+  "org/opensaml#opensaml-saml-api/5.1.6": {
+   "jar": "sha256-lPBZ8oagnmdj2wpGOLETOH8dxBBHynrR+jdALZhWtO4=",
+   "pom": "sha256-AJuIQlzZcbavF4SqEBYuuyd6/4vkGOHvFrldSKfmP8A="
   },
-  "org/opensaml#opensaml-saml-api/4.3.2": {
-   "jar": "sha256-h6j/5olH5DQ1Brr0bMoCh/1EF1RQl0Kl19cW5Zpjj7A=",
-   "pom": "sha256-Ni97kChcd1dA7cjliGI3ofedQZ5z9Tt5LjRrguIPypQ="
+  "org/opensaml#opensaml-saml-impl/4.3.0": {
+   "pom": "sha256-xXkdPjmSgcUM688VsRD0di1o8N4t7N8toHpQb21PndE="
   },
-  "org/opensaml#opensaml-saml-impl/4.3.2": {
-   "jar": "sha256-j/rUHxrQkyNY3dVdnilGXsrmcuhEOSFnBwbPqvVJ/0M=",
-   "pom": "sha256-GqQv9GEzRc+jW5bHpLP7mzCRABVOo+qACgcKsBWDN+U="
+  "org/opensaml#opensaml-saml-impl/5.1.6": {
+   "jar": "sha256-z1cqxCYb97Jgnjb87IAC3CUTeu+za35FCcHuInLzc30=",
+   "pom": "sha256-WsNwzuck0q/9QTgSZvNJNryeS/V7zz4nwnjXAHeXO2I="
   },
-  "org/opensaml#opensaml-security-api/4.3.2": {
-   "jar": "sha256-TJCQ+hHpiphKgCFX3GQHcdZLORcSBul8y3yh9rfTiVU=",
-   "pom": "sha256-HhIIzKOaPQOPnhQFoM6RC/DZ88Q79vJj08f0SyVrlMI="
+  "org/opensaml#opensaml-security-api/5.1.6": {
+   "jar": "sha256-WRp/0A2Ob8OwRYYQkSGtWiqlo3DeQb/L4hcMIKTxfzY=",
+   "pom": "sha256-p2+jySSXit4I2+HjqLPX5G32LBAKcx4nUMFmQ3R+ms4="
   },
-  "org/opensaml#opensaml-security-impl/4.3.2": {
-   "jar": "sha256-73+ogfVTwlvEjtpprMMz5vYIs12+yEji4RfCelcsgxw=",
-   "pom": "sha256-0iqRfZCO9gOso3BI4zjLVa3r6PzszTXuQawE1wAZ8gA="
+  "org/opensaml#opensaml-security-impl/5.1.6": {
+   "jar": "sha256-PTI7fOq8+MvAPgVR0MB3+7S5r6aHTf6ZiJjot1Yf+So=",
+   "pom": "sha256-75bpXyDyXyq0m1nzuqJttMLGmcbhTseg5uXzvHNj/l4="
   },
-  "org/opensaml#opensaml-soap-api/4.3.2": {
-   "jar": "sha256-/+0SSF4rBELKFdKXXmbPjZAqfII/jt0Nh/DeiUZjGeo=",
-   "pom": "sha256-TCa5Ctcu5rkBkccZKjOBCyyEo1NCns837RXmxm+R3J8="
+  "org/opensaml#opensaml-soap-api/5.1.6": {
+   "jar": "sha256-iTZQK4KevjruTlhjxY7DoavTKO7boRJi0bU8lpsSesY=",
+   "pom": "sha256-NaUOG8SvqQxiuE4udAql31PegaRljeAAn7fw6kS9rO4="
   },
-  "org/opensaml#opensaml-soap-impl/4.3.2": {
-   "jar": "sha256-LgPGZQG1hR0baKSs/YyGyY7lwNT0kwVFZ9gb2qyh7VI=",
-   "pom": "sha256-kgRZjJTdZ9blbF+TIAt2jKgTRY2iRmj1rJNdNZZP9xo="
+  "org/opensaml#opensaml-soap-impl/5.1.6": {
+   "jar": "sha256-viV1dvA/lhUtX99P6K+t2ynpYvQMaZ8DpVUhcZpob+Q=",
+   "pom": "sha256-tehuGTUBL8IZH3u5DYz4Ru+5zIIFMXCOMhru3UDcnwY="
   },
-  "org/opensaml#opensaml-storage-api/4.3.2": {
-   "jar": "sha256-k7ryOuXhzf54mCafeXHcJX/eeobVcXk86+NFNPgr5oI=",
-   "pom": "sha256-ZPhIoY9G76DR6kVAmqy3yPklgJfo/bcdCb+XgM6iZ6s="
+  "org/opensaml#opensaml-storage-api/5.1.6": {
+   "jar": "sha256-WDucdSqeGVk3+i63zjXTEz1VASr1pSgyIDUykUpoxYs=",
+   "pom": "sha256-bkxutjl4NC28TWCfXT1zugOS4RJtI7bcgt9KNkzrZhw="
   },
-  "org/opensaml#opensaml-xmlsec-api/4.3.2": {
-   "jar": "sha256-wt5Rksa9B1/nUrZSwZP9S/05QEQ6VnxWrrLlmOnMkCc=",
-   "pom": "sha256-aGySROhr5nyBNCTf6M0BnAxaIF7FTjgHjXWTO79TszQ="
+  "org/opensaml#opensaml-xmlsec-api/5.1.6": {
+   "jar": "sha256-5Z62Vb0/a/+MFQp4GAB2YkU0mqD6syywRl59IgP6+GE=",
+   "pom": "sha256-0tHFYo4LMh7YT7sFOv/lBApMy8jydZ+/MFRyN4tmc3U="
   },
-  "org/opensaml#opensaml-xmlsec-impl/4.3.2": {
-   "jar": "sha256-dYjVIWfxoyGSNSnHAvcfnwx4HnspMx1uM5c5Szo60Wc=",
-   "pom": "sha256-p8Qr8gu9VKhifsK5FPj6f2jQ1dP4JXeNhNKndCZMdEs="
+  "org/opensaml#opensaml-xmlsec-impl/5.1.6": {
+   "jar": "sha256-emdGM8hYG1nGzp4U7Y2W6y1wxW03rU2hSSV5v1dlK4A=",
+   "pom": "sha256-bmywWOHZroZQYymviIzY232xu6QG1vKh9du234BARyg="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -106,40 +131,19 @@
    "module": "sha256-iSv7fB4a8yrjtFj9qVOJ9WQYay1MzWIJcEb8aQzUmmg=",
    "pom": "sha256-NTKvUMPFnvvGcJGqfAyDROj4u3wEqg8Yrd2rzQWR7qA="
   },
-  "com/fasterxml#oss-parent/69": {
-   "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
-  },
-  "com/fasterxml/jackson#jackson-base/2.19.4": {
-   "pom": "sha256-oiH4cFNq9OnLxLLDiUDpDE9XgczOa3UMisMMygsxd2o="
-  },
-  "com/fasterxml/jackson#jackson-bom/2.19.4": {
-   "pom": "sha256-srOsxSG2d/MShDMHZjEmmvkPKM+no4SeP/mekZDzzyk="
-  },
-  "com/fasterxml/jackson#jackson-parent/2.19.3": {
-   "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
-  },
-  "com/fasterxml/jackson/core#jackson-annotations/2.19.4": {
-   "jar": "sha256-qyY4P6PBDA3x/9G7A12BFhwFmxr3GSfXPCRHPAWLqhY=",
-   "module": "sha256-O8Y10CJDzhXPR0SPPNEuH0jRNc91nuNimRe0itUwGM0=",
-   "pom": "sha256-6kG6JNzVdd6ygL+IlYPS2wh12xYW9kAr8MzpuxlyeWA="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.19.4": {
-   "jar": "sha256-Rmrk3E9wVPUVJfQhHfQR2aZNZcwWmZXTK/SeIOb1huU=",
-   "module": "sha256-xl2MefyKC8RQM1vPvzOVj4e3vyoI5gPBoOirhyexLfY=",
-   "pom": "sha256-hjwE2k0N052I7HQRzernB0H4GrmMTciGxc7lsaswzdc="
+  "com/fasterxml#oss-parent/70": {
+   "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.4": {
-   "jar": "sha256-t4HEMb6HDesL+EQh6Z53TCVqcB9LpnjfgCSPVc0W/3Q=",
-   "module": "sha256-/YuUFZlve545fZpUhIokaDu2qdqq3w7OE89hLXGuqbw=",
-   "pom": "sha256-Nrlj3dJhedQIIIFR4lrpEOIy/8Bc/SizB9FGM6fvXss="
+  "com/fasterxml#oss-parent/73": {
+   "pom": "sha256-SG2NomL0LJwA8+fP/xRxRzNHz8ae3X8GT8lxlN4p1m4="
   },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.19.4": {
-   "jar": "sha256-kaHy8bWVxNXJAqfW04M1Sjupv4exm98dRz9VMG95xuU=",
-   "module": "sha256-sbFfNIEqSspoFLcb1UA7TynYqmo13VzKWy5tyVGUVHQ=",
-   "pom": "sha256-z0mvoWn/eNKS5nwQnLdLP8lGB6Nd7dmxSyQBtIQsnao="
+  "com/fasterxml/jackson#jackson-parent/2.20": {
+   "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.4": {
-   "pom": "sha256-kGeaTt1w4qAbLlArdC0YgSOos6B/SDSfnP7stS0kXE0="
+  "com/fasterxml/jackson/core#jackson-annotations/2.20": {
+   "jar": "sha256-lZov+y1ZFDb1Hxg8alIfyJNHkS9xG/DK4AjN8EXZUxk=",
+   "module": "sha256-wHDxTsg1jQlcAurootZcsAzLoOXFqnOwASlDM/5GiXE=",
+   "pom": "sha256-TXQMRHjdCNCJ7NxtBjIopVoRp+jkl9pDOPhy+BFXlKQ="
   },
   "com/github/jk1#gradle-license-report/3.0.1": {
    "jar": "sha256-EV7wwu5CsShScbtbJA3hH5gKf6ECG1rhyfnPvkh1aqo=",
@@ -214,6 +218,10 @@
    "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
    "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
   },
+  "commons-logging#commons-logging/1.3.5": {
+   "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
+   "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
+  },
   "dev/equo/ide#solstice/1.8.1": {
    "jar": "sha256-bluizOgTvh1xzNwuzz5JJxsU5pG/u7GhFM86MOdzsQ0=",
    "module": "sha256-pnYDnqavCPJXtG4Hwr8VcaRqTUtbnMuGw/yY0H+v6hs=",
@@ -311,6 +319,9 @@
   "org/apache/commons#commons-parent/72": {
    "pom": "sha256-Q0Xev8dnsa6saKvdcvxn0YtSHUs5A3KhG2P/DFhrIyA="
   },
+  "org/apache/commons#commons-parent/81": {
+   "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
+  },
   "org/apache/commons#commons-parent/85": {
    "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
@@ -323,12 +334,12 @@
   "org/apache/httpcomponents#httpcomponents-parent/14": {
    "pom": "sha256-Xc62qyBqQZF5Jz8V0NK0cvlHK7t0fGyLfpbar3jMRSc="
   },
-  "org/apache/httpcomponents/client5#httpclient5-parent/5.5.1": {
-   "pom": "sha256-4O4QIcIIMoq/dcPd0fLx0xR24Pm/zIifoep5v/tzFtU="
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.5.2": {
+   "pom": "sha256-pD7Et+J1rDBoDhaYVKRqDGKRoTf/lCTqwC+xepiigiI="
   },
-  "org/apache/httpcomponents/client5#httpclient5/5.5.1": {
-   "jar": "sha256-Lh5dDM9g0Hi6xuOwKQdq+oQzpqbZPu/bRrzlByC1i30=",
-   "pom": "sha256-84HRveWBuzaZLxRnSprIj3Nis+NcSKmYBbxW4d+TFkc="
+  "org/apache/httpcomponents/client5#httpclient5/5.5.2": {
+   "jar": "sha256-Wuw/NEfsgW5ZPjgLWfvj5CCDMYr2shW8F3OG93QvYUY=",
+   "pom": "sha256-7RT0qBxaDqEFdNMcbhbM7I7pQni8lpsVF4yuqO4/4YQ="
   },
   "org/apache/httpcomponents/core5#httpcore5-h2/5.3.6": {
    "jar": "sha256-R5qKpeb5kDCipEamjR9iMgaYkydG+BH8ZWoeoGuUGE0=",
@@ -427,6 +438,11 @@
    "jar": "sha256-VemJxRK4CQd5n4VDCfO8d4LFs9E5MkQtA3nVxHJxFQQ=",
    "pom": "sha256-fin79z/fceBnnT3ufmgP1XNGT6AWRKT1irgZ0sCI09I="
   },
+  "org/jspecify#jspecify/1.0.0": {
+   "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
+   "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
+   "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
+  },
   "org/junit#junit-bom/5.10.2": {
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
@@ -439,14 +455,14 @@
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
-  "org/junit#junit-bom/5.13.0": {
-   "module": "sha256-v3UwQWgCi0oJde+GVIArFVrq5H5pT2iUJfTFqfHj6IU=",
-   "pom": "sha256-1I9UvAWY2rDpGg2XXH18lUZm6sT+5jlBh24/kuoeWcY="
-  },
   "org/junit#junit-bom/5.13.1": {
    "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
    "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
   },
+  "org/junit#junit-bom/5.13.3": {
+   "module": "sha256-XchNdO+YHQI8Y56wy8Sx+e+JEDQofOGxAe/7vA8VNLQ=",
+   "pom": "sha256-47k+m7iHGWnPEcDo/xD1B4QdsYhcoQV44pCEb2YP1o4="
+  },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
@@ -509,33 +525,28 @@
   "org/springdoc/openapi-gradle-plugin#org.springdoc.openapi-gradle-plugin.gradle.plugin/1.9.0": {
    "pom": "sha256-tl5WbBE1MB1a3ZBIt2+eSkYygpKKJ27CMFDL64QIWd0="
   },
-  "org/springframework#spring-core/6.2.15": {
-   "jar": "sha256-7+vtYJkq7wC/uIhx6OpZBChCWqQtTNvty4jKPkfPBbA=",
-   "module": "sha256-u6GcNNaHEXLme+gXreYVmNHYVJQS5nHVM35WPPEMJUQ=",
-   "pom": "sha256-sY2BOckW6c7cMVOKFTd+HYBJtNd7EUxFLObPT/IK/nc="
-  },
-  "org/springframework#spring-jcl/6.2.15": {
-   "jar": "sha256-HDLWje7EwGlX4zEdMv8FkK4DhEtJ5cLh2hVCSEEWW8s=",
-   "module": "sha256-uk+M4Nnn3Dnb3Tg+z3wmI2CPhvpIh9aEC053BuXJbz0=",
-   "pom": "sha256-9DqwJv4y60AHbkYHaZtj2X61vxiQNSYh+4TslcoT9y0="
+  "org/springframework#spring-core/7.0.5": {
+   "jar": "sha256-dox6MzPdozICiyCtklwv3TyJ7616Haq2XrK+t2LjvD4=",
+   "module": "sha256-Vzycajt6Jtj3RkV5S3vMUjtZgshwbEZAVvyKQpb869k=",
+   "pom": "sha256-sZvCFRrUzT1q+cO+vRdTnrfJGZavgVRZhEYcvXPKKkY="
   },
-  "org/springframework/boot#org.springframework.boot.gradle.plugin/3.5.9": {
-   "pom": "sha256-soBY18HCF9zBhky/HQphRqGKKmXhnVl5plY6nl5yhj0="
+  "org/springframework/boot#org.springframework.boot.gradle.plugin/4.0.3": {
+   "pom": "sha256-H6v3HtC/bsNnHNQl5cyQgfcg+ScusWbhDZ5CAs6k7v0="
   },
-  "org/springframework/boot#spring-boot-buildpack-platform/3.5.9": {
-   "jar": "sha256-qH+FXralgw3LyUpB9/E3WTH1KTpW5z4tcX2lJIA4ta4=",
-   "module": "sha256-qjloEVIYB2gIFZo6/0hj7EpPE/X1yCfA2bt3lLdEZMU=",
-   "pom": "sha256-Qr42AAthXmSeyjV4hk3lsW58mOCN3ccuaUm3y6ISWLA="
+  "org/springframework/boot#spring-boot-buildpack-platform/4.0.3": {
+   "jar": "sha256-jnVZC2vCtxuuED6XdVm++u8lrhPQvMrzDqhCncqpqGw=",
+   "module": "sha256-e3OcJfSZwJRSEb7HSEyzAhqXDCQB0iKiaL/SgprX1Fg=",
+   "pom": "sha256-PMuhnQjJok0kv3hVZcqGxaURLkk2OqTVhkiSFobPnx8="
   },
-  "org/springframework/boot#spring-boot-gradle-plugin/3.5.9": {
-   "jar": "sha256-16UgE44dPrP0RHEKxMiGlEYcni9bssmT8vuqw+tpCWU=",
-   "module": "sha256-gAxkM01wgv5WUrzVgV4eoC1a2YADf8Yuas4Lxj2YaXw=",
-   "pom": "sha256-hgVj2lNhkvksergNc9RRVT5j5j8UQOj6KD9kpZ9v9MI="
+  "org/springframework/boot#spring-boot-gradle-plugin/4.0.3": {
+   "jar": "sha256-PoVg7C64vtyorBUflxqfYotkxDPxpMG51isw/DkqYCE=",
+   "module": "sha256-rrZ9yzFKh4y5xvnpZ9+xUzOJsOSfIUIV1YJ2l+G6lgE=",
+   "pom": "sha256-7U1j+l9MlZIly9M0gFVHDetu86skUYcJ4uMvGvRJ3c4="
   },
-  "org/springframework/boot#spring-boot-loader-tools/3.5.9": {
-   "jar": "sha256-QSvYBEDl9+FyS/gwVL0cCCanQc6r0PEsGW74DM9bFhk=",
-   "module": "sha256-MVrTuxbO3a3+UHJrMBI2mGijBQ1Y6CxomprDOaGxM1U=",
-   "pom": "sha256-PrgxyGRLOz7p0uXLfq+AJj6g8fopHNhWEWQH0gPKOMI="
+  "org/springframework/boot#spring-boot-loader-tools/4.0.3": {
+   "jar": "sha256-61KawYnCEytn8jNhkawCg+s5Yhv9wBQkU+d5XuJX99M=",
+   "module": "sha256-DO+MfzMmLzVdA+KSagbwT9ssOzMX54J1sdZ7pgb47cs=",
+   "pom": "sha256-j9ZZ0ef7gbreM0tNZhYCxS0YfPcdaMNcBcOtto0wScY="
   },
   "org/tomlj#tomlj/1.0.0": {
    "jar": "sha256-Mml8dWeykhxHNnioILE/xkcAqoe7FFdu60jQ7VhHz9Q=",
@@ -544,38 +555,47 @@
   "org/tukaani#xz/1.9": {
    "jar": "sha256-IRswbPxE+Plt86Cj3a91uoxSie7XfWDXL4ibuFX1NeU=",
    "pom": "sha256-CTvhsDMxvOKTLWglw36YJy12Ieap6fuTKJoAJRi43Vo="
+  },
+  "tools/jackson#jackson-base/3.0.4": {
+   "pom": "sha256-bLWTmjOUsy9wEeFSFY9uAql5xmE46if/j01qLcnQYAU="
+  },
+  "tools/jackson#jackson-bom/3.0.4": {
+   "pom": "sha256-Jr5k2Yj1MyYLcR7jp9t1nJ5EAq6K48UMIx+QnvIkP6M="
+  },
+  "tools/jackson/core#jackson-core/3.0.4": {
+   "jar": "sha256-4HQo3zxgj5CjnwMNFHVc6lFLlE6BSLL5XJUh4ILGlZs=",
+   "module": "sha256-guPo6QKYSMao5XtBrV5evKq613X2T0egol/guJZY9gI=",
+   "pom": "sha256-921CDkXcjyHDNx+wkMBSHR382c49Nt1rMC38xFZmAtk="
+  },
+  "tools/jackson/core#jackson-databind/3.0.4": {
+   "jar": "sha256-vSFZk5tBNlFBW7nE4I8UqsdXSACK+buVhVkYo72SR00=",
+   "module": "sha256-BS3OOXvRtl+SOxP81wjZ/u7R2oLM6BbznhAv7EXJHk4=",
+   "pom": "sha256-R/2nj2mX5wSLCl5HOKHKQ3lEPqV7P94wmpHACyLwTYM="
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ch/qos/logback#logback-classic/1.5.22": {
-   "jar": "sha256-h18xxLTcSYCOUDSQcBohzuPnJ5gA2cdmAdqCaFNC5Us=",
-   "pom": "sha256-50vZc0HgSY7vwDzn/gY2W8MTA4URDyg6SrXk5Mx03tk="
-  },
-  "ch/qos/logback#logback-classic/1.5.25": {
-   "jar": "sha256-kxY9haCXLj1IEzha8tA3vJTu0FQsTXSrwTGDDISvBw4=",
-   "pom": "sha256-QbKhfu+iqmpT5L4jdPHTbd4bwyuch6bSrdCKEkQJnxE="
-  },
-  "ch/qos/logback#logback-core/1.5.22": {
-   "jar": "sha256-dWG3pSU2RhKWb/OCP4xiqBoyYnQtRVMB9HknPvVVcLg=",
-   "pom": "sha256-pvNkcaYMUESMURI07jpJs+YzuYKM7NuO111F4lq8I/o="
+  "biz/aQute/bnd#biz.aQute.bnd.annotation/7.1.0": {
+   "jar": "sha256-9pwt46aVwRPRJayAU8kqaAo86dAuolhFCVzy1GJqdmM=",
+   "pom": "sha256-WCLfSRg9+SK6Wa53Oi2Mzrhq4eIPQfGYcxMd0YJJT3o="
   },
-  "ch/qos/logback#logback-core/1.5.25": {
-   "jar": "sha256-rrhtdJk2qWCh7Il6qCH+YRq2sQXxFwrTNK5ercS9aJw=",
-   "pom": "sha256-vGGVG1GfaQkw6kUsYfHPGMTirXa/H1EHk8DXUpxXpqY="
+  "ch/qos/logback#logback-classic/1.5.32": {
+   "jar": "sha256-LUz1ktt4vi3k1hQENML+wXDcsWoJ6Mi3sgfb9eMbhIo=",
+   "pom": "sha256-0jsnLnBXYPg1cRB2RB5qipsS7QkA4bphigzWvPehYmo="
   },
-  "ch/qos/logback#logback-parent/1.5.22": {
-   "pom": "sha256-pSlOXwZyowtUHrCJIXA/luORyJAsef/+WO7Z4wzsWXk="
+  "ch/qos/logback#logback-core/1.5.32": {
+   "jar": "sha256-apBNV3jQ42GpaS+cvmixsGIK4PPtouwu0JECdVvwNsQ=",
+   "pom": "sha256-Hzk8RBRFhWm1O1LrMpe/6GGwAGb1nW0rq/In62XaP7g="
   },
-  "ch/qos/logback#logback-parent/1.5.25": {
-   "pom": "sha256-Hz38PNgxsihqqsWTb38lZvHLiPEuvOKZEKBYVSzxC2M="
+  "ch/qos/logback#logback-parent/1.5.32": {
+   "pom": "sha256-Cyy+YG4Jm4sADCr14AeTb7OVXQzl5rsIbamyPUjFa6w="
   },
   "com/adobe/xmp#xmpcore/6.1.11": {
    "jar": "sha256-j3AzxXm5n6DZ1t3LlEiHW15LV3w1AAInjORpl9Z4tzc=",
    "pom": "sha256-cZEYGCECwlM+kqL2fANRAmTmFgVxpzishj51cSQXMj0="
   },
-  "com/bucket4j#bucket4j_jdk17-core/8.15.0": {
-   "jar": "sha256-MkeEbF9GVXQqREK7gYi8OfFkA2p2J+5d5xajrHEFivc=",
-   "pom": "sha256-AamKlD7w22ppgKVZItM6x/lHYvL9O6bxGXbzsdOBV18="
+  "com/bucket4j#bucket4j_jdk17-core/8.16.1": {
+   "jar": "sha256-02+TX59P1X+q/Y8/un4Ja0TXpSvpNrSCBXq1Kp0wzYs=",
+   "pom": "sha256-FaruBy3wO24iz1qZQRu4k+ucbIuMO5Gnis30+YbBN2g="
   },
   "com/coveo#saml-client/5.0.0": {
    "jar": "sha256-cgI4UPOCtJ2FbfvKbBKym87l6gmJQEQleG4UbkuUXIo=",
@@ -585,122 +605,100 @@
    "jar": "sha256-5Ru0VO0I6iv8w60UfQiK0apzqZngByVj+K5QAhovyts=",
    "pom": "sha256-fqXDxPtl2ERBve2oMsDprgToozurEcr4J6tOWXtjsu0="
   },
-  "com/fasterxml#classmate/1.7.1": {
-   "jar": "sha256-zDKZ5d9PwkGA5pR3yJDQfTjbed0t7MDvIOdKmGiXwKE=",
-   "pom": "sha256-z4m9p/hn2IUOK5Ma8VEcCXX2obhVB6oL/0F5ZQHHpkI="
-  },
-  "com/fasterxml#oss-parent/58": {
-   "pom": "sha256-VnDmrBxN3MnUE8+HmXpdou+qTSq+Q5Njr57xAqCgnkA="
+  "com/fasterxml#classmate/1.7.3": {
+   "jar": "sha256-dfvaRUVvEj+24gKKYYlELY0HMLNXrc5MCm1+eJ9wZps=",
+   "pom": "sha256-uks8C7wF6QafyjRpdQ0OIipWxIe+cVry7bQyGPrv23A="
   },
   "com/fasterxml#oss-parent/68": {
    "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
   },
-  "com/fasterxml#oss-parent/69": {
-   "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
-  },
   "com/fasterxml#oss-parent/70": {
    "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
   },
-  "com/fasterxml/jackson#jackson-base/2.19.4": {
-   "pom": "sha256-oiH4cFNq9OnLxLLDiUDpDE9XgczOa3UMisMMygsxd2o="
+  "com/fasterxml#oss-parent/73": {
+   "pom": "sha256-SG2NomL0LJwA8+fP/xRxRzNHz8ae3X8GT8lxlN4p1m4="
+  },
+  "com/fasterxml#oss-parent/74": {
+   "pom": "sha256-FB448HLnvYdAaGPHRGN6Y9Jf5jqYwQPTm4NedPzBbp0="
+  },
+  "com/fasterxml#oss-parent/75": {
+   "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
-  "com/fasterxml/jackson#jackson-bom/2.17.2": {
-   "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
+  "com/fasterxml/jackson#jackson-base/2.20.2": {
+   "pom": "sha256-2h3M8cF7Sx/XPEiKaRH93ekBcrRvgbbdbUchrAgzDfQ="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.4": {
-   "pom": "sha256-srOsxSG2d/MShDMHZjEmmvkPKM+no4SeP/mekZDzzyk="
+  "com/fasterxml/jackson#jackson-bom/2.19.1": {
+   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
   },
   "com/fasterxml/jackson#jackson-bom/2.20.1": {
    "pom": "sha256-DGRn7UyMc5JSTOcDymzj7YhZbuw5DxOwwmTy+WEwilQ="
   },
-  "com/fasterxml/jackson#jackson-parent/2.17": {
-   "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
+  "com/fasterxml/jackson#jackson-bom/2.20.2": {
+   "pom": "sha256-izQ6yh3LT3KLlMxzgxmYMOPTorDQdzQ3h+7iIAkYtB4="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19.3": {
-   "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
+  "com/fasterxml/jackson#jackson-bom/2.21.0": {
+   "pom": "sha256-KLBsTl9RMwxPztKzvWGUGIz9I3Bo6hflkhORZFN3If8="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.19.2": {
+   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
   },
   "com/fasterxml/jackson#jackson-parent/2.20": {
    "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.19.4": {
-   "jar": "sha256-qyY4P6PBDA3x/9G7A12BFhwFmxr3GSfXPCRHPAWLqhY=",
-   "module": "sha256-O8Y10CJDzhXPR0SPPNEuH0jRNc91nuNimRe0itUwGM0=",
-   "pom": "sha256-6kG6JNzVdd6ygL+IlYPS2wh12xYW9kAr8MzpuxlyeWA="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.19.4": {
-   "jar": "sha256-Rmrk3E9wVPUVJfQhHfQR2aZNZcwWmZXTK/SeIOb1huU=",
-   "module": "sha256-xl2MefyKC8RQM1vPvzOVj4e3vyoI5gPBoOirhyexLfY=",
-   "pom": "sha256-hjwE2k0N052I7HQRzernB0H4GrmMTciGxc7lsaswzdc="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.4": {
-   "jar": "sha256-t4HEMb6HDesL+EQh6Z53TCVqcB9LpnjfgCSPVc0W/3Q=",
-   "module": "sha256-/YuUFZlve545fZpUhIokaDu2qdqq3w7OE89hLXGuqbw=",
-   "pom": "sha256-Nrlj3dJhedQIIIFR4lrpEOIy/8Bc/SizB9FGM6fvXss="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.19.4": {
-   "jar": "sha256-mY5lKAbEnKWeK2QyxO3DdYDEcCy2GJ0Q5gU9C3mCwuc=",
-   "module": "sha256-7pwBtlf08SABWSPU13de5bYbBs2jBaUng4mRUYEpl90=",
-   "pom": "sha256-tvnrtjZxlRifAGn/fsJQX7Bz0I/u/MEWkEI3CMsyi08="
-  },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.19.4": {
-   "pom": "sha256-6+kV9ShaBTWeRtY65/JtsVtduWerGZTXJzpxK/VdufA="
-  },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.19.4": {
-   "jar": "sha256-wODcMDn5o3oJmyYCg4+DPqjBXFZEWg61Rj0Mfgw1XaI=",
-   "module": "sha256-+9bh51/KMUJa05EgsGLCjmNCPuWSdERFrgvsP28vtZo=",
-   "pom": "sha256-awJnxRn1/F5oYQzUt/fKPCIv6NtYJ2d5CuXBtjMLrvg="
-  },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.19.4": {
-   "jar": "sha256-Bwr018NFz5df94MTgFBnjmGU5buIq0iThdAxGl/LFYU=",
-   "module": "sha256-wTcqnONgOXNiSI0CZmxyPMGEJZ56SCzVebJg/Tsydh8=",
-   "pom": "sha256-UQHfr8b7F8BwSjfEWOracmFqEztyZv0mK7Hb8P4xMoI="
-  },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.19.4": {
-   "jar": "sha256-WCMqfNN4BFkqnFlGJA7C3ZfLK8orMr1UQ4KuKhX62is=",
-   "module": "sha256-E01TandiQHydGEOeTfwU1QsgdUlteVdTV92fWumdad4=",
-   "pom": "sha256-V14eY3q/G9jbq2y/ew6i4vY+TEviPoGmsEdlAtC71Xk="
-  },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.19.4": {
-   "jar": "sha256-uF3sQlMdiYeH9mz0nu63Hf39X3K+Ief45M5OeHkwMdU=",
-   "module": "sha256-fAaesnAlRSdy3/3Pxsgqg4LEwIbZ9XWDa+g08DCXbXk=",
-   "pom": "sha256-KAhWqr6R63WseRpXw8IMjAPYh14sftCzoilPVpwkNMw="
-  },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.19.4": {
-   "pom": "sha256-hPveJD0wcIZniAn7VgkaojM/oeV/k7epoaj3woYFsV4="
-  },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-base/2.19.4": {
-   "jar": "sha256-zMa8svg99AuwTFEfcVdgRQJtjZVwKnMcahItY+jHsuo=",
-   "module": "sha256-4FqFTBNWvA79nl088KNwRWkYFKUXGaMAvNu0okW4hnw=",
-   "pom": "sha256-al4C0iULCtvR4soLBlZD2oiY3vTrBmYUmYQIfNkn2JI="
-  },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-json-provider/2.19.4": {
-   "jar": "sha256-vP3omnomE5IDCdRZjUjUcdPTU+CzTHAECVNefGEZG9k=",
-   "module": "sha256-Zem+ml96IIc4lgQ428WFGRm22so8NnoQIIJqFcUH2vE=",
-   "pom": "sha256-IUEgrv6iANdZva9PAD+9HKHAml7EObkai1O0XeJTCU8="
-  },
-  "com/fasterxml/jackson/jaxrs#jackson-jaxrs-providers/2.19.4": {
-   "pom": "sha256-2tPDAvzQGmMndiR2/S2tKezJRs2rkCIbVUkWxhQl6gA="
-  },
-  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.19.4": {
-   "jar": "sha256-lgqQnKlHhz7kA3oPB7cir3xSuBbpRlAPVPQIMxDo7UQ=",
-   "module": "sha256-0TiGpYRQ/uj0ELVcENy9PhqHRrBgnfaCmdEUiSuFaIE=",
-   "pom": "sha256-dOjmeWRTn772xiM3M5rxsOQctaFOAwd5ZMmZUU17/tI="
-  },
-  "com/fasterxml/jackson/module#jackson-module-jaxb-annotations/2.19.4": {
-   "jar": "sha256-cB91u69gAmochfBqYcDHvXO/MhoBOfO5famrtdnPT9I=",
-   "module": "sha256-EPCDPTV53r1H3I+eR4KlqCOOjHUyB53R2KnukIe6Gv4=",
-   "pom": "sha256-SxScJEY1YkmaL67/xDRKMAfLV0acNiWVymDa7ow8Vu8="
-  },
-  "com/fasterxml/jackson/module#jackson-module-parameter-names/2.19.4": {
-   "jar": "sha256-kaHy8bWVxNXJAqfW04M1Sjupv4exm98dRz9VMG95xuU=",
-   "module": "sha256-sbFfNIEqSspoFLcb1UA7TynYqmo13VzKWy5tyVGUVHQ=",
-   "pom": "sha256-z0mvoWn/eNKS5nwQnLdLP8lGB6Nd7dmxSyQBtIQsnao="
-  },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.19.4": {
-   "pom": "sha256-OWq3WMQn+X5nmNDNuBpTwzE6Di4ZftOpIAW6SD55Msw="
-  },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.4": {
-   "pom": "sha256-kGeaTt1w4qAbLlArdC0YgSOos6B/SDSfnP7stS0kXE0="
+  "com/fasterxml/jackson#jackson-parent/2.21": {
+   "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
+  },
+  "com/fasterxml/jackson/core#jackson-annotations/2.20": {
+   "jar": "sha256-lZov+y1ZFDb1Hxg8alIfyJNHkS9xG/DK4AjN8EXZUxk=",
+   "module": "sha256-wHDxTsg1jQlcAurootZcsAzLoOXFqnOwASlDM/5GiXE=",
+   "pom": "sha256-TXQMRHjdCNCJ7NxtBjIopVoRp+jkl9pDOPhy+BFXlKQ="
+  },
+  "com/fasterxml/jackson/core#jackson-core/2.20.2": {
+   "jar": "sha256-YbhaQbvDM+bbO3ck1an/UBHsX56xzuQeYiQgvG4OQTE=",
+   "module": "sha256-sYxSWUiGF4L+YKs7Z7fAYj8BCGZdSHPoXKCVwZBMRC4=",
+   "pom": "sha256-Hvbw4LWflUdfUMcGuUPw9AKZM8KUd1bfV2MVIIJ8n0k="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.20.2": {
+   "jar": "sha256-EZVz/GzrJbJrsDK7WIjn/YpOkzmHloo4glOgF9rLXlQ=",
+   "module": "sha256-AZgSiK3esDDuVzZeueuGxmW3QCStl/EhvgaSFV7s6Fw=",
+   "pom": "sha256-lENiw258gC/9Y7MgVi3skwEMhobnqzRddIGgxBJDdb4="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.20.2": {
+   "jar": "sha256-pitcqgneC5fkMtAMdZuLJBeRJEvqDoLWSxRra0kPd58=",
+   "module": "sha256-ms2p4hxHgeHIYpjkEpfZvxX7kjJ1qQ+CPux4pcThxzI=",
+   "pom": "sha256-Sd0bFAMmAn3uHCRqWwjwGZEdaxPCPQC9H/H8cQP6XYI="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.20.2": {
+   "pom": "sha256-uJ9hJjw2ipUFbIeWVWuZAbupKiZ/fZ2WhL5nJOo4GUI="
+  },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.20.2": {
+   "jar": "sha256-/1laPPAJolZwyS0vaTnj/+1M2zfLoNBPYZ5+1Dzouhs=",
+   "module": "sha256-xE++kmmtbMtw3gmf9fq2d6Te/LtiW7zhQCgFnRS0CHY=",
+   "pom": "sha256-eW8zaKlRawvRBQ6CiZm3JzhD0FrBOEmATFxDSGlYMEg="
+  },
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.20.2": {
+   "jar": "sha256-JbudRXuOVwUqPLQaA6ahUEXxrDKpRrvGPlHxczhVXyo=",
+   "module": "sha256-Bieb1DnG6C59t9t9r/PYcSJFQcHg4z2vukfgow4vyNM=",
+   "pom": "sha256-4cJKFc1aFWwVxzMXsZnLcdPFwAQIWL9aEZzmvoP79YI="
+  },
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-json-provider/2.20.2": {
+   "jar": "sha256-/7CNTeNMN2mfheATOf6DAzVYJZnSHTY9s6pGIaU/kOM=",
+   "module": "sha256-cv6ZGUXEnkhGlSLnyctGsfmdLZ/81V8nqM0SMfYGzwU=",
+   "pom": "sha256-KlQhkazGt4yX4zjQ4tzOW0hUf68vyT3PNrfgQSeT3mY="
+  },
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.20.2": {
+   "pom": "sha256-JKKDVwntaoBpg6pPuWCy2adeKIL5fJxz95hk1TcBJ9Y="
+  },
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.20.2": {
+   "jar": "sha256-mA6eS+tQKWUvx9V+GoyVQGHEsP+4PwsMrUP4h/wTYIk=",
+   "module": "sha256-vbUaL5d/8F0nJUGD4wcD5NGf8WI8PxKOpv34i4y2XfY=",
+   "pom": "sha256-xO843ucZSH0ezs83VEm8z1ZjaSzwGeOo0ZOgIwW+fog="
+  },
+  "com/fasterxml/jackson/module#jackson-modules-base/2.20.2": {
+   "pom": "sha256-xKFP/gBFDwDnRiuXnPdCpT/imdJfrm2z1nziubXU760="
+  },
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.20.2": {
+   "pom": "sha256-0TLemnPo0XcwvbbLj1DBJAs4781JX+REDBN6TUmLWPY="
   },
   "com/fathzer#javaluator-parent-pom/1.0.1": {
    "pom": "sha256-YRV0qFwGU9vwoDS7iJ9LrCZr0oZz6EZ2w2o6TNqWLfg="
@@ -742,47 +740,82 @@
    "jar": "sha256-B/tuOjBAEiuEbF5SUgAzF1wyUeLsiDDfgvh8sh84i7E=",
    "pom": "sha256-jQd0KBAHliclrx93swfN6BbP1+4loQxTI3nW41ZMvh4="
   },
-  "com/github/junrar#junrar/7.5.7": {
-   "jar": "sha256-oF3kHF89iOFxGuTI6tDzQtuH2WvyaUQUPl/qnlT47J4=",
-   "module": "sha256-xRIQlzZfYkaFCPSoRDHRW9Y8zkk/BVVjC0WRmdU25LA=",
-   "pom": "sha256-fVVZKxnAgUHGw4KjR4K1JEV7tVaoqWj8pM4rSUEgdhc="
+  "com/github/junrar#junrar/7.5.8": {
+   "jar": "sha256-fUVIfG+D8uXk6vA7mrcA30aNWyeCMM6gZCvdC1+ZXmE=",
+   "module": "sha256-lPE9wOm4jI63ApyEYyFpu2G9XJeHGm7iJQz/LDDM2qI=",
+   "pom": "sha256-RDOLCMgqucSfAVGkg7FEWMGpH7M/TuZdoQ4WcCp4YdY="
   },
   "com/github/stephenc/jcip#jcip-annotations/1.0-1": {
    "jar": "sha256-T8z/g4Kq/FiZYsTtsmL2qlleNPHhHmEFfRxqluj8cyM=",
    "pom": "sha256-aMKlqm6PNFdDCT5StbngGQuk1aUhXApZtNfTNkcgjLs="
   },
+  "com/github/virtuald#curvesapi/1.08": {
+   "jar": "sha256-rZWwi4u/nX0X5eAIFImPojMk8yvFti8aN4AealbOAHk=",
+   "pom": "sha256-Ny4ZrFGNWM5atVPKgDiMf+mSDFVU0TYtGGRabdvF0SY="
+  },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
    "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
   },
+  "com/google/code/gson#gson-parent/2.13.2": {
+   "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
+  },
+  "com/google/code/gson#gson/2.13.2": {
+   "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
+   "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
+  },
+  "com/google/errorprone#error_prone_annotations/2.36.0": {
+   "jar": "sha256-d0QOJwsLyaJJkDxaB2w2pyLEiGyk9CZ18pA6HFPtYaU=",
+   "pom": "sha256-15z9N8hfdta3VMdQHuHchEe3smQsI4LXeCUhZr0zHpw="
+  },
+  "com/google/errorprone#error_prone_annotations/2.38.0": {
+   "jar": "sha256-ZmHVM1CQpfxh3YadIJW8bB4hVuOqR6bkq6vfZMmaeIk=",
+   "pom": "sha256-MAe++K/zro6hLYHD/qy08Vl5ss9cPjj8kYmpjeoUEWc="
+  },
+  "com/google/errorprone#error_prone_annotations/2.41.0": {
+   "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
+  },
   "com/google/errorprone#error_prone_annotations/2.43.0": {
    "jar": "sha256-SCcudcFuH3vce9GVKcys1e4XBARwHX9aI0QbtYR5V/U=",
    "pom": "sha256-T2uIia+o3r2+Hj/ipfjmbiIWygtWPya05UE4cw7s3IA="
   },
+  "com/google/errorprone#error_prone_parent/2.36.0": {
+   "pom": "sha256-Okz8imvtYetI6Wl5b8MeoNJwtj5nBZmUamGIOttwlNw="
+  },
+  "com/google/errorprone#error_prone_parent/2.38.0": {
+   "pom": "sha256-5iRYpqPmMIG8fFezwPrJ8E92zjL2BlMttp/is9R7k0w="
+  },
+  "com/google/errorprone#error_prone_parent/2.41.0": {
+   "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
+  },
   "com/google/errorprone#error_prone_parent/2.43.0": {
    "pom": "sha256-u5LEWE0CEb1ZvspPsnYXD13FD+NGFG6TV40tqyYDPhA="
   },
-  "com/google/guava#failureaccess/1.0.1": {
-   "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
-   "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
+  "com/google/guava#failureaccess/1.0.3": {
+   "jar": "sha256-y/w5BrGbj1XdfP1t/gqkUy6DQlDX8IC9jSEaPiRrWcs=",
+   "pom": "sha256-xUvv839tQtQ+FHItVKUiya1R75f8W3knfmKj6/iC87s="
   },
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
   },
-  "com/google/guava#guava-parent/31.1-jre": {
-   "pom": "sha256-RDliZ4O0StJe8F/wdiHdS7eWzE608pZqSkYf6kEw4Pw="
+  "com/google/guava#guava-parent/33.4.0-android": {
+   "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
+  },
+  "com/google/guava#guava-parent/33.4.8-jre": {
+   "pom": "sha256-oDxRmaG+FEQ99/1AuoZzscaq4E3u9miM59Vz6kieOiA="
   },
-  "com/google/guava#guava/31.1-jre": {
-   "jar": "sha256-pC7cnKt5Ljn+ObuU8/ymVe0Vf/h6iveOHWulsHxKAKs=",
-   "pom": "sha256-kZPQe/T2YBCNc1jliyfSG0TjToDWc06Y4hkWN28nDeI="
+  "com/google/guava#guava/33.4.8-jre": {
+   "jar": "sha256-89f1f2f9Yi9NRo391pKzpeOQkkbCgBesMmNAXw/mF+0=",
+   "module": "sha256-WKM1cwMGmiGTDnuf6bhk3ov7i9RgdDPb5IJjRZYgz/w=",
+   "pom": "sha256-BDZdS27yLIz5NJ/mKAafw+gaLIODUUAu9OlfnnV77rw="
   },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
   },
-  "com/google/j2objc#j2objc-annotations/1.3": {
-   "jar": "sha256-Ia8wySJnvWEiwOC00gzMtmQaN+r5VsZUDsRx1YTmSns=",
-   "pom": "sha256-X6yoJLoRW+5FhzAzff2y/OpGui/XdNQwTtvzD6aj8FU="
+  "com/google/j2objc#j2objc-annotations/3.0.0": {
+   "jar": "sha256-iCQVc0Z93KRP/U10qgTCu/0Rv3wX4MNCyUyd56cKfGQ=",
+   "pom": "sha256-I7PQOeForYndEUaY5t1744P0osV3uId9gsc6ZRXnShc="
   },
   "com/google/zxing#core/3.5.4": {
    "jar": "sha256-cd5diTQbX89d2J2n9E6E2CXQ4ITN8+x3yaviaw8M6xM=",
@@ -791,49 +824,53 @@
   "com/google/zxing#zxing-parent/3.5.4": {
    "pom": "sha256-kTPzIthhAcXEeMCOo9ZzTcN2Qjk33asaoqBqriT8hck="
   },
-  "com/googlecode/owasp-java-html-sanitizer#java10-shim/20240325.1": {
-   "jar": "sha256-5GN/udglwjZ31FJqsf9YEXcC5Uww0mCgR86hCpO+GpI=",
-   "pom": "sha256-seGteVn5w42B2VwjutRFUDcrUfK0QKCZsvqDeYL8J9I="
+  "com/googlecode/owasp-java-html-sanitizer#java10-shim/20260102.1": {
+   "jar": "sha256-uB2tOe0zIi3Tj0IY9YkWaSMxM9WIBsJ7vSHe+S9pXJo=",
+   "pom": "sha256-0D7IVer8P3lEo9QWlgycULysCrsnEeNMvEOqEpZ76Tc="
   },
-  "com/googlecode/owasp-java-html-sanitizer#java8-shim/20240325.1": {
-   "jar": "sha256-EfWmw0XVxIqdR3A7ZVL84VDCryZqmRXrIMIKxth1B/o=",
-   "pom": "sha256-8FGXT/ByyXvnzpDwSyLsK0g/csEfqTte85SXiq6LwhU="
+  "com/googlecode/owasp-java-html-sanitizer#java8-shim/20260102.1": {
+   "jar": "sha256-bg0rPkO3njgM5yMobtV9T9t4epreLR0yDs2tIceVp9o=",
+   "pom": "sha256-QXJ1jFUA14gTg7jnQ8FEDoU7eT3P+PRMcbWZ95S+P/E="
   },
-  "com/googlecode/owasp-java-html-sanitizer#owasp-java-html-sanitizer/20240325.1": {
-   "jar": "sha256-9n2GXL0y0Ox+LuD/qX+LXHHj8Pjgp+giJUc3wQjxNXk=",
-   "pom": "sha256-+Nkwf0dvMJAGaEJaUWhJfPn/807P77m3woYXvUVte3o="
+  "com/googlecode/owasp-java-html-sanitizer#owasp-java-html-sanitizer/20260102.1": {
+   "jar": "sha256-sqfLR9Z078ITbc/bpwjl0jtKlZEE/mzvU9aUfWbQJcw=",
+   "pom": "sha256-DthUMLJYalkYNMau9lpaha5dKsU3sf0MsggL17bk6S4="
   },
-  "com/googlecode/owasp-java-html-sanitizer#parent/20240325.1": {
-   "pom": "sha256-OXpFf8kcCbT+HBtvZuVkF3oBtpwQQxU/d3K4D0wfFcE="
+  "com/googlecode/owasp-java-html-sanitizer#parent/20260102.1": {
+   "pom": "sha256-7vm8y1aHlqOB1h/fnz4LJz3Q/AKF/S3EYAUVe7TnJko="
   },
   "com/h2database#h2/2.3.232": {
    "jar": "sha256-ja5i0i24mCw9yzgm7bnHJ8XTAgY6Z+731j2C3kAfB9M=",
    "pom": "sha256-7O2yquV8vtuMAhfSC5O9Ld6IAxGYwgQlGoEHu4Mr+fA="
   },
-  "com/jayway/jsonpath#json-path/2.9.0": {
-   "jar": "sha256-Eanub4i7MfFFAQjRz2RBN33shKygdetrsjQ74VdXW+o=",
-   "module": "sha256-5ikAQ9rpOnDZqz+hvrh56M9e1ajgqQGD+5bCUVqXCD4=",
-   "pom": "sha256-DCU33em/ncKix5ZzAPwTvFIp0ZJnf8uItv2Jlmk2ZD8="
+  "com/h2database#h2/2.4.240": {
+   "jar": "sha256-KbcOQnzBxAzcN2KDrbsMxihTBzeXu1/ldh+B/nPVfOA=",
+   "pom": "sha256-J69LeAWFazFw1YfgoCyqyT1CH4dc/JSX2/X/1/Mkeko="
+  },
+  "com/jayway/jsonpath#json-path/2.10.0": {
+   "jar": "sha256-iQ2qld04ktNNn6vCfNUVNlbm82k1hiXIj03Ht5y9bFo=",
+   "module": "sha256-ZvG5aHJXUMTc6dp9ezpDFQOEz0JsonDGCJEPo2WlKsI=",
+   "pom": "sha256-aMqh5GELllfKmjy47mpvkr4yIxl9+hqk8qmML09fBOU="
   },
   "com/martiansoftware#jsap/2.1": {
    "jar": "sha256-MxdG+mLPvDNoJgxaLmYJNq0RvmEjCMEgoEThIDYdR04=",
    "pom": "sha256-ms9WqFecBb7dgZ2ZIyNj4r8yfo9zxnWY29mIWoRaPGk="
   },
-  "com/nimbusds#content-type/2.2": {
-   "jar": "sha256-cw8YFhlhReiCdQk8FH8ubaPD5UEges01A6GwYSm5vqk=",
-   "pom": "sha256-iznCFjD7tvBIqAflfjy/c17zDaPxHnAZ5muqa5fa8Gs="
+  "com/nimbusds#content-type/2.3": {
+   "jar": "sha256-YDSXk+AG+6lrUyywwh4Q6Wn+DbjYf5HDuer4K6KZiJU=",
+   "pom": "sha256-y2nm2hYfflEWaHa29Zkf0TW0axEYwbZRSq7IyyQmt8c="
   },
   "com/nimbusds#lang-tag/1.7": {
    "jar": "sha256-6MHFlOJCW9vqLYYN5Vxptp/F1ZRURSRJoPCRPCpbijE=",
    "pom": "sha256-gksNfeeCer/GpH5u+UsP+qE4/vOK8IxWon9dOhUiEZ4="
   },
-  "com/nimbusds#nimbus-jose-jwt/9.37.4": {
-   "jar": "sha256-j89Kl4u+51SOje5uBSi8hbD/qEwPhRfJTdKeWQ5FlEk=",
-   "pom": "sha256-OXFJdcGHn9JO/A09JM1fDm8nuUFKEA+qTUuLTmvoWPM="
+  "com/nimbusds#nimbus-jose-jwt/10.4": {
+   "jar": "sha256-bxPzSA3cU9gg0nb1gvVIQ8/x2vXG415TSUfp3ncjtGs=",
+   "pom": "sha256-lZVMq+7lq0gxsfBntddu70n1vSHk8Vb6tEjyP/CtJUc="
   },
-  "com/nimbusds#oauth2-oidc-sdk/9.43.6": {
-   "jar": "sha256-/ulOrlxDiOHef7qE462iuS0Xu7soxjDUJYpvBhXB8wM=",
-   "pom": "sha256-lusqwKOmi0Q3mu+oa2yc+RSDQI7OAafKUbbUL0NTE2k="
+  "com/nimbusds#oauth2-oidc-sdk/11.26.1": {
+   "jar": "sha256-ZISUsA2gkKTfI6pqBeTcA/boYDsp3YB6RJHzPVhvf3g=",
+   "pom": "sha256-FcbbREqnIilcGa+TtLqpjaAu52wWOjFjWqNZTWYN/Z4="
   },
   "com/opencsv#opencsv/5.12.0": {
    "jar": "sha256-8cVdgKksjs/j8V+3F4XVsVbzZ0y1ua1V3P03j/7tKWA=",
@@ -903,19 +940,12 @@
   "com/sun/istack#istack-commons/4.1.2": {
    "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
   },
-  "com/sun/xml/bind#jaxb-bom-ext/2.3.0.1": {
-   "pom": "sha256-2st00NRWjme960rZRtWmhfDLp/COwkfEweElPh3fkD0="
-  },
   "com/sun/xml/bind#jaxb-bom-ext/2.3.9": {
    "pom": "sha256-kwMiZTP4GVbBgWfnyJSRqgCkZe2tL+BfRFMamip0sco="
   },
   "com/sun/xml/bind#jaxb-bom-ext/4.0.6": {
    "pom": "sha256-zhXoVkQ5YK0sITuZqOB+9dQASf8fPw64g4SN3c4lDBM="
   },
-  "com/sun/xml/bind#jaxb-core/2.3.0.1": {
-   "jar": "sha256-0uy6Y2FfMXoR+1XGRo9qlID2QRwQlR2Ygbr9mpqNBGc=",
-   "pom": "sha256-7nu3T0L9xNsQ48ycaMDptb6vjrs2zOkdSVtHmwJsaqs="
-  },
   "com/sun/xml/bind#jaxb-core/4.0.6": {
    "jar": "sha256-IrfpPp4lzxJk/UNuD/qlS7BaqLB2rL7hpTJThsuPgLg=",
    "pom": "sha256-JsWDoDxWvFvuz2JTC+xhVNjCJ6+IUFaDp7LYQ6tl19Q="
@@ -928,18 +958,12 @@
    "jar": "sha256-YxbzT4Pa5/muUlzwLtFAmKZN25wI8O8Y6sZoR5o8HpM=",
    "pom": "sha256-4CUFB7MceAz2rUjqNh18UZANdNZ0ASjKKzTLAyyyfnw="
   },
-  "com/sun/xml/bind/mvn#jaxb-bundles/2.3.0.1": {
-   "pom": "sha256-nXBSZsDwFpXYl7Z0ZRFZhLOptkhwh6uk7OHXmKbDRPg="
-  },
   "com/sun/xml/bind/mvn#jaxb-bundles/2.3.9": {
    "pom": "sha256-ei2aE5RfUHHWt/F2QhaCy2zwwHD1bUSveCsYPvzRpUQ="
   },
   "com/sun/xml/bind/mvn#jaxb-bundles/4.0.6": {
    "pom": "sha256-5MGds/pBfMHXXsMzNB11PsGMRiupvHTycFAIwVym/5Y="
   },
-  "com/sun/xml/bind/mvn#jaxb-parent/2.3.0.1": {
-   "pom": "sha256-HTZll9d7BzRIOZy9o10aziXtohPFk3FN1rHmdCqhYuI="
-  },
   "com/sun/xml/bind/mvn#jaxb-parent/2.3.9": {
    "pom": "sha256-t3AtUt4ExzUHxrP7BqgtjH4/JSGVDhPdJii0OSUhebY="
   },
@@ -952,69 +976,69 @@
   "com/sun/xml/bind/mvn#jaxb-txw-parent/4.0.6": {
    "pom": "sha256-ObTY7GM3l0Di+zGP13zuOG65h8IzTW5famTs5hTDj+M="
   },
-  "com/twelvemonkeys#twelvemonkeys/3.13.0": {
-   "pom": "sha256-NlRZJ4e3l5aOgisKKa45i7v6Ld11/24ndNTXW3MKu4k="
+  "com/twelvemonkeys#twelvemonkeys/3.13.1": {
+   "pom": "sha256-MY7BaWEIe8rvIqNKm9IZSFShQGs9OQ2Cx0m91y4lyVg="
   },
-  "com/twelvemonkeys/common#common-image/3.13.0": {
-   "jar": "sha256-4P1PA3agAAQTbWd1MCajnOeFdxs3xGRuWYOal7oLHKI=",
-   "pom": "sha256-l6myt8Us2bYFfU2LebMLOxy3iQKKXGF48636F0t1by4="
+  "com/twelvemonkeys/common#common-image/3.13.1": {
+   "jar": "sha256-xzjPU8Tv+gAwIDMwNI1zZ6YufSBV4UyS2E/VRpGeObI=",
+   "pom": "sha256-tyeSetxuzD1vdfSKMjm6c31jd3JMZm3QuUQQYCNOtSc="
   },
-  "com/twelvemonkeys/common#common-io/3.13.0": {
-   "jar": "sha256-aF21OumAFHgPxwEduZPjj3opeROGOqxoaiy4O5sprvo=",
-   "pom": "sha256-DeMb3FDUbK1KqCCWgSyt1wqtg0A38yynxE7rjWKdb3A="
+  "com/twelvemonkeys/common#common-io/3.13.1": {
+   "jar": "sha256-aNzw+f4KQF5jzfJeP4A1X2b61JYUpHwTfDbOuUagncY=",
+   "pom": "sha256-Byby7FJOzv0F5Zftd7/aJkofh58VrVbUOECLwKu+gp0="
   },
-  "com/twelvemonkeys/common#common-lang/3.13.0": {
-   "jar": "sha256-jzd0tc5eU8f9OHmjuCgRgvzACOu3rGnvsJaRDsZtmZA=",
-   "pom": "sha256-AlU6tvGXrdBPa4asQy4jR5PkBnayJLZK2CH2XuuVcG8="
+  "com/twelvemonkeys/common#common-lang/3.13.1": {
+   "jar": "sha256-vKd/kVy1bz8jcpv2AkWBUuccfRRnqz2LmPqXfL1qooU=",
+   "pom": "sha256-5Bv56MQbFA6zVA7BPt99CT+A5TSyq7RVJdgrSyTB43Y="
   },
-  "com/twelvemonkeys/common#common/3.13.0": {
-   "pom": "sha256-KS9sDWc8svAqLoDAVbODsdVQC9bb2RfjdG3mSTUPB7Y="
+  "com/twelvemonkeys/common#common/3.13.1": {
+   "pom": "sha256-f0f9iaYIU2FAQUVuhYQWUDEd8zSId4FJ9jeF3Pv7I+s="
   },
-  "com/twelvemonkeys/imageio#imageio-batik/3.13.0": {
-   "jar": "sha256-ABpkgvMtErpi8RfTZUpMKO/q/w+kBTbXiwrX7y/YHmU=",
-   "pom": "sha256-XgZtgRmdoM6r+fTrSUbV7PdDB4kN6DkC1O90TtcJvOI="
+  "com/twelvemonkeys/imageio#imageio-batik/3.13.1": {
+   "jar": "sha256-flh2mAdwuPqa/Hld8TUhK4w4agtPF9GHsIxGozFyzBE=",
+   "pom": "sha256-TPWCQCRF3Y85+Gn3lsHHoRfxczuHlxxcGkJvwLvJpuo="
   },
-  "com/twelvemonkeys/imageio#imageio-bmp/3.13.0": {
-   "jar": "sha256-3mn3DCLbDM/UnftAQhNeyCShog3d6Q2dEZmPUSqzoBo=",
-   "pom": "sha256-1EP75d4YR9eWszl0boro/kSGXGNdgk5K7vmW3fAMS2o="
+  "com/twelvemonkeys/imageio#imageio-bmp/3.13.1": {
+   "jar": "sha256-WnK8/gIR/8OFBzVoq0+daVrwZ0qA588k5V5rR9JicH8=",
+   "pom": "sha256-pLQJY2PHSbyFM1qxBuwtlHcNd8KmxuFSePjPmdHqAw8="
   },
-  "com/twelvemonkeys/imageio#imageio-core/3.13.0": {
-   "jar": "sha256-OWa02t2fdWn7milfqiPPUezLKthFTsyD/CtRSOniTWg=",
-   "pom": "sha256-Dc76SJv/QJ5VE32pgRyqDNMgNMs6lPPWGPzvffXk0XU="
+  "com/twelvemonkeys/imageio#imageio-core/3.13.1": {
+   "jar": "sha256-ZiqqW4cT3Ii+7stlKw6D85T6jBtD/L4vuEfVXmNbzac=",
+   "pom": "sha256-T5O0KfMsk8xzjkEXsuXSuGu5EinBUw+krMh24WLi2YA="
   },
-  "com/twelvemonkeys/imageio#imageio-jpeg/3.13.0": {
-   "jar": "sha256-cX3cR0Y1XdfjeprhYhPqL3tnAfGEDXgisUmcM9YTI6I=",
-   "pom": "sha256-GVYy0IpNPv7/Slb4jiFLunhXiuWXhmD1y+XH8N8BTfk="
+  "com/twelvemonkeys/imageio#imageio-jpeg/3.13.1": {
+   "jar": "sha256-C7A+xWF3njomrlMXZWCQ6bS663M07pn68rLt8MIz5hM=",
+   "pom": "sha256-UqMWPxijqr4ANlQEIBtWTIX9TeL763VY92npxzDqZtU="
   },
-  "com/twelvemonkeys/imageio#imageio-metadata/3.13.0": {
-   "jar": "sha256-5bOj8I0Mp/oZzxe0dsvob8lXyj8Dzry7Y7rmzu7r0xM=",
-   "pom": "sha256-H4Ykm2waW1lmP55QGdSWBLfkJD/issg8Nuqfb8orD7c="
+  "com/twelvemonkeys/imageio#imageio-metadata/3.13.1": {
+   "jar": "sha256-gTypnwrCbz4us4xT2J9hbJ0VM6MfyAqPqCs4YFqEzCs=",
+   "pom": "sha256-HNgh++a8LyhGF8iLKQnoCfOCySp9COupiRBjWNYXbtg="
   },
-  "com/twelvemonkeys/imageio#imageio-psd/3.13.0": {
-   "jar": "sha256-cyvuJX/GDG/mTThxLKBuQ754yw1tBAAxzY3vsN4itEI=",
-   "pom": "sha256-IWx01XRmoSlg5Mwqyk7/fhK+cgeWEQd5Km28coPT62w="
+  "com/twelvemonkeys/imageio#imageio-psd/3.13.1": {
+   "jar": "sha256-BvRtbXfJF/P2TATTltvwG36Pam62GurH4OmeC8wDcnw=",
+   "pom": "sha256-ULmJFfn1IgvEkcr4S8USh1m3TOYPHxXH+G77iYCr/NQ="
   },
-  "com/twelvemonkeys/imageio#imageio-tiff/3.13.0": {
-   "jar": "sha256-KuEKykgB9/A5ZI1b4vfSEBIo09tUgcmSrUODpyVLTCI=",
-   "pom": "sha256-PGjxqH1Ib3eMrXhtUKixPq/3bXTpxBvvvNzPfNYXpK8="
+  "com/twelvemonkeys/imageio#imageio-tiff/3.13.1": {
+   "jar": "sha256-UqO4PprrpDwV+RwxpsLp+J1pi7IrIf97nOODKh7Ux0c=",
+   "pom": "sha256-JGNG0jd0rOvjGDl02hGUkQcl8+ZQPjJ2g4QWEEW+aP0="
   },
-  "com/twelvemonkeys/imageio#imageio-webp/3.13.0": {
-   "jar": "sha256-TeEv/BFp4dHcdW+HhpAmuk1ZjxqYKH1k0LQfyYJ8PKw=",
-   "pom": "sha256-jHLdFQbK6ywZil5kwREL2iud+BPz1PIQs4FyCzQy5rY="
+  "com/twelvemonkeys/imageio#imageio-webp/3.13.1": {
+   "jar": "sha256-KXYUGvV6J4L7fh0YuJbtN9P14jGTQv24vcxzEuQ7BMQ=",
+   "pom": "sha256-/gj7ncbeZkLXrSypz3fZcxvKel9ae+hGb+389/4wBKc="
   },
-  "com/twelvemonkeys/imageio#imageio/3.13.0": {
-   "pom": "sha256-qiWYBcCCsAlxcP6fo80oIPzL92tJ4N0ynNCLqvEu1L8="
+  "com/twelvemonkeys/imageio#imageio/3.13.1": {
+   "pom": "sha256-JgL9Vntyb7HiyLAM5dxI6AdP+0m9ckPxrSv2FBOYZM4="
   },
-  "com/unboundid/product/scim2#scim2-parent/4.1.0": {
-   "pom": "sha256-1t5b3RmLNB8NJKaW8TA0CzIen4QY69hraSwo+oGL57I="
+  "com/unboundid/product/scim2#scim2-parent/5.0.0": {
+   "pom": "sha256-oHfpyHRjP8Fk1ZNSmkAz8mVz4TCSWJD7pj65j0YEx+E="
   },
-  "com/unboundid/product/scim2#scim2-sdk-client/4.1.0": {
-   "jar": "sha256-WPa7cpY329AfHMOV6LlC24hqo7tkgy0WHBfd3vDNUjo=",
-   "pom": "sha256-/fOJzG1m6VjQ744WYXCjyAH0R8CvnpbjBP48g5avnl0="
+  "com/unboundid/product/scim2#scim2-sdk-client/5.0.0": {
+   "jar": "sha256-d/EMUgjuwrWbC88xWhr2o3+FF+Rw4MEctM5P8VXbIlw=",
+   "pom": "sha256-b8NETOKhd0xBXaf998c0TbZR0S9/WbR9PQm22L9bqLY="
   },
-  "com/unboundid/product/scim2#scim2-sdk-common/4.1.0": {
-   "jar": "sha256-3skr01g4zUatinwO+Ise8Gltw9H/Vad72tZs1QLNrlY=",
-   "pom": "sha256-t7F8j7N69V92MqDb3NtW8nAtDOrpeoTtyMbjOmV7yBA="
+  "com/unboundid/product/scim2#scim2-sdk-common/5.0.0": {
+   "jar": "sha256-3KgxXh1MkE/sxzEUt0uedmUBLUjY4iT5AYUMLXyVNyI=",
+   "pom": "sha256-Dme2j5E/cZULexv1X5vM/ISFQuHwWQAKy5dGjBpkk50="
   },
   "com/vaadin/external/google#android-json/0.0.20131108.vaadin1": {
    "jar": "sha256-37e64vQEz+C3K00jlEaYy3FrdmUXGBKgpND1kmwPrHk=",
@@ -1107,9 +1131,9 @@
    "jar": "sha256-MTOHjRCPDhlk19Qn83mnQz4bcaRfnzwfq37QrAMB07A=",
    "pom": "sha256-wwO7cco5tSiAann47wLaSpTxklt11Bh3ojRNsbwiWpI="
   },
-  "com/zaxxer#HikariCP/6.3.3": {
-   "jar": "sha256-cJ83jAV1YoCTnOUPwbHxpTu44YmdwbJJ8h8ScDZAtIs=",
-   "pom": "sha256-JE7+AJ71MAutMI3kGMspCD3ieMELroFsWdqqKBmB/OU="
+  "com/zaxxer#HikariCP/7.0.2": {
+   "jar": "sha256-8eYS+ic0W+MQeoVDHoqK6yBcFTZKsvLUEeQKnXuwgJU=",
+   "pom": "sha256-ZiqH+ASHvom9dyliE+kRCP+fAe0NmpD5pOISY8xJ5z4="
   },
   "com/zaxxer#SparseBitSet/1.3": {
    "jar": "sha256-92uFrbDAByGuJnt8/eTaf3HTEhzCFgyfwAwMifjFPIo=",
@@ -1123,9 +1147,9 @@
    "jar": "sha256-/Tx8lUWpzbIFHR+RVcT3ax5KxaVzBEBKbu21eP+6cyg=",
    "pom": "sha256-9Ym/MKmNx0l0ELjrjYahZ2N1d6xVzV3TDMS1fbvG+JM="
   },
-  "commons-codec#commons-codec/1.18.0": {
-   "jar": "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=",
-   "pom": "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4="
+  "commons-codec#commons-codec/1.19.0": {
+   "jar": "sha256-XDiB5PVWhV6cUykn7gyd/elMxmdg1YBcAxpZiHBwr18=",
+   "pom": "sha256-4PMmn6I94MgxMMVln1+VFMxUIsC830Xy6uAEp4ufyjQ="
   },
   "commons-collections#commons-collections/3.2.2": {
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
@@ -1136,7 +1160,6 @@
    "pom": "sha256-KX6FthV950vWVQsa9fRpZTWy6nbYBenrIwDPBtzE+5w="
   },
   "commons-io#commons-io/2.19.0": {
-   "jar": "sha256-gkJokZtLYvn0DwjFQ4HeWZOwePWGZ+My0XNIrgGdcrk=",
    "pom": "sha256-VCt6UC7WGVDRuDEStRsWF9NAfjpN9atWqY12Dg+MWVA="
   },
   "commons-io#commons-io/2.21.0": {
@@ -1144,6 +1167,7 @@
    "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
   },
   "commons-logging#commons-logging/1.3.5": {
+   "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
    "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
   },
   "de/rototor/pdfbox#graphics2d/3.0.5": {
@@ -1156,18 +1180,22 @@
   "io/dropwizard/metrics#metrics-bom/4.2.15": {
    "pom": "sha256-jeCq6KvWprh1x3JJoC2oHVFOTaKIBG/6+OFYEaPywp8="
   },
-  "io/dropwizard/metrics#metrics-bom/4.2.25": {
-   "pom": "sha256-glrTe4OA+ZK1FQULvZVFL4VGb+rnuFbVwVDU5fcWqOk="
+  "io/dropwizard/metrics#metrics-bom/4.2.26": {
+   "pom": "sha256-ZGd387NHb4vMfeJlHRvEp/FviRQuvd1+d8/5Ek3Dyhw="
+  },
+  "io/dropwizard/metrics#metrics-core/4.2.26": {
+   "jar": "sha256-lpH+iY3U+lpGZ7aU4un5ymg3wekG9XYnQjEhzyVSYW4=",
+   "pom": "sha256-Gz81mMS/0+6oWBbJbaveslDJ3lLwEXMi21NtlbGlw0c="
   },
-  "io/dropwizard/metrics#metrics-core/4.2.25": {
-   "jar": "sha256-i8feYJooFreKelAJvd8RvlYLpSfUTbdKCjGm9E/bW18=",
-   "pom": "sha256-xIZsoo0b6PWeimZO+0kuJOhzpRb1bcISA+BWyBAijOY="
+  "io/dropwizard/metrics#metrics-json/4.2.26": {
+   "jar": "sha256-1NemDggdJr8RZD9Jo0XSFxdU0rLnfljOOH+NGTLleBA=",
+   "pom": "sha256-dU0lvmxSsGNNfDue3uPn2N8ULgOVvkzgd0mWcxVnpwA="
   },
   "io/dropwizard/metrics#metrics-parent/4.2.15": {
    "pom": "sha256-R5JYxO8ApkgjX/xVwl+KHSO4d6pX9dOSO1fUZ35AKKc="
   },
-  "io/dropwizard/metrics#metrics-parent/4.2.25": {
-   "pom": "sha256-33tjcfmxVpjhI9mGHyCZyjLJ7JZtnwxgdVoqNMy/q8I="
+  "io/dropwizard/metrics#metrics-parent/4.2.26": {
+   "pom": "sha256-5itU9ry9xaF6LNVc/xtLJCz94b8vdb8e64d/1P88oBE="
   },
   "io/github/pixee#java-security-toolkit/1.2.2": {
    "jar": "sha256-pPulTpf/b4MOAMdvkN0PZH9gvYQwRHQnxfPKs3fRsFc=",
@@ -1189,54 +1217,60 @@
   "io/jsonwebtoken#jjwt-root/0.13.0": {
    "pom": "sha256-1RQ/LH01XhRXBmg0cgHHGj4f7m0dqRFfhr0RfdfWSWo="
   },
-  "io/micrometer#micrometer-bom/1.15.7": {
-   "pom": "sha256-rAdvJ7e7GqeMTZ8+qcp2L/SJ7HSDTmHmJ2F5SH+bd/0="
+  "io/micrometer#micrometer-bom/1.16.1": {
+   "pom": "sha256-Dn3lsNyQkfGy60rmv1HvdW05/PMhPbz9LIl3nXS3mvs="
   },
-  "io/micrometer#micrometer-commons/1.15.7": {
-   "jar": "sha256-v4EYs/3EmIVWeb8B30y98rePyO9WG5+v9kjEzrKiQXk=",
-   "pom": "sha256-zqaiMLgcn1M2PquElYqNyLLkR/5PUASL18iYy4mTBYg="
+  "io/micrometer#micrometer-bom/1.16.3": {
+   "pom": "sha256-KKXyPBy5eCU6KbvRzma27K0zv1sOIOVJXSuhY7FaFcA="
   },
-  "io/micrometer#micrometer-core/1.15.7": {
-   "jar": "sha256-KVrECXU2NDNMpIi2GCs5gHebolBjyEA5SyM12dwZeTQ=",
-   "pom": "sha256-hVhup7p7x2HADeP+8sLU+3NaC8Yp5dW/b46VHvNBYcY="
+  "io/micrometer#micrometer-commons/1.16.3": {
+   "jar": "sha256-mC8IHNHB1k/q699BXeK6nf7xyogrG4ajCFKOeOW9xTE=",
+   "pom": "sha256-3tMgIw9+U/jnAqfWKRIql9Jv1pH8zgXu38pGq8PoEIQ="
   },
   "io/micrometer#micrometer-core/1.16.2": {
    "jar": "sha256-Q0U8QSyvJbMYAm33PTg0K2Y5NRYT/eWnPrJuVbvLo4w=",
    "pom": "sha256-XVnwnitiRJDt87FOu30RfSh3eAUPgtALQx3/+2EBzNw="
   },
-  "io/micrometer#micrometer-jakarta9/1.15.7": {
-   "jar": "sha256-HalIp9DiTdDbqwyrdrmgDtW2z/2/XoY7dmChsKdMYhw=",
-   "pom": "sha256-Yfhc0G87SbOGIxVhuvEZ1XNEusbO4Sgsf44bCvW8RGg="
+  "io/micrometer#micrometer-core/1.16.3": {
+   "jar": "sha256-rpInyUijmwBb4cSkbF/hIitVbGObICKdT+ZajJ0yvO0=",
+   "pom": "sha256-N602tz4d8byhVONHiyVPo487S9PQub6I1yjYbCx1pBQ="
+  },
+  "io/micrometer#micrometer-jakarta9/1.16.3": {
+   "jar": "sha256-U4oSWXFIdVbFSrJ9FmWmUhBpSG0KgCRWMDdIJa1POEw=",
+   "pom": "sha256-5NtjTdcqYF633FA/XTcuBoQUfK+S0Pxt8Vp5U89Owio="
   },
-  "io/micrometer#micrometer-observation/1.15.7": {
-   "jar": "sha256-bLEHLG0+Qp7t3aB3qhOzbah/iryXXfdbQ6xioNNnSM4=",
-   "pom": "sha256-9T4n0XsBA5EAc5TRZ8YrOm4Z4RBWStqe1nhZ3pSigE4="
+  "io/micrometer#micrometer-observation/1.16.3": {
+   "jar": "sha256-LYg938jTaFsO0yiLGm/agBnLd2bRfvwUdcc1lLARx24=",
+   "pom": "sha256-UXf/s8heLtJj1G01FCYMmfCPP2nt8bI5oMn3PL4eOuU="
   },
-  "io/micrometer#micrometer-registry-prometheus/1.15.7": {
-   "jar": "sha256-smsIkIqvjZFOBjUQ+ruCvof/1DFLyZYlVBF0c3woxGk=",
-   "pom": "sha256-2ks0NFEMDOeBC7FcY+nQy4/vn5kMF+8+Sh8xyuTOYcg="
+  "io/micrometer#micrometer-registry-prometheus/1.16.3": {
+   "jar": "sha256-XamXPVlTfcGFgH8/gpg1qDuLKUA9r6hxH5ZcNgQxWkg=",
+   "pom": "sha256-efTPqL4GwH8chL+bHJy1uW3/EEWyARWKnmq2PK+Y9rI="
   },
-  "io/micrometer#micrometer-tracing-bom/1.5.7": {
-   "pom": "sha256-oNNP6foXzjQiNKvgYdbp2tGdfKaDg/RwofnlyaJlQFI="
+  "io/micrometer#micrometer-tracing-bom/1.6.1": {
+   "pom": "sha256-c8SLylL+PktTT1F3uDFx1NUF2m/cJ85gmcTkUHUgLl8="
   },
-  "io/netty#netty-bom/4.1.130.Final": {
-   "pom": "sha256-dqNTovsxFLYpJzr1qWcHRxN2khV8ppCUw43CNxPXCn4="
+  "io/micrometer#micrometer-tracing-bom/1.6.3": {
+   "pom": "sha256-NYBSXoWMiyQ+LLFp2CbrVTBU4zS/1KCcqtJxESf0kjo="
   },
-  "io/netty#netty-bom/4.2.7.Final": {
-   "pom": "sha256-TV0qyVtZIFQamzlncTfm7PnpztcPSoG6PtcDXKGwlgQ="
+  "io/netty#netty-bom/4.2.10.Final": {
+   "pom": "sha256-m53avElJ8n+DSPTKo0SwOATPfwuyhnStDjff84rrHF8="
+  },
+  "io/netty#netty-bom/4.2.9.Final": {
+   "pom": "sha256-I7XO5ij5iNTbLeReAj8aAQs5vHGkhtDEqZ8hMY9N+oE="
   },
   "io/opentelemetry#opentelemetry-bom-alpha/1.50.0-alpha": {
    "module": "sha256-motyKjX+LhSR/JEgCdMdXZ0XyRe/gYq2eumOKXyfxmg=",
    "pom": "sha256-gkb0AxHagYEEX+g3T0Vxm693rCteW2iYa6ljEQi2WIQ="
   },
-  "io/opentelemetry#opentelemetry-bom/1.49.0": {
-   "module": "sha256-7YtwXA8nXz623UslqH6t+Wa7cEWeDbC6bVTU2Odqr5E=",
-   "pom": "sha256-RPy6c5ErlQ0+yIEp444DwYG5dfW17nPXureGaks3bFA="
-  },
   "io/opentelemetry#opentelemetry-bom/1.50.0": {
    "module": "sha256-X81epaY2CatVv2JSmXVRpxed13JsKI5WgFLb4MZiy5A=",
    "pom": "sha256-TIVFAMtOZbbuHdYb1OKsBkaPsYvoifvx3qVqXP/UNBM="
   },
+  "io/opentelemetry#opentelemetry-bom/1.55.0": {
+   "module": "sha256-J2SqhUlah4ETphyqnkR7UXB/t1k2wrWAkaP2T2li5QE=",
+   "pom": "sha256-lOb2mNGpfIJE827cZc8JBjbRI/fQCnFyQ21A9KkIGaw="
+  },
   "io/opentelemetry/instrumentation#opentelemetry-instrumentation-bom-alpha/2.16.0-alpha": {
    "module": "sha256-+v1OLPpRPsQoEin6l5DT4MOXC+7ywjDno2EcgNSTVgc=",
    "pom": "sha256-hv9xK5DrDj9FGhDIla3coyJn7v/7E4/xmthCnOZI8sM="
@@ -1245,100 +1279,91 @@
    "module": "sha256-2+z7AbAY8c98jV0i6F2OQ7P2M4z1CtUCUzk830Bxr1g=",
    "pom": "sha256-kBWbjAVIrFa3HxGhlIFuENkhVwfTFSJFmCZJej0mqjo="
   },
-  "io/projectreactor#reactor-bom/2024.0.13": {
-   "module": "sha256-3su5jsUAgdobwUTWtuj90U9k8Fw5tEbUCAWGKPgHG/U=",
-   "pom": "sha256-meuQ2uPyr4deEQVlOIO9AGB0JCU1CFTo7Rh9Qbe0+Jk="
+  "io/projectreactor#reactor-bom/2025.0.1": {
+   "module": "sha256-ICjhdrHVM04smM/YgxMNTglRRfA99D4Ixvs3MvNCkOY=",
+   "pom": "sha256-WAi3BSRrHw6yRX1bNJOxvJQMPWTZ6u8cUETi93VoK+Q="
   },
-  "io/prometheus#client_java/1.3.10": {
-   "pom": "sha256-YFsiNUvY7QBXYpb2c3+NWRbeGgpW1PeXKjZhVNL2vL4="
+  "io/projectreactor#reactor-bom/2025.0.3": {
+   "module": "sha256-FIpi3uaRRvXDgK9U4NE5vbLoujxrvIb7zbp5ZtLTflc=",
+   "pom": "sha256-EfBps8OiCMnVgktgTW5bvF+N6pUa/gUL7VUc2oUts44="
   },
-  "io/prometheus#client_java_parent/1.3.10": {
-   "pom": "sha256-4RZbobMV4GzPRpIvqwgXbQjlLh71KFDosQ73bWUmcxY="
+  "io/prometheus#client_java/1.4.3": {
+   "pom": "sha256-dmdgOlsaUgKU2Lnb9yRlgAlrENWQ2JcFboXMrDWVDQE="
+  },
+  "io/prometheus#client_java_parent/1.4.3": {
+   "pom": "sha256-g97t7BwPTOZ/khf3dJpwU/ym+q3O70AY4Rx38f/uqQ4="
   },
   "io/prometheus#parent/0.16.0": {
    "pom": "sha256-citVEZCXsE1xFHnftg3VSye1kgoa63cCAnxEohX/xZY="
   },
-  "io/prometheus#prometheus-metrics-bom/1.3.10": {
-   "pom": "sha256-fxdFY/rwQL6XbdH8XdyOIHdmFJ3F7FwdDxBqhKvKA1A="
+  "io/prometheus#prometheus-metrics-bom/1.4.3": {
+   "pom": "sha256-g0dtQUGHU+pN5Kt3zooO3HDWVDGBYmQVjCTpZb+fpkw="
   },
-  "io/prometheus#prometheus-metrics-config/1.3.10": {
-   "jar": "sha256-0g6nOfGvEw1n1qjmeg/QAWnNTmLcp/opxfKuZWt1h/k=",
-   "pom": "sha256-VO/sLQcCS2Xb6En74H9qVE7qbNtoGfCxuEGrA3cUYXM="
+  "io/prometheus#prometheus-metrics-config/1.4.3": {
+   "jar": "sha256-PaLV8BI6+eMTvPJvBMEkiv6s0bDVw6NfIgA0YErA7Ec=",
+   "pom": "sha256-eVXWqygRZJQnLkk97u4qDh01SSSCaic+P7G4rq48jW8="
   },
-  "io/prometheus#prometheus-metrics-core/1.3.10": {
-   "jar": "sha256-qFbbrZVCIqg1yQhavJoTZYbrYElfF++KyQPfuL47TxU=",
-   "pom": "sha256-eGr/4vOYRHtfZRJa3WnRPnPltUiSEcI/5QbNy81adO4="
+  "io/prometheus#prometheus-metrics-core/1.4.3": {
+   "jar": "sha256-fs1UbVI449P18xL1gOqqsQywXRR1l5eKuQt4CAzFglU=",
+   "pom": "sha256-YXaNXAHMTmA2ska+d0s4QDp9lnSzUrwZM8aDQWLfS3U="
   },
-  "io/prometheus#prometheus-metrics-exposition-formats/1.3.10": {
-   "jar": "sha256-qXDW3gCm+jybYuvsHkX3DUK4jRahnl7xYhwfnom6PJ8=",
-   "pom": "sha256-CZ+chtmNOUVyIORNjKc6t8V8ZkP8CTgPNBQBJNAamfU="
+  "io/prometheus#prometheus-metrics-exposition-formats/1.4.3": {
+   "jar": "sha256-UCrWs3xEsaYxH2BwoY/JIf+i4mq7Q+qq92Jqobl5hLY=",
+   "pom": "sha256-A3yGiGquq6Cryi040ee/xO7b7Qan+hMqHSMog+Gl/HQ="
   },
-  "io/prometheus#prometheus-metrics-exposition-textformats/1.3.10": {
-   "jar": "sha256-jdEYrBWkFirFhvQv9p6Mo++osSkdhwyJpnj49y3mLkQ=",
-   "pom": "sha256-YUngXBd2mH3DDor5NcmzwG/8ho3dlX0BZlhQ6JK3N20="
+  "io/prometheus#prometheus-metrics-exposition-textformats/1.4.3": {
+   "jar": "sha256-Su7jDZN65brzTKnaztD4RADsDwNOe+qoMx2cUZ2E49c=",
+   "pom": "sha256-haTuBQr6iQYZmda8Ho1s5YZPDsFnf8y4UIFcobenWRk="
   },
-  "io/prometheus#prometheus-metrics-model/1.3.10": {
-   "jar": "sha256-lFrOSMyNnQn4e6wNj7vBPnCynFx0sQPG/uC53wk0MUg=",
-   "pom": "sha256-c4iWGZHffX/eXgWKGmrNY/GlNBQt55V1OulJS2qCMPc="
+  "io/prometheus#prometheus-metrics-model/1.4.3": {
+   "jar": "sha256-vD8YJQFKFABmJghup3m2KJPmR+cdHqsHXAu2UFfCRfg=",
+   "pom": "sha256-TN+BCldpWM6XNVueuv2DPTGJAR5wHENnvm7Af8NnjGE="
   },
-  "io/prometheus#prometheus-metrics-tracer-common/1.3.10": {
-   "jar": "sha256-g1gmpXKNnahRIYa2dnbSumiChxPwwAUHU84rxxjdmss=",
-   "pom": "sha256-DW2qpg0nDJ3/ctK5LVDt2kJkMqzdgZMi3WMUB/ZJseE="
+  "io/prometheus#prometheus-metrics-tracer-common/1.4.3": {
+   "jar": "sha256-uBaq+E5F1ZHl9mxblMenid7fLXBeW/Puwq6HMPdsaM0=",
+   "pom": "sha256-iDraZDyYxzKUfdhBtg6ak6rdS0Vc7Mk/UYyyCsXfy70="
   },
-  "io/prometheus#prometheus-metrics-tracer/1.3.10": {
-   "pom": "sha256-zLTQvWx+DakhqZ58n8cKpIHdVCPJpRvEgLqFa2PyJjI="
+  "io/prometheus#prometheus-metrics-tracer/1.4.3": {
+   "pom": "sha256-y8jJNLV7c2Vl7YPL2pBJ5e7hgzhCxcqpSupSi3TO/Wo="
   },
   "io/prometheus#simpleclient_bom/0.16.0": {
    "pom": "sha256-r0QdMpXeEacONf6+s9kZui7RdVJ1MWMyW5VNU1lNVcM="
   },
-  "io/rest-assured#rest-assured-bom/5.5.6": {
-   "pom": "sha256-jTaiYMw6+QA4LIMm+0gANc2unZYAmaP7JcNm5P4cvJY="
-  },
   "io/rsocket#rsocket-bom/1.1.5": {
    "pom": "sha256-Ck4TdcyMFOz+MSIZQGgXmO+Ke4r26JaONj8VwO1HjD8="
   },
-  "io/smallrye#jandex-parent/3.2.0": {
-   "pom": "sha256-WPnpF9Q4ZNeG22JKATOyij4tYEptqETHIBeiqNiuO14="
-  },
-  "io/smallrye#jandex/3.2.0": {
-   "jar": "sha256-baPpzo0MCkM/PnzmEKPGasywDHH+5nqg/z5ahBOVrBU=",
-   "pom": "sha256-veRmaZ/UPVT1uLonERXRUT2fMW34CyZeGctNyTzsCWI="
-  },
-  "io/smallrye#smallrye-build-parent/42": {
-   "pom": "sha256-FBJFawNFSQ+NC00L5SnQSh1Y0Z1a2FvzHDdAwT+Q1t4="
-  },
   "io/swagger/core/v3#swagger-annotations-jakarta/2.2.41": {
    "jar": "sha256-cU30uU6JVqht6alfroXV2evN/Qv52E42NLwWtg4wqU4=",
    "pom": "sha256-5oMAQom2udRfBVNVPuCwTQi6xj07gUxoeywoFUL4/ms="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.42": {
-   "jar": "sha256-fHovDc1gToicpxRxuRWoBVch1yzVuelOkIwEGItYQo4=",
-   "pom": "sha256-qYGmXS4QFSc0Tf8OOeElkpbe4tBPwBbZ75NgqpJW/BY="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.43": {
+   "jar": "sha256-xFo5MU0NPSc8kFFfpR2uvWMn+wNNm96btPc/H1qWh84=",
+   "pom": "sha256-tdgw3A99LQ3GrgGNlQRHR8bgBUh02YqxewK3o+2EjkM="
   },
   "io/swagger/core/v3#swagger-core-jakarta/2.2.41": {
    "jar": "sha256-1TGaBLTextvcNZU2474IC9zzkSgd/O2v/wugjrAubwM=",
    "pom": "sha256-6pOREpZADrsdLOcm1x263vPGOjMqHhglmLOa09J8/q0="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.42": {
-   "jar": "sha256-boWXDj4DBiv5e6xgfpICd4/XuSBqvpJB0zIjmOBk3YU=",
-   "pom": "sha256-4P8UvAID/Snz6zC01E0xPeL7eZtoR2scq0G3BzXbt4M="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.43": {
+   "jar": "sha256-eRnGd61N9XpUPG4FMYF0NdeIZc3/1pG+CLhb5S9OQi0=",
+   "pom": "sha256-JkGDGN2b0vB0EGWq1wWUj50fb1LmkSj0fOkcAc0JbEo="
   },
   "io/swagger/core/v3#swagger-models-jakarta/2.2.41": {
    "jar": "sha256-KHFEw6/PeYB2nSue5s+8/kKfPLOEcPV4vB/ZxbA96X4=",
    "pom": "sha256-hEMpObHPJE+28yzqqS2vbAUuYpVgPXTOgEAEbW/5SLA="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.42": {
-   "jar": "sha256-N1apuLBpqr1tGkG+7AzIsmSn4/Dk85BMz30XZqtwIy4=",
-   "pom": "sha256-UuPTKi0/HS4s2vGT9sr/18jQ5kDSzY+5gVoEASCpKbw="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.43": {
+   "jar": "sha256-HNY4OD4bVTAwoP2GMBBQD03m2XrVs3VxCAmN9z8MfoY=",
+   "pom": "sha256-EZ5oK3Ihy2VPe69ojrI04tGm7EcTGqGvLyPGaZe5k1Y="
   },
   "io/swagger/core/v3#swagger-project-jakarta/2.2.41": {
    "pom": "sha256-AwTpUEa0DAPbAe3LlmBM7wZqzmHmOep4nku3ih7ClDY="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.42": {
-   "pom": "sha256-xT9s9Makc9fdSXGjM7WONRohP+bBTUQ3vsuXbQB1wnY="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.43": {
+   "pom": "sha256-PLYViR/O/i0l1kRL+5pAPpCiPGSCUPRgOQfviedhang="
   },
-  "io/zipkin/brave#brave-bom/6.1.0": {
-   "pom": "sha256-iUcmZppvAAqtW1/P97rsP42c9wAag9D0gFSxLxbhbpM="
+  "io/zipkin/brave#brave-bom/6.3.0": {
+   "pom": "sha256-jonvcW3ucph8M7pJub7dVhSRiR5ZrqM6kEz2pPB6t+A="
   },
   "io/zipkin/reporter2#zipkin-reporter-bom/3.5.1": {
    "pom": "sha256-j5/3aCMobH1es/BhsFO+pf2CnSVc3dqEm4MfQRZqfZA="
@@ -1347,36 +1372,39 @@
    "jar": "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=",
    "pom": "sha256-dXeXDcCfETGkpCdp4Xce0GLwjSL0DaMEH/PhbVsv3qg="
   },
-  "jakarta/annotation#jakarta.annotation-api/2.1.1": {
-   "jar": "sha256-X2X9r0JO7itV4diCupuzdr6T+wmze4CL5uIuiFHJCf4=",
-   "pom": "sha256-r2UOyh3huYdBAGrNglB+RAjP/t0v7jOg6kY9YVCNt+w="
+  "jakarta/annotation#jakarta.annotation-api/3.0.0": {
+   "jar": "sha256-sB9VVSKEz7FJQR5k6rynXpQtJtLheGsykUJQ5DMK+qI=",
+   "pom": "sha256-n8Zqhzdd+EQ6umvcwdT/B/EmVCWDeFpIKpJioZv+jq4="
   },
-  "jakarta/enterprise#jakarta.enterprise.cdi-api/4.0.1": {
-   "jar": "sha256-vq90xPJhgYkwnj9KCcQ+/6tjPdlqofbcWKa6fuAEJxc=",
-   "pom": "sha256-i0Hh01UQWPe+A2ChrlfpMlAuFqDjiKAluthwW4FjUUY="
+  "jakarta/enterprise#jakarta.enterprise.cdi-api/4.1.0": {
+   "jar": "sha256-xCyAjxeSUSmggA9hj+vgUNlm4YGkxzhMil56AoPWhpk=",
+   "pom": "sha256-1GTYSDGOBh0SNkQit1NHz8i8vSlEfbZIDTbx0CWAmFw="
   },
-  "jakarta/enterprise#jakarta.enterprise.cdi-parent/4.0.1": {
-   "pom": "sha256-X0kLdPY9vWy/0VpVeWSRzAP0tapSl5qJMxwQq/a13Bc="
+  "jakarta/enterprise#jakarta.enterprise.cdi-parent/4.1.0": {
+   "pom": "sha256-4WQl8r2D3YcdpwRKpRQBb74SBdpfsVTl2tFEtrNjgvE="
   },
-  "jakarta/enterprise#jakarta.enterprise.lang-model/4.0.1": {
-   "jar": "sha256-U6yv5ltu8Blfobig7yZQ5aoCTDLLQFnE3zctazIInNM=",
-   "pom": "sha256-HIxXS33140lAhNJHF5lO798m0rnh6DppQbUJb07KicE="
+  "jakarta/enterprise#jakarta.enterprise.lang-model/4.1.0": {
+   "jar": "sha256-u1b1cfYNKGKyOH1UaP6PVUD4CUcnKD7ZkfiQgnCAle4=",
+   "pom": "sha256-/2xEh5kCTGlLrItSt97jsfJkoicYpeKvTdTV+0LJiwI="
   },
   "jakarta/inject#jakarta.inject-api/2.0.1": {
    "jar": "sha256-99yYBi/M8UEmq7dRtk+rEsMSVm6MvchINZi//OqTr3w=",
    "pom": "sha256-5/1yMuljB6V1sklMk2fWjPQ+yYJEqs48zCPhdz/6b9o="
   },
-  "jakarta/interceptor#jakarta.interceptor-api/2.1.0": {
-   "jar": "sha256-73h9P3E/xv9PAs1LDb7Qj5PYrzQAyQy7Q/tLXAWDcQs=",
-   "pom": "sha256-0RTaY7IJPwvZwqllegFs5w/ro3YFCAalxZldiRPffV8="
+  "jakarta/interceptor#jakarta.interceptor-api/2.2.0": {
+   "jar": "sha256-0kDXK03Tii5DHIBAeYEAEMuXkDZ4+l+Yf7dDSHiwQ5g=",
+   "pom": "sha256-jOOOxhmprbgI0qjQay+mLYmkNC5/Fu125+m7uzcypvg="
   },
   "jakarta/mail#jakarta.mail-api/2.1.5": {
    "jar": "sha256-qkk3U6y3qMRbqPTJzxIwp04gI3BW3Vtci8hsWD6M+g4=",
    "pom": "sha256-8DvLWbt34aAJnIkGPZ0JprtNUNVpl6TV7hv1jjhk70M="
   },
-  "jakarta/persistence#jakarta.persistence-api/3.1.0": {
-   "jar": "sha256-R1OJRG01xvRsVlcot1bcUIwoRkTqJpBkTg2OfjOdQv0=",
-   "pom": "sha256-+Hb8jYhnM1QPWYFat3sbmYvuxwgAMt+xUmyt5GzuzL0="
+  "jakarta/persistence#jakarta.persistence-api/3.2.0": {
+   "jar": "sha256-voomsOdchMG3YA91klb7xo1gMz2J7Azj94T8P/oJqow=",
+   "pom": "sha256-5DgfIi1V61YXXDZIUmS6gaL6IM8lNBomfwUPMHYliuc="
+  },
+  "jakarta/platform#jakarta.jakartaee-bom/11.0.0": {
+   "pom": "sha256-Y2Ruyd4lOsuxjo4IPtRIwMeNjr4KasN/TmuYuki6l90="
   },
   "jakarta/platform#jakarta.jakartaee-bom/9.1.0": {
    "pom": "sha256-35jgJmIZ/buCVigm15o6IHdqi6Aqp4fw8HZaU4ZUyKQ="
@@ -1384,10 +1412,6 @@
   "jakarta/platform#jakartaee-api-parent/9.1.0": {
    "pom": "sha256-p3AsSHAmgCeEtXl7YjMKi41lkr8PRzeyXGel6sgmWcA="
   },
-  "jakarta/servlet#jakarta.servlet-api/6.0.0": {
-   "jar": "sha256-wDTrGvsViYfbtTpf6gyt9hHI2ujardWcRNnVq3ASnO8=",
-   "pom": "sha256-PVolnfvSuUDklcMFy6K2BhWSPcgXjgMrfvYMuyQThDk="
-  },
   "jakarta/servlet#jakarta.servlet-api/6.1.0": {
    "jar": "sha256-ijH0ZfNZO/I1FTGlyVIBTrg52pamBbWCW5PdVHFMSMQ=",
    "pom": "sha256-G6+Lb6bQIYAwINCXDqQ/sH32beZskNKZohZ3Dwsz5K4="
@@ -1396,27 +1420,20 @@
    "jar": "sha256-UMCnx2DBOubAQqzxgrKPAEdBPblbRjb7iHm8/6tbqHU=",
    "pom": "sha256-X+NJmBwVb7viY4jVmUn9rBa7jXh57mGzTEnHtc4PLyM="
   },
-  "jakarta/validation#jakarta.validation-api/3.0.2": {
-   "jar": "sha256-KRwl5pEMxqfr2W1Ma66/bXw3Z2xUgsLZYUbpAbYsH8k=",
-   "pom": "sha256-CnucYyeWiv4NgvfPT6y9p+FXloxYCNaby4AZhjspjcQ="
-  },
-  "jakarta/websocket#jakarta.websocket-all/2.1.1": {
-   "pom": "sha256-J9vJgkpicx4a2/XKfTEkJS+MAjPlVs7aiACjDNGPO7U="
-  },
-  "jakarta/websocket#jakarta.websocket-api/2.1.1": {
-   "jar": "sha256-vq25LCbQTaZT9tLbJTK1Sbeg2+WcbiLCPlW9A2F/ASA=",
-   "pom": "sha256-3xb6ydroxTIAIOJWDJUBbENAFYK5eFyIE8Sv33At610="
+  "jakarta/validation#jakarta.validation-api/3.1.1": {
+   "jar": "sha256-Y84AFWOIw2XzrBvnH8+vEUaC/AxFICC1325+wjbhQqs=",
+   "pom": "sha256-qxnpAKv5Awo3+DI+Ws66WNQK+I47UqBYuOA95II1ync="
   },
-  "jakarta/websocket#jakarta.websocket-client-api/2.1.1": {
-   "jar": "sha256-6P6MHf+Ug4WkYdvIXexUZ8vjUPBl7BoPO/7VO3nnsQI=",
-   "pom": "sha256-OC2FVbzLdeOu+epfSndOuByFpSs2SlKdkyah59L0jdo="
+  "jakarta/websocket#jakarta.websocket-all/2.2.0": {
+   "pom": "sha256-c2mmRXQR4ktb7ZRjX0/BlaolhWPJZlgeHNvcGUXaWMQ="
   },
-  "jakarta/ws/rs#all/3.1.0": {
-   "pom": "sha256-1P3UF4DgZarNWsCZzQSQFxk3zFEi3CyO8biKh7PJQkw="
+  "jakarta/websocket#jakarta.websocket-api/2.2.0": {
+   "jar": "sha256-VB0AQ2y8oKXh9qRXyfcKZPAL0vg+EO2JwrNyvDSEO34=",
+   "pom": "sha256-Pgyq3oTB4XCRnwvxLre3zow659BtZFHTtK4T0Zb4ffg="
   },
-  "jakarta/ws/rs#jakarta.ws.rs-api/3.1.0": {
-   "jar": "sha256-azs2KLi0rt2g0kwzVDNemFSX2O88UQuPMCjpINW4Zj0=",
-   "pom": "sha256-xpejA+n/wxlj6xwnW793pYOn1IKWWsTxuybckeWV/78="
+  "jakarta/websocket#jakarta.websocket-client-api/2.2.0": {
+   "jar": "sha256-qm+pMxo/Rw2u4Nv88ISr+9eklQcpdXXVu4v789Yv6MA=",
+   "pom": "sha256-Qd5EnqcczCXXvLxZ0hvMaRshwXgi/OAT9diGrWKVLsQ="
   },
   "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.4": {
    "pom": "sha256-T2Jvmnj4adPssUuUOjXlmas8psJZx1SxDwbfvKXWwGk="
@@ -1468,20 +1485,20 @@
    "jar": "sha256-fH/QiSyzNi7S5Dzi92yPGPLX/x03HtdJB3W3No8/7po=",
    "pom": "sha256-BKPo5xarrKTmj49f+ddxJuTWFR194VfKFalup9JRteQ="
   },
-  "net/minidev#accessors-smart/2.5.2": {
-   "jar": "sha256-m4p7xDhh1hVsAhFm2UH7fd2+RGPi+l7ogHfksBRSqDY=",
-   "pom": "sha256-/SIDhF6kN2wTbSdgrqXyBp+W/2gIcaQwhl4CWjD9h5g="
+  "net/minidev#accessors-smart/2.6.0": {
+   "jar": "sha256-IiyfVHuyCpn8SGQDo5g1LRMG+2cbOKvX7KtkAd8XDmE=",
+   "pom": "sha256-JoMVeR7GYeKGFPRhISwGGBwGoEJzNCjYunEfCq1W6fk="
   },
-  "net/minidev#json-smart/2.5.2": {
-   "jar": "sha256-T73tsBBc7cf3ZrlcKX0uiPtqVg2kjzu6oMxTjqi3v3E=",
-   "pom": "sha256-Qhs8AMg8LTCtjiUHG/qMTPRaxHunWLX0NkYUsKuLoPQ="
+  "net/minidev#json-smart/2.6.0": {
+   "jar": "sha256-GuS1YUWK+1QL6OxcbbtPLnFaMZp65khUmYqvkkdw1hs=",
+   "pom": "sha256-g/GTz67zNO55oklFMELtXwhNuM2ckWojh7Q26aj7c6c="
   },
-  "org/antlr#antlr4-master/4.13.0": {
-   "pom": "sha256-IiBv17pJUVLlJvUO/sn8j03QX8tD38+PJk6Dffa2Qk8="
+  "org/antlr#antlr4-master/4.13.2": {
+   "pom": "sha256-Ct2gJmhYc/ZRNgF4v/xEbO7kgzCBc5466dbo8H6NkCo="
   },
-  "org/antlr#antlr4-runtime/4.13.0": {
-   "jar": "sha256-vX97XQe8CwR/EJFbMspLsd6eV9gEkJiILkRTyIwHal0=",
-   "pom": "sha256-GY40+1rHWXsaPDGTAwHgjOlB5cpQQRbdVKOnU3iRSn8="
+  "org/antlr#antlr4-runtime/4.13.2": {
+   "jar": "sha256-3T6KE6LWab+E+42DTeNc5IdfJxV2mNIGJB7ISIqtyvc=",
+   "pom": "sha256-A84HonlsURsMlNwU/YbM3W44KMV5Z60jg94wTg0Runk="
   },
   "org/apache#apache/16": {
    "pom": "sha256-n4X/L9fWyzCXqkf7QZ7n8OvoaRCfmKup9Oyj9J50pA4="
@@ -1516,11 +1533,11 @@
   "org/apache/activemq#activemq-bom/6.1.8": {
    "pom": "sha256-qUF6jlh2GhfWVwzZClBokbUfd03TKZ7IC4Uxr/TlMHw="
   },
-  "org/apache/activemq#artemis-bom/2.40.0": {
-   "pom": "sha256-FYsprPZ3D9dMshRg2A7bOn9lpEjunmFIS4e6hXXiZBg="
+  "org/apache/activemq#artemis-bom/2.43.0": {
+   "pom": "sha256-m4YiHIgY93JlMyHVWmZ58qu1jCADpC8RYQACNYXULm0="
   },
-  "org/apache/activemq#artemis-project/2.40.0": {
-   "pom": "sha256-scin4wRnlJcGSilVpk14E2QqYE3HfxPngLxIOK09FFU="
+  "org/apache/activemq#artemis-project/2.43.0": {
+   "pom": "sha256-EdArnk4CrLdw4OShlsMiB/RwtAKR31hy1Ufdp5Do9QM="
   },
   "org/apache/cassandra#java-driver-bom/4.19.2": {
    "pom": "sha256-Fd2aJawP2NxTD46JodjZCUFBAmPInO+uGq6r9zJSS18="
@@ -1533,13 +1550,17 @@
    "jar": "sha256-APkyY8JnviAbiuUhtEpxNycbFmiENTQL9inbG6wKWEU=",
    "pom": "sha256-xwD5mOHXpqXArvHUzutrrH0XAt1tbtpzoX1n9dbyRn0="
   },
+  "org/apache/commons#commons-compress/1.28.0": {
+   "jar": "sha256-4VIpRSGEVvNkmjm8Sv1wzkvUZiIVGdun03jyFBpGQso=",
+   "pom": "sha256-Az9MeNYy2ojQ646tl0/BSiZDks6/EqtsaNbOp63wxko="
+  },
   "org/apache/commons#commons-csv/1.9.0": {
    "jar": "sha256-xBjWqrTbTx9wmD01XejXwedVx1SCCpIpTaLl9QgQIsw=",
    "pom": "sha256-jTVvs6AAg7oYnQBDgFuL0FsMx/0eFAyz+A9WTgeBT0Y="
   },
-  "org/apache/commons#commons-lang3/3.17.0": {
-   "jar": "sha256-bucx31yOWil2ocoCO2uzIOqNNTn75kyKHVy3ZRJ8M7Q=",
-   "pom": "sha256-NRxuSUDpObHzMN9H9g8Tujg9uB7gCBga9UHzoqbSpWw="
+  "org/apache/commons#commons-lang3/3.19.0": {
+   "jar": "sha256-MnM6tLyQtFtj63JnfYhpYQA/1O0RPgexAo+Yd8sqxzU=",
+   "pom": "sha256-10Y5Bqswgf9CzzUx63k7JA+wyj8cJv1Y/IT7IwMqcrc="
   },
   "org/apache/commons#commons-lang3/3.20.0": {
    "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
@@ -1567,18 +1588,18 @@
   "org/apache/commons#commons-parent/64": {
    "pom": "sha256-bxljiZToNXtO1zRpb5kgV++q+hI1ZzmYEzKZeY4szds="
   },
-  "org/apache/commons#commons-parent/73": {
-   "pom": "sha256-TtRFYLB/hEhHnf0eg6Qiuk6D5gs25RsocaxQKm1cG+o="
-  },
-  "org/apache/commons#commons-parent/79": {
-   "pom": "sha256-Yo3zAUis08SRz8trc8euS1mJ5VJqsTovQo3qXUrRDXo="
-  },
   "org/apache/commons#commons-parent/81": {
    "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
   },
   "org/apache/commons#commons-parent/84": {
    "pom": "sha256-kjn7lxAdsnBw5Jg9ENM6DpHPZ2ytkb9TgVQiw1Ye+bE="
   },
+  "org/apache/commons#commons-parent/85": {
+   "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
+  },
+  "org/apache/commons#commons-parent/88": {
+   "pom": "sha256-i/cmFQ0dakO6CqkgYOVSkzyvKHOqGTlS2dSWRw+p+9g="
+  },
   "org/apache/commons#commons-parent/91": {
    "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
   },
@@ -1593,13 +1614,17 @@
    "jar": "sha256-dkNL0t13irFA2Es8b/pAxA/mIZkJ9e0di4l3xa6OUMg=",
    "pom": "sha256-IN2vRd2WmBsCi9dVqlwE0xrjd1pjNB4Wpq2x5oiqAFw="
   },
-  "org/apache/groovy#groovy-bom/4.0.22": {
-   "module": "sha256-Ul0/SGvArfFvN+YAL9RlqygCpb2l9MZWf778copo5mY=",
-   "pom": "sha256-Hh9rQiKue/1jMgA+33AgGDWZDb1GEGsWzduopT4832U="
+  "org/apache/groovy#groovy-bom/4.0.27": {
+   "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
+   "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
   },
-  "org/apache/groovy#groovy-bom/4.0.29": {
-   "module": "sha256-I5KFPCD/O3R0eR1m+DGQnyU5bLOXz2O/FeGZilwLgvw=",
-   "pom": "sha256-wkJ33sk/FGvNol9a5DkdZSfjhOITLvoyGEwehStCvKk="
+  "org/apache/groovy#groovy-bom/5.0.3": {
+   "module": "sha256-87KmYWKEWQrRLU255fdFiLa/93dbFzAcyWeyJtRLZ4A=",
+   "pom": "sha256-g1ekbuAYmpj+Y6/MSiTjbm63tsMcx+8CJz4A2a7eUPs="
+  },
+  "org/apache/groovy#groovy-bom/5.0.4": {
+   "module": "sha256-HslyzxmAv/g2b6bW0VPimiE7b2Vs6DHIZtKu0kZzcrQ=",
+   "pom": "sha256-9OFcmq8LR4OcfogcpOo/MFWk1Am/9CFx0C/IMRD9zts="
   },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
@@ -1614,6 +1639,12 @@
   "org/apache/httpcomponents#httpcomponents-parent/11": {
    "pom": "sha256-qQH4exFcVQcMfuQ+//Y+IOewLTCvJEOuKSvx9OUy06o="
   },
+  "org/apache/httpcomponents#httpcomponents-parent/13": {
+   "pom": "sha256-5Ch4ZwNYVsc3QgNo3VhuXlfnAgmBNYQM89c+nINj17M="
+  },
+  "org/apache/httpcomponents#httpcomponents-parent/14": {
+   "pom": "sha256-Xc62qyBqQZF5Jz8V0NK0cvlHK7t0fGyLfpbar3jMRSc="
+  },
   "org/apache/httpcomponents#httpcore/4.4.16": {
    "jar": "sha256-bJs90UKgncRo4jrTmq1vdaDyuFElEERp8CblKkdORk8=",
    "pom": "sha256-PLrYSbNdrP5s7DGtraLGI8AmwyYRQbDSbux+OZxs1/o="
@@ -1622,22 +1653,52 @@
    "jar": "sha256-1AEkPVxurpKKNxIbboGRWMjDLqBYR5PnKFu0iasqPRc=",
    "pom": "sha256-4P7ErX/5JZwC3objM3YcmgPfmgW2Rjl+OjJdHDT4/rE="
   },
+  "org/apache/httpcomponents/client5#httpclient5-cache/5.5.2": {
+   "jar": "sha256-hHMjY7WZkvPxryYv1vXNchtcXR95kxI3FR8+rcrv4QY=",
+   "pom": "sha256-utqtAdRmFROmEXIFqhnFIqLkfELYnM8LSX0lSvQFAUI="
+  },
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.5.2": {
+   "pom": "sha256-pD7Et+J1rDBoDhaYVKRqDGKRoTf/lCTqwC+xepiigiI="
+  },
+  "org/apache/httpcomponents/client5#httpclient5/5.5.2": {
+   "jar": "sha256-Wuw/NEfsgW5ZPjgLWfvj5CCDMYr2shW8F3OG93QvYUY=",
+   "pom": "sha256-7RT0qBxaDqEFdNMcbhbM7I7pQni8lpsVF4yuqO4/4YQ="
+  },
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.3.6": {
+   "jar": "sha256-R5qKpeb5kDCipEamjR9iMgaYkydG+BH8ZWoeoGuUGE0=",
+   "pom": "sha256-lYEsK/vPPsHWciilQHF5qJhSoUr9jTIYQFnqnSVCTVs="
+  },
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.3.6": {
+   "pom": "sha256-3kVXRSKzj9A1kJXNQdeKQ4IXoQr5DCD9LCpHgMR6cws="
+  },
+  "org/apache/httpcomponents/core5#httpcore5/5.3.6": {
+   "jar": "sha256-j7RSjT6XCspEBSOhvWmKOJ+nEOz+pMXGCWaYuG0Wac4=",
+   "pom": "sha256-jjcEPG/EAon+Pwyv0z0NfhoQrOT3RJW7xb45WGYUcY8="
+  },
   "org/apache/logging#logging-parent/11.3.0": {
    "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
   },
-  "org/apache/logging/log4j#log4j-api/2.24.3": {
-   "jar": "sha256-W0oKDNDnUd7UMcFiRCvb3VMyjR+Lsrrl/Bu+7g9m2A8=",
-   "pom": "sha256-vAXeM1M6Elmtusv8yCbNZjdqLZxO5T+4NgCfRKRbgjk="
+  "org/apache/logging/log4j#log4j-api/2.25.3": {
+   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
+   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
+   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
+  },
+  "org/apache/logging/log4j#log4j-bom/2.24.2": {
+   "pom": "sha256-NQKIlCeybxfvStgWgCxJtJQ/DJOXJoYdEmPlenKiMEY="
   },
   "org/apache/logging/log4j#log4j-bom/2.24.3": {
    "pom": "sha256-sXq38yj0WGt+cfjJT8NaXaK86AcFpdYwBAIsGSiDNVg="
   },
-  "org/apache/logging/log4j#log4j-to-slf4j/2.24.3": {
-   "jar": "sha256-x/KwxhKk6wWxWH0ciA60z19PU4UGdqjt6Norj6u09z8=",
-   "pom": "sha256-Y15S40dOf03DDSzLy2ihY4iDlePCUpYSddBOPbX24jA="
+  "org/apache/logging/log4j#log4j-bom/2.25.3": {
+   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
   },
-  "org/apache/logging/log4j#log4j/2.24.3": {
-   "pom": "sha256-wUG0hj/AzqtYOJShPh+eUsAfwtdYcn1nR/a5nVBA87E="
+  "org/apache/logging/log4j#log4j-to-slf4j/2.25.3": {
+   "jar": "sha256-kKCSgDkMVKKKwVFN7XxSk/P+YvREi/NxtOJBUnLmej0=",
+   "module": "sha256-oXaPj8XLbB42RED1g9HFQGoUqZO9A+4de1dYXrrXUJg=",
+   "pom": "sha256-JnzbczCa9mht2FbfmpGEfHQE1zWHDaLhILLZzEfCbzY="
+  },
+  "org/apache/logging/log4j#log4j/2.25.3": {
+   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
   },
   "org/apache/pdfbox#fontbox/3.0.6": {
    "jar": "sha256-egn8sMYw5HGsJrNHykWg2K71qWnMWa6/8cV/6SKT4rE=",
@@ -1666,6 +1727,14 @@
    "jar": "sha256-ATRBZTxgKBTu5Bo82DBeBlCHQN5/u/dRxTR/o8TSJ/g=",
    "pom": "sha256-LwFS3KrhAotX9y88wYUreM/4KNMNEtwefwuh4cGi9XY="
   },
+  "org/apache/poi#poi-ooxml-lite/5.5.1": {
+   "jar": "sha256-5uN63rbW7otA7Eka2VXZNNj5mCerBQ8QWxgoblmx2ec=",
+   "pom": "sha256-AsTEOpetgyzwPFQr3l4icb2asR5c1R2E2zzBDVAbxNQ="
+  },
+  "org/apache/poi#poi-ooxml/5.5.1": {
+   "jar": "sha256-vXvi/f4/0sFoT6gTNRwnmP1ja0T2I24GdFANT4/xwvk=",
+   "pom": "sha256-dgJ7I5W96CPm1Tn24ChLdi1gwqjycSzHiLpN1I9WN2w="
+  },
   "org/apache/poi#poi-scratchpad/5.2.5": {
    "jar": "sha256-IzsnmDDIxozlezICFk1bzuU4UKdwiDxGdM+4091S/FY=",
    "pom": "sha256-NV0PVbyNmpWuThAunwuAXus9gM2J3FI67x4KSduNLQc="
@@ -1674,26 +1743,26 @@
    "jar": "sha256-NS4bRKV3evLfPX3ECM2p91+TLQ4BJfoafTNqE8CmY6c=",
    "pom": "sha256-is53MUQVqafiVF77HvZJHJ++E+qzhXltsBYvRWy6vx8="
   },
-  "org/apache/pulsar#pulsar-bom/4.0.8": {
-   "pom": "sha256-2SSnJ7WA5fkFmObuccivDd5jvBA4Xhl2bfqGlhDkk0g="
+  "org/apache/poi#poi/5.5.1": {
+   "jar": "sha256-bFLodsp1d1oRtW5LNqdUH2goJ/VkBnJfzYdWC3ku49g=",
+   "pom": "sha256-ndI0iKPuzSzAg3p16elrvf7OhZHOEyKlalO3yZcoMmM="
   },
-  "org/apache/pulsar#pulsar-client-reactive-bom/0.6.0": {
-   "module": "sha256-PZSBOoS8//FI814RaYfo8w/MUAITTrMvVDDpa03AX/k=",
-   "pom": "sha256-PyML1U0ADSS5jxIASVF0ax7unoRqaTYGlMGR5wlTyaQ="
+  "org/apache/pulsar#pulsar-bom/4.1.2": {
+   "pom": "sha256-yECy1EWKfp6+ankK4aIo5SLxqx65Kf0d609e/B16oXE="
   },
-  "org/apache/santuario#xmlsec/2.3.4": {
-   "jar": "sha256-VRPnQX7cHrcYitxN4DEukxVr18ptbB5gctPgAG3v/yM=",
-   "pom": "sha256-Ez/s/gIYho799ZY03YaS9/Ke5uLeQynWdwDJF6OE7kA="
+  "org/apache/santuario#xmlsec/3.0.5": {
+   "jar": "sha256-rTnIQiwKkNVDd9U+EgDVloeedECriNsLHhX7BBCUDxE=",
+   "pom": "sha256-sl1DnUt0EN2yOG5aBct6IMsvqZgLgJzBxuf0nOC8WyY="
   },
-  "org/apache/tomcat/embed#tomcat-embed-core/10.1.50": {
-   "pom": "sha256-f9P145k1PJUOnzE376vA3W1pmnkrC4AzVXmzxvrLi6U="
+  "org/apache/tomcat/embed#tomcat-embed-core/11.0.18": {
+   "pom": "sha256-PkgVTNr00opo9iS1SoMS/rItG4MvzQZTln3KFvUns88="
   },
-  "org/apache/tomcat/embed#tomcat-embed-el/10.1.50": {
-   "jar": "sha256-XxHVvakRSVu1GaM5wjdgmg2jm/NPDoe+CiVJfSKn8FY=",
-   "pom": "sha256-yheW5tl/eGAshbwE9EMulRt4DPXjbGKYYgTDK4wTdRI="
+  "org/apache/tomcat/embed#tomcat-embed-el/11.0.18": {
+   "jar": "sha256-Gk37GfsKOEnv5FvvCyeBFVOM/mb6C88nKlcjQG9mNrY=",
+   "pom": "sha256-2e5RHwuxn6eFVGbuwhFbxvHaPSsB3gqbxzovbWpNx4A="
   },
-  "org/apache/tomcat/embed#tomcat-embed-websocket/10.1.50": {
-   "pom": "sha256-pu6nBaLtKnrpPO+3g00hCcWi+VllP0MYWo3K9UGFNgE="
+  "org/apache/tomcat/embed#tomcat-embed-websocket/11.0.18": {
+   "pom": "sha256-JR8/H4V1XdQ9iEmAX39hPBTctdTUt+bTT5oIuhvHaxo="
   },
   "org/apache/velocity#velocity-engine-core/2.3": {
    "jar": "sha256-sIbO6P2Bg+JAtK/PVP447DPdjrDaQUY25b96pNmFZik=",
@@ -1705,9 +1774,69 @@
   "org/apache/velocity#velocity-master/4": {
    "pom": "sha256-eirHPJDdEEtaB+bizQPpXsKNKfO4ME891//87LBJcS4="
   },
-  "org/apache/xmlgraphics#batik-all/1.19": {
-   "jar": "sha256-XcMtc9WGsStsSlRbg+tTfl48LNggqHNzCwc7LpTc9SU=",
-   "pom": "sha256-xo20Pw5lXMpnatNyaffr2V5zFtyc3vv65PKNkXbGW4s="
+  "org/apache/xmlbeans#xmlbeans/5.3.0": {
+   "jar": "sha256-bMado7TTW4PF5HfNTauiBORBCYM+NK8rmoosh4gomRc=",
+   "pom": "sha256-kG0Z2CtlNlFIxGTw3znNwzkeJ5/kYPBZAIukzofJD1c="
+  },
+  "org/apache/xmlgraphics#batik-anim/1.19": {
+   "jar": "sha256-mz9vjITA79iBdAEqj7rEQnaX5YVK7xlNV8XwkQwVKAo=",
+   "pom": "sha256-tWmFS4QjA4cexEs6krxOFMPObUqE9pGLZh3/fYoDMqY="
+  },
+  "org/apache/xmlgraphics#batik-awt-util/1.19": {
+   "jar": "sha256-yaye0k4LIJhOfGXOL75JFQA8Z/mulhd7wyvvkBtVepo=",
+   "pom": "sha256-2ySC9bj/7cF4lSmAO5Ravjmd6ut29Caxn+Rh3C5bceU="
+  },
+  "org/apache/xmlgraphics#batik-bridge/1.19": {
+   "jar": "sha256-muecWS77qwgEkj3oU2PVJKLLNuvcHyf67sEMGQdCfiY=",
+   "pom": "sha256-42VldphotUrVzrhLt66/qmUsw0uXS+lWx9GjpSUBILc="
+  },
+  "org/apache/xmlgraphics#batik-constants/1.19": {
+   "jar": "sha256-4dQsTaVt2Lejp5QoX+PtBfky0KK1zj+s4ZjwLMUBMx8=",
+   "pom": "sha256-N4rdbMiIGdEDqD3eYFlOhYysJvl7N7PJSLmyLphe3HI="
+  },
+  "org/apache/xmlgraphics#batik-css/1.19": {
+   "jar": "sha256-xmr9asYdYw5i6FnbA2cPp6T3JB2q7im1MWFOaQC5xqk=",
+   "pom": "sha256-EidX+7ZzTsZDYEz65kaFfRCgvUhc+UzCmSRHOFu4t0A="
+  },
+  "org/apache/xmlgraphics#batik-dom/1.19": {
+   "jar": "sha256-Hav4Noey7FpMzUpV41IPfNiGOkwjun9eVO8/iCgZmXo=",
+   "pom": "sha256-K5mGs9k3cyhcnK8JF7MgE2OZeDxKunGJCBSmVM13/zU="
+  },
+  "org/apache/xmlgraphics#batik-ext/1.19": {
+   "jar": "sha256-5iZPqmXQDRh+7ZMt/5bkDagOF/6mah2Sr0d23beBElY=",
+   "pom": "sha256-IncwARZK7etkI/pQtW6KYKXMct8RWY4ApgvNokHsMUs="
+  },
+  "org/apache/xmlgraphics#batik-gvt/1.19": {
+   "jar": "sha256-yLHqcA0cJt/+OgilQ+/KrcX7d9WUnmqaMAxeNcKJyRU=",
+   "pom": "sha256-vhrlYUQyYzboXUTbiQa/2SrPTkyti4qzSIJKdoK0By0="
+  },
+  "org/apache/xmlgraphics#batik-i18n/1.19": {
+   "jar": "sha256-65XgfCn+snbPkaypz1NitD/hdgE5WqtdimFHptCFlxY=",
+   "pom": "sha256-eUxRqls4AZky+Hca7GZAOSkrv/YRdwwntchvGhigQjM="
+  },
+  "org/apache/xmlgraphics#batik-parser/1.19": {
+   "jar": "sha256-YC4zHBx53koEUl11Jm2tuvlpUkhBFVEF0xrVSncx3iA=",
+   "pom": "sha256-O9LRQAEZ/XKB9krKBxOLRbH3aTNHti4vr/abXM8whm0="
+  },
+  "org/apache/xmlgraphics#batik-script/1.19": {
+   "jar": "sha256-Gqz2RF+F0eApxWkdVVBcoboUBBTLosliDX+C/GruVfM=",
+   "pom": "sha256-ERAq7v8KAv/Pewe9SVGxmnO8rouyI3NcEK2elPHJDgk="
+  },
+  "org/apache/xmlgraphics#batik-shared-resources/1.19": {
+   "jar": "sha256-4trUfP7/XH1obpd4eZasz4WlsZ9gKsswuD/OnCR97s0=",
+   "pom": "sha256-r3jdpDi4VjtO/a8pfjBA3G7dP2CtSgOrWUbHYXpATMQ="
+  },
+  "org/apache/xmlgraphics#batik-svg-dom/1.19": {
+   "jar": "sha256-9cxnMM4bbFUunMwMQbTkwjPMYmC2w6EAOK1B6iE2TCo=",
+   "pom": "sha256-N7QJgMV65VnNyu/1D2JYGSkumwagk2idPxQrDwqNBBE="
+  },
+  "org/apache/xmlgraphics#batik-util/1.19": {
+   "jar": "sha256-PxOJu9vtPEZZpYpQzhIWb9MePQZplN1jtRRNkkX9PbY=",
+   "pom": "sha256-31sAZvdkjeVaV/ejC6fZS+E3+7j+9oQ4Y29931l08ZY="
+  },
+  "org/apache/xmlgraphics#batik-xml/1.19": {
+   "jar": "sha256-m5Nk997HXEHEphFZa9Tcvwi1G3U7ZyZXO1QpmK3exqU=",
+   "pom": "sha256-OI7cd3RQ5/7qUreCfVGQkxz5LFG50d+TkPAufEUf6Iw="
   },
   "org/apache/xmlgraphics#batik/1.19": {
    "pom": "sha256-HRpNXZF4DjRChBp5DhBYeAVGiC6uX4NSiLEJjGhvKY4="
@@ -1728,16 +1857,19 @@
   "org/assertj#assertj-bom/3.27.6": {
    "pom": "sha256-Irh92pqrg/odDz6kCbUk56RJIc+PX4eZnPWQRvD+C8M="
   },
-  "org/assertj#assertj-core/3.27.6": {
-   "jar": "sha256-snhysEmryI4jyFPOWReUXdV9Q70xF12FLjlB0qb9AjE=",
-   "pom": "sha256-sPgJRcedY8PDPWEL2HVNXppUNpVfev1oPQFg2GErquw="
+  "org/assertj#assertj-bom/3.27.7": {
+   "pom": "sha256-HAn2wEyQXh5c2yLV36XxGkluGeiB3ghQtSPtU6BRn1s="
+  },
+  "org/assertj#assertj-core/3.27.7": {
+   "jar": "sha256-xKRFQmw8KGFmaGO4QsxOx7uxxCJv79NwttL+g9bE/w8=",
+   "pom": "sha256-laENz7O6mq1NC16cUjqNWDN3vuXs1Lo34Z5Vo0Zn8Hk="
   },
-  "org/awaitility#awaitility-parent/4.2.2": {
-   "pom": "sha256-X123oZqQMkVHlOJP5gCsfe0UJqKJGdxKwUxK7haMWiU="
+  "org/awaitility#awaitility-parent/4.3.0": {
+   "pom": "sha256-evnOiglYEhFVfmzI4pCb2AZms06SKihYfHcwlsECIJM="
   },
-  "org/awaitility#awaitility/4.2.2": {
-   "jar": "sha256-6DH+4w7UAeIgjxvVoO+a3VONnLEQPA5DIWaRtke96cY=",
-   "pom": "sha256-huWduqlfl1kBmysOurS8nW4Mqgtp++oPwFPA0gbOyFk="
+  "org/awaitility#awaitility/4.3.0": {
+   "jar": "sha256-7lhWjqWUXc+YhVFQFlUYPcGE4j5FqOAT/f2QNhlOb3s=",
+   "pom": "sha256-7IF1FsgxQaM/aV/49Nc8pt868mjDqzd+XO5+/8zKgUA="
   },
   "org/bouncycastle#bcmail-jdk15on/1.69": {
    "pom": "sha256-fWl5LshLpoLSSajkm4IU5Aq+TlsKhbRiOqmAK6p/kto="
@@ -1745,9 +1877,8 @@
   "org/bouncycastle#bcpkix-jdk15on/1.69": {
    "pom": "sha256-WrvkytLCMJR0ZvsgmiJn48xqDTgKajGRWVnTqtm4F2w="
   },
-  "org/bouncycastle#bcpkix-jdk18on/1.72": {
-   "jar": "sha256-VqBUyxcNQfsfi6CylWiAYli3/+/cXpi3fvltR0Dz1rw=",
-   "pom": "sha256-KFuL5ZWHD2HXXniBsPtO3C0ao30KecT8j/Lczx2caf0="
+  "org/bouncycastle#bcpkix-jdk18on/1.77": {
+   "pom": "sha256-j7CSbwLixLLcUuR+uwk/kvHTu28UnCpcyl4qZI0sSY0="
   },
   "org/bouncycastle#bcpkix-jdk18on/1.83": {
    "jar": "sha256-08TGtwDHTvgWS7FeVJ2TlyG48U/A/4n+GbIgJDvPy9g=",
@@ -1760,50 +1891,46 @@
   "org/bouncycastle#bcutil-jdk15on/1.69": {
    "pom": "sha256-p2e8fzQtGTKJfso8i6zHAEygOAv6dSnyOpc0VJZcffw="
   },
-  "org/bouncycastle#bcutil-jdk18on/1.72": {
-   "jar": "sha256-RTd/22VgqXHupyX1B9kf1rj70Hl9Yb/Ibyy2U8WBhqQ=",
-   "pom": "sha256-VwEEzKwN+inkb7ZAL35qchcCwlXe9DvjAcassYwl520="
+  "org/bouncycastle#bcutil-jdk18on/1.77": {
+   "pom": "sha256-Fj36ZjL/uSinBcqDciNQys6knM1iPOc2RaXMOw+p5ug="
   },
   "org/bouncycastle#bcutil-jdk18on/1.83": {
    "jar": "sha256-7n0OtOdN5wpzX3+za2BN1catNXINULkUYE2wQhFKAYU=",
    "pom": "sha256-NQafSI8HXgWdVe3jqKgsi+FmOWqR2T56Fve4XT9ESiI="
   },
-  "org/checkerframework#checker-qual/3.12.0": {
-   "jar": "sha256-/xB4WsKjV+xd6cKTy5gqLLtgXAMJ6kzBy5ubxtvn88s=",
-   "module": "sha256-0EeUnBuBCRwsORN3H6wvMqL6VJuj1dVIzIwLbfpJN3c=",
-   "pom": "sha256-d1t6425iggs7htwao5rzfArEuF/0j3/khakionkPRrk="
-  },
-  "org/checkerframework#checker-qual/3.49.5": {
-   "jar": "sha256-UIyDxiw0T29+4o9HuIqHl9YRbQQ7/RygV2yCjdHfKIA=",
-   "module": "sha256-+zeot4Ic/rPYxSoh7WCqZwPgx0MnW5SWbvLNh6Jnibo=",
-   "pom": "sha256-V+9aHvxp0UcORdDRIwiAtt718X3MVVl+xD43REwUkmI="
-  },
   "org/checkerframework#checker-qual/3.52.0": {
    "jar": "sha256-C1uxpL3E5LEhdIL+WY78qrTh+6ezf5QSY5F4/IEW/AU=",
    "module": "sha256-jf8ytk0eoRGkV9QR4CxKvHJGH9q6rIzll2bb1+fSpsg=",
    "pom": "sha256-CWX2sKmMP6+NvCpu9x2GAWyeJKGQVwp3Gb2kq2CHkmU="
   },
-  "org/commonmark#commonmark-ext-gfm-tables/0.27.0": {
-   "jar": "sha256-xp0al9H9ycIvnE2QOv9CzC4DeuuhHbpEzHzH8MGR+hw=",
-   "pom": "sha256-PXTgI6DbfE2yIhnx6aqcsXPxp+D5ep1FzQ343UK5QIg="
+  "org/commonmark#commonmark-ext-gfm-tables/0.27.1": {
+   "jar": "sha256-SaqeohZH0xBoTVmcP8uhAL5OfdTzXyrgAds87LNuDyM=",
+   "pom": "sha256-m/hX/0aI0aOGARJ/Hf8DP72Ue13of66omSVtPMUscwo="
   },
-  "org/commonmark#commonmark-parent/0.27.0": {
-   "pom": "sha256-jsEfhXLBhcxLwC2tZUNXdZiAiRaLRgiYSF3lWUWxD+o="
+  "org/commonmark#commonmark-parent/0.27.1": {
+   "pom": "sha256-aiLIl7izDKEmMlNwQ+JVSjQyq/jKQdvDviwzG2Xnxtg="
   },
-  "org/commonmark#commonmark/0.27.0": {
-   "jar": "sha256-eloaboSOcp/X+FMJ8553evlJhIqRTlWcrrf2S6725j4=",
-   "pom": "sha256-uf3+/4RdbdusKOMSJkuMLsYCplb9J+UvcRETR4toVDo="
+  "org/commonmark#commonmark/0.27.1": {
+   "jar": "sha256-Iq7G7sO44tB43RrCBSkb8OxYFoxo/Plf3zn+LUhlCo8=",
+   "pom": "sha256-slCRU0Ryu/+iMErGhE2NN5FAKP2NoceGPC5/EC6MZsE="
   },
-  "org/cryptacular#cryptacular/1.2.5": {
-   "jar": "sha256-xgDRrmG1sP8TkeAOtvs5AgHkYSw6ry3BuUBQyHhIQL4=",
-   "pom": "sha256-RnLsWVmf6Yu0Gr0VJtn1KJcmr/sj/XCeNru8umM056E="
+  "org/cryptacular#cryptacular/1.2.6": {
+   "jar": "sha256-epAVhYNPRTPxJ8ZDZgQ1rsmpaa9yBhPckSblVb57GgE=",
+   "pom": "sha256-hn8r+dv6YMp4Q/fMldDroVFzwITnAMitgI+fcxRph1I="
   },
   "org/eclipse/angus#all/2.0.5": {
    "pom": "sha256-Yk3ST3oU8IDdCEbK5mINoRb+JUv+snBK0uDxldqNbag="
   },
+  "org/eclipse/angus#angus-activation-project/2.0.2": {
+   "pom": "sha256-r5GIoQy4qk61/+bTkfHuIVnx6kp/2JDuaYYj5vN52PY="
+  },
   "org/eclipse/angus#angus-activation-project/2.0.3": {
    "pom": "sha256-00lnOGg3iZZGKSpFGj7PHk79EmLCkbN9FeENPZDsK80="
   },
+  "org/eclipse/angus#angus-activation/2.0.2": {
+   "jar": "sha256-bdO8/8IrzoOwc3ag4uCU5JZKMZXUEY+0PjgO81Q2zB4=",
+   "pom": "sha256-deViGn3IWMmW7nDGtNiE2QHRh4Ns5sZxIMr5VH5vxXE="
+  },
   "org/eclipse/angus#angus-activation/2.0.3": {
    "jar": "sha256-pr01xTjPkP/5Qa1iWMQMCPygtcnD9TbGVxFPJ84FJ6c=",
    "pom": "sha256-NcnhYgmychJhNU6K6pcWJmSK2dQgHSIb2WkB2QA3LaA="
@@ -1812,13 +1939,6 @@
    "jar": "sha256-tNjDDTX0Vd72x6Bf5ZWh5i6iuAysPv7B6cz0EYsjFoo=",
    "pom": "sha256-svt2qeqAezVbj/pjTehK3vrC8nnPYNWMtZxqbBFMVa8="
   },
-  "org/eclipse/angus#jakarta.mail/2.0.5": {
-   "jar": "sha256-9IABdVpKWRuxtgKWUzf88xbXlMQ3gwUviO3gUTBTk1g=",
-   "pom": "sha256-I9yw6rKsmiVd4SuCzicyRVKbm2N7mDEzB3eAmO9u4WA="
-  },
-  "org/eclipse/ee4j#project/1.0.5": {
-   "pom": "sha256-kWtHlNjYIgpZo/32pk2+eUrrIzleiIuBrjaptaLFkaY="
-  },
   "org/eclipse/ee4j#project/1.0.6": {
    "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
   },
@@ -1831,180 +1951,176 @@
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.0.31": {
-   "jar": "sha256-YfSKZck8AcL7UTEgZe2mCLcqjScUkYipwc0SLjb4ZL8=",
-   "pom": "sha256-0oRS+Pw332L/Y3noo5zCg9peE1B1kT9Z30qDop86hWg="
-  },
-  "org/eclipse/jetty#jetty-alpn/12.0.31": {
-   "pom": "sha256-x0PYIEHm2GaWdhcJtzV7AhAudD0d/UhO8PC6ioPKtlA="
+  "org/eclipse/jetty#jetty-alpn-client/12.1.6": {
+   "jar": "sha256-yapavVT8sAe5qGzQFbAJn3exa3cXe1+avml2viimDvE=",
+   "pom": "sha256-4CZlykSVoHBTBsdWADSIfq768JEIEbkQnmnRa3eZLr4="
   },
-  "org/eclipse/jetty#jetty-bom/12.0.31": {
-   "pom": "sha256-ZhJzCqvK3Y7P09fN6/gB9p+wNHi4Oy7JMtXBCuQ/D0M="
+  "org/eclipse/jetty#jetty-alpn/12.1.6": {
+   "pom": "sha256-ZZEfoMuIGgKzV9b6cexbd4HD6rZ/OqnNdo7glI0Lyaw="
   },
-  "org/eclipse/jetty#jetty-client/12.0.31": {
-   "jar": "sha256-/ZSOb3x3YFIWHNkUZ8NzMqZG9LrNw//rBJ+YO7U8Yho=",
-   "pom": "sha256-FnzISrQegVGtxy+ZB/8lYQtn8FbtJtkNW3rB6v87g/w="
+  "org/eclipse/jetty#jetty-annotations/12.1.6": {
+   "jar": "sha256-Ttv3cHiE0+h4SqDSzI+qE4wrDC4UcBFokrl4+EMg1x8=",
+   "pom": "sha256-MjlysZc8sy3rXrrrGuuZ2jUqzQdzYDFMYsoMlBfKFZM="
   },
-  "org/eclipse/jetty#jetty-core/12.0.31": {
-   "pom": "sha256-pvNvex9wbfosjsDZ84sxOTH1I9iZHPfJv9++H3ffHCg="
+  "org/eclipse/jetty#jetty-bom/12.1.5": {
+   "pom": "sha256-2AB0m0P5yq4Tk8kK89MBK0vwP4pYp1Kj388ouKCk9dQ="
   },
-  "org/eclipse/jetty#jetty-ee/12.0.31": {
-   "jar": "sha256-1V7F5JullP5HS5LV5cIAFjOO1KKvRIDNvbV4Z3ZM/QY=",
-   "pom": "sha256-FMQ9urHRggfftzxykI3R47xcM5qbxIENmZ+ytSPZF7s="
+  "org/eclipse/jetty#jetty-bom/12.1.6": {
+   "pom": "sha256-V5iKRxUBPDvpLg+QSwHOo6okuGzl9Nuc6NWi9WgeSZ8="
   },
-  "org/eclipse/jetty#jetty-http/12.0.31": {
-   "jar": "sha256-6sZLCNAPTLnQqiw4DGPUH4fS5nJuB3nK9Paf8ICJEdw=",
-   "pom": "sha256-L9qtNkLAL8BiQ2S9zy32cYJK82b5TUXzkFbnTvEUxJM="
+  "org/eclipse/jetty#jetty-client/12.1.6": {
+   "jar": "sha256-8yelKsjxYl2pttV2hevAO0jZY86BcfJ7UYNTHJW7F34=",
+   "pom": "sha256-vRlkSC63PT2Z+mJEw2WZviu6mCYGMNW/k1j7MFLTkw4="
   },
-  "org/eclipse/jetty#jetty-io/12.0.31": {
-   "jar": "sha256-yuXeQ9quz34Lq8kqYa9dnZHoNNo/jh9QZRniBXKIJ+E=",
-   "pom": "sha256-BZ4XvcjRpesXUOQ69r9ZCy66vCV029Udr5yQRHwCh+U="
+  "org/eclipse/jetty#jetty-core/12.1.6": {
+   "pom": "sha256-OW70fHALTD1EjqnrMXUoGAnIzTxIMum0ejFdOPnGN6U="
   },
-  "org/eclipse/jetty#jetty-plus/12.0.31": {
-   "jar": "sha256-g9WJeP+UV/2s9Zi8WlZlYsbo/y9nWDrBW2vgfitmhyA=",
-   "pom": "sha256-SFQ1jEzn5mt1z1LkBSL7bW1aSydjzekKpEKVXsfNa+8="
+  "org/eclipse/jetty#jetty-http/12.1.6": {
+   "jar": "sha256-ldopK8a9wPGEZwMXyQ7fo+2t/TTaImnvzmPho8I+7us=",
+   "pom": "sha256-Yn4y8AtV+tUtkIg7SWxZ/VqS1Ei4J3QmnkiqSL/jO3o="
   },
-  "org/eclipse/jetty#jetty-project/12.0.31": {
-   "pom": "sha256-fZCAKH4UgzaJJ/Y4J41XnLqBbMYEg9gjhFoTDtlSN3c="
+  "org/eclipse/jetty#jetty-io/12.1.6": {
+   "jar": "sha256-o/8Bd9CUzO2map+nDaP+amiZv43wnUTohaTF8giO4dA=",
+   "pom": "sha256-MNOLr+32n5KZoCc/d02ARdb0qI7PwqZNnwcAUaIyfYA="
   },
-  "org/eclipse/jetty#jetty-security/12.0.31": {
-   "jar": "sha256-shNiAC0RhXt/wRsWFBEI/HPEo4fjLM/IshsK98qaEbs=",
-   "pom": "sha256-vZLFYh5IrtbNHBasWkh32p/dHu23r7lZjT4D92iC5LM="
+  "org/eclipse/jetty#jetty-plus/12.1.6": {
+   "jar": "sha256-N0pQCWeLjhN1j9rr481BWaOYpc/JHXs/SsRuvpXVgOw=",
+   "pom": "sha256-GWt/BY3YqKDi7HQX5PSKk06W708bqzg+b0f6e2onypQ="
   },
-  "org/eclipse/jetty#jetty-server/12.0.31": {
-   "jar": "sha256-KrvplLQE1xQLxDTDZnwG3smdn5rzEaBPe5+rxWNPBQo=",
-   "pom": "sha256-EdQaOsBh+vBzS4opylxwSvAAAk9dUzthUu8mp2E5s7M="
+  "org/eclipse/jetty#jetty-project/12.1.6": {
+   "pom": "sha256-OwyMqg7FWOLnJ+HFGevnbyCNHv8eKBP69pv5WmCCIkU="
   },
-  "org/eclipse/jetty#jetty-session/12.0.31": {
-   "jar": "sha256-vUddp0oMmIvzdGBGFCgVAJpq0FcPb/vInFzzjI+sgww=",
-   "pom": "sha256-cSTuwgs5aZdUYWpbcBs2u3wDrdvHqE1qRyaKs0XVPuo="
+  "org/eclipse/jetty#jetty-security/12.1.6": {
+   "jar": "sha256-MSlzHjIgve1lHKCl+7xUmi2et7NzmavQLhUcE7H6WU8=",
+   "pom": "sha256-yuCI7dquCAnmQgjRYzI851FyWPHLawjeKVzyH7Gci7U="
   },
-  "org/eclipse/jetty#jetty-util/12.0.31": {
-   "jar": "sha256-/pRStHmXnqsKRQz7Mng4NJZ6lpMz566//4abqv4DACA=",
-   "pom": "sha256-pHjUSWUdL0Wk3KfSB1aeaqgTuZ9P6HyWkTjbnx7ieBE="
+  "org/eclipse/jetty#jetty-server/12.1.6": {
+   "jar": "sha256-SPTOJlaIRNFT7vNRIzfnKo67v3vqR3FalEJxO7oOMJc=",
+   "pom": "sha256-/yPQ3gaPxkmSalsqNpVesSe0fs19di9RoqPZuttMREs="
   },
-  "org/eclipse/jetty#jetty-xml/12.0.31": {
-   "jar": "sha256-A51XRG7KDVnU+OkzOJEIwLiRnY1XcDaOOTHVMJW+fVA=",
-   "pom": "sha256-pfqvdgHtPqaR2e9+52rN1vaSwtD6KnTR0t60z6lGat0="
+  "org/eclipse/jetty#jetty-session/12.1.6": {
+   "jar": "sha256-6WGq7kNTIIcHT/JyFrR1bEy/Oi1FQPpJS/Ml79BYHaE=",
+   "pom": "sha256-ODxt5OcOMVk3fa+gjajz6HbpC0AzJhZ3T+ngM+tHO6A="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.0.31": {
-   "jar": "sha256-jByTPazjEbuQv9CPnSw6glrmWwseDb8ss+8sMLdcQug=",
-   "pom": "sha256-1Vdv2eaodzd+0uDZrBtTOSDk0LYpkcbgrVKxGI722ag="
+  "org/eclipse/jetty#jetty-util/12.1.6": {
+   "jar": "sha256-znZIxEwN/w78Bm+omZN0ITZnhMwyBCqUQ+9nux0F6lk=",
+   "pom": "sha256-xAPpyTDe5QJIT6FEWQQvww9Xl5A154WHMROt9PGpJ8E="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.0.31": {
-   "pom": "sha256-pga3dWzXlD6lml5YYiqSmVMYp+eRl/tT+5CeD3/96tA="
+  "org/eclipse/jetty#jetty-xml/12.1.6": {
+   "jar": "sha256-kzA/ZgKc2FvjZpkhdckHrMsB2oEgFk3clcMyvxPBZTA=",
+   "pom": "sha256-NcNPBeEtrNpAF6yxeRtn17v03dCZiiN3dMTI3hZ0VxE="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.0.31": {
-   "jar": "sha256-PKbp+9lZvt3OZd7n8aUY01bJJTcI3jO+vEaZL7MWfnE=",
-   "pom": "sha256-n+DlWjM13dt+v9VM/2T6f+AofZ/cdvBCl+sqnJNjqU0="
+  "org/eclipse/jetty/compression#jetty-compression-common/12.1.6": {
+   "jar": "sha256-LeLQy3Lscfy7Uo/Kz89VFXf5Tq7bki8ZAbv2xBUIgI4=",
+   "pom": "sha256-zeesPKXlLqX7fgn5KsWyD9RTNFRJ1WIPxUU3MeTxqeU="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.0.31": {
-   "jar": "sha256-jPqjltWNTB4v5y+SYdArw4b9S620B4+rNYw2wwnMupg=",
-   "pom": "sha256-b2ig3B/b3N7MNTskzL/2LU3hG4RpxpwM7Rp5CWJ4/CM="
+  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.6": {
+   "jar": "sha256-j3/Us2UGESzJkmkl1JC79y0AAXtgn0avzbC6KNo6aqQ=",
+   "pom": "sha256-ZyfqumV31hxdNPiQVQk75yH9Y3O7iqep2TTqNSOaxng="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.0.31": {
-   "jar": "sha256-6kkbutLGrK8qHliBE6TWjd7kR00S0Vq6VUxzHOAwOTg=",
-   "pom": "sha256-yzmnWGjxD7olCxjYk/wYro0vZi51NJ9vUa7Wy6tSmUU="
+  "org/eclipse/jetty/compression#jetty-compression-server/12.1.6": {
+   "jar": "sha256-Q/pvNPv6a8T0TbJIcJ/rbDVya/qwoWBiqKnI61Uuvio=",
+   "pom": "sha256-EL98bxTkkjJ+yhpRRXSQh2Qlf9dAoqJDw/HHXpFtu7E="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.0.31": {
-   "jar": "sha256-shtxx7veeSfzlJx2sjZOinufzCYogX0Bl94GbWXblxo=",
-   "pom": "sha256-LbY8ReUFVhiCpUDXaVnrv8Hmyd/LogFXo38ZRJr2tjg="
+  "org/eclipse/jetty/compression#jetty-compression/12.1.6": {
+   "pom": "sha256-WKZbMonrOt8et54quj75/5ynpRQqqMZqVtIeCxjCGXA="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.0.31": {
-   "pom": "sha256-00MmWKAQs4ZoJrDTU32UK+aw4jEjFrUrsDf8LA4mlYk="
+  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.6": {
+   "jar": "sha256-iQqmTPw2FwwPPmrhcSzY1IFHeBJ6vas0TpFN/MWnryQ=",
+   "pom": "sha256-O/TI01t+tU2M9xsun7COb+GyhTGJlDTjMx3nuuQ7Tw8="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.0.31": {
-   "jar": "sha256-njV4wQWo9ZMu6W7gA6CFiXalb350of2wlUrLaslzbW8=",
-   "pom": "sha256-ucwasHFgDi09DynI5V8uiHe3kvVgyJVpLSw7XIlH/Hg="
+  "org/eclipse/jetty/ee#jetty-ee/12.1.6": {
+   "pom": "sha256-7/Po8cbpPglpMJOlTV0n3Yi5gMNsKYvunvatHXH/U3U="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.0.31": {
-   "jar": "sha256-EPe5UOiRB3iVaQ71UNJCwNhyGQiCexK5INwPd66VxmU=",
-   "pom": "sha256-KgTAv4IDlGoHam0lZFXWRr6Yygz3ZnMCpveryL+uNZ4="
+  "org/eclipse/jetty/ee11#jetty-ee11-annotations/12.1.6": {
+   "jar": "sha256-EMoQafHZzuwsAqqYHnuIJQYo9NxJCrGXfwTZoKHlBkE=",
+   "pom": "sha256-okWxg4LnBQXagS/IDy/cYDpA3BAGwm6WZHs6XX3LdGM="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.0.31": {
-   "jar": "sha256-2mixTddfK0EJznI0+11xvblC2tLfPhA1Qgausw9WYos=",
-   "pom": "sha256-QjogM0XSh9B5t1nPwxRqRMBdRiAYogxP2WE/6MJkqG4="
+  "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.5": {
+   "pom": "sha256-nFC/sM5r0SaP6HzzrRabIDLrPLaP/LkEeah5MjUUOZ4="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.0.31": {
-   "jar": "sha256-Mgevno6yaRbxTBCkiJ/VF4sUKzB7gvlrEujZBGD0qqE=",
-   "pom": "sha256-bZZdQHl+DuP8uEt9kg6B4us6MLTeDyLZwwIW5FYIcmg="
+  "org/eclipse/jetty/ee11#jetty-ee11-bom/12.1.6": {
+   "pom": "sha256-CE9w8g9vUT3GSmiz5ciwk2AilFa5e5mB0pZ7KkKOVxs="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.0.31": {
-   "jar": "sha256-SrQKtN+MBl05r6Uwi+ARrha5ynyo+DGRwm38QjU9v+w=",
-   "pom": "sha256-dc6TIV7eJoJhj6f9WQzLk/wqBG+gXXF5qhf/n3kZFYY="
+  "org/eclipse/jetty/ee11#jetty-ee11-plus/12.1.6": {
+   "jar": "sha256-loQ8x98/HM2zLoVICR5opI9zwQw9LKEjdKmN0MWVEB4=",
+   "pom": "sha256-aA/BO2yI1DE5uzsO3ff8RTvUxQcbSindiOTNHFr+LHY="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.0.31": {
-   "pom": "sha256-uQgKxJuj/w/lrg0TuFNR/45ovOp8m70s4eGajeVINkE="
+  "org/eclipse/jetty/ee11#jetty-ee11-servlet/12.1.6": {
+   "jar": "sha256-A05ULSAKq3VF+2G2WWqGMTH01yQSn9KZtnEigSOJGao=",
+   "pom": "sha256-jGCh5Ov1s8XG/K7WTbwEKQ5dlsvW1XIq2oe8aa8yN94="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.0.31": {
-   "jar": "sha256-fYf5d6m9VMgUdnHuE7kbrNUcChwqV/m6sF7QJ+B+Qjs=",
-   "pom": "sha256-B5W8e426+E3+yXKCImCBqbBnY8Bg6Gp9Ob0RIZVwCPs="
+  "org/eclipse/jetty/ee11#jetty-ee11-webapp/12.1.6": {
+   "jar": "sha256-CrG6ofDz+PF/VDZ6yUW9/BtNoktK8vQk0Q4R0vCLN0U=",
+   "pom": "sha256-Zs0RdrJl9iwO35ZXEC9HpfI5vXucmDJSpCagJKgQRHc="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.0.31": {
-   "jar": "sha256-KpbxuGbp73Corme98PcG7cmqdqtATd1UBi8cvvQmilo=",
-   "pom": "sha256-1stWtqO1XoOv/8Ug8MHGWfjyLA7aUiNTJHw/CPVnRmU="
+  "org/eclipse/jetty/ee11#jetty-ee11/12.1.6": {
+   "pom": "sha256-4aAE317LGw5YDwImBS6UObcMI8+DzZEBmc+rcR//CJk="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.0.31": {
-   "jar": "sha256-J1BjPAHjPJ1+c+JLMnjVi494/Gp6y8N3TN4/3VwwwCw=",
-   "pom": "sha256-K7fxxoRCeLqy/Njzh+fBFUak06p2NMpSs+58iNnks/Y="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-client/12.1.6": {
+   "jar": "sha256-0kzgZyMfvr3Jmd46bCW8aqsO+fshovqat0tcnqQ8tg4=",
+   "pom": "sha256-kJB9D0VxN7gc8QtGY9M4PikFwQUiIlpdTTeGPGaxGSc="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.0.31": {
-   "jar": "sha256-QzpIxPUCgXlDPCUriieVPGwjtzZEmf/JTaRkYVvrQJA=",
-   "pom": "sha256-5GVMW3IWA68cuR9J6R5ojzBfKyUmQvSG2/unIvV6iiM="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-common/12.1.6": {
+   "jar": "sha256-fvKbTHOpJEgc0ZkjsVVQyskijxaM6/+nTWSOo5ut6MI=",
+   "pom": "sha256-ORe5OPI0FadRyGyEby4I4WOUfuHNU+346LSf91Cm9BE="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.0.31": {
-   "jar": "sha256-o643VkLwT6Vw4LT6gKsqtNd3b/UUTVb2ttrcz9fDv8A=",
-   "pom": "sha256-W00bQfggfXy6/7yR/hyzKrHALR6Sw+VqUvtHrg5bdFA="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jakarta-server/12.1.6": {
+   "jar": "sha256-W0f3y6Ym/Qwc2EKSl8TNAELrF86Ok8b8OsPJE3OgPJs=",
+   "pom": "sha256-6mUGAZp2SrF/CGN+XEGo5n+MHwX8VUZs6dI2OgAibRY="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.0.31": {
-   "pom": "sha256-YhYfooKCDIqzrGQJ2kz3FlKWM4zqi8KZhDu/c1pSC+A="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-jetty-server/12.1.6": {
+   "jar": "sha256-vPBuQMLy1XD/pWOrqB2DS/g+/e5MrjobJCPKeoJyPQs=",
+   "pom": "sha256-aQRMqWZk6lUzJ/aLRIdQKCObUbTjWeqdlmg15Jmm4uw="
   },
-  "org/glassfish/grizzly#grizzly-bom/4.0.2": {
-   "pom": "sha256-y6e10IfY7/ejLCI01iZCHLlIMCbaCGuAviofcNO1ZZs="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket-servlet/12.1.6": {
+   "jar": "sha256-SiY7QtbRScteCFvYSkQYf1zkX7UDYThq7eqGQLZIrz0=",
+   "pom": "sha256-R/HVNN/k5DWLgV60qkk2c5VhTZ/Zor3UVlNmln8E/9E="
   },
-  "org/glassfish/grizzly#grizzly-framework/4.0.2": {
-   "jar": "sha256-zBIeeJplzVQu1FGtvWmxvxYyM/8OVfumYwGJb+0wyBY=",
-   "pom": "sha256-6t9D2crgPzQMavmLc9fEerafd+k9OP2W1toEr3MnwoM="
+  "org/eclipse/jetty/ee11/websocket#jetty-ee11-websocket/12.1.6": {
+   "pom": "sha256-kCcToS1uLDYF4F1XBzAdyjyA6HYZkqmZWJXlUxQ4pck="
   },
-  "org/glassfish/grizzly#grizzly-http-server/4.0.2": {
-   "jar": "sha256-tAfmdFsJgfH25wsS9z4He62MWHypOfFWegxmR57Bohw=",
-   "pom": "sha256-5o1kXUXO91e5efhO+z/BMupcwMrGjITyoLu7E2SDfQk="
+  "org/eclipse/jetty/http2#jetty-http2-common/12.1.6": {
+   "jar": "sha256-cTgJu+Ciujbyzez9K1NiUGUppBROXFwIMEwEdIqcVCY=",
+   "pom": "sha256-9w8xC9uHXwJhrkpKx+8CZNrHfvwSXaSK4U0B2j1Kwfc="
   },
-  "org/glassfish/grizzly#grizzly-http/4.0.2": {
-   "jar": "sha256-g77A9sPPZWQr1g+S9pmZyOX5YsMajDGSH5ND3TRRxpE=",
-   "pom": "sha256-ZDbRIggX+t7NiF131QvKMYbewLM0Sco4+dHkAifb/Fk="
+  "org/eclipse/jetty/http2#jetty-http2-hpack/12.1.6": {
+   "jar": "sha256-Wa12EwxcPGl6RoDwD1yEeh6or0QUmnS85s98761Cnms=",
+   "pom": "sha256-Xsr3wJ3NiSWfLIaVlIOqnD3YhtQ0cYFxrjng4Zb0lbo="
   },
-  "org/glassfish/grizzly#grizzly-project/4.0.2": {
-   "pom": "sha256-bG830vIHNtdEKV63WevYhxjr0VuEoT2mFE3gzIyIlhc="
+  "org/eclipse/jetty/http2#jetty-http2-server/12.1.6": {
+   "jar": "sha256-4N5EvLCNgqa6Uuv3++UxymwCtZE60sVdiGvXoVvk61E=",
+   "pom": "sha256-OVkxBkL/w1Bhju3aR+HNn6UFPV4ZkedcuakPrl5DDjI="
   },
-  "org/glassfish/hk2#external/3.0.6": {
-   "pom": "sha256-HRyIIn2+K7eMKkSn472dteOqOvcPFKZjI6qBsKXUnpw="
+  "org/eclipse/jetty/http2#jetty-http2/12.1.6": {
+   "pom": "sha256-aDLfF7dlHEnDE8qEZTMxMbsSkEXCphDisR5IGdE31z0="
   },
-  "org/glassfish/hk2#hk2-api/3.0.6": {
-   "jar": "sha256-wEmiGp/ZMWx+KRorwog19w0lr/tiPcFZmoO2uE7IOk8=",
-   "pom": "sha256-1qw9qzMZyFheEkaCpXfGLu1yoOZLR8Q+Bugld669aX4="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.6": {
+   "jar": "sha256-qHVHLoC6H+EsjuNpgiPK70LfL82QtUVUS+Mv9ooL2jg=",
+   "pom": "sha256-Zthq47lzXx+rnGe+WJkFrdFhqA+YGZghd1IU1AJ699k="
   },
-  "org/glassfish/hk2#hk2-locator/3.0.6": {
-   "jar": "sha256-4mZNIbAXw6oVGLkTJkYCvqYE7cVNNWEDwQr7qZq9BPw=",
-   "pom": "sha256-JxO73h0Aikt6Z2PzNSTH8AccY/qCzAaR5M4yPpicpis="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.6": {
+   "jar": "sha256-1tSUzK4aOQRLY8HwI0HCZH2FbAPz7trrjFQsimhPV74=",
+   "pom": "sha256-m48osYjoKbIlCkzX99VNpCMvKO9FEGQl0wSV+8fBCe4="
   },
-  "org/glassfish/hk2#hk2-parent/3.0.6": {
-   "pom": "sha256-AL2rCNWOtMDpdwVCBWS2mzoGNMhYP1jATawyY/O9K2U="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.6": {
+   "jar": "sha256-KOlp2T8NjiYw++GptaH/V0QEAzDPXJp8tzRInnFpNXU=",
+   "pom": "sha256-Xx1GI8hjpJKRu/b/jP5AYuJECAq/PPZmsHB9SCArTqE="
   },
-  "org/glassfish/hk2#hk2-utils/3.0.6": {
-   "jar": "sha256-/ITYWgdEtXbZ7H21hF7rmY7VMqlFDdGcjJIsPuaSYgY=",
-   "pom": "sha256-NUOJtRSguxyTA1F6CWe+GFfaFMB3p5hm9vjSNG0KeEg="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.6": {
+   "jar": "sha256-Gza9j9q/6mft7nXS3XjQY+0n9erT7CURpBL2APzbFYY=",
+   "pom": "sha256-L178uai71kxdg0U/Oku6/mD2mf4p6ZOmqCYz/+Lc5Zk="
   },
-  "org/glassfish/hk2#osgi-resource-locator/1.0.3": {
-   "jar": "sha256-qrXXhJ98/Nosx8VBuhvTZRUdQidvFRyCU4ckXf3j3XQ=",
-   "pom": "sha256-i2Yi64HlVymfvZqoVLxax20wf3rl53BYZImli7Uziyo="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.6": {
+   "jar": "sha256-e4jUb1mhG7TZt44neILGUz2mbiDXh5zoEy7PooRgpdY=",
+   "pom": "sha256-UZVz6xvTkvkh68fazxQI9gY4/RBMGW4hGJTy4n8Erbw="
   },
-  "org/glassfish/hk2/external#aopalliance-repackaged/3.0.6": {
-   "jar": "sha256-qCttGjSDJO+I3IB8fNeq9jOYXL/3swA2+2GhuGmB2EA=",
-   "pom": "sha256-+WC9Fv4TmZXL8T1AoEJhbIueGH+CtOXDK6pGr8m5/Nw="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.6": {
+   "jar": "sha256-qg73XPDTzo2l8vAiah3DDRhbvtjU7yJb1L+NZ6bfR+0=",
+   "pom": "sha256-eo2M6ROYN0SApjsCP/GFNdd/pPp++YAHtrm5tuhqUNU="
   },
-  "org/glassfish/jaxb#jaxb-bom/2.3.0.1": {
-   "pom": "sha256-2U9t6/h/JGjDw4KPVI3S84VX9BsSrsBzKSLMXWG+EPE="
+  "org/eclipse/jetty/websocket#jetty-websocket/12.1.6": {
+   "pom": "sha256-V2VfJBBVWAj79ZCa6mywVtg/toEA/GrYwmIjXRgN5qo="
   },
   "org/glassfish/jaxb#jaxb-bom/2.3.9": {
    "pom": "sha256-9jCaWUu7NBuuVtF0bTfOiq0fbOIi3bYCxoDHSJmtQ04="
@@ -2027,51 +2143,11 @@
   "org/glassfish/jersey#jersey-bom/2.41": {
    "pom": "sha256-MZBsZuDom596ThJ6En17IkPoQAyUsxBtM+BHKNgOYUU="
   },
-  "org/glassfish/jersey#jersey-bom/3.1.11": {
-   "pom": "sha256-3DdcE5WY+5VgZlWat70vwxGHlvVcMMT19LW8O0dEIrQ="
+  "org/glassfish/jersey#jersey-bom/4.0.0": {
+   "pom": "sha256-xUcMOr8/QtNyHQo137qtS6NkMJy36M8vyBBX+R1LFhs="
   },
-  "org/glassfish/jersey#project/3.1.11": {
-   "pom": "sha256-0sAaDDv9lcCHl+FhePUlAWzPEudYUo6uG901UXrVDfs="
-  },
-  "org/glassfish/jersey/containers#jersey-container-grizzly2-http/3.1.11": {
-   "jar": "sha256-/zn2epqi6OHHtZUkxt2Xc/YHocMHVpwmh8Hkg4WhUY4=",
-   "pom": "sha256-GzqUkEc3Xl7M4fmTVVjrj86h6d12TrsrJpA3myk0pfk="
-  },
-  "org/glassfish/jersey/containers#project/3.1.11": {
-   "pom": "sha256-ZJwIEcmQf12y85FoimBT7AGS8F5oMiD8mII2CYgz5BQ="
-  },
-  "org/glassfish/jersey/core#jersey-client/3.1.11": {
-   "jar": "sha256-nw9TKmurtTD0x9b8T0UrmWqXqnw0JIvySe6oos5jl1g=",
-   "pom": "sha256-l065XrwW5iL+YL9j3SIbCWaaO9NqAEXTdtLDIv3i4XM="
-  },
-  "org/glassfish/jersey/core#jersey-common/3.1.11": {
-   "jar": "sha256-7FFtfC/c/NfrdznqzzzWkU4XoVlf1FgmszyHZZZZgbI=",
-   "pom": "sha256-/shJQsC+skBPjbOWRrqMMPqM/elJPYO7FGUKl/kbDYk="
-  },
-  "org/glassfish/jersey/core#jersey-server/3.1.11": {
-   "jar": "sha256-fd4q32YA8+j3I+N6jJbDGDimgvjbhU/c/PTwBpXW+QM=",
-   "pom": "sha256-y+VJe4ExCM0BGlMEa0T5akNQ5ozlz0T+eiG32RxOzu4="
-  },
-  "org/glassfish/jersey/ext#jersey-entity-filtering/3.1.11": {
-   "jar": "sha256-fHW8gwED1qrtCPgPDzhwHJgQQ/T8y86TeX5jtGwD8/E=",
-   "pom": "sha256-1gGDtWjCo3qYdEla0E1epVv+CynRcxeCYMcvLmybgus="
-  },
-  "org/glassfish/jersey/ext#project/3.1.11": {
-   "pom": "sha256-a7BG1/f6ormVHwBMLvWxSYi86iXu9oDxbWfpbSlrbDw="
-  },
-  "org/glassfish/jersey/inject#jersey-hk2/3.1.11": {
-   "jar": "sha256-+u7phdcLgiOp6yK6q/V52fhgFBcW78r3SwolKmOVn8M=",
-   "pom": "sha256-667WoeVDo3q08uqt1wqEz3P24YffKd2nZaQS5vMEY2M="
-  },
-  "org/glassfish/jersey/inject#project/3.1.11": {
-   "pom": "sha256-2HawxNlN/CHWyem7mcxXmNmwT7MF/KPKIVXfn8A4Obg="
-  },
-  "org/glassfish/jersey/media#jersey-media-json-jackson/3.1.11": {
-   "jar": "sha256-27AhLDyk6Pn/RkC+N4JcZhfqF2va0sIvPU4TuhPMOx0=",
-   "pom": "sha256-gc0/HiYbVcIYeHKcn8gn1PP4MCiI9i5TYqegkY/M/cA="
-  },
-  "org/glassfish/jersey/media#project/3.1.11": {
-   "pom": "sha256-tQmzXrfR7wVA43bK+DvPUC949pI6yrNn7oXX0S6OM3w="
+  "org/glassfish/jersey#jersey-bom/4.0.2": {
+   "pom": "sha256-EjPg0OV9fSCzEd5GNk9hF4LQlqMkpPtKzEDFUVehguc="
   },
   "org/hamcrest#hamcrest-core/3.0": {
    "jar": "sha256-t4o6gWkvQhzAH8F97ZpF6ftvOUnHEvjsTQHaa4wGvG4=",
@@ -2087,25 +2163,28 @@
    "jar": "sha256-ItHUMWxOwTpotVnpjIJW1pBxWTcx2pYTZkD4ZPoU+tg=",
    "pom": "sha256-JiM0ZTf3BvIgWbkRcgnLBoGwJBFFs1x10sXj7EGCZ2Y="
   },
-  "org/hibernate/common#hibernate-commons-annotations/7.0.3.Final": {
-   "jar": "sha256-DbL9V9XkNoisbtXN823q8F2ENA3MJMLdKiEU3jjlF10=",
-   "module": "sha256-sapyAvw/Z9IgZpA9Ph63BS7hD0cyKhy5JfovRJ8lruM=",
-   "pom": "sha256-ZvbmB7MHQOORmJglpa4HamyHepm3jrBUqBRmUKr/cus="
+  "org/hibernate/models#hibernate-models/1.0.1": {
+   "jar": "sha256-vbQsSXkAF0LrwJjzsgbdEFfck75VxQoxw/An0+7QZBI=",
+   "module": "sha256-Swox9GWZkeZnjEwHd0hB6mIjndHnmCaJDkYHzXIWEzs=",
+   "pom": "sha256-fWTxAcu7T7Xs5YjGWGzAJqCYfx8a53Yp5vBSxySROiU="
   },
-  "org/hibernate/orm#hibernate-core/6.6.39.Final": {
-   "jar": "sha256-j0wYxRs+/SuEipYtxRSuzVvH5JkFlmAlzy40GGi0deo=",
-   "pom": "sha256-JMa2Mbx8jDAYOlFj3Reiec36RBlEaJOcnhkTml+/LqU="
+  "org/hibernate/orm#hibernate-core/7.2.4.Final": {
+   "jar": "sha256-WL7tASWDUxLMR5wkak5E7hDhZdE/TbMmPN+rIf/m2uc=",
+   "pom": "sha256-dmVH4c/fyd8i5wJEvj6r2VyR8bOj4xBJUpGnsCrkX5A="
   },
-  "org/hibernate/search#hibernate-search-bom/7.2.4.Final": {
-   "pom": "sha256-FeQ040Zi1w3XLUNQwSGZTHISigSVOyfFOU91y0lV1II="
+  "org/hibernate/search#hibernate-search-bom/8.2.1.Final": {
+   "pom": "sha256-5LMzN/rzYhKaIgdlh2/phjylEkWOmTDJ+ULf+FBSDKY="
   },
-  "org/hibernate/validator#hibernate-validator/8.0.3.Final": {
-   "jar": "sha256-KtJGcP0I4h0/Q9MQXVMmvV72sB6BnFzRA4I4ZrlUUX4=",
-   "pom": "sha256-uPb9AfPIYdY6VanLcmyxd2kXqjfFj+33rKLtaS9Pc50="
+  "org/hibernate/validator#hibernate-validator/9.0.1.Final": {
+   "jar": "sha256-JfQBGPpMUPhSLQkNJdUtWjiVOwzNElCDXwUue9MWTOA=",
+   "pom": "sha256-5w3BopQp/dTgh1E+tk70V1IMrwpRqxFFw7ilN8hC6gw="
   },
   "org/infinispan#infinispan-bom/15.2.6.Final": {
    "pom": "sha256-u5OCufYvaxwsp5SsAO/N9r9Jgimo1jJg/li5dezIuG4="
   },
+  "org/infinispan#infinispan-bom/16.1.0.Dev02": {
+   "pom": "sha256-HQiV4DQDjxc4+WwKwKxRKF1TXvFqiX+RUoIQN3obbkE="
+  },
   "org/infinispan#infinispan-build-configuration-parent/15.2.6.Final": {
    "pom": "sha256-Om9mkHTwu24ztx17FOLxh3jFB0X2QNcCfQOA1smMSQs="
   },
@@ -2128,19 +2207,12 @@
    "jar": "sha256-gTMoCgqkQ1i+nRNrUjcDQvRVzLlEquB0OCIKd2YleKI=",
    "pom": "sha256-EBBlOpAAx+qoVqJx+E0HH/Rt6nojdbhKitmiOz5lPOg="
   },
-  "org/javassist#javassist/3.30.2-GA": {
-   "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
-   "pom": "sha256-QieFHLcOQ/c6zti//mkt465EEsSmLc3/BV5RPuPYAaM="
-  },
-  "org/jboss#jboss-parent/42": {
-   "pom": "sha256-5BJ27+NQkFTLpBl7PWNgxR3Ve8ZA3eSM832vqkWgnDs="
+  "org/jboss#jboss-parent/51": {
+   "pom": "sha256-Lh91oQ4VgfMvj/1mKRQU5ZkMfJZruwedu1IVGEmpzM4="
   },
-  "org/jboss/logging#jboss-logging/3.6.1.Final": {
-   "jar": "sha256-XgiksJLchbM38JEKdAVx2HIM+lZfq9iAqMr5SmV8pBY=",
-   "pom": "sha256-J82Iq45ZRrinqpJkTrNzLjW+KBQ5qwevcfiYRT7nVA0="
-  },
-  "org/jboss/logging#logging-parent/1.0.3.Final": {
-   "pom": "sha256-mXLIlHSc2jVXZiF9Q97XAJse6ybgMBwwkUotslPdaFs="
+  "org/jboss/logging#jboss-logging/3.6.2.Final": {
+   "jar": "sha256-9CPge//Oc78rbMhy8wmBwG/pz9WoagtPX73RHP4BSOA=",
+   "pom": "sha256-N3C1wQ/QiQBVVTq+mzf8niXgrn9VaxNEKbNCR7oaJAk="
   },
   "org/jetbrains#annotations/13.0": {
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
@@ -2149,22 +2221,28 @@
    "jar": "sha256-YWZtvOfkLmyFtDwE/PuCk6Idy1WzyA6GknDOQsAaazU=",
    "pom": "sha256-mb7eKcAzHBlS7uBL+ZeN5TWpDJfi3v/6XgCTNRcZJbA="
   },
-  "org/jetbrains/kotlin#kotlin-bom/1.9.25": {
-   "pom": "sha256-GZrnpYnroWgYRqlUmmlc87CkLB2SEZpQqDD/Erq7oCM="
+  "org/jetbrains/kotlin#kotlin-bom/2.2.21": {
+   "pom": "sha256-qtACdiJ5Q3MlciPxPZHFon2pizGcArlFut4FVG4W/zI="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.2.21": {
+   "jar": "sha256-ZVij0jPaVqIJNLMhWfnbX4btWBbvCY94osIj3Gq7ed0=",
+   "module": "sha256-v7xlfd06jjfkyK1BeWjV6wsLFxyfzkj5YsKtMu5DTCE=",
+   "pom": "sha256-zzH5IxlsY67ezQpXwkJpvTcCpOR8C/C9ZLWtpd5SInI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/1.9.25": {
-   "jar": "sha256-+c3Nv/H13oU4CuUml35oNybCqkLbHtbm5Qronklulf0=",
-   "module": "sha256-Q+BqZsO3XKPkxcswSWjqg1ImJHuj9WExK9Gepi3oRqc=",
-   "pom": "sha256-fcMxikdte5AtDSevm1b2Y+jMQmOi0zrQUMertlpbZ6E="
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.10.2": {
+   "pom": "sha256-+vDGU45T3cBJmmNmTY52PCFlgLLhjnIsy98bQxpq/iY="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.1": {
-   "pom": "sha256-Vj5Kop+o/gmm4XRtCltRMI98fe3EaNxaDKgQpIWHcDA="
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.9.0": {
+   "pom": "sha256-bX/zZcDvHNN2+1SxoWyAoh7Vj+tGwz80ULbPIuKxNT0="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.9.0": {
-   "pom": "sha256-vqVRHpAB8sWTq1CA3xMbIZq14ghcxZec5YPqzUlG/Xg="
+  "org/jmolecules#jmolecules-bom/2025.0.0": {
+   "pom": "sha256-MiFyJtFVyacdi+kJiDx3TF/9n7iuqpUkD1mQfA4275Q="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.6.3": {
-   "pom": "sha256-KdaYQrt9RJviqkreakp85qpVgn0KsT0Wh0X+bZVzkzI="
+  "org/jooq#jooq-bom/3.19.29": {
+   "pom": "sha256-9gHsJC7uvOCjeYRDrnRxzksqDxf7xA1bEMROGCOAeeU="
+  },
+  "org/jooq#jooq-bom/3.19.30": {
+   "pom": "sha256-Fw69xRa9A1PlJDv6eMsJ6uRCEW2E42nXWi9kUnus+q8="
   },
   "org/jsoup#jsoup/1.15.4": {
    "jar": "sha256-AGgw0Hl3EECN5VicGNhkNDwO8aOgxgPJyxOMlDtn2aQ=",
@@ -2183,14 +2261,6 @@
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
   },
-  "org/junit#junit-bom/5.10.3": {
-   "module": "sha256-qnlAydaDEuOdiaZShaqa9F8U2PQ02FDujZPbalbRZ7s=",
-   "pom": "sha256-EJN9RMQlmEy4c5Il00cS4aMUVkHKk6w/fvGG+iX2urw="
-  },
-  "org/junit#junit-bom/5.11.0": {
-   "module": "sha256-9+2+Z/IgQnCMQQq8VHQI5cR29An1ViNqEXkiEnSi7S0=",
-   "pom": "sha256-5nRZ1IgkJKxjdPQNscj0ouiJRrNAugcsgL6TKivkZE0="
-  },
   "org/junit#junit-bom/5.11.4": {
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
@@ -2199,6 +2269,10 @@
    "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
    "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
   },
+  "org/junit#junit-bom/5.13.1": {
+   "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
+   "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
+  },
   "org/junit#junit-bom/5.13.2": {
    "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
    "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
@@ -2211,10 +2285,6 @@
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
-  "org/junit#junit-bom/5.14.1": {
-   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
-   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
-  },
   "org/junit#junit-bom/5.9.0": {
    "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
    "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
@@ -2223,41 +2293,62 @@
    "module": "sha256-kCbBZWaQ+hRa117Og2dCEaoSrYkwqRsQfC9c3s4vGxw=",
    "pom": "sha256-sWPBz8j8H9WLRXoA1YbATEbphtdZBOnKVMA6l9ZbSWw="
   },
-  "org/junit/jupiter#junit-jupiter-api/5.12.2": {
-   "jar": "sha256-C5ynKOS82a3FfyneuVVv+e1eCLTohDuHWrpOTj4E8JI=",
-   "module": "sha256-VFfyRO3hjRFzbwfrnF8wklrrCW5Cw1m2oEqaDgOyKes=",
-   "pom": "sha256-VmKCFmSJvUCxLDUHuZXkj44CXgmgXn0W3SuY3GQs994="
+  "org/junit#junit-bom/6.0.0": {
+   "module": "sha256-R98chw1F2mEXtKYNzAYhRmrD332s6I2aL5TXhAYkbkU=",
+   "pom": "sha256-s9mDL1wRu7aw5ihRuTqinSeMOfsadR63cbRtAEohYhk="
   },
-  "org/junit/jupiter#junit-jupiter-engine/5.12.2": {
-   "jar": "sha256-9XbAa4rM3pmFBjuLyAUmy5gO7CTe4LciH8jd16zmWAA=",
-   "module": "sha256-0W0wjmqiWjCz75JNnf5PiJqb/ybqvXLvMO6oH864SBU=",
-   "pom": "sha256-PHGRdFCb6dsfqBesY7eLIfH2fQaL5HHaPQR4G9RAKqM="
+  "org/junit#junit-bom/6.0.1": {
+   "module": "sha256-xI2Y9e3P2cVeefrLugEB98G6CIY0ib6EqRYrmaGG0cI=",
+   "pom": "sha256-4xXFzLsIchbc4ErnDDK/F2K+KguKQ++B47p4MXpM1cg="
   },
-  "org/junit/jupiter#junit-jupiter-params/5.12.2": {
-   "jar": "sha256-shn/qUm5CnGqO2wrYGRWuCvKCyCJt0Wcj/RhFW/1mw8=",
-   "module": "sha256-x3KP8z0SJgBzLq09DW+K3XRd4+lEFRmHE5WuiZymFHQ=",
-   "pom": "sha256-pcfvF8refV90q2IHK7xrxxy9AWgGJGvOQl/LvBEISTw="
+  "org/junit#junit-bom/6.0.2": {
+   "module": "sha256-CXdtx1DgfltFk690n/aPkYB/nFTDMHUcn0tPHqZScdY=",
+   "pom": "sha256-w1iXvlPvCDmGw/CRGt53SctCrrQAyZH7ruUeRjn3uak="
   },
-  "org/junit/jupiter#junit-jupiter/5.12.2": {
-   "jar": "sha256-OFSzrUNJBrgn/sR0qg2NqLVunlbV/H8uIPw/EuxL6JQ=",
-   "module": "sha256-ioIpqKD4Se/BzD/9XPlN4W6sgAYcX5M5eoXAk8nX6nA=",
-   "pom": "sha256-ka2OSkvzBCMslByQFKyRNnvroTHx21jVv+SZx5DUbxc="
+  "org/junit#junit-bom/6.0.3": {
+   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
+   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
   },
-  "org/junit/platform#junit-platform-commons/1.12.2": {
-   "jar": "sha256-5oOgHoXfq+pSDAVqxgFaYWJ1bmAuxlPA2oXiM/CvvBg=",
-   "module": "sha256-ZMeQwnpztFz8b4TMtotI92SQNIZ+Fo1iJ1TUlmkrwic=",
-   "pom": "sha256-TyuKkGXJCcaJLYYi1VO2qwpwMhYkSZ47acEon1nswHc="
+  "org/junit/jupiter#junit-jupiter-api/6.0.3": {
+   "jar": "sha256-1lXX5vDHrgfxCi87uq67bTDpsmIEoGitnps5UKooeSw=",
+   "module": "sha256-6k1/evmsFrsuF34miQeJb6PG+a5QcmBNRoLXrv/inKg=",
+   "pom": "sha256-dmyA+zGOFgDr9smpId6AGIexVIqigtataRiLdgjVbUc="
   },
-  "org/junit/platform#junit-platform-engine/1.12.2": {
-   "jar": "sha256-zvDvy1vS4F4rgI04urXGVQicDDABUnN250y2BqeRHsg=",
-   "module": "sha256-+Xsxk2wRnAgtTQOM3resDmVvRR2eXX6Jg9IqJONvoQM=",
-   "pom": "sha256-lICxinlldp0Ag8LLcRBUI/UwKo8Ea7IEfm2/8J84NJA="
+  "org/junit/jupiter#junit-jupiter-engine/6.0.3": {
+   "jar": "sha256-Hi+rYa0n6gj8fHDdlnfPjG0a5UNNQtz91jOxLH58BNA=",
+   "module": "sha256-03TlhvHApdyh+00ZNJ4KgEqRc7lh+EHijPxYgeLmUV0=",
+   "pom": "sha256-uvvAmTJsGIPw7hywVtMbQiLiYWX5+aqbiW89P3ijFTg="
+  },
+  "org/junit/jupiter#junit-jupiter-params/6.0.3": {
+   "jar": "sha256-zylH4jArn4yKBZJZoneIHBytro+8JRTBapJc/re+suU=",
+   "module": "sha256-1LBksP8UD1Vd0GdEscxr//wQ9SSbLdWqRprl9NTv7Cg=",
+   "pom": "sha256-mVtk7KoiJ8S1Xz6453c19URDSi7Cz+7QYF6LrxCCY94="
+  },
+  "org/junit/jupiter#junit-jupiter/6.0.3": {
+   "jar": "sha256-eEtlgV9HmgyZqdOlc7FC4qUl77YCXZf3UbGecvkK7aM=",
+   "module": "sha256-gaZM8ir7jnaHVSE+nIDr06sDMc5ACm/WOeQ6VJWtj+A=",
+   "pom": "sha256-vO0g6RqqVnfxupb6b3GBAKuD6JSlLplhtgBMBWoYRew="
+  },
+  "org/junit/platform#junit-platform-commons/6.0.3": {
+   "jar": "sha256-OfJi0Jw9UnGf4Ld/CA6Qo2leKF13mkGyMuF5Y65dogA=",
+   "module": "sha256-nfLma22VBAClGKmt00M9CjBxzhwzpvgPnPIlYtUpRbc=",
+   "pom": "sha256-vbjiS+l+Dll2nyFktTYfVSJ5WN9BA9aGgvh3mtLKjX0="
+  },
+  "org/junit/platform#junit-platform-engine/6.0.3": {
+   "jar": "sha256-SR6eT3RfFhuKjkGGoafGpFDqEscJMMmu2uQnIVMB2Uc=",
+   "module": "sha256-U1qGeP2rxB2/DEHMW3Vh7xINdWUMPcOTAqfWCTdmE5M=",
+   "pom": "sha256-eofYxqCn2wJgsAzjAxgPb0HQQFYoldaARhnV227iMr4="
   },
   "org/junit/platform#junit-platform-launcher/1.12.2": {
    "jar": "sha256-3M8sH6Cpd8U60JSthZv93dUk2XWUt2MHrXh95xmFdX8=",
    "module": "sha256-UKBqBDdOMA57hhWIxdwNAhQh4Z8ToL2ymwYX/y/ehdE=",
    "pom": "sha256-YZFFzSFdMiJTcr5iW7ooaD10FC/uGl39scZLUv6cC1E="
   },
+  "org/junit/platform#junit-platform-launcher/6.0.3": {
+   "jar": "sha256-MVYINy5NxEvKDMs66KB+zCBrM2cDP6BXSKA8zVY/EwE=",
+   "module": "sha256-glZnrWqEsMW6dTdSvpqZ4wFL/lKRQ7xmtGdNkbA/pbg=",
+   "pom": "sha256-TTngPyCTd29BkwccjN8ZgTa5YWbHtDteN+fWFWudmO0="
+  },
   "org/latencyutils#LatencyUtils/2.0.3": {
    "jar": "sha256-oyqf+gay9OAcU2D4+d97xdlFSl03PNjzYTR/paVxZew=",
    "pom": "sha256-jwwBU3kLhK9sCTFtVpvRBu4PAIuTk+gLpHj1v2Vziig="
@@ -2275,28 +2366,37 @@
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
-  "org/mockito#mockito-bom/5.17.0": {
-   "pom": "sha256-GNJ5sDTVMsY/VM62GGemjdWQ8roVuj8NZJAw9/IJJ/s="
+  "org/mockito#mockito-bom/5.20.0": {
+   "pom": "sha256-YmvA9584nSxBVD0W2NnbC1OtCEjMN6bgtM53Gk/gvEk="
   },
-  "org/mockito#mockito-core/5.17.0": {
-   "jar": "sha256-3/Wa2MYbAm74bMET+U8jAesGyq+B3sMMeKlqGmVZXF4=",
-   "pom": "sha256-0BzBTnZhxjBHlApC9Qc9Sg7L4qDqXS6jQgS0zAgeFqU="
+  "org/mockito#mockito-core/5.20.0": {
+   "jar": "sha256-0altJSEo06QkfP2KLnZBLvo8wQOXe+F5M8lCEXok83Q=",
+   "pom": "sha256-mQPiB1XAxIh6q5xPEAYft/ERUdOp+t2WTp+6QnIm0TU="
   },
   "org/mockito#mockito-inline/5.2.0": {
    "jar": "sha256-7lLhwpmmMhhPuidKk3CZPgkUBCn15RbmxVcP1ldLKX8=",
    "pom": "sha256-cG00cOVtMaO1YwaY0Qeb79uYMUWwGE5LorhNo4eo9oQ="
   },
-  "org/mockito#mockito-junit-jupiter/5.17.0": {
-   "jar": "sha256-XFRC+KqqjwPfA+SGKg1pIF0bQfXtv31ap6JIamHeSbc=",
-   "pom": "sha256-AaXP6bnbkv1GSZ3oA2e7JtreMj/DH4cMyT8ArLwWRs0="
+  "org/mockito#mockito-junit-jupiter/5.20.0": {
+   "jar": "sha256-/WxwPCsAuRTzrbwnsYB3pwjz1pkvGSQsRE5zfGzOAk4=",
+   "pom": "sha256-gaVJ/8nISoefwe5k1jAHqwClOk75avtTaQ8oRWker5g="
+  },
+  "org/mongodb#mongodb-driver-bom/5.6.2": {
+   "pom": "sha256-J6xTaeZs5XbBW+DeW+TU37Cm/xW8NNuL1/atPtSyAHM="
+  },
+  "org/mongodb#mongodb-driver-bom/5.6.3": {
+   "pom": "sha256-oKvUhe1Ba//JvOYZ6iRVFEADrU8atg4iNtASm2yymq0="
   },
-  "org/mongodb#mongodb-driver-bom/5.5.2": {
-   "pom": "sha256-JZSmP+KZsjHCwbI/2OqNy6ale8H+GNVEsZZtaeySlPo="
+  "org/mozilla#rhino/1.9.1": {
+   "jar": "sha256-EtuyJM6hJKXTKWhyLo6xYclnvxXzyaeV0bBVkrEUeXU=",
+   "module": "sha256-oqbODe2NGjalKCgkcu5sCGfhWryXO6or2qdeJXxRnok=",
+   "pom": "sha256-vz1hfZ7cOj6y/vcQhspAhsqCCbE9TTWY9k8C5QxGgUg="
   },
-  "org/mozilla#rhino/1.7.13": {
-   "jar": "sha256-kx3aM3idjgBP9bVHjuPW0iQwXeMwxIJm33w+SdUvxgY=",
-   "module": "sha256-dfUUBt5OtQi3YU3k8rRHRHVw0fY9vZDFnYdlXjaB4vI=",
-   "pom": "sha256-Btt8NWAQL2KnGeKxTXUINgMTX+Ri85ExT2c62Qm3rkw="
+  "org/neo4j/bolt#neo4j-bolt-connection-bom/10.1.0": {
+   "pom": "sha256-FJWkzLHYEFuoxIRykL+LQVI6e32ewm+enE6rzsl37ZI="
+  },
+  "org/neo4j/driver#neo4j-java-driver-bom/6.0.2": {
+   "pom": "sha256-sq8h6KbJwzrldPjglnGW5R8JVAqZzmWJ+3J5jMLyXxY="
   },
   "org/objenesis#objenesis-parent/3.3": {
    "pom": "sha256-MFw4SqLx4cf+U6ltpBw+w1JDuX1CjSSo93mBjMEL5P8="
@@ -2310,30 +2410,46 @@
    "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
    "pom": "sha256-m/fP/EEPPoNywlIleN+cpW2dQ72TfjCUhwbCMqlDs1U="
   },
+  "org/osgi#org.osgi.annotation.bundle/2.0.0": {
+   "jar": "sha256-uclUbsW+PrwuhbpJGRUK121kWUgFKC/IlRM6R9Jkp64=",
+   "pom": "sha256-i5z4pBKev1J48mNNNQnDcig5Ya0P3MhaJFuzXXoipcg="
+  },
+  "org/osgi#org.osgi.annotation.versioning/1.1.2": {
+   "jar": "sha256-9R8jXoDfj/vDDvG1V7bqOKaWYy1nVATsEX6VKXi4uGM=",
+   "pom": "sha256-sdMBKr/6K3/Eo9C67oeESUwHOYawANZVp4j6YXqqK8g="
+  },
+  "org/osgi#org.osgi.resource/1.0.0": {
+   "jar": "sha256-gfxQ8fHTikryjhMZB9Sv4hMkmqsFBgSE7coOYMSvm0o=",
+   "pom": "sha256-g6zfIl/7mkp7xYL1OkFFofLDvbtCjgM8AJZvY8YQ6CA="
+  },
+  "org/osgi#org.osgi.service.serviceloader/1.0.0": {
+   "jar": "sha256-j4ds4qmqTpWx8ZUpUCVRA+JIdCUFCmVPMoVEe6YBwVQ=",
+   "pom": "sha256-dVdRq2w3oaMa+1ueSllcDdLv0rUNcDshJVuCfFDtYVM="
+  },
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
   "org/ow2/asm#asm-bom/9.8": {
    "pom": "sha256-DaHcsibmzf2ttNrFkZFruRe1c3RnTZG9LxMAMTe0FSA="
   },
-  "org/ow2/asm#asm-bom/9.9": {
-   "pom": "sha256-D6JzNvp7YpI8qb3GlSbr5xKjv7H37ov3bEoLP4XxnWI="
+  "org/ow2/asm#asm-bom/9.9.1": {
+   "pom": "sha256-6XiDGaZk6tWHmD4Lwx7j2oY3Ohn0LcIhDtqMmbTUcAE="
   },
   "org/ow2/asm#asm-commons/9.8": {
    "jar": "sha256-MwGhwctMWfzFKSZI2sHXxa7UwPBn376IhzuM3+d0BPQ=",
    "pom": "sha256-95PnjwH3A3F9CUcuVs3yEv4piXDIguIRbo5Un7bRQMI="
   },
-  "org/ow2/asm#asm-commons/9.9": {
-   "jar": "sha256-2y9vJhULvnwSZga0oRUYNrzCKh4FpCOzWFaYvs6ZX/g=",
-   "pom": "sha256-GKXT7xN351RLPKMhDyYTlrmH9gEO9ZHThyra5jEZ7kM="
+  "org/ow2/asm#asm-commons/9.9.1": {
+   "jar": "sha256-wjGeAUznGZ8rf31W1ruZGGMWjD9LbNbJ9UKkk37374g=",
+   "pom": "sha256-3vcPp9Oku3FmC8ZhUjMpV5pLwxzMlsQtOlw7n3amtkk="
   },
   "org/ow2/asm#asm-tree/9.8": {
    "jar": "sha256-FLeIDLfIXu0QHicQQy/D/7gydVMqaolNxMQJXUmtWfE=",
    "pom": "sha256-cUnn+qDhkSlvh5ru2SCciULTmPBpjSzKGpxijy4qj3c="
   },
-  "org/ow2/asm#asm-tree/9.9": {
-   "jar": "sha256-QhePN3XJxj+eXhRGdH0ptOyk2RvW515cQ8+jcqR9OMY=",
-   "pom": "sha256-0BeI7Y5ujiSsr2y0p73MJzNBYlL6oAIylZ4+Lp3xv0Q="
+  "org/ow2/asm#asm-tree/9.9.1": {
+   "jar": "sha256-DzVVCWtyC4ILusqwtRVYm+4CAL7gmb2hTFYXOK6De6E=",
+   "pom": "sha256-Z/7kRrpRKHEwBzjw+Vb2GlAKhS9oYf9w8KPHvwwPpAU="
   },
   "org/ow2/asm#asm/9.7.1": {
    "jar": "sha256-jK3UOsXrbQneBfrsyji5F6BAu5E5x+3rTMgcdAtxMoE=",
@@ -2343,24 +2459,20 @@
    "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
    "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
   },
-  "org/ow2/asm#asm/9.9": {
-   "jar": "sha256-A9madK0e5ccTNO9nQ39O9P40iMqnyW2GRavHPI4gF9Q=",
-   "pom": "sha256-z4Ye8edF1XFUr3muFN80DtU0Hl3NAVfO/NLrfxqgXFc="
-  },
-  "org/postgresql#postgresql/42.7.8": {
-   "jar": "sha256-KjKp3LxC1npQrToN5e/RAsjSvkZyAEXyy9ZonxYKt8c=",
-   "pom": "sha256-gSWAq7t1dry37do8TLITXVleqFcIOstggFeYNRhUr5M="
+  "org/ow2/asm#asm/9.9.1": {
+   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
+   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
   },
-  "org/postgresql#postgresql/42.7.9": {
-   "jar": "sha256-iPH8OZLoDsOwSPeYAw6aAUqkeDxAr7VtPnqH7grfFm8=",
-   "pom": "sha256-UYbVaAzMRJZ49CxRC6Le7caVimN9rU8CyA/c6VpCKKY="
+  "org/postgresql#postgresql/42.7.10": {
+   "jar": "sha256-yrHNZ8+iXCXeQ0jlMimAKCiKh3ugHHfRYZ/kVBYZM4c=",
+   "pom": "sha256-KTQ79/n1Jz41ElfEm8EDoHXwsf9SS5tivYSUKZVmsb8="
   },
   "org/projectlombok#lombok/1.18.42": {
    "jar": "sha256-NIik6ZlMJllrqs7r7ljK02pQ472uxb5ytYNNPDtWAwY=",
    "pom": "sha256-ptIdhmGC3OpTRZNsTCOjLrTjfHO7au+oYH7hERU0Bf0="
   },
-  "org/seleniumhq/selenium#selenium-bom/4.31.0": {
-   "pom": "sha256-j6Ed533w4ozCMO4s/T+Hd1vI5CXBKsA6PYdaG+8l9rg="
+  "org/seleniumhq/selenium#selenium-bom/4.37.0": {
+   "pom": "sha256-RPEDRxkvwDC27s5Y8NEPWKpTvCgwVyvb8QD6H3G6vB4="
   },
   "org/simplejavamail#core-module/8.12.6": {
    "jar": "sha256-NuY0mVxejiFj/e5kLsZ7PrSiGqlfhmnZsH/J1iISemE=",
@@ -2409,336 +2521,511 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springdoc#springdoc-openapi-starter-common/2.8.15": {
-   "jar": "sha256-uXfRbS+M66wR6T/Y8o/NPnnarL0YfcNVdVWueR7a+9Q=",
-   "pom": "sha256-6El2GU9Q9Y28v/Zc/Fqeme5Rkx1lsYo8opRjJ/YtOfM="
+  "org/springdoc#springdoc-openapi-starter-common/3.0.1": {
+   "jar": "sha256-7ifM8yENojWArzMR8/VXoLuJjtrdxe9co0CH44NyjNA=",
+   "pom": "sha256-+V5it0fhw52pmflWN2+DomQ/yEz1hCXyfbb4cMlCJc0="
   },
-  "org/springdoc#springdoc-openapi-starter-webmvc-api/2.8.15": {
-   "jar": "sha256-9zFY1AP6MM13xNHJMinejeRuk5TgT+kKowcSqjL+Eag=",
-   "pom": "sha256-l1p3/VDobra2ZkiwQGESbBt3+yt9645nJkznZgSOqyQ="
+  "org/springdoc#springdoc-openapi-starter-webmvc-api/3.0.1": {
+   "jar": "sha256-g0jO7EirQzxjHiX7JbSpboOqLmkNyiLTd0deEA+KDiA=",
+   "pom": "sha256-DnoJ2Si2lELy7RQNNxKpD24+Z19chly3EKzfNG4MO6U="
   },
-  "org/springdoc#springdoc-openapi-starter-webmvc-ui/2.8.15": {
-   "jar": "sha256-nZerCNTNCSQ0TQCkAr1vfRvvZhWQ6WusIwaodnTJfds=",
-   "pom": "sha256-1WWtugNEiujx/i6e5j9r6YegniY6LlIJuioF8z+j7t0="
+  "org/springdoc#springdoc-openapi-starter-webmvc-ui/3.0.1": {
+   "jar": "sha256-Jn8W0OWcqHskFl9SGhypI6uyZ6K+8cH6y5JxXL2kkUQ=",
+   "pom": "sha256-Q/9HCXxUiKywKMz52Y2J3BQ/yeLkbT0hX02gLnRt9XM="
   },
-  "org/springdoc#springdoc-openapi/2.8.15": {
-   "pom": "sha256-AUIgiMePzP5b9+hoELJ27aawvS+8yX2sBZqdNrV4K2I="
+  "org/springdoc#springdoc-openapi/3.0.1": {
+   "pom": "sha256-7gUsDEpyfmWiO36M6BfyPfmxVMYsom8/DJkSJPlVqmk="
   },
-  "org/springframework#spring-aop/6.2.15": {
-   "jar": "sha256-CYLXdC5wdS6uHpbRAEfFPQxI1B+4GdB2Qy0hVM7qzJA=",
-   "module": "sha256-JFMrJqYHISHQOyMY70ZDTd0/k52rDeEdGI8FsUqQY+I=",
-   "pom": "sha256-U0eV77ORTS5oEbLHT7ouUf9f7iroQPKBF8iTTBeG8s4="
+  "org/springframework#spring-aop/7.0.5": {
+   "jar": "sha256-7KGkNdqXHgsmVXE16sVW0ba4bbehpeylHWHwJLvdYNs=",
+   "module": "sha256-xBMql06Mz0i1XZOIJR5FtmMwjiBWKQlZRCTu5F5cktQ=",
+   "pom": "sha256-+7l0nyzIi/KzJ1jjSwAYUWFsNBm8yWiHa+p7Vm0eJqk="
   },
-  "org/springframework#spring-aspects/6.2.15": {
-   "jar": "sha256-Paf26bIM7JXeoWQvWgS9Vaswi1qGzZRZ3gc3Ag5SrDw=",
-   "module": "sha256-y8+lEEOHfEGr3uJZqaQpiu1wgSQdRQgyhRfiyHloVkE=",
-   "pom": "sha256-RxK/mRc7uXU9zg6RkTBE3VmJJRerudxnxbJLXqX/cOw="
+  "org/springframework#spring-aspects/7.0.5": {
+   "jar": "sha256-5Ur+wQ0pcVueBzTwxkoy+VCvWSNR+wnCttCjvrbwfDE=",
+   "module": "sha256-jR9I91cbSXIYhPMyqY6f/DNO5ur7ue5IQWCcoN3FgI0=",
+   "pom": "sha256-+ej2p06eVcGgY0HNimm4NCt+eocXNnmVjLS25EA1LDE="
   },
-  "org/springframework#spring-beans/6.2.15": {
-   "jar": "sha256-/7qFQvZ5myr73L2nFeGFy1O7HUlzibohAvlQiNFWTCw=",
-   "module": "sha256-7kXprclh/5+Rv6R17aK3vVLW0uoPdJmhKkAI8unis+c=",
-   "pom": "sha256-0eA5CbmfAyqPOnjDjawnhiz/+VHknr05VnsP7qObJGc="
+  "org/springframework#spring-beans/7.0.5": {
+   "jar": "sha256-YXnWFdJDVN23v6Ra+G5pR4U/3mLibCGYU5696g/zkgs=",
+   "module": "sha256-wYglqJSuGDYkpCJleFoKNo7JdjbfI50ZicsqnL3w+54=",
+   "pom": "sha256-GXG2D8rUMKyTlbbz1pSeBenIWD/Y6ePINLhKrmzKSTg="
   },
-  "org/springframework#spring-context-support/6.2.15": {
-   "jar": "sha256-ZabHZKDoDE2bpRzMaWC3CbBLqkOCtncQQoag5V7iCLE=",
-   "module": "sha256-/vzw3wXAedYnn2Sz4h/uB21tn/rOCohe8g/lyO+GM+E=",
-   "pom": "sha256-Dj9mdUuX2p6SNrUfPOfqgmJlJ/ZLZUiAj/4X5XtRWQ4="
+  "org/springframework#spring-context-support/7.0.5": {
+   "jar": "sha256-gd0cf4UqgIlq+rwP/72oYoy+cI9lLTcCojxTgyBWCe8=",
+   "module": "sha256-VFKWsivkstqBo+YyCtEHc9FsEhnTIwt2gaUrwFlHUq8=",
+   "pom": "sha256-h7He4Q5zsFp/6TkO7dBw0Hzz0/d7s8jlDDiZ3udE09A="
   },
-  "org/springframework#spring-context/6.2.15": {
-   "jar": "sha256-EVehzmgQxKwytfB7NcFpxX4kiaBrTtCmu1pWRUb51Sg=",
-   "module": "sha256-k7bp4coUNxdTT+7us8XYZxl/1rGziXF64v/kyL4hBDc=",
-   "pom": "sha256-JEyylmZqdv6WcN/Uj4jhjyC0jRMNJePQAUamKhQrCpU="
+  "org/springframework#spring-context/7.0.5": {
+   "jar": "sha256-QM2XpQhAG3kd1t0PXwpBVNVlDtelIFi/PcwcPfVcMqQ=",
+   "module": "sha256-ul5AKlEE9x9Fbg0DQMI3fVOkPOi/paDD8zwg+57BoGE=",
+   "pom": "sha256-eO2aOu0veNnDSNjDMTWYqnEdzIWAOjpBuXjMydWtfn0="
   },
-  "org/springframework#spring-core/6.2.15": {
-   "jar": "sha256-7+vtYJkq7wC/uIhx6OpZBChCWqQtTNvty4jKPkfPBbA=",
-   "module": "sha256-u6GcNNaHEXLme+gXreYVmNHYVJQS5nHVM35WPPEMJUQ=",
-   "pom": "sha256-sY2BOckW6c7cMVOKFTd+HYBJtNd7EUxFLObPT/IK/nc="
+  "org/springframework#spring-core/7.0.5": {
+   "jar": "sha256-dox6MzPdozICiyCtklwv3TyJ7616Haq2XrK+t2LjvD4=",
+   "module": "sha256-Vzycajt6Jtj3RkV5S3vMUjtZgshwbEZAVvyKQpb869k=",
+   "pom": "sha256-sZvCFRrUzT1q+cO+vRdTnrfJGZavgVRZhEYcvXPKKkY="
   },
-  "org/springframework#spring-expression/6.2.15": {
-   "jar": "sha256-JdXyYvyiuLMFaODAU5DYBLd6nLd9dd9x5X0RFXLufaE=",
-   "module": "sha256-DrA9HHFMZKAnGdBF6l6Dq10HX1wjHgg0cvok8xAm+pk=",
-   "pom": "sha256-L0Xg8AAOqZYI4ZiiWvM2yWlBkdsjvIVMxRLLY+5Mc6Q="
+  "org/springframework#spring-expression/7.0.5": {
+   "jar": "sha256-eD5klcLkzUULdN8sRcL4aOROIe+C+Tq9kWDs7EIOkRw=",
+   "module": "sha256-R4Y48orrhLeA4xI0/EZ3R4J8OsG3h4RYc0XeDPwS7+M=",
+   "pom": "sha256-EUOD9g5nmEHYNUZrbyn6/10d0VwBFKZnzxgZBjg9OTs="
   },
   "org/springframework#spring-framework-bom/5.3.25": {
    "module": "sha256-bPPIDzsrxVO0LptyC/9x/bBxUmy4kMVwkz2deAd2JQ4=",
    "pom": "sha256-XMA2phbyoFlZZtPbyZ2uY1rJsY4VOLX+rXsqPL/mgog="
   },
-  "org/springframework#spring-framework-bom/5.3.34": {
-   "module": "sha256-Xd1Euil/Pd6tp4FeR2aFMYvYh1WdN5mqcLdZM7Uf1QQ=",
-   "pom": "sha256-bQYW4lRNcRXcJJgX3XWKNN+mdzKRgrQuF1QuEz5Vcy0="
-  },
   "org/springframework#spring-framework-bom/5.3.39": {
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/springframework#spring-framework-bom/6.2.15": {
-   "module": "sha256-EKzuZXhyqORS4PeAAVHCUjxraWLlz2CbgiBVtZmeRbc=",
-   "pom": "sha256-qYkQ2Z3IAezaYISGdbb/KsWI8xmJaAW2MdpjiPPjWD0="
-  },
-  "org/springframework#spring-jcl/6.2.15": {
-   "jar": "sha256-HDLWje7EwGlX4zEdMv8FkK4DhEtJ5cLh2hVCSEEWW8s=",
-   "module": "sha256-uk+M4Nnn3Dnb3Tg+z3wmI2CPhvpIh9aEC053BuXJbz0=",
-   "pom": "sha256-9DqwJv4y60AHbkYHaZtj2X61vxiQNSYh+4TslcoT9y0="
-  },
-  "org/springframework#spring-jdbc/6.2.15": {
-   "jar": "sha256-zr4eDtVfBP1Y8GEQ4NsLRYlU74ovyPFaBz6+k5OLVEM=",
-   "module": "sha256-ChfIHyQMJgE0WPnT5e2HJnycXIm0h1ySy9TcjQJlrjk=",
-   "pom": "sha256-3++pFMki9nAkShLLpeSta8pvLj/t47JlMMtb+oJCR/c="
-  },
-  "org/springframework#spring-orm/6.2.15": {
-   "jar": "sha256-ubhC33gtoJYSSwWPpH1vAe1G44151FcRzgDaqMIDO4c=",
-   "module": "sha256-HF3Uf9KERa4GRAlVvqpspfekFc1wiXG5TKgsRAGi+wQ=",
-   "pom": "sha256-diKRrRkgL5gK4ygzktg6Faq0+t/Kxc+lvp/FftOYvZg="
-  },
-  "org/springframework#spring-test/6.2.15": {
-   "jar": "sha256-1k1L1vUZAZWiQ2NM4p4dK7eJa75Gkoilzy5CRqr76FM=",
-   "module": "sha256-ZrtrvH/5uI9oWVpEyZA4qh7UNt4aUSkFPKc5c0g9qI8=",
-   "pom": "sha256-/zjLtd4LATw8QFoESDncFURolXOC8lUlkNn8W8s5jYE="
-  },
-  "org/springframework#spring-tx/6.2.15": {
-   "jar": "sha256-q/mvzpQ/GPP3asT71liX/dmbMdX8FhbgBoMZwYxSXJ0=",
-   "module": "sha256-gBrC4igQH65mkovz1V4dlAG5/dBM5sadIvg/VQxsdwM=",
-   "pom": "sha256-gYOju+vPXj7WgjBNvI451paZwVuv6h3kN2L29SuMbaI="
-  },
-  "org/springframework#spring-web/6.2.15": {
-   "jar": "sha256-v1UTRd3JWbpjZzupB/bkig+E9S5rYKGawy5f3u1a+Fo=",
-   "module": "sha256-YTTICaGJA1/phzCZiRa2QkcUOvGAyyH3tDgVvGd5LOY=",
-   "pom": "sha256-iVUNaEx5NMXKLPUbyKVwkWy0tuaKdQYeBwa6d/8Itx0="
-  },
-  "org/springframework#spring-webmvc/6.2.15": {
-   "jar": "sha256-EY0WvebqaqNcCQbRWByN6gbd9TZoVFaR9z3u1Cyy6sw=",
-   "module": "sha256-bZmKd5Znd4bLFuB/PZ3rEGa8qOQtEQpGUzA9EvW7FdM=",
-   "pom": "sha256-d8pmksSp853P05Ku52GVST0mtHpXw2LatEzOCWelhpU="
-  },
-  "org/springframework/amqp#spring-amqp-bom/3.2.8": {
-   "module": "sha256-mEnxgFpANREGymKMuolCSr/uBCfm1KJMB01mHtJu0HY=",
-   "pom": "sha256-HVvrbKFOhDBi55aSGTzi7F7IhS5E8RNN248L6mzzNWA="
-  },
-  "org/springframework/batch#spring-batch-bom/5.2.4": {
-   "pom": "sha256-aRsJTkew0gedS1OPnF70TTPE5Hc2RLQYATUNzh7mMwc="
-  },
-  "org/springframework/boot#spring-boot-actuator-autoconfigure/3.5.9": {
-   "jar": "sha256-suWxH6FSw0obiK0zJ3fFqlJwGwznSCmiuVAK36wI6nY=",
-   "module": "sha256-2K3Vi7ga941IGEX2cdyIeR7uP7nMDNVr2Zuiohc6dvc=",
-   "pom": "sha256-A2/NoaPfUCTC1aNh2j9gmGT7IG42OEhKZKH50dJJqw4="
-  },
-  "org/springframework/boot#spring-boot-actuator/3.5.9": {
-   "jar": "sha256-ONpV01nqGLYQHhroSM1aBHuJ1xqcA7uzZWd4aaa3BUo=",
-   "module": "sha256-eGv++cs2B/hsaTDdnFEMjMyiz8yrV4n+91SN6XrgWIU=",
-   "pom": "sha256-oO/foWRVYb7800cZpYGTFG4Dy1/OIXdyEWk/H5ZpvN4="
-  },
-  "org/springframework/boot#spring-boot-autoconfigure/3.5.9": {
-   "jar": "sha256-l/2fl/N6JG2y9TGELzEsTszS9e60hDbHMu4QYTJ6hTI=",
-   "module": "sha256-lgN5yJB2Tclz5t3Jd9OVSUVOYrThLRwSxZ8+PIMYIBc=",
-   "pom": "sha256-2wJY1a9XSjFChfaEYrEQLAOtCLMW5uz9+oWL/FCnw5k="
-  },
-  "org/springframework/boot#spring-boot-dependencies/3.5.9": {
-   "pom": "sha256-pSQYG1a7OBIP2VmJofF7g6BhAqzPYggB5GeH5XZkoE0="
-  },
-  "org/springframework/boot#spring-boot-devtools/3.5.9": {
-   "jar": "sha256-rRQEfHMVTHN91l6HSIggL/1tOnLdDRpEvjmtWTGDWOY=",
-   "module": "sha256-oqXVTIi+SzSHb4nEKzLLAek5USWcBKwJ6/9uloBP1pk=",
-   "pom": "sha256-FWhs12SuGAnf/v23OO5ON1K/4sm5PCrM1agM0VVGU28="
-  },
-  "org/springframework/boot#spring-boot-starter-actuator/3.5.9": {
-   "jar": "sha256-+HrGQUEYchtHDmKXdU8WYPxd0GQgC+ItDUCSP3cqKU8=",
-   "module": "sha256-48RU6GcZNLHMyYns2VhQMMINUmTyVADLn8LQ0yvOMKo=",
-   "pom": "sha256-NKLnmYLRO2SrK+58UMYb9WXwpB2qskeY1TDghd6I+Oc="
-  },
-  "org/springframework/boot#spring-boot-starter-aop/3.5.9": {
-   "jar": "sha256-rKkirwkKonBZoIqJuwT6sdlCOSP6ARwXPih5ue4/RoI=",
-   "module": "sha256-WrkUOa12LdQqEibq/NPyzvE78xgvuACpSVUxbuwOyU0=",
-   "pom": "sha256-4VS0RTpxgAZVpn5H3DDo05MSMEp+AAxRIPsulT6Gu0o="
-  },
-  "org/springframework/boot#spring-boot-starter-cache/3.5.9": {
-   "jar": "sha256-F5UzIkY6QUVUhEDiU/SufAN8Yi1/AmX8GKz8Uh4M67k=",
-   "module": "sha256-O3rbx0jqQIdc7sR/nGnwIIUJvxFcsiooNLxgP7QKeIQ=",
-   "pom": "sha256-zXxt0xP04UDh5CoYMiJ2C8nfkZGqjbOcnmn+5e3oVXQ="
-  },
-  "org/springframework/boot#spring-boot-starter-data-jpa/3.5.9": {
-   "jar": "sha256-xEKcrOgEBTNj28gf8LIFjCDoScxnRaWDE8Ph/hAZ+fU=",
-   "module": "sha256-82A1OVrb1hawJAKBKPxPhdg2xCtPAzVf2nLMDsmaOIY=",
-   "pom": "sha256-HF+O8Ncv6pepUMre64qNquv/gFbyNARdf6a8nzohtwY="
-  },
-  "org/springframework/boot#spring-boot-starter-jdbc/3.5.9": {
-   "jar": "sha256-NvlDg5b3+ugWrTMkVVAzqPh/Vs2wqUS5oITRI5tX/HQ=",
-   "module": "sha256-5qpcjmsWppu0jZJ318KQL3z1s8atQ/VeGlkWII8L8YI=",
-   "pom": "sha256-XbabZDl133AB2FHxJsezANkDgXES3XJATvSrsGN/xVM="
-  },
-  "org/springframework/boot#spring-boot-starter-jetty/3.5.9": {
-   "jar": "sha256-6yatBlTfmLqqO+jhl5PTwZQI9/eSjNk/56U6VZ8ahsg=",
-   "module": "sha256-Onw6jJuqMPG6mqgv4VmDm6VsErTz0CT5lA9Rol7+6Kg=",
-   "pom": "sha256-yL55Po8pPLg6cwvtfE6WQj+gMaCdwScDmIR7rxUNheo="
-  },
-  "org/springframework/boot#spring-boot-starter-json/3.5.9": {
-   "jar": "sha256-La26vX29wvvSD8RDErBBBqkFVXmYCgswCppAW/Z4Jvw=",
-   "module": "sha256-PmtvNe4JX4xWZPLkSXfwr0anh3IWkkC8cmziIv5Pj8M=",
-   "pom": "sha256-9WCmiWAGvh1NRPGrKk7MRAnUgS+G6P0tGXjF4NW/Ozc="
-  },
-  "org/springframework/boot#spring-boot-starter-logging/3.5.9": {
-   "jar": "sha256-9Hf1KnykMdgiB3br1DR9ApgWhp01ML5u37ccW7lCGcA=",
-   "module": "sha256-B6NUYIqXJFapZc5N8hUNDDPvvF8lbh9tdWAursC673M=",
-   "pom": "sha256-GTsk5u6Ew+y7KZANCEa+1f4z+kmdmB76mz8ze6HxYfU="
-  },
-  "org/springframework/boot#spring-boot-starter-mail/3.5.9": {
-   "jar": "sha256-qeJm6i7I86q6rf3mTIRQFPT+KNPa/YgZ5x4Kx15pqRU=",
-   "module": "sha256-QPuBOexFl977THrHQBCb3fD8j9qyoJL4OCZuEYXjh5U=",
-   "pom": "sha256-UQ4DPDjhD+vv2uH2yA/HqSfvRF4foeGdzdjVgjajn58="
-  },
-  "org/springframework/boot#spring-boot-starter-oauth2-client/3.5.9": {
-   "jar": "sha256-t5MKDnHcBe9aVH39fCz7y0a4pU/FZFjaeV1lCLeTWYg=",
-   "module": "sha256-TEmJxJT9GSpLeJDZ4Rn8x3LVZDI9TmoEYzzBBSaIwaE=",
-   "pom": "sha256-TXfB5dTtMMaVoxMCftWh1iZYCqlWRGIrzwKZnmaIowQ="
-  },
-  "org/springframework/boot#spring-boot-starter-parent/3.5.9": {
-   "pom": "sha256-a/8QOCsngra7XFu1eyQrXmfrKlqZTrSNf68ZxYab4o8="
-  },
-  "org/springframework/boot#spring-boot-starter-security/3.5.9": {
-   "jar": "sha256-a20UC4CUEcHmHvMMCMn7misz6z4zSsQ9rrl1dmGGtQ0=",
-   "module": "sha256-flGpaHSTdtg1oqnFynXsqs1ZmFV/VQelr9N9TQ4I1JY=",
-   "pom": "sha256-sJL86JtegS+t1c91nIQyR3BrpId3XLQCQEmKL2v09jM="
-  },
-  "org/springframework/boot#spring-boot-starter-test/3.5.9": {
-   "jar": "sha256-nuT7Zj10sSdRe3Q2sZ5xWLjqMfNZBEBAGW6Tyuy+ATg=",
-   "module": "sha256-h8D/BWkrOYGaXPc3kF1TiFkhJlb7OoSbzUfoFVtu5P0=",
-   "pom": "sha256-PNnxDr51tGi5vXE/SeCN6lAC3vroDcmq5V0SvZVJZzE="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat/3.5.9": {
-   "module": "sha256-gQwqkys0bLPn22v5BDqOfrXY7rh5mhZW5VXbP80gzhc=",
-   "pom": "sha256-9T+P4+HPlVOZlZghEhK2r+WLvdmGk60+5z1YQGef5ig="
-  },
-  "org/springframework/boot#spring-boot-starter-validation/3.5.9": {
-   "jar": "sha256-YvgLctv0mRBeJKejB6YGXBSHKkMAyIVSEEjo/n2wBq4=",
-   "module": "sha256-b2Wsdd1Icn9VrPDFOH/fGOn4Ub42XazuPlxsR0EOMgM=",
-   "pom": "sha256-PcwtHG9YHEq55RuLj6VVrBodNb61+LQeAInG5hy2ht8="
-  },
-  "org/springframework/boot#spring-boot-starter-web/3.5.9": {
-   "jar": "sha256-1uiaOhxAl6u2M50d2ceOT1phCwhRMoLEozehqzBi1Yw=",
-   "module": "sha256-EOS4P2z3t7DZoYR5wPoN27kBieg6n8b5XDbBz7rDyR8=",
-   "pom": "sha256-S1RWPAXue+GRUvr8qKJiizlnHJtHbIAJlUvKRQuVFJw="
-  },
-  "org/springframework/boot#spring-boot-starter/3.5.9": {
-   "jar": "sha256-v2VTgYd8li+gEY55LMEoPIXCvly9UJNjN9BCIC7ZKq0=",
-   "module": "sha256-9drN/wtAcDiTvUQbIjy7scM/aRz5DAjV0gRlzILstFI=",
-   "pom": "sha256-bSjGyjvkiDNamh2MEKXA4zR8zaEI6uH6dRbIA9GJIow="
-  },
-  "org/springframework/boot#spring-boot-test-autoconfigure/3.5.9": {
-   "jar": "sha256-pXh6q9FytcuRTIKgX9VtM4vp4Mh6dUumWkvnI2/Vksk=",
-   "module": "sha256-nxZg2B88fiIdJ7kO3Dl0/S7p328rBUS7aEImREsz7j0=",
-   "pom": "sha256-Zt8OEiB46gWGU+JFVAXK/WuB4m8j62gRmD0AZaunFmQ="
-  },
-  "org/springframework/boot#spring-boot-test/3.5.9": {
-   "jar": "sha256-Ore0w+b9+h1MX/Dxbzj1pRbUrF5Dd9jhWPVUot3RudI=",
-   "module": "sha256-pDcZJr1NKQYDBu4ImMzzjzh8/ru6xXOU5N3SEGLxspY=",
-   "pom": "sha256-CRzo9hbNeRG9O9o+hYIbnHR34Y7mFsb8h9fzEvOfguQ="
-  },
-  "org/springframework/boot#spring-boot/3.5.9": {
-   "jar": "sha256-9gN1aunwT11LFnzXS+e7JH1VvKXk+FwtFLxS+U48iP0=",
-   "module": "sha256-8coewxBOi7jnbF16C4RdhQUmHbAiYH7joU1y5nSh6sk=",
-   "pom": "sha256-unVMTjipNFkz9hqqCudvreiKEIe6fAWrIj1VfhLDFyY="
-  },
-  "org/springframework/cloud#spring-cloud-dependencies-parent/4.2.1": {
-   "pom": "sha256-ktuXOlcqL1nZIAYhy4EPPShvPfaG4nGCHzgAQgApjk0="
-  },
-  "org/springframework/cloud#spring-cloud-function-dependencies/4.2.2": {
-   "pom": "sha256-JdZFU6d/QWigqkVELGYwQ5V50WBK79Ba66F37gdhE3g="
-  },
-  "org/springframework/data#spring-data-bom/2025.0.7": {
-   "pom": "sha256-g+s4haEeTK0l/phmsbRouPazxG6LaIc499/nIGqylmI="
-  },
-  "org/springframework/data#spring-data-commons/3.5.7": {
-   "jar": "sha256-cCllXaRHL+yBTJsuHCassL3ML0qOpmAnffEUIxbztnI=",
-   "pom": "sha256-iDa7cXYnGlOIbJGlkiu/IgHDVsGsm16H4ej1so5RBnk="
-  },
-  "org/springframework/data#spring-data-jpa-parent/3.5.7": {
-   "pom": "sha256-twJOmG3BnZ69XP3nlD7dxuGv/YGiZBEbR10HiRjo3Lc="
-  },
-  "org/springframework/data#spring-data-jpa/3.5.7": {
-   "jar": "sha256-N6ExSIL4Ve10LhmEBG1L6qT6YFObMyHlyEkRpCjNs6w=",
-   "pom": "sha256-eVvhps1PxovwtnHLPu9HAkpr7mjDwJ0YuNWdXL923w8="
-  },
-  "org/springframework/data/build#spring-data-build/3.5.7": {
-   "pom": "sha256-Q2ob1qe31va98azYFKck2EgVKWyr+GbNzglwHOGu5wQ="
-  },
-  "org/springframework/data/build#spring-data-parent/3.5.7": {
-   "pom": "sha256-d879+MID97s9X3Y3Ie3IDNJZgb+CWCbFGSblO8YkoYM="
-  },
-  "org/springframework/integration#spring-integration-bom/6.5.5": {
-   "module": "sha256-DZzEPBA1cTeJ2HafYmV9AL6HSp/ydY6X8BdswGqgzG4=",
-   "pom": "sha256-Te8vzdfp1OmjFnVTlknaLO8edrDhzKa4XxJLhEOum4E="
-  },
-  "org/springframework/pulsar#spring-pulsar-bom/1.2.13": {
-   "module": "sha256-bc7UmAo2uivkLfjEhjuY0a1/ZnImZSwSr+ikXr39nRA=",
-   "pom": "sha256-uVCz34oFLCQcvk1CssEi8NvnlUBuDapzN+dpm0AlMN0="
-  },
-  "org/springframework/restdocs#spring-restdocs-bom/3.0.5": {
-   "pom": "sha256-y4kMwy7q5YyVFx9BkVjDG3nN2CCNOnYCgYEK+zFc+4E="
-  },
-  "org/springframework/security#spring-security-bom/6.5.7": {
-   "module": "sha256-H137H8PzPUMhnHLL5XL1m35drwM+/57lOHyeF/IqZZA=",
-   "pom": "sha256-IRUCzNfOFqp2mn6bWIR8NV/9HW/886wWD02QF+uXLxo="
-  },
-  "org/springframework/security#spring-security-config/6.5.7": {
-   "jar": "sha256-bvXiMFSGLkyD+UPWwji8vmBupHRmL6OvqbnjsoeIIAo=",
-   "module": "sha256-lzEa+KTLacsK+yIop0KKp6hpPc5Eq/fRrSFWE79Jo2s=",
-   "pom": "sha256-coU3YPN8+1N6JdBbU0DBZ622PmZoJjiAGvx4VSgyFss="
-  },
-  "org/springframework/security#spring-security-core/6.5.6": {
-   "jar": "sha256-3m4cc8E+BuzjgmRRnYfzT95dRWirdluf1ZXf55EI9dI=",
-   "module": "sha256-PIW16ACymqOdKqwazXQklNd8/ePWmVS/7M9yZJqm8p8=",
-   "pom": "sha256-Tx+VtoxGAOsZHQWmiQV02c5IUl5OkW1lKPTWRGI+x6Q="
-  },
-  "org/springframework/security#spring-security-core/6.5.7": {
-   "jar": "sha256-30TykgPTKfI/8WbyAyYa2C6tqborzmp7mnusElpCTQo=",
-   "module": "sha256-g9iL+mV+KXrUXCLqGmiafrOrijiEUKTiLcTt/oz7kFo=",
-   "pom": "sha256-c/aUPVydbbU9BBcLh40YbbFXO93w4UgVVz6VDxJMh9I="
-  },
-  "org/springframework/security#spring-security-crypto/6.5.7": {
-   "jar": "sha256-/zl+gXWHvr9w+ukk441IkvnbEclm9YzlM+K7j7fVGdo=",
-   "module": "sha256-n1TfXLZqu+1ItuSdbDpDhk9MamOnaemO8Em1/o7i/Gc=",
-   "pom": "sha256-yCUVr7RzYmQEerKlV5mTbvL2Ut9Bm6me6IFFcv7UM5E="
-  },
-  "org/springframework/security#spring-security-oauth2-client/6.5.7": {
-   "jar": "sha256-gEvakmThQNGYbf6fvgPK84NcyjbOVTZn8vnjo+KDjaA=",
-   "module": "sha256-3Oh0SE56YFZp6P8WuKHEAtthiVJ91sterU0niun4UlY=",
-   "pom": "sha256-p88LOYRiBZ0jPJqEao8uGAqeMZsfLioTwpyDR1+s8Jg="
-  },
-  "org/springframework/security#spring-security-oauth2-core/6.5.7": {
-   "jar": "sha256-OAuNKH2oT6LZljCXs3hyHZH1ElAeeNT+PpOsHBZdqKg=",
-   "module": "sha256-yw85w12Heec9ZbaZcZlpCddUZi89dY36W/oK55+l/gE=",
-   "pom": "sha256-azUu4BT0ymThBHwkdJDiClwbKODG4uzTiWgQ4iVdkDM="
-  },
-  "org/springframework/security#spring-security-oauth2-jose/6.5.7": {
-   "jar": "sha256-Y/nZdx6uC/vqBfTyt4u4gIxGd8kDb8FhnxqmEm+4H6E=",
-   "module": "sha256-dS23gBez4PtViMXj+EFsCIqoQL2eQeS1MRqXNF4OURc=",
-   "pom": "sha256-ARdM1j/s0+9dyguWbnu/U8iX1I8rvw99RISWDNAfx8M="
-  },
-  "org/springframework/security#spring-security-saml2-service-provider/6.5.6": {
-   "jar": "sha256-8cSk0TmHGgGqFCgAJwS9gshnuhk9EP75zsjwmTyDbkY=",
-   "module": "sha256-TxvWUM7cGpsEUhHZe7CQI/B3qpnQaZYezQeLfaDtnIU=",
-   "pom": "sha256-mB2rtFaeAVtbiIrv2XPrYBuvLUrdKHDcp40ZoDhMS0E="
-  },
-  "org/springframework/security#spring-security-saml2-service-provider/6.5.7": {
-   "jar": "sha256-NMuuEQ2lWVs6EldTWvCyTJ0DKXVR28mdDNzlRb2HNtI=",
-   "module": "sha256-yzDj1escxuxxkvSL8d4869FxmErb+Hy5Soy+TiO6GM0=",
-   "pom": "sha256-v+AryIXn1BFS8Au6uHphG46kasDpaY2e8ufbisBNn64="
-  },
-  "org/springframework/security#spring-security-web/6.5.7": {
-   "jar": "sha256-E4TwexUN5/WIPpCDjSVusB61SyMIKJbszf5dAsUbv98=",
-   "module": "sha256-HHzDjaUTbbypGvKrM2/5cyZ2grUEeku1Xw4ZITuXx38=",
-   "pom": "sha256-Fp8BpbKcDe0BeeCuBejzX7ele6B3K2QeY2d77jcafcA="
-  },
-  "org/springframework/session#spring-session-bom/3.5.4": {
-   "module": "sha256-8K8vtRToQlIIbf0hKfJevHJbNaBnxhjPZylFpg9ljdU=",
-   "pom": "sha256-6xUKLWxUZej6HQ8VlHQvmHVpw6BhaqfMknFTxNus5F4="
+  "org/springframework#spring-framework-bom/6.2.10": {
+   "module": "sha256-c1FObtnw4rZ83ukm8QT93yc0vPtI5eZEPo1qwbs3UFc=",
+   "pom": "sha256-NUCFKBQ8D99ynzuC00PuBaAReU3+E4oMrer86pOsh08="
+  },
+  "org/springframework#spring-framework-bom/7.0.2": {
+   "module": "sha256-+3+nBI3qzmuFDm8sqWoIn2C8tKtNKhsZOaG/PrgOHKw=",
+   "pom": "sha256-00mTsqATTgb6NDmD6zdMojzd+LNNcaRsr0sjXuCHwGc="
+  },
+  "org/springframework#spring-framework-bom/7.0.3": {
+   "module": "sha256-zkzSdijO42aONZqQKx8PVcU0hKiukBaSmPFBJUbFmXk=",
+   "pom": "sha256-uu3mVDJ6wgRFMkqoSgBmvEKjDWEJRx5j7utdH4uc2qY="
+  },
+  "org/springframework#spring-framework-bom/7.0.5": {
+   "module": "sha256-pvhsrU/TqrHaDKwt9QebQtutOfxIGkR/CMXxkDz1eBU=",
+   "pom": "sha256-02dGSAsal22dP4GlC33Ne/CQHm2U5EG3p9aDEzemNHw="
+  },
+  "org/springframework#spring-jdbc/7.0.5": {
+   "jar": "sha256-ZNHVOlADrc2Rw5Z44NIac/KaEBBGOwv5M91Nd9NlfiU=",
+   "module": "sha256-VOEDbd/l25X+UAH1cEL2J6uFJD6zmhvi2NtR83muKwU=",
+   "pom": "sha256-zQJ+v7IJ5jWQEJwz1fFz+ALHuR+Boc7AWgkaRBZeNnU="
+  },
+  "org/springframework#spring-orm/7.0.5": {
+   "jar": "sha256-I2Ergf77UEXKDObJABqrnNoNcH/dTroDqAGZovdmThY=",
+   "module": "sha256-tPa4Wh27f29LyVeGL0zw11RVqqUyQxTqtdQuXRQh73Q=",
+   "pom": "sha256-Ba8akzSICv46npkc6umzz0My9+QblLWLD4KmD7+dTJY="
+  },
+  "org/springframework#spring-test/7.0.5": {
+   "jar": "sha256-I17tMVtEyStUTznbAnFnRelqtfRUoYB6eoYU3u5j50k=",
+   "module": "sha256-yFvLmAfPRuzA9uMu0MvmY7f9uqXUdNzHTJoycLdeNBg=",
+   "pom": "sha256-uRNS35yavFLJAaAjE67SXL1fwtjakpYfwCT4JRpQqoE="
+  },
+  "org/springframework#spring-tx/7.0.5": {
+   "jar": "sha256-rP2kBy1La15oQliZUi6aGXsdr6BbrCc1s2yf0zo03go=",
+   "module": "sha256-7EiLwyj62ciSeOLh/Gerf54jeQy/v/mKwMu+Er+H+CU=",
+   "pom": "sha256-K4/ubEw/xg/9H54BvU/ffj++AELVuBU9Us8yK4M9Wws="
+  },
+  "org/springframework#spring-web/7.0.5": {
+   "jar": "sha256-cnkAvbtFj/I5WAG9R9GD3HUkpvmi/LzfWaLgT5rHjfM=",
+   "module": "sha256-JZ948gdHC088fJVq6EadbJtXPUypUWzY9/O6qTfb4Fw=",
+   "pom": "sha256-IpD9i+ZWTPTlfueNNetFRmXfdDbxP0j6Ii/hUtUBSCo="
+  },
+  "org/springframework#spring-webmvc/7.0.5": {
+   "jar": "sha256-asRvpACrF72QDp3j1MWyS0HAiIWyFsbyIvX997nEeY0=",
+   "module": "sha256-XlcGDiMMRrLllOEgZFBvJlTodijtqFn82CpUbE7R+y4=",
+   "pom": "sha256-d2sCxB11K43sKt3uHYytjxko++sFd0KopPIPMDeUKDw="
+  },
+  "org/springframework/amqp#spring-amqp-bom/4.0.1": {
+   "module": "sha256-UqTojr3Jnj8mqfLlv4CMAZuaelBej4WfhpffzhaPuak=",
+   "pom": "sha256-3bCdOwZ/niMMK1E5diE3hhajEMqd8OP5dOclmh2fDdM="
+  },
+  "org/springframework/amqp#spring-amqp-bom/4.0.2": {
+   "module": "sha256-qILrQSZgX5VC1v4+/kTIhI/Jd8ABPoY0pMBu7DHbSTM=",
+   "pom": "sha256-sl2YBY3+d0ANNEyIW/CvEUaJ9d6XJHfqUtxdoynMxLY="
+  },
+  "org/springframework/batch#spring-batch-bom/6.0.1": {
+   "pom": "sha256-T+tChvru9Wl6mUBMisPuKyt2Pm/3ON4djwRAH7kiLFw="
+  },
+  "org/springframework/batch#spring-batch-bom/6.0.2": {
+   "pom": "sha256-AMbn8lpqQU/gHXMUeqPQVdvseZ4fdn+j2gKwoJ0xIOY="
+  },
+  "org/springframework/boot#spring-boot-actuator-autoconfigure/4.0.3": {
+   "jar": "sha256-bT95LG2jdYzOpnYhE5Ok+G1un6Fw3/Pb8kFZnQ+r0uo=",
+   "module": "sha256-Rq5qEcxzXT2Fq9lI5/ZksGRx4IYCZ6d8Q2gKeEKZdos=",
+   "pom": "sha256-gRcatjQm2lUqh+eUHzX4Puos4ecUgThCNM25HJ7BtEY="
+  },
+  "org/springframework/boot#spring-boot-actuator/4.0.3": {
+   "jar": "sha256-5fzaaXKd9M2LUqULdtz733X0/jH5STisJtR0EeV+T40=",
+   "module": "sha256-sfZFuNI0v8xae9zwtA9O+B80Dy5BJ2QXAFvSjk7bRMY=",
+   "pom": "sha256-LazcMlISgDyWNNFtoCI4shwWJVzE5S6yfWsWUdzU5ik="
+  },
+  "org/springframework/boot#spring-boot-autoconfigure/4.0.3": {
+   "jar": "sha256-DRkc5+Td+8TuU5jcz1QODQVSz7Yt6nc14Bo5W4XzDig=",
+   "module": "sha256-MkmK4Usfz0khs8mxqckINwIFK/IedPvvPbQ99/pHh0M=",
+   "pom": "sha256-XhhkvOpD8mNVAe8dgSyjxRb317d2eCHpJvQLtp5fs5I="
+  },
+  "org/springframework/boot#spring-boot-cache/4.0.3": {
+   "jar": "sha256-Sk4r08ps/enPW6loWAgO6COH7Hq4Xzd/cn/VNvrGWkE=",
+   "module": "sha256-YlDVOPZMZJgoWWnJkFqq/vsGy6sKnAZG+9rmKjwc0vM=",
+   "pom": "sha256-6U+Aid9H0gwysC32y29Gxmhfx4lXaRLFpmEb61kHJhI="
+  },
+  "org/springframework/boot#spring-boot-data-commons/4.0.3": {
+   "jar": "sha256-NRSf3Ci/2C5dlZiMKFEptZ1MV7xYuIk7ENsxuuk/2O4=",
+   "module": "sha256-ZjN2xZhS+hGP+NlyGL7WBIBDv8/MtgpKz08RpGPTpqA=",
+   "pom": "sha256-fsEBq6KEGn4zbiQOUYu93WpkB09UwqcjeDcQNTG7TCc="
+  },
+  "org/springframework/boot#spring-boot-data-jpa/4.0.3": {
+   "jar": "sha256-+qIsloB3Z6tp16kO+pBxWTZfsT+UKb+a3XVjNsWj3so=",
+   "module": "sha256-Wn8aOPGm+1glqO4FO1EgCI9yH5OKufcLwNXfg0pCbF8=",
+   "pom": "sha256-D25reTU7DZW9TGjM9Nh8eGRTe/UWsIEfJqM0rNm2YXI="
+  },
+  "org/springframework/boot#spring-boot-dependencies/4.0.1": {
+   "pom": "sha256-c6jXJTbJ3BFrcqqDYpk6/VduvR2ve8je90jVXWtpOxw="
+  },
+  "org/springframework/boot#spring-boot-dependencies/4.0.3": {
+   "pom": "sha256-mkv0ibO2xxq43lEmG7ZLlG/CvKxoDT/3T4eBiy1yAfQ="
+  },
+  "org/springframework/boot#spring-boot-devtools/4.0.3": {
+   "jar": "sha256-4rDBQuIYWqhtoxEbfw8fVoLlZDq2UWSgs9jsIleBsx8=",
+   "module": "sha256-KmXc6po8/RPXNnaGDFuHYhJGx4Zj5tp/bUMneX9Y7ZA=",
+   "pom": "sha256-TFuzY+25q9XgHcLlvqnTju6FJL2DMF/JgDwcp9mDszQ="
+  },
+  "org/springframework/boot#spring-boot-health/4.0.3": {
+   "jar": "sha256-pHl+b8GLocM4bSB9/sds7QWnggY4AHb9D/7s47j8Uiw=",
+   "module": "sha256-DCjOV+raH63kznn07iPF4UI5d5HYbXcu0udvNdblIOY=",
+   "pom": "sha256-QIAud/OzYJ0A3CiZRFJBFsafqpuswXxl+DcM+Ruz5Co="
+  },
+  "org/springframework/boot#spring-boot-hibernate/4.0.3": {
+   "jar": "sha256-NueW5OSKVDUDTnYcda/rHD1XZY/B0NnP8fX+Yx2NRV4=",
+   "module": "sha256-5FlSMWbPFY1wFxgxG2ChDFJmgof+57uW7wKwTs8e5tg=",
+   "pom": "sha256-6dtwk+KyqfPyj0BolYUj5ddYRE4uipDc0fBo2xTKM6U="
+  },
+  "org/springframework/boot#spring-boot-http-converter/4.0.3": {
+   "jar": "sha256-qfOgFgW1QyogpbsKlZxcowl/0YUuSU1axoWACoGEb+0=",
+   "module": "sha256-UWWPbYMwU4wxAN4+3r8mOgc+ne9TGPh6Fmb+oUcUJfs=",
+   "pom": "sha256-V48eiAnUQpNPSlnzlxWo7EVeBpegwWggiy1pEYc9Oak="
+  },
+  "org/springframework/boot#spring-boot-jackson/4.0.3": {
+   "jar": "sha256-bz39DNKcOhQqvokuXQP5S+W/fSo5hmUPMKm1uUFa+Mo=",
+   "module": "sha256-QILJNfJ036no8Vc/t3tMpNSPquAuiqIaJHlPERbuOL4=",
+   "pom": "sha256-jWkFC4MHpRx3pS5OwaZzCTMceDuY7vmTAM0xHWwUlus="
+  },
+  "org/springframework/boot#spring-boot-jdbc/4.0.3": {
+   "jar": "sha256-V2GmAaIeVmmerNmWMo8xjTPuvFjFXJT6+C/6KglPWN8=",
+   "module": "sha256-GZ9E/PNI1rJGqWxjVuHEPpeYYm70HqQdoPJnPVdavf0=",
+   "pom": "sha256-gl3lFB3wCFX2uli5K2KJuDzi8LQmreEkrsAav5gcYcs="
+  },
+  "org/springframework/boot#spring-boot-jetty/4.0.3": {
+   "jar": "sha256-T5KrhQBLwcfl0zE73rGOwrjyfgnpIiBu/TWPt3akPZA=",
+   "module": "sha256-w0rNMsTh7VO+Zs9WQBFbLZ7/9XDYiJtnjcnoGEhGO10=",
+   "pom": "sha256-7L3LT6egrku2Y/nceXlpdZDXFUrgC5tQ4cGodbYt7iM="
+  },
+  "org/springframework/boot#spring-boot-jpa/4.0.3": {
+   "jar": "sha256-8zu81DQpOetyqFnaliBxmH8dKLXOX+CoLCloLM69PfI=",
+   "module": "sha256-uMenOQtKXqWk/vt6hwRgB+O616ICCtmqv4MYMV2Dv44=",
+   "pom": "sha256-zm8vnk+c227gra2yJ24mNSYID+kZ8MNyQGNB1tHM2dI="
+  },
+  "org/springframework/boot#spring-boot-mail/4.0.3": {
+   "jar": "sha256-hLi9S4fLegCT218xc707K1f6GpGFO+6Dq0veKyABXtQ=",
+   "module": "sha256-g/0qefJq+q59ZzRtkDSd8Q1umdQJLSYq+tXc3ABO2Ok=",
+   "pom": "sha256-pztQnkG0mPpo8UxfnoJk775+mm0HmrdOehy/VeNAWK0="
+  },
+  "org/springframework/boot#spring-boot-micrometer-metrics/4.0.3": {
+   "jar": "sha256-3iYBPG4jJ+d5N7HLcd4H8gQEjY0W4xhPJBtRMznHotY=",
+   "module": "sha256-Dn+m3DpwhIgfzQ9i5wvV4PIzzG69quU8hQpZ+vMjgIQ=",
+   "pom": "sha256-VRJ5yQP8ETjLel3XcpweqNVhvkxow7lz8edsFMwJgTo="
+  },
+  "org/springframework/boot#spring-boot-micrometer-observation/4.0.3": {
+   "jar": "sha256-WHRUfysj0u4y78DETKPSkcED1Mcv6HQddGt+0ZnivYY=",
+   "module": "sha256-ZcrQOSAOfV7kIMQwpQM8z4RHsyNo6kEg5LlQC30Q1dY=",
+   "pom": "sha256-5XjuvIvbW7PoayRlzYmLIs4XeW0pXFdEOWZA/dly1GE="
+  },
+  "org/springframework/boot#spring-boot-persistence/4.0.3": {
+   "jar": "sha256-K4hUPkR16hjsOQNDn9FQ+/4oGSkDhS0HjGUyM+WMKlc=",
+   "module": "sha256-3nXNq/E2+cEtJ5QXc2AMIaILKHtTL/xEPcdaQ/SIk/Y=",
+   "pom": "sha256-GsqY/yz1gLt4lVoriU/kDiZiUPtKEx8kHmvFa8iZrhM="
+  },
+  "org/springframework/boot#spring-boot-resttestclient/4.0.3": {
+   "jar": "sha256-w8aVr4tMEgSFhNa6xB0ArWyOCNVKa4L9CL9B252Ll2M=",
+   "module": "sha256-iTwY8GdL8kN0zBzAkhTy7m3J2A1v6C7YQmIsn1oCIKs=",
+   "pom": "sha256-q9Oknk/qA2+FKd8xOnwGJhfzJja2nkzDYnIt13n61vI="
+  },
+  "org/springframework/boot#spring-boot-security-oauth2-client/4.0.3": {
+   "jar": "sha256-F10vRHtjQNiTcZV4bD7w21Fxh/Ep7XMVCcBVoSqphuQ=",
+   "module": "sha256-Mn64VUSLF2P9TuYq+u4WgfOj66YEYFYSR4ztq4Xpnfk=",
+   "pom": "sha256-duvqp/l49zNyN1FK/a38wFR2yUGKguMdn6xKHFzlARA="
+  },
+  "org/springframework/boot#spring-boot-security/4.0.3": {
+   "jar": "sha256-6wbg+TZdktU2L0pDJ6+phgKUWP/yA8d24dRf2sKmbp8=",
+   "module": "sha256-bnMowDoqKPNOGtfKXA83po06mmUormES4/y9fG5sUDU=",
+   "pom": "sha256-bQ7CJs5nIBmjD8cTVMZ4ekV3Nze2eFt6r+qzxRJ3JKU="
+  },
+  "org/springframework/boot#spring-boot-servlet/4.0.3": {
+   "jar": "sha256-xPt4FnLPCkcvPVpbVQxBsGrBvkNxYHYHSKoHY+OHr2k=",
+   "module": "sha256-Ak7XMUKMNmsUHhilrEJtqVjvR1i/b6Nc9NMwwiDIMH4=",
+   "pom": "sha256-r6C2f4BkeJulG0NU+GT+EtPaKN78htL9s52KHRg4XdY="
+  },
+  "org/springframework/boot#spring-boot-sql/4.0.3": {
+   "jar": "sha256-eKRmVvNLPm1Es2lqsmhPiVY77+LwLBpNRf4lxXQEic4=",
+   "module": "sha256-gvGV3gpmo0AvkeRvu2qw+OXp9n3RNBgJfXGWcscKx2Q=",
+   "pom": "sha256-gU2h+wEJhufPLHcA9RObreWx/3WXU8bZ9gYBEihBYrc="
+  },
+  "org/springframework/boot#spring-boot-starter-actuator/4.0.3": {
+   "jar": "sha256-pPcn5X9iw8wJPBx4uCYcEJAna1JGdzKgEzwtySecAqA=",
+   "module": "sha256-alEIOltRE+cr2SDGuhMFshSX6xO+t2FWn8OMk0Elceg=",
+   "pom": "sha256-xeHgmY+Bv95COQWoJZ4N0eOPDFEA7xnghPE7LopaVbM="
+  },
+  "org/springframework/boot#spring-boot-starter-aspectj/4.0.3": {
+   "jar": "sha256-I3Hf/yuraDFn2dYqtkqCSQesBxs6H1Hdl5l94wpHmFE=",
+   "module": "sha256-XTusjmY0pvRLbJ+UbRKJM8nlJfyYhBSf5hsk2Alw1cE=",
+   "pom": "sha256-OiE0RdnXeQlYz7tPR1bDKl6I+WtBH19Z4xvzoQ8vwfs="
+  },
+  "org/springframework/boot#spring-boot-starter-cache/4.0.3": {
+   "jar": "sha256-e1ZBFNwWWv6xmassmYDHxHHOZrUlT8mmlG0kXxATuKE=",
+   "module": "sha256-1nHvUkEUWgg1GPfC9PebMfLApmWDF1FXiZeb0M4/bXc=",
+   "pom": "sha256-EKITIf2N2TEbF2mKLLIcu3iaI5LyGUxkpcP9ynEUKyQ="
+  },
+  "org/springframework/boot#spring-boot-starter-data-jpa/4.0.3": {
+   "jar": "sha256-VD8Q1nuKMMlo06j3yq+druTDEaQWLqz0oI0wOtN2vvg=",
+   "module": "sha256-f83BUBv8IN79p6VbgnziSHJuqG7nKrHInQan1DzHTRs=",
+   "pom": "sha256-un6cKDnh7ZKCqGI+5u4GZBoif2G2wn5ssDdNf5pjqZs="
+  },
+  "org/springframework/boot#spring-boot-starter-jackson-test/4.0.3": {
+   "jar": "sha256-abNmqOgTWFhyOxxkrB7otA6ovs4dszjObdzNpD7w+04=",
+   "module": "sha256-ZXL/Ut6rdihCRnAyIC9MerCmBVmJhgL/Mj1bUBW1U6E=",
+   "pom": "sha256-JOiH0JOCz49PUXmQH7rv6775wU14WG6oSO+NSx2as7s="
+  },
+  "org/springframework/boot#spring-boot-starter-jackson/4.0.3": {
+   "jar": "sha256-hgzFh1TCy+aKLfFF1mT0UzSiGVprV0jPSR33gmlut3w=",
+   "module": "sha256-1Y/J1D8+NxQ/jc3fdH179XRpWC6SjMBrih3cr6hunkA=",
+   "pom": "sha256-CyR6c8q9+5gXLbbzzjqZ0W0Wr1DbGoSv05YWHNIc0oc="
+  },
+  "org/springframework/boot#spring-boot-starter-jdbc/4.0.3": {
+   "jar": "sha256-hxtEJ1+6clQ5en2AH5zk17umFQ619ZJm3d9Soxtl4xg=",
+   "module": "sha256-cpiFx8hg89firHiqMCUj4KsvXB22MNA8mh25Trh4nQI=",
+   "pom": "sha256-83vpqrQfNygMl5ukCbVp9KTy524et1xirsGl7UBEnY8="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty-runtime/4.0.3": {
+   "jar": "sha256-CFAY/DOpiXmvijnMUG74ruNcjjQ4BCdUDwEG8xOeBlg=",
+   "module": "sha256-osgWN2dif8Sb4KLkIXZQTPSFyz98hKKv68GbIvRoMQE=",
+   "pom": "sha256-M3o+52iuenLjyVhVPCeo9iRcss+k0rWDtw2sPZ70JIM="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty/4.0.3": {
+   "jar": "sha256-7BeE/vt81857NqXxSVTxOBfg5cadiDuTqRuULoYilS0=",
+   "module": "sha256-8mW0bRQVExcVF0eXu5Su/SShXBJ3hJXwVMS1KMOLIVg=",
+   "pom": "sha256-7eKp0UlvuqHL5o18vNN9qrvPtW2jRFqNb/Z7ZFSV9Rs="
+  },
+  "org/springframework/boot#spring-boot-starter-logging/4.0.3": {
+   "jar": "sha256-Vj3fRpIalL9PleRO1Up2DBT06GZxPqV5QCska2Ot2gI=",
+   "module": "sha256-7B0Z64ddomDg6uJIoaortaoruIc6drIWHqjIph29kxA=",
+   "pom": "sha256-yyupGdab8cR6ziTTLa8MJVUPHSIMBzfdu31OVFZbZuM="
+  },
+  "org/springframework/boot#spring-boot-starter-mail/4.0.3": {
+   "jar": "sha256-rY27KnR0rMAjFW8Pz63tzu+yRHGnS5ObuPGYuUAVpBY=",
+   "module": "sha256-ZBe0OsnnahJ6E8KMEsIMZARs5raAV6SYHYfZ/Jm9Ffk=",
+   "pom": "sha256-n/MCVevI6OCs6nc65RikD0tqPJycWxZaOpUkhQXJ5U4="
+  },
+  "org/springframework/boot#spring-boot-starter-micrometer-metrics/4.0.3": {
+   "jar": "sha256-G6eb340WXT5X5SgPc/ktWpsG4lSYjvGR4lgiyC7mATw=",
+   "module": "sha256-i70ZsjHQIcOvZX8a9aDv4DGm3BLQ6n++nPay3zg1nxU=",
+   "pom": "sha256-hWtc/ATIHDGCMCAR72z64ZycA9BHuoAE7qphZShhgIM="
+  },
+  "org/springframework/boot#spring-boot-starter-parent/4.0.1": {
+   "pom": "sha256-8LLF9/tCkwjIDzrcv+v3NU8q83avAJvqa/Vqf37K3i4="
+  },
+  "org/springframework/boot#spring-boot-starter-security-oauth2-client/4.0.3": {
+   "jar": "sha256-7a5+JjNc54gNkO4TkBGIhmXI+rmJRLDkSkgVdl3FtDk=",
+   "module": "sha256-pqTX+qYPviIGyypn6IHjmHVVYwGhRKOoZZKj5HJo27U=",
+   "pom": "sha256-S+tbie4AXrHBDbrsOm3oN4TIPn0mPOwljtrrinuMhC4="
+  },
+  "org/springframework/boot#spring-boot-starter-security/4.0.3": {
+   "jar": "sha256-Kwck/N+g1mBVH9TU8ojMmpY5BXTSx4bAMVdQdqTZM1A=",
+   "module": "sha256-hYMGEVLop4SsWA7AeYK7QWDUYFO/C1MT7XJIp62Nf30=",
+   "pom": "sha256-dzOZ4fUOb5BFbYz2dIjRnyGCQINf3kPR9WK7ACDekuI="
+  },
+  "org/springframework/boot#spring-boot-starter-test/4.0.3": {
+   "jar": "sha256-GACDO6Fx/TX7mrAkTuVx9/MYnnB/oIZM6cdTr2dD/N4=",
+   "module": "sha256-WOQwsaLtpSTTiJUPxr/iwJ/dLk1lIuK2/6xU3Uml/g0=",
+   "pom": "sha256-VdF9f+fWlWVBFuhAZEsjizsuFEKGq4IWQ/RIUBRImUw="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat-runtime/4.0.3": {
+   "module": "sha256-a8HqU48pqBriuly9xLcJncZT1NXkA07KUA8Enx2l1oQ=",
+   "pom": "sha256-UHSZMQ5JWcYzksvk9BXOCVz067opgF8CoI7hMbDhwLs="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat/4.0.3": {
+   "module": "sha256-eQZk//stDTmOsIvlbG80a7NSCHzs61XgAxAEviis0Zw=",
+   "pom": "sha256-BtVgRd3t+nMJ5Uz/EBE7fX6SEZNGmD9eDaOd7lutXxg="
+  },
+  "org/springframework/boot#spring-boot-starter-webmvc-test/4.0.3": {
+   "jar": "sha256-DMha2zm78Cw+L1bK8KQne3o4IiFdrMxe4SDrNK3fTRg=",
+   "module": "sha256-rwVJyXuPQ4299qK5zZKg/Gg5Jm/xUwfinfPnK44Ew5k=",
+   "pom": "sha256-VytslKE21Fk2WX7FZtIyPd0yjYat2ofAtEuRvzl7UIY="
+  },
+  "org/springframework/boot#spring-boot-starter-webmvc/4.0.3": {
+   "jar": "sha256-1CCyTptc5LFYGO75+AK81EkpK1XDgb7JQqyQvZSuacc=",
+   "module": "sha256-rP8SJqZqmN/enwOXDRadizROT/Bns3nJ90iYi0eFGvg=",
+   "pom": "sha256-jJPcD61HkdYIn/FYL2e8GW1LFLpqOk8Q6XluWDhV064="
+  },
+  "org/springframework/boot#spring-boot-starter/4.0.3": {
+   "jar": "sha256-uKs2oVGDoXQo/uPk9ipk2plBMZjkMk5KxwjMdmnPvFI=",
+   "module": "sha256-X7CkaU9vSSiFwODHl6IzqMICFtD6orATvDvD6excCfg=",
+   "pom": "sha256-YUplYV858phMsxncaRRIHt68cjOS3TO9J37BF8wO3+4="
+  },
+  "org/springframework/boot#spring-boot-test-autoconfigure/4.0.3": {
+   "jar": "sha256-W/X1w51mzZ4JuOCOdow6GXtsCEJlJUQvUJE8St6lcxc=",
+   "module": "sha256-Xxe8QiGUgD3jclfyySU4ZrXGO5iLKdiX+uHBC4Etul4=",
+   "pom": "sha256-ZR4pT8J18uZRGaPiGaRTi7EBlP96aEAXuhgtlz8Pmug="
+  },
+  "org/springframework/boot#spring-boot-test/4.0.3": {
+   "jar": "sha256-pRBe8QCq4vNHKIwX6HlHHT4fP8Q3JviIje1r2WD672Y=",
+   "module": "sha256-8waJK7gU3vj5ayZUL3wkAMradeLs2svqzH7ESSeOW0g=",
+   "pom": "sha256-rKZ5zW6KkTFugCMJOMt4Wy3m2FwK1fz35tKzHqk5Ano="
+  },
+  "org/springframework/boot#spring-boot-tomcat/4.0.3": {
+   "module": "sha256-vtXrIDLvLsXCpYzlbL91CTnWN7J2i2rCba169ZmpIOU=",
+   "pom": "sha256-dtN5WB7OXUTTB6sZaLGmMojnSQDAVU95nY2xvPMaFZA="
+  },
+  "org/springframework/boot#spring-boot-transaction/4.0.3": {
+   "jar": "sha256-FDN/jo8DdgpzoRhbwHj9Y0MUidUI3EzMBzEyQ6VE3o4=",
+   "module": "sha256-0lkIgvOW9JxltLAEQ3EykeUnSEz9wmxEr+4Znh95o2E=",
+   "pom": "sha256-8PrhqqG/Hqe2AJSOb884agd6AB5RuHhjk7OhIk4E+0U="
+  },
+  "org/springframework/boot#spring-boot-validation/4.0.3": {
+   "jar": "sha256-6jAbtDgyjE0Uqf9LFkA+efkH7R6OqBDsZFtHyXKYgDg=",
+   "module": "sha256-9KrpVK5zm/gnX+pGEpKRMKDsA9CnkmQUTj+EC3Wauh0=",
+   "pom": "sha256-S4LqO5ypg0UsmMuxDNJVxQ58866Ho96FojGpBB6hC+Y="
+  },
+  "org/springframework/boot#spring-boot-web-server/4.0.3": {
+   "jar": "sha256-7AhsZhEtJVoCiYjBJfWn7zFUe39ZSxEakguG9MYrRc8=",
+   "module": "sha256-x6M7/fH8GcSLasxzEGHsNNrIKlseAb7DTFgTP31tWMI=",
+   "pom": "sha256-/jWw3hloFmSImGNjhWbsibSF3zxlJvCo1gTo5rrVRbI="
+  },
+  "org/springframework/boot#spring-boot-webmvc-test/4.0.3": {
+   "jar": "sha256-Q7fkUjEAkPfF2piPY2okmj4yNUY7nLbXRUDkdKVKawk=",
+   "module": "sha256-dpaZ3NBIrfP2oV9dJPJ7QXOFYfLp1+LhzEPeIIUDC+0=",
+   "pom": "sha256-Clvgiz4h796E3GO0mlaT1wgjg7vB4heJdimuC/BfJj8="
+  },
+  "org/springframework/boot#spring-boot-webmvc/4.0.3": {
+   "jar": "sha256-HZyXvMNAZ1Csw8CkzNWs6eIuC9PzPmfHMlAUEWhlEw0=",
+   "module": "sha256-F3yiHg7pjivKsfEE/jn4oJyV6HF4panlOrNW6gMtC20=",
+   "pom": "sha256-cz+PE4+dQiUXXc6PXB/HdgJgNVNZhY9HR6uY9y4Pge4="
+  },
+  "org/springframework/boot#spring-boot/4.0.3": {
+   "jar": "sha256-ocr6YatmD0IoblxpDaX7UbILPNi8CKXxz3ywfbHT4qE=",
+   "module": "sha256-pmgozRTyOwKKUiIYnY2qeDoqb+C3pZu34tAYIaOwLNo=",
+   "pom": "sha256-ilAQFBN2vr2Ac4Lu3J2LYtyVvhv+om/RN8r36vz/kGg="
+  },
+  "org/springframework/cloud#spring-cloud-dependencies-parent/5.0.0-M1": {
+   "pom": "sha256-Lf2aaDW5iJ7XybLcWdIAEQCD0j6E0IzaMVJ2Jyt75Qc="
+  },
+  "org/springframework/cloud#spring-cloud-function-dependencies/5.0.0-M1": {
+   "pom": "sha256-gt5B2VMyoF5jrzBFMiNZFYmxYgQQLWiEJ51W0SLNrm8="
+  },
+  "org/springframework/data#spring-data-bom/2025.1.1": {
+   "pom": "sha256-7qO0YpfAx6ZbWZneKHRqOiC1m8sGyLkgXtpW8u2RiV8="
+  },
+  "org/springframework/data#spring-data-bom/2025.1.3": {
+   "pom": "sha256-c825hUazE7U9FV5hg0agIF985asgFCqtPhr8sGEs8Yw="
+  },
+  "org/springframework/data#spring-data-commons/4.0.3": {
+   "jar": "sha256-DP0GHwjl/63i5ZXTr7sFokIrWJMhFeNDKM6zxtiZq74=",
+   "pom": "sha256-v9OWGuAxeneLdTspyOujwi7tNdXCseXwW4wYYqivj34="
+  },
+  "org/springframework/data#spring-data-jpa-parent/4.0.3": {
+   "pom": "sha256-TX4LVMuZ0lwtsoV/CFrpw1EGtlevZmQx4nKEaSgeaVg="
+  },
+  "org/springframework/data#spring-data-jpa/4.0.3": {
+   "jar": "sha256-cVs50y34R3gGkhgfOTBjHiODBq6dVqq2vAdDjR5b7Q0=",
+   "pom": "sha256-WjkLZ7alpH1bGd8D7LNBShPoJHUIdcKFnXwEfRorDT4="
+  },
+  "org/springframework/data/build#spring-data-build/4.0.3": {
+   "pom": "sha256-fQUgm7LwPToPCv+0cezPzbEhOqEbm2KJz+lWanZ7QNA="
+  },
+  "org/springframework/data/build#spring-data-parent/4.0.3": {
+   "pom": "sha256-RPOska3EW+E8vaEtK9KCXCg2RlC75in+hLZAUyUXvS4="
+  },
+  "org/springframework/integration#spring-integration-bom/7.0.1": {
+   "module": "sha256-4df5d9HJuov27Q5IGN9pEsyOHRskhKBaCD4xCOyMCDY=",
+   "pom": "sha256-KxOZTDgcVWdtXUYB5Ws1A+89TXh0X/VvEBYZcss+PgY="
+  },
+  "org/springframework/integration#spring-integration-bom/7.0.3": {
+   "module": "sha256-7zlUWmTG7Ub7esgqVi6PD9xvfeiOJtm9GqThHn561O4=",
+   "pom": "sha256-/UfXQoVQ008KzMrrqF6HKaSKeUv7Ao3KIX5Lk9nh0mU="
+  },
+  "org/springframework/pulsar#spring-pulsar-bom/2.0.1": {
+   "module": "sha256-f2rTZvFd7NwcPiPPPXe5x93Mprt4413D0Kb5xA8KasA=",
+   "pom": "sha256-OdgXoLIlwGR+UT5+sLKuuOzfLNtGl+H7gzETEm6r6cw="
+  },
+  "org/springframework/pulsar#spring-pulsar-bom/2.0.3": {
+   "module": "sha256-EzDhFh95g1PJjRY+byys6c7PRLdQ6TRpUX0GA06pw2E=",
+   "pom": "sha256-UUQbub2Yk80WSd3bnnVu3nQSBZ0OPRq5kam1HDhLHJo="
+  },
+  "org/springframework/restdocs#spring-restdocs-bom/4.0.0": {
+   "pom": "sha256-EH2AOkSUKX9B+umiOryUgO5s/7suNvMwNgow1tZweiA="
+  },
+  "org/springframework/security#spring-security-bom/7.0.2": {
+   "module": "sha256-+3kx5Muv0dR3FtBkvMkDAAigz2iCQDBJ5YB1D+ULC/I=",
+   "pom": "sha256-sxqFOFfStOReOcCIl7vgvHz3PyuaZfqBY+e9UACQFZ0="
+  },
+  "org/springframework/security#spring-security-bom/7.0.3": {
+   "module": "sha256-UWMk5g3/jgKCtSK2PMZjhBeQnfPxLiQ0MzpvurLb/5Q=",
+   "pom": "sha256-5bPqpY538MstaTqSsLJURXYCqZ3t1xKZRp+iBSwIZUQ="
+  },
+  "org/springframework/security#spring-security-config/7.0.3": {
+   "jar": "sha256-ggEBSOhFqqNGsUI7sDfTRETekLUWYKNTh+wnGkVpIpU=",
+   "module": "sha256-8Nrde6kLjAtFSzxVxGFNnnaUWD6rPWXH3CPirzJeuCA=",
+   "pom": "sha256-zAbEvaa7+z8jMWYQ/nLc9YCnawnbRcSUXgl1Lzi8yPw="
+  },
+  "org/springframework/security#spring-security-core/7.0.2": {
+   "jar": "sha256-dxrfbeDnYcml8+1OUGgirROood5pl5nfX+mjSCR0i8M=",
+   "module": "sha256-Mv1THPsoY7EXMAOSZMo5RES1gql8TI61hVm2ajCfscE=",
+   "pom": "sha256-rVljkE5Fz1yxxnRTQPg244R1JiQJCXBPP41EebWzIDo="
+  },
+  "org/springframework/security#spring-security-core/7.0.3": {
+   "jar": "sha256-S9WI7svnKM9NH1kgJI/54ZOtiKAMbjFUI6tz5StDo6k=",
+   "module": "sha256-ncHWiCEUWFYsw59flfn5tH/432jVYKL57yCAx0zuwsE=",
+   "pom": "sha256-pL2mOBcBB1Je+DXzGM7VtsAIVUpW/jTK5S9Nq9qOgfY="
+  },
+  "org/springframework/security#spring-security-crypto/7.0.3": {
+   "jar": "sha256-Ep5dM8dSedQPFwEB9yzg6ZF0vFAHlhXr/M0I8m+RsAw=",
+   "module": "sha256-KTil3/JjKFA0m5+SmIcyjyMNH36vFrRml/dL1uRgiDQ=",
+   "pom": "sha256-rQLrLih41N/i3jseWE+FAcbTn7KwI9PIDLnPxAZY0bg="
+  },
+  "org/springframework/security#spring-security-oauth2-client/7.0.3": {
+   "jar": "sha256-Kk8jWxp3doSpLBH9ksisqJa06NO7eQmk2bF9byoz4p8=",
+   "module": "sha256-c9EJFAMXCoPKDe1dXa+q5Ge6grzftLYJ/pWHEiPelfs=",
+   "pom": "sha256-6Af4Poi+CuR7XLX79HytK61oX5rWPqAWaMkOg2y/gag="
+  },
+  "org/springframework/security#spring-security-oauth2-core/7.0.3": {
+   "jar": "sha256-n4jW+k/atjF3VgtAozv1zNLSuOXUcZV1nAqtyp9zgGo=",
+   "module": "sha256-MWNpcZlypFGj2/Ef2G98EHvZD3zMEAHK98X+qrXyOQQ=",
+   "pom": "sha256-Ldg/htr1q+wjjlrCzRMTCSA2sReO4xIk8LC4OEaB2I4="
+  },
+  "org/springframework/security#spring-security-oauth2-jose/7.0.3": {
+   "jar": "sha256-/o8egRgdD0MUOT5+xRCqiX+8LiMFoQbbj4VM0OSDB4I=",
+   "module": "sha256-gnCtG0fXzARb+jXhQ+hmxu72ZUkgfwlnCKYTcvs+dlY=",
+   "pom": "sha256-m8ARjSGTN7FicdAFuPoB0d/FZaKJ+/WFlOT1yoi1bNU="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/7.0.2": {
+   "jar": "sha256-h0d08yEI3N5hNCFc+cH8ZZ+rtdnIKXCLfy1En5c5QH4=",
+   "module": "sha256-nrgIIIZcKXPYLkbRV709tk4HMagYwvfQOuVUEBZ42vQ=",
+   "pom": "sha256-GG8vC+2IBzumsjZT7ahZbmHQTNZNYiSjtQv/q8IRR+M="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/7.0.3": {
+   "jar": "sha256-7F0XbT5UeY3J1rL/3oE9ZEyM3xqNu9vf0qrjG5GGrMA=",
+   "module": "sha256-hls3+ws+6DYy6RUYXffaEmt80jNNUqDCvjRRfkSM+D0=",
+   "pom": "sha256-kHb7xA7EOyBMcw9EmpvUvEIBklxN5EPnrOZlIv7KZhg="
   },
-  "org/springframework/session#spring-session-core/3.5.4": {
-   "jar": "sha256-Zxl6fy/aMMLwQSUb5UsOfMvsDb+hKU3a3kJixiM8/4I=",
-   "module": "sha256-JR8n8+xhtmJ1tmE/H3P+H/fQY9yH0X0XYMUWHBIoAt4=",
-   "pom": "sha256-jZyxwi8tDn5tsF4gnIOMsl4iF3HAvK2xhdFWFOXbOtw="
+  "org/springframework/security#spring-security-web/7.0.3": {
+   "jar": "sha256-dvrdV30KPPKvaYZQO1NJxlHAF5NlkTI+92FnOwJ0API=",
+   "module": "sha256-DtPr1z12dbPnr13xLv1a9YIitew6gXXWT7tI32dQV14=",
+   "pom": "sha256-h8aiN7P5xDBjEeoBj09Fg/wn6j8CKp8TSb3yK4u/eEA="
   },
-  "org/springframework/ws#spring-ws-bom/4.1.2": {
-   "pom": "sha256-V4M1nGJMCVxUfLnMobMUaizyPQe5+JPdHBrT3Bnq0/A="
+  "org/springframework/session#spring-session-bom/4.0.1": {
+   "module": "sha256-utSQFot5ReeykgULS1i4On3YA7kXoyesYm/D1AO/KIs=",
+   "pom": "sha256-XMETdN2RaiOCAZcxHp4N6Kwfgr2etHAjygGoiauMapw="
+  },
+  "org/springframework/session#spring-session-bom/4.0.2": {
+   "module": "sha256-6i2jVcbAc5nu3pKeMhMbWpvD5mbc/o7FgG2z1zXGjBE=",
+   "pom": "sha256-8R6IT35xhqOEcte7Psot7AxTbeGMNQhmoagsUftrdcQ="
+  },
+  "org/springframework/session#spring-session-core/4.0.2": {
+   "jar": "sha256-TCUhtxtwUbRTE0FplOXAzs9Uoywcf9BqeYdcF2LO40M=",
+   "module": "sha256-c9tqrz+vBMSGmmD1u0iZ2VIKXPxbadcXF3WF10ypxzk=",
+   "pom": "sha256-9MtAbZJovF1frUfLX6Xde37kujJvCdpnGJbMvY/vi+M="
+  },
+  "org/springframework/ws#spring-ws-bom/5.0.0": {
+   "pom": "sha256-/Gby+TGt8SDYLyk/juvz9AGPmsrxyq/gBooZpn6P10w="
   },
   "org/telegram#Bots/6.9.7.1": {
    "pom": "sha256-VG8cqk9LdPmjs8ni/5ix9X2uf3vWPln7laf2eVJF/eU="
@@ -2751,15 +3038,12 @@
    "jar": "sha256-v8yh9rLEoNTg/YUoj3y9qUg68kFeZtHbacJmHDX/UR8=",
    "pom": "sha256-fftfinQkB6hvrZXwM6zdAp4DIRgHAyB3bScXmTlXMAY="
   },
-  "org/testcontainers#testcontainers-bom/1.20.6": {
-   "pom": "sha256-OKLdmRxz50sJmGQoOqiJ2MNk1pUcrgB4l6vLe+t0APE="
-  },
-  "org/testcontainers#testcontainers-bom/1.21.3": {
-   "pom": "sha256-LOcXIm0dZ7Wx35cH7ZgCKjZqyJLZ5JbF8Bc/GreKCWU="
-  },
   "org/testcontainers#testcontainers-bom/1.21.4": {
    "pom": "sha256-EXPBeX/MM6edvj/raXQLPFOAPNLkYB6oCZdL2eHZ1D4="
   },
+  "org/testcontainers#testcontainers-bom/2.0.3": {
+   "pom": "sha256-/IQ6LTIby99a5ugFEYESr/69A8fl+IJTKp0XIx87Xyc="
+  },
   "org/verapdf#core/1.28.2": {
    "jar": "sha256-hHsNWsnv+nbTENuS37jhGmfJT3AnH1SXH8vHWjWKvwE=",
    "pom": "sha256-E2UJcFzRbZjVjKoPotfmIWArLKh1vNGXwk+OfuVWNg4="
@@ -2801,9 +3085,9 @@
    "jar": "sha256-/xtYb1PugJV6xdqxhdjIrC+1+pUYIRVigET1SeusNzM=",
    "pom": "sha256-M3QQLRwcCc/5czC06ByDneKEkGxcNaFHdAwNUGUcU9M="
   },
-  "org/webjars#webjars-locator-lite/1.1.2": {
-   "jar": "sha256-R1WEdYONZLJKZHgWSlS4BNsYp+e7GZqfYyuivw0w2uM=",
-   "pom": "sha256-ykh0hXXO4i79ed/O2B2+A5IS43p/tbJ6pb/dFyxTlT0="
+  "org/webjars#webjars-locator-lite/1.1.3": {
+   "jar": "sha256-e2fE5pQ3qcMrnJAb+qBWx+Lx22JAF1fwI4fB8BS9AMQ=",
+   "pom": "sha256-ldlWQYflYPWpuIPl41LigFnMYJdznoLH+Hg1u+QEX5A="
   },
   "org/xmlunit#xmlunit-core/2.10.4": {
    "jar": "sha256-II4M7oKu3ZGDk35LmuRLg4hBefckpwa+9XlUd6z8ypE=",
@@ -2812,14 +3096,33 @@
   "org/xmlunit#xmlunit-parent/2.10.4": {
    "pom": "sha256-g9gzkrJTxbwHpRKgjYt5RiPn1MW7u6DE25H0zjeAkeI="
   },
-  "org/yaml#snakeyaml/2.4": {
-   "jar": "sha256-73ea9dKand6MxwzgNB9cb3c14j7f+Whc6qnTU1m3u38=",
-   "pom": "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY="
+  "org/yaml#snakeyaml/2.5": {
+   "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
+   "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
   },
   "technology/tabula#tabula/1.0.5": {
    "jar": "sha256-0xB/NyGu3/bPO8Ob+XnVZLvQV75gVrNUsMcHSKN9O0I=",
    "pom": "sha256-mGSPnQ0/apzUwEEAVK/5AHcjGAy2Mk0Xe9ULwUKF1iE="
   },
+  "tools/jackson#jackson-base/3.0.4": {
+   "pom": "sha256-bLWTmjOUsy9wEeFSFY9uAql5xmE46if/j01qLcnQYAU="
+  },
+  "tools/jackson#jackson-bom/3.0.3": {
+   "pom": "sha256-hOPOTqXFbXvqiGH+HEOayaGd1UqaPem4oIhL8LvHUPI="
+  },
+  "tools/jackson#jackson-bom/3.0.4": {
+   "pom": "sha256-Jr5k2Yj1MyYLcR7jp9t1nJ5EAq6K48UMIx+QnvIkP6M="
+  },
+  "tools/jackson/core#jackson-core/3.0.4": {
+   "jar": "sha256-4HQo3zxgj5CjnwMNFHVc6lFLlE6BSLL5XJUh4ILGlZs=",
+   "module": "sha256-guPo6QKYSMao5XtBrV5evKq613X2T0egol/guJZY9gI=",
+   "pom": "sha256-921CDkXcjyHDNx+wkMBSHR382c49Nt1rMC38xFZmAtk="
+  },
+  "tools/jackson/core#jackson-databind/3.0.4": {
+   "jar": "sha256-vSFZk5tBNlFBW7nE4I8UqsdXSACK+buVhVkYo72SR00=",
+   "module": "sha256-BS3OOXvRtl+SOxP81wjZ/u7R2oLM6BbznhAv7EXJHk4=",
+   "pom": "sha256-R/2nj2mX5wSLCl5HOKHKQ3lEPqV7P94wmpHACyLwTYM="
+  },
   "xml-apis#xml-apis-ext/1.3.04": {
    "jar": "sha256-0LSIfcNNV95JB0pYr/rUOaAT0Lr/oagDT47ypeoZFkY=",
    "pom": "sha256-G1k5qTEKWcDfDANyZyHV/JUh6H1sIDv6ciC66Cow2eg="
@@ -2828,5 +3131,10 @@
    "jar": "sha256-qECWgXZkVoS7Aa7TduBnqzlhSIX57uRKvjWl8g6+f60=",
    "pom": "sha256-Cagv8VCshr+jEUXgpq/YmgLkUEeF9doRLk+uFCUCDpI="
   }
+ },
+ "https://repository.jboss.org": {
+  "org/jboss#jboss-parent/51": {
+   "pom": "sha256-Lh91oQ4VgfMvj/1mKRQU5ZkMfJZruwedu1IVGEmpzM4="
+  }
  }
 }
diff --git a/pkgs/by-name/st/stirling-pdf/fix-desktop-file.patch b/pkgs/by-name/st/stirling-pdf/fix-desktop-file.patch
new file mode 100644
index 000000000000..f4e8c42e378f
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/fix-desktop-file.patch
@@ -0,0 +1,22 @@
+diff --git a/frontend/src-tauri/stirling-pdf.desktop b/frontend/src-tauri/stirling-pdf.desktop
+index 45db59c..8068696 100644
+--- a/frontend/src-tauri/stirling-pdf.desktop
++++ b/frontend/src-tauri/stirling-pdf.desktop
+@@ -3,13 +3,13 @@ Version=1.0
+ Type=Application
+ Name=Stirling-PDF
+ Comment=Locally hosted web application that allows you to perform various operations on PDF files
+-Exec=/usr/bin/stirling-pdf
++Exec=stirling-pdf
+ Icon={{icon}}
+ Terminal=false
+-MimeType=application/pdf;
++MimeType=application/pdf;x-scheme-handler/stirlingpdf;
+ Categories=Office;Graphics;Utility;
+ Actions=open-file;
+ 
+ [Desktop Action open-file]
+ Name=Open PDF File
+-Exec=/usr/bin/stirling-pdf %F
+\ No newline at end of file
++Exec=stirling-pdf %F
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 77a72be20c6c..210585409bf5 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -15,7 +15,7 @@
   wrapGAppsHook3,
 
   glib-networking,
-  jre,
+  jdk25,
   libsoup_3,
   openssl,
   webkitgtk_4_1,
@@ -31,21 +31,27 @@ assert isDesktopVariant -> !buildWithFrontend;
 
 let
   gradle = gradle_8;
+  jre = jdk25;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stirling-pdf" + lib.optionalString isDesktopVariant "-desktop";
-  version = "2.4.5";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "Stirling-Tools";
     repo = "Stirling-PDF";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fk6tuuoTI5ziZ6GjbrRdlvNdToEPb3f155T1OL47XQs=";
+    hash = "sha256-nsC/U+9kJo0i5Sh2u+OrjzDO6YREKjVAe+1KBKgtybY=";
   };
 
   patches = [
     # remove timestamp from the header of a generated .properties file
     ./remove-props-file-timestamp.patch
+
+    # Note: only affects the desktop variant
+    # fix path to the stirling-pdf binary
+    # and add support for the stirlingpdf:// protocol
+    ./fix-desktop-file.patch
   ];
 
   npmRoot = "frontend";
@@ -54,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src patches;
     postPatch = "cd ${finalAttrs.npmRoot}";
-    hash = "sha256-cVVxbkXD5sz6YmHOwbXj1GYRa2s9PmRFtuNsz2tLRhI=";
+    hash = "sha256-uMWc/yoOWFtP2JTMr69V/nRPu9YfrGxqvBnOw2DZkQQ=";
   };
 
   cargoRoot = "frontend/src-tauri";
@@ -68,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       cargoRoot
       ;
-    hash = "sha256-lO2IdJUAnhpSnF4vTEn4EdnyrxIXyEUvpNl0VWd2fFs=";
+    hash = "sha256-JvrZKgTmPGP6m95GBr/UJo1FLaR86KSmJ9LzLlzQhfE=";
   };
 
   mitmCache = gradle.fetchDeps {
@@ -81,7 +87,13 @@ stdenv.mkDerivation (finalAttrs: {
   # we'll trigger it manually in postBuild
   dontTauriBuild = true;
 
-  env.PUPPETEER_SKIP_DOWNLOAD = "1";
+  env = {
+    PUPPETEER_SKIP_DOWNLOAD = "1";
+    # taken from here https://github.com/Stirling-Tools/Stirling-PDF/blob/main/.github/workflows/tauri-build.yml#L346-L348
+    VITE_SUPABASE_PUBLISHABLE_DEFAULT_KEY = "sb_publishable_UHz2SVRF5mvdrPHWkRteyA_yNlZTkYb";
+    VITE_SAAS_SERVER_URL = "https://app.stirlingpdf.com";
+    VITE_SAAS_BACKEND_API_URL = "https://api.stirlingpdf.com";
+  };
 
   # disable spotless because it tries to fetch files not in deps.json
   # and also because it slows down the build process
@@ -96,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     gradle
-    gradle.jdk # one of the tests also require that the `java` command is available on the command line
+    jre # one of the tests also require that the `java` command is available on the command line
     makeBinaryWrapper
   ]
   ++ lib.optionals (buildWithFrontend || isDesktopVariant) [
