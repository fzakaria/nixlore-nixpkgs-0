From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chatterino7
Date: Thu, 17 Jul 2025 20:41:51 +0000
Message-ID: <426154.c3085410431@nixpkgs.nixlore.dev>
In-Reply-To: <426154@nixpkgs.nixlore.dev>
References: <426154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426154#issuecomment-3085410431
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be fixed by next staging merge: https://github.com/NixOS/nixpkgs/pull/425387
In the meantime disabling avif support is a workaround:
```nix
(chatterino7.overrideAttrs (prev: {
  buildInputs = lib.remove pkgs.libavif prev.buildInputs;
}))
```
