From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware regression: MediaTek mt7921e WiFi broken
Date: Fri, 10 Oct 2025 14:49:53 +0000
Message-ID: <444538.c3390581585@nixpkgs.nixlore.dev>
In-Reply-To: <444538@nixpkgs.nixlore.dev>
References: <444538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444538#issuecomment-3390581585
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
     binfmt.emulatedSystems = [ "aarch64-linux" ];
+    kernelPatches = [
+      {
+        name = "mediatek-wifi-fix";
+        patch = pkgs.fetchpatch {
+          name = "mediatek-wifi-fix";
+          url = "https://lore.kernel.org/linux-mediatek/20251009020158.1923429-1-mingyen.hsieh@mediatek.com/raw";
+          hash = "sha256-BhtGp4YliIIhrqkS09RQfZytKhQwDR3DXM8d7SCJw54=";
+        };
+      }
+    ];
     kernelPackages = pkgs.linuxPackages_zfs_zen4.extend (final: prev: {
```

Am I stupid & missing something? This patch built (`6.12.51`), but didn’t help.
