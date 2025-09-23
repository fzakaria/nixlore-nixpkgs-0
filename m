From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Tue, 23 Sep 2025 10:11:14 +0000
Message-ID: <437839.c3323304816@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-3323304816
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think either are solutions:

> if you know where the python calls are being made, a susbstituteAll or whatever its called could be enough

I'm not sure what python calls mean in this context.

> otherwise when making the final binary when making a wrapper , you could set the pythonpath with the correct python.

This is not really a solution as then any tool use inside aider cannot use caller python environment i.e. it suffers from the same flaw as unsetting `PYTHONPATH`. 

I think the only solution is to get aider upstream to make a facility to pass through environment from caller -> aider -> tool while keeping aider python itself hermetic.
