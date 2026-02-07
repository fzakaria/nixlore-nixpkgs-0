From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 19:24:27 +0000
Message-ID: <487045.c3865137152@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3865137152
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see.
I can broil it down to the point where there would be no scripts in the `steam.nix`, but still snippets like
```nix
// (lib.optionalAttrs cfg.millennium.enable {
  OPENSSL_CONF = "/dev/null";
  STEAM_RUNTIME_LOGGER = "0";
  MILLENNIUM_RUNTIME_PATH = "${pkgs.millennium}/lib/libmillennium_x86.so";
})
```
or
```nix
millenniumLibs = lib.optionals cfg.millennium.enable [
  pkgs.millennium
  libPkgs.openssl
];
```
is that fine?

Otherwise the user would have to manually add the packages, right?
