From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth: spinner theme not showing on boot
Date: Fri, 16 Oct 2026 13:26:23 +0000
Message-ID: <526076.c6216512015@nixpkgs.nixlore.dev>
In-Reply-To: <526076@nixpkgs.nixlore.dev>
References: <526076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526076#issuecomment-6216512015
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be the root cause of the not-working Plymouth, especially if you are using AMD GPUs:

https://gitlab.freedesktop.org/plymouth/plymouth/-/work_items/264
https://hansdegoede.dreamwidth.org/28552.html

TLDR: AMD GPU drivers are very big, and sometimes Plymouth timed out during GPU initialisation.

Fix

```
boot.kernelParams = [ "plymouth.use-simpledrm" ];
```
