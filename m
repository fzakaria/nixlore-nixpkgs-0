From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 5.2.0, maintainers: add different-error
Date: Wed, 22 Apr 2026 15:12:11 +0000
Message-ID: <477174.c4297439118@nixpkgs.nixlore.dev>
In-Reply-To: <477174@nixpkgs.nixlore.dev>
References: <477174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477174#issuecomment-4297439118
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cli works as expected. I haven't verified GUI yet. Regarding the build error:

```
building '/nix/store/iddxla2bkny7mzjdqq5frxs24axil44v-nixpkgs-vet.drv'...
- Attribute `pkgs.nordvpn` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/by-name/no/nordvpn/package.nix.
 (NPV-164)
- Attribute `pkgs.nordvpn` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/no/nordvpn/package.nix.
 (NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
error: Cannot build '/nix/store/iddxla2bkny7mzjdqq5frxs24axil44v-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/b0rnsbcw36b8ik2z026dg1y3h7canlwy-nixpkgs-vet
       Last 7 log lines:
       > - Attribute `pkgs.nordvpn` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/by-name/no/nordvpn/package.nix.
       >  (NPV-164)
       > - Attribute `pkgs.nordvpn` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/no/nordvpn/package.nix.
       >  (NPV-166)
       > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
       For full logs, run:
         nix log /nix/store/iddxla2bkny7mzjdqq5frxs24axil44v-nixpkgs-vet.drv
To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
If you're having trouble, ping @NixOS/nixpkgs-vet
```

Applying the fixes specified in the output surprisingly results in not including the nordvpn package in the VM. I'll investigate...
