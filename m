From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Mon, 13 Jul 2026 15:23:01 +0000
Message-ID: <540863.c4959584707@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4959584707
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260713152301.NCmJz9auWk2cmHcBZuWWDYjRmONVA-rV3_fct7rmF8k@z>

@roberth:
> we lose the ability to express compositions via .services that would have been portable. [...] Wouldn't this severely impede usability?

what do you mean by usability there?

if i understand correctly, using the feature in the way you described, one would need to inspect the source code to glean some notion of what support to expect, and it may or may not work depending on what system you're consuming it from - whether due to:

- the long tail our interface had yet to account for
- inherent incompatibility of the service in question on the selected system
- no-one having bothered to contribute the system-specific workarounds for the system in question yet

i would be inclined to call that faux portability, and would consider that counter to usability, myself.

---

> What if they're systemd or finit stuff? Those are perfectly fine Nixpkgs packages, and nothing about them has to be heavily opinionated.

The first issue I see here is that say `options.systemd` cannot be expected to offer the same option trees across all systems - e.g. Home Manager already has its own `options.systemd` distinct from NixOS's, making writing to such a config block to fragile at best.

---

while we cannot just magically make everything work, i think what we can do is provide structured data to facilitate people to easily get a sense of what they might expect for a given service on their system - tho if they are willing to try the untested combinations, that would always remain an option, of course.

setting those proper expectations there tho i think would be quite valuable to make acccessible to more people.

---

note that, under the on matrix suggested idea of further fleshing out modular services' (shared) interface, raised concerns like the context switching (@Eveeifyeve) and code portability (@roberth) would both be alleviated as the interface (with its environment-specific shims) becomes able to handle more services without environment-specific config, allowing importing just `pkgs.<package>.services.<service>` to 'just work'.

that doesn't so much go the other way around: what won't just automatically get fixed over time is the question of 'is service X supported on Y' discoverability - where in fact i would expect alternatives like file-parsing conventions to aggravate as we get more services.
