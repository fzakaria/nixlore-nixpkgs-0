From: "redbeardymcgee" <redbeardymcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Mon, 20 Oct 2025 13:06:58 +0000
Message-ID: <433058.c3421992526@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3421992526
X-GitHub-Login: redbeardymcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be very difficult to get valid `do` commands in my configuration. The following fails to execute.

```json
{
  "do": "${wayDisplaysBin} -s mode 'ASUSTek COMPUTER INC VG27AQ3A T6LMAV005817' 1920 1080 120",
  "undo": "${wayDisplaysBin} -s mode 'ASUSTek COMPUTER INC VG27AQ3A T6LMAV005817' 2560 1440 180"
}
```

But this modification runs fine.

```json
{
  "do": "sh -c \"${wayDisplaysBin} -d scale 'ASUSTek COMPUTER INC VG27AQ3A T6LMAV005817'\"",
  "undo": "sh -c \"${wayDisplaysBin} -s scale 'ASUSTek COMPUTER INC VG27AQ3A T6LMAV005817' 1.5\""
}
```

It is unclear what makes these behave differently.
