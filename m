From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sun, 24 May 2026 09:56:02 +0000
Message-ID: <523246.r4352116873@nixpkgs.nixlore.dev>
In-Reply-To: <523246@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#pullrequestreview-4352116873
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, LGTM except two minor things: 
1. The update script is called `.sh`, but it is actually a python script, so it should be `update.py`. Not a big deal, but it breaks highlighting and the principle of least astonishment.
2. The de facto default hash function in Nixpkgs is sha256. We use sha512 when upstream provides sha512 hashes, but that's no longer the case since we switched to `fetchzip`. For the sake of least astonishment I would suggest using sha256 since there's no specific reason to use sha512.
