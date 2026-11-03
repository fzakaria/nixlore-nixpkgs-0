From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Tue, 03 Nov 2026 13:41:58 +0000
Message-ID: <582268.c6605376523@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#issuecomment-6605376523
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea looks like even `wantedBy = [ "sockets.target" ];` is enough for the test at least, even better.

Regarding (2), I think the most common use case is to gate the unlocking of subsequent LUKS volumes behind the value in PCR15. Unless the _expected_ value is `0x0000000000000000000000000000000000000000`, i.e. the mechanism was dysfunctional at the time of setup, booting should simply fail as opposed to weakening security. At least I can't think of a scenario / setup where the silent failure presents an actual security risk as opposed to simply causing breakage.

Most guides I've come across also don't use PCR15 directly, but rather use `tpm2-measure-pcr` to have systemd print their LUKS volume key hash into the `tpm2-measure.log`, which is just going to be absent / incomplete with this bug (that's how I noticed it as well). The idea being to then use that key as the argument for `fixate-volume-key`, so the security in that scenario relies on comparing the LUKS volume key hash instead of relying on an expected PCR15 value.

---

Regarding (1), what do you think would be the most sensible thing for systemd to do here? My gut instinct would be to add `Before=cryptsetup.target` to that unit file, would that make sense to try and upstream?
