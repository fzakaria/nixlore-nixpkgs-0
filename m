From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.systemsettings: Generates fontconfig file that breaks emojis in Firefox
Date: Sun, 20 Sep 2026 17:33:32 +0000
Message-ID: <504527.c5751449543@nixpkgs.nixlore.dev>
In-Reply-To: <504527@nixpkgs.nixlore.dev>
References: <504527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504527#issuecomment-5751449543
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seemed the linked PR didn't fix the issue

Correct, I did state that the fix didn't work in https://github.com/NixOS/nixpkgs/issues/504527#issuecomment-4149790451. From what I can gather, KDE's auto-generated fontconfig (written at `~/.config/fontconfig/fonts.conf`) seems to "force" the `antialias` property to `true` which makes Firefox fail to render emojis. For now, I'm working this around by setting `fonts.fontconfig.includeUserConf = false;`
