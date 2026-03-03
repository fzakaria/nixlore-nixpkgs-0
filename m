From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Tue, 03 Mar 2026 14:26:00 +0000
Message-ID: <428084.c3991433341@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3991433341
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everyone knows that importing all modules and using `enable = ...` is dogshit non-modular software engineering that would not be accepted except but for the fact that it is grandfathered in. Now we finally have a solution to that, _and_ potentially also to rampant NixOS vs Home Manager vs Nix Darwin copypasta.

FWIW, speaking just as a (neglectful) nix-darwin committer, I believe conflating these two goals is most of why modular services have been somewhat controversial. One of the goals is a performance/architecture/flexibility win for NixOS, the other one is attempting to aim towards a somewhat unrealized bespoke abstraction layer over widely different systems that doesn’t provide any inherent benefit to NixOS. I personally believe that it’s unlikely that modular services in their current form will be very useful for reducing maintenance burden for nix-darwin or providing a genuine abstraction for portability between systemd and launchd, unless by bringing NixOS services down to a lowest common denominator, which I don’t think would be a good thing.

Coupling solutions to modular instantiation and an abstraction around service definitions could make sense if we had a compelling design for the latter, but I’m not wholly convinced a good service‐manager‐portable form of the latter is even possible, and from what I’ve seen I believe that modular services currently don’t make any meaningful progress on that front and would require at least major breaking changes to do so. So I worry designing around that goal will hold back progress on improving evaluation performance and instancing flexibility for NixOS modules.
