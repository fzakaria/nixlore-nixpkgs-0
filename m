From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Thu, 21 Aug 2025 02:13:56 +0000
Message-ID: <434941.c3208741347@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#issuecomment-3208741347
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to update the
```nix
assert withXwidgets -> !noGui && (withGTK3 || withPgtk);
```
on line 132 otherwise the assert still fails (I don't think I can inline review this as it isn't in the modified hunks?)

Probably something like
```nix
assert withXwidgets -> !noGui && (withGTK3 || withPgtk || withNS);
```
