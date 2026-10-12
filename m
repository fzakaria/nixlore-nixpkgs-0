From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/wrappers: enforce target executable is ELF"
Date: Mon, 12 Oct 2026 07:03:48 +0000
Message-ID: <570085.c6119409870@nixpkgs.nixlore.dev>
In-Reply-To: <570085@nixpkgs.nixlore.dev>
References: <570085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570085#issuecomment-6119409870
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now breaks systems that use `programs.iotop.enable = true;` as:

```
ensure-wrapper-integrity> Checking that Nix store paths of all wrapped programs exist and are ELF executables... FAIL
ensure-wrapper-integrity> The target executable /nix/store/2p1h395majnl3wwd2rlq0r2szsajh9ck-iotop-0.6/bin/iotop is not an ELF! This is a security risk.
ensure-wrapper-integrity> Script wrappers (e.g. bash or python) are commonly susceptible to dangerous env var injections.
```
