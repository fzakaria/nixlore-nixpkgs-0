From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SunVox: Fix hash, update archive URL
Date: Sun, 31 Aug 2025 21:04:42 +0000
Message-ID: <438979.r3171789372@nixpkgs.nixlore.dev>
In-Reply-To: <438979@nixpkgs.nixlore.dev>
References: <438979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438979#pullrequestreview-3171789372
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs. :)

The hash change itself looks okay to me, there's only some doc changes in the download.

  Diff
```diff
↪ env LANG=C diff -ruN sunvox-old sunvox-new/
diff -ruN "sunvox-old/sunvox/macos/installing on macOS (ru).txt" "sunvox-new/sunvox/macos/installing on macOS (ru).txt"
--- "sunvox-old/sunvox/macos/installing on macOS (ru).txt"	2020-05-20 06:54:55.000000000 +0200
+++ "sunvox-new/sunvox/macos/installing on macOS (ru).txt"	1970-01-01 01:00:00.000000000 +0100
@@ -1,2 +0,0 @@
-Пожалуйста, прочтите эту инструкцию:
-https://warmplace.ru/forum/viewtopic.php?f=3&t=4461
\ No newline at end of file
diff -ruN "sunvox-old/sunvox/macos/installing on macOS.txt" "sunvox-new/sunvox/macos/installing on macOS.txt"
--- "sunvox-old/sunvox/macos/installing on macOS.txt"	2020-05-20 06:54:25.000000000 +0200
+++ "sunvox-new/sunvox/macos/installing on macOS.txt"	2025-08-29 09:22:06.000000000 +0200
@@ -1,2 +1,5 @@
 Please read this instruction:
-https://warmplace.ru/forum/viewtopic.php?f=3&t=4399
\ No newline at end of file
+https://warmplace.ru/appinstall/macos.php
+
+Пожалуйста, прочтите эту инструкцию:
+https://warmplace.ru/appinstall/macos_ru.php
```
Can you please take a new snapshot of the download URL on the [Web Archive](https://web.archive.org/) and update the second URL in the `urls` list accordingly? This upstream removes older downloads, so when a new version gets released, there would no longer be any working URL for downloading this one.

Please also adjust the commit title to `sunvox: Fix hash, update archive URL` once you're done. It won't really matter for this package because unfree software doesn't get tested, but CI automation expects a formatting of `packageAttribute: whatever` for starting build tests.
