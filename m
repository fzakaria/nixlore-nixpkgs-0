From: "NeuralModder" <NeuralModder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts-monochrome-emoji: revert #290052 to use the google web fonts API again
Date: Fri, 22 May 2026 21:54:28 +0000
Message-ID: <523161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523161
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#290052 changed this package to fetch the font file from the [google/fonts](https://github.com/google/fonts) repository, to get a variable font and avoid the API token requirement.

However, it seems the version in the github repo is not up to date with the version served from google fonts. See https://github.com/google/fonts/issues/7937.

Anyways, I believe I've found a way to get this font from google webfonts in variable form, without needing an API key — using the css interface:
```
[user@hostname ~]$ curl 'https://fonts.googleapis.com/css?family=Noto+Emoji'
@font-face {
  font-family: 'Noto Emoji';
  font-style: normal;
  font-weight: 400;
  src: url(https://fonts.gstatic.com/s/notoemoji/v62/bMrnmSyK7YY-MEu6aWjPDs-ar6uWaGWuob-r0jwv.ttf) format('truetype');
}
```

So it should be pretty simple to make an updater script based on that.

Cc @nicoonoclaste

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523161
