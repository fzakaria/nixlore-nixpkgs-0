From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Mon, 15 Jun 2026 23:54:12 +0000
Message-ID: <531798.c4713505320@nixpkgs.nixlore.dev>
In-Reply-To: <531798@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#issuecomment-4713505320
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably know what's the issue. `htmlServerMain.js` seems to import `* from "typescript"`, but the version of typescript that gets bundled is ancient, 4.0.5, and probably does not even use ES modules. That is because the versions of dependencies are taken from the https://github.com/hrsh7th/vscode-langservers-extracted/ package and not from the `package.json`s which come with `{css,html,json}-language-features`. You should probably take those from the vscodium tarball as well.
