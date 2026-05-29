From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klipper-flash: support can bus flashing, support flashing avr mcus
Date: Fri, 29 May 2026 17:30:00 +0000
Message-ID: <524434.c4577987967@nixpkgs.nixlore.dev>
In-Reply-To: <524434@nixpkgs.nixlore.dev>
References: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434#issuecomment-4577987967
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripts do appear to work properly when merged on master now <3

Could you please add flash destination information to "board unsupported" message?
```nix
msg = let 
  dst = if flashDevice != null then flashDevice else "canbus iface:${canbusNetwork} uuid:${canbusDevice}";
in "Board config bla-bla-bla, flashing via ${dst}, is not supported bla-bla"
```
This would help to avoid confusion if one uses a compatible board with an incompatible destination.

And also please apply the patch to fix makeFlasher method)
