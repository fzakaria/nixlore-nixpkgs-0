From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Sat, 30 May 2026 23:21:35 +0000
Message-ID: <522004.c4585131794@nixpkgs.nixlore.dev>
In-Reply-To: <522004@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#issuecomment-4585131794
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I got it working now with the config you provided :+1: 

```
  environment.systemPackages = with pkgs; [ truenas-incus-ctl openiscsi ];

  systemd.services.incus.path = [ pkgs.truenas-incus-ctl pkgs.openiscsi ];

  services.openiscsi.enable = true;
  services.openiscsi.name = "some iscsi name";
```
