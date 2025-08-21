From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Thu, 21 Aug 2025 02:43:40 +0000
Message-ID: <435438.r3138856604@nixpkgs.nixlore.dev>
In-Reply-To: <435438@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#pullrequestreview-3138856604
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick look at the linked issue, this seems totally reasonable and like a nice addition!

I'd only ask if it would be better to make this run on a timer instead. Vacuuming on every single startup of the daemon seems a bit excessive – as many restarts will be the result of trivial configuration changes, and I doubt the size of the database would balloon that much between two invocations. Maybe this could take some inspiration from `nix.gc` instead?
