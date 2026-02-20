From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 20 Feb 2026 16:24:23 +0000
Message-ID: <452306.c3935864573@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3935864573
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Building the following derivation gives me the error. Swapping flang by gfortran produces the correct binary.
> > Reproducer
> 
> I have fixed the flag incompatibility using a dedicated wrapper script. Please feel free to test your reproducer again!
> 
> Currently, natively disabling -frandom-seed and other C-centric flags in cc-wrapper is quite messy and would result in too many hard-coded conditionals globally. Given Flang's status, it is likely, IMHO ,that the driver will gracefully handle these standard hardening flags in the near future.
> 
> Perhaps we should consider a separate PR to structurally refactor cc-wrapper later, but for the time being, I think localized wrapper script seems to be the best choice



> > Building the following derivation gives me the error. Swapping flang by gfortran produces the correct binary.
> > Reproducer
> 
> I have fixed the flag incompatibility using a dedicated wrapper script. Please feel free to test your reproducer again!
> 
> Currently, natively disabling -frandom-seed and other C-centric flags in cc-wrapper is quite messy and would result in too many hard-coded conditionals globally. Given Flang's status, it is likely, IMHO ,that the driver will gracefully handle these standard hardening flags in the near future.
> 
> Perhaps we should consider a separate PR to structurally refactor cc-wrapper later, but for the time being, I think localized wrapper script seems to be the best choice

See  [#139220](https://github.com/llvm/llvm-project/issues/139220). I think it would be fixed someday and the wrapper could then be removed.
