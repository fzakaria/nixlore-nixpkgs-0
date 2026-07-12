From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Sun, 12 Jul 2026 22:13:32 +0000
Message-ID: <525919.c4952977097@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4952977097
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also not a gdm expert, but before manually touching /etc/passwd, I made a copy of its contents (maybe they'd also be somewhere in a old derivation?) and check that there are no files owned by those uids:

```
find / -uid 60580 -o -uid 60581 -o -uid 60582 > /tmp/foundfiles
```

Not sure if that's enough, but it was safe enough for me
