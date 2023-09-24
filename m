From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate boot.cleanTmpDir?
Date: Sun, 24 Sep 2023 11:04:28 +0000
Message-ID: <96753.c1732545890@nixpkgs.nixlore.dev>
In-Reply-To: <96753@nixpkgs.nixlore.dev>
References: <96753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96753#issuecomment-1732545890
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a preliminary test of this by setting the following in my configuration:
```
  environment.etc."tmpfiles.d/tmp.conf".text = ''
  q /tmp 1777 root root 0d
  q /var/tmp 1777 root root 0d
  '';
```

I confirmed that it changed the .conf file, rebooted the system, and then checked if it had cleaned the tmp dir. Not only that, but I also tried setting the first parameter to q. In both cases it didn't look like the .conf file was respected.

Then, when I enabled `boot.tmp.cleanOnBoot = true;` again, it cleaned the tmp dir on boot as expected. (Note that I'm running 23.05)
