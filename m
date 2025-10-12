From: "redbeardymcgee" <redbeardymcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Sun, 12 Oct 2025 21:37:43 +0000
Message-ID: <433058.c3395385333@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3395385333
X-GitHub-Login: redbeardymcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further review, I'm not sure that type would work either. This particular key-value pair is very special, I think. The LHS is a key like all the rest, but the RHS is a JSON array of JSON objects. Here is a working example that at least *parses* correctly, so sunshine doesn't dump core on launch. Of course, this means no useful type-checking as well as being a pain to format because formatters don't really touch string values.

```nix
global_prep_cmd = ''
    [
      {
        "do": "riverctl focus-output 'ASUSTek COMPUTER INC VG27AQ3A T6LMAV005817'"
      },
      {
        "do": "riverctl set-focused-tags 256",
        "undo": "riverctl set-focused-tags 1"
      },
      {
        "do": "steam"
      }
    ]
'';
```
