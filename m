From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon-ec2-utils: 2.2.0 -> 2.3.0
Date: Tue, 10 Nov 2026 09:37:32 +0000
Message-ID: <586018.c6763989929@nixpkgs.nixlore.dev>
In-Reply-To: <586018@nixpkgs.nixlore.dev>
References: <586018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586018#issuecomment-6763989929
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note about improving the scripts' runtime dependencies: 

We could use resholve to handle the scripts' runtime dependencies (it would have caught the missing sed at build time), but I'd rather not add a new build dependency on Python 2 while resholve still needs it. This should change soon: Oils' parser now runs under Python 3, done for resholve in https://github.com/oils-for-unix/oils/commit/ad61317e801bd9169f812ec4b241836d2f42da4e (see abathur/resholve#88). Until then, the scripts keep using makeWrapper; I'll switch them to resholve.phraseSolution once a Python 3 resholve is in nixpkgs.
