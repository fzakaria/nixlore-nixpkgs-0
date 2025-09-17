From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigsegv: disable stackoverflow tests on x86_64-darwin
Date: Wed, 17 Sep 2025 11:47:21 +0000
Message-ID: <442969.rc2355247601@nixpkgs.nixlore.dev>
In-Reply-To: <442969.rc2349913185@nixpkgs.nixlore.dev>
References: <442969@nixpkgs.nixlore.dev> <442969.rc2349913185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442969#discussion_r2355247601
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix
> @@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
>  
>    patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else null;
>  
> +  # stackoverflow tests fail on Rosetta, preventing Hydra from building x86_64-darwin binaries
> +  preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
> +    if [[ $(uname -m) != x86_64 ]] ; then

Thanks, pretty bad at shell if you couldn't tell. :) 

The patch does get applied on Rosetta now. Not entirely sure how the non-zero exit within the variable assignment is handled natively though. 

```
PASS: test-catch-segv1
PASS: test-catch-segv2
PASS: test-segv-dispatcher1
============================================================================
Testsuite summary for libsigsegv 2.15
============================================================================
# TOTAL: 3
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
```

---

Being honest though if @emilazy advises they be removed in all cases, she knows Nix on Darwin best and they should just be removed in all cases.
