From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 16 Jun 2026 00:10:37 +0000
Message-ID: <531798.c4713589949@nixpkgs.nixlore.dev>
In-Reply-To: <531798@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#issuecomment-4713589949
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm tempted to remove `hrsh7th/vscode-langservers-extracted` usage entirely, since it just acts as a very thin wrapper that could be replaced with `makeWrapper`:

https://github.com/hrsh7th/vscode-langservers-extracted/blob/master/bin/vscode-css-language-server

```js
#!/usr/bin/env node
const path = require('path');
require(path.join(__dirname, '/../lib/css-language-server/node/cssServerMain.js'));
```

But that's probably too big of a change for what was meant to be a simple fix PR.

I'll fix the typescript issue and add some passthru tests that actually invoke the LSPs.
