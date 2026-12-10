From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 11:32:48 +0000
Message-ID: <597271.c7584567956@nixpkgs.nixlore.dev>
In-Reply-To: <597271@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#issuecomment-7584567956
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210113248.G9OGtlitt4F0bjn4cOnhGdRs2jtzSRlKeNLrk9cqvC4@z>

Good point, easy fix though. I went through the other changes again and both `livekitUrl` and `port` should now accept a strict superset of what they did before and with the latest push so should `keyFile`. The credential stuff should not break, `keyFile` only accepted absolute paths, so the `hasPrefix` check always uses `LoadCredential=` for it, as the module did before.
`ProtectProc=` and `CapabilityBoundingSet=` as well as the name of the `keyFile` credential could cause [spacebar heating](https://xkcd.com/1172/)-style issues, if someone manually messes with the service definition, other than that I don't see anything.
 
However, I'll hold off on backporting this unless a package backport (should that become necessary) breaks the configuration anyway. No need to potentially unnecessarily break users.

Now to somehow get everything merged in the correct order to the correct branches...
