From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Thu, 22 Oct 2026 09:15:44 +0000
Message-ID: <462164.r5611883105@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#pullrequestreview-5611883105
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree with others' comments: I'm not comfortable with switching from Bash to Dash here:

* Doing so might reduce the closure sizes for these packages, but Nixpkgs uses Bash _a lot_ so I'm far from convinced it'll reduce the closure size of an overall system, particularly a system on which the prefetch scripts are likely to be run.
* Dash and Bash have some subtly different behaviours, and I think changing the shell used in one part of Nixpkgs is likely to cause people to trip over those behavioural differences when they don't realise a different shell is in use.

(I have spent a frankly baffling amount of my professional life debugging problems that arose from differences between shell behaviours, and I'm quite keen to not introduce that here too!)

I accept that there are good arguments for moving from Bash to Dash more generally, and that other distros have or are in the process of making such a change. However, if we wanted to start such a migration in Nixpkgs, I think that would really need to be kicked off with an RFC or some other deliberate project-wide decision, so we can manage it as a deliberate project-wide migration.
