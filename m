From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: drop various / fix github handles
Date: Tue, 02 Sep 2025 00:50:10 +0000
Message-ID: <437078.c3243474902@nixpkgs.nixlore.dev>
In-Reply-To: <437078@nixpkgs.nixlore.dev>
References: <437078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437078#issuecomment-3243474902
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see, the script is only capable of doing some checks on the GitHub handles and IDs. However, the PR touches much more, which is likely unjustified.

There are maintainers for which the PR aims to remove the whole entry even though there is other contact data available. This seems problematic for practical and legal reasons:

The most obvious motivation for adding multiple contact methods is so you can still be contacted when one of them fails or becomes unavailable. So, if a GitHub account becomes deleted (which can happen even without the consent of the user), they could still be reached for requests related to their package maintenance using other contact details they provided. It can also help establishing the identity in case they register another GitHub account later on. So it seems unreasonable to delete the whole entry including the other contact details just because there is an issue with the GitHub account. It makes it harder for package users to reach the maintainer in case of issues. As a consequence, doing so can reduce the perceived quality of `nixpkgs`.

Apart from that, it could be considered as a breach of the availability of personal data as required by Art. 32 GDPR. Without checking that the affected maintainers are outside the EU, or whether their jurisdiction comes with similar guarantees related to personal data, the contact data should be kept unless the maintainer requests deletion or it can be verified to be inaccurate.

Also, the PR removes maintainers from packages, even though the script doesn't seem to check for maintenance issues. It's probably advised to verify whether they are not interested in maintaining the packages anymore. In case of invalid or deleted GitHub accounts, this might require contacting them via their other provided contact methods.

In conclusion, this one should be reverted, at least partially.
