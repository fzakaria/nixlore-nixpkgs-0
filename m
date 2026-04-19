From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skills-ref: init at 0.1.0-unstable-2026-02-15
Date: Sun, 19 Apr 2026 10:30:15 +0000
Message-ID: <481655.r4135822311@nixpkgs.nixlore.dev>
In-Reply-To: <481655@nixpkgs.nixlore.dev>
References: <481655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481655#pullrequestreview-4135822311
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, just fix the lint first: 

```
error: Cannot build '/nix/store/9hw165yizlsgjv2v2vi5rj8jr6w9j48r-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2ya10lxk15026nbcf7bgcszm3h8n1gs3-nixpkgs-vet
       Last 4 log lines:
       > - Attribute `pkgs.skills-ref` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/sk/skills-ref/package.nix.
       >  (NPV-166)
       > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
       For full logs, run:
         nix log /nix/store/9hw165yizlsgjv2v2vi5rj8jr6w9j48r-nixpkgs-vet.drv
To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
```

I think it got added recently, so easy to miss on a bump.

Reviewed-by: a-kenji <a-kenji@users.noreply.github.com>
