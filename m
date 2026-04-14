From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: ebook-viewer and editor do not work
Date: Tue, 14 Apr 2026 00:30:56 +0000
Message-ID: <509646.c4240475608@nixpkgs.nixlore.dev>
In-Reply-To: <509646@nixpkgs.nixlore.dev>
References: <509646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509646#issuecomment-4240475608
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a note, I am able to open the ebook viewer on my own machine, with the following output in the command line.
```
Note 'webEngineArgs' are overridden by QTWEBENGINE_CHROMIUM_FLAGS
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'calibre-ebook-viewer'")
```
Edit: As to why the QTWEBENGINE_CHROMIUM_FLAGS appears, we wrap all the calibre programs with a wrapper which sets QTWEBENGINE_CHROMIUM_FLAGS to `--disable-gpu`. See below for details
https://github.com/NixOS/nixpkgs/blob/0f1ed4ec26232bfa9115f6ad99bba17267728aad/pkgs/by-name/ca/calibre/package.nix#L218-L231
