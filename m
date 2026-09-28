From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.plasma-keyboard
Date: Mon, 28 Sep 2026 13:19:57 +0000
Message-ID: <566885.c5870689046@nixpkgs.nixlore.dev>
In-Reply-To: <566885@nixpkgs.nixlore.dev>
References: <566885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566885#issuecomment-5870689046
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

specifically `aspectRatio at line 57, column 5` in `./src/styles/breeze/style.qml`:

```qml
    // The value to multiply the height by to get the width
    readonly property real aspectRatio: {
        // Ratio to just fill the screen width
        const fillScreenWidth = Screen.width / targetKeyboardHeight;
        if (PlasmaKeyboardSettings.panelFillScreenWidth) {
            return fillScreenWidth;
        }

        const targetAspectRatio = 3.0; // Target width = 3 * height
        return Math.min(fillScreenWidth, targetAspectRatio);
    }
```
