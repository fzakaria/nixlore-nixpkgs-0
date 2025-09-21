From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-reader: init at 3.2.2
Date: Sun, 21 Sep 2025 00:38:39 +0000
Message-ID: <443639.r3249323507@nixpkgs.nixlore.dev>
In-Reply-To: <443639@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639#pullrequestreview-3249323507
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After quickly looking at `package.json` of upstream, I think it would be straightforward and beneficial to package it from source. The build phase is essentially just webpack, and then in `postInstall` just use `makeWrapper` to use `electron` from nixpkgs to run the installed app. It would be beneficial to package from source because using `electron` from nixpkgs significantly reduces the package size and also is less likely to have security problems of outdated Electron versions.
