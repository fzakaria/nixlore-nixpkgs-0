From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Tue, 26 Aug 2025 22:59:23 +0000
Message-ID: <437085.c3225991942@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3225991942
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a step in the wrong direction, but given we'll likely not migrate off GitHub anytime soon, I guess we might as well increase our reliance in Microsoft's platform.

I agree that it's a step in the wrong direction, but not with the implication of doing it anyway. As of 2025, reducing sovereignty seems rather anachronistic, and will in fact make it harder to migrate off.

In fact, the PR seems to be based on a couple of misconceptions:

A GitHub handle is not required to ping maintainers. On various issues, I was able to ping maintainers easily by e-mail using a simple script (https://codeberg.org/gm6k/nix-maintainer-tooling/src/branch/main/mail-maintainers.nix) and a pipeline-capable MTA. This might be hacky, but I'm also available to contribute a more robust solution if there is a lack of developers who are familiar with non-proprietary communication protocols. In fact, I started on this some while ago (https://github.com/NixOS/ofborg/pull/665), but the reviewing and merging was slower that the underlying infrastructure being changed.

Also, it seems inappropriate to presume carelessness ("maintainers accidently forgetting to set these") in maintainers who decide that a communication channel offering more control (e.g. mail or matrix) works better for them. Providing a GitHub handle was purposefully made optional. With respect to the documented maintainer file format, strictly enforcing a GitHub handle should be considered a bug.

The current policy seems to be that people are more important than code (https://github.com/NixOS/nixpkgs/issues/356607#issuecomment-2967903326), so we cannot consider maintainers (= human beings) to be issues "to be resolved first".

If the different channels for notifications that are implied by the documented maintainer file format have become so invisible that people start thinking only GitHub exists, let's streamline them and make them more visible, rather than hunting down those who use them. We'll also get a more resilient ecosystem by doing so.
