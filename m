From: "dubhater" <dubhater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtw88: makes the whole system unstable
Date: Sun, 17 Aug 2025 14:08:41 +0000
Message-ID: <434356.c3194410573@nixpkgs.nixlore.dev>
In-Reply-To: <434356@nixpkgs.nixlore.dev>
References: <434356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434356#issuecomment-3194410573
X-GitHub-Login: dubhater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it help?

```diff
diff --git a/led.c b/led.c
index 7f9ace351a5b..4cc62e49d167 100644
--- a/led.c
+++ b/led.c
@@ -6,8 +6,8 @@
 #include "debug.h"
 #include "led.h"
 
-static void rtw_led_set(struct led_classdev *led,
-                       enum led_brightness brightness)
+static int rtw_led_set(struct led_classdev *led,
+                      enum led_brightness brightness)
 {
        struct rtw_dev *rtwdev = container_of(led, struct rtw_dev, led_cdev);
 
@@ -16,12 +16,6 @@ static void rtw_led_set(struct led_classdev *led,
        rtwdev->chip->ops->led_set(led, brightness);
 
        mutex_unlock(&rtwdev->mutex);
-}
-
-static int rtw_led_set_blocking(struct led_classdev *led,
-                               enum led_brightness brightness)
-{
-       rtw_led_set(led, brightness);
 
        return 0;
 }
@@ -46,10 +40,7 @@ void rtw_led_init(struct rtw_dev *rtwdev)
        if (!rtwdev->chip->ops->led_set)
                return;
 
-       if (rtw_hci_type(rtwdev) == RTW_HCI_TYPE_PCIE)
-               led->brightness_set = rtw_led_set;
-       else
-               led->brightness_set_blocking = rtw_led_set_blocking;
+       led->brightness_set_blocking = rtw_led_set;
 
        snprintf(rtwdev->led_name, sizeof(rtwdev->led_name),
                 "rtw88-%s", dev_name(rtwdev->dev));
```
