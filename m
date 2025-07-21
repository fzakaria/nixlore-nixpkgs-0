From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Mon, 21 Jul 2025 15:50:28 +0000
Message-ID: <426616.c3097321959@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3097321959
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are manual changes in there

The commit body (cleanup pt. 1) specifies which files were touched:
- `top-level/python-packages.nix`: wasn't changed originally, was necessary to change because `libsForQt5.callPackage` were supplied with then-deleted `pythonOlder` and thus errored with smth like
```console
       error: function 'anonymous lambda' called with unexpected argument 'inputs'
```
- `python3Packages.llm`: reverted just for the sake of avoiding rebuilds -- Deadnix there changed the semantics by removing unused args with default values set, turning `{copilot ? false, grok ? false, ...}@args` (oversimplified) to simply `args`


> second deadnix commit

Nope, "cleanup pt. 2" is completely manual (just 5 or 6 files), which is also described in the commit body.
