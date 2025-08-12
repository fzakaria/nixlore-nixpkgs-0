From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.deviceTree: mention nixos-hardware for a better raspberrypi implementation
Date: Tue, 12 Aug 2025 06:42:19 +0000
Message-ID: <432917.c3177915670@nixpkgs.nixlore.dev>
In-Reply-To: <432917@nixpkgs.nixlore.dev>
References: <432917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432917#issuecomment-3177915670
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A LLM told me to grab the `.dts` file from [upstream](https://github.com/raspberrypi/linux/tree/rpi-6.12.y/arch/arm/boot/dts/overlays), and permanently change the parameter there. Here's an example diff for [`allo-piano-dac-plus-pcm512x-audio-overlay.dts`](https://github.com/raspberrypi/linux/blob/rpi-6.12.y/arch/arm/boot/dts/overlays/allo-piano-dac-plus-pcm512x-audio-overlay.dts):
```diff
diff --git a/allo-piano-dac-plus-pcm512x-audio.dts b/allo-piano-dac-plus-pcm512x-audio.dts
index d17c9c1..4a7b667 100644
--- a/allo-piano-dac-plus-pcm512x-audio.dts
+++ b/allo-piano-dac-plus-pcm512x-audio.dts
@@ -44,6 +44,7 @@
 			i2s-controller = <&i2s_clk_producer>;
 			mute1-gpios = <&gpio 6 1>;
 			mute2-gpios = <&gpio 25 1>;
+			allo,glb_mclk;  // Added this line to permanently enable glb_mclk
 			status = "okay";
 		};
 	};
@@ -51,7 +52,6 @@
 	__overrides__ {
 		24db_digital_gain =
 			<&piano_dac>,"allo,24db_digital_gain?";
-		glb_mclk =
-			<&piano_dac>,"allo,glb_mclk?";
+		// Removed glb_mclk from overrides since it's now permanently enabled
 	};
 };
```
Unfortunately I was incapable of verifying it works due to [this issue](https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-2525370849).
