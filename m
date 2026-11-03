From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Tue, 03 Nov 2026 20:01:04 +0000
Message-ID: <582268.c6614124123@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#issuecomment-6614124123
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding (1), what do you think would be the most sensible thing for systemd to do here? My gut instinct would be to add `Before=cryptsetup.target` to that unit file, would that make sense to try and upstream?

I wonder if the right thing actually is to order the *socket units* `Before=tpm2.target`, and their *service units* `After=tpm2.target`. If you think about it, `tpm2.target` is meant to indicate that the system is ready for you to do TPM2 things, but that's not really the case if those things you want to do use sockets that aren't up yet. The socket units won't block `tpm2.target`, since they just get created in `/run` and immediately become active without waiting for the services' dependencies.

Otherwise, probably the thing to do is change `systemd-cryptsetup-generator` to add `After=systemd-pcrextend.socket` when it generates a unit from a crypttab line that indicates a measurement will be made.

> Regarding (2), I think the most common use case is to gate the unlocking of subsequent LUKS volumes behind the value in PCR15. Unless the _expected_ value is `0x0000000000000000000000000000000000000000`, i.e. the mechanism was dysfunctional at the time of setup, booting should simply fail as opposed to weakening security. At least I can't think of a scenario / setup where the silent failure presents an actual security risk as opposed to simply causing breakage.

If you're referring to the [style of solution in oddlama's article](https://oddlama.org/blog/bypassing-disk-encryption-with-tpm2-unlock/), I don't necessarily think that [their implementation](https://forge.lel.lol/patrick/nix-config/src/commit/ab2cb2b4d554040ce208fc60624fe729a9d5e32b/modules/ensure-pcr.nix) should be considered the de facto design. Yes, it will fail if that custom `check-pcrs.service` unit can't see that PCR 15 is in the expected state, but using a PCR in that way is certainly strange and a little convoluted.

Something fairly typical in TPM2 setups is a technique known as "capping" or "separating" PCRs, where a value is measured into a PCR purely to indicate a shift in timeline or phase rather than measure any state. Two examples of this are initrd measuring `exit-initrd` into PCR 11 before transitioning to the real OS, and using `tpm2-measure-pcr=` just to get PCR 15 off of the previous value. In either case, you can bind your disk's encryption to the earlier phase to ensure that an alternate OS is allowed to *boot* but is *not* allowed to decrypt your real disk. This is in keeping with the general philosophy of measured boot that anything should be allowed to boot, and the varied measurements should be how you know a malicious OS can't do things like decrypting your disk. This entire philosophy goes out the window if the system silently fails to make measurements that it could and should have made.

> Most guides I've come across also don't use PCR15 directly, but rather use `tpm2-measure-pcr` to have systemd print their LUKS volume key hash into the `tpm2-measure.log`, which is just going to be absent / incomplete with this bug (that's how I noticed it as well). The idea being to then use that key as the argument for `fixate-volume-key`, so the security in that scenario relies on comparing the LUKS volume key hash instead of relying on an expected PCR15 value.

Uhh I've not heard of it being used just for the sake of reading `tpm2-measure.log` before, but I'd be curious to see this.
