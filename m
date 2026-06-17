From: "bkaney" <bkaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 03:54:02 +0000
Message-ID: <532525.c4725736045@nixpkgs.nixlore.dev>
In-Reply-To: <532525@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525#issuecomment-4725736045
X-GitHub-Login: bkaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Formatting Issues Found

The CI checks found two formatting issues in `pkgs/by-name/rh/rh/package.nix` that need to be fixed to pass `treefmt` and `nixpkgs-vet` checks:

### Issue 1: Multi-line list formatting (lines 19-20)

**Current:**
```nix
  cargoBuildFlags = [ "-p" "rh-cli" ];
  cargoTestFlags = [ "-p" "rh-cli" ];
```

**Should be:**
```nix
  cargoBuildFlags = [
    "-p"
    "rh-cli"
  ];
  cargoTestFlags = [
    "-p"
    "rh-cli"
  ];
```

### Issue 2: Maintainers field (line 40)

**Current:**
```nix
    maintainers = with maintainers; [ ];
```

**Should be:**
```nix
    maintainers = [ ];
```

These changes align with nixpkgs code style standards. I'll prepare a fix and force-push the correction.
