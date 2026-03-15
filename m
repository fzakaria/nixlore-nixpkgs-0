From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome,electron: Gets stuck on `Etc/Unknown` (UTC) if `systemd-timedated` sets `/etc/localtime`
Date: Sun, 15 Mar 2026 03:02:15 +0000
Message-ID: <499098.c4062067225@nixpkgs.nixlore.dev>
In-Reply-To: <499098@nixpkgs.nixlore.dev>
References: <499098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4062067225
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```$ echo $TZ
$ readlink -m /etc/localtime 
/nix/store/gn77r0iz2h4rhx44v1ak6i79dizm580a-tzdata-2025c/share/zoneinfo/Australia/Hobart
```

`/etc/localtime` is, in my case, set by the `tzupdate` systemd service provided by the configuration

```  services = {
    tzupdate = {
      enable = true;
      timer.enable = true;
    };
  };```

Another option I haven't tested is perhaps just always setting `TZ` in `$HOME/.xsession` for all applications. But if that's too heavy-handed, my work around works for Chrome.
