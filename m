From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: Split blocklist option into `caCertificateBlocklistFailOnNonMatching` and `caCertificateBlocklistIgnoreNonMatching`
Date: Tue, 03 Nov 2026 18:16:22 +0000
Message-ID: <581985.c6611921336@nixpkgs.nixlore.dev>
In-Reply-To: <581985@nixpkgs.nixlore.dev>
References: <581985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581985#issuecomment-6611921336
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I don't properly understand your question. In `that might be a reason`, what exactly is the `that` referring to? None of the preceding paragraphs seem to make an argument for the failing option.

Maybe you mean: "blacklist in (https://github.com/NixOS/nixpkgs/commit/16ac0cd8f4ebfa760f843348bb8c6d5037ea0333, revert in https://github.com/NixOS/nixpkgs/commit/f903b88037954e42a165c27b686201c2f242ae28) didn't not break updates, because the revert is also what brought the new `cacert` version, so at no point did NixOS itself provide a non-building config"? If so, yes: nixpkgs did not use the option in a way that breaks updates. I believe I also didn't suggest that.

It's all other users of the option that accidentally break updates.

For example, https://emudhra.we-have-a-problem.com/#linux contains

> On NixOS, add to your configuration:
>
> ```
> security.pki.caCertificateBlacklist = [
>   "Comodo AAA Services root"
>   "emSign ECC Root CA - G3"
> ];
> ```

and I, too, used `caCertificateBlacklist` in `configuration.nix` on my own machines immediately as a mitigation, independent from nixpkg's mitigation in https://github.com/NixOS/nixpkgs/commit/16ac0cd8f4ebfa760f843348bb8c6d5037ea0333. Thus, the `cacert` update later broke the build.

> I'm not sure if beginner-me would have been able to reasonably verify such a change

I totally get the need to verify if these strings people mark as forbidden, are the right ones. If instead of `emSign Root CA - C1` you typo it to `emSign Root CA-C1`, it might silently match nothing. That's why I think that the recommendation this PR adds,

> check that the CAs are marked as not trusted in `/etc/ssl/certs/ca-certificates.crt`, or temporarily use `security.pki.caCertificateBlocklistFailOnNonMatching` and switch back to this option once you've checked that the name is correct

is a good one.

That said, even this typo-finding help cannot guarantee exhaustiveness, e.g. the merged mitigation included

```
      "Comodo AAA Services root"
      "emSign ECC Root CA - G3"
      "emSign Root CA - C1"
      "emSign ECC Root CA - C3"
```

which is more entries than emudhra.we-have-a-problem.com suggested, and no typo-finding error would help with pointing out missing entries.

---

Based on that, I think it is fine to argue that nixpkgs should be "more allowed" to use `caCertificateBlocklistFailOnNonMatching` than third-parties, or users in their `configuration.nix`, because it can atomically revert entries to it combined with the `cacert` update, as demonstrated by https://github.com/NixOS/nixpkgs/commit/f903b88037954e42a165c27b686201c2f242ae28.

But it's still a somewhat weak argument, because if a user instead of the blocklist option patched `cacert` themselvs instead, then nixpkgs' blacklisting in https://github.com/NixOS/nixpkgs/commit/16ac0cd8f4ebfa760f843348bb8c6d5037ea0333 would have broken the user's updates.

That's why I think it's best, for both nixpkgs and users in `configuration.nix`, to use `caCertificateBlocklistIgnoreNonMatching`, and use `caCertificateBlocklistFailOnNonMatching` only for temporary typo-checking (and cases where users really want to opt into `caCertificateBlocklistFailOnNonMatching` behaviour, e.g. if some CA was banned by Mozilla and unbanned later, but the user has a grude or regulation or whatever against that CA and wants to ensure that never again in the future will their machine accept that CA, and would rather have things break loudly than that to happen).

I think this is a sensible argument, and common practice with such blocklists. For example, for "Copy Fail" people blocklisted the `algif_aead` kernel module as immediate mitigation; that blocklist is lenient so that if Linux eventually chooses to get rid of `algif_aead`, computers will still boot.

Let me know if I that answers the question!
