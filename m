From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: installed cliamp.desktop and icon
Date: Thu, 10 Sep 2026 16:29:46 +0000
Message-ID: <560675.c5622021996@nixpkgs.nixlore.dev>
In-Reply-To: <560675@nixpkgs.nixlore.dev>
References: <560675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560675#issuecomment-5622021996
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked in nixpkgs for how other packages do it, and it seems like there's a built in helper for this: `copyDesktopItems`. You add it to inputs, then do something like this:

```nix
nativeBuildInputs = [
  copyDesktopItems
];
```

This should remove the need for the manual `install` lines. I'll try to test a version of this without the linux check on macOS and report back.
