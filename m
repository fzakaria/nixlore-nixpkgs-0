From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.systemsettings: Generates fontconfig file that breaks emojis in Firefox
Date: Sun, 29 Mar 2026 09:38:55 +0000
Message-ID: <504527.c4149796771@nixpkgs.nixlore.dev>
In-Reply-To: <504527@nixpkgs.nixlore.dev>
References: <504527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504527#issuecomment-4149796771
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw i do have `fonts.fontconfig.antialias` enabled, but the way that setting applies antialias is slightly different to how KDE applies it:

`/etc/fonts/conf.d/10-yes-antialias.conf`
```xml
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <description>Enable antialiasing</description>
  <match target="pattern">
    <edit name="antialias" mode="append"><bool>true</bool></edit>
  </match>
</fontconfig>
```
(KDE uses `<match target="font">` & `<edit mode="assign">` instead of `<match target="pattern">` & `<edit mode="append">`. I'm unsure if this has any relevance or causes the broken behavior)
