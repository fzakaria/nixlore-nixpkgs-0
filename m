From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix pname
Date: Fri, 08 Aug 2025 17:31:14 +0000
Message-ID: <431857.r3101690963@nixpkgs.nixlore.dev>
In-Reply-To: <431857@nixpkgs.nixlore.dev>
References: <431857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431857#pullrequestreview-3101690963
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After review, this should be closed. Nixpkgs routinely has derivations that either 1) contain multiple packages (each with their own pname), or 2) have a different pname relative to the derivation name.

I have never seen another change to `pname` in the years I've been here. If it happens, it's exceedingly rare. Changing the pname to suit a home-manager change would create a hidden dependency between them.

I'm sorry this will create more work for you in your home-manager module. You'll need to work off the derivation names instead of the program names (which is the right way to do it.)

P.S. The title should be more descriptive, such as "code-cursor: change pname to `code-cursor`". Generally, a "fixes" title comes with a matching issue or substantially more documentation.
