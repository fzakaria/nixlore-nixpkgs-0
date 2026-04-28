From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Tue, 28 Apr 2026 19:19:26 +0000
Message-ID: <513848.c4338360811@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#issuecomment-4338360811
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My sincere apology for what looks like using pull request like an issue, I was frustrated with this particular issue and came up with this not so useful workaround.

All good, no worries.

> Honestly, I have trust issue with those.
> First, I don't know how a OCI image's checksuming was done, is it hash-then-tgz, or tgz-then-hash?
> Second, the checksums-*.txt lists sums of all the published archive, but there's `./LICENSE` in the archive which does not exist in OCI image according to Containerfile.
> I saw people saying checksums-*.txt can be directly used but I cannot believe it.

Whoops, yeah, you are right. I am used to the release asset structure how e.g. https://github.com/martinbaillie/vault-plugin-secrets-github/releases/tag/v2.3.2 does it and didn't double-check before posting after seeing almost 100 release assets and a txt.

https://github.com/openbao/openbao-plugins/issues/52 in the future maybe?

> Guess the best one can do is download the release tgz and checksum the executable then declare the OCI image.

That should work, yeah. It's just one step more than I anticipated, which sucks. Sorry for that.

Also, just to clarify: OpenBao only cares about the checksum of the resulting binary, not the entire OCI image.

If you are fine with trust on first use (TOFU), you could probably also tell OpenBao to use `lib.fakeSha256` as hash (also possible at runtime) or use OCI tooling like [`crane export`] and pipe that into `tar --to-command=sha256sum`:

```shellSession
$ crane export ghcr.io/openbao/openbao-plugin-secrets-aws:v0.2.0 - | tar --to-command=sha256sum -xvf -
openbao-plugin-secrets-aws
2fed276f4faf19e571a2f272802ba1c654955497ed6c9547a7f4472dfc4581c9  -
```

[`crane export`]: https://github.com/google/go-containerregistry/blob/main/cmd/crane/recipes.md
