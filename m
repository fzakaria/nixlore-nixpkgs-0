From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: clean up 'meta = with lib; { ... }'
Date: Sun, 14 Sep 2025 08:30:23 +0000
Message-ID: <442787.r3221912344@nixpkgs.nixlore.dev>
In-Reply-To: <442787@nixpkgs.nixlore.dev>
References: <442787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442787#pullrequestreview-3221912344
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel confident reviewing / approving this, because I can't come up with a way to verify the exclusion list - there could be other files that are just left broken. Unfortunately `nix-env -qa` doesn't recurse into everything. Also the script is quite complex and hard to verify - what scares me a bit is the part where a sanity check with nixfmt is run and the change reverted if that doesn't pass. This means the transformation is not perfect - which also means there could be bad transformations that don't show up as a syntax error.

Maybe @philiptaron feels more confident about this.
