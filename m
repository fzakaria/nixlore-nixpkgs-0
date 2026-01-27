From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchVsixFromVscodeMarketplace` hash instability
Date: Tue, 27 Jan 2026 22:16:18 +0000
Message-ID: <484547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484547
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd likely be able to make a fix for this myself, but I don't have that kind of time at the moment. As such I opened this issue so we at least don't forget.

`.vsix` sources fetched with `fetchVsixFromVscodeMarketplace` in the `vscode-extensions` package scope seems to be unreproducible, and are likely sensitive to geolocation or loadbalancing.

This was discovered here: https://github.com/NixOS/nixpkgs/pull/482827#issuecomment-3797079112, regarding the source FOD for `vscode-extensions.elijah-potter.harper`. The post reads:

> It seems the .vsix file is essentially a zip file. The fetchurl args are set in `pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix`.
> 
> Because we don't unpack the zip and compute a recursive hash we are at the mercy of the CDN on whether their compression is reproducible. This problem is larger than just the harper vscode extension.
> 
> For now merging this is IMO fine. The larger fix would be to perhaps add a `unpack=true` argument to `fetchVsixFromVscodeMarketplace` which makes it use `fetchzip` instead of `fetchurl`, and adapt `unpack-vsix-setup-hook.sh` to be able to work with that.

We don't have any maintainer or code owner of the vscode extension ecosystem I can ping...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484547
