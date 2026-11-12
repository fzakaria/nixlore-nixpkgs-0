From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 07:38:18 +0000
Message-ID: <586342.rc4547609126@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542554621@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542554621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547609126
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -33,33 +43,44 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +      "$out/share/icons/hicolor/scalable/apps/veusz.svg"
> +    install -Dm444 support/veusz.xml \
> +      "$out/share/mime/packages/veusz.xml"
> +    install -Dm444 support/veusz.appdata.xml \
> +      "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml"
> +    substituteInPlace "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml" \
> +      --replace-fail '<launchable type="desktop-id">Veusz.desktop</launchable>' \
> +      '<launchable type="desktop-id">veusz.desktop</launchable>'

Your suggested destination is uppercase `Veusz.desktop`, matching the original AppStream entry.

But Veusz itself [calls](https://github.com/veusz/veusz/blob/master/veusz/veusz_main.py#L168):
```python
   QGuiApplication.setDesktopFileName("veusz")
```
[Qt documents](https://doc.qt.io/qt-6/qguiapplication.html#desktopFileName-prop) that this value identifies the installed desktop filename, without the extension. Meanwhile, AppStream’s `<launchable>` [identifies](https://www.freedesktop.org/software/appstream/docs/chap-Metadata.html#tag-launchable) that desktop entry for application discovery and launching.

With the mismatch between name passed to `setDesktopFileName` and file basename we have:
```
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'veusz'")
```Therefore, I lean towards installing upstream’s desktop file, while still keeping the metainfo correction.

We could just patch that line though, as it's an upstream ~~bug~~ mismatch.
