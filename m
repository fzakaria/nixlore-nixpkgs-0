From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3.pkgs.{numpy: 2.3.5 -> 2.4.1, scipy: 1.16.3 -> 1.17.0}
Date: Fri, 09 Jan 2026 12:27:55 +0000
Message-ID: <477443.c3728712076@nixpkgs.nixlore.dev>
In-Reply-To: <477443@nixpkgs.nixlore.dev>
References: <477443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477443#issuecomment-3728712076
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm more interested in getting a 3rd eye on the fixed-point arguments related changes.

The first commit LGTM. The 2nd and last commit look strange to me - it seems like you want to make `cfg` in the 2nd commit configurable - and are inventing some strange interface where you need to change `passthru` via `.overrideAttrs` or something. If `cfg` should be configurable - shouldn't this just be promoted to a proper function argument to be changed with `.override`, having a default value of the current thing?

(I did not look at the fourth commit in-depth, but I have a feeling it suffers from the same problem)
