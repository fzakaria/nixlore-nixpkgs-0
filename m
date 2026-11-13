From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-{firmware,flash}: update simulator config
Date: Fri, 13 Nov 2026 20:40:13 +0000
Message-ID: <587826.patch.a732cc3d9a12@nixpkgs.nixlore.dev>
In-Reply-To: <587826@nixpkgs.nixlore.dev>
References: <587826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587826/commits/a732cc3d9a12d060797124b404434f12502be34a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable support for newly added Klipper simulator features and
drivers, including BMI160, CS1237, ADS131M0X, analog triggers,
and SOS filtering infrastructure.

Also refresh the generated simulator configuration ordering to
match upstream.
---
 pkgs/by-name/kl/klipper-firmware/simulator.cfg | 7 ++++++-
 pkgs/by-name/kl/klipper-flash/simulator.cfg    | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/klipper-firmware/simulator.cfg b/pkgs/by-name/kl/klipper-firmware/simulator.cfg
index adabf7f95afc..de470f27e82d 100644
--- a/pkgs/by-name/kl/klipper-firmware/simulator.cfg
+++ b/pkgs/by-name/kl/klipper-firmware/simulator.cfg
@@ -13,8 +13,8 @@ CONFIG_MACH_SIMU=y
 CONFIG_BOARD_DIRECTORY="simulator"
 CONFIG_CLOCK_FREQ=20000000
 CONFIG_SERIAL=y
-CONFIG_SIMULATOR_SELECT=y
 CONFIG_SERIAL_BAUD=250000
+CONFIG_SIMULATOR_SELECT=y
 CONFIG_USB_VENDOR_ID=0x1d50
 CONFIG_USB_DEVICE_ID=0x614e
 CONFIG_USB_SERIAL_NUMBER="12345"
@@ -30,11 +30,16 @@ CONFIG_WANT_ST7920=y
 CONFIG_WANT_HD44780=y
 CONFIG_WANT_ADXL345=y
 CONFIG_WANT_LIS2DW=y
+CONFIG_WANT_BMI160=y
 CONFIG_WANT_THERMOCOUPLE=y
 CONFIG_WANT_HX71X=y
+CONFIG_WANT_CS1237=y
+CONFIG_WANT_ADS131M0X=y
 CONFIG_WANT_ADS1220=y
 CONFIG_WANT_SENSOR_ANGLE=y
 CONFIG_NEED_SENSOR_BULK=y
+CONFIG_WANT_TRIGGER_ANALOG=y
+CONFIG_NEED_SOS_FILTER=y
 CONFIG_CANBUS_FREQUENCY=1000000
 CONFIG_INLINE_STEPPER_HACK=y
 CONFIG_HAVE_GPIO=y
diff --git a/pkgs/by-name/kl/klipper-flash/simulator.cfg b/pkgs/by-name/kl/klipper-flash/simulator.cfg
index adabf7f95afc..de470f27e82d 100644
--- a/pkgs/by-name/kl/klipper-flash/simulator.cfg
+++ b/pkgs/by-name/kl/klipper-flash/simulator.cfg
@@ -13,8 +13,8 @@ CONFIG_MACH_SIMU=y
 CONFIG_BOARD_DIRECTORY="simulator"
 CONFIG_CLOCK_FREQ=20000000
 CONFIG_SERIAL=y
-CONFIG_SIMULATOR_SELECT=y
 CONFIG_SERIAL_BAUD=250000
+CONFIG_SIMULATOR_SELECT=y
 CONFIG_USB_VENDOR_ID=0x1d50
 CONFIG_USB_DEVICE_ID=0x614e
 CONFIG_USB_SERIAL_NUMBER="12345"
@@ -30,11 +30,16 @@ CONFIG_WANT_ST7920=y
 CONFIG_WANT_HD44780=y
 CONFIG_WANT_ADXL345=y
 CONFIG_WANT_LIS2DW=y
+CONFIG_WANT_BMI160=y
 CONFIG_WANT_THERMOCOUPLE=y
 CONFIG_WANT_HX71X=y
+CONFIG_WANT_CS1237=y
+CONFIG_WANT_ADS131M0X=y
 CONFIG_WANT_ADS1220=y
 CONFIG_WANT_SENSOR_ANGLE=y
 CONFIG_NEED_SENSOR_BULK=y
+CONFIG_WANT_TRIGGER_ANALOG=y
+CONFIG_NEED_SOS_FILTER=y
 CONFIG_CANBUS_FREQUENCY=1000000
 CONFIG_INLINE_STEPPER_HACK=y
 CONFIG_HAVE_GPIO=y
