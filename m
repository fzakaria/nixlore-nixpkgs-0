From: "sid-the-sloth" <sid-the-sloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: emojies don't load on v148
Date: Sun, 29 Mar 2026 17:10:40 +0000
Message-ID: <497039.c4150604971@nixpkgs.nixlore.dev>
In-Reply-To: <497039@nixpkgs.nixlore.dev>
References: <497039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497039#issuecomment-4150604971
X-GitHub-Login: sid-the-sloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mind you, there is a workaround for this (FF v149)

make sure font "Noto color Emoji" ttf is installed

add the following lines to `~/.config/fontconfig/fonts.conf`

`$ nano ~/.config/fontconfig/fonts.conf`
```
  <match target="font">
    <test name="family">
      <string>Noto Color Emoji</string>
    </test>
    <edit name="embeddedbitmap" mode="assign">
      <bool>true</bool>
    </edit>
  </match>
```
`$ fc-cache -fv`

restart firefox, ta-da!

reload now some github page - check the emoji voting buttons.

as an alternative, see this emoji test page (towards the bottom of the page, the `Noto Color Emoji` is the 4th line from bottom) -- https://april93.github.io/EmojiTest/
