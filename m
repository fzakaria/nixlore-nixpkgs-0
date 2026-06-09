From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: missing link numbering
Date: Tue, 09 Jun 2026 18:14:32 +0000
Message-ID: <530031.c4662660036@nixpkgs.nixlore.dev>
In-Reply-To: <530031@nixpkgs.nixlore.dev>
References: <530031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530031#issuecomment-4662660036
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using the ff. overlay fixes the problem
```nix
zathuraPkgs = prev.zathuraPkgs.overrideScope (
  selfx: prevx: {
    # FIX: missing link numbering
    zathura_core = prevx.zathura_core.overrideAttrs (oldAttrs: {
      __structuredAttrs = false;
    });
  }
);
```
