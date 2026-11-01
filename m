From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2026-111943 | eMudhra Intermediate CA Compromise tracking issue
Date: Sun, 01 Nov 2026 20:56:14 +0000
Message-ID: <576485.c6563767925@nixpkgs.nixlore.dev>
In-Reply-To: <576485@nixpkgs.nixlore.dev>
References: <576485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576485#issuecomment-6563767925
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could potentially make it an eval warning but that involves a bit more plumbing specifically to check just this property (or IFD...), since we don't build the cert store during eval. (At minimum: we'd need the list of known certs, so we'd need to effectively make a ca-certs 'lockfile')

Anyway, for the most part let's carry on the warn-rather-than-error discussion in #249080. I'd like to come to a consensus on this sooner rather than later so we can make sure this ships in 26.11.
