From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.6.6 -> 3.8.0
Date: Thu, 01 Oct 2026 13:30:28 +0000
Message-ID: <569023.c5932482265@nixpkgs.nixlore.dev>
In-Reply-To: <569023@nixpkgs.nixlore.dev>
References: <569023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569023#issuecomment-5932482265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, skimming the change log, the security fixes look like the changes with the most potential of breakage so even backporting the security fixes might still break something. Did you notice any libsoup-related changes in the other projects’ change logs? If not, we can be reasonably sure this does not break anything important.

The only potentially breaking thing I found would be:

> Add missing autoptr defines for `SoupMessageBody`

If some consumer defined the autocleanup themselves (conflicting symbols). But it does not look like anything on GitHub did that.

So I would agree with backporting it as a whole. Just maybe let the release managers know we are doing that.
