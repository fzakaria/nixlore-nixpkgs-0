From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: fix linux build, 0.1-10413 -> 0.1-10693
Date: Fri, 06 Mar 2026 04:58:09 +0000
Message-ID: <490411.c4009575905@nixpkgs.nixlore.dev>
In-Reply-To: <490411@nixpkgs.nixlore.dev>
References: <490411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490411#issuecomment-4009575905
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically speaking, a simple workaround would be to just pull `DuckStationBuildSummary.cmake` from a previous revision. Legally speaking, this seems like a mess all around.

I am not a lawyer and this is obviously not legal advice, but here's what I think the legal situation is:

- A patch that just removes the check would probably be considered a derivative work of the original, so whether or not it could really be included kind of depends on (I think) if it could be considered fair use somehow. The interpretation that software patches (as in, diffs) may be considered a derivative work of the original source is supported by the Nixpkgs README:

  > MIT license does not apply to the packages built by Nixpkgs, merely to the files in this repository (the Nix expressions, build scripts, NixOS modules, etc.). It also might not apply to patches included in Nixpkgs, which may be derivative works of the packages to which they apply. The aforementioned artifacts are all covered by the licenses of the respective packages.

- Merely adding code in the Nix derivation to pull a different version of just `DuckStationBuildSummary.cmake` _seems_ like it would solve this problem; after all, the Nix derivation itself certainly isn't infringing anything. However, I do think there is some risk that it may possibly amount to contributory copyright infringement, given that using the derivation would create a derivative work that is prohibited by the license. That said, the license (CC-BY-NC-ND-4.0) does not, itself, prohibit making derivative works for personal use; in fact, Section(2)(a)(1)(b) explicitly grants "[Subject to the terms and conditions of this Public License, the Licensor hereby grants You a worldwide, royalty-free, non-sublicensable, non-exclusive, irrevocable license to exercise the Licensed Rights in the Licensed Material to] produce and reproduce, but not Share, Adapted Material." Even if it didn't, it could possibly be considered Fair Use (per U.S. copyright law anyway) or falls under a specific exemption; see for example [17 U.S. Code § 117](https://www.law.cornell.edu/uscode/text/17/117). But, this still seems a little risky, and doesn't address everything necessarily.

- What if, instead, we just make it look like the CMake build is not running from within a Nix build? It's probably possible to do this without patching the source code at all. That way, there's no derivative work situation to worry about at all. However... there is still this restriction to worry about:

  ```cmake
  # NOTE: In addition to the terms of CC-BY-NC-ND-4.0, you may not use this file to create
  # packages or build recipes without explicit permission from the copyright holder.
  #
  # Unless otherwise specified, other files supporting the build system are covered under
  # the same terms.
  ```

  IMO, and _again_, I'm not a lawyer so take it with a grain of salt, but this seems to thoroughly leave the territory of copyright licenses and enter the territory of contract law/end user license agreements. _This_ says "you may not use this file to create packages or build recipes without explicit permission from the copyright holder". While the Nix derivation itself, in this outcome, wouldn't be a derivative work, actually using the derivation would seemingly be illegal no matter what, _if_ you interpret this to be enforceable as it's written. And I'm not really sure that it is, but no matter how you shake it, it puts third-party packages in a tight spot.

Once again, I am not a lawyer and this is not legal advice. However, as silly as this restriction is, it might be best to just give it up. Even if the "safest" possible option is taken (specifically, attempt to work around it in a way that doesn't create a derivative work) it seems like at the very least the package should be marked as broken to acknowledge that it is potentially a legal hazard to build it. (Unless "unfree" is already considered good enough for that?)

I understand why many are hesitant to acknowledge these weird tactics and just want to update the package, but I think it does warrant some thought. Obviously, it would be silly to put Nixpkgs in potential legal danger over a PlayStation 1 emulator.
