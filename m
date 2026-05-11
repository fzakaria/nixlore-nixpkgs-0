From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Mon, 11 May 2026 20:17:50 +0000
Message-ID: <428084.c4424740437@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4424740437
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to respond to some of the comments made by @emilazy here:

> trying to make service management portable is the wrong layer, and that what would allow a lot of practical deduplication between NixOS, Home Manager, nix-darwin is just focusing on the other end and decoupling configuration generation by itself. That code usually is very similar between platforms and unnecessarily duplicated between projects. Since I believe platform‐specific glue in modules is inevitable, focusing on the part that doesn’t touch on OS‐specific abstractions would have the biggest returns for portability and shared logic without requiring a novel abstraction layer.

this sounds like #509595. it indeed seems like the lower-hanging fruit.

> It was my understanding that the intention was to add more abstraction rather than less, though. In that case, the problems of the existing leaky abstraction would be accentuated

i wouldn't deny this challenge, and may not know about the particulars there - but as long as added some info can be meaningfully used for a given system, i think that could make for added value (where bespoke service modules were otherwise missing), even if other bits may need to be handled for it per service still.

> upstream service definitions

i agree use of these seems nicer, where available for a given system (i imagine this may help darwin more than finix, for one). i would presume the main use-case of modular services to be for services where these have not been available to handle system compatibility for us already - but those cases will realistically both exist, so i would see these as not mutually exclusive.

> I personally believe that it’s unlikely that modular services in their current form will be very useful [...]

right - the interface so far is very limited.
i think the best way to meaningfully iterate on that interface tho is to gradually get a sense of its pain points for the purpose of consuming such services from different systems, so we could improve it - which implies having different systems able to make use of the info they offer in the first place.

> unless by bringing NixOS services down to a lowest common denominator, which I don’t think would be a good thing.

i think the reason i don't so much fear this is that there is no inherent requirement to add any specific bits we don't like. i think we can in fact add what we do like, while still handling by system what's better done that way.

> I think a service management approach that treats services as maximally hermetic and isolated by default while exposing object‐capability‐style affordances to wire them up to the rest of the system as needed would be a very worthy research project, compelling for portability and security and distributed deployment, a better fit for the Nix model than the current status quo of NixOS and its use of systemd, and could potentially even (though I’m less confident in this) be productively implemented with adapters to existing service managers. I also think it would be a much bigger lift than what modular services currently try to do, involve substantial breaking changes to its model, and would have the best results if it wasn’t tightly coupled to Nix and Nixpkgs but instead an independent component we could reuse and try to get wider buy‐in for. So the fact that such a thing would be very interesting doesn’t seem to me to be an argument for the current portability story of modular services today being compelling.

we don't have that perfect system-agnostic model today. what we do have however, is something extensible, such that it could provide some value without _needing_ to be perfect today. lacking a perfect solution, that could end up[^wip] the best thing we've got so far, and iterating on it with consumers from different systems could gradually make it better still.

maybe something better like you suggested could end up coming closer through such efforts, as well.

[^wip]: given resolution of the outstanding issues listed here
