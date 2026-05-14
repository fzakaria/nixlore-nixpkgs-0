From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix darwin build
Date: Thu, 14 May 2026 13:39:24 +0000
Message-ID: <519887.c4451178009@nixpkgs.nixlore.dev>
In-Reply-To: <519887@nixpkgs.nixlore.dev>
References: <519887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519887#issuecomment-4451178009
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look, @flokli. Yes, I still believe the patch is necessary when building with changed ~~default~~ parameters, e.g.:

```
nix build --impure --expr '(import ./. {}).notmuch.override { withEmacs = false; withRuby = false; }'
```
