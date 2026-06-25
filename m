From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Thu, 25 Jun 2026 00:15:27 +0000
Message-ID: <524417.c4794704966@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-4794704966
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks huge, really huge. I don't use any extensions to passage, so I don't really want to maintain complicated infrastructure around them.

Some notes:

 - You already can trivially achieve ability to use different age implementations that might differ in naming such as rage.

```
passage.override {
  age = writeShellScriptBin "my-age-shim" ''
  '';
}
```

- Currently, `passage` derivation calculates `extraPath` according to its logic. I am fine with making it a function parameter, so you can override it. https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pa/passage/package.nix#L42

- Also, I second the motion to share extensions between pass and passage.
