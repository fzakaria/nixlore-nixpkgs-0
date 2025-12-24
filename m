From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: wrapGApps
Date: Wed, 24 Dec 2025 07:48:32 +0000
Message-ID: <472540.c3688979052@nixpkgs.nixlore.dev>
In-Reply-To: <472540@nixpkgs.nixlore.dev>
References: <472540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472540#issuecomment-3688979052
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not fix the issue in #467783 for me.
```
FreeCAD 1.0.2, Libs: 1.0.2RUnknown
(C) 2001-2025 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

(qt.qpa.services) Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'org.freecad.FreeCAD'")
The `.FCStd#` backup format is deprecated and may be removed in future versions.
To update, check the 'Preferences->General->Document->Use date and FCBak extension' option.

(freecad:1351753): GLib-GIO-ERROR **: 02:45:20.600: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  freecad
```
Oddly, adding `wrapGAppsHook3` to `nativeBuildInputs` like [here](https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3621306981) does fix the issue.
