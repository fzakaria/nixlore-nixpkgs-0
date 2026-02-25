From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: build bundle, 0.30.0 -> 0.31.0
Date: Wed, 25 Feb 2026 23:08:06 +0000
Message-ID: <493475.c3962734413@nixpkgs.nixlore.dev>
In-Reply-To: <493475@nixpkgs.nixlore.dev>
References: <493475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493475#issuecomment-3962734413
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've cracked it:
* They define these native packages as external: https://github.com/google-gemini/gemini-cli/blob/v0.29.5/esbuild.config.js#L57-L67
* They are the same packages they define as optional dependencies: https://github.com/google-gemini/gemini-cli/blob/v0.29.5/package.json#L135-L145
* If we leave just these packages in node_modules, they are successfully imported from the bundle as they are defined as external.

I've also fixed keytar cleanup so that saving API key to the system keychain actually works now!
