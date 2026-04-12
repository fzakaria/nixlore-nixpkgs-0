From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: language packs don't enable on 149
Date: Sun, 12 Apr 2026 10:43:21 +0000
Message-ID: <509190.c4231326794@nixpkgs.nixlore.dev>
In-Reply-To: <509190@nixpkgs.nixlore.dev>
References: <509190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509190#issuecomment-4231326794
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is more that Librewolf is downloading all the languages and then applying the changes to it upstream. This means the browser comes with all language packs pre-installed (see `librewolf-bin`). In nixpkgs we don't usually seem to ship browsers with all language packs. For example Firefox only comes with `en-US` by default and can have language packs manually installed in the settings or with `programs.firefox.languagePacks`. Librewolf had issues where when using the language packs from the official Firefox (the ones you'd download in settings), would make parts of the browser broken as the Librewolf translation strings were missing in this language pack and therefor the browser will error out  (https://codeberg.org/librewolf/issues/issues/2927). Because of that upstream only accepts officially installed language packs now and not the ones that don't have the patches, hence it won't let you change your language pack to the downloaded one.
 
We could fix this by download all language packs in the build and then patching them. That's what upstream does (https://codeberg.org/librewolf/source/src/commit/135b0253636a8db712e9a1aa8d09a8c3d8806213/scripts/librewolf-patches.py#L157-L162). The `librewolf-bin` ships with all languages so we could do the some. I don't know if it's ok doing this though, since Firefox doesn't ship with all language packs either. Since other languages don't work without the patches it might be acceptable  to ship with all of them.
