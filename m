From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezer-desktop: init at 7.1.100
Date: Fri, 20 Feb 2026 20:07:30 +0000
Message-ID: <488329.c3936884933@nixpkgs.nixlore.dev>
In-Reply-To: <488329@nixpkgs.nixlore.dev>
References: <488329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488329#issuecomment-3936884933
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may be able to mess with argv0 to get it to work, another option is unpacking the asar and patching the `getAppIcon` function to be harcoded to the icon path. 

Something like:
```js
  function getAppIcon(app) {
    let appIcon = "";
    switch (getPlatformName()) {
      case PLATFORM.WINDOWS:
        appIcon = "win/systray.png";
        break;
      case PLATFORM.DARWIN:
        appIcon = "mac/trayTemplate.png";
        break;
      case PLATFORM.LINUX:
        appIcon = "linux/systray.png";
    }
    return external_path_default().join(
      isDev(app)
        ? external_path_default().join(app.getAppPath(), "resources")
        : process.resourcesPath,
      appIcon
    );
  }
```
-> 
```js
  function getAppIcon(app) {
    let appIcon = "";
    switch (getPlatformName()) {
      case PLATFORM.WINDOWS:
        appIcon = "win/systray.png";
        break;
      case PLATFORM.DARWIN:
        appIcon = "mac/trayTemplate.png";
        break;
      case PLATFORM.LINUX:
        appIcon = "linux/systray.png";
    }
    return "$out/path/to/icon"
    );
  }
```
