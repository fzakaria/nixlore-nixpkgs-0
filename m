From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-sensor-proxy: use unused libqmi
Date: Thu, 27 Nov 2025 18:15:20 +0000
Message-ID: <465695.patch.3f0b4ec08d99@nixpkgs.nixlore.dev>
In-Reply-To: <465695@nixpkgs.nixlore.dev>
References: <465695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465695/commits/3f0b4ec08d99cbfb7aeae8d5030c665e760afcc3
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-sensor-proxy/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ii/iio-sensor-proxy/package.nix b/pkgs/by-name/ii/iio-sensor-proxy/package.nix
index 723b8f065d1f..59ee107cea9d 100644
--- a/pkgs/by-name/ii/iio-sensor-proxy/package.nix
+++ b/pkgs/by-name/ii/iio-sensor-proxy/package.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  propagatedBuildInputs = [
+    libqmi
+  ];
+
   buildInputs = [
     libgudev
     systemd
