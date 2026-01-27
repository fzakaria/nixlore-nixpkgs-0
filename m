From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/samba: Failed to smbc_opendir: Permission denied
Date: Tue, 27 Jan 2026 16:20:48 +0000
Message-ID: <484415.c3806138521@nixpkgs.nixlore.dev>
In-Reply-To: <484415@nixpkgs.nixlore.dev>
References: <484415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484415#issuecomment-3806138521
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your answer. But I found a (the?) solution: after realizing that I could log in via:
```
mount -t cifs -o username=myname,domain=somedomain.myuniv.fr //stockage.myuniv.fr/scan/myname /tmp/foo
```
I tried to see how to specify the domain in Dolphin. This can be done in multiple ways https://superuser.com/questions/145390/entering-domain-information-when-connecting-to-samba-share-in-dolphin, notably by setting as user `somedomain.myuniv.fr\myname`. Now the problem is solved! That being said, I don't know why on the non-nixos system this was not mandatory… Maybe they configured a different default domain systemwide? Any idea how to check this? I'll close in the meantime, and reopen if I find an explanation for this.
