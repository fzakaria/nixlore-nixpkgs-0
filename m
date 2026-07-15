From: "anntnzrb" <anntnzrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yashiki: 0.14.0 -> 0.15.2, add Br1ght0ne to maintainers
Date: Wed, 15 Jul 2026 05:32:26 +0000
Message-ID: <541298.r4701163178@nixpkgs.nixlore.dev>
In-Reply-To: <541298@nixpkgs.nixlore.dev>
References: <541298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541298#pullrequestreview-4701163178
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the update and for volunteering to co-maintain yashiki — I’m happy to add you as a maintainer.

I reproduced a build failure from the current PR head (`75d3c502a9`) on `aarch64-darwin` using:
```console
nix build --no-link -f . yashiki
```
The Rust tests pass, but `postInstall` fails because yashiki 0.15.2’s `Info.plist.template` already sets `CFBundleExecutable` to `yashiki`, while the package still tries to replace `yashiki-launcher` using `--replace-fail`:
```text
pattern \\<string\\>yashiki-launcher\\</string\\> doesn’t match anything
```
Could you remove that obsolete replacement and confirm the complete Nix derivation builds successfully?
