From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libretranslate: Perpetual memory leak, not set up for production use.
Date: Tue, 10 Mar 2026 11:14:02 +0000
Message-ID: <498500.c4030622305@nixpkgs.nixlore.dev>
In-Reply-To: <498500@nixpkgs.nixlore.dev>
References: <498500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498500#issuecomment-4030622305
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set up an automatic restart once a day:
```
  systemd.services.libretranslate-restart = {
    description = "libretranslate-restart";
    wantedBy = [ "multi-user.target" ];
    startAt = "*-*-* 05:10:00";
    serviceConfig.User = "root";
    script = ''
      systemctl restart libretranslate
    '';
  };
```

Does this PR fix the leak?
https://github.com/NixOS/nixpkgs/pull/498058
