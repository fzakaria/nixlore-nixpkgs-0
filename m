From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: fix indefinite build hang during electron packaging
Date: Mon, 29 Jun 2026 05:46:24 +0000
Message-ID: <535845.c4829350103@nixpkgs.nixlore.dev>
In-Reply-To: <535845@nixpkgs.nixlore.dev>
References: <535845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535845#issuecomment-4829350103
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm noting that this pr is quite good in the sense that it completely avoids the whole anti-pattern of zipping electron, and then feeding it to `@electron/packager`, only for electron to be unzipped again. It avoids patching lock files, which can be hard to verify. Only downsides are that upstream changes to `@electron/packager`'s TypeScript artifacts will occasionally break the string match, however `--replace-fail` means this won't fail silently.
