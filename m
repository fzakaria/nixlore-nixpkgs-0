From: "apinter" <apinter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan4: does not provide passthru.saneBackendNames
Date: Mon, 30 Nov 2026 22:48:26 +0000
Message-ID: <595460.c7294328825@nixpkgs.nixlore.dev>
In-Reply-To: <595460@nixpkgs.nixlore.dev>
References: <595460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595460#issuecomment-7294328825
X-GitHub-Login: apinter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got around the issue for now with an overlay:

```
nixpkgs.overlays = [
  (final: prev: {
    brscan4 = prev.brscan4.overrideAttrs (old: {
      passthru = (old.passthru or { }) // {
        saneBackendNames = [ "brother4" ];
      };
    });
  })
];
```
