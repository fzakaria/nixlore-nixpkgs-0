From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezer-desktop: init at 7.1.100
Date: Fri, 20 Feb 2026 13:00:04 +0000
Message-ID: <488329.c3934301597@nixpkgs.nixlore.dev>
In-Reply-To: <488329@nixpkgs.nixlore.dev>
References: <488329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488329#issuecomment-3934301597
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, I am someone working on Electron packaging within Nixpkgs. I have some PRs open for automating some of this. But basically:
>
> 1. Most of your buildInputs can be removed
> 2. Just write something like `cp resources{,.pak} "$out/share/deezer-desktop"`
> 3. Then have Nixpkgs Electron call it. Something like:
>
> ```shell
> makeWrapper "${lib.getExe electron}" "$out/bin/deezer-desktop" \
>   --inherit-argv0 \
>   --add-flag "$out/share/deezer-desktop/resources/app.asar" \
>   --set-default ELECTRON_FORCE_IS_PACKAGED 1
> ```
>
> then still copy the desktop file and icons as appropriate.
>
> This means that your application will receive Electron security patches when the occur, not just whenever this package updates. It is then likely you won't need most or all your `buildInputs`.

Hi @RossSmyth ,

Good idea thank you for the suggestion.

I did the modifications you proposed, it simplifies a lot, but I have now a problem when the application is starting. The official Electron cannot load the `systray.png` icon because the resources path is defined to itself and not to mine.
```bash
❯ deezer-desktop
13:47:27.399 › Init App
(node:138859) UnhandledPromiseRejectionWarning: Error: Failed to load image from path '/nix/store/6ppl38w30hiygnhzkxagm6yrw9jdl15x-electron-unwrapped-38.7.2/libexec/electron/resources/linux/systray.png'
    at TrayService.init (/nix/store/ffxw5dysivcsw0y18fysxl255rkjyjdq-deezer-desktop-7.1.70/share/deezer-desktop/resources/app.asar/build/main.js:2246:25)
    at Object.<anonymous> (/nix/store/ffxw5dysivcsw0y18fysxl255rkjyjdq-deezer-desktop-7.1.70/share/deezer-desktop/resources/app.asar/build/main.js:2934:25)
    at Generator.next (<anonymous>)
    at fulfilled (/nix/store/ffxw5dysivcsw0y18fysxl255rkjyjdq-deezer-desktop-7.1.70/share/deezer-desktop/resources/app.asar/build/main.js:2836:26)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:138859) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
^C
```
Do you have ideas to solve that ?

Due to the Deezer license, we are not really allowed to modify the app.asar...

I drafted this PR until we resolve this.
