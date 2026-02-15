From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modular services: porting legacy modules consisting of multiple services
Date: Sun, 15 Feb 2026 14:29:47 +0000
Message-ID: <490688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490688
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

our [modular services](https://nixos.org/manual/nixos/stable/#modular-services) implementations have so far ported over service modules that consisted of a single `systemd` service.
many of our existing service modules however are not restricted to this, instead making further use of ancilliary services, such as reverse proxies (say `services.nginx`) or databases (say `services.postgresql`).
as such, to scale out or concept of modular services to cover, or even end up superseding, our incumbent service modules, we would need a method to elegantly handle such multi-service service modules as well.

---

to get feedback on my current train of thought there, i think we could go about this by giving each used service (e.g. an application's `services.postgresql`) its own modular service, so that e.g. the `default` modular service is the application itself, its `postgresql` modular service handles the `services.postgresql` bits, while a compatibility layer (see #475372) could wrap these all together, by default.

now, the challenge here is that modular services have options at the service level, whereas traditional service modules have a shared option set handling anything required (main service, ancilliary services, other NixOS configuration).

while we could attempt to explicitly configure everything for each service even accepting options duplicated across sibling services, the problem here is that some of the info normally coordinated across services may be calculated in non-trivial ways, whereas in case info flows in both directions we may also need to deal with preventing infinite recursion.

prior art on addressing scenarios like that seems using contracts (#506343).
(also works [across nodes](https://github.com/ibizaman/selfhostblocks/issues/541).)

contracts offer a mechanism that, from the perspective of the application service making a request:

- takes input (request parameters)
- yields outputs (result)
- may generate configuration on the side of the provider, rendering it effectful (unlike nix functions, which yield outputs from inputs without causing such side-effects for our purposes here)
- .. all without automatically invoking things

note that, while contracts' [original motivation](https://shb.skarabox.com/contracts.html#contracts-why) involved abstracting over providers (e.g. have a reverse proxy contract rather than something specific to just e.g. nginx), solving our current challenge i think would not require such abstractions yet necessarily.

further, while the contracts PR uses a dedicated [folder](https://github.com/NixOS/nixpkgs/pull/485453/changes#diff-6df642884f7ba1bbedf8129761ff176e7723736eebd5c03cd071037fe4df7e99) to gather contract implementations, i think in my idea here, in case of services offering multiple systemd services specific to the service (say a package offering an API service and a web service with some interaction in configuration), we could end up with contracts specific to an application, in which case it could be sensible to bundle such code with the modular rather than with general-use contracts.

as an extra note here to inform alternative ideas, contracts' round-trip mechanism should be overkill [when not each of](https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3686663833) input/output/configuration are needed:

- don't need configuration: should be able to settle for a nix function
- don't need both input and output: should be able to settle for module system (possibly with custom types)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490688
