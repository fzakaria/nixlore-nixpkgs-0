From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: cleanup
Date: Sat, 06 Dec 2025 12:25:58 +0000
Message-ID: <460508.r3547507276@nixpkgs.nixlore.dev>
In-Reply-To: <460508@nixpkgs.nixlore.dev>
References: <460508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460508#pullrequestreview-3547507276
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure I understand where this is coming from, but `$out/bin/meshcentral` does

```
#! /usr/bin/env node
require("../meshcentral.js");
```

which means the service is a no-op now because the included file does

```
if (require.main === module) {
    mainStart(); // Called directly, launch normally.
} else {
    module.exports.mainStart = mainStart; // Required as a module, useful for winservice.js
}
```

i.e. we get the main module, but it's never invoked and thus the service exits immediately.

Do you have an idea where this is coming from?

Also, the nodejs version is inconsistent. I kinda wonder if we should just go to v22 as I don't find any documented constraints anyways :shrug:
