From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dscribe: fix numpy compatibility
Date: Tue, 24 Mar 2026 12:40:24 +0000
Message-ID: <502507.rc2981278044@nixpkgs.nixlore.dev>
In-Reply-To: <502507.rc2980368012@nixpkgs.nixlore.dev>
References: <502507@nixpkgs.nixlore.dev> <502507.rc2980368012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502507#discussion_r2981278044
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dscribe/default.nix b/pkgs/development/python-modules/dscribe/default.nix
> @@ -34,6 +35,14 @@ buildPythonPackage rec {
>      hash = "sha256-2JY24cR2ie4+4svVWC4rm3Iy6Wfg0n2vkINz032kPWc=";
>    };
>  
> +  patches = [
> +    # Fixes numpy compatibility
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/SINGROUP/dscribe/pull/162.patch";

Hm setting a name in `fetchpatch` leads to an error:

```
scribe-numpy-compatibility> error: cannot download dscribe-numpy-compatibility from any mirror
error: Cannot build '/nix/store/27r34c2v1q5b3rvcm9m354iwfqsyxlj9-dscribe-numpy-compatibility.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7lcp1fnn74mkqglfn22gn00rz67yxqkd-dscribe-numpy-compatibility
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/raw/SINGROUP/dscribe/pull/162.patch
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download dscribe-numpy-compatibility from any mirror
       For full logs, run:
         nix log /nix/store/27r34c2v1q5b3rvcm9m354iwfqsyxlj9-dscribe-numpy-compatibility.drv
```
