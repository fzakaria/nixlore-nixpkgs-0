From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `switch-to-configuration`: add unit option to ignore (re)start failure
Date: Fri, 26 Sep 2025 09:24:21 +0000
Message-ID: <446285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446285
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When switching to a new revision on my systems I have some services that are flaky because they depend on external hardware that might not be available. In that case I want `nixos-upgrade` to succeed even if the service is fail spinning after upgrading.

So I'd like to add something like `unitConfig."X-IgnoreStartFailure" = true` to the config which is used here:

https://github.com/NixOS/nixpkgs/blob/bb7c2bab610ab31fd14ee5993f6cc61961273a6d/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L2025-L2040

To check whether we set the exit code or not

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446285
