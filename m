From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 01:56:02 +0000
Message-ID: <553735.c5322470605@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5322470605
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would perfer `lib.mkBoolOption` (default to false, but you can override it) to replace `lib.mkEnableOption` so you could do something like:
```nix
{
  options.example.enable = lib.mkBoolOption "<dec>" true;
}
```
So you could make sure it's false by default for workflows like enable options it's expected to have false until made enabled by default and also you have explicitly know if it's enabled to true when adding true at the end.

So I am 👎🏻 for this one.
