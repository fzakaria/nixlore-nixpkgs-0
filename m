From: "equaeghe" <equaeghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eid-mw: Belgian eID Firefox extension can't find/configure the PKCS#11 module (manifests not on a searched path)
Date: Sun, 25 Oct 2026 20:19:30 +0000
Message-ID: <578743.c6402683781@nixpkgs.nixlore.dev>
In-Reply-To: <578743@nixpkgs.nixlore.dev>
References: <578743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578743#issuecomment-6402683781
X-GitHub-Login: equaeghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chvp Thanks for responding. Based on the description and specifically “To use eIDs in Firefox or Chromium, the eID Belgium add-on must be installed.” I did that and added the policy (alternative to the override). Because I got an incorrect warning on Firefox startup, I investigated and found that if you install the addon, there would be no need for the policy or override [if the JSON files were corrected and made visible to Firefox](https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/Native_manifests). In case you add the policy, the addon is unneeded.

I did not test override in that situation, but if it requires the addon, then the policy would be a more robust approach (does not require addon). If it does require it, then it is in some sense superfluous, as then eid-mw may likely be adapted to fix the JSON files and make them visible.

So, strictly speaking, yes, after investigating I expected things to work even if I did not follow the given instructions, because part of those instructions seem superfluous to me. If packages can't create links under `/usr/lib/`, then I'm wrong and a home-manager module would be needed to achieve what I was thinking of.
