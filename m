From: "Doloresalor" <Doloresalor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Sun, 06 Dec 2026 11:34:39 +0000
Message-ID: <515601.c7456701131@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7456701131
X-GitHub-Login: Doloresalor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I really need a modern GnuPG so that I can use post-quantum algorithms.
> 
> Do you need to use post-quantum algorithms to communicate with other users of OpenPGP? or do you need to use them to communicate _only_ with other users of the latest release of GnuPG? GnuPG does not seem to be implementing [the consensus OpenPGP pqc algorithms](https://www.rfc-editor.org/info/rfc9980/) reliably, but instead has rolled its own wireformat that no one else supports. Furthermore, its so-called "stable" branch appears to be [riddled with PQC implementation bugs](https://lists.gnupg.org/pipermail/gnupg-devel/2026-November/036535.html).
> 
> GnuPG is doing real harm to its userbase and the broader OpenPGP ecosystem here, both by claiming that a clearly untested implementation is "stable" and by inventing its own formats rather than working with the wider community to ensure interoperability.

By the way, I recently wrote to Werner Koch asking why LibrePGP was created instead of simply following OpenPGP. He replied roughly as follows (my translation/summary):

· They explain the rationale on librepgp.org. In his view, what the IETF now calls OpenPGP (RFC 9580) is no longer really OpenPGP: it is a design-by-committee specification that threw away the old PGP conventions and does a lot of nonsense.
· Because they earn money from public contracts, they sometimes have to bite the bullet and do what BSI or NIST wants. That is why RFC 9980 is now in GnuPG, but hidden behind an option.
· ML-DSA will be supported: in the LibrePGP version (Algo ID 9) and, unfortunately, also in the RFC 9980 version. Their target is by summer, possibly earlier.
· He is not a fan of the PQC hype, but if the community wants it, they will implement it — preferably by default in a sane way, not in the “baroque style” of RFC 9580/9980.

So his answer confirms that ML-DSA support is coming, but it also shows that the disagreement is not only technical: it is about the standardization process and the direction of OpenPGP.
