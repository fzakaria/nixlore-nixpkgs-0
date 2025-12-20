From: "sdaqo" <sdaqo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: proton fails to start
Date: Sat, 20 Dec 2025 22:42:40 +0000
Message-ID: <468504.c3678178012@nixpkgs.nixlore.dev>
In-Reply-To: <468504@nixpkgs.nixlore.dev>
References: <468504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468504#issuecomment-3678178012
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, there. after some testing and stuff I came to the conclusion that my problem is not really related (I think). The thing that caused most of my problems was that my games would run out of files they could open and threw too many open files.

I fixed  this by setting 
```nix
systemd.user.extraConfig = "DefaultLimitNOFILE=1024:1048576";
systemd.settings.Manager  = {
  DefaultLimitNOFILE = "1024:1048576";
};
```

But as I said, this is most likely not related, so best to be ignored...
