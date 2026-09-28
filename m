From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.6.0
Date: Mon, 28 Sep 2026 06:43:11 +0000
Message-ID: <450661.c5864846380@nixpkgs.nixlore.dev>
In-Reply-To: <450661@nixpkgs.nixlore.dev>
References: <450661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450661#issuecomment-5864846380
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing some debugging on aarch64-darwin and aarch64-linux, I managed to get superfile building without skipping any tests. I just added the following to preCheck:

```
preCheck = ''
    mkdir -p $HOME/.local/share/superfile

    # TestLayout expects at least one entry
    touch "$HOME/test-file"

    # TestFileDelete/Move_to_trash needs .Trash available
    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
      mkdir -p "$HOME/.Trash"
    ''}
  '';
```

Here is the complete package.nix I used: https://gist.github.com/iedame/d1a8a0a2b2b2f411fb7d95ef1b10aeee

I'd try that with nixpkgs-review-gha and then skip any remaining stubborn flaky tests. However I tested building multiple times and I didn't get any build errors on both systems...
