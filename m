From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: use structuredAttrs instead of passAsFile in test
Date: Fri, 01 May 2026 23:47:03 +0000
Message-ID: <515389.c4362181758@nixpkgs.nixlore.dev>
In-Reply-To: <515389@nixpkgs.nixlore.dev>
References: <515389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515389#issuecomment-4362181758
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> side note, other `treefmt` tests seem to be failing?

I recall seeing these failures in the past. Looking at the actual failure:

```diff
-[formatter]
 [formatter.nixfmt]
-command = 'nixfmt'
-includes = ['*.nix']
+command = "nixfmt"
+includes = ["*.nix"]
```

It seems as simple as `'` -> `"` in TOML serialization. I'm guessing `pkgs.formats.toml`[^1] was changed at some point without updating our test fixtures.

Not related to this PR 👍🏻 

[^1]: used by `buildConfig`: https://github.com/NixOS/nixpkgs/blob/41a8214c1c020c0973ad6980728c6b89ccfb5147/pkgs/by-name/tr/treefmt/modules/settings.nix#L9
