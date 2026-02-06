From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-with-extensions: Application Bundle for macOS is x64-only even on aarch64-darwin (Apple Silicon Mac)
Date: Fri, 06 Feb 2026 16:40:10 +0000
Message-ID: <487538.c3861417772@nixpkgs.nixlore.dev>
In-Reply-To: <487538@nixpkgs.nixlore.dev>
References: <487538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487538#issuecomment-3861417772
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `Visual Studio Code.app` is built with the "open with Rosetta" bit set and it shouldn't be. If you run "get info" on the app, you can uncheck the setting and it runs fine. (The binaries packaged inside the app bundle are indeed aarch64.)

~~I suspect a copy-paste error in the derivation that builds this.~~ Update: it's the Finder.


### Workaround

1. Find your built copy of vscode in /nix/store and open it:
```sh
❯ open /nix/store/ygnd2gidbm2s7c6kxqn2n1xgcck9h2rg-vscode-with-extensions-1.108.2
```
2. This opens in the Finder. Look in the `Applications` folder and see `Visual Studio Code.app`.
3. Now select "get info".
4. Notice that the "open in rosetta" box is checked. Un-check it.

The app will run without Rosetta.
