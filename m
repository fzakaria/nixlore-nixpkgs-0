From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Thu, 02 Jul 2026 16:38:44 +0000
Message-ID: <537536.c4868070867@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#issuecomment-4868070867
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would it look like in this case?


`buildInputs = [ mimalloc ]` or `buildInputs = [ (mimalloc.override { /* lean4-specific configuration */ }) ]`

You'd possibly have to send a PR upstream to lean4 in case they're e.g. doing some kind of unconditional `target_compile_definitions(mimalloc ...)`, which would break the `find_package` short circuit.
