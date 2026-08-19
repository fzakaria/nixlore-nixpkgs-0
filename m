From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Wed, 19 Aug 2026 06:09:55 +0000
Message-ID: <550208.c5338236402@nixpkgs.nixlore.dev>
In-Reply-To: <550208@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#issuecomment-5338236402
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (License | [License]) -> Bool

Well, OK, `(License | [License] | Str) -> Bool`, the latter of which check-meta apparently accepts but we actually didn't know to handle

On 19 August 2026 06:04:53 UTC, Someone ***@***.***> wrote:
>SomeoneSerge left a comment (NixOS/nixpkgs#550208)
>
>> this would have the same result as your current `allowUnfreePredicate`. 
>
>I'm afraid not, _cuda.lib.licenses does not contain all instantiations of cuda-related licenses (also this highlights another lossy rebase, probably coming from the cuda13 PR, which dropped the //{ url = ... } part for a TODO comment xDD)
>
>> The signature of licenses is just any attrs or string or list of those
>
>It's not, hasn't been for a long time! We've had an mkLicense primitive which enforced that a bunch of attributes must exist, we've had maybe Emily or Philip patch up the ad hoc licenses in cudaPackages to satisfy the same format, so we've definitely had a notion of a "License" type/interface, however loose, and the signature indeed was (License | [License]) -> Bool
>
>On 19 August 2026 05:45:21 UTC, Jo ***@***.***> wrote:
>>jopejoe1 left a comment (NixOS/nixpkgs#550208)
>>
>>> > TBH: We have `config.allowlistedLicenses` to allow specific licenses, without allowing all other unfree licenses, so why does CUDA need their own allowed license implementation using `config.allowPredicate` instead of just providing a simple list for
>>> 
>>> `allowListedLicenses` compares attrsets, not shortNames; CUDAToolkit consists of 10s of components each of which come with a copy of the same license but e.g. a different URL, so these licenses are not going into `lib.licenses`.
>>
>>They don't need to be listed in `lib.licenses` to be included in `config.allowlistedLicenses` settings `config.allowlistedLicenses` to this would have the same result as your current `allowUnfreePredicate`. 
>>```nix
>>config.allowlistedLicenses = [ 
>>  lib.licenses.nvidiaCuda
>>  lib.licenses.nvidiaCudaRedist
>>]
>>++ lib.attrValues _cuda.lib.licenses;
>>```
>>
>>> The PR introducing "compound" licenses really should not have changed the signature of `allowUnfreePredicate`.
>>
>>The signature of licenses is just any attrs or string or list of those (and you could find very wild stuff in the license).
>>
>>> What is the canonical format?
>>
>>There is no other than an implied looks similar to the ones in `lib.licenses`, im working on creating one, but it does not exist yet.
>>
>>> I know that there’s a check-meta — does it handle licenses?
>>
>>Yes, it handles them via `allowlistedLicenses` and `blocklistedLicenses` and also does a type check.
>>
>
>
