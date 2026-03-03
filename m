From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 00:35:47 +0000
Message-ID: <495715.rc2875421922@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.4c5ed2cb103c@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.4c5ed2cb103c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2875421922
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linja-pi-pu-lukin/package.nix b/pkgs/by-name/li/linja-pi-pu-lukin/package.nix

After this change, the package now contains font files which it should not:

```text
/nix/store/halh2dlp4jc5q1xg04jq9gwn19b6dy9p-linja-pi-pu-lukin-0-unstable-2022-04-03/share/fonts/truetype/Quicksand-Medium.ttf
/nix/store/halh2dlp4jc5q1xg04jq9gwn19b6dy9p-linja-pi-pu-lukin-0-unstable-2022-04-03/share/fonts/truetype/Quicksand-Bold.ttf
```

These are used by the font author's webpage (https://jansa-tp.github.io/linja-pi-pu-lukin/) for Latin script text and should not be installed (yes this is a messy edge case). I would suggest just foregoing changing this package since it only installs one font file anyway, and the version bump is unnecessary as a result because the font file in question did not change since 2021-10-29.

Or just don't bump the version (but amend it with `0-unstable-`) and use installFonts however will make it just install the one font file.
