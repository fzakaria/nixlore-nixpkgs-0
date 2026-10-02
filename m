From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal iso doesn't appear to work in bhyve
Date: Fri, 02 Oct 2026 14:38:41 +0000
Message-ID: <569320.c5954809344@nixpkgs.nixlore.dev>
In-Reply-To: <569320@nixpkgs.nixlore.dev>
References: <569320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569320#issuecomment-5954809344
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently ran into this exact same issue. My work-around was to no longer use the ISO as a CD but as a hard drive. So I went from:

```
-s 4,ahci-cd,/path/to/my/image.iso
```

to:

```
-s 4,ahci-hd,/path/to/my/image.iso
```

(That "4" being the PCI slot, so naturally use whatever one doesn't conflict with any of the other virtual PCI devices you're attaching. I think you're using vm-bhyve, so I'm not exactly sure how to translate the above change into vm-bhyve. My snippet is for the bhyve command directly.)

I didn't investigate further so I don't know if this is a bug in nixpkgs, a bug in bhyve, or intended behavior dropping support for bootable CDs since they've been pretty extensively replaced by flash drives 🤷
