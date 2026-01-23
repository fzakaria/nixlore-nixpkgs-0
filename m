From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] balatro: add official icon
Date: Fri, 23 Jan 2026 03:35:07 +0000
Message-ID: <482912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482912
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current Balatro icon is a texture from the game's resources folder that is incomplete on its own.  (There's a hole in the middle where the cards are supposed to go.)

This PR replaces it with the official icon, as seen on the Google and Apple storefronts.  The storefronts use CDNs like FIFE, whose URLs are liable to expire.  Rather than hardcode a URL that could be rotated, I've used `requireFile` like you have for the original `src`, along with a comment explaining how to use it.

This could eventually be automated with a `passthru.updateScript` from either store:

- Google:
  - Use the MIT-licensed [`app-icon`](https://github.com/StellarSand/app-icon), either as its own derivation or copied into the `balatro` folder as a helper.
  - Store the URL in `sources.json`, and use that as an input to `fetchurl`.

- Apple:
  - Query their JSON API: https://itunes.apple.com/search?term=com.playstack.balatro&entity=software
  - Grab [`artworkUrl512`](https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/6d/d3/0c/6dd30caf-f830-22d5-ba44-448cdff0df30/iOS_AppIcon_Premium-0-0-1x_U007epad-0-1-85-220.png/512x512bb.jpg) for `com.playstack.balatropremium`.
  - Store the URL in `sources.json`, and use that as an input to `fetchurl`.

I've got other improvements in [my home-manager config](https://github.com/appsforartists/device-config/blob/master/modules/balatro/default.nix) that I intend to upstream in future PRs.  The biggest one is a patch that expands support for the derivation to include the mobile and Game Pass versions.  I had to disable `withLinuxPatch` to make it work; we may have to tweak that if you want to keep it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482912
base-commit: 09911a052d43f5fd7d0109b9ae0354b8c611af28
