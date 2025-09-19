From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: remove runtime reliance on third party CDNs
Date: Fri, 19 Sep 2025 23:11:52 +0000
Message-ID: <443964.c3314140827@nixpkgs.nixlore.dev>
In-Reply-To: <443964@nixpkgs.nixlore.dev>
References: <443964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443964#issuecomment-3314140827
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it best to take the staticAssetsHash as an argument so that if you override the src you can just change the hash instead of having to reimplement the entire fetching logic.

Also I'm fetching the staticAssets based on the src of the frontend using finalAttrs. This way overriding frontend.src will have the expected results.
The same could be done to use the src of the main derivation as the src for the frontend but if this was something we wanted to do it would belong in a separate PR.
