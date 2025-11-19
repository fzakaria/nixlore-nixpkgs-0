From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Wed, 19 Nov 2025 17:45:21 +0000
Message-ID: <454660.rc2543001299@nixpkgs.nixlore.dev>
In-Reply-To: <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2543001299
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix

This should have a `meta.mainProgram` attribute:

```suggestion
    broken = withDriver && kernel.kernelOlder "5.4" && kernel.isHardened;
    mainProgram = "chipsec_main";
```
