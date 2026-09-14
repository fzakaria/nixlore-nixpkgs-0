From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 05:24:58 +0000
Message-ID: <540675.r5194178097@nixpkgs.nixlore.dev>
In-Reply-To: <540675@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#pullrequestreview-5194178097
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for submitting this pr, found some possible improvements.
There where evaluation errors after merging locally, it would make sense to combine any changes with a rebase onto the current master.

Some additional improvements which can be implemented later (maybe as part of a follow up pr):

- having options for the `limit` filter would also be nice, in which case the following type can be used:

  ```nix
  limitType =
    let
     inherit (types) nullOr either ints strMatching;
      chunksRegex = "([0-9]+)";
      rangeRegex = "(${chunksRegex}?\\.\\.)?${chunksRegex}";
    in
    nullOr (either ints.unsigned (strMatching rangeRegex));
  ```

- having some tests (like the ones for autoScrub)

- hardening the service (which should only be attempted after having some tests)
