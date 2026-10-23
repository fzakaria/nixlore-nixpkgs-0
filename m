From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Fri, 23 Oct 2026 10:25:23 +0000
Message-ID: <576185.c6362787450@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#issuecomment-6362787450
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤦 it "didn't work" because I forgot to change the hash...
Although I agree that the patch should be in `fetchAttrs` as it feels leaky to patch a dependency of Verible inside Verible's derivation (as opposed to in `verible-deps`), we are thwarted by it being a FOD:
```
❯ nix build .#verible --option sandbox false
error: fixed output derivation 'verible-0.0.4148-deps.tar' is not allowed to refer to other store paths.
       You may need to use the 'unsafeDiscardReferences' derivation attribute, see the manual for more details.
```
Although I'm somewhat unsatisfied with this, I don't really see a better way to go about it.
