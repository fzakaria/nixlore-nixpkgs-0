From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_openrgb:_0.9_=E2=86=92_1.0rc2?=
Date: Thu, 08 Jan 2026 12:26:16 +0000
Message-ID: <477198.rc2672155383@nixpkgs.nixlore.dev>
In-Reply-To: <477198.rc2670056892@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev> <477198.rc2670056892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198#discussion_r2672155383
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -57,11 +67,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
>    qmakeFlags = [
> -    "QT_TOOL.lrelease.binary=${lib.getDev kdePackages.qttools}/bin/lrelease"
> +    "QT_TOOL.lrelease.binary=${lib.getDev qt6Packages.qttools}/bin/lrelease"
>    ];
>  
>    passthru.withPlugins =

I found that 1.0 has refactored how it loads plugins a little.

E.g. `OPENRGB_EXTRA_PLUGIN_DIRECTORY` is effectively replaced by `OPENRGB_SYSTEM_PLUGIN_DIRECTORY` which defaults to `$PREFIX/lib/openrgb/plugins`.

I decided to patch in a check for an environment variable, so that we can avoid recompiling in the `withPlugins` wrapper.

I also found in my testing that we no longer seem to need the "dedupe lib version" `for` loop, so I dropped that in the refactor.

With the latest push I can verify that `openrgb-with-all-plugins` runs and all plugins show in the GUI. The logs also show scanning the relevant directories:

Logs
```
8429  |Trace:   [PluginManager] Scanning user plugin directory: /home/matt/.config/OpenRGB/plugins/
8429  |Trace:   [PluginManager] Scanning system plugin directory: /nix/store/g9x41ndc6ywqlcn3nv74i8a8dbx4p8rk-openrgb-with-plugins-1.0rc2/lib/openrgb/plugins
8429  |Trace:   [PluginManager] Found plugin file libOpenRGBEffectsPlugin.so
8472  |Trace:   [PluginManager] Plugin /nix/store/g9x41ndc6ywqlcn3nv74i8a8dbx4p8rk-openrgb-with-plugins-1.0rc2/lib/openrgb/plugins/libOpenRGBEffectsPlugin.so has a compatible API version
8476  |Verbose: [PluginManager] Loaded plugin OpenRGB Effects Plugin
8481  |Trace:   [ResourceManager] Registered device list change callback.  Total callbacks registered: 2
8481  |Trace:   [ResourceManager] Registered detection progress callback.  Total callbacks registered: 2
8481  |Trace:   [PluginManager] Found plugin file libOpenRGBHardwareSyncPlugin.so
8485  |Trace:   [PluginManager] Plugin /nix/store/g9x41ndc6ywqlcn3nv74i8a8dbx4p8rk-openrgb-with-plugins-1.0rc2/lib/openrgb/plugins/libOpenRGBHardwareSyncPlugin.so has a compatible API version
8486  |Verbose: [PluginManager] Loaded plugin Hardware Sync
8498  |Trace:   [ResourceManager] Registered device list change callback.  Total callbacks registered: 3
8498  |Trace:   [ResourceManager] Registered device list change callback.  Total callbacks registered: 4
8498  |Trace:   [PluginManager] Scanning system plugin directory: /nix/store/k6hw9c4qsnb8bb4c1yy0ln4k2yky09zc-openrgb-1.0rc2/lib/openrgb/plugins
311164|Trace:   [ResourceManager] Unregistered device list change callback.  Total callbacks registered: 3
311164|Trace:   [ResourceManager] Unregistered detection progress callback.  Total callbacks registered: 1
311167|Trace:   [PluginManager] Plugin /nix/store/g9x41ndc6ywqlcn3nv74i8a8dbx4p8rk-openrgb-with-plugins-1.0rc2/lib/openrgb/plugins/libOpenRGBEffectsPlugin.so successfully unloaded
311167|Trace:   [ResourceManager] Unregistered device list change callback.  Total callbacks registered: 2
311167|Trace:   [ResourceManager] Unregistered device list change callback.  Total callbacks registered: 1
311167|Trace:   [PluginManager] Plugin /nix/store/g9x41ndc6ywqlcn3nv74i8a8dbx4p8rk-openrgb-with-plugins-1.0rc2/lib/openrgb/plugins/libOpenRGBHardwareSyncPlugin.so successfully unloaded
311167|Trace:   [PluginManager] Plugin /nix/store/g9x41ndc6ywqlcn3nv74i8a8dbx4p8rk-openrgb-with-plugins-1.0rc2/lib/openrgb/plugins/libOpenRGBEffectsPlugin.so was already unloaded
311167|Trace:   [PluginManager] Plugin /nix/store/g9x41ndc6ywqlcn3nv74i8a8dbx4p8rk-openrgb-with-plugins-1.0rc2/lib/openrgb/plugins/libOpenRGBHardwareSyncPlugin.so was already unloaded
```
