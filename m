From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unigine-superposition: error: hash mismatch in fixed-output derivation
Date: Thu, 11 Dec 2025 01:11:54 +0000
Message-ID: <469329.c3639601969@nixpkgs.nixlore.dev>
In-Reply-To: <469329@nixpkgs.nixlore.dev>
References: <469329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469329#issuecomment-3639601969
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get
```
$ nix-build -A unigine-superposition.superposition.src        
this derivation will be built:
  /nix/store/8hfmfcns19nk50xvwbmic9mr4hy5y6jw-Unigine_Superposition-1.1.run.drv
building '/nix/store/8hfmfcns19nk50xvwbmic9mr4hy5y6jw-Unigine_Superposition-1.1.run.drv'...

trying https://assets.unigine.com/d/Unigine_Superposition-1.1.run
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1566M 100  1566M   0     0 21189k     0   0:01:15  0:01:15 --:--:-- 22411k
error: hash mismatch in fixed-output derivation '/nix/store/8hfmfcns19nk50xvwbmic9mr4hy5y6jw-Unigine_Superposition-1.1.run.drv':
        likely URL: https://assets.unigine.com/d/Unigine_Superposition-1.1.run
         specified: sha256-zZ634FUbLggErgMn3OfnH0MF8eDcjeD6vshdkc6nH4o=
            got:    sha256-dJThxzv1nvIWFRPV1cudm/+9hHmSnUl2rFO2lV3lgPg=
```
Is this a different file for different geographic locations?

(I added
```nix
passthru = {
  inherit superposition;
};
```
in order for this command to work)
