From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sip: make wheel ordering deterministic
Date: Mon, 19 Oct 2026 15:56:41 +0000
Message-ID: <575831.c6271428991@nixpkgs.nixlore.dev>
In-Reply-To: <575831@nixpkgs.nixlore.dev>
References: <575831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575831#issuecomment-6271428991
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```sh
disorderfs \
  --sort-dirents=yes \
  --reverse-dirents=no \
  --shuffle-dirents=no \
  --pad-blocks=0 \
  -o attr_timeout=0,entry_timeout=0,negative_timeout=0 \
  "$underlying" "$mountpoint"
```

For the reversed run, only --reverse-dirents=yes changed.
