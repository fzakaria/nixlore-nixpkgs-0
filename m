From: "MartiUK" <MartiUK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit: builds the source .NET SDK on aarch64-darwin (about 30 min)
Date: Mon, 09 Nov 2026 16:48:03 +0000
Message-ID: <584390.c6745825539@nixpkgs.nixlore.dev>
In-Reply-To: <584390@nixpkgs.nixlore.dev>
References: <584390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584390#issuecomment-6745825539
X-GitHub-Login: MartiUK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively:
```nix 
{
  nixpkgs.overlays = [
    (f: p: {
      dotnetCorePackages = p.dotnetCorePackages.overrideScope (
        f: p: {
          sdk_8_0 = p.sdk_8_0-bin;
          runtime_8_0 = p.runtime_8_0-bin;
          runtime_9_0 = p.runtime_9_0-bin;
        }
      );
    })
  ];
}
```
for your nix-darwin hosts.

I found it's not just pre-commit, but omnisharp, csharpier, marksman, etc.
