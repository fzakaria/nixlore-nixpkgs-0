From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: modernize
Date: Thu, 24 Jul 2025 14:19:13 +0000
Message-ID: <427281.c3113661578@nixpkgs.nixlore.dev>
In-Reply-To: <427281@nixpkgs.nixlore.dev>
References: <427281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427281#issuecomment-3113661578
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this rework, it's much cleaner!

Sorry for the delay reviewing this; the passthru test doesn't exercise the python part of bcc so it'd be good to add some test.. Seems to work alright anyway so no harm done.

(at least running one of the python scripts from bin and perhaps a direct import bcc as in https://github.com/NixOS/nixpkgs/pull/339505#pullrequestreview-2280121910 : `nix -L build --impure  --expr 'with import ./. {}; python3.withPackages(ps: [ ps.bcc ])'`)


> I think the sed expression could be removed because:

Yes, I can confirm you can remove it (at least pythongc still works fine without the sed, and I agree that sed -i transforming symlinks into real files is probably not intended)
A bit late for this PR but if you have time to open a follow-up it's welcome all the same!
