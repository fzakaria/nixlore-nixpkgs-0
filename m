From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Wed, 30 Sep 2026 11:47:23 +0000
Message-ID: <539560.c5910555964@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-5910555964
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree that we should backport this in-place. The pgvecto.rs removal does not apply to us, as we haven't supported that since 26.05 anyway, but all the (although small) API changes still do.

I wouldn't be so against backporting this if we did it a few months ago, but it has been so long that I believe that the expectation is that we do not backport this. Immich can be run entirely offline and the reported vulnerabilities are relatively minor (even if their inflated CVSS scores portrait otherwise) and require authentication anyway.

\<rant>
Seems like I've been in the middle of backporting hell lately (this and https://github.com/NixOS/nixpkgs/pull/567772). There are some guidelines on what to backport in https://github.com/NixOS/nixpkgs/blob/8a489c9b8eafce99fdf78342d41924cce6855ca7/CONTRIBUTING.md#changes-acceptable-for-releases, but it is not always clear. For instance, in this case one could argue that if we don't upgrade this, the mobile app would stop working[^1].

For me, it seems like we need clearer processes for deciding what to do in these situations, and someone with authoritative power to make a final decision, so that we don't keep fighting forever.

As such, I will defer my decision to the release managers of 26.05, since they are technically still responsible for the stable branch until it goes EOL. @yayayayaka @jopejoe1
\</rant>

[^1]: While this has been brought up as a concern in this PR, I haven't seem anyone outright saying it doesn't work.
