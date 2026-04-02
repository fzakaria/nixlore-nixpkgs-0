From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Thu, 02 Apr 2026 02:11:09 +0000
Message-ID: <505715.rc3025514702@nixpkgs.nixlore.dev>
In-Reply-To: <505715.rc3025482167@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.rc3025482167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3025514702
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/0002-replace-.extraLarge-with-.large-for-macOS-14-SDK.patch b/pkgs/by-name/al/alt-tab-macos/0002-replace-.extraLarge-with-.large-for-macOS-14-SDK.patch
> @@ -0,0 +1,35 @@
> [...]
> +@@ -137,7 +137,7 @@ class TilesView {
> +         searchField.sendsWholeSearchString = true
> +         searchField.bezelStyle = .roundedBezel
> +         if #available(macOS 26.0, *) {
> +-            searchField.controlSize = .extraLarge
> ++            searchField.controlSize = .large
> +         } else if #available(macOS 13.0, *) {
> +             searchField.controlSize = .large

`#available / @available` are runtime checks and `.extraLarge` and `NSGlassEffectView` don't exist in SDK 14 headers
