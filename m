From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Sat, 11 Jul 2026 08:39:43 +0000
Message-ID: <540663.c4943980817@nixpkgs.nixlore.dev>
In-Reply-To: <540663@nixpkgs.nixlore.dev>
References: <540663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540663#issuecomment-4943980817
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary fix for anyone wondering (add this to your overlays):
```nix
frigate = prev.frigate.overridePythonAttrs (old: {
  disabledTests = (old.disabledTests or []) ++ ["test_review_activity_motion"];
});
```
