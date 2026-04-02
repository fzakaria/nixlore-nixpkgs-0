From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Thu, 02 Apr 2026 01:32:08 +0000
Message-ID: <505715.rc3025432146@nixpkgs.nixlore.dev>
In-Reply-To: <505715@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3025432146
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/0001-remove-trailing-commas-for-Swift-5.10-compatibility.patch b/pkgs/by-name/al/alt-tab-macos/0001-remove-trailing-commas-for-Swift-5.10-compatibility.patch
> @@ -0,0 +1,22 @@
> [...]
> +--- a/src/ui/permission-window/PermissionsWindow.swift
> ++++ b/src/ui/permission-window/PermissionsWindow.swift
> +@@ -55,7 +55,7 @@ class PermissionsWindow: NSWindow {
> +             NSLocalizedString("Accessibility", comment: ""),
> +             NSLocalizedString("This permission is needed to focus windows after you release the shortcut", comment: ""),
> +             NSLocalizedString("Open Accessibility Settings…", comment: ""),
> +-            "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility",
> ++            "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"

NITPICK: for a simple patch, using `substituteInPlace` in the `postPatch` hook could be easier to maintain
