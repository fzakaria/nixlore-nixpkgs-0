From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/development/libraries/kde-frameworks/*: convert all sha256 to hash in fetchurl
Date: Thu, 15 Oct 2026 12:46:23 +0000
Message-ID: <574441.patch.4299b3f29cc3@nixpkgs.nixlore.dev>
In-Reply-To: <574441@nixpkgs.nixlore.dev>
References: <574441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574441/commits/4299b3f29cc335190d6e201652c6369e83163a79
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh           |   4 +-
 .../libraries/kde-frameworks/srcs.nix         | 172 +++++++++---------
 2 files changed, 88 insertions(+), 88 deletions(-)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index b5d49f835038..d96178b61d7b 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -142,7 +142,7 @@ echo "writing temporary file $csv ..."
 find . -type f -name '*.sha256' | while read sha256file; do
     src="${sha256file%.*}" # remove extension
     sha256=$(cat $sha256file | cut -d' ' -f1) # base16
-    sha256=$(nix-hash --type sha256 --to-base32 $sha256)
+    sha256=$(nix-hash --type sha256 --to-sri $sha256)
     # Sanitize file name
     filename=$(basename "$src" | tr '@' '_')
     nameVersion="${filename%.tar.*}"
@@ -174,7 +174,7 @@ gawk -F , "{ print \$1 }" $csv | sort | uniq | while read name; do
     version = "$latestVersion";
     src = fetchurl {
       url = "\${mirror}/$url";
-      sha256 = "$sha256";
+      hash = "$sha256";
       name = "$filename";
     };
   };
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index 320ad4796e9f..af0b53099977 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -7,7 +7,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/attica-5.116.0.tar.xz";
-      sha256 = "1shzs985fimd15w2d9cxpcbq7by33v05hb00rp79k6cqvp20f4b8";
+      hash = "sha256-aBEHxN2YmZnOzQAsWMAew6+DF7udpSZ4Ca1GV1DSH+o=";
       name = "attica-5.116.0.tar.xz";
     };
   };
@@ -15,7 +15,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/baloo-5.116.0.tar.xz";
-      sha256 = "0g33rjvri7xj336zs8mwvrj8ldfpbhjjnmz4a5q2m2hwww0rmxbf";
+      hash = "sha256-bvWaAecciipwUeRXKyVc1zWKZN68Iv3NGLKfmLfMYzw=";
       name = "baloo-5.116.0.tar.xz";
     };
   };
@@ -23,7 +23,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/bluez-qt-5.116.0.tar.xz";
-      sha256 = "09wn0dp3f1a3zw8zfnvwi181zz8izdpwsm3ka7ncpx44d46r1aqv";
+      hash = "sha256-G6uQDWmE9MvsUXNUzW/7Ef0fUIh8W/cR/0MFN24Dlic=";
       name = "bluez-qt-5.116.0.tar.xz";
     };
   };
@@ -31,7 +31,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/breeze-icons-5.116.0.tar.xz";
-      sha256 = "1lpkbfvpyxqbdv6l9ywck6gri9xhikwam5d3005cw1jn2g8glhdx";
+      hash = "sha256-vUH60BNWBs4KAKOVqviMsKeYn5mM+0TNbgt3f7db89I=";
       name = "breeze-icons-5.116.0.tar.xz";
     };
   };
@@ -39,7 +39,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/extra-cmake-modules-5.116.0.tar.xz";
-      sha256 = "026d4c5vmv1cjj8qgbjbzpvyhmjwmlinadsxhhgify7ldqdd3xp8";
+      hash = "sha256-6PbRGm70eBcfhF03ZSOtXFbo9/1LroeRlCzsugsjzQg=";
       name = "extra-cmake-modules-5.116.0.tar.xz";
     };
   };
@@ -47,7 +47,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/frameworkintegration-5.116.0.tar.xz";
-      sha256 = "1hz2bpshk1ccjzins7d0g674dzbf1gz0zzm58yk4a1np6i5yww1g";
+      hash = "sha256-L3DuSzTXBkWmR6X+D/4Lbv1GjnmgHW3jl4yFCfVd4sM=";
       name = "frameworkintegration-5.116.0.tar.xz";
     };
   };
@@ -55,7 +55,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kactivities-5.116.0.tar.xz";
-      sha256 = "0zbjs4sysfaf6zsdnfmkbpxsc2bg5ncnhkzfn1dyhrsqk68lwz3s";
+      hash = "sha256-enxOkZlYZ+hbsO5PaJktbwmm+12zOtv0N0457TXRcn0=";
       name = "kactivities-5.116.0.tar.xz";
     };
   };
@@ -63,7 +63,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kactivities-stats-5.116.0.tar.xz";
-      sha256 = "1sswyynpkmbnr0w3as5yk3hpzafl3wrcxyhfga3gkxjw8q1f2jr4";
+      hash = "sha256-JEvhAkZc9vmGeg76zjIf1Kl/4Zi+aDU4yHbVea33XOs=";
       name = "kactivities-stats-5.116.0.tar.xz";
     };
   };
@@ -71,7 +71,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kapidox-5.116.0.tar.xz";
-      sha256 = "0ypp7g8zbyvjb8mihg9pqis9ljqx693z4j6bwr467j7h654q9qyq";
+      hash = "sha256-2OOESTHwyGNI5stI8kcyHUuadMQ3PRgrWnL79dE793o=";
       name = "kapidox-5.116.0.tar.xz";
     };
   };
@@ -79,7 +79,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/karchive-5.116.0.tar.xz";
-      sha256 = "02m3vvw58qsgmaps184xwy97bg4pgjl4i1gjwzn66h5qf34y6qqn";
+      hash = "sha256-FmPjyXC4QGPs5/KFSKh8l7x1kuedoKCvqk9jVPjeowo=";
       name = "karchive-5.116.0.tar.xz";
     };
   };
@@ -87,7 +87,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kauth-5.116.0.tar.xz";
-      sha256 = "1x0zd6lqv855jkihxpzhxs732qiva31kzjah9hf2j6xaq0dfxqdc";
+      hash = "sha256-rOHuGsCqGykcTFDJP8NQO2Ixju7w3w7jlKWgjalpH/Q=";
       name = "kauth-5.116.0.tar.xz";
     };
   };
@@ -95,7 +95,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kbookmarks-5.116.0.tar.xz";
-      sha256 = "01cg6qsfjr59ncrxwmiid36cpzynjwxgfydgk23j29bk9gjml2jl";
+      hash = "sha256-VApa5UtzJSGHmK959zqX1v/LzGgxVt4zs6lk6TQ2jwU=";
       name = "kbookmarks-5.116.0.tar.xz";
     };
   };
@@ -103,7 +103,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kcalendarcore-5.116.0.tar.xz";
-      sha256 = "0g5576snwfxf8ap447b26q3kiy9siq63aj29xbkiq2vj7acylmrg";
+      hash = "sha256-L1fqmTpyCxzn6klINQyOOvk4BzZiHUKuQq47brU5pTw=";
       name = "kcalendarcore-5.116.0.tar.xz";
     };
   };
@@ -111,7 +111,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kcmutils-5.116.0.tar.xz";
-      sha256 = "06aw308wv3fyl1g60n1i2hxx74f0isdsfwwzidsjk79danyqsa4i";
+      hash = "sha256-kSiNvVUtnSl1i59zp5uOwJHTOxQxWGBeoN6NzREYXBk=";
       name = "kcmutils-5.116.0.tar.xz";
     };
   };
@@ -119,7 +119,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kcodecs-5.116.0.tar.xz";
-      sha256 = "03k8scmswxhx7bng5fh3niq84gqzksb19sf6ah4bdz6aj4pd52d4";
+      hash = "sha256-pInSLpHK/LYIVMbpFJaeHz+CcLQDuvLsOh12rivTaA4=";
       name = "kcodecs-5.116.0.tar.xz";
     };
   };
@@ -127,7 +127,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kcompletion-5.116.0.tar.xz";
-      sha256 = "1sh9gpbi65mbs8bszrxh7a9ifgcr7z5jrhsac3670905a6mdmfjj";
+      hash = "sha256-UrraqlEFJHDMYErDLMs/mT0Xkzqw568X0qsWE9d9Ceo=";
       name = "kcompletion-5.116.0.tar.xz";
     };
   };
@@ -135,7 +135,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kconfig-5.116.0.tar.xz";
-      sha256 = "03j7cw0c05rpxrnblrc5ziq7vy1v193l5gj9bix1dakkj9hf6p9c";
+      hash = "sha256-LF3jYJJzqhZ6XEm+QkcKO/h9cPyFZbps7jcXwABnRw4=";
       name = "kconfig-5.116.0.tar.xz";
     };
   };
@@ -143,7 +143,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kconfigwidgets-5.116.0.tar.xz";
-      sha256 = "1f65ayyyadiajf7xgf7369rly2yzigh6gqlb0nkgg8cp2bq9fmp4";
+      hash = "sha256-5FaX8BKXofemBYviZ+CL3wtPczLjuNePkyo25b1Xxbg=";
       name = "kconfigwidgets-5.116.0.tar.xz";
     };
   };
@@ -151,7 +151,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kcontacts-5.116.0.tar.xz";
-      sha256 = "1jxlar0n0jjwd287ly8d3fcb3f73ay79b70mk4j3dxsjizngs1zi";
+      hash = "sha256-8Qf97I9S9zYkmRWclY5X47ixmBsNeXqQaFxKYEFWtMs=";
       name = "kcontacts-5.116.0.tar.xz";
     };
   };
@@ -159,7 +159,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kcoreaddons-5.116.0.tar.xz";
-      sha256 = "0x1inzglgpz2z2w25bp46hzjv74gp3vyd3i911xczz7wd30b9yyy";
+      hash = "sha256-3vu0wGj8/M96CCmO5ve4j5wtPzTkriK4+OLfR9+3MXQ=";
       name = "kcoreaddons-5.116.0.tar.xz";
     };
   };
@@ -167,7 +167,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kcrash-5.116.0.tar.xz";
-      sha256 = "0rg8g50y44gq3hjl5fc36siyyq3czd2zrf4c70fspk33svwldlw1";
+      hash = "sha256-gdNG+dZjzKsdOIy4/EX7bGDvozaDuUIlHPgR4kF56GU=";
       name = "kcrash-5.116.0.tar.xz";
     };
   };
@@ -175,7 +175,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kdav-5.116.0.tar.xz";
-      sha256 = "1lqvllgni9f5j68149cbx2g2ydzlm06cx1rdzs59sh0phjzfshn6";
+      hash = "sha256-xkLtvoQXQJ2K/i2Hzgyo9DcvnuiLJRKQkcWlaB+lG9M=";
       name = "kdav-5.116.0.tar.xz";
     };
   };
@@ -183,7 +183,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kdbusaddons-5.116.0.tar.xz";
-      sha256 = "0mlfphk8knbvpyns3ixd8da9zjvsms29mv5z2xgif9y20i5kmdq3";
+      hash = "sha256-A7c6SwTCJxdfF7/smoSuesufVEOtx6Gtv3vZiSa8jlY=";
       name = "kdbusaddons-5.116.0.tar.xz";
     };
   };
@@ -191,7 +191,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kdeclarative-5.116.0.tar.xz";
-      sha256 = "0py5x9ia8p7ngk1q3nqwqi1b9zv6jdxc23qam8xyqbfjqcm9qzwy";
+      hash = "sha256-nn+cKsPSLew7qgoPwXqTZv+0QsQc24HDfPZcpGLqxV8=";
       name = "kdeclarative-5.116.0.tar.xz";
     };
   };
@@ -199,7 +199,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kded-5.116.0.tar.xz";
-      sha256 = "0gd0dy748zw12xksk7xmv1xkra2g9s3av4d0i1d7dbb6z1ap5djw";
+      hash = "sha256-XLZyVfhmrXZaiKCRrYZOT6g8e9i1n6lnF4F/RI5voD0=";
       name = "kded-5.116.0.tar.xz";
     };
   };
@@ -207,7 +207,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/kdelibs4support-5.116.0.tar.xz";
-      sha256 = "1r6120fd4i0nvl0d8i2xb7wsr3gp0i6r0qns2ql2c47b8v8mv4gd";
+      hash = "sha256-7ZFd0UbrECYoFtpikE0E942s+VldRNQA3RZE0hwQweQ=";
       name = "kdelibs4support-5.116.0.tar.xz";
     };
   };
@@ -215,7 +215,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/kdesignerplugin-5.116.0.tar.xz";
-      sha256 = "0pkkpa2rxqx4rlvg70v70yddhc9ivhhdpk3pp64h87g5ia24zkz3";
+      hash = "sha256-489PhIrlHQSJuXfM2yDcMTHYmgdng/M2zaTjnoW6c14=";
       name = "kdesignerplugin-5.116.0.tar.xz";
     };
   };
@@ -223,7 +223,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kdesu-5.116.0.tar.xz";
-      sha256 = "1jyqw384h8259zma86bz0pjmqzd0mm2p9nlmpk53zqljzy2cij81";
+      hash = "sha256-AcnIhP+S4j/KvJXadEWtoH1c5QV/GaTqT0UgSNDg2Ms=";
       name = "kdesu-5.116.0.tar.xz";
     };
   };
@@ -231,7 +231,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/kdewebkit-5.116.0.tar.xz";
-      sha256 = "0s7399kbndcz80hyckh02diinh1gbp7nndllwz05vwarq4jvm1cx";
+      hash = "sha256-nYW6JcFZ8V3A55Q2a89dL0AbYxMATuYhQJ81u2ZK42g=";
       name = "kdewebkit-5.116.0.tar.xz";
     };
   };
@@ -239,7 +239,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kdnssd-5.116.0.tar.xz";
-      sha256 = "1z2xyir6xvyyq3j48wmra3zka6hlpjr2rnfc4gbijl0aazv6srrm";
+      hash = "sha256-NWdt9lcKUBnXI8zZLLK8FBo1/1C5ckTkwN7vbnL0Xfw=";
       name = "kdnssd-5.116.0.tar.xz";
     };
   };
@@ -247,7 +247,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kdoctools-5.116.0.tar.xz";
-      sha256 = "1cvb39ggc79fpfa84rshm6vl10h0avn2rf6qxaxb41r9887ad81n";
+      hash = "sha256-NqCmDkIpB7K66ti4LOxWAIJAt6lQZ4KUuy4d9l4aa7M=";
       name = "kdoctools-5.116.0.tar.xz";
     };
   };
@@ -255,7 +255,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kemoticons-5.116.0.tar.xz";
-      sha256 = "0lv8cb7h7v4fbf8vyrsf9kygnhjxznf5sj92nv5is5gy0wdk8qxc";
+      hash = "sha256-rGM0Gwf+FR3LtiJJXZz9XUL7/ExOZ7+RW47sA89iaFM=";
       name = "kemoticons-5.116.0.tar.xz";
     };
   };
@@ -263,7 +263,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kfilemetadata-5.116.0.tar.xz";
-      sha256 = "13yfcy02rmhrhf8lxv7smk1n9rg1ywsh60hwzm94b8hq9a62qp0r";
+      hash = "sha256-GVwsjEoYokVS/RwCAzX34eVkw6z67E6RgxnWLIBnzo8=";
       name = "kfilemetadata-5.116.0.tar.xz";
     };
   };
@@ -271,7 +271,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kglobalaccel-5.116.0.tar.xz";
-      sha256 = "0rlqclaq4szzqa2kz7c9ad81rm0b2byr806l5v0xz968h8jampzn";
+      hash = "sha256-9t+qJILIpN/BLtQAlP0SC9QcUFOJnT+Fwv9rghVlmGY=";
       name = "kglobalaccel-5.116.0.tar.xz";
     };
   };
@@ -279,7 +279,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kguiaddons-5.116.0.tar.xz";
-      sha256 = "1rpw6glgchf7qs4rh7jxy9sas73708yllba1q880gdicn1nda42w";
+      hash = "sha256-XBDVbLAstgcQwkEtSj0CZxytdPJdHpiJxsdB9ugz/OY=";
       name = "kguiaddons-5.116.0.tar.xz";
     };
   };
@@ -287,7 +287,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kholidays-5.116.0.tar.xz";
-      sha256 = "1h7x2ldi94zbclas4kyga4bvnp1gk0k84fv9015rl25x9nga33w9";
+      hash = "sha256-iY+hnk29CJpLAGk7giaYL1y7F1HPT6IVZeuTFBsV/cA=";
       name = "kholidays-5.116.0.tar.xz";
     };
   };
@@ -295,7 +295,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/khtml-5.116.0.tar.xz";
-      sha256 = "13nc5dcj536xyd87prla30mpbzsyjnylb34a979qn7qvpr0zn8c9";
+      hash = "sha256-iSH7Qb4bH4vTSYqMRb2VXv91KxiK5ntQ892MIlkrzI4=";
       name = "khtml-5.116.0.tar.xz";
     };
   };
@@ -303,7 +303,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/ki18n-5.116.0.tar.xz";
-      sha256 = "1kbb3rq85hbw1h5bd1w9cmdgz8bdg47w9b133ha41qlhh1i50clk";
+      hash = "sha256-kzJQYoCQ4kAUHCOsxA95baH/WmWJh7YKDHzBgnAea80=";
       name = "ki18n-5.116.0.tar.xz";
     };
   };
@@ -311,7 +311,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kiconthemes-5.116.0.tar.xz";
-      sha256 = "0q859zbjys7lajwpgl78ji4dif7cxdxirqb8b6f7k7bk53ignvly";
+      hash = "sha256-nm774ihznXmcWWjhHHvr7LjYSJTo0He5VPRoL9dPBWE=";
       name = "kiconthemes-5.116.0.tar.xz";
     };
   };
@@ -319,7 +319,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kidletime-5.116.0.tar.xz";
-      sha256 = "15s9nxpkqy3i182xk82bpl92iaqcilsckja7301854fw6ppl8vvh";
+      hash = "sha256-cG9E7zXckYICGEfJyTSNDKsoEr1LoNkFCnF4PG+3SZc=";
       name = "kidletime-5.116.0.tar.xz";
     };
   };
@@ -327,7 +327,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kimageformats-5.116.0.tar.xz";
-      sha256 = "174g32s3m7irzv2h3lk7bmp3yfc7zrmp7lmp02n3m5ppbv6rn4bw";
+      hash = "sha256-fBGbzV73ljqsALfSc2v+hzk/bl1n0gHF/jmeOrQYj5w=";
       name = "kimageformats-5.116.0.tar.xz";
     };
   };
@@ -335,7 +335,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kinit-5.116.0.tar.xz";
-      sha256 = "0b5w7pk7wbyzix2jvn3yk89f9r620wrx55v3cgvj4p83c73ar974";
+      hash = "sha256-5KSsxmEDXSL3Y2OX0jMHwuTkEpp+2C1Fj98vfuY9vCw=";
       name = "kinit-5.116.0.tar.xz";
     };
   };
@@ -343,7 +343,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kio-5.116.0.tar.xz";
-      sha256 = "0nhins85cqlr3xz4xi0g54rshagphin3pjjx2qxs0fcwcpb1kdzg";
+      hash = "sha256-77cZ1mWcOaA7Fl3KO2yE9ymoMykPxE5+H5liVpC2EVo=";
       name = "kio-5.116.0.tar.xz";
     };
   };
@@ -351,7 +351,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kirigami2-5.116.0.tar.xz";
-      sha256 = "1q69b1qd2qs9hpwgw0y0ig93ag41l50dghribsnqhi0c9aklsn4b";
+      hash = "sha256-i1hNp0oMRIitXjHD10ChgTw10ovAA/74hUlj0XBYyeA=";
       name = "kirigami2-5.116.0.tar.xz";
     };
   };
@@ -359,7 +359,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kitemmodels-5.116.0.tar.xz";
-      sha256 = "1wcznkj24553spkl202zwifk6hgrvdd60j3y47jp2m6zpadywz2k";
+      hash = "sha256-U3zum7rfVHHlIX5IYFrb+UEzXeRfAEHn1aMUIuS0n/E=";
       name = "kitemmodels-5.116.0.tar.xz";
     };
   };
@@ -367,7 +367,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kitemviews-5.116.0.tar.xz";
-      sha256 = "1sq1kvqb9g0gzlyfyix9xsjq6wl2i1s3mfqkpdc0rdns13sgn3kc";
+      hash = "sha256-bA779AjatgxYuxO7OnSIgnKDpe6pR+88/Q+8tPCeAes=";
       name = "kitemviews-5.116.0.tar.xz";
     };
   };
@@ -375,7 +375,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kjobwidgets-5.116.0.tar.xz";
-      sha256 = "11xy7n2sz340wili21ia92ihfq76irh8c7db8x1qsgqq09ypzhza";
+      hash = "sha256-6sN/fQIYP41DR6sdhmCO5mAHo0gqBhFp5ICMr4U9voc=";
       name = "kjobwidgets-5.116.0.tar.xz";
     };
   };
@@ -383,7 +383,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/kjs-5.116.0.tar.xz";
-      sha256 = "1dz1v5gizjywp452q98r4ka6iafa3b3c24ck8jv1xcym64zg7d4z";
+      hash = "sha256-n7TzPjHVsx62RJMRwcYayqlo1CQZJSwKudzLH1/Z4bc=";
       name = "kjs-5.116.0.tar.xz";
     };
   };
@@ -391,7 +391,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/kjsembed-5.116.0.tar.xz";
-      sha256 = "0zlc10q8kj6daajhhb07d40jpkwpjd9v5f4ifynahvix85lbl92k";
+      hash = "sha256-UyS6aEE9bqisd5G4slOTl88rAWkHLAilUs3IiTAIjH4=";
       name = "kjsembed-5.116.0.tar.xz";
     };
   };
@@ -399,7 +399,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/kmediaplayer-5.116.0.tar.xz";
-      sha256 = "04zb2dvc8l7l2h093yydndphkjv98yffqyimj5vn97dd2r75346d";
+      hash = "sha256-zZBRThatnWR3kTV67JxHacsJb7PN+5EAFPRQxHYT6xM=";
       name = "kmediaplayer-5.116.0.tar.xz";
     };
   };
@@ -407,7 +407,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/knewstuff-5.116.0.tar.xz";
-      sha256 = "02n7429ldkyyzbk9rbr9h4ss80zhc3vnir29q2yksyhcyqkkjc42";
+      hash = "sha256-gjA5J/YMej29wEnkaPdg8AOkNYEpr5zm+t7PRpMgxwo=";
       name = "knewstuff-5.116.0.tar.xz";
     };
   };
@@ -415,7 +415,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/knotifications-5.116.0.tar.xz";
-      sha256 = "0jxld7f82psa48r0n9qv1cks6w1vd6krjnyb4mw68vgm38030na8";
+      hash = "sha256-SFkwABr1bWR4JctbmadpO3CjJwsbJwsyIkpfgdxptEs=";
       name = "knotifications-5.116.0.tar.xz";
     };
   };
@@ -423,7 +423,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/knotifyconfig-5.116.0.tar.xz";
-      sha256 = "0zwrcdl565nlzf6q2zljq6xn8929frrhqr8jlmb6kcv5i93yals0";
+      hash = "sha256-QFPlR4pls2lWpRJlDHN2SSRku8GSfoGN+9QWU2hjmX8=";
       name = "knotifyconfig-5.116.0.tar.xz";
     };
   };
@@ -431,7 +431,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kpackage-5.116.0.tar.xz";
-      sha256 = "1gpixfkyaflmzk8lkxnknydm4x6w5339yrgs2n9g229bqy2v21ap";
+      hash = "sha256-VwWxhccrCfGSFfpln8Yo3HRSm7fT9knR/JU65afr8b4=";
       name = "kpackage-5.116.0.tar.xz";
     };
   };
@@ -439,7 +439,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kparts-5.116.0.tar.xz";
-      sha256 = "0czrlqh5cxnj1mlbz839c7hifhnpzl476d92lv4hxji50wnjlfqr";
+      hash = "sha256-GTsqLQclyg7JpiI1cwj910IX4WFpoL9oDdJ2ViCm+TM=";
       name = "kparts-5.116.0.tar.xz";
     };
   };
@@ -447,7 +447,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kpeople-5.116.0.tar.xz";
-      sha256 = "1w369xwvwhqizbyd2hhpqfy3i6zfnsmwvhvk6ib5xckf44gi8zbl";
+      hash = "sha256-dH0UHyFusl5WNHPDzau27ps4vMMXQtH8+hFDvnlPZvA=";
       name = "kpeople-5.116.0.tar.xz";
     };
   };
@@ -455,7 +455,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kplotting-5.116.0.tar.xz";
-      sha256 = "0yg55dvhh41xq14gwpdyxhm75ci1dmm4gac1x2jxdnfmrkr06dxw";
+      hash = "sha256-vDcD8szV2dal6IGpR2ptIbJyKuy+Xf5IwD0QCHcr5Xk=";
       name = "kplotting-5.116.0.tar.xz";
     };
   };
@@ -463,7 +463,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kpty-5.116.0.tar.xz";
-      sha256 = "0c26y3c4kkkyk5vlg6vkwb90yddcxbzqcg80034wfragahi66kxd";
+      hash = "sha256-rU9jIlRPZcfJAAA9hv/qrDUP0uJzm0d3mX7OSdjwRjA=";
       name = "kpty-5.116.0.tar.xz";
     };
   };
@@ -471,7 +471,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kquickcharts-5.116.0.tar.xz";
-      sha256 = "1bd20kpypji6053fwn5a1b41rjf7r1b3wk85swb0xlmm2kji236j";
+      hash = "sha256-0gwR5RS10g4W1wVNPlbIx8kcyAqqWO5GASbK6+8Eoq0=";
       name = "kquickcharts-5.116.0.tar.xz";
     };
   };
@@ -479,7 +479,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/kross-5.116.0.tar.xz";
-      sha256 = "0kxyck1996vs36jx7fd18gmgsxrqh81hfyckd8hxvvsjf61qbjcn";
+      hash = "sha256-lsmFg3FS790hapN5BwOCOHf96kOhudOlGXqblMJkvk8=";
       name = "kross-5.116.0.tar.xz";
     };
   };
@@ -487,7 +487,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/krunner-5.116.0.tar.xz";
-      sha256 = "0h889a4bj7vqhvy9hkqxd9v437zly73phyav10gv5b2l8fgb4zxq";
+      hash = "sha256-uH+ynkNUrLIfCFt5eMfx9J9BdmodT5j8hngfuYhKCEE=";
       name = "krunner-5.116.0.tar.xz";
     };
   };
@@ -495,7 +495,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kservice-5.116.0.tar.xz";
-      sha256 = "0sd8yj9a1ja97c515g9shjqyzdz0jd7rn3r06g5659nh2z1w5dsj";
+      hash = "sha256-UrfCwxfQpmLKMyAPm0+T4LfvsYQ6vRIKO0nJoJL0qGk=";
       name = "kservice-5.116.0.tar.xz";
     };
   };
@@ -503,7 +503,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/ktexteditor-5.116.0.tar.xz";
-      sha256 = "0rph5nwp7d02xicjxrqpbz3kjb9kqqa40pp1w81fnq8jgln3hhh5";
+      hash = "sha256-BUI4LH0SYesC4uFeQBTGMy05x18X5y5Z7AK0c7kt8GY=";
       name = "ktexteditor-5.116.0.tar.xz";
     };
   };
@@ -511,7 +511,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/ktextwidgets-5.116.0.tar.xz";
-      sha256 = "0lkm27g1dc6vmyjz7jaiqh2z1cfgvzlnk58wcs2bkny05i87x01l";
+      hash = "sha256-NIB+UCzA27mEZhyVaenfz7HwBcRRyfOlr9uwFt4RdVI=";
       name = "ktextwidgets-5.116.0.tar.xz";
     };
   };
@@ -519,7 +519,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kunitconversion-5.116.0.tar.xz";
-      sha256 = "150w7b2dpgd0kl3nxygni1kvlai5n3xxc1qinkjvcmvyl8lrns7g";
+      hash = "sha256-72ibKaJ+V7bltBEH1vuwJSq6Z4j2+W4HnaC928Q6HJQ=";
       name = "kunitconversion-5.116.0.tar.xz";
     };
   };
@@ -527,7 +527,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kwallet-5.116.0.tar.xz";
-      sha256 = "12s4rnybadpcjmw3dvdn68vm369h1yk7yp7mv736mj1brdg8pkhy";
+      hash = "sha256-Hs6LXssryGrG2fVcf6YPMJlRNzK27TZ4lew2tbzNRIs=";
       name = "kwallet-5.116.0.tar.xz";
     };
   };
@@ -535,7 +535,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kwayland-5.116.0.tar.xz";
-      sha256 = "1n5fq0gppx6rzgzkkskd077jygzj7cindb7zwr35yvbg5l69gdc8";
+      hash = "sha256-iLWXDC1vbV9G5v+sZiM78j8vzwFt6jn/+9n0ex/Artg=";
       name = "kwayland-5.116.0.tar.xz";
     };
   };
@@ -543,7 +543,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kwidgetsaddons-5.116.0.tar.xz";
-      sha256 = "0rcm27wra9s7kzlk67y0f57l0rnh5vb9c2w39h6yjq37y5af1qd8";
+      hash = "sha256-qOHgVPFnYOkNTIMLltYu0GZAT3HAHzPpn0cnlfkRlWU=";
       name = "kwidgetsaddons-5.116.0.tar.xz";
     };
   };
@@ -551,7 +551,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kwindowsystem-5.116.0.tar.xz";
-      sha256 = "0d2kxcpcvpzv07ldd1kb5gjclhmn6gcn5ms0bd8f5g9gflrpdjby";
+      hash = "sha256-fsl2M3UvveJQW0DXYtkztkLK5CtrhtboAfvfzS7rUzQ=";
       name = "kwindowsystem-5.116.0.tar.xz";
     };
   };
@@ -559,7 +559,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/kxmlgui-5.116.0.tar.xz";
-      sha256 = "0h3s3jcmn4pzcfxs4hywrgk92dd5hfx9hzyy14f03c0dafi6crb3";
+      hash = "sha256-Y2VmolMNsAEcCd5/mLqDpTWR5svcQ6K7Y/8SW5kcekA=";
       name = "kxmlgui-5.116.0.tar.xz";
     };
   };
@@ -567,7 +567,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/portingAids/kxmlrpcclient-5.116.0.tar.xz";
-      sha256 = "01svkfj8dgbpf673siamczyznp8gfi2b7s5z48z80s7x884wj11p";
+      hash = "sha256-NwTJCUL9aIA+Ir/os0R0D137/WdVRT2OcXe9hqSbWwc=";
       name = "kxmlrpcclient-5.116.0.tar.xz";
     };
   };
@@ -575,7 +575,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/modemmanager-qt-5.116.0.tar.xz";
-      sha256 = "103g27fjp8p8fks7gixr75ll0jmvmbyv6j0gyrfpby56yd8m6186";
+      hash = "sha256-BgVTUfOm+HVd9g9Is/2qu0pAaTm5x3f0dOiiK90Rb4A=";
       name = "modemmanager-qt-5.116.0.tar.xz";
     };
   };
@@ -583,7 +583,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/networkmanager-qt-5.116.0.tar.xz";
-      sha256 = "0s8vc3qqx76f70vql77hb3nxkn6b3hvzdm6bgcpnnxqhw6j80khb";
+      hash = "sha256-C06ApOEQd2sve8vU9jccy9jZ7VjwHIo3OM6cjvFgG2k=";
       name = "networkmanager-qt-5.116.0.tar.xz";
     };
   };
@@ -591,7 +591,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/oxygen-icons-5.116.0.tar.xz";
-      sha256 = "1dcxny00aa0fwc1zbidrfr85apsm3smxb6xrs4n0fm3vav4wm0zw";
+      hash = "sha256-/IPKyVZ7VAcs0bmb1aseVV9VUHa5xfUD4w4oBYC3nbU=";
       name = "oxygen-icons-5.116.0.tar.xz";
     };
   };
@@ -599,7 +599,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/plasma-framework-5.116.0.tar.xz";
-      sha256 = "0kwza2n9vbzf9p9dq7j448ynlfgg65918fvxw1n209zmlm6jr4vy";
+      hash = "sha256-fpMsTaX1JyBs4H07FFIx7zlqPSJEHtzSTe6vnaxQn08=";
       name = "plasma-framework-5.116.0.tar.xz";
     };
   };
@@ -607,7 +607,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/prison-5.116.0.tar.xz";
-      sha256 = "0wpla7daz0whiprg0cgjava1gg3yhx923lp990hq6qmyl4bkd7ys";
+      hash = "sha256-2p82F6G+YoMhSOnSIVKHfrwX1FbyMfDyjZCDr9pR9HI=";
       name = "prison-5.116.0.tar.xz";
     };
   };
@@ -615,23 +615,23 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/purpose-5.116.0.tar.xz";
-      sha256 = "1g0xip1khclinx3vb835krdsj66jllgbx1fka8d9f55n68d6rmk2";
+      hash = "sha256-YtZsGjK2FJcaUtOFvh6l0hipW55loLVHt5EyOMONHbw=";
       name = "purpose-5.116.0.tar.xz";
     };
   };
   qqc2-desktop-style = {
-    version = "5.116.0";
+    version = "5.116.1";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.116/qqc2-desktop-style-5.116.0.tar.xz";
-      sha256 = "06rd7xzwxfbglz89cma2dy4czfks6ibymmhzq2s8rhs5mx8n6yyg";
-      name = "qqc2-desktop-style-5.116.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.116/qqc2-desktop-style-5.116.1.tar.xz";
+      hash = "sha256-GOQSr7DFzv4XnRoHB0suTaoAYghceTgRI7p8P3fVIN8=";
+      name = "qqc2-desktop-style-5.116.1.tar.xz";
     };
   };
   solid = {
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/solid-5.116.0.tar.xz";
-      sha256 = "04359x7rhhl68xcrspxywxywb900dvlkna5fb442npwiqaxdxhy6";
+      hash = "sha256-xsPeusKRXysIWa4oO+luAKTFfee+X51ZR4ZCmE9PZRA=";
       name = "solid-5.116.0.tar.xz";
     };
   };
@@ -639,7 +639,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/sonnet-5.116.0.tar.xz";
-      sha256 = "0jja3wxk4h62ik5pkf0i5v9012d0qjaljyaab2a9g0j2wy070hcq";
+      hash = "sha256-mEFwgOdCgpeUWEp5SZXEoIkA0i4RuHnLjMJAMjsfSko=";
       name = "sonnet-5.116.0.tar.xz";
     };
   };
@@ -647,7 +647,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/syndication-5.116.0.tar.xz";
-      sha256 = "03aw9l5n5c11iqn069r21pvs4vx0nvqpcl0rzqhr5j0asj9qbmvl";
+      hash = "sha256-dNeFk9QKyJIh/hlQdvG2oG+i9w0iJwMsjiGwYgtNXA0=";
       name = "syndication-5.116.0.tar.xz";
     };
   };
@@ -655,7 +655,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/syntax-highlighting-5.116.0.tar.xz";
-      sha256 = "19zs3n6cn83rjs0bpyrn6f5r75qcflavf8rb1c2wxj8dpp7cm33g";
+      hash = "sha256-b4zKzr0Nyc4FCysjtxV1DJeTizM2+7uAlnkgy4wd+qc=";
       name = "syntax-highlighting-5.116.0.tar.xz";
     };
   };
@@ -663,7 +663,7 @@
     version = "5.116.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.116/threadweaver-5.116.0.tar.xz";
-      sha256 = "1q7ax3dhsayz35j0l9pdmarkwfyyy1dsy2crdf5xz8pr5mjxq8wp";
+      hash = "sha256-lyPcZS35ot+La5kJr1vw3js+s6rtJgpkGd8rDdvo6uA=";
       name = "threadweaver-5.116.0.tar.xz";
     };
   };
