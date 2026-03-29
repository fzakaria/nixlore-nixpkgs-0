From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.systemsettings: Generates fontconfig file that breaks emojis in Firefox
Date: Sun, 29 Mar 2026 09:34:48 +0000
Message-ID: <504527.c4149790451@nixpkgs.nixlore.dev>
In-Reply-To: <504527@nixpkgs.nixlore.dev>
References: <504527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504527#issuecomment-4149790451
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebuilt my system on master and unfortunately that fix seems to have not worked. I believe it did generate a different user fonts.conf:
```xml
<?xml version='1.0'?>
<fontconfig>
 <match target="font">
  <edit mode="assign" name="rgba">
   <const>vbgr</const>
  </edit>
 </match>
 <match target="font">
  <edit mode="assign" name="hinting">
   <bool>true</bool>
  </edit>
 </match>
 <match target="font">
  <edit mode="assign" name="hintstyle">
   <const>hintslight</const>
  </edit>
 </match>
 <match target="font">
  <edit mode="assign" name="antialias">
   <bool>true</bool>
  </edit>
 </match>
</fontconfig>
```
An empty user fontconfig *does* work:
```xml
<?xml version='1.0'?>
<fontconfig>
</fontconfig>
```
I tried removing/re-adding some of the `<match>` elements & the culprit seems to be the antialias one:
```xml
 <match target="font">
  <edit mode="assign" name="antialias">
   <bool>true</bool>
  </edit>
 </match>
```
removing it makes Firefox render Noto Color Emoji again. At this point I guess it would be a font rendering bug in Firefox then?
