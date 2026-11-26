From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kanidm_1_12: 1.12.1 -> 1.12.2
Date: Thu, 26 Nov 2026 17:14:15 +0000
Message-ID: <593411.c7198695934@nixpkgs.nixlore.dev>
In-Reply-To: <593411@nixpkgs.nixlore.dev>
References: <593411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593411#issuecomment-7198695934
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to bump the rust version here. kanidm now has 1.99 in it's Cargo.toml and uses at least one function (`fs_set_times`) that only got stable in that version.

So the simplest thing seems to be to just bump it.

We don't have 1.99 in 26.05 but since yesterday 1.100. So i went with that.

We do then use a newer rust version in 26.05 then in 26.11 and unstable (there we have 1.99.1) but that hopefully isn't important.

```

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/593411
--------- Report for 'aarch64-linux' ---------
3 packages marked as broken and skipped:
kanidm_1_10 kanidm_1_10.tests.kanidm-provisioning kanidm_1_10.tests.kanidm

6 tests built:
kanidmWithSecretProvisioning_1_12.tests.kanidm kanidm_1_11.tests.kanidm kanidm_1_12.tests.kanidm kanidmWithSecretProvisioning_1_11.tests.kanidm kanidm_1_11.tests.kanidm-provisioning kanidm_1_12.tests.kanidm-provisioning

4 packages built:
kanidmWithSecretProvisioning_1_11 kanidmWithSecretProvisioning_1_12 kanidm_1_11 kanidm_1_12
```
