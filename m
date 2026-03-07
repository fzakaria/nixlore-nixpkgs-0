From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] various: fix pname misuse in urls (automated)
Date: Sat, 07 Mar 2026 09:13:49 +0000
Message-ID: <497499.patch.85e272301465@nixpkgs.nixlore.dev>
In-Reply-To: <497499@nixpkgs.nixlore.dev>
References: <497499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497499/commits/85e2723014658a6fe06eeecf0892bcf1d7f6215d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there shouldn't be any rebuilds

with the following on-the-fly script:
```fish
for i in (rg 'url.*\$\{(finalAttrs.|)pname\}' --files-with-matches)
    set pname (rg -o 'pname = ".*";' $i | choose -f \" 1)
    if ! test (count $pname) -eq 1
        continue
    end
    sd '(url = ".*)\$\{(finalAttrs\.)?pname\}(.*";)' "\${1}$pname\${3}" $i
end
```

and a few fixes afterwards
---
 pkgs/by-name/ai/aide/package.nix                       |  2 +-
 pkgs/by-name/ar/ario/package.nix                       |  2 +-
 pkgs/by-name/ar/artisan/package.nix                    |  2 +-
 pkgs/by-name/ba/baekmuk-ttf/package.nix                |  2 +-
 pkgs/by-name/be/beyond-identity/package.nix            |  2 +-
 pkgs/by-name/bl/bloomrpc/package.nix                   |  2 +-
 pkgs/by-name/br/brscan4/package.nix                    |  4 ++--
 pkgs/by-name/br/brscan5/package.nix                    |  4 ++--
 pkgs/by-name/bu/bumblebee/package.nix                  |  2 +-
 pkgs/by-name/c-/c-intro-and-ref/package.nix            |  2 +-
 pkgs/by-name/ca/catgirl/package.nix                    |  2 +-
 pkgs/by-name/cb/cbrowser/package.nix                   |  2 +-
 pkgs/by-name/cs/csmith/package.nix                     |  2 +-
 pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix   |  4 ++--
 pkgs/by-name/di/di/package.nix                         |  2 +-
 pkgs/by-name/ds/dsseries/package.nix                   |  2 +-
 pkgs/by-name/ec/ec2-ami-tools/package.nix              |  2 +-
 pkgs/by-name/ec/ec2-api-tools/package.nix              |  2 +-
 pkgs/by-name/el/elliptic_curves/package.nix            |  4 ++--
 pkgs/by-name/ew/eweb/package.nix                       |  2 +-
 pkgs/by-name/ex/expresslrs-configurator/package.nix    |  2 +-
 pkgs/by-name/fl/flexibee/package.nix                   |  2 +-
 pkgs/by-name/fl/flink/package.nix                      |  2 +-
 pkgs/by-name/fs/fspy/package.nix                       |  2 +-
 pkgs/by-name/gp/gp2c/package.nix                       |  2 +-
 pkgs/by-name/gp/gpsd/package.nix                       |  2 +-
 pkgs/by-name/gu/guile-ncurses/package.nix              |  2 +-
 pkgs/by-name/gu/gupnp/package.nix                      |  2 +-
 pkgs/by-name/hp/hplip/package.nix                      |  4 ++--
 pkgs/by-name/hq/hqplayerd/rygel.nix                    |  2 +-
 pkgs/by-name/ht/http2tcp/package.nix                   |  2 +-
 pkgs/by-name/ht/httraqt/package.nix                    |  2 +-
 pkgs/by-name/in/indicator-application-gtk3/package.nix |  2 +-
 pkgs/by-name/ip/iproute2/package.nix                   |  2 +-
 pkgs/by-name/jb/jbang/package.nix                      |  2 +-
 pkgs/by-name/ko/kodelife/package.nix                   |  2 +-
 pkgs/by-name/ko/komga/package.nix                      |  2 +-
 pkgs/by-name/le/ledger-live-desktop/package.nix        |  2 +-
 pkgs/by-name/li/libcap/package.nix                     |  2 +-
 pkgs/by-name/li/libchamplain/package.nix               |  2 +-
 pkgs/by-name/li/libctb/package.nix                     |  2 +-
 pkgs/by-name/li/libgcrypt/package.nix                  |  2 +-
 pkgs/by-name/li/libgdata/package.nix                   |  2 +-
 pkgs/by-name/li/libgig/package.nix                     |  2 +-
 pkgs/by-name/li/libgnome-games-support_2_0/package.nix |  2 +-
 pkgs/by-name/li/libxl/package.nix                      |  2 +-
 pkgs/by-name/li/liferea/package.nix                    |  4 ++--
 pkgs/by-name/lo/logmein-hamachi/package.nix            |  2 +-
 pkgs/by-name/lt/lttng-tools/package.nix                |  2 +-
 pkgs/by-name/ma/marst/package.nix                      |  2 +-
 pkgs/by-name/me/mescc-tools/package.nix                |  2 +-
 pkgs/by-name/mf/mfc465cncupswrapper/package.nix        |  2 +-
 pkgs/by-name/mf/mfc465cnlpr/package.nix                |  2 +-
 pkgs/by-name/mf/mfc5890cncupswrapper/package.nix       |  2 +-
 pkgs/by-name/mf/mfc5890cnlpr/package.nix               |  2 +-
 pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix      |  2 +-
 pkgs/by-name/mf/mfc9140cdnlpr/package.nix              |  2 +-
 pkgs/by-name/mf/mfcl2720dwcupswrapper/package.nix      |  2 +-
 pkgs/by-name/mf/mfcl2720dwlpr/package.nix              |  2 +-
 pkgs/by-name/mf/mfcl2740dwcupswrapper/package.nix      |  2 +-
 pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix     |  2 +-
 pkgs/by-name/mf/mfcl8690cdwlpr/package.nix             |  2 +-
 pkgs/by-name/mi/minissdpd/package.nix                  |  2 +-
 .../mo/mobile-broadband-provider-info/package.nix      |  2 +-
 pkgs/by-name/mo/monitorcontrol/package.nix             |  2 +-
 pkgs/by-name/mu/mutt/package.nix                       |  2 +-
 pkgs/by-name/my/mystem/package.nix                     |  2 +-
 pkgs/by-name/na/nano/package.nix                       |  2 +-
 pkgs/by-name/ne/neon/package.nix                       |  2 +-
 pkgs/by-name/ne/networkaudiod/package.nix              |  4 ++--
 pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix |  2 +-
 pkgs/by-name/ne/networkmanager-sstp/package.nix        |  2 +-
 pkgs/by-name/nm/nmh/package.nix                        |  2 +-
 pkgs/by-name/nu/nuclear/package.nix                    |  2 +-
 pkgs/by-name/nu/nuweb/package.nix                      |  2 +-
 pkgs/by-name/ol/oldsindhi/package.nix                  |  2 +-
 pkgs/by-name/ol/oldstandard/package.nix                |  2 +-
 pkgs/by-name/oo/ookla-speedtest/package.nix            | 10 +++++-----
 pkgs/by-name/op/opengrok/package.nix                   |  2 +-
 pkgs/by-name/pa/partclone-utils/package.nix            |  2 +-
 pkgs/by-name/pb/pbc/package.nix                        |  2 +-
 pkgs/by-name/pi/pika/package.nix                       |  2 +-
 pkgs/by-name/pi/pixeluvo/package.nix                   |  2 +-
 pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix       |  2 +-
 pkgs/by-name/po/postgrey/package.nix                   |  2 +-
 pkgs/by-name/pr/premid/package.nix                     |  2 +-
 pkgs/by-name/ps/ps3netsrv/package.nix                  |  2 +-
 pkgs/by-name/ps/pslib/package.nix                      |  2 +-
 pkgs/by-name/ra/rabbitmq-server/package.nix            |  2 +-
 pkgs/by-name/re/reiser4progs/package.nix               |  2 +-
 pkgs/by-name/ro/roam-research/common.nix               |  2 +-
 pkgs/by-name/ro/roccat-tools/package.nix               |  2 +-
 pkgs/by-name/ro/rott/package.nix                       |  2 +-
 pkgs/by-name/ro/rounded-mgenplus/package.nix           |  2 +-
 pkgs/by-name/ru/runit/package.nix                      |  2 +-
 pkgs/by-name/rx/rxvt/package.nix                       |  2 +-
 pkgs/by-name/se/serviio/package.nix                    |  2 +-
 pkgs/by-name/si/sienna/package.nix                     |  2 +-
 pkgs/by-name/sl/slang/package.nix                      |  2 +-
 pkgs/by-name/sp/spamassassin/package.nix               |  4 ++--
 pkgs/by-name/sr/sratom/package.nix                     |  2 +-
 pkgs/by-name/ss/sslmate-agent/package.nix              |  2 +-
 pkgs/by-name/sw/swagger-codegen/package.nix            |  2 +-
 pkgs/by-name/sw/swftools/package.nix                   |  2 +-
 pkgs/by-name/ti/tinyscheme/package.nix                 |  2 +-
 pkgs/by-name/to/touchosc/package.nix                   |  2 +-
 pkgs/by-name/tr/trino-cli/package.nix                  |  2 +-
 pkgs/by-name/un/unscd/package.nix                      |  8 ++++----
 pkgs/by-name/us/usb-modeswitch-data/package.nix        |  2 +-
 pkgs/by-name/va/valgrind/package.nix                   |  2 +-
 pkgs/by-name/va/vassal/package.nix                     |  2 +-
 pkgs/by-name/vi/vial/package.nix                       |  2 +-
 pkgs/by-name/x4/x42-plugins/package.nix                |  2 +-
 pkgs/by-name/xf/xfce4-icon-theme/package.nix           |  4 ++--
 pkgs/by-name/xf/xfwm4-themes/package.nix               |  4 ++--
 pkgs/by-name/xv/xvidcore/package.nix                   |  2 +-
 pkgs/by-name/zd/zd1211fw/package.nix                   |  2 +-
 117 files changed, 134 insertions(+), 134 deletions(-)

diff --git a/pkgs/by-name/ai/aide/package.nix b/pkgs/by-name/ai/aide/package.nix
index 5b5fbee44bc7..d328ca9af025 100644
--- a/pkgs/by-name/ai/aide/package.nix
+++ b/pkgs/by-name/ai/aide/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     # We specifically want the tar.gz, so fetchFromGitHub is not suitable here
-    url = "https://github.com/aide/aide/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "https://github.com/aide/aide/releases/download/v${finalAttrs.version}/aide-${finalAttrs.version}.tar.gz";
     hash = "sha256-ZRMXC7W4wigC3Rty8C2KqfQyrvK0RwUi2wPnVSEqP0c=";
   };
 
diff --git a/pkgs/by-name/ar/ario/package.nix b/pkgs/by-name/ar/ario/package.nix
index d08fca8aed30..bf4334c4b6be 100644
--- a/pkgs/by-name/ar/ario/package.nix
+++ b/pkgs/by-name/ar/ario/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   version = "1.6";
 
   src = fetchurl {
-    url = "mirror://sourceforge/ario-player/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/ario-player/ario-${version}.tar.gz";
     sha256 = "16nhfb3h5pc7flagfdz7xy0iq6kvgy6h4bfpi523i57rxvlfshhl";
   };
 
diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index ac579b8dec1f..6e4e9a38bd4d 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -9,7 +9,7 @@ let
   version = "4.0.2";
 
   src = fetchurl {
-    url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${version}/${pname}-linux-${version}.AppImage";
+    url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${version}/artisan-linux-${version}.AppImage";
     hash = "sha256-KmjqM3gYpxxjEBaXjF5zvL8bgfgD8IKvAX0xYf29J48=";
   };
 
diff --git a/pkgs/by-name/ba/baekmuk-ttf/package.nix b/pkgs/by-name/ba/baekmuk-ttf/package.nix
index 7726a772f916..a5374877043d 100644
--- a/pkgs/by-name/ba/baekmuk-ttf/package.nix
+++ b/pkgs/by-name/ba/baekmuk-ttf/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "2.2";
 
   src = fetchurl {
-    url = "http://kldp.net/baekmuk/release/865-${pname}-${version}.tar.gz";
+    url = "http://kldp.net/baekmuk/release/865-baekmuk-ttf-${version}.tar.gz";
     hash = "sha256-CKt9/7VdWIfMlCzjcPXjO3VqVfu06vC5DyRAcOjVGII=";
   };
 
diff --git a/pkgs/by-name/be/beyond-identity/package.nix b/pkgs/by-name/be/beyond-identity/package.nix
index d87ccd7e832f..ab8fe5532ba2 100644
--- a/pkgs/by-name/be/beyond-identity/package.nix
+++ b/pkgs/by-name/be/beyond-identity/package.nix
@@ -44,7 +44,7 @@ let
     inherit pname version meta;
 
     src = fetchurl {
-      url = "https://packages.beyondidentity.com/public/linux-authenticator/deb/ubuntu/pool/focal/main/b/be/${pname}_${version}/${pname}_${version}_amd64.deb";
+      url = "https://packages.beyondidentity.com/public/linux-authenticator/deb/ubuntu/pool/focal/main/b/be/beyond-identity_${version}/beyond-identity_${version}_amd64.deb";
       hash = "sha512-aOQi0hG7AZ3lIAPCDgGAjqVmNCuqFC62CjI9XPLBpvbxBgr2yi7alP952i31MufzzruzVweoQb8SWgNIHq/zIw==";
     };
 
diff --git a/pkgs/by-name/bl/bloomrpc/package.nix b/pkgs/by-name/bl/bloomrpc/package.nix
index 40b35cd31902..88869ccc1708 100644
--- a/pkgs/by-name/bl/bloomrpc/package.nix
+++ b/pkgs/by-name/bl/bloomrpc/package.nix
@@ -9,7 +9,7 @@ let
   version = "1.5.3";
 
   src = fetchurl {
-    url = "https://github.com/uw-labs/${pname}/releases/download/${version}/BloomRPC-${version}.AppImage";
+    url = "https://github.com/uw-labs/bloomrpc/releases/download/${version}/BloomRPC-${version}.AppImage";
     name = "${pname}-${version}.AppImage";
     hash = "sha512-PebdYDpcplPN5y3mRu1mG6CXenYfYvBXNLgIGEr7ZgKnR5pIaOfJNORSNYSdagdGDb/B1sxuKfX4+4f2cqgb6Q==";
   };
diff --git a/pkgs/by-name/br/brscan4/package.nix b/pkgs/by-name/br/brscan4/package.nix
index 009232d7b969..da99b763a2d9 100644
--- a/pkgs/by-name/br/brscan4/package.nix
+++ b/pkgs/by-name/br/brscan4/package.nix
@@ -23,11 +23,11 @@ stdenv.mkDerivation rec {
   src =
     {
       "i686-linux" = fetchurl {
-        url = "http://download.brother.com/welcome/dlf006646/${pname}-${version}.i386.deb";
+        url = "http://download.brother.com/welcome/dlf006646/brscan4-${version}.i386.deb";
         sha256 = "sha256-ymIAg+rfSYP5uzsAM1hUYZacJ0PXmKEoljNtb0pgGMw=";
       };
       "x86_64-linux" = fetchurl {
-        url = "https://download.brother.com/welcome/dlf006645/${pname}-${version}.amd64.deb";
+        url = "https://download.brother.com/welcome/dlf006645/brscan4-${version}.amd64.deb";
         sha256 = "sha256-Gpr5456MCNpyam3g2qPo7S3aEZFMaUGR8bu7YmRY8xk=";
       };
     }
diff --git a/pkgs/by-name/br/brscan5/package.nix b/pkgs/by-name/br/brscan5/package.nix
index 688d12caa454..ecd5191801a6 100644
--- a/pkgs/by-name/br/brscan5/package.nix
+++ b/pkgs/by-name/br/brscan5/package.nix
@@ -26,11 +26,11 @@ stdenv.mkDerivation rec {
   src =
     {
       "i686-linux" = fetchurl {
-        url = "https://download.brother.com/welcome/dlf104034/${pname}-${version}.i386.deb";
+        url = "https://download.brother.com/welcome/dlf104034/brscan5-${version}.i386.deb";
         hash = "sha256-BgS64vwsKESJBDz9H2MDwcGiresROSNFP1b+7+zlE5c=";
       };
       "x86_64-linux" = fetchurl {
-        url = "https://download.brother.com/welcome/dlf104033/${pname}-${version}.amd64.deb";
+        url = "https://download.brother.com/welcome/dlf104033/brscan5-${version}.amd64.deb";
         hash = "sha256-0UMbXMBlyiZI90WG5FWEP2mIZEBsxXd11dtgtyuSDnY=";
       };
     }
diff --git a/pkgs/by-name/bu/bumblebee/package.nix b/pkgs/by-name/bu/bumblebee/package.nix
index 3c454536bdc1..133f4e1764c7 100644
--- a/pkgs/by-name/bu/bumblebee/package.nix
+++ b/pkgs/by-name/bu/bumblebee/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
   version = "3.2.1";
 
   src = fetchurl {
-    url = "https://www.bumblebee-project.org/${pname}-${version}.tar.gz";
+    url = "https://www.bumblebee-project.org/bumblebee-${version}.tar.gz";
     sha256 = "03p3gvx99lwlavznrpg9l7jnl1yfg2adcj8jcjj0gxp20wxp060h";
   };
 
diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
index a0ecd2f9fb8a..a8836a917a3e 100644
--- a/pkgs/by-name/c-/c-intro-and-ref/package.nix
+++ b/pkgs/by-name/c-/c-intro-and-ref/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1";
 
   src = fetchurl {
-    url = "mirror://gnu/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://gnu/c-intro-and-ref/c-intro-and-ref-${finalAttrs.version}.tar.gz";
     hash = "sha256-45mtnlyz2RuYUk4Jza+lZGGBxezpiRS/v70xx1iKxEQ=";
   };
 
diff --git a/pkgs/by-name/ca/catgirl/package.nix b/pkgs/by-name/ca/catgirl/package.nix
index fbe42bbe5c8c..6d7b107bde4f 100644
--- a/pkgs/by-name/ca/catgirl/package.nix
+++ b/pkgs/by-name/ca/catgirl/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.2a";
 
   src = fetchurl {
-    url = "https://git.causal.agency/catgirl/snapshot/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "https://git.causal.agency/catgirl/snapshot/catgirl-${finalAttrs.version}.tar.gz";
     hash = "sha256-xtdgqu4TTgUlht73qRA1Q/coH95lMfvLQQhkcHlCl8I=";
   };
 
diff --git a/pkgs/by-name/cb/cbrowser/package.nix b/pkgs/by-name/cb/cbrowser/package.nix
index 3c728b4ad5f4..fd7e9f66aa1e 100644
--- a/pkgs/by-name/cb/cbrowser/package.nix
+++ b/pkgs/by-name/cb/cbrowser/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "0.8";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/cbrowser/cbrowser-${version}.tar.gz";
     sha256 = "1050mirjab23qsnq3lp3a9vwcbavmh9kznzjm7dr5vkx8b7ffcji";
   };
 
diff --git a/pkgs/by-name/cs/csmith/package.nix b/pkgs/by-name/cs/csmith/package.nix
index 80830a36167a..7a6de11012a8 100644
--- a/pkgs/by-name/cs/csmith/package.nix
+++ b/pkgs/by-name/cs/csmith/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "2.3.0";
 
   src = fetchurl {
-    url = "https://embed.cs.utah.edu/csmith/${pname}-${version}.tar.gz";
+    url = "https://embed.cs.utah.edu/csmith/csmith-${version}.tar.gz";
     sha256 = "1mb5zgixsyf86slggs756k8a5ddmj980md3ic9sa1y75xl5cqizj";
   };
 
diff --git a/pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix b/pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix
index c7a0130f3925..4d4f96c1f2c5 100644
--- a/pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix
+++ b/pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix
@@ -11,13 +11,13 @@ python3Packages.buildPythonApplication rec {
   pname = "rastertosag-gdi";
   version = "0.1";
   src = fetchzip {
-    url = "https://www.openprinting.org/download/printing/${pname}/${pname}-${version}.tar.gz";
+    url = "https://www.openprinting.org/download/printing/rastertosag-gdi/rastertosag-gdi-${version}.tar.gz";
     sha256 = "1ldplpv497j8vhw24sksg3fiw8c5pqr0wajajh7p5xpvb6zlcmvw";
   };
   patches = [
     # port to python 3
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/r/${pname}/0.1-7/debian/patches/0001-${pname}-python3.patch";
+      url = "https://sources.debian.org/data/main/r/rastertosag-gdi/0.1-7/debian/patches/0001-rastertosag-gdi-python3.patch";
       sha256 = "1l3xbrs67025595k9ba5794q3s74anizpbxwsshcfhmbrzd9h8hg";
     })
   ];
diff --git a/pkgs/by-name/di/di/package.nix b/pkgs/by-name/di/di/package.nix
index fe45f1438216..0362e6e376c4 100644
--- a/pkgs/by-name/di/di/package.nix
+++ b/pkgs/by-name/di/di/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "6.2.2.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/diskinfo-di/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/diskinfo-di/di-${version}.tar.gz";
     sha256 = "sha256-Ge7rfrytMGGueBTNrlWTrM+yuyYc4keVpgSigsv8YP4=";
   };
 
diff --git a/pkgs/by-name/ds/dsseries/package.nix b/pkgs/by-name/ds/dsseries/package.nix
index b49d66194934..8f6b444408f1 100644
--- a/pkgs/by-name/ds/dsseries/package.nix
+++ b/pkgs/by-name/ds/dsseries/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "1.0.5-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf100974/${pname}-${version}.x86_64.rpm";
+    url = "https://download.brother.com/welcome/dlf100974/libsane-dsseries-${version}.x86_64.rpm";
     sha256 = "1wfdbfbf51cc7njzikdg48kwpnpc0pg5s6p0s0y3z0q7y59x2wbq";
   };
 
diff --git a/pkgs/by-name/ec/ec2-ami-tools/package.nix b/pkgs/by-name/ec/ec2-ami-tools/package.nix
index 9143d6238342..729010039ddd 100644
--- a/pkgs/by-name/ec/ec2-ami-tools/package.nix
+++ b/pkgs/by-name/ec/ec2-ami-tools/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "https://s3.amazonaws.com/ec2-downloads/${pname}-${version}.zip";
+    url = "https://s3.amazonaws.com/ec2-downloads/ec2-ami-tools-${version}.zip";
     sha256 = "sha256-vdpElL6n1V3/+ZVFndRwWpU/M2W7xp8DQwx5a1zB3X8=";
   };
 
diff --git a/pkgs/by-name/ec/ec2-api-tools/package.nix b/pkgs/by-name/ec/ec2-api-tools/package.nix
index 372ffd0e7d95..9dfbd8868ca7 100644
--- a/pkgs/by-name/ec/ec2-api-tools/package.nix
+++ b/pkgs/by-name/ec/ec2-api-tools/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = "1.7.5.1";
 
   src = fetchurl {
-    url = "http://s3.amazonaws.com/ec2-downloads/${pname}-${version}.zip";
+    url = "http://s3.amazonaws.com/ec2-downloads/ec2-api-tools-${version}.zip";
     sha256 = "sha256-hRq+MEA+4chqPr3d9bS//X70tYcRBTD+rfAJVNmuLzo=";
   };
 
diff --git a/pkgs/by-name/el/elliptic_curves/package.nix b/pkgs/by-name/el/elliptic_curves/package.nix
index 810f8ec3f84f..efdbf4e9d128 100644
--- a/pkgs/by-name/el/elliptic_curves/package.nix
+++ b/pkgs/by-name/el/elliptic_curves/package.nix
@@ -10,13 +10,13 @@ stdenv.mkDerivation rec {
   version = "0.8.1";
 
   src = fetchurl {
-    url = "mirror://sageupstream/${pname}/${pname}-${version}.tar.bz2";
+    url = "mirror://sageupstream/elliptic_curves/elliptic_curves-${version}.tar.bz2";
     sha256 = "0l7xh4abw5sb4d37r0ylr3vwb88fpx2zrvfm5ql0c7yrv5q59fjz";
   };
 
   # Script that creates the sqlite database from the allcurves textfile
   spkg-install = fetchurl {
-    url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/${pname}/spkg-install.py";
+    url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/elliptic_curves/spkg-install.py";
     sha256 = "116g684i6mvs11fvb6fzfsr4fn903axn31vigdyb8bgpf8l4hvc5";
   };
 
diff --git a/pkgs/by-name/ew/eweb/package.nix b/pkgs/by-name/ew/eweb/package.nix
index f108d82d4b00..8eb31fb49d25 100644
--- a/pkgs/by-name/ew/eweb/package.nix
+++ b/pkgs/by-name/ew/eweb/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "9.10";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/eweb/${pname}-${version}.tar.bz2";
+    url = "mirror://sourceforge/project/eweb/eweb-${version}.tar.bz2";
     sha256 = "1xy7vm2sj5q6s620fm25klmnwnz9xkrxmx4q2f8h6c85ydisayd5";
   };
 
diff --git a/pkgs/by-name/ex/expresslrs-configurator/package.nix b/pkgs/by-name/ex/expresslrs-configurator/package.nix
index 4a63c931b5a8..7a6e3f06ed44 100644
--- a/pkgs/by-name/ex/expresslrs-configurator/package.nix
+++ b/pkgs/by-name/ex/expresslrs-configurator/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
   inherit pname version;
 
   src = fetchzip {
-    url = "https://github.com/ExpressLRS/ExpressLRS-Configurator/releases/download/v${version}/${pname}-${version}.zip";
+    url = "https://github.com/ExpressLRS/ExpressLRS-Configurator/releases/download/v${version}/expresslrs-configurator-${version}.zip";
     stripRoot = false;
     hash = "sha256-BIbJzNWjYFbbwCEWoym3g6XBpQGi2owbf2XsQiXwHmw=";
   };
diff --git a/pkgs/by-name/fl/flexibee/package.nix b/pkgs/by-name/fl/flexibee/package.nix
index 5c57691911d2..d9f8f9db5f70 100644
--- a/pkgs/by-name/fl/flexibee/package.nix
+++ b/pkgs/by-name/fl/flexibee/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   inherit version;
 
   src = fetchurl {
-    url = "http://download.flexibee.eu/download/${majorVersion}/${version}/${pname}-${version}.tar.gz";
+    url = "http://download.flexibee.eu/download/${majorVersion}/${version}/flexibee-${version}.tar.gz";
     sha256 = "sha256-WorRyfjWucV8UhAjvuW+22CRzPcz5tjXF7Has4wrLMI=";
   };
 
diff --git a/pkgs/by-name/fl/flink/package.nix b/pkgs/by-name/fl/flink/package.nix
index a837b051d18c..f41c6c5fe14e 100644
--- a/pkgs/by-name/fl/flink/package.nix
+++ b/pkgs/by-name/fl/flink/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "2.2.0";
 
   src = fetchurl {
-    url = "mirror://apache/flink/${pname}-${version}/${pname}-${version}-bin-scala_2.12.tgz";
+    url = "mirror://apache/flink/flink-${version}/flink-${version}-bin-scala_2.12.tgz";
     sha256 = "sha256-tmx9xuGVNyCd3DlDDWvn54XUjcB41rLSaapgFQlbSF8=";
   };
 
diff --git a/pkgs/by-name/fs/fspy/package.nix b/pkgs/by-name/fs/fspy/package.nix
index 309527d5d549..8562d44ff385 100644
--- a/pkgs/by-name/fs/fspy/package.nix
+++ b/pkgs/by-name/fs/fspy/package.nix
@@ -8,7 +8,7 @@ let
   version = "1.0.3";
 
   src = fetchurl {
-    url = "https://github.com/stuffmatic/fSpy/releases/download/v${version}/${pname}-${version}-x86_64.AppImage";
+    url = "https://github.com/stuffmatic/fSpy/releases/download/v${version}/fspy-${version}-x86_64.AppImage";
     sha256 = "sha256-L+qsSExuEkzZkjnV/J6rrZ3BXqWQd+IfsN6a3kvQF3A=";
   };
 
diff --git a/pkgs/by-name/gp/gp2c/package.nix b/pkgs/by-name/gp/gp2c/package.nix
index 35b802f6460b..51e51a712085 100644
--- a/pkgs/by-name/gp/gp2c/package.nix
+++ b/pkgs/by-name/gp/gp2c/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "0.0.14pl1";
 
   src = fetchurl {
-    url = "https://pari.math.u-bordeaux.fr/pub/pari/GP2C/${pname}-${version}.tar.gz";
+    url = "https://pari.math.u-bordeaux.fr/pub/pari/GP2C/gp2c-${version}.tar.gz";
     hash = "sha256-JFzgIP14Ytwoifhmzu8VI6SVPxm/Hl3D20SYi14HJrw=";
   };
 
diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 7de5ff821643..a592ec1f1468 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.27.5";
 
   src = fetchurl {
-    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://savannah/gpsd/gpsd-${finalAttrs.version}.tar.gz";
     hash = "sha256-QJhz9QSEYu8axBOlGrNcqotQsxvmKzNHvuHMKZTnxkk=";
   };
 
diff --git a/pkgs/by-name/gu/guile-ncurses/package.nix b/pkgs/by-name/gu/guile-ncurses/package.nix
index 8500092e533a..cad0bd76f265 100644
--- a/pkgs/by-name/gu/guile-ncurses/package.nix
+++ b/pkgs/by-name/gu/guile-ncurses/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.1";
 
   src = fetchurl {
-    url = "mirror://gnu/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://gnu/guile-ncurses/guile-ncurses-${finalAttrs.version}.tar.gz";
     hash = "sha256-7onozq/Kud0O8/wazJsQ9NIbpLJW0ynYQtYYPmP41zM=";
   };
 
diff --git a/pkgs/by-name/gu/gupnp/package.nix b/pkgs/by-name/gu/gupnp/package.nix
index 74d70e05e5f8..70e2839bd781 100644
--- a/pkgs/by-name/gu/gupnp/package.nix
+++ b/pkgs/by-name/gu/gupnp/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gupnp/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gupnp/${lib.versions.majorMinor version}/gupnp-${version}.tar.xz";
     sha256 = "sha256-N2GxXLBjYh+Efz7/t9djfwMXUA/Ka9oeGQT3OSF1Ch8=";
   };
 
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 0d2668a79dd9..36594e3e4ed8 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -38,12 +38,12 @@ let
   version = "3.25.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/hplip/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/hplip/hplip-${version}.tar.gz";
     hash = "sha256-6HL/KOslF3Balfbhg576HlCnejOq6JBSeN8r2CCRllM=";
   };
 
   plugin = fetchurl {
-    url = "https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/${pname}-${version}-plugin.run";
+    url = "https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/hplip-${version}-plugin.run";
     hash = "sha256-miz41WYehGVI27tZUjGlRIpctjcpzJPfjR9lLf0WelQ=";
   };
 
diff --git a/pkgs/by-name/hq/hqplayerd/rygel.nix b/pkgs/by-name/hq/hqplayerd/rygel.nix
index 14d7c082a830..49d234ba3473 100644
--- a/pkgs/by-name/hq/hqplayerd/rygel.nix
+++ b/pkgs/by-name/hq/hqplayerd/rygel.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/rygel/${lib.versions.majorMinor version}/rygel-${version}.tar.xz";
     sha256 = "c22K2+hhX2y8j8//mEXcmF/RDhZinaI2tLUtvt8KNIs=";
   };
 
diff --git a/pkgs/by-name/ht/http2tcp/package.nix b/pkgs/by-name/ht/http2tcp/package.nix
index 1f5ebb957902..30c3840382be 100644
--- a/pkgs/by-name/ht/http2tcp/package.nix
+++ b/pkgs/by-name/ht/http2tcp/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "0.5";
 
   src = fetchurl {
-    url = "https://www.linta.de/~aehlig/http2tcp/${pname}-${version}.tar.gz";
+    url = "https://www.linta.de/~aehlig/http2tcp/http2tcp-${version}.tar.gz";
     sha256 = "34fb83c091689dee398ca80db76487e0c39abb17cef390d845ffd888009a5caa";
   };
 
diff --git a/pkgs/by-name/ht/httraqt/package.nix b/pkgs/by-name/ht/httraqt/package.nix
index 4accd79bbaf8..2fa8c35f1194 100644
--- a/pkgs/by-name/ht/httraqt/package.nix
+++ b/pkgs/by-name/ht/httraqt/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.4.11";
 
   src = fetchurl {
-    url = "mirror://sourceforge/httraqt/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://sourceforge/httraqt/httraqt-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-HfnUlJifpzWiP1rb+Kn3I/H6nYBeEB6cXVI5pu28K5E=";
   };
 
diff --git a/pkgs/by-name/in/indicator-application-gtk3/package.nix b/pkgs/by-name/in/indicator-application-gtk3/package.nix
index 447d01713dda..6df487111179 100644
--- a/pkgs/by-name/in/indicator-application-gtk3/package.nix
+++ b/pkgs/by-name/in/indicator-application-gtk3/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   name = "${pname}-gtk3-${version}";
 
   src = fetchbzr {
-    url = "https://code.launchpad.net/~indicator-applet-developers/${pname}/trunk.17.04";
+    url = "https://code.launchpad.net/~indicator-applet-developers/indicator-application/trunk.17.04";
     rev = "260";
     sha256 = "1f0jdyqqb5g86zdpbcyn16x94yjigsfiv2kf73dvni5rp1vafbq1";
   };
diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index 700f0b087c3d..4596a40978b4 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   version = "6.18.0";
 
   src = fetchurl {
-    url = "mirror://kernel/linux/utils/net/${pname}/${pname}-${version}.tar.xz";
+    url = "mirror://kernel/linux/utils/net/iproute2/iproute2-${version}.tar.xz";
     hash = "sha256-a6Ug4ZdeTFDckx7q6R6jfBmLihc3RIhfiJW4QyX51FY=";
   };
 
diff --git a/pkgs/by-name/jb/jbang/package.nix b/pkgs/by-name/jb/jbang/package.nix
index 501f3dbc8503..88c53297c4a8 100644
--- a/pkgs/by-name/jb/jbang/package.nix
+++ b/pkgs/by-name/jb/jbang/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   pname = "jbang";
 
   src = fetchzip {
-    url = "https://github.com/jbangdev/jbang/releases/download/v${version}/${pname}-${version}.tar";
+    url = "https://github.com/jbangdev/jbang/releases/download/v${version}/jbang-${version}.tar";
     sha256 = "sha256-MsP4iLquOwJWlV7EPxSuAPWuyTv1PPSyQCrVdq4lPlM=";
   };
 
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index aea9552ba359..e99217f152dd 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   src = fetchurl {
-    url = "https://hexler.net/pub/${pname}/${pname}-${version}-${suffix}.deb";
+    url = "https://hexler.net/pub/kodelife/kodelife-${version}-${suffix}.deb";
     hash =
       {
         aarch64-linux = "sha256-WPUWvgVZR+2Dg4zpk+iUemMBGlGBDtaGkUGrWuF5LBs=";
diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
index fb35d2e97dd2..fe344ef92d61 100644
--- a/pkgs/by-name/ko/komga/package.nix
+++ b/pkgs/by-name/ko/komga/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation rec {
   version = "1.24.1";
 
   src = fetchurl {
-    url = "https://github.com/gotson/${pname}/releases/download/${version}/${pname}-${version}.jar";
+    url = "https://github.com/gotson/komga/releases/download/${version}/komga-${version}.jar";
     sha256 = "sha256-rxhsE+rFF2zv1rzpNiKsayTUs6qc0F9C9sonEZ2BsiA=";
   };
 
diff --git a/pkgs/by-name/le/ledger-live-desktop/package.nix b/pkgs/by-name/le/ledger-live-desktop/package.nix
index 61241ddb2933..795eee18fe21 100644
--- a/pkgs/by-name/le/ledger-live-desktop/package.nix
+++ b/pkgs/by-name/le/ledger-live-desktop/package.nix
@@ -11,7 +11,7 @@ let
   version = "2.143.0";
 
   src = fetchurl {
-    url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
+    url = "https://download.live.ledger.com/ledger-live-desktop-${version}-linux-x86_64.AppImage";
     hash = "sha256-SFIiXr83XV+FRSgbzOQ0/4rLUMu+FTlo3QxagmVXuJ4=";
   };
 
diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index c9c5813a16c1..0374e0973ab8 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   version = "2.77";
 
   src = fetchurl {
-    url = "mirror://kernel/linux/libs/security/linux-privs/libcap2/${pname}-${version}.tar.xz";
+    url = "mirror://kernel/linux/libs/security/linux-privs/libcap2/libcap-${version}.tar.xz";
     hash = "sha256-iXvBi0Svwmxw54zq09uzHhVKzCS+4IWloJB5qI2/b1I=";
   };
 
diff --git a/pkgs/by-name/li/libchamplain/package.nix b/pkgs/by-name/li/libchamplain/package.nix
index 547aa3902c56..861288c7a8c5 100644
--- a/pkgs/by-name/li/libchamplain/package.nix
+++ b/pkgs/by-name/li/libchamplain/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/libchamplain/${lib.versions.majorMinor version}/libchamplain-${version}.tar.xz";
     sha256 = "qRXNFyoMUpRMVXn8tGg/ioeMVxv16SglS12v78cn5ac=";
   };
 
diff --git a/pkgs/by-name/li/libctb/package.nix b/pkgs/by-name/li/libctb/package.nix
index e3dae03d7d42..99f2f6380bdb 100644
--- a/pkgs/by-name/li/libctb/package.nix
+++ b/pkgs/by-name/li/libctb/package.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   pname = "libctb";
   version = "0.16";
   src = fetchurl {
-    url = "https://iftools.com/download/files/legacy/${pname}-${version}.tar.gz";
+    url = "https://iftools.com/download/files/legacy/libctb-${version}.tar.gz";
     sha256 = "027wh89d0qyly3d9m6rg4x7x1gqz3y3cnxlgk0k8xgygcrm05c0w";
   };
   patches = [
diff --git a/pkgs/by-name/li/libgcrypt/package.nix b/pkgs/by-name/li/libgcrypt/package.nix
index 9317da7494fd..f1c80b6f6687 100644
--- a/pkgs/by-name/li/libgcrypt/package.nix
+++ b/pkgs/by-name/li/libgcrypt/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   version = "1.11.2";
 
   src = fetchurl {
-    url = "mirror://gnupg/libgcrypt/${pname}-${version}.tar.bz2";
+    url = "mirror://gnupg/libgcrypt/libgcrypt-${version}.tar.bz2";
     hash = "sha256-a6Wd0ZInDowdIt20GgfZXc28Hw+wLQPEtUsjWBQzCqw=";
   };
 
diff --git a/pkgs/by-name/li/libgdata/package.nix b/pkgs/by-name/li/libgdata/package.nix
index 636eccc96891..0538ba650d1a 100644
--- a/pkgs/by-name/li/libgdata/package.nix
+++ b/pkgs/by-name/li/libgdata/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/libgdata/${lib.versions.majorMinor version}/libgdata-${version}.tar.xz";
     sha256 = "3YWS7rZRKtCoz1yL6McudvdL/msj5N2T8HVu4HFoBMc=";
   };
 
diff --git a/pkgs/by-name/li/libgig/package.nix b/pkgs/by-name/li/libgig/package.nix
index af935114ac84..115cf2914894 100644
--- a/pkgs/by-name/li/libgig/package.nix
+++ b/pkgs/by-name/li/libgig/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "4.5.2";
 
   src = fetchurl {
-    url = "https://download.linuxsampler.org/packages/${pname}-${version}.tar.bz2";
+    url = "https://download.linuxsampler.org/packages/libgig-${version}.tar.bz2";
     sha256 = "sha256-yivozl4JafkMLfduA9SZ9eJ/tQIe28WH3hgv8n6O/d0=";
   };
 
diff --git a/pkgs/by-name/li/libgnome-games-support_2_0/package.nix b/pkgs/by-name/li/libgnome-games-support_2_0/package.nix
index d2d1dc4b509a..fa91e9fca318 100644
--- a/pkgs/by-name/li/libgnome-games-support_2_0/package.nix
+++ b/pkgs/by-name/li/libgnome-games-support_2_0/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   version = "2.0.2";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/libgnome-games-support/${lib.versions.majorMinor version}/libgnome-games-support-${version}.tar.xz";
     sha256 = "grvHTwj5i4M6m2REuEeeG9hN7QoHQl0Fe0XzjoeD5b0=";
   };
 
diff --git a/pkgs/by-name/li/libxl/package.nix b/pkgs/by-name/li/libxl/package.nix
index c070a57d4b19..f76a73825617 100644
--- a/pkgs/by-name/li/libxl/package.nix
+++ b/pkgs/by-name/li/libxl/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "3.9.4.3";
 
   src = fetchurl {
-    url = "https://www.libxl.com/download/${pname}-lin-${version}.tar.gz";
+    url = "https://www.libxl.com/download/libxl-lin-${version}.tar.gz";
     sha256 = "sha256-U8hXoqBzjSGigOXc29LZQk3KrGiYvBPBJPg5qihcAsY=";
   };
 
diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
index 904c0af98d6e..9ce90b5e536b 100644
--- a/pkgs/by-name/li/liferea/package.nix
+++ b/pkgs/by-name/li/liferea/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   version = "1.16.7";
 
   src = fetchurl {
-    url = "https://github.com/lwindolf/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";
+    url = "https://github.com/lwindolf/liferea/releases/download/v${version}/liferea-${version}.tar.bz2";
     hash = "sha256-571mxEqnPVvuJ/r8hU4brtJhiVPxbBOPXhWL3XWmUTI=";
   };
 
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.updateScript = gitUpdater {
-    url = "https://github.com/lwindolf/${pname}";
+    url = "https://github.com/lwindolf/liferea";
     rev-prefix = "v";
   };
 
diff --git a/pkgs/by-name/lo/logmein-hamachi/package.nix b/pkgs/by-name/lo/logmein-hamachi/package.nix
index 3207267c3b3d..79c1cd9aa06a 100644
--- a/pkgs/by-name/lo/logmein-hamachi/package.nix
+++ b/pkgs/by-name/lo/logmein-hamachi/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   version = "2.1.0.203";
 
   src = fetchurl {
-    url = "https://vpn.net/installers/${pname}-${version}-${arch}.tgz";
+    url = "https://vpn.net/installers/logmein-hamachi-${version}-${arch}.tgz";
     inherit sha256;
   };
 
diff --git a/pkgs/by-name/lt/lttng-tools/package.nix b/pkgs/by-name/lt/lttng-tools/package.nix
index ffe2ed82880b..3bcc9075049c 100644
--- a/pkgs/by-name/lt/lttng-tools/package.nix
+++ b/pkgs/by-name/lt/lttng-tools/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   version = "2.14.1";
 
   src = fetchurl {
-    url = "https://lttng.org/files/lttng-tools/${pname}-${version}.tar.bz2";
+    url = "https://lttng.org/files/lttng-tools/lttng-tools-${version}.tar.bz2";
     sha256 = "sha256-DmjrJ5I2IcS8Enz85AQi0oz35HP+32IprmwyulxbfG0=";
   };
 
diff --git a/pkgs/by-name/ma/marst/package.nix b/pkgs/by-name/ma/marst/package.nix
index cd5697c92df1..0922e6182616 100644
--- a/pkgs/by-name/ma/marst/package.nix
+++ b/pkgs/by-name/ma/marst/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "2.8";
 
   src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    url = "mirror://gnu/marst/marst-${version}.tar.gz";
     hash = "sha256-139HA7C0S1C+V5CPnVVu5sO+3ZfWOMQpSdauyE+AcLo=";
   };
 
diff --git a/pkgs/by-name/me/mescc-tools/package.nix b/pkgs/by-name/me/mescc-tools/package.nix
index 4393171a448d..4da79b776a94 100644
--- a/pkgs/by-name/me/mescc-tools/package.nix
+++ b/pkgs/by-name/me/mescc-tools/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.7.0";
 
   src = fetchurl {
-    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://savannah/mescc-tools/mescc-tools-${finalAttrs.version}.tar.gz";
     hash = "sha256-toL3v1dvieVdCxxjjZ3i2b6yhVciaPWPq/TtFNm2V1w=";
   };
 
diff --git a/pkgs/by-name/mf/mfc465cncupswrapper/package.nix b/pkgs/by-name/mf/mfc465cncupswrapper/package.nix
index 3f327285b329..6bf6781b5381 100644
--- a/pkgs/by-name/mf/mfc465cncupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfc465cncupswrapper/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   version = "1.0.1-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf006134/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf006134/mfc465cncupswrapper-${version}.i386.deb";
     sha256 = "59a62ed3cf10f1565c08ace55832bd48bd5034f7067662870edf7ff3bf0cb76a";
   };
 
diff --git a/pkgs/by-name/mf/mfc465cnlpr/package.nix b/pkgs/by-name/mf/mfc465cnlpr/package.nix
index dc4841a2fb4a..e4930390fe4e 100644
--- a/pkgs/by-name/mf/mfc465cnlpr/package.nix
+++ b/pkgs/by-name/mf/mfc465cnlpr/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   version = "1.0.1-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf006132/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf006132/mfc465cnlpr-${version}.i386.deb";
     sha256 = "cfe0289510bf36bee6014286ea78b1ebc6bbb948dbfd3aee02f0664a7743f99b";
   };
 
diff --git a/pkgs/by-name/mf/mfc5890cncupswrapper/package.nix b/pkgs/by-name/mf/mfc5890cncupswrapper/package.nix
index 339fe7d9c3a5..fef348c476c3 100644
--- a/pkgs/by-name/mf/mfc5890cncupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfc5890cncupswrapper/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   version = "1.1.2-2";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf006170/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf006170/mfc5890cncupswrapper-${version}.i386.deb";
     hash = "sha256-UOCwzB09/a1/2rliY+hTrslSvO5ztVj51auisPx7OIQ=";
   };
 
diff --git a/pkgs/by-name/mf/mfc5890cnlpr/package.nix b/pkgs/by-name/mf/mfc5890cnlpr/package.nix
index 3a2afd6b4cd9..9fb3a3bd4480 100644
--- a/pkgs/by-name/mf/mfc5890cnlpr/package.nix
+++ b/pkgs/by-name/mf/mfc5890cnlpr/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   version = "1.1.2-2";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf006168/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf006168/mfc5890cnlpr-${version}.i386.deb";
     sha256 = "119h3s1p9pv83mrfv6cmxpc0v33xf8c9nw5clj9yafv3aizxy6dp";
   };
 
diff --git a/pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix b/pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix
index 002c36ca264d..574f75f4831f 100644
--- a/pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfc9140cdncupswrapper/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   version = "1.1.4-0";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf100407/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf100407/mfc9140cdncupswrapper-${version}.i386.deb";
     sha256 = "18aramgqgra1shdhsa75i0090hk9i267gvabildwsk52kq2b96c6";
   };
 
diff --git a/pkgs/by-name/mf/mfc9140cdnlpr/package.nix b/pkgs/by-name/mf/mfc9140cdnlpr/package.nix
index dccbf495f425..1908fcae9be3 100644
--- a/pkgs/by-name/mf/mfc9140cdnlpr/package.nix
+++ b/pkgs/by-name/mf/mfc9140cdnlpr/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   version = "1.1.2-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf100405/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf100405/mfc9140cdnlpr-${version}.i386.deb";
     sha256 = "1wqx8njrv078fc3vlq90qyrfg3cw9kr9m6f3qvfnkhq1f95fbslh";
   };
 
diff --git a/pkgs/by-name/mf/mfcl2720dwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl2720dwcupswrapper/package.nix
index 9538e5a4f367..ccc8caf03fcb 100644
--- a/pkgs/by-name/mf/mfcl2720dwcupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfcl2720dwcupswrapper/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "3.2.0-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf101802/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf101802/mfcl2720dwcupswrapper-${version}.i386.deb";
     sha256 = "6d131926ce22c51b1854d2b91e426cc7ecbf5d6dabd698ef51a417090e35c598";
   };
 
diff --git a/pkgs/by-name/mf/mfcl2720dwlpr/package.nix b/pkgs/by-name/mf/mfcl2720dwlpr/package.nix
index 3c69ca44469d..75155ec760ac 100644
--- a/pkgs/by-name/mf/mfcl2720dwlpr/package.nix
+++ b/pkgs/by-name/mf/mfcl2720dwlpr/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   version = "3.2.0-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf101801/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf101801/mfcl2720dwlpr-${version}.i386.deb";
     sha256 = "088217e9ad118ec1e7f3d3f8f60f3bd839fe2c7d7c1136b249e9ac648dc742af";
   };
 
diff --git a/pkgs/by-name/mf/mfcl2740dwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl2740dwcupswrapper/package.nix
index b8b9ff1d099c..6cfac7793f97 100644
--- a/pkgs/by-name/mf/mfcl2740dwcupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfcl2740dwcupswrapper/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "3.2.0-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf101726/${pname}-${version}.i386.deb";
+    url = "https://download.brother.com/welcome/dlf101726/mfcl2740dwcupswrapper-${version}.i386.deb";
     sha256 = "078453e19f20ab6c7fc4d63c3e09f162f3d1410c04c23a294b6ffbd720b35ffb";
   };
 
diff --git a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
index f18bec338f8a..572cd4a66ee4 100644
--- a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "1.4.0-0";
 
   src = fetchurl {
-    url = "http://download.brother.com/welcome/dlf103250/${pname}-${version}.i386.deb";
+    url = "http://download.brother.com/welcome/dlf103250/mfcl8690cdwcupswrapper-${version}.i386.deb";
     sha256 = "1bl9r8mmj4vnanwpfjqgq3c9lf2v46wp5k6r2n9iqprf7ldd1kb2";
   };
 
diff --git a/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix b/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
index bcdb8a2ce67b..5bba5ae2c277 100644
--- a/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
+++ b/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   version = "1.3.0-0";
 
   src = fetchurl {
-    url = "http://download.brother.com/welcome/dlf103241/${pname}-${version}.i386.deb";
+    url = "http://download.brother.com/welcome/dlf103241/mfcl8690cdwlpr-${version}.i386.deb";
     sha256 = "0x8zd4b1psmw1znp2ibncs37xm5mljcy9yza2rx8jm8lp0a3l85v";
   };
 
diff --git a/pkgs/by-name/mi/minissdpd/package.nix b/pkgs/by-name/mi/minissdpd/package.nix
index f356a6ebe867..59e193f473e9 100644
--- a/pkgs/by-name/mi/minissdpd/package.nix
+++ b/pkgs/by-name/mi/minissdpd/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     sha256 = "sha256-9MLepqRy4KXMncotxMH8NrpVOOrPjXk4JSkyUXJVRr0=";
-    url = "http://miniupnp.free.fr/files/download.php?file=${pname}-${version}.tar.gz";
+    url = "http://miniupnp.free.fr/files/download.php?file=minissdpd-${version}.tar.gz";
     name = "${pname}-${version}.tar.gz";
   };
 
diff --git a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
index 20058aa6a22d..cc47dec9f77f 100644
--- a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
+++ b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "20240407";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/mobile-broadband-provider-info/${version}/mobile-broadband-provider-info-${version}.tar.xz";
     hash = "sha256-ib/v8hX0v/jpw/8uwlJQ/bCA0R6b+lnG/HGYKsAcgUo=";
   };
 
diff --git a/pkgs/by-name/mo/monitorcontrol/package.nix b/pkgs/by-name/mo/monitorcontrol/package.nix
index ed51b73ada49..906f7c205371 100644
--- a/pkgs/by-name/mo/monitorcontrol/package.nix
+++ b/pkgs/by-name/mo/monitorcontrol/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "4.3.3";
 
   src = fetchurl {
-    url = "https://github.com/MonitorControl/${pname}/releases/download/v${version}/MonitorControl.${version}.dmg";
+    url = "https://github.com/MonitorControl/MonitorControl/releases/download/v${version}/MonitorControl.${version}.dmg";
     hash = "sha256-myx3adoU3FYYrs6LFRSiXtwSsoaujjQ/PYgAF/Xuk2g=";
   };
 
diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index d1c5887c17d3..0b423cb31517 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "http://ftp.mutt.org/pub/mutt/${pname}-${version}.tar.gz";
+    url = "http://ftp.mutt.org/pub/mutt/mutt-${version}.tar.gz";
     hash = "sha256-XV68QIQ/cVbV7eMOUAFnmKxzNkZ/etNH5xZRBRbMITA=";
   };
 
diff --git a/pkgs/by-name/my/mystem/package.nix b/pkgs/by-name/my/mystem/package.nix
index b7fa3f708609..4127dc134df6 100644
--- a/pkgs/by-name/my/mystem/package.nix
+++ b/pkgs/by-name/my/mystem/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "3.1";
 
   src = fetchurl {
-    url = "http://download.cdn.yandex.net/mystem/${pname}-${version}-linux-64bit.tar.gz";
+    url = "http://download.cdn.yandex.net/mystem/mystem-${version}-linux-64bit.tar.gz";
     sha256 = "0qha7jvkdmil3jiwrpsfhkqsbkqn9dzgx3ayxwjdmv73ikmg95j6";
   };
 
diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
index 6d043d70ea06..f205a2b6e358 100644
--- a/pkgs/by-name/na/nano/package.nix
+++ b/pkgs/by-name/na/nano/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   version = "8.7.1";
 
   src = fetchurl {
-    url = "mirror://gnu/nano/${pname}-${version}.tar.xz";
+    url = "mirror://gnu/nano/nano-${version}.tar.xz";
     hash = "sha256-dvDcskjy4vElHU7NIP0w+0AKNgo6N8bDQOClLC0c3t8=";
   };
 
diff --git a/pkgs/by-name/ne/neon/package.nix b/pkgs/by-name/ne/neon/package.nix
index ff8d50a0ddd3..deafc3b53caf 100644
--- a/pkgs/by-name/ne/neon/package.nix
+++ b/pkgs/by-name/ne/neon/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   pname = "neon";
 
   src = fetchurl {
-    url = "https://notroj.github.io/${pname}/${pname}-${version}.tar.gz";
+    url = "https://notroj.github.io/neon/neon-${version}.tar.gz";
     sha256 = "sha256-cMx/Ku694mOQbhhbJm4E4N6Ss45fTszL9h6LeRd8Lwc=";
   };
 
diff --git a/pkgs/by-name/ne/networkaudiod/package.nix b/pkgs/by-name/ne/networkaudiod/package.nix
index 731f8e23db57..2e9835b7fc84 100644
--- a/pkgs/by-name/ne/networkaudiod/package.nix
+++ b/pkgs/by-name/ne/networkaudiod/package.nix
@@ -17,11 +17,11 @@ stdenv.mkDerivation rec {
   src =
     {
       x86_64-linux = fetchurl {
-        url = "https://www.signalyst.eu/bins/naa/linux/buster/${pname}_${version}_amd64.deb";
+        url = "https://www.signalyst.eu/bins/naa/linux/buster/networkaudiod_${version}_amd64.deb";
         sha256 = "sha256-un5VcCnvCCS/KWtW991Rt9vz3flYilERmRNooEsKCkA=";
       };
       aarch64-linux = fetchurl {
-        url = "https://www.signalyst.eu/bins/naa/linux/buster/${pname}_${version}_arm64.deb";
+        url = "https://www.signalyst.eu/bins/naa/linux/buster/networkaudiod_${version}_arm64.deb";
         sha256 = "sha256-fjSCWX9VYhVJ43N2kSqd5gfTtDJ1UiH4j5PJ9I5Skag=";
       };
     }
diff --git a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
index 737d3ce60d61..38ced53daa4d 100644
--- a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
+++ b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   name = "${pname}${lib.optionalString withGnome "-gnome"}-${version}";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/NetworkManager-fortisslvpn/${lib.versions.majorMinor version}/NetworkManager-fortisslvpn-${version}.tar.xz";
     sha256 = "sFXiY0m1FrI1hXmKs+9XtDawFIAOkqiscyz8jnbF2vo=";
   };
 
diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
index 42df1b088fa8..e33cec4caf0b 100644
--- a/pkgs/by-name/ne/networkmanager-sstp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-sstp/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   name = "${pname}${lib.optionalString withGnome "-gnome"}-${version}";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/NetworkManager-sstp/${lib.versions.majorMinor version}/NetworkManager-sstp-${version}.tar.xz";
     sha256 = "sha256-zd+g86cZLyibLhYLal6XzUb9wFu7kHROp0KzRM95Qng=";
   };
 
diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
index 49c9f935a20f..2d1cc0e8488b 100644
--- a/pkgs/by-name/nm/nmh/package.nix
+++ b/pkgs/by-name/nm/nmh/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.8";
 
   src = fetchurl {
-    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://savannah/nmh/nmh-${finalAttrs.version}.tar.gz";
     hash = "sha256-Nmzgzj+URzAvVWcAkmnIuziC2AjzPu+shbo2fodchhU=";
   };
 
diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 915574ad1bcc..c9e1ba56336e 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -12,7 +12,7 @@ let
     # the package name. We also hardcode the host arch in the release name, but should upstream
     # provide more arches, we should use stdenv.hostPlatform to determine the arch and choose
     # source URL accordingly.
-    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${pname}-v${version}-x86_64.AppImage";
+    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/nuclear-v${version}-x86_64.AppImage";
     hash = "sha256-k3qGWPn+O4kazsrrZAYHIvSrrix9LNnnJgZGJqlJbJE=";
   };
 
diff --git a/pkgs/by-name/nu/nuweb/package.nix b/pkgs/by-name/nu/nuweb/package.nix
index f3ee25d8fa81..5433467bc55d 100644
--- a/pkgs/by-name/nu/nuweb/package.nix
+++ b/pkgs/by-name/nu/nuweb/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "1.62";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/nuweb/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/project/nuweb/nuweb-${version}.tar.gz";
     sha256 = "sha256-JVqPYkYPXBT0xLNWuW4DV6N6ZlKuBYQGT46frhnpU64=";
   };
 
diff --git a/pkgs/by-name/ol/oldsindhi/package.nix b/pkgs/by-name/ol/oldsindhi/package.nix
index c01d5b2393f1..ae0468f4adbd 100644
--- a/pkgs/by-name/ol/oldsindhi/package.nix
+++ b/pkgs/by-name/ol/oldsindhi/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "1.0";
 
   src = fetchurl {
-    url = "https://github.com/MihailJP/${pname}/releases/download/v${version}/OldSindhi-${version}.tar.xz";
+    url = "https://github.com/MihailJP/oldsindhi/releases/download/v${version}/OldSindhi-${version}.tar.xz";
     hash = "sha256-jOcl+mo6CJ9Lnn3nAUiXXHCJssovVgLoPrbGxj4uzQs=";
   };
 
diff --git a/pkgs/by-name/ol/oldstandard/package.nix b/pkgs/by-name/ol/oldstandard/package.nix
index 8b3b6cd02a2e..8f1612f473fa 100644
--- a/pkgs/by-name/ol/oldstandard/package.nix
+++ b/pkgs/by-name/ol/oldstandard/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "2.2";
 
   src = fetchzip {
-    url = "https://github.com/akryukov/oldstand/releases/download/v${version}/${pname}-${version}.otf.zip";
+    url = "https://github.com/akryukov/oldstand/releases/download/v${version}/oldstandard-${version}.otf.zip";
     stripRoot = false;
     hash = "sha256-cDB5KJm87DK+GczZ3Nmn4l5ejqViswVbwrJ9XbhEh8I=";
   };
diff --git a/pkgs/by-name/oo/ookla-speedtest/package.nix b/pkgs/by-name/oo/ookla-speedtest/package.nix
index ca3019ec8232..7287eec34262 100644
--- a/pkgs/by-name/oo/ookla-speedtest/package.nix
+++ b/pkgs/by-name/oo/ookla-speedtest/package.nix
@@ -12,23 +12,23 @@ let
 
   srcs = rec {
     x86_64-linux = fetchurl {
-      url = "https://install.speedtest.net/app/cli/${pname}-${version}-linux-x86_64.tgz";
+      url = "https://install.speedtest.net/app/cli/ookla-speedtest-${version}-linux-x86_64.tgz";
       sha256 = "sha256-VpBZbFT/m+1j+jcy+BigXbwtsZrTbtaPIcpfZNXP7rc=";
     };
     i686-linux = fetchurl {
-      url = "https://install.speedtest.net/app/cli/${pname}-${version}-linux-i386.tgz";
+      url = "https://install.speedtest.net/app/cli/ookla-speedtest-${version}-linux-i386.tgz";
       sha256 = "sha256-n/fhjbrn7g4DxmEIRFovts7qbIb2ZILhOS9ViBt3L+g=";
     };
     aarch64-linux = fetchurl {
-      url = "https://install.speedtest.net/app/cli/${pname}-${version}-linux-aarch64.tgz";
+      url = "https://install.speedtest.net/app/cli/ookla-speedtest-${version}-linux-aarch64.tgz";
       sha256 = "sha256-OVPSMdo3g+K/iQS23XJ2fFxuUz4WPTdC/QQ3r/pDG9M=";
     };
     armv7l-linux = fetchurl {
-      url = "https://install.speedtest.net/app/cli/${pname}-${version}-linux-armhf.tgz";
+      url = "https://install.speedtest.net/app/cli/ookla-speedtest-${version}-linux-armhf.tgz";
       sha256 = "sha256-5F/N672KGFVTU1Uz3QMtaxC8jGTu5BObEUe5wJg10I0=";
     };
     x86_64-darwin = fetchurl {
-      url = "https://install.speedtest.net/app/cli/${pname}-${version}-macosx-universal.tgz";
+      url = "https://install.speedtest.net/app/cli/ookla-speedtest-${version}-macosx-universal.tgz";
       sha256 = "sha256-yfgZIUnryI+GmZmM7Ksc4UQUQEWQfs5vU89Qh39N5m8=";
     };
     aarch64-darwin = x86_64-darwin;
diff --git a/pkgs/by-name/op/opengrok/package.nix b/pkgs/by-name/op/opengrok/package.nix
index d586801f8ba6..3d5a2d51cb02 100644
--- a/pkgs/by-name/op/opengrok/package.nix
+++ b/pkgs/by-name/op/opengrok/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   # binary distribution
   src = fetchurl {
-    url = "https://github.com/oracle/opengrok/releases/download/${version}/${pname}-${version}.tar.gz";
+    url = "https://github.com/oracle/opengrok/releases/download/${version}/opengrok-${version}.tar.gz";
     hash = "sha256-05Aw44JmTHyy6JRWPk5+gv5BDN/W1ci0ddjPfvww0zI=";
   };
 
diff --git a/pkgs/by-name/pa/partclone-utils/package.nix b/pkgs/by-name/pa/partclone-utils/package.nix
index d04aad2cc57e..31f18ef5ea84 100644
--- a/pkgs/by-name/pa/partclone-utils/package.nix
+++ b/pkgs/by-name/pa/partclone-utils/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.4.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/partclone-utils/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://sourceforge/partclone-utils/partclone-utils-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-HcmLT48mz9FmdO31Ti4uOT78tLEml4ezYWyp5fltkDA=";
   };
 
diff --git a/pkgs/by-name/pb/pbc/package.nix b/pkgs/by-name/pb/pbc/package.nix
index 5486ce69ac63..7f47b228d6ab 100644
--- a/pkgs/by-name/pb/pbc/package.nix
+++ b/pkgs/by-name/pb/pbc/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.0";
 
   src = fetchurl {
-    url = "https://crypto.stanford.edu/pbc/files/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "https://crypto.stanford.edu/pbc/files/pbc-${finalAttrs.version}.tar.gz";
     hash = "sha256-GCdaNnKDB3uv419EMgBJnjsZxKN1SVPaKhsvDWtZItw=";
   };
 
diff --git a/pkgs/by-name/pi/pika/package.nix b/pkgs/by-name/pi/pika/package.nix
index cb4c4907ebe0..d8a0f3543405 100644
--- a/pkgs/by-name/pi/pika/package.nix
+++ b/pkgs/by-name/pi/pika/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "0.0.12";
 
   src = fetchurl {
-    url = "https://github.com/superhighfives/${pname}/releases/download/${version}/Pika-${version}.dmg";
+    url = "https://github.com/superhighfives/pika/releases/download/${version}/Pika-${version}.dmg";
     sha256 = "sha256-hcP2bETEx9RQW43I9nvdRPi9lbWwKW6mhRx5H6RxhjM=";
   };
 
diff --git a/pkgs/by-name/pi/pixeluvo/package.nix b/pkgs/by-name/pi/pixeluvo/package.nix
index 56860a50ebd1..252e3f20559e 100644
--- a/pkgs/by-name/pi/pixeluvo/package.nix
+++ b/pkgs/by-name/pi/pixeluvo/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "1.6.0-2";
 
   src = fetchurl {
-    url = "http://www.pixeluvo.com/downloads/${pname}_${version}_amd64.deb";
+    url = "http://www.pixeluvo.com/downloads/pixeluvo_${version}_amd64.deb";
     sha256 = "sha256-QYSuD6o3kHg0DrFihYEcf9e3b8U1bu4Zf78+Akmm8yo=";
   };
 
diff --git a/pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix b/pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix
index 50c9505fe19e..ed6ca981df1c 100644
--- a/pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix
+++ b/pkgs/by-name/pi/pixinsight/libtensorflow-gpu.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.18.1";
 
   src = fetchurl {
-    url = "https://storage.googleapis.com/tensorflow/versions/${finalAttrs.version}/${finalAttrs.pname}-linux-x86_64.tar.gz";
+    url = "https://storage.googleapis.com/tensorflow/versions/${finalAttrs.version}/libtensorflow-gpu-linux-x86_64.tar.gz";
     hash = "sha256-9k7DA53E/hh9zzMhX0D6BZOZWwOoiNEi/tdYHONIFeU=";
   };
 
diff --git a/pkgs/by-name/po/postgrey/package.nix b/pkgs/by-name/po/postgrey/package.nix
index df7e770ce002..b36d086c92d0 100644
--- a/pkgs/by-name/po/postgrey/package.nix
+++ b/pkgs/by-name/po/postgrey/package.nix
@@ -32,7 +32,7 @@ runCommand "${pname}-${version}"
   {
     inherit pname version;
     src = fetchurl {
-      url = "https://postgrey.schweikert.ch/pub/${pname}-${version}.tar.gz";
+      url = "https://postgrey.schweikert.ch/pub/postgrey-${version}.tar.gz";
       sha256 = "1xx51xih4711vrvc6d57il9ccallbljj5zhgqdb07jzmz11rakgz";
     };
     meta = {
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 5f4bff2fcb04..982b529f3358 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   version = "2.3.4";
 
   src = fetchurl {
-    url = "https://github.com/premid/Linux/releases/download/v${version}/${pname}.tar.gz";
+    url = "https://github.com/premid/Linux/releases/download/v${version}/premid.tar.gz";
     sha256 = "sha256-ime6SCxm+fhMR2wagv1RItqwLjPxvJnVziW3DZafP50=";
   };
 
diff --git a/pkgs/by-name/ps/ps3netsrv/package.nix b/pkgs/by-name/ps/ps3netsrv/package.nix
index 7c12ded94862..e3d9bd0abbc9 100644
--- a/pkgs/by-name/ps/ps3netsrv/package.nix
+++ b/pkgs/by-name/ps/ps3netsrv/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "20220813";
 
   src = fetchzip {
-    url = "https://github.com/aldostools/webMAN-MOD/releases/download/${webManModVersion}/${pname}_${version}.zip";
+    url = "https://github.com/aldostools/webMAN-MOD/releases/download/${webManModVersion}/ps3netsrv_${version}.zip";
     hash = "sha256-ynFuCD+tp8E/DDdB/HU9BCmwKcmQy6NBx26MKnP4W0o=";
   };
 
diff --git a/pkgs/by-name/ps/pslib/package.nix b/pkgs/by-name/ps/pslib/package.nix
index 9cb615e223a6..47d33d41e97b 100644
--- a/pkgs/by-name/ps/pslib/package.nix
+++ b/pkgs/by-name/ps/pslib/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     name = "${pname}-snixource-${version}.tar.gz";
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/pslib/pslib-${version}.tar.gz";
     sha256 = "sha256-gaWNvBLuUUy0o+HWCOyG6KmzxDrYCY6PV3WbA/jjH64=";
   };
 
diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
index aa72ebd211ed..50cd54fab648 100644
--- a/pkgs/by-name/ra/rabbitmq-server/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # when updating, consider bumping elixir version in all-packages.nix
   src = fetchurl {
-    url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
+    url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/v${finalAttrs.version}/rabbitmq-server-${finalAttrs.version}.tar.xz";
     hash = "sha256-XIBsD1xmRF4me4byAtiDqInmQ4y5dxKSezc2tZuapLU=";
   };
 
diff --git a/pkgs/by-name/re/reiser4progs/package.nix b/pkgs/by-name/re/reiser4progs/package.nix
index 3337dfab47cd..1f89b515345c 100644
--- a/pkgs/by-name/re/reiser4progs/package.nix
+++ b/pkgs/by-name/re/reiser4progs/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "2.0.5";
 
   src = fetchurl {
-    url = "mirror://sourceforge/reiser4/reiser4-utils/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/reiser4/reiser4-utils/reiser4progs-${version}.tar.gz";
     sha256 = "sha256-DBR2C5h6ue4aqHmDG50jCLXe13DSWAYwfibrzTM+7Sw=";
   };
 
diff --git a/pkgs/by-name/ro/roam-research/common.nix b/pkgs/by-name/ro/roam-research/common.nix
index 97095a8eadea..5f90be1d0ae3 100644
--- a/pkgs/by-name/ro/roam-research/common.nix
+++ b/pkgs/by-name/ro/roam-research/common.nix
@@ -15,7 +15,7 @@ in
       hash = "sha256-fPtJAKfh65/dEryi0kdg+1hLfdvzBU87uS0y6eaaVy4=";
     };
     x86_64-linux = fetchurl {
-      url = "https://roam-electron-deploy.s3.us-east-2.amazonaws.com/${pname}_${version}_amd64.deb";
+      url = "https://roam-electron-deploy.s3.us-east-2.amazonaws.com/roam-research_${version}_amd64.deb";
       hash = "sha256-vpceynkr0/IOSqdmtVxKliSIJEGvLhczqgrsQyqPVIo=";
     };
   };
diff --git a/pkgs/by-name/ro/roccat-tools/package.nix b/pkgs/by-name/ro/roccat-tools/package.nix
index 52490fd76c06..247970ba48c5 100644
--- a/pkgs/by-name/ro/roccat-tools/package.nix
+++ b/pkgs/by-name/ro/roccat-tools/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   version = "5.9.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/roccat/${pname}-${version}.tar.bz2";
+    url = "mirror://sourceforge/roccat/roccat-tools-${version}.tar.bz2";
     sha256 = "sha256-6bgyr5l7FF1HzPjT5aJSL7xickHJ9jZ73Ulrx3+tQ1o=";
   };
 
diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
index 7eeef91b2f76..8f393f3f674e 100644
--- a/pkgs/by-name/ro/rott/package.nix
+++ b/pkgs/by-name/ro/rott/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   srcs = [
     (fetchurl {
-      url = "https://icculus.org/rott/releases/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+      url = "https://icculus.org/rott/releases/rott-${finalAttrs.version}.tar.gz";
       hash = "sha256-ECUW6MMS9rC79sYj4fAcv7vDFKzorf4fIB1HsVvZJ/8=";
     })
   ]
diff --git a/pkgs/by-name/ro/rounded-mgenplus/package.nix b/pkgs/by-name/ro/rounded-mgenplus/package.nix
index 0d3d6f55119f..f092239a3451 100644
--- a/pkgs/by-name/ro/rounded-mgenplus/package.nix
+++ b/pkgs/by-name/ro/rounded-mgenplus/package.nix
@@ -10,7 +10,7 @@ stdenvNoCC.mkDerivation rec {
   version = "20150602";
 
   src = fetchurl {
-    url = "https://osdn.jp/downloads/users/8/8598/${pname}-${version}.7z";
+    url = "https://osdn.jp/downloads/users/8/8598/rounded-mgenplus-${version}.7z";
     hash = "sha256-7OpnZJc9k5NiOPHAbtJGMQvsMg9j81DCvbfo0f7uJcw=";
   };
 
diff --git a/pkgs/by-name/ru/runit/package.nix b/pkgs/by-name/ru/runit/package.nix
index f4a5de244edd..2dab5da39519 100644
--- a/pkgs/by-name/ru/runit/package.nix
+++ b/pkgs/by-name/ru/runit/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = "2.2.0";
 
   src = fetchurl {
-    url = "http://smarden.org/runit/${pname}-${version}.tar.gz";
+    url = "http://smarden.org/runit/runit-${version}.tar.gz";
     sha256 = "sha256-le9NKGi5eMcXn+R5AeXFeOEc8nPSkr1iCL06fMsCkpA=";
   };
 
diff --git a/pkgs/by-name/rx/rxvt/package.nix b/pkgs/by-name/rx/rxvt/package.nix
index 409b3e4ffc45..439ee9225599 100644
--- a/pkgs/by-name/rx/rxvt/package.nix
+++ b/pkgs/by-name/rx/rxvt/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "2.7.10";
 
   src = fetchurl {
-    url = "mirror://sourceforge/rxvt/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/rxvt/rxvt-${version}.tar.gz";
     sha256 = "0jfl71gz3k7zh3kxdb8lxi06kajjnx7bq1rxjgk680l209jxask1";
   };
 
diff --git a/pkgs/by-name/se/serviio/package.nix b/pkgs/by-name/se/serviio/package.nix
index 28aee79715b8..b5ae895c012c 100644
--- a/pkgs/by-name/se/serviio/package.nix
+++ b/pkgs/by-name/se/serviio/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "2.4";
 
   src = fetchurl {
-    url = "http://download.serviio.org/releases/${pname}-${version}-linux.tar.gz";
+    url = "http://download.serviio.org/releases/serviio-${version}-linux.tar.gz";
     sha256 = "sha256-ssi2fKbAMizr5eLAMng+G25ui3v98zCNWzMg7uLgGas=";
   };
 
diff --git a/pkgs/by-name/si/sienna/package.nix b/pkgs/by-name/si/sienna/package.nix
index 00e2c2647ab4..b5271de0fcaf 100644
--- a/pkgs/by-name/si/sienna/package.nix
+++ b/pkgs/by-name/si/sienna/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "1.0d";
 
   src = fetchurl {
-    url = "https://github.com/SimonLarsen/${pname}/releases/download/v${version}/${pname}-${version}.love";
+    url = "https://github.com/SimonLarsen/sienna/releases/download/v${version}/sienna-${version}.love";
     sha256 = "sha256-1bFjhN7jL/PMYMJH1ete6uyHTYsTGgoP60sf/sJTLlU=";
   };
 
diff --git a/pkgs/by-name/sl/slang/package.nix b/pkgs/by-name/sl/slang/package.nix
index fe263b6b09ea..677daa8dcd8e 100644
--- a/pkgs/by-name/sl/slang/package.nix
+++ b/pkgs/by-name/sl/slang/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "2.3.3";
 
   src = fetchurl {
-    url = "https://www.jedsoft.org/releases/slang/${pname}-${version}.tar.bz2";
+    url = "https://www.jedsoft.org/releases/slang/slang-${version}.tar.bz2";
     sha256 = "sha256-+RRQVK4TGXPGEgjqgkhtXdEOPFza0jt8SgYXdDyPWhg=";
   };
 
diff --git a/pkgs/by-name/sp/spamassassin/package.nix b/pkgs/by-name/sp/spamassassin/package.nix
index e4f44f650320..d4e4fbd5ffbf 100644
--- a/pkgs/by-name/sp/spamassassin/package.nix
+++ b/pkgs/by-name/sp/spamassassin/package.nix
@@ -21,11 +21,11 @@ perlPackages.buildPerlPackage rec {
   rulesRev = "r1916528";
 
   src = fetchurl {
-    url = "mirror://apache/spamassassin/source/Mail-${pname}-${version}.tar.bz2";
+    url = "mirror://apache/spamassassin/source/Mail-SpamAssassin-${version}.tar.bz2";
     hash = "sha256-l3XtdVnoPsPmwD7bK+j/x/FcxAX7E+hcFI6wvxkXIag=";
   };
   defaultRulesSrc = fetchurl {
-    url = "mirror://apache/spamassassin/source/Mail-${pname}-rules-${version}.${rulesRev}.tgz";
+    url = "mirror://apache/spamassassin/source/Mail-SpamAssassin-rules-${version}.${rulesRev}.tgz";
     hash = "sha256-OB6t/H5RPl9zU4m3gXPeWvRx89Bv5quPEpY0pmRLS/Q=";
   };
 
diff --git a/pkgs/by-name/sr/sratom/package.nix b/pkgs/by-name/sr/sratom/package.nix
index 72e707f5ce34..5a2a972acda4 100644
--- a/pkgs/by-name/sr/sratom/package.nix
+++ b/pkgs/by-name/sr/sratom/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "https://download.drobilla.net/${pname}-${version}.tar.xz";
+    url = "https://download.drobilla.net/sratom-${version}.tar.xz";
     hash = "sha256-OCbpGGyrxDyl41n8w9gjgGAjL1+KIJC+XcmrOQ5bZHc=";
   };
 
diff --git a/pkgs/by-name/ss/sslmate-agent/package.nix b/pkgs/by-name/ss/sslmate-agent/package.nix
index 52226ca896d2..123c915f67c6 100644
--- a/pkgs/by-name/ss/sslmate-agent/package.nix
+++ b/pkgs/by-name/ss/sslmate-agent/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "1.99.11";
 
   src = fetchurl {
-    url = "https://packages.sslmate.com/debian/pool/sslmate2/s/sslmate-client/${pname}_${version}-1_amd64.deb";
+    url = "https://packages.sslmate.com/debian/pool/sslmate2/s/sslmate-client/sslmate-agent_${version}-1_amd64.deb";
     sha256 = "sha256-LBiZI0pGAFWnvTigEhtkhHq4FGdbYiMzjLheMuP0YTU=";
   };
 
diff --git a/pkgs/by-name/sw/swagger-codegen/package.nix b/pkgs/by-name/sw/swagger-codegen/package.nix
index 279e5627aecd..28eca3945ea1 100644
--- a/pkgs/by-name/sw/swagger-codegen/package.nix
+++ b/pkgs/by-name/sw/swagger-codegen/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://maven/io/swagger/${pname}-cli/${version}/${jarfilename}";
+    url = "mirror://maven/io/swagger/swagger-codegen-cli/${version}/${jarfilename}";
     sha256 = "sha256-rsoQFd5XTIcAz32jv2vv/OkqSSC3wCvxBeRbVJhZfLA=";
   };
 
diff --git a/pkgs/by-name/sw/swftools/package.nix b/pkgs/by-name/sw/swftools/package.nix
index 4f9b6a76d073..11e04dc4bb33 100644
--- a/pkgs/by-name/sw/swftools/package.nix
+++ b/pkgs/by-name/sw/swftools/package.nix
@@ -12,7 +12,7 @@ gccStdenv.mkDerivation rec {
   version = "0.9.2";
 
   src = fetchurl {
-    url = "http://www.swftools.org/${pname}-${version}.tar.gz";
+    url = "http://www.swftools.org/swftools-${version}.tar.gz";
     sha256 = "1w81dyi81019a6jmnm5z7fzarswng27lg1d4k4d5llxzqszr2s5z";
   };
 
diff --git a/pkgs/by-name/ti/tinyscheme/package.nix b/pkgs/by-name/ti/tinyscheme/package.nix
index f8404904fca0..03451ae61b1d 100644
--- a/pkgs/by-name/ti/tinyscheme/package.nix
+++ b/pkgs/by-name/ti/tinyscheme/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = "1.42";
 
   src = fetchurl {
-    url = "mirror://sourceforge/tinyscheme/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/tinyscheme/tinyscheme-${version}.tar.gz";
     sha256 = "sha256-F7Cxv/0i89SdWDPiKhILM5A50s/aC0bW/FHdLwG0B60=";
   };
 
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index 1388e616bf40..4ce2749e9b6a 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   src = fetchurl {
-    url = "https://hexler.net/pub/${pname}/${pname}-${version}-${suffix}.deb";
+    url = "https://hexler.net/pub/touchosc/touchosc-${version}-${suffix}.deb";
     hash =
       {
         aarch64-linux = "sha256-WHjtjxSLphODnYynKX5oYRirBWnv0wTh5mxCrw5DL3c=";
diff --git a/pkgs/by-name/tr/trino-cli/package.nix b/pkgs/by-name/tr/trino-cli/package.nix
index 6bf706c5207c..5d8b4985a185 100644
--- a/pkgs/by-name/tr/trino-cli/package.nix
+++ b/pkgs/by-name/tr/trino-cli/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   src = fetchurl {
-    url = "mirror://maven/io/trino/${pname}/${version}/${jarfilename}";
+    url = "mirror://maven/io/trino/trino-cli/${version}/${jarfilename}";
     sha256 = "sha256-/k6cf7VpzWdnOvoWIpRfYwjh5ZvbglQZNSuAiHZhdXs=";
   };
 
diff --git a/pkgs/by-name/un/unscd/package.nix b/pkgs/by-name/un/unscd/package.nix
index d0dc26fe72dd..21701959071e 100644
--- a/pkgs/by-name/un/unscd/package.nix
+++ b/pkgs/by-name/un/unscd/package.nix
@@ -25,19 +25,19 @@ stdenv.mkDerivation rec {
   patches = [
     # Patches from Debian that have not (yet) been included upstream, but are useful to us
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/u/${pname}/${version}-1/debian/patches/change_invalidate_request_info_output";
+      url = "https://sources.debian.org/data/main/u/unscd/${version}-1/debian/patches/change_invalidate_request_info_output";
       sha256 = "17whakazpisiq9nnw3zybaf7v3lqkww7n6jkx0igxv4z2r3mby6l";
     })
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/u/${pname}/${version}-1/debian/patches/support_large_numbers_in_config";
+      url = "https://sources.debian.org/data/main/u/unscd/${version}-1/debian/patches/support_large_numbers_in_config";
       sha256 = "0jrqb4cwclwirpqfb6cvnmiff3sm2jhxnjwxa7h0wx78sg0y3bpp";
     })
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/u/${pname}/${version}-1/debian/patches/no_debug_on_invalidate";
+      url = "https://sources.debian.org/data/main/u/unscd/${version}-1/debian/patches/no_debug_on_invalidate";
       sha256 = "0znwzb522zgikb0mm7awzpvvmy0wf5z7l3jgjlkdpgj0scxgz86w";
     })
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/u/${pname}/${version}-1/debian/patches/notify_systemd_about_successful_startup";
+      url = "https://sources.debian.org/data/main/u/unscd/${version}-1/debian/patches/notify_systemd_about_successful_startup";
       sha256 = "1ipwmbfwm65yisy74nig9960vxpjx683l3skgxfgssfx1jb9z2mc";
     })
 
diff --git a/pkgs/by-name/us/usb-modeswitch-data/package.nix b/pkgs/by-name/us/usb-modeswitch-data/package.nix
index 348ff4fa7fee..b58647523caf 100644
--- a/pkgs/by-name/us/usb-modeswitch-data/package.nix
+++ b/pkgs/by-name/us/usb-modeswitch-data/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "20251207";
 
   src = fetchurl {
-    url = "https://www.draisberghof.de/usb_modeswitch/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
+    url = "https://www.draisberghof.de/usb_modeswitch/usb-modeswitch-data-${finalAttrs.version}.tar.bz2";
     hash = "sha256-C7EtZK7l5GfDGvYaU/uCj/eqWcVKgsqF7u3kxWkL+mY=";
   };
 
diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 8c3a2ca3db1e..5c493a901f43 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "3.26.0";
 
   src = fetchurl {
-    url = "https://sourceware.org/pub/${pname}/${pname}-${version}.tar.bz2";
+    url = "https://sourceware.org/pub/valgrind/valgrind-${version}.tar.bz2";
     hash = "sha256-jVTHFwKRBvFkSq2vgCq5aS5T2T3QFcvRnnQZDrpha9c=";
   };
 
diff --git a/pkgs/by-name/va/vassal/package.nix b/pkgs/by-name/va/vassal/package.nix
index 98db09a80581..c7d1e3b96d28 100644
--- a/pkgs/by-name/va/vassal/package.nix
+++ b/pkgs/by-name/va/vassal/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "3.7.20";
 
   src = fetchzip {
-    url = "https://github.com/vassalengine/vassal/releases/download/${version}/${pname}-${version}-linux.tar.bz2";
+    url = "https://github.com/vassalengine/vassal/releases/download/${version}/VASSAL-${version}-linux.tar.bz2";
     sha256 = "sha256-aPJgZGRbP016w8riqIVOYnH90QvRs4hnsEdbCVJmLZc=";
   };
 
diff --git a/pkgs/by-name/vi/vial/package.nix b/pkgs/by-name/vi/vial/package.nix
index c33272e0c828..439ebd43db00 100644
--- a/pkgs/by-name/vi/vial/package.nix
+++ b/pkgs/by-name/vi/vial/package.nix
@@ -8,7 +8,7 @@ let
   pname = "Vial";
 
   src = fetchurl {
-    url = "https://github.com/vial-kb/vial-gui/releases/download/v${version}/${pname}-v${version}-x86_64.AppImage";
+    url = "https://github.com/vial-kb/vial-gui/releases/download/v${version}/Vial-v${version}-x86_64.AppImage";
     hash = "sha256-sN8i/MOPhaLZ4iJNKz/MdpRIGTZVV/G5qD7o+ID8dAM=";
   };
 
diff --git a/pkgs/by-name/x4/x42-plugins/package.nix b/pkgs/by-name/x4/x42-plugins/package.nix
index 02851f2ebffa..0b5e92b8902c 100644
--- a/pkgs/by-name/x4/x42-plugins/package.nix
+++ b/pkgs/by-name/x4/x42-plugins/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   version = "20260125";
 
   src = fetchurl {
-    url = "https://gareus.org/misc/x42-plugins/${pname}-${version}.tar.xz";
+    url = "https://gareus.org/misc/x42-plugins/x42-plugins-${version}.tar.xz";
     hash = "sha256-wcIShcFc91BVZQ1rz55+AN+7R5b0fClOzT1thXSz1ug=";
   };
 
diff --git a/pkgs/by-name/xf/xfce4-icon-theme/package.nix b/pkgs/by-name/xf/xfce4-icon-theme/package.nix
index 1f8e47c51021..2f749eda0b13 100644
--- a/pkgs/by-name/xf/xfce4-icon-theme/package.nix
+++ b/pkgs/by-name/xf/xfce4-icon-theme/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "4.4.3";
 
   src = fetchurl {
-    url = "mirror://xfce/src/art/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
+    url = "mirror://xfce/src/art/xfce4-icon-theme/${lib.versions.majorMinor version}/xfce4-icon-theme-${version}.tar.bz2";
     sha256 = "sha256-1HhmktVrilY/ZqXyYPHxOt4R6Gx4y8slqfml/EfPZvo=";
   };
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   dontDropIconThemeCache = true;
 
   passthru.updateScript = httpTwoLevelsUpdater {
-    url = "https://archive.xfce.org/src/art/${pname}";
+    url = "https://archive.xfce.org/src/art/xfce4-icon-theme";
   };
 
   meta = {
diff --git a/pkgs/by-name/xf/xfwm4-themes/package.nix b/pkgs/by-name/xf/xfwm4-themes/package.nix
index a16564522fef..a6d77966e0a7 100644
--- a/pkgs/by-name/xf/xfwm4-themes/package.nix
+++ b/pkgs/by-name/xf/xfwm4-themes/package.nix
@@ -10,12 +10,12 @@ stdenv.mkDerivation rec {
   version = "4.10.0";
 
   src = fetchurl {
-    url = "mirror://xfce/src/art/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
+    url = "mirror://xfce/src/art/xfwm4-themes/${lib.versions.majorMinor version}/xfwm4-themes-${version}.tar.bz2";
     sha256 = "sha256-MhTV8A6XA7XoyefDKH1gbe3scoXOtNXbMy6TraZv1XU=";
   };
 
   passthru.updateScript = httpTwoLevelsUpdater {
-    url = "https://archive.xfce.org/src/art/${pname}";
+    url = "https://archive.xfce.org/src/art/xfwm4-themes";
   };
 
   meta = {
diff --git a/pkgs/by-name/xv/xvidcore/package.nix b/pkgs/by-name/xv/xvidcore/package.nix
index 57e100c0b306..f31c7a96522a 100644
--- a/pkgs/by-name/xv/xvidcore/package.nix
+++ b/pkgs/by-name/xv/xvidcore/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.7";
 
   src = fetchurl {
-    url = "https://downloads.xvid.com/downloads/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
+    url = "https://downloads.xvid.com/downloads/xvidcore-${finalAttrs.version}.tar.bz2";
     hash = "sha256-ruqulS1Ns5UkmDmjvQOEHWhEhD9aT4TCcf+I96oaz/c=";
   };
 
diff --git a/pkgs/by-name/zd/zd1211fw/package.nix b/pkgs/by-name/zd/zd1211fw/package.nix
index cc5a9c776ab3..096378302204 100644
--- a/pkgs/by-name/zd/zd1211fw/package.nix
+++ b/pkgs/by-name/zd/zd1211fw/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "1.5";
 
   src = fetchurl {
-    url = "mirror://sourceforge/zd1211/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
+    url = "mirror://sourceforge/zd1211/zd1211-firmware-${finalAttrs.version}.tar.bz2";
     hash = "sha256-8R04ENf3KDOZf2NFhKWG3M7XGjU/llq/gQYuxDHQKxI=";
   };
 
