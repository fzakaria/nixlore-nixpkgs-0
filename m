From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 15:56:39 +0000
Message-ID: <503858.c4143593280@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-4143593280
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking about long term maintenance, would you want instead for me to move all those tests to be applied on `genSecretsReplacement`?

No I think it's fine to test `genJqSecretsReplacement` itself _as well_.

I'm asking to test the escapes because I don't see any in your key-value tests, and haven't seen any in the JSON ones either.

There's no real test stress-testing correct handling of escapes (e.g: `value = "some 'string' with \"interesting\" escapes\\ in it and $dangerous looking\n\${values}"` should be correctly round-tripped despite the various quotes, special characters, and variable-looking strings)
