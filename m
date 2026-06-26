From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Fri, 26 Jun 2026 23:32:48 +0000
Message-ID: <535733.c4814108004@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814108004
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using your `b99cadb` `fetchFromGitHub` overlay, I diffed the source-built output against the nightly tarball from the same revision.

The runtime tree is almost identical: the only shared runtime file that differs is `share/blesh/ble.sh`. Apart from build metadata/version-string differences, the functional differences are the two nixpkgs source patches I added. Unless something else is interacting here, those patches are the most likely cause. I'm still investigating.

In the meantime, could you try this overlay to confirm whether the patches are responsible?

```nix
blesh.overrideAttrs {
  patches = [];
}
```
