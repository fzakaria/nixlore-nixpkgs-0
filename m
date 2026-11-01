From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode-desktop: fix signature on darwin
Date: Sun, 01 Nov 2026 13:29:19 +0000
Message-ID: <581680.r5728282514@nixpkgs.nixlore.dev>
In-Reply-To: <581680@nixpkgs.nixlore.dev>
References: <581680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581680#pullrequestreview-5728282514
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

makes sense, thanks

unblocking: `nixpkgs-review` only proves it builds, there's no way to confirm if notifications actually work now.

maybe something like ...

```nix
doInstallCheck = true;
installCheckPhase = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
  codesign --verify --deep --strict "$out/Applications/OpenCode.app"
'';
```

none of the packages doing `rcodesign sign` today (itsycal, wezterm, ...) check the signature in `installCheckPhase`, so this would be new. and it needs `/usr/bin/codesign` reachable from the darwin build sandbox, which I'm not sure it is, so it may only work with `sandbox = false`.

Reviewed-by: DuskyElf <DuskyElf@users.noreply.github.com>
