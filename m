From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winePackages: Untangle, remove a lot of indirection
Date: Tue, 24 Feb 2026 15:46:12 +0000
Message-ID: <486997.c3953039281@nixpkgs.nixlore.dev>
In-Reply-To: <486997@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997#issuecomment-3953039281
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode So to be clear, this breaks 

```
wine.override { wineBuild = "wine32"; wineRelease = "staging"; }
```
which was previously documented in that deleted `default.nix`. (That is hard to support because it means the package itself needs to know about these predefined conventions of build flags, which messes things up.)

So we'll need some sort of change log entry for that?
